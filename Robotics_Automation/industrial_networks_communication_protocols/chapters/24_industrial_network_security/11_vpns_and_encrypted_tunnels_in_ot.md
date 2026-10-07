## VPNs and Encrypted Tunnels in OT


### Overview

A **virtual private network (VPN)** carries traffic across an untrusted or shared network (the Internet, a cellular carrier, a leased WAN) as if it were on a private link. An **encrypted tunnel** is the underlying mechanism: packets or frames are encapsulated inside another protocol and protected with cryptography so that outsiders cannot read them (**confidentiality**), alter them undetected (**integrity**), impersonate a peer (**authentication**), or replay captured messages (**replay protection**).

In **operational technology (OT)**, the networks that monitor and control physical processes using PLCs (Programmable Logic Controllers), RTUs, SCADA servers, and HMIs, encrypted tunnels are most often used to connect geographically dispersed sites to a control center, to give remote users and vendors a controlled way in, to move telemetry to enterprise or cloud systems, and to protect legacy industrial protocols that have no built-in security.

OT imposes constraints that ordinary enterprise VPN designs ignore: long device lifecycles, devices that cannot run cryptography, deterministic timing needs, availability and safety priorities, small-packet traffic, cellular links with metered data, and monitoring tools that lose visibility into encrypted payloads.

**Key Points**

- A VPN protects data **in transit**; it does **not** by itself provide segmentation, authorization, or protection against a compromised endpoint. A tunnel that joins two networks extends one trust zone into the other unless firewall policy says otherwise.
- Terminate tunnels in a **DMZ or dedicated zone** and apply firewall policy to the decrypted traffic.
- Choose the **layer** to match the need: MACsec for link-level protection, IPsec for site-to-site, TLS-based or WireGuard-style VPNs for users and some sites, and application-layer security (for example OPC UA security) where devices support it.
- **Certificates, key management, and accurate time** are operational requirements, not afterthoughts.
- Encapsulation and encryption add **overhead, latency, and MTU effects** that matter for small industrial packets and metered links.
- Encryption can blind inspection tools; plan where decrypted traffic is monitored.

### Where Tunnels Are Used in OT

| Use case | Typical design |
| --- | --- |
| Remote substations, pump stations, wellheads to a control center | Site-to-site IPsec over cellular, leased lines, or the Internet |
| Employee and contractor remote access | User VPN or zero-trust gateway terminating in the DMZ, followed by a jump host |
| Plant-to-plant or plant-to-data-center links | Site-to-site IPsec, or MACsec on dedicated Ethernet circuits |
| Protecting insecure industrial protocols (for example Modbus/TCP) across a WAN | Tunnel between site and control-center gateways, or inline "bump-in-the-wire" encryptors in front of devices |
| OT-to-cloud telemetry | Outbound-only TLS (for example MQTT over TLS) to a broker, or IPsec to a cloud gateway |
| Extending Layer 2 between sites for legacy needs | L2 encapsulation (such as L2TPv3 or VXLAN) over IPsec; generally avoided unless required |
| Wireless backhaul | VPN or link-layer encryption over radio links |

A **private WAN is not necessarily encrypted.** MPLS circuits and private cellular access point names isolate traffic from the public Internet but typically do not encrypt it end to end; whether to add tunnels over them depends on risk assessment and carrier trust.

### Technology Options

