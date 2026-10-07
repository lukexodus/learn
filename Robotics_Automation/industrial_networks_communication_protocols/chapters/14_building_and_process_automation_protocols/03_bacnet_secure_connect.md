## BACnet Secure Connect


### Overview

BACnet Secure Connect (BACnet/SC) is a BACnet data link defined in ANSI/ASHRAE Standard 135 (Annex AB, introduced by Addendum bj and incorporated into the 135-2020 revision and later). It carries standard BACnet NPDUs over **WebSocket connections secured with TLS 1.3**, using mutual certificate-based authentication. Unlike BACnet/IP, it does not rely on UDP broadcasts, BBMDs, or fixed IP addressing, and it is designed to pass through IT firewalls using outbound connections on standard TLS-capable ports.

**Key Points**

- BACnet/SC is a **data link option**: object model, services, and the network layer are unchanged, so existing BACnet applications map onto it.
- All traffic is encrypted and every node is authenticated with X.509 certificates (mutual TLS).
- Its logical topology is **hub-and-spoke** (a primary hub with an optional failover hub), with optional **direct node-to-node** connections.
- Nodes are identified by a **VMAC** (6-octet virtual MAC) and a **Device UUID**, not by an IP address.
- Deployment depends on a **Public Key Infrastructure (PKI)**, so certificate lifecycle management becomes a core operational task.
- Feature support, hub capacity, and tooling vary by vendor and standard revision; verify against each product's PICS and BTL listing.

### Motivation and Problems Addressed

| BACnet/IP and MS/TP Limitation | BACnet/SC Approach |
| --- | --- |
| No authentication or encryption | Mutual TLS 1.3 with X.509 certificates |
| Broadcast dependence (Who-Is, BBMD) | Broadcast emulated through the hub; no BBMD |
| NAT and firewall difficulty (addresses embedded in BACnet MAC) | Outbound WebSocket connections; VMAC independent of IP |
| Static IP planning per subnet | Nodes may use DHCP or dynamic addressing |
| Trust based on network position | Trust based on cryptographic identity |
| Complex multi-site broadcast design | Hub-based connectivity across sites |

### Architecture

#### Logical Layering

```mermaid
flowchart TD
    APP[BACnet Application Layer: Objects and Services] --> NET[BACnet Network Layer: NPDU and Routing]
    NET --> BVLC[BVLC-SC: Message Framing]
    BVLC --> WS[WebSocket - RFC 6455]
    WS --> TLS[TLS 1.3 - Mutual Authentication]
    TLS --> TCP[TCP/IP]
```

The BACnet/SC virtual link layer (**BVLC-SC**) wraps each NPDU in a message with a header identifying the function, message ID, and optional origin and destination VMACs. Messages travel as binary WebSocket frames.

#### Node Types and Functions

| Element | Role |
| --- | --- |
| **BACnet/SC Node** | Any device or application with a VMAC and Device UUID that sends and receives BACnet messages |
| **Hub Function** | Accepts WebSocket connections from nodes and forwards unicast and broadcast messages between them |
| **Hub Connector** | The node-side function that maintains connections to a primary hub and optional failover hub |
| **Node Switch** | Accepts and initiates direct connections between nodes |
| **Primary Hub** | Default hub for the network |
| **Failover Hub** | Backup hub used when the primary is unreachable |
| **BACnet/SC Router** | Connects a BACnet/SC network to another BACnet network (for example MS/TP or BACnet/IP) |

A single device can implement one or more of these functions (for example, a controller with a node function plus a hub function, or a dedicated hub appliance).

#### Topology

```mermaid
flowchart TD
    HUB1[Primary Hub] 
    HUB2[Failover Hub]
    N1[Node A: Supervisor]
    N2[Node B: Controller]
    N3[Node C: Controller]
    RTR[SC Router]
    MSTP[MS/TP Network]
    N1 ---|WSS| HUB1
    N2 ---|WSS| HUB1
    N3 ---|WSS| HUB1
    RTR ---|WSS| HUB1
    N1 -.->|WSS failover| HUB2
    N2 -.->|WSS failover| HUB2
    N2 <-->|Optional direct WSS| N3
    RTR --- MSTP
```

