## Public Key Infrastructure and Certificate Management for OT


### Overview

A **Public Key Infrastructure (PKI)** is the set of policies, roles, software, hardware, and processes used to issue, distribute, validate, renew, and revoke digital certificates that bind public keys to identities. In Industrial Control Systems (ICS) and other Operational Technology (OT) environments, PKI underpins certificate-based authentication and encryption for secure protocols such as OPC UA, CIP Security (EtherNet/IP), Modbus/TCP Security, BACnet/SC, MQTT over TLS, IEC 62351-secured protocols, 802.1X port authentication, VPN and remote access, and firmware and logic signing.

OT PKI differs from enterprise IT PKI in several ways:

- **Long asset lifecycles:** controllers and drives stay in service for 15 to 30 years, far longer than typical cryptographic algorithm lifetimes.
- **Availability and safety:** an expired certificate can halt a production line or break a safety-relevant data path, so an expiry outage is an operational incident.
- **Constrained and legacy devices:** limited memory, CPU, and flash; no real-time clock; no automated enrollment client; sometimes only manual certificate upload.
- **Disconnected or intermittently connected zones:** air-gapped enclaves, remote substations, and offshore assets cannot always reach OCSP responders or enrollment services.
- **Multiple stakeholders:** asset owner, system integrator, device vendor, and service provider all touch keys and trust stores.
- **Determinism:** TLS handshakes, certificate-path validation, and revocation lookups must not disturb real-time control traffic.

**Key Points**

- A certificate is only as trustworthy as the process that issued it and the protection of the private key that signed it.
- The root CA private key is the most valuable secret in the PKI. Keep it offline, in a hardware security module (HSM), under dual control.
- Automate enrollment and renewal wherever devices support it. Where they do not, track expiry in an inventory with alerting and scheduled maintenance windows.
- Define a revocation strategy that works when the network does not: short-lived certificates, trust-list push, and bounded CRL validity.
- Plan for crypto-agility, because device lifetimes exceed the security lifetime of today's algorithms.

---

### Cryptographic Foundations

#### Asymmetric Cryptography and Digital Signatures

An entity holds a key pair: a **private key** $SK$ (secret) and a **public key** $PK$ (distributed in a certificate). A CA signs the certificate's to-be-signed portion (`TBSCertificate`), which includes the subject, the subject's public key, the validity period, and extensions. A relying party verifies the signature using the issuer's public key:

$$\text{Verify}\big(PK_{\text{issuer}},\ H(\text{TBSCertificate}),\ \sigma\big) = \text{true}$$

where $H$ is a cryptographic hash (for example SHA-256) and $\sigma$ is the signature. Verification only proves that the issuer vouched for the binding. Whether the issuer is trusted depends on the relying party's **trust anchors**.

#### Algorithm Choices and Security Strength

| Algorithm | Approx. Security Strength (NIST SP 800-57 Pt. 1) | Typical Certificate Size | OT Notes |
| --- | --- | --- | --- |
| RSA-2048 | 112 bits | Larger (roughly 0.8 to 1.2 KB DER) | Broadest legacy support; being phased out of new designs in many policies |
| RSA-3072 | 128 bits | Larger | Slower on constrained CPUs |
| ECDSA P-256 | 128 bits | Smaller (roughly 0.4 to 0.7 KB) | Good fit for embedded devices; support is widespread |
| ECDSA P-384 | 192 bits | Smaller than RSA-3072 | Suitable for CA keys and long-lived roots |
| Ed25519 / Ed448 (EdDSA) | About 128 / 224 bits | Small | Standardized in FIPS 186-5; support in industrial stacks varies |
| SHA-1 signatures | Broken for collision resistance | n/a | Do not use |

Sizes are typical ranges and vary with names and extensions. Smaller certificates reduce TLS and DTLS handshake size, which matters on low-bandwidth serial-over-IP links, radio links, and fragmented UDP transports.

#### Public-Key Algorithms and Hash Selection

- Match the signature hash to the curve or key size (SHA-256 with P-256 or RSA-2048/3072; SHA-384 with P-384).
- Consult the applicable protocol profile. For example, an OPC UA SecurityPolicy fixes the allowed signature, key-length, and encryption algorithms, so the certificates must satisfy the policy the device offers.

---

### X.509 Certificates

#### Structure

An X.509 v3 certificate (RFC 5280) contains: version, serial number, signature algorithm, issuer, validity (`notBefore`, `notAfter`), subject, subject public key info, and extensions, followed by the issuer's signature.

#### Extensions Critical to OT

| Extension | Purpose | OT Guidance |
| --- | --- | --- |
| **Basic Constraints** | Marks whether the subject is a CA and sets `pathLenConstraint` | End-entity certificates must have `CA:false`. Issuing CAs usually set `pathlen:0` |
| **Key Usage** | Permitted cryptographic operations (digitalSignature, keyEncipherment, keyCertSign, cRLSign) | Mark as critical; restrict to the minimum needed |
| **Extended Key Usage (EKU)** | Permitted purposes (serverAuth, clientAuth, codeSigning, OCSPSigning) | Keep device-authentication, code-signing, and CA purposes separate |
| **Subject Alternative Name (SAN)** | Identities: DNS names, IP addresses, URIs | OPC UA requires the application URI in the SAN. IP SANs are common because OT devices often lack DNS |
| **Subject / Authority Key Identifier** | Links a certificate to its issuer's key | Essential for chain building after CA key rollover |
| **CRL Distribution Points** | Where to fetch the CRL | Must be reachable from the zone doing validation |
| **Authority Information Access (AIA)** | OCSP responder URL and CA issuer URL | Same reachability concern |
| **Name Constraints** | Restricts names a CA may issue for | Valuable for limiting a subordinate CA's scope; support in embedded stacks varies, so test interoperability |
| **Certificate Policies** | Identifies the assurance policy (OID) | Useful for distinguishing production from test PKI |
| **Protocol-specific extensions** | For example, a role extension used by Modbus/TCP Security | Required to carry authorization data in the certificate |

#### Identity Binding in OT

The certificate's identity must correspond to an asset record. Typical binding choices:

- **Device serial number or asset tag** in the subject CN or serialNumber attribute.
- **Hostname or IP address** in SAN (note that IP changes force re-issuance).
- **Application URI** (OPC UA), which is a stable logical identifier and should be unique per application instance.
- **IEEE 802.1AR DevID:** an **IDevID** (Initial Device Identifier) installed by the manufacturer for life, and an **LDevID** (Locally significant Device Identifier) issued by the asset owner's PKI for operational use.

---

### PKI Components and Trust Models

#### Core Components

| Component | Function |
| --- | --- |
| **Root CA** | Self-signed trust anchor; signs only subordinate CA certificates; kept offline |
| **Issuing (subordinate) CA** | Online CA that signs end-entity certificates; scoped by use case (devices, users, services, code signing) |
| **Registration Authority (RA)** | Validates enrollment requests (identity proofing, approval workflow) before the CA signs |
| **Certificate repository** | Publishes CA certificates, CRLs, and policies |
| **Validation services** | OCSP responders and CRL distribution points |
| **HSM / secure element / TPM** | Tamper-resistant key generation, storage, and signing |
| **Trust stores** | Lists of trust anchors and issuer certificates on every relying party |
| **Management and inventory system** | Tracks every certificate, owner, expiry, and renewal state |

