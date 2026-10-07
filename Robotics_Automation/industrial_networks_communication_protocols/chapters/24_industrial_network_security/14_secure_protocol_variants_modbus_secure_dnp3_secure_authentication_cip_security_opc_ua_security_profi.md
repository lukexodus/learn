## Secure Protocol Variants (Modbus Secure, DNP3 Secure Authentication, CIP Security, OPC UA Security, PROFINET Security)


### Overview

Most industrial protocols were designed for closed networks where reachability implied trust. Classic Modbus/TCP, DNP3, EtherNet/IP and CIP, and PROFINET RT carry no authentication of the sender, no integrity protection, and no per-operation authorization. Anyone who can reach the device can usually read process data, write setpoints, change configuration, or download logic.

Each protocol family has since gained a **secure variant**, an extension or profile that adds cryptographic protection to the protocol itself:

| Protocol Family | Secure Variant | Core Idea |
| --- | --- | --- |
| **Modbus/TCP** | Modbus/TCP Security ("Modbus Secure") | Run the unchanged Modbus application protocol inside mutually authenticated TLS, with a role carried in the client certificate |
| **DNP3** | Secure Authentication (SAv5 in IEEE 1815-2012; earlier SAv2) | Challenge-response with HMAC over *critical* operations, using managed update and session keys |
| **EtherNet/IP and CIP** | CIP Security (ODVA) | TLS for TCP and DTLS for UDP, with certificates or pre-shared keys, plus profiles for integrity, confidentiality, user authentication, and authorization |
| **OPC UA** | Built-in security model | Application-instance certificates, a secure channel with signing and encryption, user identity tokens, and role-based permissions |
| **PROFINET** | PROFINET Security Classes 1, 2, and 3 (PI) | Layered robustness, then integrity and authenticity, then confidentiality, introduced step by step into the specification |

**Key Points**

- Secure variants protect the *protocol conversation*. They complement network segmentation, firewalls, and monitoring and do not replace them.
- The designs fall into three styles: transport-layer security wrapped around the protocol (Modbus Security, CIP Security, OPC UA over HTTPS), application-layer authentication inside the protocol (DNP3 SA, OPC UA Secure Conversation), and security integrated into the protocol's own framing (PROFINET Security Classes 2 and 3).
- Every secure variant that uses certificates or keys creates a lifecycle problem: enrollment, trust lists, rotation, revocation, and expiry. Protocol security without key management does not hold up in operation.
- Deployments are almost always mixed. Legacy devices without secure variants remain, so compensating controls (gateways, segmentation, allow-listing) are part of the design.
- Product support, profile versions, cipher-suite lists, and default behaviors vary by vendor and firmware. Treat the specifics below as representative and verify them against current specifications and product documentation.

---

### Why Legacy Protocols Need Secure Variants

| Threat | Legacy Behavior | What a Secure Variant Adds |
| --- | --- | --- |
| **Spoofed commands** | Any host can send a valid write or operate request | Sender authentication (certificate, HMAC, or key possession) |
| **Message tampering** | Man-in-the-middle can alter register values or control points | Integrity protection (HMAC, AEAD tag, or signature) |
| **Replay** | A captured valid command can be re-sent | Nonces, challenge sequence numbers, or record sequence numbers |
| **Eavesdropping** | Process values, configuration, and credentials travel in cleartext | Encryption of payloads (optional in some variants) |
| **Unauthorized operations** | Any connected client can use any function | Role- or permission-based authorization |
| **Rogue server or controller** | Clients trust whichever host answers | Mutual authentication of both ends |
| **Unattributable actions** | No identity to log | Authenticated identities for audit trails |

**Network-isolation caveat.** Segmentation limits who can *reach* a device, but it does not tell the device *who* is acting. A compromised engineering workstation inside the permitted zone can still issue valid-looking commands. Secure variants narrow this gap by tying commands to identities and keys.

---

### Security Building Blocks

#### Keyed Message Authentication

A message authentication code (MAC) lets a receiver verify that a message came from a holder of a shared key and was not altered. HMAC over a hash function $H$, with key $K$ and message $M$:

$$\text{HMAC}(K,M)=H\big((K'\oplus opad)\,\|\,H((K'\oplus ipad)\,\|\,M)\big)$$

Protocols often *truncate* the tag to $t$ bits to save bandwidth. An attacker guessing the tag succeeds with probability per attempt of:

$$P_{forge}=2^{-t}$$

For a 64-bit truncated tag, $P_{forge}=2^{-64}$ per attempt. This is acceptable if the receiver counts authentication failures and raises an alarm or disables the channel, as DNP3 SA does.

#### Key Derivation (Pseudo-Random Function)

Protocols that derive session keys from nonces commonly use an HMAC-based expansion (the TLS 1.2 and OPC UA style $P\_hash$):

$$A(0)=seed,\qquad A(i)=\text{HMAC}(secret,\ A(i-1))$$



$$P_{hash}(secret,seed)=\text{HMAC}(secret,\ A(1)\|seed)\ \|\ \text{HMAC}(secret,\ A(2)\|seed)\ \|\ \dots$$

Output is truncated to the key material length needed (signing key, encryption key, initialization vector).

#### Authenticated Encryption and Record Overhead

Modern TLS and DTLS suites use authenticated encryption (AES-GCM, AES-CCM, ChaCha20-Poly1305), which gives confidentiality and integrity in one operation. The cost for small industrial payloads is *expansion*:

$$L_{wire}=L_{app}+L_{hdr}+L_{nonce}+L_{tag}+L_{pad}$$



$$\text{expansion}=\frac{L_{wire}}{L_{app}}$$

**Worked example.** A Modbus "Read Holding Registers" response for 10 registers carries a 7-byte MBAP header, 1 function code byte, 1 byte count, and 20 data bytes: $L_{app}=29$ bytes. In a TLS 1.2 AES-128-GCM record, overhead is a 5-byte record header, an 8-byte explicit nonce, and a 16-byte tag, or 29 bytes. Then $L_{wire}=58$ bytes and the expansion is $58/29=2.0$. With TLS 1.3 and AES-GCM (5-byte header, 1 content-type byte, 16-byte tag) the overhead is 22 bytes. Ethernet, IP, and TCP headers add further constant cost, so the percentage increase on the wire is smaller than the figure above, but it matters for cyclic I/O at short update intervals and for narrow-bandwidth links.

#### Handshake Cost

A full handshake adds connection setup latency and CPU load on constrained controllers. With $N$ peers reconnecting after a power cycle, $P$ handshakes the device can process in parallel, round-trip time $RTT$, and per-handshake cryptographic time $t_{crypto}$:

$$T_{total}\approx\left\lceil\frac{N}{P}\right\rceil\cdot\big(k\cdot RTT+t_{crypto}\big)$$

where $k$ is the number of round trips in the handshake ($k=2$ for a full TLS 1.2 handshake, $k=1$ for TLS 1.3). **Example:** $N=60$, $P=4$, $RTT=2\ \text{ms}$, $k=2$, $t_{crypto}=150\ \text{ms}$ gives $15\times154\ \text{ms}\approx2.3\ \text{s}$ to bring every secured connection back after a restart. [Inference] Real controllers differ widely in crypto acceleration and in the number of concurrent secured connections they support, so measure on the actual hardware.