- **Hub-and-spoke** is the mandatory baseline: every node connects to the primary hub, and to the failover hub when configured. Nodes reach each other through the hub.
- **Direct connections** (node-to-node) are optional and reduce hub load and latency. A node learns a peer's direct connection URIs through address resolution messages.
- The hub is a **logical** forwarding function, not a required special device. Any node with the hub function can serve.

### Addressing and Identity

| Identifier | Format | Purpose |
| --- | --- | --- |
| **VMAC** | 6 octets | The BACnet/SC data link MAC address used in NPDU addressing |
| **Device UUID** | 128-bit UUID | Unique node identity, persistent across VMAC changes |
| **Device Object Instance** | 0 to 4194302 | Application-level BACnet device identity |
| **Network Number** | 1 to 65534 | BACnet network identifier, as with any BACnet data link |

Key rules:

- VMAC values are random 6-octet values with the locally administered bit convention; the least significant bits of the first octet indicate a random (non-globally-unique) address. Nodes generate a random VMAC and resolve collisions when a hub detects duplicates.
- The **Device UUID** should persist across restarts, while the VMAC may be regenerated after a collision.
- The broadcast VMAC is `FF:FF:FF:FF:FF:FF`.

### BVLC-SC Messages

#### Message Format (Simplified)

| Field | Description |
| --- | --- |
| BVLC Function | Message type code |
| Control | Flags indicating presence of origin VMAC, destination VMAC, destination options, and data options |
| Message ID | 2-octet identifier used to correlate requests and results |
| Origin Virtual Address | Source VMAC (optional; added by the hub on forwarding) |
| Destination Virtual Address | Target VMAC (optional; absent for hub-directed messages) |
| Destination Options / Data Options | Optional extensible header fields |
| Payload | NPDU or function-specific data |

#### Function Groups

| Function | Purpose |
| --- | --- |
| `BVLC-Result` | ACK or NAK response to a previous message, with error details |
| `Encapsulated-NPDU` | Carries a BACnet NPDU between nodes |
| `Address-Resolution` / `Address-Resolution-ACK` | Ask a node for its direct-connection WebSocket URIs |
| `Advertisement` / `Advertisement-Solicitation` | Report or request hub connection status and capabilities (max BVLC and NPDU length, direct connect support) |
| `Connect-Request` / `Connect-Accept` | Exchange VMAC, Device UUID, and capability limits after WebSocket establishment |
| `Disconnect-Request` / `Disconnect-ACK` | Orderly connection teardown |
| `Heartbeat-Request` / `Heartbeat-ACK` | Connection keepalive |
| `Proprietary-Message` | Vendor-defined extensions |

Broadcast messages from a node go to the hub, which distributes them to all other connected nodes. Unicast messages carry a destination VMAC so the hub (or a direct connection) can route them.

### Connection Establishment

```mermaid
sequenceDiagram
    participant N as SC Node (Hub Connector)
    participant H as Hub Function
    N->>H: TCP connect (port per configuration)
    N->>H: TLS 1.3 handshake (mutual certificate authentication)
    H-->>N: TLS established
    N->>H: WebSocket upgrade (subprotocol hub.bsc.bacnet.org)
    H-->>N: 101 Switching Protocols
    N->>H: Connect-Request (VMAC, Device UUID, max BVLC, max NPDU)
    H-->>N: Connect-Accept (hub VMAC, UUID, limits)
    loop Keepalive
        N->>H: Heartbeat-Request
        H-->>N: Heartbeat-ACK
    end
    N->>H: Encapsulated-NPDU (BACnet traffic)
```

#### WebSocket Subprotocols

| Subprotocol | Used For |
| --- | --- |
| `hub.bsc.bacnet.org` | Node connecting to a hub function |
| `dc.bsc.bacnet.org` | Node connecting directly to another node's node switch |

These identifiers are negotiated during the WebSocket upgrade so the receiving side knows the intended role.

#### Failover Behavior

1. The hub connector attempts the primary hub first.
2. If the primary is unreachable, or the connection drops, it connects to the failover hub.
3. It retries the primary periodically, with a reconnect timer, and may switch back when it recovers.
4. Only one hub connection is active at a time per hub connector; timers and back-off values are configurable via the Network Port object.

### Security Model

#### Mutual TLS Authentication

