## CIP Security


### Introduction

CIP Security is the ODVA-defined extension of the Common Industrial Protocol that adds authentication, integrity, and confidentiality to CIP communications over EtherNet/IP. It secures both **explicit messaging** (over TCP, using **TLS**) and **implicit I/O messaging** (over UDP, using **DTLS**), and it adds a set of CIP objects for managing identities, certificates, keys, and access authorization. It is specified in the CIP Networks Library, **Volume 8: CIP Security**, and is designed to complement network-level defenses (segmentation, firewalls) as part of a defense-in-depth strategy aligned with **IEC 62443**.

**Refresher: Common Industrial Protocol (CIP).** CIP is an object-oriented, media-independent application protocol defining objects, services, and device profiles, with explicit (request/response) and implicit (cyclic producer/consumer) messaging.

**Refresher: TLS and DTLS.** Transport Layer Security (TLS) provides an authenticated, encrypted, integrity-protected channel over TCP. Datagram TLS (DTLS) adapts the same handshake and record protection to UDP, adding sequence numbers and retransmission handling for the handshake.

**Refresher: X.509 certificates and PKI.** An X.509 certificate binds a public key to an identity and is signed by a certificate authority (CA). A public key infrastructure (PKI) manages issuance, distribution, validation, and revocation of certificates.

### Key Points

- Standard EtherNet/IP has **no built-in authentication or encryption**; CIP Security adds these at the transport layer without changing the CIP application model
- Explicit messaging uses **TLS on TCP port 2221**; implicit I/O uses **DTLS on UDP port 2221** for the handshake and then protects I/O traffic [Inference: port assignments and how secured I/O datagrams are carried should be confirmed against the current Volume 8 and device documentation]
- Authentication uses **X.509 certificates** or **pre-shared keys (PSK)**; certificate-based deployment is the more scalable option
- Security services are grouped into **profiles**, so a device declares which capabilities it supports (for example, EtherNet/IP Confidentiality, Integrity, Authorization, Resource-based Access Control)
- Management is done through CIP objects such as the **CIP Security Object**, **EtherNet/IP Security Object**, **Certificate Management Object**, and **Identity Management Object** [Unverified: exact class codes and object names vary by edition]
- Protection is **peer-to-peer at the connection level**: each connection is authenticated, and data can be integrity-protected only or integrity-protected and encrypted
- CIP Security protects against **intentional attacks** (spoofing, tampering, eavesdropping); it is distinct from **CIP Safety**, which protects against accidental communication errors
- Cryptographic processing adds CPU load and latency, which can limit achievable RPIs on constrained devices [Inference: impact depends on hardware]

### Threat Model and Security Goals

| Threat | Description | CIP Security Mitigation |
| --- | --- | --- |
| Eavesdropping | Capturing process data or configuration on the network | Encryption via TLS/DTLS cipher suites |
| Tampering | Modifying commands, setpoints, or firmware in transit | Message authentication codes (integrity protection) |
| Spoofing / masquerading | Impersonating a controller or device | Mutual authentication using certificates or PSKs |
| Replay | Resending captured valid messages | Sequence numbers and record-layer replay protection |
| Unauthorized access | A valid but unprivileged peer issuing sensitive services | Authorization profiles and resource-based access control |
| Rogue devices | Untrusted device joining the network | Identity provisioning and certificate validation |
| Denial of service | Flooding a device with connection attempts | Not fully addressed; network-level controls are still required |

Availability is the weakest area of coverage, so segmentation, rate limiting, and monitoring remain necessary.

### Architecture

```mermaid
flowchart TB
    subgraph APP["CIP Application Layer"]
        A1["Objects, services, assemblies"]
    end
    subgraph SEC["CIP Security Layer"]
        S1["Authentication - certificates or PSK"]
        S2["Authorization - profiles, access control"]
        S3["Integrity and confidentiality"]
    end
    subgraph TRANS["Secured Transport"]
        T1["TLS over TCP - explicit"]
        T2["DTLS over UDP - implicit"]
    end
    subgraph NET["IP and Ethernet"]
        N1["IPv4 / IEEE 802.3"]
    end
    APP --> SEC --> TRANS --> NET
```

| Layer | Responsibility |
| --- | --- |
| CIP application | Unchanged object model, services, and connections |
| CIP Security services | Identity, authentication, authorization, and key/certificate management |
| TLS / DTLS | Handshake, key exchange, record protection |
| IP / Ethernet | Unchanged transport |