#### Where Security Sits in the Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 390" width="900" height="390" font-family="Arial, Helvetica, sans-serif" font-size="11">
<text x="450" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">Placement of Security in Secure Protocol Variants (svg_diagram)</text>
<rect x="20" y="40" width="164" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="102" y="62" text-anchor="middle" font-weight="bold" fill="#111">Modbus Security</text>
<rect x="194" y="40" width="164" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="276" y="62" text-anchor="middle" font-weight="bold" fill="#111">DNP3 SAv5</text>
<rect x="368" y="40" width="164" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="450" y="62" text-anchor="middle" font-weight="bold" fill="#111">CIP Security</text>
<rect x="542" y="40" width="164" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="624" y="62" text-anchor="middle" font-weight="bold" fill="#111">OPC UA Security</text>
<rect x="716" y="40" width="164" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="798" y="62" text-anchor="middle" font-weight="bold" fill="#111">PROFINET Security</text>
<rect x="20" y="85" width="164" height="50" rx="6" fill="#f4f4f4" stroke="#555" />
<text x="102" y="106" text-anchor="middle" fill="#111">Modbus PDU in MBAP ADU</text>
<text x="102" y="122" text-anchor="middle" fill="#111">(unchanged)</text>
<rect x="194" y="85" width="164" height="50" rx="6" fill="#f4f4f4" stroke="#555" />
<text x="276" y="106" text-anchor="middle" fill="#111">DNP3 application layer</text>
<text x="276" y="122" text-anchor="middle" fill="#111">objects and function codes</text>
<rect x="368" y="85" width="164" height="50" rx="6" fill="#f4f4f4" stroke="#555" />
<text x="450" y="106" text-anchor="middle" fill="#111">CIP over EtherNet/IP</text>
<text x="450" y="122" text-anchor="middle" fill="#111">explicit and implicit I/O</text>
<rect x="542" y="85" width="164" height="50" rx="6" fill="#f4f4f4" stroke="#555" />
<text x="624" y="106" text-anchor="middle" fill="#111">UA services</text>
<text x="624" y="122" text-anchor="middle" fill="#111">Read, Write, Call, Subscribe</text>
<rect x="716" y="85" width="164" height="50" rx="6" fill="#f4f4f4" stroke="#555" />
<text x="798" y="106" text-anchor="middle" fill="#111">RT / IRT cyclic data</text>
<text x="798" y="122" text-anchor="middle" fill="#111">acyclic RPC, DCP</text>
<rect x="20" y="145" width="164" height="90" rx="6" fill="#fef3e0" stroke="#c77700" stroke-width="2" />
<text x="102" y="166" text-anchor="middle" font-weight="bold" fill="#111">Security: TLS 1.2+</text>
<text x="102" y="184" text-anchor="middle" fill="#111">Mutual X.509 auth</text>
<text x="102" y="200" text-anchor="middle" fill="#111">Role in certificate</text>
<text x="102" y="216" text-anchor="middle" fill="#111">TCP port 802</text>
<rect x="194" y="145" width="164" height="90" rx="6" fill="#fef3e0" stroke="#c77700" stroke-width="2" />
<text x="276" y="166" text-anchor="middle" font-weight="bold" fill="#111">Security: in-protocol</text>
<text x="276" y="184" text-anchor="middle" fill="#111">Challenge / HMAC</text>
<text x="276" y="200" text-anchor="middle" fill="#111">Update + session keys</text>
<text x="276" y="216" text-anchor="middle" fill="#111">Objects g120 and g121</text>
<rect x="368" y="145" width="164" height="90" rx="6" fill="#fef3e0" stroke="#c77700" stroke-width="2" />
<text x="450" y="166" text-anchor="middle" font-weight="bold" fill="#111">Security: TLS and DTLS</text>
<text x="450" y="184" text-anchor="middle" fill="#111">Certificates or PSK</text>
<text x="450" y="200" text-anchor="middle" fill="#111">Security profiles</text>
<text x="450" y="216" text-anchor="middle" fill="#111">Port 2221</text>
<rect x="542" y="145" width="164" height="90" rx="6" fill="#fef3e0" stroke="#c77700" stroke-width="2" />
<text x="624" y="166" text-anchor="middle" font-weight="bold" fill="#111">Security: UASC or TLS</text>
<text x="624" y="184" text-anchor="middle" fill="#111">App certificates</text>
<text x="624" y="200" text-anchor="middle" fill="#111">User identity tokens</text>
<text x="624" y="216" text-anchor="middle" fill="#111">Role permissions</text>
<rect x="716" y="145" width="164" height="90" rx="6" fill="#fef3e0" stroke="#c77700" stroke-width="2" />
<text x="798" y="166" text-anchor="middle" font-weight="bold" fill="#111">Security Classes 1-3</text>
<text x="798" y="184" text-anchor="middle" fill="#111">SC1: robustness</text>
<text x="798" y="200" text-anchor="middle" fill="#111">SC2: integrity, authenticity</text>
<text x="798" y="216" text-anchor="middle" fill="#111">SC3: confidentiality</text>
<rect x="20" y="245" width="164" height="40" rx="6" fill="#e9f7ec" stroke="#2f855a" />
<text x="102" y="270" text-anchor="middle" fill="#111">TCP</text>
<rect x="194" y="245" width="164" height="40" rx="6" fill="#e9f7ec" stroke="#2f855a" />
<text x="276" y="270" text-anchor="middle" fill="#111">TCP, UDP, or serial</text>
<rect x="368" y="245" width="164" height="40" rx="6" fill="#e9f7ec" stroke="#2f855a" />
<text x="450" y="270" text-anchor="middle" fill="#111">TCP and UDP</text>
<rect x="542" y="245" width="164" height="40" rx="6" fill="#e9f7ec" stroke="#2f855a" />
<text x="624" y="270" text-anchor="middle" fill="#111">TCP, HTTPS, WebSockets</text>
<rect x="716" y="245" width="164" height="40" rx="6" fill="#e9f7ec" stroke="#2f855a" />
<text x="798" y="270" text-anchor="middle" fill="#111">Layer 2 and UDP</text>
<rect x="20" y="295" width="860" height="36" rx="6" fill="#f3e8fb" stroke="#6b46c1" />
<text x="450" y="318" text-anchor="middle" fill="#111">IP / Ethernet / serial links (shared infrastructure, segmentation and firewalls still apply)</text>

<text x="450" y="360" text-anchor="middle" fill="#111">Highlighted band = where each variant adds authentication, integrity, and optional confidentiality.</text>

</svg>

---

### Modbus/TCP Security (Modbus Secure)

#### Design