Both sides present X.509 certificates during the TLS 1.3 handshake, and each validates the peer's certificate against its trusted certificate authority (CA) set.

| Property | Requirement |
| --- | --- |
| Protocol | TLS 1.3 (earlier TLS versions are not permitted in the SC data link) |
| Authentication | Mutual: both hub and node present certificates |
| Certificate type | X.509 v3 with key usage suitable for TLS client and server authentication |
| Trust | Each node holds trusted CA certificates in its operational certificate chain |
| Encryption | Per TLS 1.3 cipher suites; confidentiality and integrity for all BACnet traffic |

#### Operational vs Issuer Certificates

- The **operational certificate** identifies the node and is presented in the TLS handshake.
- The **issuer certificate** (CA certificate) is used to verify peers' operational certificates.
- Devices commonly support a certificate signing request (CSR) process so the private key never leaves the device: the device generates a key pair, creates a CSR, the CA signs it, and the signed certificate is installed.

#### Two Deployment Security Modes

| Mode | Description |
| --- | --- |
| **Operational** | Normal mode with the site's PKI in place and mutual authentication enforced |
| **Commissioning / Bootstrap** | A device with no operational certificate yet needs a secure path for initial enrollment; vendors provide procedures such as factory certificates, out-of-band provisioning, or a temporary configuration interface [Inference: exact bootstrap workflow is vendor specific] |

#### Trust Boundaries and Hub Considerations

- The hub can see the addressing metadata of messages it forwards, and it terminates each TLS connection separately, so hubs must be treated as trusted infrastructure.
- Authentication proves that a node holds a valid certificate; it does not by itself authorize which objects the node may write. Authorization at the application level (such as limiting priorities or restricting services) remains a separate design concern.
- Compromised private keys require revocation and reissue; support for CRL or OCSP checking varies by product.

### PKI and Certificate Lifecycle

Certificate management is the main operational difference from BACnet/IP.

| Task | Considerations |
| --- | --- |
| **CA hierarchy** | Decide between an enterprise CA, a dedicated building-systems CA, or a vendor-provided CA; a dedicated CA limits blast radius |
| **Enrollment** | Automate CSR signing (for example through SCEP, EST, or vendor tooling) where devices support it |
| **Validity periods** | Balance shorter lifetimes (better security) against renewal effort across many devices |
| **Renewal** | Renew before expiry; an expired certificate blocks the node from connecting |
| **Revocation** | Plan for compromised or decommissioned devices (CRL, OCSP, or removal from trust) |
| **Time synchronization** | Certificate validation depends on accurate device time; an incorrect clock can cause spurious failures |
| **Key protection** | Store private keys in secure storage on the device where hardware allows |
| **Inventory** | Track which certificate is installed on which device and when it expires |

**Key Points**

- Expired or untrusted certificates are a common cause of BACnet/SC connection failures.
- Devices without a reliable real-time clock can fail certificate validation after power loss until time is synchronized.

### Network Port Object

BACnet/SC configuration is exposed through the **Network Port** object (object type 56), one per network interface. Selected properties for an SC network port:

| Property | Purpose |
| --- | --- |
| `Network_Type` | Set to SECURE-CONNECT |
| `Network_Number` | BACnet network number |
| `Operational_Certificate_File` | File object holding the node's certificate |
| `Issuer_Certificate_Files` | List of trusted CA certificate files |
| `Certificate_Signing_Request_File` | CSR generated by the device |
| `SC_Primary_Hub_URI` | WebSocket URI of the primary hub |
| `SC_Failover_Hub_URI` | WebSocket URI of the failover hub |
| `SC_Minimum_Reconnect_Time` / `SC_Maximum_Reconnect_Time` | Reconnect back-off bounds |
| `SC_Connect_Wait_Timeout` | Time to wait for connection completion |
| `SC_Disconnect_Wait_Timeout` | Time to wait for disconnect acknowledgment |
| `SC_Heartbeat_Timeout` | Keepalive interval |
| `SC_Hub_Function_Enable` | Enables the hub function |
| `SC_Hub_Function_Accept_URIs` | URIs on which the hub listens |
| `SC_Hub_Function_Binding` | Interface and port binding for the hub |
| `SC_Direct_Connect_Initiate_Enable` | Allows node to open direct connections |
| `SC_Direct_Connect_Accept_Enable` | Allows node to accept direct connections |
| `SC_Direct_Connect_Accept_URIs` | URIs for direct connection listeners |
| `SC_Direct_Connect_Binding` | Interface and port for direct connections |
| `SC_Hub_Connector_State` | Runtime state of hub connection |
| `SC_Hub_Function_Connection_Status` | Table of nodes connected to the hub function |
| `SC_Direct_Connect_Connection_Status` | Table of direct connections |
| `SC_Failed_Connection_Requests` | Log of recent failures |