#### Hierarchy Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">OT PKI Hierarchy and Zone Placement (svg_diagram)</text>
<rect x="310" y="40" width="200" height="60" rx="8" fill="#fdecea" stroke="#c53030" />
<text x="410" y="64" text-anchor="middle" font-weight="bold" fill="#111">Offline Root CA</text>
<text x="410" y="84" text-anchor="middle" fill="#111">HSM, air-gapped, dual control</text>
<rect x="40" y="170" width="230" height="60" rx="8" fill="#fef3e0" stroke="#c77700" />
<text x="155" y="194" text-anchor="middle" font-weight="bold" fill="#111">Device Issuing CA</text>
<text x="155" y="214" text-anchor="middle" fill="#111">pathlen 0, EST / GDS enrollment</text>
<rect x="295" y="170" width="230" height="60" rx="8" fill="#fef3e0" stroke="#c77700" />
<text x="410" y="194" text-anchor="middle" font-weight="bold" fill="#111">User and Service Issuing CA</text>
<text x="410" y="214" text-anchor="middle" fill="#111">pathlen 0, smartcard and TLS</text>
<rect x="550" y="170" width="230" height="60" rx="8" fill="#f3e8fb" stroke="#6b46c1" />
<text x="665" y="194" text-anchor="middle" font-weight="bold" fill="#111">Code-Signing CA</text>
<text x="665" y="214" text-anchor="middle" fill="#111">separate key policy, HSM only</text>
<rect x="20" y="300" width="125" height="52" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="82" y="322" text-anchor="middle" fill="#111">PLC / RTU / IED</text>
<text x="82" y="340" text-anchor="middle" fill="#111">LDevID certs</text>
<rect x="155" y="300" width="125" height="52" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="217" y="322" text-anchor="middle" fill="#111">OPC UA apps</text>
<text x="217" y="340" text-anchor="middle" fill="#111">instance certs</text>
<rect x="290" y="300" width="115" height="52" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="347" y="322" text-anchor="middle" fill="#111">Engineer and</text>
<text x="347" y="340" text-anchor="middle" fill="#111">operator certs</text>
<rect x="415" y="300" width="115" height="52" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="472" y="322" text-anchor="middle" fill="#111">HMI / server</text>
<text x="472" y="340" text-anchor="middle" fill="#111">TLS certs</text>
<rect x="580" y="300" width="170" height="52" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="665" y="322" text-anchor="middle" fill="#111">Firmware and logic</text>
<text x="665" y="340" text-anchor="middle" fill="#111">signing certs</text>
<line x1="410" y1="100" x2="155" y2="168" stroke="#333" stroke-width="1.5" marker-end="url(#pkiarr)" />
<line x1="410" y1="100" x2="410" y2="168" stroke="#333" stroke-width="1.5" marker-end="url(#pkiarr)" />
<line x1="410" y1="100" x2="665" y2="168" stroke="#333" stroke-width="1.5" marker-end="url(#pkiarr)" />
<line x1="155" y1="230" x2="82" y2="298" stroke="#333" stroke-width="1.5" marker-end="url(#pkiarr)" />
<line x1="155" y1="230" x2="217" y2="298" stroke="#333" stroke-width="1.5" marker-end="url(#pkiarr)" />
<line x1="410" y1="230" x2="347" y2="298" stroke="#333" stroke-width="1.5" marker-end="url(#pkiarr)" />
<line x1="410" y1="230" x2="472" y2="298" stroke="#333" stroke-width="1.5" marker-end="url(#pkiarr)" />
<line x1="665" y1="230" x2="665" y2="298" stroke="#333" stroke-width="1.5" marker-end="url(#pkiarr)" />
<rect x="20" y="380" width="780" height="46" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="410" y="400" text-anchor="middle" font-weight="bold" fill="#111">Shared services (Industrial DMZ and Level 3)</text>
<text x="410" y="418" text-anchor="middle" fill="#111">Enrollment: EST / SCEP / CMP / OPC UA GDS Validation: OCSP / CRL / trust-list push</text>
</svg>

#### Trust Model Options

| Model | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Self-signed pinning** | Each device uses a self-signed certificate; peers pin it individually | No CA infrastructure; works on simple devices | Pairwise trust does not scale; hard to rotate or revoke |
| **Dedicated OT PKI (own root)** | Asset owner runs a separate OT root and issuing CAs | Independence from IT outages; tailored policy; limits blast radius | Needs staff, tooling, and key ceremony processes |
| **Subordinate of enterprise PKI** | OT issuing CA chained to the corporate root | Reuses corporate governance and tooling | Couples OT trust to IT compromise; root rotation affects OT devices |
| **Per-site or per-zone issuing CAs** | Separate issuing CAs for plants or zones under one OT root | Limits damage if one CA is compromised; supports local survivability | More CAs to operate |
| **Vendor-operated PKI** | OEM issues identities (for example IDevIDs) | Strong factory identity | Limited owner control; trust-anchor management across multiple vendors |
| **Managed or cloud PKI service** | CA operated as a service | Lower operations burden | Connectivity and data-residency considerations; unsuitable for isolated zones without a local CA |

A widely used pattern is a **two-tier hierarchy with an offline OT root and online issuing CAs scoped by purpose** (devices, users and services, code signing). Cross-signing or a documented root-rotation plan keeps the design flexible when the algorithm or the organization changes.

**Self-signed trust scaling.** If every one of $N$ devices must pin every other device's self-signed certificate, the total number of trust entries is:

$$T_{\text{self-signed}} = N(N-1) \qquad \text{versus} \qquad T_{\text{CA}} = N$$

where a CA-based design needs only one trust anchor per device. For $N = 200$, that is $39{,}800$ entries versus $200$.

---

### Certificate Path Validation

A relying party accepts a certificate $C_n$ only if it can build and validate a chain $C_0$ (trust anchor), $C_1, \dots, C_n$ (end entity). Following RFC 5280, at validation time $t$:

$$\forall i \in [1,n]:\ \text{Verify}(PK_{C_{i-1}},\ C_i) \ \wedge\ t \in [\text{notBefore}_i,\ \text{notAfter}_i] \ \wedge\ \neg\,\text{revoked}(C_i)$$

along with checks for Basic Constraints, `pathLenConstraint`, Key Usage, EKU, Name Constraints, and policy processing.

Two practical consequences:

1. **A leaf should not outlive its issuer.** Set validity so that:

$$\text{notAfter}_{\text{leaf}} \le \text{notAfter}_{\text{issuer}}$$

Otherwise the chain fails when the issuer expires, even if the leaf is still inside its own validity.

2. **Time is an input to validation.** A device with a wrong clock may reject a perfectly valid certificate as "not yet valid" or "expired". This makes secure time synchronization a PKI dependency (see the time section below).

---

### Certificate Profiles for Common OT Use Cases