**Modbus/TCP Security** (defined by the Modbus Organization's *MODBUS/TCP Security Protocol Specification*) wraps the Modbus application protocol in **TLS**. The Modbus Application Protocol and the MBAP header are not modified. Only the transport changes, so existing Modbus function codes, addressing, and data models carry over.

| Property | Behavior |
| --- | --- |
| **Port** | TCP 802 for the secure service (registered as `mbap-s`). TCP 502 remains the classic unsecured port |
| **Transport security** | TLS, with the specification setting a TLS 1.2 or later baseline |
| **Authentication** | **Mutual** authentication using X.509 v3 certificates. Both client and server present certificates, and each validates the chain |
| **Authorization** | A **role** is carried in an X.509 extension in the *client* certificate. The server maps the role to permitted operations |
| **Confidentiality and integrity** | Provided by the negotiated TLS cipher suite |
| **Revocation** | The specification expects certificate revocation handling (CRL and OCSP). Device implementations are often limited, so confirm what each product does |
| **Scope** | Modbus/TCP only. Modbus serial (RTU and ASCII) has no secure variant and needs a gateway or tunnel |

#### Role-Based Authorization

The client certificate carries a role string in a private-enterprise extension. [Unverified] The Modbus role extension OID is commonly cited as `1.3.6.1.4.1.50316.802.1` with a UTF8String value, so confirm the OID and encoding in the current specification before issuing certificates. The server compares the presented role against its own permission table, for example:

| Role (example) | Permitted Function Codes (illustrative) |
| --- | --- |
| `Viewer` | 01, 02, 03, 04 (reads) |
| `Operator` | Reads plus 05, 06, 15, 16 on operational address ranges |
| `Engineer` | Operator rights plus write access to configuration registers |

The role-to-permission mapping is defined by the device or gateway vendor, and the specification does not standardize a universal role set. Behavior on a denied request (a Modbus exception response or closing the connection) is implementation-specific.

#### Connection Flow

```mermaid
sequenceDiagram
    participant C as Modbus Client (HMI or SCADA)
    participant S as Modbus Server (PLC or gateway)
    C->>S: TCP connect to port 802
    C->>S: TLS ClientHello
    S-->>C: ServerHello, server certificate, CertificateRequest
    C->>S: Client certificate (contains Role extension), key exchange, Finished
    S->>S: Validate chain, validity dates, revocation, extract role
    S-->>C: Finished (secure channel established)
    C->>S: Modbus ADU in TLS record (Write Single Register)
    S->>S: Check role against permission table
    alt Role permitted
        S-->>C: Normal Modbus response
    else Role not permitted
        S-->>C: Exception response or connection closed (implementation-specific)
    end
```

#### Design and Deployment Notes

- **Disable or firewall port 502** once secure operation is enabled. A server listening on both ports gives attackers the weaker option.
- Short-lived TCP connections negate TLS efficiency, so keep connections open or use session resumption.
- Server certificates need names that the client can validate. Many Modbus devices have only IP addresses, so use IP Subject Alternative Names or disable hostname checking deliberately, with compensating controls.
- Embedded certificate stores are small, which constrains the PKI hierarchy (see the certificate-management guidance elsewhere in this chapter; in short, keep chains to two tiers and trust anchors few).
- Where devices lack Modbus Security, place a **TLS-terminating gateway** in front of them and treat the unsecured segment behind it as a tightly controlled zone.

---

### DNP3 Secure Authentication

#### Design

**DNP3 Secure Authentication (SA)** adds challenge-response authentication to the DNP3 application layer. It is specified in IEEE 1815 (SAv2 in IEEE 1815-2010 and **SAv5** in IEEE 1815-2012) and is aligned with the generic framework in IEC 62351-5. It is *transport-independent*: the authentication objects ride in ordinary DNP3 application messages over serial, TCP, or UDP.

| Property | Behavior |
| --- | --- |
| **Goal** | Authenticate the origin of *critical* requests and detect tampering and replay |
| **Mechanism** | Challenge-response HMAC using a per-user **session key**. An optional **aggressive mode** places the MAC in the request itself |
| **Key hierarchy** | Long-term **Update Key** (per user) protects the distribution of short-lived **Session Keys** (separate for the control and monitoring directions) |
| **Algorithms** | HMAC-SHA-1 (legacy, SAv2) and HMAC-SHA-256 (SAv5), with truncated tags, and AES-GMAC in SAv5. Key wrapping uses AES key wrap. [Inference] Exact mandatory and optional algorithm sets differ between SAv2 and SAv5, so check the claimed version |
| **Users and roles** | Each authenticated user has a user number. SAv5 defines roles aligned with IEC 62351-8 (for example viewer, operator, engineer, installer, security administrator, security auditor) |
| **Confidentiality** | **None.** SA provides authentication and integrity, not encryption. Use DNP3 over TLS or a VPN when payload secrecy is needed |
| **Diagnostics** | Security statistics objects (group 121) count authentication failures, replays, and other events for monitoring |

#### Critical Functions

Only operations designated **critical** require authentication. Reads of ordinary points normally do not. Critical operations typically include control commands (Select, Operate, Direct Operate), restarts, writes, application-management functions, enable and disable of unsolicited responses, and file operations. The standard defines a mandatory critical set, and implementations may add more. The outstation decides, based on function code and policy, whether to challenge.

#### Message Objects (Group 120)

| Variation | Purpose |
| --- | --- |
| Challenge | Outstation or master issues a challenge with random data and a **Challenge Sequence Number (CSQ)** |
| Reply | Response carrying the MAC computed with the session key |
| Aggressive Mode Request | MAC appended to the critical request so no challenge round trip is needed |
| Session Key Status Request and Status | Query and report session-key state |
| Session Key Change | Distribute new session keys wrapped under the Update Key |
| Error | Reports authentication failure with an error code |
| Update Key Change objects, User Status Change, certificates, signatures | Remote management of update keys and users (symmetric or asymmetric methods, SAv5) |

Variation numbers and field layouts are defined in the standard. Refer to it for byte-exact encodings.

#### Challenge-Response Flow

```mermaid
sequenceDiagram
    participant M as Master
    participant O as Outstation
    Note over M,O: Session keys already established and valid
    M->>O: Critical request (e.g., Select / Operate)
    O->>M: Authentication Challenge (CSQ, user number, random challenge data)
    M->>M: MAC = HMAC(session key, challenge data and protected ASDU) truncated
    M->>O: Authentication Reply (CSQ, user number, MAC)
    O->>O: Recompute MAC, compare in constant time
    alt MAC valid and CSQ expected
        O->>M: Normal response (operation performed)
    else Invalid
        O->>M: Authentication Error, security statistic incremented
    end
    Note over M,O: Aggressive mode: MAC sent inside the request, no challenge round trip
```

#### Key Management

```mermaid
flowchart TB
    UK["Update Key (long-term, per user)"] -->|"wraps"| SKC["Session Key Change message"]
    SKC --> SKM["Session key, control direction"]
    SKC --> SKO["Session key, monitor direction"]
    SKM -->|"expires on time or message count"| RENEW["Master initiates key change"]
    SKO --> RENEW
    RENEW --> SKC
    ADMIN["Utility key / certificate management system"] -->|"symmetric or asymmetric update key change"| UK
    FAIL["Session key invalid or expired"] -->|"critical requests rejected"| RENEW
```

Session keys are replaced on a time interval or after a maximum number of authenticated messages, whichever comes first. The specification gives defaults and configurable limits. If a session key becomes invalid, critical operations fail until the master performs a key change, so the key-change process must be reliable.

The MAC calculation is conceptually:

$$\text{tag}=\text{Trunc}_t\big(\text{HMAC}(K_{session},\ \text{challenge data}\ \|\ \text{protected ASDU})\big)$$

The standard defines the exact fields and byte order. The key points are that the challenge data is fresh (so replay fails) and the protected request is covered by the MAC (so tampering fails).

#### Operational Considerations

- **Serial and low-bandwidth links:** the extra challenge round trip costs time. Aggressive mode reduces latency but weakens replay resistance compared to a fresh challenge unless the CSQ rules are strictly enforced.
- **Interoperability:** SAv2 and SAv5 are not interchangeable on the wire, and optional features differ. Confirm the profile of each master and outstation.
- **Update-key distribution:** a pre-shared symmetric update key is simple but needs a secure provisioning process. Asymmetric update-key change reduces manual handling but needs a PKI and capable outstations.
- **Monitoring:** export the security statistics (failed authentications, replays, unexpected errors) to the SIEM.

---

### CIP Security

#### Design

**CIP Security** is the ODVA security extension for CIP and EtherNet/IP. It protects both explicit messaging (TCP) and implicit I/O (UDP) using standard IETF protocols.

| Property | Behavior |
| --- | --- |
| **Transport protection** | **TLS** over TCP and **DTLS** over UDP (version 1.2 baseline, with newer revisions of the ODVA specification potentially adding more). Secured EtherNet/IP uses port 2221 |
| **Identity** | X.509 device certificates, or pre-shared keys on devices that cannot support certificates |
| **Profiles** | Selectable profiles defining what a device supports: **EtherNet/IP Confidentiality** (authentication, integrity, encryption), **EtherNet/IP Integrity** (authentication and integrity with null encryption), **Pre-Shared Key**, **User Authentication**, and **Resource-based Authorization** |
| **Configuration model** | Security is configured through CIP objects (CIP Security Object, EtherNet/IP Security Object, Certificate Management Object, File Object) that hold supported profiles, trusted authorities, active certificates, PSKs, and allowed cipher suites |
| **Certificate lifecycle** | Enrollment and renewal through configuration tools ("push") or device-initiated enrollment using EST (RFC 7030), and factory identity using IEEE 802.1AR IDevID where supported |
| **Cipher suites** | Defined per profile. Examples include ECDHE with ECDSA and AES-based suites for the confidentiality profile, null-encryption suites for integrity only, and PSK suites for the pre-shared-key profile. Verify the exact lists in ODVA's CIP Security volume |
| **User authentication and authorization** | The user-authentication and resource-based authorization profiles tie operator or engineer identities to permissions on CIP resources (for example, who may download logic or change configuration) |

#### Profile Selection

| Profile | Use When | Trade-off |
| --- | --- | --- |
| **Integrity** | Authentication and tamper detection are required but encryption cost or visibility for diagnostics matters | No confidentiality. Network analysis tools can still read payloads |
| **Confidentiality** | Sensitive recipes, setpoints, or credentials cross shared infrastructure | Higher CPU and bandwidth cost on controllers and I/O |
| **Pre-Shared Key** | Device cannot hold or validate certificates | Weaker key management and scaling, since PSKs are shared secrets |
| **User Authentication** | Human operators or engineers need individual identities | Needs an identity provider and tool integration |
| **Resource-based Authorization** | Different users or services need different permissions on device resources | Policy design effort and vendor support |

#### Deployment Workflow (Typical)

1. Inventory devices and confirm which support CIP Security, which profiles, and what firmware revisions.
2. Establish a CA hierarchy and enrollment method (see the OT PKI guidance elsewhere in this chapter).
3. Define the **security policy**: which devices may talk to which, with which profile, and which trust anchors they carry. Vendor tools (for example, Rockwell Automation's FactoryTalk Policy Manager) automate policy design and distribution.
4. Enroll devices and push certificates, trust lists, and configuration.
5. Switch devices from permissive to **secure-only** mode in stages, validating I/O connections after each stage.
6. Monitor certificate expiry and connection failures, and plan renewal.

```mermaid
stateDiagram-v2
    [*] --> FactoryDefault: new or reset device
    FactoryDefault --> Provisioned: certificate or PSK and trust list installed
    Provisioned --> MixedMode: secure and insecure connections both accepted
    MixedMode --> SecureOnly: policy enforced, insecure ports refused
    SecureOnly --> Renewing: certificate nearing expiry
    Renewing --> SecureOnly: new certificate installed
    SecureOnly --> FactoryDefault: reset or decommission, keys erased
```

#### Operational Considerations

- **Controller capacity:** the number of simultaneous secured connections and the achievable RPI on secured implicit I/O can be lower than on unsecured connections. Check product limits and test at the intended scale.
- **Mixed fleets:** legacy devices stay unsecured. Isolate them in zones with firewall policy and, where available, protocol-aware inspection.
- **Interaction with multicast I/O:** DTLS secures point-to-point associations, so check how multicast producer-consumer connections are handled in your design and products.
- **CIP Safety is separate:** CIP Safety's CRCs and time stamps protect against random faults, not malicious manipulation. CIP Security complements it and does not replace it.
- **Diagnostics:** encrypted traffic limits packet-capture troubleshooting. Plan diagnostic access (device logs, mirrored decrypt points, or integrity-only profiles where policy allows).

---

### OPC UA Security

#### Design

**OPC UA** has security built into the specification (Part 2 security model, Part 4 services, Part 6 protocol mappings, Part 12 discovery and global services, Part 14 PubSub, Part 18 role-based security). Three independent layers are evaluated:

1. **Application authentication:** each application has an **application-instance certificate**. Peers validate each other's certificates and their trust-list status.
2. **Secure channel:** a **SecurityPolicy** (algorithm suite) and **MessageSecurityMode** (`None`, `Sign`, or `SignAndEncrypt`) protect messages between the two applications.
3. **User authentication and authorization:** a **UserIdentityToken** (Anonymous, UserName, X.509, or IssuedToken) is presented when a session is activated, and the server evaluates **roles and permissions** against it.

#### Security Policies

| SecurityPolicy | Status and Notes |
| --- | --- |
| `None` | No protection. Disable in production |
| `Basic128Rsa15`, `Basic256` | Deprecated (SHA-1 based). Avoid in new deployments |
| `Basic256Sha256` | Widely supported baseline (RSA, SHA-256) |
| `Aes128_Sha256_RsaOaep` | Common modern RSA policy |
| `Aes256_Sha256_RsaPss` | Stronger RSA policy using PSS signatures |
| ECC policies (for example nistP256, nistP384, brainpool curves, Curve25519, Curve448) | Added in more recent specification revisions. They suit constrained devices and smaller certificates. Product support is still maturing |

Availability depends on the specification version and each product. The server advertises its supported *endpoints*, each a combination of URL, policy, mode, and accepted token types.

#### Secure Channel Key Derivation

During `OpenSecureChannel`, client and server exchange nonces, and each side derives symmetric keys (signing key, encryption key, initialization vector) using the pseudo-random function from the building-blocks section:

$$\text{ClientKeys}=P_{hash}(secret=ServerNonce,\ seed=ClientNonce)$$



$$\text{ServerKeys}=P_{hash}(secret=ClientNonce,\ seed=ServerNonce)$$

The nonces are exchanged under the asymmetric protection of the certificates (signed, and encrypted when the mode requires it). The channel has a token lifetime, and clients should renew the token before it expires (commonly at about 75% of the lifetime), which rotates the keys without dropping the session.

#### Establishing a Secure Session

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant S as OPC UA Server
    C->>S: GetEndpoints (discover policies, modes, token types)
    S-->>C: Endpoint list with server certificate
    C->>C: Validate server certificate against trust list
    C->>S: OpenSecureChannel (client certificate, client nonce, signed and encrypted)
    S->>S: Validate client certificate, check trust list
    S-->>C: OpenSecureChannel response (server nonce, token id, lifetime)
    Note over C,S: Both derive signing and encryption keys from the nonces
    C->>S: CreateSession (application URI, nonce)
    S-->>C: Session id, server nonce, server signature
    C->>S: ActivateSession (UserIdentityToken, client signature)
    S->>S: Authenticate user, map identity to roles
    S-->>C: Session active
    C->>S: Read / Write / Call (signed or encrypted per mode)
    S->>S: Check RolePermissions and AccessRestrictions on the node
```

#### Role-Based Permissions (Part 18)

Servers maintain **roles** with identity mapping rules (for example a user name, an X.509 thumbprint or subject, an application, or a group). Nodes carry:

- **RolePermissions** (and **UserRolePermissions**): which role may do which operations, such as Browse, Read, Write, Call, ReceiveEvents, history operations, or node management.
- **AccessRestrictions:** requirements such as `SigningRequired`, `EncryptionRequired`, and `SessionRequired`.

Well-known role names include `Anonymous`, `AuthenticatedUser`, `Observer`, `Operator`, `Engineer`, `Supervisor`, `ConfigureAdmin`, and `SecurityAdmin`. A common pattern is to require `SignAndEncrypt` for write and method-call permissions while allowing signed-only reads for monitoring.

#### Certificate Management and the Global Discovery Server

- **Trust lists** (trusted certificates and CAs, plus issuer certificates and CRLs) govern who is accepted. Unknown certificates are typically placed in a **rejected** store for operator review.
- A **Global Discovery Server (GDS)** supports application registration, certificate requests, and **push management**, in which a certificate manager updates a server's certificate and trust list over an authenticated channel.
- Always verify the **application URI** match, certificate validity dates, key usage and extended key usage, and revocation status.

#### PubSub Security

OPC UA PubSub (publisher-subscriber over UDP, MQTT, AMQP, or TSN) cannot use a per-session channel. Instead it relies on **SecurityGroups** and a **Security Key Service (SKS)**:

- Publishers and subscribers obtain group keys from the SKS through an authenticated, secured request (`GetSecurityKeys`).
- Messages are signed and optionally encrypted with the group key (for example, AES in counter mode with an HMAC signature in the defined PubSub policies).
- Keys rotate on a defined lifetime, and key distribution must keep working if publishers and subscribers are intermittently connected.

#### Operational Considerations

- Leaving `None` or **Anonymous** enabled alongside secure endpoints defeats the design, because clients simply choose the weak endpoint.
- Do not auto-trust unknown client certificates. Verify the thumbprint out of band before promoting a certificate.
- Cap the number of sessions, subscriptions, and monitored items to limit resource-exhaustion attacks.
- Audit events (session creation, certificate rejections, write operations) should flow to monitoring.

---

### PROFINET Security

#### Background

PROFINET is a Layer 2 real-time Ethernet protocol (EtherType 0x8892 for RT frames) with a Discovery and Configuration Protocol (DCP) for naming and IP assignment, and RPC for connection setup and acyclic services. Cyclic RT data is not routable and historically relied on network isolation, with the PI Security Guideline recommending technical and procedural measures since 2006. PI (PROFIBUS & PROFINET International) has since added protocol-level security, structured as **Security Classes** based on IEC 62443.

#### Security Classes

| Class | Focus | Content |
| --- | --- | --- |
| **Security Class 1** | Robustness | Hardens against unintended or low-effort misuse. It includes restricting DCP so that devices can be set to read-only, signed device description files (GSDML), and security-related alarms |
| **Security Class 2** | Integrity and authenticity | Adds cryptographic protection for the communication relations and the IO data, plus confidentiality of configuration and other acyclic data |
| **Security Class 3** | Confidentiality | Includes Class 2 and also protects the confidentiality of cyclic IO data, for applications where process data itself is sensitive |

The classes are hierarchical, so a higher class includes the lower class's requirements.

#### Specification Status

The PROFINET security effort has proceeded in stages. Security Class 1 was completed in the specification, with attention then shifting to Classes 2 and 3 and to usability, such as certificate handling for the user. Specification V2.4 MU6 brought comprehensive definitions for Classes 2 and 3. A January 2026 industry report indicated that Class 1 devices are already in use, while the Class 2 and 3 functions were still being tested, alongside a new PROFINET Security Design Guideline and the V2.5 specification release. Because product availability for Classes 2 and 3 is still developing, confirm per-device support with the manufacturer and check the current PI specification and guidelines. [pi supports manufacturers and users in the implementation of security +2](https://www.profibus.com/newsroom/press-news/pi-supports-manufacturers-and-users-in-the-implementation-of-security)

#### Technical Concepts for Classes 2 and 3

Published PI-working-group descriptions of the design address two challenges: [Unverified in detail] establishing secure application relations between PROFINET components (mutual authentication and key establishment during connection setup), and keeping the secure channel available without disruption while cryptographic keys are refreshed regularly. Specific algorithms, message formats, and certificate profiles are defined in the PROFINET specification, so consult it directly rather than relying on summaries.

Design implications that follow from the real-time nature of the protocol:

- Cryptographic processing must not break cycle-time guarantees, so implementations typically depend on hardware acceleration or sufficiently capable processors. [Inference] Class 2 and 3 on very short cycle times may be limited to capable device classes.
- Key refresh must not interrupt cyclic exchange, which explains the emphasis on seamless rekeying.
- Certificates, trust anchors, and their renewal become part of PROFINET engineering workflows, which is why PI stresses user-friendly certificate management.

#### Class 1 Measures in Practice

| Measure | Purpose |
| --- | --- |
| **DCP read-only mode** | Prevents unauthorized renaming and IP reassignment of devices through DCP Set |
| **Signed GSDML** | Lets engineering tools verify the authenticity of device description files before import |
| **Security alarms** | Report security-relevant events to the controller and supervision systems |
| **Hardening of unused services** | Reduces the attack surface of the device |

Even before Classes 2 and 3 are available in your devices, apply network measures: segmentation of PROFINET Layer 2 domains, port security, DCP filtering where possible, controlled engineering access, and monitoring for unexpected DCP traffic or new devices.

---

### Comparative Analysis

| Aspect | Modbus Security | DNP3 SAv5 | CIP Security | OPC UA | PROFINET Security |
| --- | --- | --- | --- | --- | --- |
| **Primary mechanism** | TLS (mutual) | HMAC challenge-response | TLS and DTLS | UASC or TLS, application certificates | Class-based protocol protection |
| **Authenticates** | Both endpoints (X.509) | Users and devices (symmetric keys, optional asymmetric) | Devices (certificates or PSK), optionally users | Applications (certificates) and users (tokens) | Device-to-device (Class 2 and 3 use cryptographic methods) |
| **Authorization** | Role in client certificate | User roles aligned with IEC 62351-8 | Resource-based authorization profile | Role and permission model per node | Not a general permission model. Focus is on communication protection |
| **Integrity** | Yes (TLS) | Yes (MAC on critical ASDUs) | Yes | Yes (Sign or SignAndEncrypt) | Class 2 and above |
| **Confidentiality** | Yes (TLS suite) | No | Yes (confidentiality profile), optional | Yes (SignAndEncrypt) | Class 2 for configuration data, Class 3 for IO data |
| **Replay protection** | TLS sequence numbers | Challenge and CSQ | TLS and DTLS | Nonces, sequence numbers | Defined in the Class 2 and 3 mechanisms |
| **Key and certificate lifecycle** | PKI, CRL and OCSP | Update key and session key management | PKI with EST, vendor tools | PKI, trust lists, GDS push | Certificate-based, tooling still evolving |
| **Real-time suitability** | Polled request-response | Event and polled SCADA | Cyclic I/O possible, subject to product limits | Client-server and PubSub, not hard real time | Designed for cyclic RT, subject to device capability |
| **Typical domain** | General automation, building, small SCADA | Electric, water, oil and gas | Discrete and process manufacturing (Rockwell and ODVA ecosystem) | Cross-vendor integration, IIoT, MES | Factory and process automation (Siemens and PI ecosystem) |
| **Maturity (general view)** | Specified, limited product adoption | Established in utility SCADA, uneven deployment | Growing vendor support | Broad and mature | Class 1 in products, Classes 2 and 3 emerging |

[Inference] Maturity ratings above are general market impressions and vary by region, sector, and vendor.

#### Protocol Selection Logic

```mermaid
flowchart TD
    A["Existing or required protocol"] --> B{"Protocol family"}
    B -- "Modbus/TCP" --> C{"Device supports Modbus Security?"}
    C -- "Yes" --> D["Enable port 802, issue role certificates, disable 502"]
    C -- "No" --> E["TLS gateway in front of device, isolate legacy segment"]
    B -- "DNP3" --> F{"Outstation supports SAv5?"}
    F -- "Yes" --> G["Enable SA, define critical set and users, manage keys, monitor statistics"]
    F -- "No" --> H["Bump-in-the-wire SA device or VPN or TLS tunnel, plus segmentation"]
    B -- "EtherNet/IP and CIP" --> I{"Devices support CIP Security profiles?"}
    I -- "Yes" --> J["Policy tool, PKI, staged move to secure-only"]
    I -- "No" --> K["Zone isolation, firewall rules, monitoring, replacement plan"]
    B -- "OPC UA" --> L["Disable None and Anonymous, choose current policy, trust list governance, GDS"]
    B -- "PROFINET" --> M{"Device Security Class?"}
    M -- "Class 1" --> N["Enable DCP read-only, signed GSDML, segment Layer 2 domains"]
    M -- "Class 2 or 3" --> O["Provision certificates, validate cycle-time impact, monitor alarms"]
    M -- "None" --> P["Network-level controls and monitoring"]
```

---

### Migration and Deployment Patterns

| Pattern | Description | When to Use | Caveats |
| --- | --- | --- | --- |
| **Native secure endpoints** | Device implements the secure variant directly | New equipment, or firmware upgrade available | Verify certificate storage, performance, and tooling |
| **Security gateway (TLS or protocol proxy)** | Gateway terminates secure connections and talks legacy protocol to the device | Legacy Modbus and similar devices | The segment behind the gateway remains unprotected. Gateway becomes a critical component and a single point of failure unless redundant |
| **Bump-in-the-wire** | Inline appliance adds authentication (for example DNP3 SA) to a device that cannot | Legacy outstations and RTUs | Key management for each appliance, and added latency |
| **VPN or encrypted tunnel** | IPsec or TLS tunnel between sites or zones | WAN and remote-site links | Protects the link, not individual commands, so authorization remains coarse |
| **Parallel operation (mixed mode)** | Secure and insecure endpoints active at once during migration | Staged cutover | Insecure endpoints must be closed on a schedule. Monitor for stragglers |
| **Protocol-aware firewall or allow-listing** | Policy enforces permitted function codes, objects, and sources | Interim control where devices lack security | Does not authenticate the sender cryptographically |

**Phased approach**

1. Inventory devices, protocols, and firmware, and record each device's secure-variant capability.
2. Segment first, and put controls at zone boundaries.
3. Stand up PKI and key management before enabling certificate-based features.
4. Pilot in one cell or substation, testing failure modes (certificate expiry, key-change failure, time errors).
5. Roll out in waves, switching each device or group from mixed to secure-only after validation.
6. Retire insecure endpoints and update monitoring baselines.

---

### Practical Examples

#### Example 1: TLS Gateway in Front of a Legacy Modbus Device (stunnel)

This pattern gives a non-secure Modbus/TCP device a TLS front end on port 802 with mandatory client certificates. stunnel verifies the certificate chain but does **not** interpret the Modbus role extension, so function-code authorization needs a separate control such as a protocol-aware firewall or proxy. Option names vary by stunnel version.

```text
; /etc/stunnel/modbus-gw.conf
foreground = yes
output = /var/log/stunnel-modbus.log

[modbus-tls]
accept        = 0.0.0.0:802
connect       = 10.10.30.50:502
cert          = /etc/stunnel/gw-server.pem
key           = /etc/stunnel/gw-server.key
CAfile        = /etc/stunnel/ot-issuing-chain.pem
verifyChain   = yes
requireCert   = yes
sslVersionMin = TLSv1.2
```

Companion firewall policy: allow only the authorized HMI network to reach gateway port 802, and block all other access (including direct access to 10.10.30.50:502).

#### Example 2: Client Certificate With a Modbus Role Extension (OpenSSL)

[Unverified] The OID and string encoding below follow commonly cited Modbus Security conventions. Confirm against the current specification.

```text
; v3 extension section in the issuing CA configuration
[ v3_modbus_client ]
basicConstraints       = critical, CA:false
keyUsage               = critical, digitalSignature
extendedKeyUsage       = clientAuth
subjectKeyIdentifier   = hash
authorityKeyIdentifier = keyid,issuer
1.3.6.1.4.1.50316.802.1 = ASN1:UTF8String:Operator
```

```bash
# Create key and CSR for the operator HMI
openssl req -new -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -noenc \
  -keyout hmi-operator.key -subj "/O=Plant Example/CN=hmi-operator-01" \
  -out hmi-operator.csr

# Sign with the issuing CA using the role extension profile
openssl ca -config issuing.cnf -extensions v3_modbus_client -days 365 \
  -in hmi-operator.csr -out hmi-operator.pem -notext

# Inspect the certificate for the role extension
openssl x509 -in hmi-operator.pem -noout -text | grep -A1 "50316"
```

**Output (illustrative)**

```text
            1.3.6.1.4.1.50316.802.1: 
                ..Operator
```

#### Example 3: Modbus Secure Client (Python, pymodbus)

Parameter names and register-read signatures differ between pymodbus releases (for example, the unit identifier argument has been named `slave` in some and `device_id` in later versions). Adjust to the installed version.

```python
import ssl
from pymodbus.client import ModbusTlsClient

# Build a strict TLS context: TLS 1.2+, verify server against the OT CA,
# and present the client certificate that carries the Modbus role.
ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
ctx.minimum_version = ssl.TLSVersion.TLSv1_2
ctx.load_verify_locations("ot-root-and-issuing.pem")
ctx.load_cert_chain("hmi-operator.pem", "hmi-operator.key")
ctx.check_hostname = True  # server certificate needs a matching DNS SAN

client = ModbusTlsClient(
    "plc01.line1.plant.example",
    port=802,
    sslctx=ctx,
    server_hostname="plc01.line1.plant.example",
)

if client.connect():
    try:
        rr = client.read_holding_registers(0, count=10)
        if rr.isError():
            print("Modbus error or access denied:", rr)
        else:
            print("Registers:", rr.registers)
    finally:
        client.close()
else:
    print("TLS connection failed (certificate, role, or network problem)")
```

**Output (illustrative)**

```text
Registers: [700, 702, 698, 0, 0, 1, 1, 450, 0, 12]
```

#### Example 4: Inspecting the TLS Handshake on Port 802

```bash
# Test the server certificate and mutual authentication from a workstation
openssl s_client -connect plc01.line1.plant.example:802 \
  -cert hmi-operator.pem -key hmi-operator.key \
  -CAfile ot-root-and-issuing.pem -tls1_2 -brief

# Capture and list TLS certificate messages (visible in TLS 1.2; encrypted in TLS 1.3)
tshark -i eth0 -f "tcp port 802" -Y "tls.handshake.type == 11" \
  -T fields -e ip.src -e ip.dst -e tls.handshake.type
```

**Output (illustrative)**

```text
CONNECTION ESTABLISHED
Protocol version: TLSv1.2
Ciphersuite: ECDHE-ECDSA-AES128-GCM-SHA256
Peer certificate: CN = plc01
Verification: OK
```

A failed handshake with `alert certificate required` or `unknown ca` points to a missing client certificate or an untrusted issuer.

#### Example 5: DNP3-Style Challenge-Response Simulation (Python)

This is a **conceptual simulation**, not a wire-compatible DNP3 implementation. It demonstrates the three properties SA relies on: authenticity of a critical request, detection of modification, and replay resistance through single-use challenges.

```python
import hmac
import hashlib
import os

TAG_LEN = 16  # truncated HMAC-SHA-256 tag length in octets


def mac(key: bytes, csq: int, challenge: bytes, asdu: bytes) -> bytes:
    msg = csq.to_bytes(4, "big") + challenge + asdu
    return hmac.new(key, msg, hashlib.sha256).digest()[:TAG_LEN]


class Outstation:
    def __init__(self, session_key: bytes):
        self.key = session_key
        self.csq = 0
        self.pending = None  # (csq, challenge, asdu_as_received)

    def challenge(self, asdu_received: bytes):
        self.csq += 1
        chal = os.urandom(8)
        self.pending = (self.csq, chal, asdu_received)
        return self.csq, chal

    def verify(self, csq: int, tag: bytes) -> bool:
        if self.pending is None:
            return False
        p_csq, chal, asdu = self.pending
        self.pending = None  # challenge is single use
        if csq != p_csq:
            return False
        return hmac.compare_digest(mac(self.key, csq, chal, asdu), tag)


session_key = os.urandom(32)
out = Outstation(session_key)
operate = b"OPERATE:CROB:point=12:LATCH_ON"

# 1. Normal case: master answers the challenge for the request it actually sent
csq, chal = out.challenge(operate)
tag = mac(session_key, csq, chal, operate)
captured = (csq, tag)  # an eavesdropper records this reply
ok = out.verify(csq, tag)
print("valid response accepted:     ", ok)

# 2. Tampering: request modified in transit, so outstation challenges the altered ASDU
tampered = b"OPERATE:CROB:point=13:LATCH_ON"
csq, chal = out.challenge(tampered)
tag = mac(session_key, csq, chal, operate)  # master signed the ORIGINAL request
print("tampered ASDU rejected:      ", not out.verify(csq, tag))

# 3. Replay: attacker re-sends the earlier valid reply to a fresh challenge
out.challenge(operate)
print("replayed reply rejected:     ", not out.verify(*captured))
```

**Output**

```text
valid response accepted:      True
tampered ASDU rejected:       True
replayed reply rejected:      True
```

#### Example 6: OPC UA Client With Signed and Encrypted Channel (Python, asyncua)

Method names and security-string format can differ between asyncua versions. Certificates are DER-encoded for this API.

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://plc01.line1.plant.example:4840/plant/"


async def main():
    client = Client(URL)
    client.set_user("engineer1")
    client.set_password("use-a-vault-not-source-code")

    # Format: Policy,Mode,client_cert,client_key,server_cert
    # Pinning the server certificate prevents trusting an impostor on first contact.
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem,server_cert.der"
    )

    async with client:
        node = client.get_node("ns=2;s=Line1.TempSetpoint")
        print("Setpoint before:", await node.read_value())
        await node.write_value(71.5)   # allowed only if the session's role has Write
        print("Setpoint after: ", await node.read_value())


asyncio.run(main())
```

**Output (illustrative)**

```text
Setpoint before: 70.0
Setpoint after:  71.5
```

If the role lacks write permission, the server returns a `BadUserAccessDenied` status, which the library raises as an exception. A `BadSecurityChecksFailed` or `BadCertificateUntrusted` status indicates a trust-list or certificate problem.

#### Example 7: Role Check Logic for a Secured Gateway (Pseudo-Policy)

```text
RULE secure_modbus_gateway:
  IF tls.client_cert.valid AND tls.client_cert.not_revoked
     AND cert.issuer IN trusted_issuers
  THEN role = cert.extension("modbus_role")
  ELSE reject_connection; log("auth_failure", source_ip)

  IF request.function_code IN {5, 6, 15, 16}
     AND role NOT IN {"Operator", "Engineer"}
  THEN respond(exception_code=1); log("authz_denied", role, request)

  IF request.function_code IN {5, 6, 15, 16}
     AND request.address NOT IN role_write_ranges[role]
  THEN respond(exception_code=2); log("authz_denied_range", role, request)
```

---

### Testing and Validation

Validate in a lab that mirrors production firmware and topology.

| Test | Expected Result |
| --- | --- |
| Valid certificate or key, correct role | Connection and permitted operations succeed |
| Expired certificate | Connection refused with a clear log entry |
| Untrusted issuer or unknown OPC UA application certificate | Refused, certificate placed in a rejected store where applicable |
| Client without certificate on a mutual-TLS port | Handshake fails |
| Revoked certificate with fresh CRL | Refused (if the device performs revocation checks, which should be confirmed per product) |
| Role without write permission attempts a write | Denied and logged |
| Modified request in transit (DNP3 SA, TLS) | Detected and rejected |
| Replayed command | Rejected |
| DNP3 session key expiry | Critical operations fail predictably, and key change restores service |
| OPC UA `None` and Anonymous endpoints | Disabled or unreachable in production |
| Clock error on a device | Documented behavior, with no permanent lockout |
| Controller restart with all secured connections reconnecting | Reconnection time within the process tolerance |
| Throughput and cycle time with security on versus off | Within the application's margin |
| Loss of CA, GDS, or key management server | Running plant unaffected for the designed autonomy period |
| Legacy device behind a gateway | Gateway enforces policy, and bypass paths are blocked |

---

### Standards and Framework Mapping

| Standard | Relevance |
| --- | --- |
| **IEC 62443-4-2** | Component requirements such as CR 1.1 and 1.2 (human and device identification and authentication), CR 1.5 (authenticator management), CR 2.1 (authorization enforcement), CR 3.1 (communication integrity), CR 4.1 (information confidentiality), and CR 4.3 (use of cryptography) |
| **IEC 62443-3-3** | System requirements for authentication, use control, integrity, and cryptography, which the secure variants help satisfy |
| **IEC 62351 series** | Power-system security: -3 (TLS profiles), -5 (security for 60870-5 and derivatives, the basis for DNP3 SA), -8 (role-based access control), -9 (key management) |
| **IEEE 1815** | DNP3 specification, including Secure Authentication |
| **Modbus/TCP Security Protocol Specification** | Modbus Organization specification for TLS with role-in-certificate authorization |
| **ODVA CIP Security (CIP Networks Library)** | Security profiles and objects for CIP and EtherNet/IP |
| **OPC UA (IEC 62541)** | Parts 2, 4, 6, 12, 14, and 18 for security model, services, mappings, discovery and certificate management, PubSub, and roles |
| **PROFINET specification and PI Security Guidelines** | Security Classes 1 to 3 and design guidance |
| **RFC 5246, 8446, 6347, 9147** | TLS 1.2, TLS 1.3, DTLS 1.2, and DTLS 1.3 |
| **RFC 7030, RFC 5280** | EST enrollment and X.509 profile |
| **NIST SP 800-82 Rev. 3, SP 800-52, SP 800-57** | OT security guidance, TLS configuration, and key management |

---

### Threats and Residual Risks

| Threat | Mitigated by Secure Variant? | Residual Risk and Compensating Control |
| --- | --- | --- |
| Command spoofing from an unauthorized host | Yes, when authentication is enforced | Compromised authorized endpoint still holds valid keys, so use least-privilege roles, monitoring, and endpoint hardening |
| Man-in-the-middle tampering | Yes (integrity) | Weak configuration (downgrade to `None`, unverified certificates) restores the risk |
| Eavesdropping | Only where encryption is used (not DNP3 SA) | Use TLS or tunnels where confidentiality is needed |
| Replay | Yes | Aggressive-mode and CSQ rules, sequence handling, and time errors need correct implementation |
| Denial of service | Limited. Handshakes can add load | Rate limiting, connection caps, redundant paths |
| Credential or key theft | Not addressed | Hardware key storage, rotation, and vaulting |
| Downgrade or fallback to insecure mode | Not inherent | Disable insecure endpoints and ports, monitor for them |
| Malicious firmware or logic download | Partly (authorization on engineering functions) | Code signing, change control, mode switches |
| Insider misuse with legitimate role | No | Separation of duties, dual approval, auditing |
| Implementation bugs in TLS or protocol stacks | No | Patch management, vendor advisories, vulnerability scanning |

---

### Common Pitfalls

- **Enabling a secure variant but leaving the insecure one running.** Port 502, OPC UA `None`, anonymous tokens, and mixed-mode CIP devices all provide a bypass.
- **Trust on first use.** Accepting any new certificate without verifying its thumbprint turns mutual authentication into a formality.
- **Ignoring certificate and key lifecycle.** Expired certificates, undistributed trust-list updates, and unrotated DNP3 update keys cause outages or silent weakening.
- **Assuming authentication means confidentiality.** DNP3 SA and integrity-only CIP profiles leave payloads readable.
- **Skipping capacity testing.** Handshake storms after a restart, secured-connection limits, and increased RPI can surprise teams that only test steady state.
- **Gateway as unprotected shortcut.** A TLS gateway that forwards to a flat legacy segment moves risk but does not remove it.
- **Role design neglected.** Using one broad role for all clients wastes the authorization capability.
- **No monitoring of security events.** Authentication failures, security statistics, and rejected certificates are early warning signs.
- **Assuming product parity.** Support for profiles, cipher suites, revocation checking, and role mapping varies between devices that claim the same protocol security.
- **Time dependence ignored.** Certificate validity checks and key expiry need reliable, ideally authenticated, time.

---

### Quick Reference Checklist

- [ ] Device capability inventory records secure-variant support, profile, and firmware per device
- [ ] PKI and key-management process established before enabling certificate-based features
- [ ] Modbus: secure port 802 enabled, port 502 disabled or firewalled, roles defined and issued in certificates
- [ ] DNP3: SA version aligned between master and outstation, critical function set and users defined, session-key and update-key processes tested
- [ ] CIP Security: profiles chosen per device class, policy tool and CA in place, staged move to secure-only
- [ ] OPC UA: `None` and Anonymous disabled, modern SecurityPolicy selected, trust lists and GDS governance defined, role permissions set per node
- [ ] PROFINET: Class 1 measures enabled (DCP read-only, signed GSDML), Class 2 and 3 plan based on vendor support
- [ ] Legacy devices placed behind gateways or in isolated zones with documented risk acceptance
- [ ] Authenticated time distribution available in every zone
- [ ] Authentication failures, replay events, and certificate rejections sent to central monitoring
- [ ] Performance validated: handshake storm, connection counts, cycle times, and latency
- [ ] Failure-mode tests completed (expired certificate, key-change failure, CA or GDS outage)
- [ ] Procedures documented for certificate renewal, key rotation, and device decommissioning

---

**Conclusion**

Secure protocol variants convert industrial protocols from "trust the network" to "verify the peer and the operation." Modbus Security and CIP Security rely on TLS and DTLS with certificate-based identities. DNP3 Secure Authentication protects critical operations with challenge-response HMAC and managed keys but does not encrypt. OPC UA integrates application certificates, secure channels, user tokens, and role-based permissions into one model, and PROFINET Security is introducing protocol-level protection in graduated classes as products catch up with the specification. The strength of each variant in practice depends on disciplined deployment: disabling insecure fallbacks, managing certificates and keys over device lifetimes, designing roles around least privilege, validating performance and failure behavior, and monitoring security events. Because legacy equipment will coexist with secured devices for years, the secure variants work best as one layer in a segmented, monitored, defense-in-depth architecture.

**Related Topics**

- Authentication, Authorization, and Role-Based Access Control
- Public Key Infrastructure and Certificate Management for OT
- IEC 62443 Zones, Conduits, and Security Levels
- IEC 62351 Security for Power System Protocols
- TLS and DTLS Profiles for Constrained Industrial Devices
- OPC UA Global Discovery Server and Push Certificate Management
- OPC UA PubSub Security and Security Key Services
- CIP Security Policy Management and Zero-Touch Enrollment
- DNP3 Over TLS and Bump-in-the-Wire Security Appliances
- PROFINET Security Guidelines and Certificate Handling
- Protocol-Aware Firewalls and Deep Packet Inspection for ICS
- Secure Remote Access and Privileged Access Management
- Post-Quantum Migration for Long-Lifecycle Industrial Devices
- OT Network Monitoring and Anomaly Detection for Secured Protocols