The exact property set and names depend on the standard revision; consult the device PICS.

### Configuration Example

The following YAML is conceptual, representing the information a commissioning tool sets on a Network Port object. Real products use vendor tools or BACnet writes.

```yaml
network_port:
  network_type: secure-connect
  network_number: 5000
  sc:
    primary_hub_uri: wss://hub1.building.example.com:47809
    failover_hub_uri: wss://hub2.building.example.com:47809
    heartbeat_timeout_s: 300
    minimum_reconnect_time_s: 1
    maximum_reconnect_time_s: 300
    direct_connect:
      initiate_enable: true
      accept_enable: true
      accept_uris:
        - wss://10.20.30.41:47810
  certificates:
    operational_certificate: node-4001.pem
    issuer_certificates:
      - building-root-ca.pem
    csr_file: node-4001.csr
```

Port numbers are configurable; deployments commonly choose a consistent TLS-permitted port so firewall rules stay simple.

### Certificate Generation Example

An OpenSSL workflow to create a private CA and issue a node certificate. This is illustrative; production PKI should follow organizational policy and use protected key storage.

```bash
# 1. Create a root CA key and certificate
openssl ecparam -name prime256v1 -genkey -noout -out root-ca.key
openssl req -x509 -new -key root-ca.key -sha256 -days 3650 \
  -subj "/O=ExampleCorp/CN=Building Root CA" -out root-ca.pem

# 2. Create a node key and CSR
openssl ecparam -name prime256v1 -genkey -noout -out node-4001.key
openssl req -new -key node-4001.key \
  -subj "/O=ExampleCorp/CN=node-4001" -out node-4001.csr

# 3. Sign the CSR with the CA, adding client and server auth usage
cat > node-ext.cnf <<'EOF'
basicConstraints = CA:FALSE
keyUsage = digitalSignature
extendedKeyUsage = serverAuth, clientAuth
subjectAltName = DNS:node-4001.building.example.com
EOF

openssl x509 -req -in node-4001.csr -CA root-ca.pem -CAkey root-ca.key \
  -CAcreateserial -days 825 -sha256 -extfile node-ext.cnf -out node-4001.pem

# 4. Verify the chain
openssl verify -CAfile root-ca.pem node-4001.pem
```

**Output** (illustrative)

```text
node-4001.pem: OK
```

Certificate profile requirements (key type, extended key usage, subject fields, validity limits) are defined by the standard and by device vendors; check product documentation for accepted algorithms and lengths.

### Interoperation with Other Data Links

#### SC Router

A BACnet router with one SC port and one other port (BACnet/IP or MS/TP) connects legacy segments to the secure network. Network-layer routing works identically to any BACnet router: each side has its own network number.

```mermaid
flowchart LR
    SUP[Supervisory Workstation - SC Node] ---|WSS| HUB[SC Hub]
    HUB ---|WSS| RTR[SC to MS/TP Router]
    HUB ---|WSS| CTRL[Native SC Controller]
    RTR --- MSTP[MS/TP Network 200]
    MSTP --- V1[VAV Controller]
    MSTP --- V2[VAV Controller]
    HUB ---|WSS| RTR2[SC to BACnet/IP Router]
    RTR2 --- IPNET[Legacy BACnet/IP Network 100]
```

#### Migration Approaches

| Approach | Description | Trade-offs |
| --- | --- | --- |
| **SC backbone with routers** | Replace IP backbone with SC; keep legacy segments behind routers | Secures the backbone; legacy segments remain unauthenticated behind the router |
| **SC overlay for remote access** | Use an SC hub for remote workstations or cloud connectors | Avoids exposing BACnet/IP; limited to SC-capable clients |
| **Firmware upgrade in place** | Enable SC on existing IP controllers that support it | Lowest hardware cost; depends on vendor firmware and device resources |
| **Native SC installation** | Specify SC in new construction | Cleanest design; PKI must be planned from the start |