| Use Case | Typical Subject / SAN | Key Usage / EKU | Notes |
| --- | --- | --- | --- |
| **OPC UA application instance certificate** | CN = application name; SAN: URI (application URI), DNS, IP | RSA profiles: digitalSignature, nonRepudiation, keyEncipherment, dataEncipherment; EKU serverAuth and clientAuth. ECC profiles use digitalSignature only | The application URI in the certificate must match the application's configuration. Key length and hash must satisfy the offered SecurityPolicy |
| **OPC UA user identity (X.509 user token)** | CN = user | digitalSignature; EKU clientAuth | Authenticates the human or service to the server; the server maps the identity to a role |
| **EtherNet/IP CIP Security device certificate** | Device identity | digitalSignature; EKU serverAuth and clientAuth | Used for TLS (TCP) and DTLS (UDP); details depend on the CIP Security specification version |
| **Modbus/TCP Security** | Client and server identity | EKU serverAuth, clientAuth | Mutual TLS on TCP port 802; the client certificate carries a role in a Modbus-specific extension used for authorization |
| **BACnet/SC node** | Node identity | EKU per profile | Mutual TLS 1.3 over WebSockets |
| **802.1X EAP-TLS device or user cert** | Device name or user principal | digitalSignature; EKU clientAuth | RADIUS server maps certificate to identity and VLAN or ACL policy |
| **HMI / SCADA / historian TLS server** | DNS and IP SAN | digitalSignature, keyEncipherment (RSA); EKU serverAuth | Typically 1-year or shorter, automated renewal |
| **Remote access (VPN, jump host, smartcard logon)** | User principal name | digitalSignature; EKU clientAuth, smartcardLogon where applicable | Stored on hardware tokens when possible |
| **MQTT / IIoT gateway client** | Client ID in CN or SAN | digitalSignature; EKU clientAuth | Broker authorizes topics by certificate identity |
| **Firmware / logic signing** | Organization / product line | digitalSignature; EKU codeSigning | Key lives in an HSM with strict approval; separate CA chain |
| **OCSP responder** | Responder name | EKU OCSPSigning | Short-lived, rotated frequently |

---

### Enrollment and Provisioning

#### Enrollment Protocols

| Protocol | Standard | Characteristics | OT Fit |
| --- | --- | --- | --- |
| **EST** (Enrollment over Secure Transport) | RFC 7030 | HTTPS-based; CA certs retrieval, simple enroll, re-enroll, server-side key generation option; client auth by existing certificate or credentials | Strong choice for new-device automation. CIP Security and several vendor ecosystems use or support EST (version dependent) |
| **SCEP** | RFC 8894 | Older, widely implemented; uses a challenge password or pre-shared secret | Common in network equipment; weaker security model than EST |
| **CMP** | RFC 4210 | Feature-rich management protocol; supports proof of possession, revocation requests, and key update | Used in industrial PKIs and some vendor systems |
| **ACME** | RFC 8555 | Automated challenge-based issuance | Best for server-side TLS (HMIs, gateways); less suited to constrained devices |
| **OPC UA Global Discovery Server (GDS) / Certificate Management** | OPC UA Part 12 | Application registration, certificate requests, trust-list distribution, and **push management** so the GDS can update a server's certificate and trust list | Purpose-built for OPC UA applications |
| **BRSKI** (Bootstrapping Remote Secure Key Infrastructures) | RFC 8995 | Zero-touch onboarding using the device IDevID and a manufacturer-signed voucher | Emerging in industrial networks; vendor support varies |
| **FIDO Device Onboard (FDO)** | FIDO Alliance specification | Supply-chain onboarding that ties a device to an owner | Emerging; check the current specification version |
| **Manual provisioning** | n/a | Operator loads key and certificate through a local tool or USB | Still common for legacy devices; error-prone, so wrap it in procedure and inventory |

#### Proof of Possession and Request Validation