| Technology | Layer | Strengths | OT considerations |
| --- | --- | --- | --- |
| **IPsec** (IKEv2 for key exchange, ESP for data) | Network (L3) | Standardized, interoperable, strong site-to-site fit, hardware offload common | Complex configuration; NAT traversal encapsulates ESP in UDP 4500; MTU and overhead; many compliance regimes accept validated IPsec modules |
| **TLS/DTLS-based VPNs** (SSL VPNs, OpenVPN-style) | Transport/application | Traverses most firewalls on port 443; good for user access | VPN appliances are frequent attack targets and need prompt patching; performance varies by implementation |
| **WireGuard** | Network (L3) | Small codebase, fast, simple key-based peer model, modern ciphers | Fixed cipher suite may not satisfy regimes requiring FIPS-validated modules (verify against your requirements); limited built-in user management, so scale needs tooling |
| **MACsec (IEEE 802.1AE)** | Data link (L2) | Line-rate, very low latency, protects Ethernet links hop by hop | Hop-by-hop only (decrypted inside each switch), needs hardware support and key agreement (MKA); hides traffic from TAPs on the encrypted link |
| **SSH tunnels / port forwarding** | Application | Quick, ubiquitous | Ad hoc and hard to govern; acceptable for controlled administration, not a general architecture |
| **Application-layer security** (OPC UA security modes, DNP3 Secure Authentication, CIP Security, IEC 62351 for power systems, MQTT over TLS) | Application | End-to-end protection between the actual endpoints | Requires device and software support; may hide payloads from firewalls; complements rather than replaces network tunnels |
| **GRE / L2TPv3 / VXLAN over IPsec** | Encapsulation plus L3 | Carries multicast, routing protocols, or Layer 2 frames | Larger overhead, loop and broadcast risks, more to troubleshoot |
| **Inline encryptors (bump-in-the-wire)** | L2 or L3 | Add encryption in front of legacy devices that cannot do it | Latency, failure and bypass behavior, and management at scale must be planned |

### Architecture Patterns

**Hub-and-spoke site-to-site.** Remote sites (spokes) each hold a tunnel to a hub at the control center, where redundant VPN gateways sit in the industrial DMZ. A firewall then applies policy to decrypted traffic before it reaches the SCADA zone. This keeps remote sites from talking to each other by default and centralizes logging and policy.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img">
<title>Hub-and-Spoke Encrypted Tunnel Design (svg_diagram)</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" />
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Hub-and-Spoke Encrypted Tunnel Design (svg_diagram)</text>
<rect x="20" y="50" width="150" height="90" fill="#e8f5e9" stroke="#2e7d32" />
<text x="95" y="70" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Remote site A</text>
<text x="95" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">RTU, PLC, I/O</text>
<rect x="35" y="100" width="120" height="28" fill="#fdecea" stroke="#c0392b" />
<text x="95" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">VPN firewall</text>
<rect x="20" y="200" width="150" height="90" fill="#e8f5e9" stroke="#2e7d32" />
<text x="95" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Remote site B</text>
<text x="95" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">RTU, PLC, I/O</text>
<rect x="35" y="250" width="120" height="28" fill="#fdecea" stroke="#c0392b" />
<text x="95" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">VPN firewall</text>
<ellipse cx="335" cy="170" rx="90" ry="60" fill="#eeeeee" stroke="#999999" />
<text x="335" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Cellular / WAN /</text>
<text x="335" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Internet</text>
<line x1="155" y1="114" x2="250" y2="150" stroke="#6a1b9a" stroke-width="3" />
<line x1="155" y1="264" x2="250" y2="195" stroke="#6a1b9a" stroke-width="3" />
<line x1="420" y1="155" x2="485" y2="135" stroke="#6a1b9a" stroke-width="3" />
<rect x="470" y="80" width="210" height="150" fill="#fdebd0" stroke="#b9770e" stroke-dasharray="5,3" />
<text x="575" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Industrial DMZ</text>
<rect x="485" y="112" width="180" height="40" fill="#fff8e1" stroke="#b9770e" />
<text x="575" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">VPN hub (HA pair)</text>
<rect x="485" y="170" width="180" height="40" fill="#fff8e1" stroke="#b9770e" />
<text x="575" y="194" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">CA services, log relay</text>
<rect x="470" y="236" width="210" height="8" fill="#c0392b" />
<rect x="470" y="250" width="210" height="50" fill="#e8f5e9" stroke="#2e7d32" />
<text x="575" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">SCADA zone</text>
<text x="20" y="324" font-family="sans-serif" font-size="11" fill="#1a1a1a">Purple: encrypted tunnels. Red: firewall policy applied to decrypted traffic.</text>
</svg>

**Other patterns**