### Security Profiles

Devices advertise support for one or more profiles. Profiles let a product implement only what it needs.

| Profile | Purpose |
| --- | --- |
| EtherNet/IP Confidentiality | Encrypts EtherNet/IP traffic using TLS/DTLS with encrypting cipher suites |
| EtherNet/IP Integrity | Provides authentication and integrity without confidentiality (null-encryption suites) |
| CIP Authorization | Restricts which services and objects an authenticated identity may access |
| Resource-based Access Control | Applies permissions to specific resources |
| Pull Model Device Configuration | Lets a device retrieve configuration or credentials from a server [Unverified: profile names and scope vary by edition] |

The profile list reflects commonly published categories and should be verified against the current Volume 8.

### Authentication Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Pre-shared key (PSK)** | A shared secret installed on both peers (identified by a PSK identity) | Simple; low computational cost; no PKI required | Key distribution and rotation are manual; scaling is poor; compromise of one device exposes the key relationship |
| **X.509 certificates** | Each device holds a certificate and private key; peers validate against a trusted CA | Scales to many devices; supports revocation and expiry; per-device identity | Requires PKI and lifecycle management; heavier handshake |

Certificate-based deployment is generally preferred for larger systems, while PSK suits small or constrained installations.

#### Certificate Contents Relevant to CIP

| Field | Use |
| --- | --- |
| Subject / Common Name | Device or user identity |
| Subject Alternative Name | May carry IP address or device identifiers |
| Public key | Used for the handshake |
| Issuer | The CA that signed the certificate |
| Validity period | Start and end dates |
| Key usage | Restricts allowed operations |
| Serial number | Identifies the certificate for revocation |

### Handshake and Session Establishment

```mermaid
sequenceDiagram
    participant O as Originator
    participant T as Target
    O->>T: TLS ClientHello (supported cipher suites)
    T-->>O: ServerHello, Certificate, CertificateRequest
    O->>T: Certificate, key exchange, Finished
    T-->>O: Finished
    Note over O,T: Mutual authentication complete, session keys derived
    O->>T: CIP explicit request (encrypted and authenticated)
    T-->>O: CIP explicit response
    O->>T: Forward_Open over secure channel
    T-->>O: Forward_Open reply
    Note over O,T: I/O then flows using DTLS-protected UDP
```

Key points about the handshake:

- **Mutual authentication** is typical: both sides present credentials
- Session keys are derived per session, so compromise of one session does not directly expose another when forward-secret key exchange is used [Inference: depends on the negotiated cipher suite]
- Session resumption may be supported to reduce handshake overhead on reconnection
- The handshake happens before, or as a prerequisite to, establishing CIP connections such as I/O

### Protection of Explicit and Implicit Traffic

| Aspect | Explicit Messaging | Implicit I/O |
| --- | --- | --- |
| Transport | TCP | UDP |
| Secure protocol | TLS | DTLS |
| Handshake reliability | Provided by TCP | DTLS retransmission timers |
| Typical impact | Slightly slower sessions and larger messages | Added per-packet overhead and processing; must fit RPI |
| Multicast | Not applicable | Constrained; DTLS is fundamentally point-to-point, so secured multicast I/O support is limited [Unverified: product-dependent] |

Per-packet overhead for DTLS records includes a record header, explicit sequence number, and an authentication tag, on the order of tens of bytes depending on the cipher suite.

$$\text{Secured frame size} \approx \text{Plain frame} + \text{Record header} + \text{Auth tag} + \text{IV (if applicable)}$$

**Worked example.** With a 60-byte plain payload and roughly 13 bytes of DTLS record header plus 16 bytes of authentication tag, the datagram grows by about 29 bytes, or roughly 48% of the payload. At a 5 ms RPI this increases bandwidth modestly, but for many small I/O connections the CPU cost of encryption matters more than the extra bytes.

### Cipher Suites and Cryptography

Cipher suites are negotiated during the handshake. Typical suite families in CIP Security deployments:

| Component | Examples |
| --- | --- |
| Key exchange | ECDHE (elliptic-curve Diffie-Hellman ephemeral) with ECDSA or RSA authentication |
| Symmetric encryption | AES-128 or AES-256 in GCM or CCM mode |
| Integrity | Authenticated encryption (AEAD), or HMAC-SHA-256 in integrity-only profiles |
| PSK variants | PSK-based suites for pre-shared key deployments |