A **Certificate Signing Request (CSR, PKCS#10)** is signed with the private key it certifies. This proves possession. The RA (or CA) must additionally decide whether the requester is entitled to the requested name. Typical OT controls:

- Match the requested name against an **allow-list from the asset inventory** (serial number, planned application URI, MAC address).
- Require **approval** for privileged profiles (code signing, CA, user certificates for administrators).
- Authenticate the enrollment channel with an **existing credential** (factory IDevID, one-time token, or operator login).
- **Rate-limit** and log all requests, and alert on anomalies such as many requests from one source.

#### Enrollment Sequence (EST Pattern)

```mermaid
sequenceDiagram
    participant D as Device
    participant R as EST Server / RA
    participant C as Issuing CA
    participant I as Asset Inventory
    D->>R: GET /cacerts (bootstrap trust anchor verified out of band)
    R-->>D: CA certificate chain
    D->>D: Generate key pair in secure element or TPM
    D->>R: POST /simpleenroll (PKCS#10 CSR, authenticated with IDevID or token)
    R->>I: Check serial number and requested names
    I-->>R: Entitled / not entitled
    alt Entitled
        R->>C: Forward validated request
        C-->>R: Signed device certificate
        R-->>D: Certificate (PKCS#7 certs-only)
        D->>D: Install certificate and update trust list
    else Not entitled
        R-->>D: 401 or 403 and security event logged
    end
```

---

### Certificate Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Manufactured: IDevID installed or key generated
    Manufactured --> Onboarding: power-on and network join
    Onboarding --> Operational: operational certificate issued
    Operational --> Renewing: renewal window reached
    Renewing --> Operational: new certificate installed
    Operational --> Revoked: compromise or decommission
    Operational --> Expired: renewal missed
    Expired --> Onboarding: re-enrollment
    Revoked --> [*]
```

#### Validity Periods (Typical Practice)

These are common guidelines, not mandates. Select values with your risk assessment and the capabilities of your devices.

| Certificate Type | Typical Validity | Rationale |
| --- | --- | --- |
| Offline root CA | 15 to 25 years | Rotating the root means updating every trust store, which is expensive in OT |
| Issuing CA | 5 to 10 years | Must outlive the leaves it signs |
| Device certificates with automated renewal | 1 to 3 years | Limits exposure from key compromise; renewal is routine |
| Device certificates without automated renewal | Longer, up to device life | Trades security for feasibility, so compensate with strong key storage and trust-list removal capability |
| HMI / server TLS | 1 year or less | Easy to automate |
| User and smartcard certificates | 1 to 3 years | Aligned with token lifecycle |
| OCSP responder | Days to weeks | Short exposure of the responder key |

Private PKIs are not bound by public web PKI lifetime policies, but all validity decisions should consider the operational cost of renewal against the exposure window.

#### Renewal Capacity Planning

If $N$ devices carry certificates of lifetime $T_{\text{life}}$ and each is renewed once a fraction $f$ of its lifetime has elapsed, the average renewal rate is:

$$\lambda = \frac{N}{f \cdot T_{\text{life}}}$$

Example: $N = 20{,}000$ devices, $T_{\text{life}} = 730$ days, and $f = 0.67$ gives $\lambda = \dfrac{20000}{0.67 \times 730} \approx 41$ renewals per day on average. Provision the CA, RA, and network so that bursts (such as many devices sharing the same issue date after a mass commissioning) are handled. Spread issue dates by adding jitter at commissioning or staggering renewal windows.

#### Decommissioning

When an asset is retired or transferred: revoke or remove its certificate from peer trust lists, erase or destroy its private key, update the inventory, and record the action. Re-sold or returned equipment with a retained private key is a common leak path.

---

### Validation and Revocation

#### Revocation Mechanisms

| Mechanism | How It Works | Strengths | Weaknesses in OT |
| --- | --- | --- | --- |
| **CRL** (Certificate Revocation List) | CA publishes a signed list of revoked serial numbers with `thisUpdate` and `nextUpdate` | Works offline once downloaded; simple | Size grows with revocations; stale between updates; an expired CRL can cause hard-fail rejection of all certificates |
| **OCSP** (RFC 6960) | Client queries a responder for the status of one certificate | Small, timely responses | Requires reachable responder; latency; privacy and availability concerns |
| **OCSP stapling** | Server attaches a fresh signed OCSP response to the TLS handshake | Removes client-to-responder dependency | Requires server and client support; not universal on embedded stacks |
| **Short-lived certificates** | Lifetime so short that revocation is unnecessary | No revocation infrastructure needed | Requires reliable automated renewal and time sync |
| **Trust-list push / removal** | Management system removes the certificate or its issuer from the peer's trust list | Works for pinned and self-signed models; OPC UA GDS push management supports this | Needs an authenticated management channel to every peer |
| **Deny-list at AAA / NAC / gateway** | RADIUS, NAC, or a firewall blocks the identity | Central enforcement without device support | Does not protect direct peer-to-peer connections |

#### CRL Sizing and Validity

Approximate CRL size, where $n_{\text{rev}}$ is the number of revoked entries and each entry occupies roughly $s_e$ bytes (serial number, revocation date, optional reason code, typically in the tens of bytes):

$$S_{\text{CRL}} \approx S_{\text{header}} + n_{\text{rev}} \cdot s_e$$

For $n_{\text{rev}} = 1{,}000$ and $s_e \approx 40$ bytes, the CRL is on the order of 40 KB. This is small for a LAN but significant over a low-bandwidth link.

The CRL validity window is:

$$W_{\text{CRL}} = \text{nextUpdate} - \text{thisUpdate}$$

Choose $W_{\text{CRL}}$ larger than the publication interval plus the longest expected distribution delay to disconnected zones. A CRL that expires while a zone is isolated can break every certificate-based connection if devices hard-fail.

#### Soft-Fail versus Hard-Fail

- **Hard-fail:** reject the certificate if revocation status cannot be determined. This is more secure but can halt production during a network or responder outage.
- **Soft-fail:** accept the certificate if status is unavailable. This is more available but allows an attacker who blocks the check to use a revoked certificate.

For OT, use a deliberate, documented per-zone choice. A common approach is hard-fail with highly available local validation services for critical enclaves, combined with short validity and trust-list management as a backstop. [Inference] Many embedded stacks do not perform online revocation checks at all, so confirm actual device behavior in testing.

#### Air-Gapped and Intermittent Zones

- Publish **CRLs and trust-list bundles** through a controlled transfer process (data diode, signed removable media, or a one-way file gateway), and verify signatures on import.
- Place a **local issuing CA or RA** inside the zone, subordinate to the OT root, so enrollment and renewal remain possible when the WAN is down.
- Prefer **longer CRL validity** and **overlap periods** in disconnected zones, and prefer short-lived certificates only when automated renewal is reliable.

---

### Key Protection and Ceremonies

#### Hardware Protection

| Mechanism | Used For | Notes |
| --- | --- | --- |
| **HSM** (network-attached or PCIe) | CA signing keys, code-signing keys | Prefer validated modules (for example FIPS 140-3 validated, at the level your policy requires) |
| **Smartcard / USB token** | Administrator and user keys; offline root key custodians | Supports PIN plus possession |
| **TPM 2.0** | Workstation, gateway, and server keys | Supports measured boot and key sealing |
| **Secure element / secure enclave** | Embedded device private keys | Key generated on device and never exported |
| **Software keystore** | Last resort | Protect with file permissions, disk encryption, and secrets management; avoid for CA keys |

#### Root CA Key Ceremony (Outline)

1. Define roles (ceremony administrator, key custodians, witness, auditor) and prepare a written script.
2. Use an air-gapped, clean-installed host in a controlled room with logged entry.
3. Initialize the HSM, and generate the root key pair inside it.
4. Split administrative access using an **M-of-N** scheme (for example 3 of 5 custodians).
5. Self-sign the root certificate and sign the issuing CA certificates.
6. Record hashes (fingerprints) of all produced certificates and publish them through an out-of-band channel for later verification.
7. Back up the HSM according to vendor procedure, store copies in separate secured locations, and seal and log all media.
8. Archive the signed ceremony record.

**Threshold secrets.** Shamir's scheme underlies many M-of-N designs. A secret $a_0$ is the constant term of a random polynomial of degree $k-1$ over a finite field:

$$f(x) = a_0 + a_1 x + a_2 x^2 + \dots + a_{k-1}x^{k-1} \pmod p$$

Each of $n$ custodians receives a share $(x_i, f(x_i))$. Any $k$ shares reconstruct $a_0$, and fewer than $k$ reveal nothing about it. Many HSMs implement their own quorum mechanism, so follow the vendor's documented procedure.

#### Role Separation in PKI Operations

| Role | Responsibility | Must Not Also Be |
| --- | --- | --- |
| Root CA administrator / custodian | Operate the offline root | Online CA operator |
| Issuing CA administrator | Maintain CA software and policy | Auditor |
| RA operator | Approve enrollment requests | Issuing CA administrator |
| HSM security officer | Manage HSM partitions and quorum | RA operator |
| PKI auditor | Review logs and conformance | Any operational PKI role |

---

### Time, Constrained Devices, and Crypto-Agility

#### Time Dependence

Certificate validity checks, OCSP freshness, CRL `nextUpdate`, and Kerberos-style ticketing all need a reliable clock.

- Many embedded devices have **no battery-backed real-time clock**. After power loss they may boot with a default date and reject certificates as "not yet valid".
- Provide authenticated time (NTP with authentication or Network Time Security per RFC 8915, or PTP in time-sensitive networks) inside each zone and monitor offsets.
- Where possible, make devices obtain time **before** starting certificate-validated sessions, and log time-related validation failures distinctly.

#### Constrained Device Considerations

- Prefer **ECC** over RSA for flash, RAM, and handshake time savings.
- Keep **certificate chains short** (two tiers) and send only the necessary intermediates.
- Account for **trust-store capacity**: a device that can hold only a few trust anchors constrains your hierarchy design.
- Use **session resumption** (TLS) or long-lived secure channels (OPC UA) so full handshakes are rare.
- For protocols over UDP (DTLS), keep handshake messages small to avoid fragmentation.

#### Crypto-Agility and Post-Quantum Readiness

OT assets installed today may still be operating when current public-key algorithms are considered weak against large-scale quantum computers. NIST finalized its first post-quantum standards in August 2024: FIPS 203 (ML-KEM, key encapsulation), FIPS 204 (ML-DSA, signatures), and FIPS 205 (SLH-DSA, hash-based signatures). Stateful hash-based signatures (LMS and XMSS, covered by NIST SP 800-208) are already usable for firmware signing.

Practical steps:

- Select devices whose firmware can be **updated to change algorithms**, and ask vendors about their post-quantum roadmap.
- Use **firmware-signing** designs that can support new signature algorithms or hybrid signing.
- Keep an **algorithm and key inventory** (a cryptographic bill of materials) so affected systems can be identified.
- NIST's transition guidance (NIST IR 8547, published first as an initial public draft in November 2024) proposed deprecating quantum-vulnerable algorithms by 2030 and disallowing them by 2035. [Unverified] Confirm the current status and dates of the final publication before using them in a plan.
- Authentication-oriented certificates are generally less exposed to "harvest now, decrypt later" than long-term confidentiality, but long-lived roots and firmware-signing keys deserve earlier attention.

---

### Standards and Framework Mapping

| Standard / Specification | Relevance |
| --- | --- |
| **RFC 5280** | X.509 certificate and CRL profile; path validation |
| **RFC 6960** | OCSP |
| **RFC 7030, 8894, 4210, 8555, 8995** | EST, SCEP, CMP, ACME, BRSKI |
| **RFC 3647** | Framework for Certificate Policy (CP) and Certification Practice Statement (CPS) |
| **IEEE 802.1AR** | Secure device identity (IDevID, LDevID) |
| **IEC 62443-3-3** | System requirements: SR 1.8 (public key infrastructure certificates), SR 1.9 (strength of public key authentication), SR 4.3 (use of cryptography) |
| **IEC 62443-4-2** | Component requirements: CR 1.8, CR 1.9, CR 4.3 for devices and applications |
| **IEC 62443-2-1 / 2-4** | Asset-owner security program and service-provider requirements, relevant to key and certificate management processes |
| **IEC 62351-9** | Key management for power system communication security (certificate handling and symmetric key distribution) |
| **IEC 62351-3 / -4 / -5 / -6 / -8** | TLS profiles, MMS security, 60870-5 security, GOOSE/SV security, role-based access control |
| **OPC UA Part 2, 4, 6, 12** | Security model, secure channel and certificates, mappings, and discovery and global services |
| **ODVA CIP Security** | Certificate-based device and user authentication for EtherNet/IP |
| **Modbus/TCP Security Protocol Specification** | Mutual TLS and role-in-certificate model |
| **ASHRAE 135 Annex (BACnet/SC)** | TLS-secured BACnet |
| **NIST SP 800-57** | Key management recommendations, cryptoperiods |
| **NIST SP 800-52, 800-63, 800-82 Rev. 3, 800-53 Rev. 5** | TLS guidance, digital identity, OT security, control families (SC-12, SC-13, SC-17 relate to key management, cryptography, and PKI certificates) |
| **NERC CIP** (power sector) | Requirements touching authentication, remote access, and system security management |

**Note on DNP3.** DNP3 Secure Authentication (IEEE 1815) is built primarily around symmetric keys (update keys and session keys). The standard also defines asymmetric update-key-change methods that depend on public-key credentials. Support is implementation- and version-dependent, so verify per product.

---

### Practical Examples

#### Example 1: Build an Offline Root CA and an Online Issuing CA with OpenSSL

The example demonstrates concepts for a lab or test PKI. Production CA keys belong in an HSM with a documented key ceremony. Commands and option names can vary slightly between OpenSSL versions (examples target OpenSSL 3.x).

**Directory layout**

```text
pki/
  root/     (offline)  private/ certs/ newcerts/ crl/ index.txt serial crlnumber root.cnf
  issuing/  (online)   private/ certs/ newcerts/ crl/ index.txt serial crlnumber issuing.cnf
```

**Root configuration (`root.cnf`, essential parts)**

```text
[ ca ]
default_ca = CA_root

[ CA_root ]
dir               = ./pki/root
database          = $dir/index.txt
new_certs_dir     = $dir/newcerts
serial            = $dir/serial
crlnumber         = $dir/crlnumber
private_key       = $dir/private/root.key.pem
certificate       = $dir/certs/root.cert.pem
default_md        = sha384
policy            = policy_loose
default_days      = 3650
default_crl_days  = 365
unique_subject    = no

[ policy_loose ]
organizationName       = optional
commonName             = supplied

[ req ]
distinguished_name = req_dn
string_mask        = utf8only
prompt             = no

[ req_dn ]
O  = Plant Example
CN = Plant Example OT Root CA

[ v3_root_ca ]
subjectKeyIdentifier   = hash
authorityKeyIdentifier = keyid:always,issuer
basicConstraints       = critical, CA:true
keyUsage               = critical, keyCertSign, cRLSign

[ v3_issuing_ca ]
subjectKeyIdentifier   = hash
authorityKeyIdentifier = keyid:always,issuer
basicConstraints       = critical, CA:true, pathlen:0
keyUsage               = critical, keyCertSign, cRLSign
nameConstraints        = critical, permitted;DNS:.plant.example, permitted;IP:10.10.0.0/255.255.0.0
crlDistributionPoints  = URI:http://pki.ot.plant.example/crl/root.crl
```

**Commands**

```bash
# 1. Prepare databases
mkdir -p pki/root/{private,certs,newcerts,crl} pki/issuing/{private,certs,newcerts,crl}
touch pki/root/index.txt pki/issuing/index.txt
echo 1000 > pki/root/serial;    echo 1000 > pki/root/crlnumber
echo 1000 > pki/issuing/serial; echo 1000 > pki/issuing/crlnumber

# 2. Root key (encrypted) and self-signed root certificate, 20 years
openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:P-384 \
  -aes-256-cbc -out pki/root/private/root.key.pem
openssl req -config pki/root/root.cnf -key pki/root/private/root.key.pem \
  -new -x509 -days 7300 -sha384 -extensions v3_root_ca \
  -out pki/root/certs/root.cert.pem

# 3. Issuing CA key and CSR
openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:P-384 \
  -aes-256-cbc -out pki/issuing/private/issuing.key.pem
openssl req -new -sha384 -key pki/issuing/private/issuing.key.pem \
  -subj "/O=Plant Example/CN=Plant Example Device Issuing CA" \
  -out pki/issuing/issuing.csr.pem

# 4. Root signs the issuing CA for 10 years (done on the offline host)
openssl ca -config pki/root/root.cnf -extensions v3_issuing_ca \
  -days 3650 -notext -md sha384 \
  -in pki/issuing/issuing.csr.pem -out pki/issuing/certs/issuing.cert.pem
```

**Issuing CA end-entity profile for an OPC UA application (`issuing.cnf` excerpt)**

```text
[ v3_opcua_app ]
basicConstraints       = critical, CA:false
subjectKeyIdentifier   = hash
authorityKeyIdentifier = keyid,issuer
keyUsage               = critical, digitalSignature, nonRepudiation, keyEncipherment, dataEncipherment
extendedKeyUsage       = serverAuth, clientAuth
subjectAltName         = $ENV::SAN
crlDistributionPoints  = URI:http://pki.ot.plant.example/crl/issuing.crl
authorityInfoAccess    = caIssuers;URI:http://pki.ot.plant.example/ca/issuing.cer
```

The `keyEncipherment` and `dataEncipherment` bits apply to RSA keys. Use a key-usage set matching the algorithm and the OPC UA profile you deploy (ECC profiles use `digitalSignature`).

**Issue a device certificate**

```bash
# Device generates its own key and CSR (ideally inside its secure element)
openssl req -new -newkey rsa:2048 -nodes -keyout plc01.key.pem \
  -subj "/O=Plant Example/OU=Line1/CN=plc01" -out plc01.csr.pem

# Issuing CA signs, supplying the SAN through an environment variable
SAN="URI:urn:plant.example:line1:plc01:opcua-server,DNS:plc01.line1.plant.example,IP:10.10.30.11" \
openssl ca -config pki/issuing/issuing.cnf -extensions v3_opcua_app \
  -days 730 -notext -md sha256 \
  -in plc01.csr.pem -out plc01.cert.pem

# Verify the chain
openssl verify -CAfile pki/root/certs/root.cert.pem \
  -untrusted pki/issuing/certs/issuing.cert.pem plc01.cert.pem
```

**Output (illustrative)**

```text
plc01.cert.pem: OK
```

**Inspect key fields**

```bash
openssl x509 -in plc01.cert.pem -noout -subject -issuer -dates -ext subjectAltName,keyUsage,extendedKeyUsage
```

```text
subject=O = Plant Example, OU = Line1, CN = plc01
issuer=O = Plant Example, CN = Plant Example Device Issuing CA
notBefore=Jan  5 08:00:00 2026 GMT
notAfter=Jan  5 08:00:00 2028 GMT
X509v3 Subject Alternative Name:
    URI:urn:plant.example:line1:plc01:opcua-server, DNS:plc01.line1.plant.example, IP Address:10.10.30.11
X509v3 Key Usage: critical
    Digital Signature, Non Repudiation, Key Encipherment, Data Encipherment
X509v3 Extended Key Usage:
    TLS Web Server Authentication, TLS Web Client Authentication
```

The URI constraint in Name Constraints is intentionally omitted: URI constraints apply to the host portion of URIs and do not meaningfully constrain `urn:` application URIs. Test critical Name Constraints against your devices' stacks before relying on them.

#### Example 2: Revoke a Certificate and Publish a CRL

```bash
# Revoke with a reason code
openssl ca -config pki/issuing/issuing.cnf -revoke plc01.cert.pem -crl_reason keyCompromise

# Generate and inspect a new CRL
openssl ca -config pki/issuing/issuing.cnf -gencrl -out pki/issuing/crl/issuing.crl.pem
openssl crl -in pki/issuing/crl/issuing.crl.pem -noout -text | head -20

# Build a bundle of CA certificates and CRL, then test revocation checking
cat pki/root/certs/root.cert.pem pki/issuing/certs/issuing.cert.pem \
    pki/issuing/crl/issuing.crl.pem > crl-check-bundle.pem
openssl verify -crl_check -CAfile crl-check-bundle.pem plc01.cert.pem
```

**Output (illustrative)**

```text
CN = plc01
error 23 at 0 depth lookup: certificate revoked
error plc01.cert.pem: verification failed
```

The exact error text and the need for a CRL for every CA in the chain (use `-crl_check_all` for full-chain checking) depend on the OpenSSL version and options.

#### Example 3: EST Enrollment with `curl` and OpenSSL

Server paths may include an optional label (`/.well-known/est/<label>/...`), and authentication methods vary by implementation.

```bash
# 1. Fetch the CA chain (verify its fingerprint out of band before trusting it)
curl -sS --cacert bootstrap-trust.pem \
  https://est.ot.plant.example/.well-known/est/cacerts \
| base64 -d | openssl pkcs7 -inform DER -print_certs -out ca-chain.pem

# 2. Generate key and DER-format PKCS#10 CSR
openssl req -new -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -noenc \
  -keyout dev.key.pem -subj "/CN=plc01" -outform DER -out dev.csr.der

# 3. Base64-encode the CSR without line breaks (GNU base64; syntax differs on macOS)
base64 -w0 dev.csr.der > dev.csr.b64

# 4. Enroll, authenticating with the factory IDevID as TLS client certificate
curl -sS --cacert ca-chain.pem --cert idevid.cert.pem --key idevid.key.pem \
  -H "Content-Type: application/pkcs10" \
  -H "Content-Transfer-Encoding: base64" \
  --data-binary @dev.csr.b64 \
  https://est.ot.plant.example/.well-known/est/simpleenroll -o dev.p7.b64

# 5. Extract the issued certificate
base64 -d dev.p7.b64 | openssl pkcs7 -inform DER -print_certs -out dev.cert.pem
```

**Output**

```text
dev.cert.pem now contains the newly issued LDevID and, if returned, the issuing CA certificate.
```

A device performing EST natively would do the same with an embedded EST client. Re-enrollment (`/simplereenroll`) uses the existing certificate for TLS client authentication.

#### Example 4: OPC UA PKI Trust Store Layout

The OPC Foundation reference implementations commonly use a directory-based PKI store (exact paths are implementation-specific):

```text
pki/
  own/
    certs/       <- this application's instance certificate
    private/     <- this application's private key
  trusted/
    certs/       <- trusted peer or CA certificates
    crl/         <- CRLs for trusted CAs
  issuers/
    certs/       <- intermediate CA certificates
    crl/         <- CRLs for issuer CAs
  rejected/
    certs/       <- certificates seen but not trusted (for operator review)
```

Operational practice:

- Review the `rejected/` store: an operator promotes a certificate to `trusted/` only after verifying its thumbprint through an out-of-band channel.
- With a CA-based design, place the **CA certificate** (not each leaf) in `trusted/certs` and the intermediates in `issuers/certs`, along with their CRLs.
- With a GDS, the server's trust list and certificate are updated by **push management**, so no one edits these directories by hand.

#### Example 5: Certificate Expiry Audit Script (Python)

Requires the `cryptography` package. The `not_valid_after_utc` attribute exists in cryptography 42 and later. The script falls back to the older naive attribute otherwise.

```python
#!/usr/bin/env python3
"""Scan a directory tree for certificates and report expiry, key type, and SANs."""
import sys
import pathlib
import datetime as dt

from cryptography import x509
from cryptography.hazmat.primitives.asymmetric import rsa, ec

WARN_DAYS = 90
CRIT_DAYS = 30
EXTS = {".pem", ".crt", ".cer", ".der"}


def load_cert(path: pathlib.Path) -> x509.Certificate:
    data = path.read_bytes()
    try:
        return x509.load_pem_x509_certificate(data)
    except ValueError:
        return x509.load_der_x509_certificate(data)


def not_after(cert: x509.Certificate) -> dt.datetime:
    if hasattr(cert, "not_valid_after_utc"):
        return cert.not_valid_after_utc
    return cert.not_valid_after.replace(tzinfo=dt.timezone.utc)


def key_desc(cert: x509.Certificate) -> str:
    pub = cert.public_key()
    if isinstance(pub, rsa.RSAPublicKey):
        return f"RSA-{pub.key_size}"
    if isinstance(pub, ec.EllipticCurvePublicKey):
        return f"EC-{pub.curve.name}"
    return type(pub).__name__


def san_summary(cert: x509.Certificate) -> str:
    try:
        san = cert.extensions.get_extension_for_class(x509.SubjectAlternativeName).value
    except x509.ExtensionNotFound:
        return "-"
    uris = san.get_values_for_type(x509.UniformResourceIdentifier)
    dns = san.get_values_for_type(x509.DNSName)
    return ",".join(uris + dns) or "-"


def main(root: str) -> int:
    now = dt.datetime.now(dt.timezone.utc)
    worst = 0
    print(f"{'STATUS':8} {'DAYS':>6}  {'KEY':12} {'SUBJECT':28} {'SAN':40} FILE")
    for p in sorted(pathlib.Path(root).rglob("*")):
        if not p.is_file() or p.suffix.lower() not in EXTS:
            continue
        try:
            cert = load_cert(p)
        except Exception:
            continue  # not a certificate file
        days = (not_after(cert) - now).days
        if days < 0:
            status, worst = "EXPIRED", max(worst, 2)
        elif days <= CRIT_DAYS:
            status, worst = "CRITICAL", max(worst, 2)
        elif days <= WARN_DAYS:
            status, worst = "WARNING", max(worst, 1)
        else:
            status = "OK"
        subject = cert.subject.rfc4514_string()[:28]
        print(f"{status:8} {days:>6}  {key_desc(cert):12} {subject:28} "
              f"{san_summary(cert)[:40]:40} {p}")
    return worst


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "."))
```

**Output (illustrative)**

```text
STATUS     DAYS  KEY          SUBJECT                      SAN                                      FILE
OK          412  EC-secp256r1 CN=plc01,OU=Line1,O=Plant    urn:plant.example:line1:plc01:opcua-se.. certs/plc01.pem
WARNING      61  RSA-2048     CN=hmi02,OU=Line2,O=Plant    hmi02.line2.plant.example                certs/hmi02.pem
CRITICAL     12  RSA-2048     CN=hist01,O=Plant Example    hist01.plant.example                     certs/hist01.pem
EXPIRED      -3  RSA-2048     CN=gw07,OU=Utilities,O=Pl    gw07.utilities.plant.example             certs/gw07.pem
```

The script's exit code (0, 1, or 2) can feed a scheduler, SIEM alert, or CMDB ticket. Production environments should also query live endpoints (for example, TLS handshake probes) because the certificate actually served may differ from the file on disk.

#### Example 6: Certificate Issuance Request Approval Policy (Pseudo-Policy)

```text
RULE enroll_device_cert:
  IF request.profile == "opcua-app"
     AND request.csr.signature is valid
     AND request.auth in {factory_idevid, one_time_token}
     AND inventory.lookup(serial=request.serial) EXISTS
     AND request.san.uri MATCHES inventory.expected_app_uri
     AND request.key.algorithm IN {EC-P256, RSA-2048+}
  THEN auto_approve; issue(validity=730d)
  ELSE IF request.profile IN {"user-admin", "code-signing", "sub-ca"}
  THEN require_two_person_approval
  ELSE reject; raise_security_event