- **Remote-user VPN terminating in the DMZ**, never inside the control network, followed by a brokered, recorded jump-host session.
- **Legacy protocol protection**: tunnel traffic between a site gateway and a control-center gateway so that unauthenticated protocols are not exposed to the carrier network; alternatively use bump-in-the-wire encryptors where devices cannot be re-addressed.
- **Outbound-only cloud connectivity**: devices or gateways initiate TLS connections to a broker, so no inbound ports are opened toward OT.
- **MACsec on exposed links**: encrypt inter-switch or inter-building Ethernet links where physical tapping is plausible, accepting that traffic is decrypted inside each switch.
- **Dual hubs and dual paths** for resilience, with failover time measured against process tolerance.

**Route-based versus policy-based IPsec.** Policy-based tunnels encrypt traffic matching selectors (source and destination subnets); route-based tunnels expose a virtual tunnel interface to the routing table, which is more flexible with dynamic routing and redundancy but needs careful route filtering so unintended prefixes are not carried.

### IPsec Essentials

- **IKEv2** negotiates keys and authenticates peers; prefer it over IKEv1.
- **ESP (Encapsulating Security Payload)** protects the data, providing confidentiality and integrity. AH (Authentication Header) is rarely used.
- **Tunnel mode** encapsulates the whole original IP packet (site-to-site); **transport mode** protects only the payload (host-to-host).
- **NAT traversal** wraps ESP in UDP port 4500 when a NAT device is on the path; IKE uses UDP port 500.
- **Perfect forward secrecy (PFS)** ensures that compromise of a long-term key does not expose past session keys.
- **Dead peer detection (DPD)** notices failed peers; timer settings drive failover speed.

```mermaid
sequenceDiagram
    participant I as Initiator (remote site)
    participant R as Responder (hub)
    I->>R: IKE_SA_INIT with proposals, key exchange, nonce
    R-->>I: IKE_SA_INIT with chosen suite, key exchange, nonce
    Note over I,R: Shared keys derived, IKE channel encrypted
    I->>R: IKE_AUTH with identity, certificate, authentication, child SA request
    R-->>I: IKE_AUTH with identity, certificate, authentication, child SA accepted
    Note over I,R: ESP tunnel established
    I->>R: ESP-protected industrial traffic
    R-->>I: ESP-protected industrial traffic
    I->>R: CREATE_CHILD_SA to rekey before limits
    R-->>I: Informational DPD exchanges while idle
```

### Cryptographic Choices and Key Management

**Algorithms** (consult current guidance; recommendations evolve):

- Prefer authenticated encryption: **AES-GCM** or **ChaCha20-Poly1305**.
- Use **SHA-2** family hashes; avoid MD5 and SHA-1 for new designs.
- Use elliptic-curve Diffie-Hellman (for example P-256, P-384, or X25519) or large MODP groups; avoid legacy small groups.
- Avoid DES, 3DES, RC4, and unauthenticated modes.
- Prefer **IKEv2** with PFS and sensible rekey intervals.

**Authentication**

| Method | Assessment |
| --- | --- |
| Pre-shared keys | Simple, but one leaked or weak key compromises many sites if reused; hard to rotate at scale |
| X.509 certificates | Preferred for fleets: per-device identity, revocation, scalable rotation |
| Hardware-backed keys (TPM or HSM) | Strongest protection for keys on gateways in unattended locations |

**Certificate lifecycle** in OT needs explicit design:

- **Enrollment**: automated protocols (such as SCEP or EST) or controlled manual provisioning for sites with limited connectivity.
- **Renewal before expiry**, with monitoring and alerts; an expired certificate silently drops a site.
- **Revocation** using CRLs or OCSP reachable from remote sites, or short-lived certificates that reduce reliance on revocation.
- **Accurate time**: certificate validity checks fail if gateway clocks drift, so provide trusted time sources at every site.
- **Offline root CA** and a separate issuing CA for operational use.
- **Key backup and recovery** procedures that do not copy private keys unsafely.

**Sequence-number limits.** Without extended sequence numbers, ESP uses a 32-bit counter, so a tunnel carrying $\lambda$ packets per second exhausts the counter after:

$$T_{wrap} = \frac{2^{32}}{\lambda}$$