**Key Points**

- A router terminates SC security: traffic behind the router on MS/TP or BACnet/IP is not protected by TLS, so physical and network security on those segments still matters.
- Dual-stack devices can hold both a BACnet/IP port and an SC port, each with its own network number and Network Port object.

### Comparison with BACnet/IP

| Attribute | BACnet/IP | BACnet/SC |
| --- | --- | --- |
| Transport | UDP | TCP with TLS 1.3 and WebSocket |
| Default port | 47808 | Configurable (commonly a TLS-permitted port such as 443 or a chosen high port) |
| Authentication | None | Mutual certificate authentication |
| Encryption | None | TLS 1.3 |
| Broadcast | IP broadcast plus BBMD | Emulated by hub |
| NAT traversal | Difficult | Practical (outbound connections to hubs) |
| MAC address | IP address and port | VMAC (random 6 octets) |
| Max NPDU / APDU | 1497 / 1476 | Negotiated in Connect-Request/Accept; APDU up to 1476 typical |
| Connection model | Connectionless | Persistent connections with heartbeat |
| Overhead | Low | Higher (TLS, WebSocket, TCP) |
| Operational burden | IP planning, BBMD tables | PKI and certificate management, hub availability |
| Multi-site | BBMD or VPN | Hub reachable over the network |

### Performance and Scalability

- **Hub capacity**: each hub maintains a WebSocket connection per node; the number of concurrent connections is limited by device resources. Large sites often use dedicated hub appliances or servers rather than embedded controllers. [Inference: exact limits are vendor specific.]
- **Latency**: hub forwarding adds one hop compared with direct connections; enabling direct connections reduces latency for high-traffic peers.
- **Broadcast fan-out**: a hub duplicates each broadcast to every connected node, so global `Who-Is` traffic scales with node count. Limit `Who-Is` to device instance ranges.
- **Keepalive traffic**: heartbeat intervals trade detection speed against idle traffic; long intervals reduce load but slow failure detection.
- **Constrained devices**: TLS handshakes and cryptography require processing and memory, so low-end field controllers may not implement SC natively and instead sit behind an SC router.
- **Reconnect storms**: after a hub restart, many nodes reconnect at once; randomized back-off and failover hubs mitigate this.

### Deployment Design Guidance

1. **Plan the PKI first**: choose CA structure, key algorithms, validity periods, and renewal automation before ordering devices.
2. **Provision at least two hubs**: primary and failover, located in separate failure domains (different hosts, ideally different network paths).
3. **Use DNS names in hub URIs** where possible so hub replacement does not require reconfiguring every node; make sure certificate subject alternative names match the URI.
4. **Standardize ports**: pick and document the hub and direct-connect ports for simple firewall rules.
5. **Synchronize time** with NTP or BACnet time services to keep certificate validation reliable.
6. **Allow outbound traffic only**: nodes need outbound access to hub URIs; hubs need inbound listeners on their accepted ports.
7. **Enable direct connections selectively** between high-traffic peers, weighing firewall rules against hub load.
8. **Segment the network** with VLANs or zones even with SC, following IEC 62443 zone and conduit principles.
9. **Monitor connection status** through the Network Port status properties and log failed connection requests.
10. **Document VMAC and UUID assignments** and the certificate inventory.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Node never connects to hub | Wrong hub URI, firewall blocking port, DNS failure | Verify URI, test TCP reachability, check DNS |
| TLS handshake fails | Untrusted issuer, expired certificate, wrong key usage, clock error | Inspect certificate dates, chain, and extended key usage |
| Connects then drops repeatedly | Heartbeat timeout too short, network path instability, hub overload | Review heartbeat settings and hub connection status |
| Duplicate VMAC errors | Two nodes chose the same random VMAC | Node should regenerate; verify firmware behavior |
| Cannot reach devices behind router | Router not connected to hub, missing network number, routing table gap | Check router port status and `Who-Is-Router-To-Network` responses |
| Works only through hub, direct connections fail | Firewall blocks direct URIs, direct connect disabled | Check accept URIs, binding, and port rules |
| Failover does not occur | Failover URI unset or unreachable | Verify failover hub configuration and certificates |