Supported suites depend on the device and specification edition, so confirm against the product documentation [Unverified: mandatory and optional suites vary by edition]. Integrity-only ("null encryption") suites protect against tampering but leave data readable, which can be a deliberate trade-off where traffic inspection by network security tools is required.

### CIP Security Objects

| Object | Purpose |
| --- | --- |
| CIP Security Object | Reports which security profiles the device supports and their state |
| EtherNet/IP Security Object | Configures TLS/DTLS behavior: enabled ports, allowed cipher suites, trusted authorities, PSK lists, and certificate references |
| Certificate Management Object | Handles device certificates and trust anchors: certificate signing requests (CSR), installation, and status |
| Identity Management Object | Tracks identities for authorization decisions [Unverified: name and scope] |
| File Object | Used to transfer certificate and configuration files |

Object class codes, attribute numbers, and services are defined in Volume 8 and vary between editions.

### Device Commissioning and Lifecycle

A typical certificate-based provisioning flow:

1. **Factory/out-of-box state.** The device ships with a device identity (often a manufacturer-installed certificate) and no trust relationship to the site.
2. **Claim the device.** A security configuration tool (or a trusted controller) authenticates to the device and takes ownership, often using the manufacturer identity.
3. **Establish trust.** The tool installs the site CA certificate as a trust anchor.
4. **Enroll credentials.** The device generates a key pair and a CSR; the site CA signs it and the tool installs the resulting certificate.
5. **Configure policy.** Enable secured ports, choose profiles and cipher suites, and configure authorization.
6. **Operate.** Connections are authenticated and protected; certificates are monitored for expiry.
7. **Renew and rotate.** Certificates and PSKs are refreshed before expiry.
8. **Revoke and decommission.** Compromised or retired devices have credentials revoked, and the device is reset to a factory state.

| Lifecycle Issue | Consideration |
| --- | --- |
| Certificate expiry | An expired certificate can stop communication; track expiry dates and automate renewal where possible |
| Time dependence | Certificate validity checks need a reasonable clock; devices without a real-time clock may need special handling [Inference: implementation-dependent] |
| Revocation | Certificate revocation lists (CRL) or OCSP may be limited on constrained devices; short-lived certificates or tool-based removal of trust are alternatives |
| Device replacement | A new device needs credentials enrolled before joining |
| Backups | Private keys must be protected and typically never exported |

### Authorization

Authentication proves who a peer is; **authorization** decides what it may do.

| Mechanism | Description |
| --- | --- |
| Identity-based permissions | Rights assigned per authenticated identity (for example, the certificate subject) |
| Service/object restrictions | Limit which CIP services (such as Set_Attribute, Reset, Forward_Open) may be invoked on which objects |
| Role separation | Distinguish engineering, operator, and monitoring roles |
| Resource-based access control | Permissions attached to particular resources such as files or objects |

**Example policy.** A monitoring host may be permitted only Get_Attribute_Single and Read_Tag, while an engineering workstation may also write parameters and download firmware, and only the production controller may open I/O connections to a drive.

### Deployment Architecture

| Design Element | Guidance |
| --- | --- |
| Zones and conduits | Group devices by function and criticality (IEC 62443); place firewalls or industrial DMZs between zones |
| Certificate authority | Host on a hardened system, in a manufacturing DMZ or the enterprise zone; keep the root offline if possible |
| Security tooling | Use a configuration tool from the controller vendor or a dedicated industrial security manager |
| Mixed environments | Legacy devices without CIP Security remain; protect them with segmentation, firewalls, or security gateways |
| Ports | Permit TCP/UDP 2221 (secured) and remove unneeded exposure of 44818 and 2222 where all devices are secured [Inference: port use depends on the mix of secured and unsecured devices] |
| Monitoring | Passive monitoring may lose visibility into encrypted traffic; integrity-only profiles or mirrored decrypting sensors can retain some inspection |