At $\lambda = 10{,}000$ packets per second, $T_{wrap} = \frac{4{,}294{,}967{,}296}{10{,}000} \approx 429{,}497$ seconds, about 5 days. Rekey intervals must be shorter than this, and high-rate links should use extended sequence numbers where supported.

**Post-quantum considerations.** Standards bodies finalized the first post-quantum key-encapsulation and signature standards in 2024 (for example NIST FIPS 203, ML-KEM), and IKEv2 can carry multiple key exchanges for hybrid classical-plus-post-quantum designs (RFC 9370). Product support varies. [Inference] For OT, the practical relevance is that devices deployed now may remain in service for decades and traffic recorded today could be decrypted later if confidentiality of that data matters long-term; favor crypto-agile gateways whose algorithms can be updated, and prioritize data whose long-term secrecy is genuinely needed.

### Overhead, MTU, and Performance

**Encapsulation overhead.** Every tunneled packet gains headers and a trailer. For ESP in tunnel mode with AES-GCM, the added bytes are approximately an outer IP header (20 bytes), ESP header (8), initialization vector (8), padding and ESP trailer (at least 2), and integrity tag (16), plus 8 bytes if UDP encapsulation for NAT traversal is used. WireGuard adds about 60 bytes over IPv4 (outer IP, UDP, and its own header and tag).

The usable inner MTU is:

$$MTU_{inner} = MTU_{path} - O_{encap}$$

For a 1500-byte path with roughly 65 bytes of worst-case ESP-plus-NAT-T overhead, the inner MTU is about 1435 bytes; many sites configure a conservative value (such as 1400) and **clamp TCP MSS** to avoid fragmentation, since fragmented or dropped packets (when path MTU discovery fails) cause stalls that are hard to diagnose.

**Small-packet inflation.** Industrial polling traffic consists of small packets, so fixed overhead is a large fraction of the total, which matters for metered cellular plans.

**Example**

```python
def esp_gcm_tunnel_len(inner_ip_len: int, nat_t: bool = False) -> int:
    outer_ip, esp_hdr, iv, icv, trailer = 20, 8, 8, 16, 2
    pad = (-(inner_ip_len + trailer)) % 4     # align trailer to 4 bytes
    udp = 8 if nat_t else 0
    return outer_ip + udp + esp_hdr + iv + inner_ip_len + pad + trailer + icv

cases = [("Modbus read request", 52),
         ("Modbus read response (10 regs)", 69)]

for name, inner in cases:
    for nat in (False, True):
        total = esp_gcm_tunnel_len(inner, nat)
        print(f"{name:<32} NAT-T={str(nat):<5} {inner:>3} -> {total:>3} bytes "
              f"(+{(total - inner) / inner:.0%})")
```

**Output**

```text
Modbus read request              NAT-T=False  52 -> 108 bytes (+108%)
Modbus read request              NAT-T=True   52 -> 116 bytes (+123%)
Modbus read response (10 regs)   NAT-T=False  69 -> 124 bytes (+80%)
Modbus read response (10 regs)   NAT-T=True   69 -> 132 bytes (+91%)
```

The inner sizes assume IPv4 and TCP headers plus the Modbus/TCP application data unit; actual overhead varies with cipher, padding rules, and options.

**Latency and failover.** Added delay per direction is approximately:

$$\Delta = T_{enc} + T_{dec} + T_{queue}$$

where encryption and decryption times depend on hardware (dedicated crypto acceleration keeps them small relative to WAN propagation). Failover time for a redundant tunnel is roughly:

$$T_{fail} = T_{detect} + T_{reroute} + T_{establish}$$

With dead peer detection every 10 seconds and three missed probes, detection alone takes about 30 seconds; adding about 2 seconds to re-establish gives roughly 32 seconds. That is acceptable for polled telemetry with long timeouts but may be too slow elsewhere, in which case faster failure detection (for example routing-protocol or link-level mechanisms) is used. MACsec adds only microseconds at line rate, which suits latency-sensitive links, but it protects one hop at a time.

### Configuration Examples

**Example: site-to-site IPsec with certificates (strongSwan `swanctl.conf` style; syntax and options vary by version)**