```

Policy-driven issuance lets routine device renewals run unattended while privileged certificates stay under human control.

---

### Integration with Authentication and Authorization

- **802.1X / EAP-TLS:** the switch passes the device's certificate to a RADIUS server, which validates the chain and revocation status and returns VLAN or ACL authorization. This replaces MAC-address-only methods where devices support a supplicant.
- **Role mapping:** protocols such as Modbus/TCP Security carry a role in the certificate itself. Others (OPC UA) map the certificate identity to roles at the server, and a directory or policy system performs the mapping for the rest.
- **Smartcard logon and jump hosts:** user certificates on hardware tokens enable multi-factor access to privileged systems and Kerberos PKINIT where an OT directory is used.
- **Certificate-to-account mapping:** bind certificates to accounts through unique identifiers (UPN, serial, or key identifier) rather than easily forged display names.
- **Audit:** log each issuance, renewal, revocation, and failed validation with the identity, so certificate use can be correlated with operator and process activity.

---

### Reference Architecture

```mermaid
flowchart TB
    subgraph OFFLINE["Secure Offline Facility"]
        ROOT["Offline Root CA (HSM, M-of-N custodians)"]
    end
    subgraph DMZ["Industrial DMZ (Level 3.5)"]
        RA["RA / EST Gateway"]
        VA["OCSP Responder / CRL Repository"]
        JH["Jump Host / PAM (smartcard login)"]
    end
    subgraph L3["Operations (Level 3)"]
        ICA["Issuing CAs (devices, users, services)"]
        GDS["OPC UA GDS / Certificate Manager"]
        INV["Asset and Certificate Inventory"]
        SIEM["SIEM / Log Collector"]
        NTP["Authenticated Time Source"]
    end
    subgraph L2["Supervisory and Control (Levels 1-2)"]
        HMI["HMI / SCADA / Historian"]
        PLC["PLC / RTU / IED"]
        SW["802.1X Switches"]
    end
    ROOT -. "signs issuing CAs (rare, manual)" .-> ICA
    RA --> ICA
    ICA --> VA
    GDS --> ICA
    INV --> RA
    HMI --> GDS
    PLC --> RA
    SW -- "RADIUS EAP-TLS" --> VA
    NTP --> HMI
    NTP --> PLC
    ICA --> SIEM
    RA --> SIEM
    JH --> HMI