```mermaid
flowchart TB
    subgraph ENT["Enterprise Zone"]
        CA["Certificate Authority / Security Manager"]
    end
    subgraph DMZ["Industrial DMZ"]
        FW["Firewall"]
    end
    subgraph CELL["Cell / Area Zone"]
        PLC["Controller - CIP Security"]
        HMI["HMI - CIP Security"]
        DRV["Drive - CIP Security"]
        LEG["Legacy device - no CIP Security"]
        GW["Security gateway / firewall"]
    end
    CA --> FW --> PLC
    PLC <--> DRV
    PLC <--> HMI
    PLC --> GW --> LEG
```

### Example

**Example: Inspecting a device's TLS endpoint with Python**

The following sketch connects to a device's secured EtherNet/IP port and reports the negotiated TLS parameters and the certificate subject. It uses the standard `ssl` module and does not implement any CIP messaging. Run it only against devices you are authorized to test.

```python
import socket
import ssl

HOST = "192.168.1.50"
PORT = 2221           # secured EtherNet/IP port (verify for the device)

ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
ctx.minimum_version = ssl.TLSVersion.TLSv1_2
ctx.load_verify_locations(cafile="site_ca.pem")   # site CA certificate
ctx.load_cert_chain(certfile="client.pem", keyfile="client.key")  # client identity for mutual auth
ctx.check_hostname = False     # devices are often identified by IP or CN rather than DNS names

with socket.create_connection((HOST, PORT), timeout=5) as raw:
    with ctx.wrap_socket(raw, server_hostname=HOST) as tls:
        print("TLS version:", tls.version())
        print("Cipher:", tls.cipher())
        cert = tls.getpeercert()
        print("Subject:", cert.get("subject"))
        print("Not after:", cert.get("notAfter"))
```

**Output**

```plaintext
TLS version: TLSv1.2
Cipher: ('ECDHE-ECDSA-AES128-GCM-SHA256', 'TLSv1.2', 128)
Subject: ((('commonName', 'PLC-01'),),)
Not after: Jun  1 12:00:00 2028 GMT
```

Values are illustrative. Real devices may require specific cipher suites, may offer only TLS 1.2 or later versions depending on firmware, and may reject clients whose certificates lack the required identity or authorization. Setting `check_hostname = False` is shown for devices identified by IP address, and certificate chain validation still occurs through the loaded CA.

**Example: Monitoring certificate expiry**

```python
import ssl
import socket
from datetime import datetime, timezone

def days_until_expiry(host, port, cafile):
    ctx = ssl.create_default_context(cafile=cafile)
    ctx.check_hostname = False
    with socket.create_connection((host, port), timeout=5) as raw:
        with ctx.wrap_socket(raw, server_hostname=host) as tls:
            cert = tls.getpeercert()
    not_after = datetime.strptime(cert["notAfter"], "%b %d %H:%M:%S %Y %Z").replace(tzinfo=timezone.utc)
    return (not_after - datetime.now(timezone.utc)).days

for ip in ["192.168.1.50", "192.168.1.51"]:
    try:
        d = days_until_expiry(ip, 2221, "site_ca.pem")
        flag = "RENEW SOON" if d < 60 else "ok"
        print(f"{ip}: {d} days remaining ({flag})")
    except Exception as e:
        print(f"{ip}: check failed ({e})")
```

**Output**

```plaintext
192.168.1.50: 612 days remaining (ok)
192.168.1.51: 41 days remaining (RENEW SOON)
```

A device that requires client certificates may refuse this connection without a valid client identity, in which case the check reports a failure rather than an expiry value.

### Performance Considerations

| Factor | Effect |
| --- | --- |
| Handshake cost | Public-key operations are expensive on small processors; large numbers of simultaneous reconnects (for example after a power event) can cause delays |
| Per-packet crypto | Encryption and authentication add latency and CPU load on each I/O packet |
| Hardware acceleration | Devices with AES or crypto engines handle higher rates |
| RPI limits | Secured connections may support longer minimum RPIs than unsecured ones on the same device |
| Connection count | Secured sessions consume memory, so maximum connection counts may be lower |
| Packet size | Record overhead reduces the usable payload per frame |

Verify the maximum RPI and connection counts with security enabled in the vendor's documentation, because published limits often assume unsecured operation.

### Comparison with Related Security Approaches