```text
connections {
  site-a-to-hub {
    version = 2
    local_addrs  = 203.0.113.10
    remote_addrs = 198.51.100.20
    proposals    = aes256gcm16-prfsha384-ecp384
    dpd_delay    = 10s
    rekey_time   = 24h
    fragmentation = yes
    local {
      auth  = pubkey
      certs = site-a.pem
      id    = "C=XX, O=Example Utility, CN=site-a"
    }
    remote {
      auth = pubkey
      id   = "C=XX, O=Example Utility, CN=vpn-hub"
    }
    children {
      scada {
        local_ts      = 10.50.1.0/24
        remote_ts     = 10.20.2.0/24
        esp_proposals = aes256gcm16-ecp384
        mode          = tunnel
        start_action  = start
        dpd_action    = restart
        rekey_time    = 4h
      }
    }
  }
}
```

The traffic selectors (`local_ts` and `remote_ts`) restrict what the tunnel carries to the specific subnets needed, and the addresses shown are documentation ranges.

**Example: WireGuard peer configuration (for environments where its cipher suite is acceptable)**

```text
[Interface]
PrivateKey = <site-a-private-key>
Address = 10.99.0.2/32
ListenPort = 51820
MTU = 1420

[Peer]
PublicKey = <hub-public-key>
Endpoint = 198.51.100.20:51820
AllowedIPs = 10.20.2.0/24
PersistentKeepalive = 25
```

`AllowedIPs` acts as both a routing table and a cryptographic access list, so list only the prefixes required, and still enforce firewall policy on the tunnel interface. `PersistentKeepalive` helps keep NAT and cellular mappings alive for sites behind carrier-grade NAT.

### Interaction with Firewalls and Monitoring

- **Treat the tunnel interface as its own zone** and apply default-deny policy to traffic emerging from it.
- **Inspect after decryption**: place deep packet inspection and IDS sensors on the decrypted side of the VPN gateway, since payloads are opaque on the wire.
- **MACsec and TAPs**: a passive tap on a MACsec-protected link sees only ciphertext; monitor at endpoints or switch mirror ports on the decrypted side.
- **Log tunnel events** (up, down, rekey, authentication failure, certificate errors) to a central SIEM and alert on unexpected changes.
- **Troubleshooting** encrypted links requires captures at both endpoints and an understanding of ESP, NAT-T, and fragmentation behavior.
- **Application-layer encryption** (such as OPC UA with encryption) can hide commands from industrial firewalls; weigh the confidentiality benefit against the loss of command-level visibility.

### Operational Management

- **Standardize configuration templates** per site type, version-controlled and reviewed.
- **Patch VPN gateways promptly**: VPN appliances are common initial-access targets, and OT sites often have long patch cycles.
- **Monitor** tunnel health, certificate expiry dates, rekey failures, throughput, and packet-loss indicators.
- **Test failover** regularly, including hub failure and carrier outages.
- **Plan capacity** for small-packet rates, not only bandwidth, and for cellular data allowances.
- **Control change**: tunnel and policy changes go through change management with rollback procedures, since a mistake can sever a remote site.
- **Out-of-band recovery** (for example a separate management path or on-site procedure) for sites where a misconfigured gateway would otherwise strand operators.
- **Secure provisioning**: avoid shipping gateways with shared default credentials or long-lived embedded keys; use per-device credentials.
- **Decommissioning**: revoke certificates and remove peers when sites close or equipment changes.

### Standards and Guidance

- **NIST SP 800-77 Rev. 1** covers IPsec VPN design and deployment; **SP 800-52 Rev. 2** covers TLS configuration; **SP 800-57** covers key management.
- **NIST SP 800-82 Rev. 3** discusses VPNs and encrypted communications for OT remote access and site connectivity.
- **NIST SP 800-53 Rev. 5** includes transmission confidentiality and integrity (SC-8), cryptographic key management (SC-12), cryptographic protection (SC-13), PKI certificates (SC-17), and session authenticity (SC-23).
- **ISA/IEC 62443-3-3** includes requirements on information confidentiality, use of cryptography, and access via untrusted networks; **IEC 62351** addresses security for power-system communication protocols.
- **IEEE 802.1AE (MACsec)** defines Layer 2 link encryption.
- Where regulations require validated cryptography, check that the VPN product's cryptographic module holds a **FIPS 140-3** (or applicable national) validation for the algorithms and modes actually configured.