```

**Key design principles**

- **Local survivability:** the issuing CA, validation services, and time source needed to keep a plant running must be reachable from within the plant.
- **Blast-radius control:** use separate issuing CAs by function or site, so one compromise does not invalidate all trust.
- **Offline root:** the root issues only rare subordinate CA certificates and CRLs.
- **Centralized visibility:** one inventory of every certificate, owner, expiry, and device, feeding monitoring.

---

### Governance, Policy, and Operations

#### Documents

- **Certificate Policy (CP):** what the PKI is for, the assurance level, and who may obtain certificates.
- **Certification Practice Statement (CPS):** how the CA implements the CP (RFC 3647 provides the outline).
- **Key management plan:** generation, storage, backup, rotation, destruction, and recovery.
- **Cryptographic policy:** approved algorithms, key sizes, and the process for retiring weak ones.

#### Monitoring and Alerting

Track and alert on:

- Certificates approaching expiry (for example 90, 60, 30, 14, and 7 days)
- CRL `nextUpdate` approaching, and OCSP responder health
- Unexpected issuance (volume, profile, or requesting source)
- Validation failures by cause (expired, unknown issuer, revoked, time, name mismatch)
- Changes to trust stores on critical devices
- Access to CA hosts and HSM administrative operations

#### CA Compromise Response (Outline)

1. Declare an incident and isolate the affected CA.
2. Determine the compromise window and the set of certificates issued in it.
3. Revoke the CA certificate and issue new CRLs from the superior CA. For a root compromise, plan a new root.
4. Stand up a replacement CA with new keys inside a clean environment.
5. Re-issue certificates, and push new trust anchors to devices through authenticated management channels.
6. Review logs, find the root cause, and update controls.
7. Rehearse this plan periodically. Re-trusting thousands of devices without a rehearsed plan can take weeks.

#### Backup and Recovery

Back up CA databases, configuration, and audit logs. Protect HSM backups with the same rigor as the keys they contain, and periodically test restoration in a lab.

#### Tooling

Common platforms include Microsoft Active Directory Certificate Services, EJBCA, step-ca, HashiCorp Vault PKI, OpenXPKI, Dogtag, and vendor or managed PKI services. Protocol support (EST, SCEP, CMP, ACME), HSM integration, and high-availability features differ between products and versions, so validate against your requirements and devices.

---

### Testing and Validation

Build a test plan before production rollout, and run it in a lab that mirrors device firmware versions:

| Test Case | Expected Behavior |
| --- | --- |
| Valid certificate, correct chain | Connection succeeds |
| Expired leaf certificate | Connection rejected, clear log message |
| Not-yet-valid certificate (clock behind) | Connection rejected, time-related diagnostic |
| Unknown issuer | Connection rejected, certificate placed in a "rejected" store where applicable |
| Revoked certificate with fresh CRL | Rejected (if device performs revocation checking) |
| Expired CRL | Documented, expected behavior (hard-fail or soft-fail) |
| Wrong EKU or Key Usage | Rejected |
| Name or application URI mismatch | Rejected |
| Missing intermediate in chain | Behavior documented (some stacks require the sender to provide the full chain) |
| Renewal during an active session | Session continues or reconnects gracefully |
| Trust-list update while connected | Handled without outage |
| Device cold boot with default clock | Documented behavior, no permanent fault |
| Loss of CA, RA, or OCSP connectivity | Running plant is unaffected for the designed autonomy period |

---

### Threats and Mitigations

| Threat | Description | Mitigations |
| --- | --- | --- |
| **CA private key compromise** | Attacker can mint trusted identities | Offline root, HSM, role separation, monitoring, rehearsed recovery |
| **Rogue or unauthorized issuance** | Fraudulent enrollment request approved | RA allow-lists tied to inventory, approval workflow, rate limits |
| **Device private key extraction** | Key copied from flash, backup, or decommissioned hardware | Secure elements or TPMs, no key export, secure decommissioning |
| **Weak or default key material** | Shared or factory keys reused across devices | Per-device keys generated on device, reject known-default certificates |
| **Man-in-the-middle with substituted certificate** | Attacker presents own certificate | Mutual authentication, strict validation, trust-list control, thumbprint verification of first contact |
| **Trust-store tampering** | Attacker adds a malicious trust anchor | Integrity protection, restricted write access, signed trust lists, change alerts |
| **Expired certificate outage** | Missed renewal stops communications | Inventory, alerts, automated renewal, test of expiry procedure |
| **Revocation blind spot** | Devices do not check revocation, or checks are blocked | Short lifetimes, trust-list push, AAA deny-lists |
| **Clock manipulation** | Attacker moves device time to extend validity or force rejection | Authenticated time, monitoring of offset, bounded validation tolerance |
| **Algorithm obsolescence** | Long-lived devices outlast their cryptography | Crypto-agility, firmware update capability, algorithm inventory |
| **Compromised code-signing key** | Malicious firmware appears legitimate | Separate HSM-protected hierarchy, approval gates, signing audit, revocation and timestamping |

---

### Implementation Roadmap

1. **Inventory:** list devices, applications, protocols, current certificates, trust stores, and each asset's cryptographic capabilities (algorithms, key storage, enrollment protocol, certificate-update method, clock).
2. **Define requirements:** identify protocols that need certificates and the security level targeted for each zone (IEC 62443 zones and conduits).
3. **Design the hierarchy:** root, issuing CAs, naming, profiles, validity, revocation strategy, and zone placement.
4. **Write policy:** CP, CPS, key management plan, and role definitions.
5. **Build the infrastructure:** hold the key ceremony, deploy issuing CAs, RA, validation services, and monitoring in a lab first.
6. **Pilot:** onboard one cell or line, exercising enrollment, renewal, revocation, and failure scenarios.
7. **Roll out in waves:** prioritize remote access, jump hosts, and servers, then network devices, then controllers as firmware support permits.
8. **Operate:** run inventory and expiry reporting, perform periodic audits, rehearse recovery, and review algorithms yearly.
9. **Plan for change:** document root rotation, algorithm migration, and decommissioning procedures.

---

### Common Pitfalls

- Treating certificates as "set and forget", with no inventory or expiry alerting.
- Sharing one certificate and private key across many devices, which makes revocation impossible without affecting all of them.
- Using the enterprise CA with no thought for OT availability when the WAN or IT domain is down.
- Leaving `SecurityPolicy None` or anonymous modes enabled alongside certificates, which makes the PKI irrelevant.
- Accepting every "untrusted certificate" prompt on first connection, which turns trust-on-first-use into a habit instead of a verified thumbprint check.
- Placing the root CA online, or leaving root and issuing CA keys in software on a shared server.
- Making issuing CA validity shorter than the leaf certificates it signs.
- Ignoring clock behavior on devices without a real-time clock.
- Forgetting service-to-service and machine-to-machine certificates such as historians, gateways, and OPC UA clients.
- Neglecting firmware-signing key protection while heavily protecting TLS certificates.
- Not testing what actually happens in each device family when a CRL expires or an OCSP responder is unreachable.

---

### Quick Reference Checklist

- [ ] OT-specific PKI hierarchy defined, with an offline root and purpose-scoped issuing CAs
- [ ] CA keys generated and stored in HSMs, with documented M-of-N key ceremony
- [ ] Separate hierarchy or strict controls for code and firmware signing
- [ ] Certificate profiles defined per use case (key usage, EKU, SAN, validity)
- [ ] Unique key pair per device, generated in secure storage where available
- [ ] Automated enrollment and renewal (EST, CMP, ACME, or OPC UA GDS) wherever supported
- [ ] RA validation tied to the asset inventory, with approval for privileged profiles
- [ ] Revocation strategy per zone (CRL validity, OCSP, short lifetimes, trust-list push)
- [ ] Authenticated time distribution inside every zone
- [ ] Central certificate inventory with expiry alerts at multiple thresholds
- [ ] Documented behavior of every device type for expiry, revocation, and clock faults
- [ ] CP, CPS, and key management plan approved and reviewed
- [ ] CA compromise and root-rotation procedures written and rehearsed
- [ ] Algorithm inventory and crypto-agility plan (including post-quantum readiness)
- [ ] Logs from CAs, RAs, validation services, and devices sent to central monitoring

---

**Conclusion**

PKI gives OT environments a scalable way to establish device, user, and software identity and to protect industrial communications with mutual authentication and encryption. Its value depends on disciplined engineering: a well-scoped hierarchy, protected keys, automated and monitored lifecycle management, a revocation approach that works under real plant conditions, and planning for the long lifetimes and constrained capabilities of industrial assets. Aligning with IEC 62443, protocol-native security (OPC UA, CIP Security, Modbus/TCP Security, BACnet/SC, IEC 62351), and standardized enrollment mechanisms (EST, CMP, GDS) reduces custom work and improves interoperability.

**Related Topics**

- Authentication, Authorization, and Role-Based Access Control
- IEC 62443 Zones, Conduits, and Security Levels
- OPC UA Security: Secure Channels, Trust Lists, and GDS Push Management
- CIP Security and EtherNet/IP Certificate Provisioning
- Modbus/TCP Security and Role Extensions in X.509
- 802.1X, EAP-TLS, and Network Access Control in OT
- Hardware Roots of Trust: TPM, Secure Elements, and Secure Boot for Controllers
- Secure Firmware Update and Code Signing
- Secure Time Synchronization (NTP, NTS, PTP) in Industrial Networks
- Zero-Touch Device Onboarding (BRSKI, FDO) and Supply Chain Identity
- Post-Quantum Cryptography Migration for Long-Lifecycle Industrial Devices
- Privileged Access Management and Secure Remote Access
- Security Logging, SIEM, and Incident Response for Control Systems