| Approach | Layer | Protects | Notes |
| --- | --- | --- | --- |
| CIP Security | Application/transport (TLS/DTLS) | Confidentiality, integrity, authentication of CIP traffic | End-to-end between CIP peers |
| Network segmentation and firewalls | Network | Access to zones | Complementary; does not authenticate individual messages |
| VPN / IPsec | Network | Tunnels between sites or hosts | Coarser than per-connection CIP authentication |
| MACsec (IEEE 802.1AE) | Data link | Hop-by-hop link encryption | Requires supporting switches and NICs |
| OPC UA security | Application | Secures OPC UA sessions | Different protocol family; often used at the plant-to-enterprise boundary |
| CIP Safety | Application | Detects accidental communication errors | Not a cybersecurity mechanism |

### Interaction with Other CIP Features

| Feature | Interaction |
| --- | --- |
| **CIP Safety** | Can be combined; CIP Security protects configuration and transport, while CIP Safety retains its own error detection. Combined support depends on product and edition [Unverified] |
| **CIP Motion / CIP Sync** | Secured motion connections add processing and jitter risk; PTP messages themselves are generally not protected by CIP Security |
| **Multicast I/O** | Limited support for secured multicast; unicast is generally used when security is enabled |
| **Device Level Ring** | Ring recovery is a Layer 2 mechanism; secured sessions may need to reconnect if recovery exceeds timeouts |
| **Discovery (ListIdentity)** | Unauthenticated discovery on port 44818 may remain available, exposing identity information unless filtered |

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| TLS handshake fails | No shared cipher suite, untrusted CA, expired certificate, or clock error | Compare configured suites and trust anchors; check validity dates and device time |
| Handshake succeeds but CIP requests are rejected | Authorization profile denies the identity or service | Review permissions for the authenticated identity |
| I/O connections fail to open after enabling security | DTLS handshake blocked, firewall not allowing port 2221, or unsupported profile | Open required ports; confirm profile support on both devices |
| Intermittent I/O faults with security on | CPU saturation, RPI too aggressive, reconnection storms | Lengthen RPI; stagger startup; check device load |
| Device unreachable after certificate renewal | Trust anchor mismatch or wrong certificate installed | Verify chain and identity; use the tool's recovery procedure |
| Replaced device will not join | No credentials provisioned | Enroll the new device through the security tool |
| PSK mismatch | Identity or key differs between peers | Re-provision the PSK on both sides |
| Cannot inspect traffic | Encryption hides payloads | Use integrity-only profile where acceptable, or place monitoring at endpoints |

Wireshark can show TLS handshakes with the `tls` filter (and `dtls` for UDP). Payloads are encrypted unless session keys are supplied to the dissector, and CIP dissection of secured traffic is unavailable without decryption.

### Best Practices

1. Adopt certificate-based authentication with a documented PKI for all but the smallest systems.
2. Protect the CA and private keys, keeping the root CA offline where practical.
3. Track certificate expiry with monitoring and a renewal procedure before deadlines.
4. Apply least-privilege authorization by identity and role.
5. Disable unneeded services and unsecured ports when all peers support CIP Security.
6. Use segmentation and firewalls in addition to CIP Security, especially for legacy devices.
7. Test performance and reconnect behavior with security enabled before commissioning.
8. Log and monitor authentication failures and configuration changes.
9. Plan for device replacement and credential recovery in maintenance procedures.
10. Align the program with IEC 62443 requirements and risk assessment results.

### Conclusion

CIP Security brings authentication, integrity, and optional confidentiality to EtherNet/IP by layering TLS for explicit messaging and DTLS for implicit I/O beneath an unchanged CIP application model, and by adding objects and profiles for identity, certificates, and authorization. Effective use depends on operating a certificate lifecycle, defining authorization policy, validating performance on the target devices, and combining the protocol with network segmentation and monitoring. It addresses intentional attacks on communications and is separate from CIP Safety, which addresses accidental errors, so systems that need both must design and verify each independently.

### Related Topics

- CIP Security Object, EtherNet/IP Security Object, and Certificate Management Object attributes
- TLS 1.2/1.3 and DTLS handshake details
- X.509 certificates, certificate signing requests, and PKI operations
- Pre-shared key provisioning and rotation
- Authorization profiles and resource-based access control
- IEC 62443 zones, conduits, and security levels
- Industrial DMZ architecture and firewall rule design
- Passive monitoring and industrial intrusion detection for CIP
- CIP Safety combined with CIP Security
- Securing legacy EtherNet/IP devices with gateways and segmentation