### Worked Example: Cellular-Connected Pump Stations

**Scenario.** A water utility connects 40 pump stations to a control center over cellular links. Each station is polled every 5 seconds with a Modbus read of 10 registers. The existing design uses a carrier private network without encryption.

**Design**

1. Deploy **IKEv2 IPsec with per-site certificates** from the utility's PKI, terminating on a **redundant hub pair** in the industrial DMZ.
2. Restrict traffic selectors to the SCADA subnet and each station's subnet; apply **default-deny firewall policy** on the tunnel interfaces so stations cannot reach one another.
3. Provide a local **time source** at each station and monitor certificate expiry.
4. Set **MSS clamping** and a conservative inner MTU; use NAT traversal because the carrier uses NAT.
5. Configure dead peer detection and a secondary hub, accepting about 30 seconds of failover for this polled telemetry.
6. Log tunnel events and decrypted flows to the SIEM; place passive monitoring on the decrypted side.

**Data usage estimate.** Each poll uses one request and one response. Unencrypted, the IP packets are 52 and 69 bytes, 121 bytes per poll. With ESP and NAT traversal they become 116 and 132 bytes, 248 bytes per poll. At one poll every 5 seconds there are 17,280 polls per day.

**Output**

| Quantity | Unencrypted | IPsec with NAT-T |
| --- | --- | --- |
| Bytes per poll cycle | 121 | 248 |
| Bytes per day per site | 2,090,880 | 4,285,440 |
| Approximate data per site per 30 days | 62.7 MB | 128.6 MB |
| Approximate data for 40 sites per 30 days | 2.5 GB | 5.1 GB |

Encryption roughly doubles data usage for this small-packet pattern, before keepalives and rekeying. The estimate guides cellular plan sizing and shows why polling intervals or report-by-exception designs matter.

### Common Pitfalls

- Assuming a VPN provides **access control**: a flat tunnel between a remote site and the control network lets any compromised endpoint reach everything behind it.
- Terminating remote-user VPNs **inside the OT network** instead of in the DMZ.
- **Split tunneling** on devices that also touch OT networks, bridging untrusted networks into OT.
- Reusing **one pre-shared key** across many sites, or leaving defaults.
- **Expired certificates** or clock drift silently dropping tunnels.
- Ignoring **MTU and fragmentation**, causing intermittent stalls that look like application faults.
- Forgetting that encryption **blinds monitoring** and not placing sensors on the decrypted side.
- **Unpatched VPN appliances** exposed to the Internet.
- Slow failover settings that do not match process tolerance, or no tested failover at all.
- Overlooking that **MACsec is hop-by-hop** and does not protect traffic inside switches.
- Using weak or legacy algorithms and groups for compatibility without a plan to retire them.
- Treating private carrier networks as inherently trustworthy without assessing the risk.

**Conclusion**

VPNs and encrypted tunnels let OT operators move industrial traffic safely across networks they do not control, but they are only one component of a secure design. Effective deployments choose the right layer (MACsec, IPsec, TLS-based or application-layer security), terminate tunnels in a controlled zone with firewall policy applied to decrypted traffic, manage certificates and time rigorously, account for overhead and failover behavior in small-packet industrial traffic, and preserve monitoring visibility. Operated with patch discipline and tested recovery, they provide confidentiality, integrity, and authentication without compromising availability or safety.

**Related Topics**

- Secure remote access and jump hosts
- Industrial DMZ architecture
- Network segmentation and zones and conduits
- Industrial firewalls and deep packet inspection
- PKI and certificate lifecycle management for OT
- MACsec and Layer 2 security for industrial Ethernet
- Application-layer security for industrial protocols (OPC UA, CIP Security, DNP3-SA, IEC 62351)
- Cellular and private wireless connectivity for OT
- Post-quantum cryptography and crypto agility
- Unidirectional gateways and data diodes