Useful tools include Wireshark (TLS-encrypted, so payloads are opaque unless keys are logged in a lab), `openssl s_client` for testing TLS handshakes, and vendor commissioning tools that display Network Port status properties.

```bash
# Test a TLS 1.3 connection to a hub with a client certificate
openssl s_client -connect hub1.building.example.com:47809 \
  -tls1_3 -cert node-4001.pem -key node-4001.key -CAfile root-ca.pem
```

### Client Example

A conceptual Python client using the `websockets` library shows the connection sequence up to the WebSocket upgrade. Real BACnet/SC stacks implement full BVLC-SC framing, so this is illustrative only.

```python
import asyncio, ssl, websockets

async def main():
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.minimum_version = ssl.TLSVersion.TLSv1_3
    ctx.load_cert_chain("node-4001.pem", "node-4001.key")
    ctx.load_verify_locations("root-ca.pem")

    async with websockets.connect(
        "wss://hub1.building.example.com:47809",
        ssl=ctx,
        subprotocols=["hub.bsc.bacnet.org"],
    ) as ws:
        print("Connected, subprotocol:", ws.subprotocol)
        # A real node would now send a BVLC-SC Connect-Request
        # containing its VMAC, Device UUID, and maximum message sizes.

asyncio.run(main())
```

**Output** (illustrative)

```text
Connected, subprotocol: hub.bsc.bacnet.org
```

### Security Considerations

- **Hub trust**: hubs are high-value targets; harden them, restrict administrative access, and monitor connections.
- **Authorization gap**: TLS authenticates a device but does not restrict what services it may invoke; combine SC with application-level controls where the device supports them.
- **Key compromise**: revoke and reissue certificates for compromised nodes, and remove them from any hub allowlists if the product supports one.
- **Downgrade and legacy exposure**: keeping BACnet/IP enabled in parallel on the same device reopens an unauthenticated path; disable unused data links.
- **Denial of service**: a hub can be exhausted by connection floods; apply rate limiting and network-layer protection.
- **Segments behind routers**: unauthenticated MS/TP and BACnet/IP segments behind an SC router remain exposed to local attackers.
- **Privacy of metadata**: even with encryption, hubs and routers observe addressing and traffic patterns.

### Common Pitfalls

- Deploying SC without a plan for certificate renewal, leading to outages when certificates expire.
- Using IP addresses in hub URIs while certificates specify DNS names, causing hostname validation failures.
- Forgetting to synchronize device clocks before enabling certificate validation.
- Running a single hub with no failover.
- Assuming SC secures the entire path when legacy segments remain behind routers.
- Leaving BACnet/IP enabled alongside SC on the same device without a firewall policy.
- Overloading an embedded controller acting as a hub beyond its connection capacity.
- Ignoring `Max_APDU` and NPDU limits negotiated at connection time when interoperating with constrained devices.

**Conclusion**

BACnet Secure Connect brings authenticated, encrypted communication to BACnet by carrying the unchanged BACnet network and application layers over mutual-TLS WebSocket connections organized around hubs and optional direct links. It removes the need for BBMDs and fixed IP addressing while easing passage through firewalls and NAT. The trade-off is operational: successful deployments treat PKI, hub redundancy, time synchronization, and connection monitoring as first-class design elements, and they recognize that routers to legacy segments end the protection boundary. Actual capabilities and configuration details vary by product and standard revision, so validate designs against device PICS statements, BTL listings, and vendor documentation.

**Related Topics**

- BACnet Network Port object and configuration workflows
- PKI design and certificate automation for building systems (EST, SCEP)
- BACnet/SC hub sizing, high availability, and cloud-hosted hubs
- BACnet/IP BBMD design and migration paths to SC
- BACnet routing and network number planning across mixed data links
- TLS 1.3 fundamentals and certificate validation behavior
- IEC 62443 zones, conduits, and security levels for building automation
- BTL testing and certification for BACnet/SC
- Wireshark and TLS key logging for lab analysis of SC traffic
- Network segmentation and firewall policy for OT and building networks