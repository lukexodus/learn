## OPC UA Security Model (Certificates, Encryption, Signing, User Authentication)


### Overview

The **OPC UA Security Model** is defined primarily in **OPC UA Part 2 (Security Model)**, **Part 4 (Services)**, **Part 6 (Mappings)**, **Part 7 (Profiles)**, **Part 12 (Discovery and Global Services)**, **Part 14 (PubSub)**, and **Part 18 (Role-Based Security)**. It is part of the IEC 62541 series. Security is built into the protocol rather than bolted on, and it is designed for **defense in depth**: application authentication, channel protection, user authentication, authorization, auditing, and (for PubSub) message-level protection with group key distribution.

**Key Points**

- OPC UA separates **application identity** (who is the software instance, proven by an X.509 Application Instance Certificate) from **user identity** (who is the human or service operator, proven by a UserIdentityToken).
- Security is negotiated per **SecureChannel** using a **SecurityPolicy** (algorithm suite) and a **MessageSecurityMode** (None, Sign, SignAndEncrypt).
- Authorization is applied after authentication through access levels, user access levels, and **roles** (Part 18).
- Security is evaluated per deployment; the model protects confidentiality, integrity, authenticity, availability (via DoS mitigations), and accountability (via auditing).

### Security Objectives and Threat Model

| Objective | Threat Addressed | Primary Mechanism |
| --- | --- | --- |
| **Authentication** | Spoofed clients/servers, man-in-the-middle | X.509 certificates, user tokens |
| **Confidentiality** | Eavesdropping | Symmetric encryption of messages |
| **Integrity** | Message tampering | Digital signatures / HMAC |
| **Authorization** | Privilege misuse | Access levels, roles, permissions |
| **Non-repudiation / Accountability** | Denied actions | Audit events, AuditEntryId |
| **Availability** | Message flooding, resource exhaustion | Limits on sessions, channels, message sizes, timeouts |
| **Replay Protection** | Message replay | Sequence numbers, nonces, timestamps |

### Security Architecture Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>OPC UA Security Layers (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">OPC UA Security Layers (svg_diagram)</text>
<rect x="40" y="45" width="680" height="60" fill="#e8f0fe" stroke="#1a56db" />
<text x="380" y="68" text-anchor="middle" font-weight="bold">Application Layer</text>
<text x="380" y="90" text-anchor="middle">Authorization (Roles, AccessLevel, Permissions) + Auditing</text>
<rect x="40" y="115" width="680" height="60" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="380" y="138" text-anchor="middle" font-weight="bold">Session Layer</text>
<text x="380" y="160" text-anchor="middle">User Authentication (UserIdentityToken) bound to Session</text>
<rect x="40" y="185" width="680" height="60" fill="#fff4e5" stroke="#c77700" />
<text x="380" y="208" text-anchor="middle" font-weight="bold">SecureChannel Layer</text>
<text x="380" y="230" text-anchor="middle">Application Authentication, Signing, Encryption (SecurityPolicy + MessageSecurityMode)</text>
<rect x="40" y="255" width="680" height="60" fill="#f3e8fd" stroke="#7b1fa2" />
<text x="380" y="278" text-anchor="middle" font-weight="bold">Transport Layer</text>
<text x="380" y="300" text-anchor="middle">UA TCP / HTTPS / WebSockets</text>
<rect x="40" y="325" width="680" height="60" fill="#fce8e6" stroke="#d93025" />
<text x="380" y="348" text-anchor="middle" font-weight="bold">Network / Infrastructure</text>
<text x="380" y="370" text-anchor="middle">Firewalls, VLANs, Segmentation, 802.1X, TSN policing (802.1Qci)</text>
</svg>

### Application Authentication: Certificates

#### Application Instance Certificate

Every OPC UA application (client or server) has an **Application Instance Certificate**, an X.509 v3 certificate that identifies one installed instance of the application.

| Field / Extension | Requirement |
| --- | --- |
| **Subject CN / O** | Human-readable application and organization names |
| **Subject Alternative Name (SAN)** | Must contain the **ApplicationUri** (URI) and **hostname/DNS name or IP** for servers |
| **Key Usage** | `digitalSignature`, `nonRepudiation`, `keyEncipherment`, `dataEncipherment`, and `keyCertSign` for self-signed or CA use (per profile/policy) |
| **Extended Key Usage** | `serverAuth` and/or `clientAuth` |
| **Public Key** | RSA (2048 or larger, per policy) or ECC (per ECC-based policies) |
| **Validity Period** | Bounded; renewal required before expiry |

The **ApplicationUri** in the certificate must match the `ApplicationUri` in the application's `ApplicationDescription`. A mismatch fails validation.

#### Trust Models

| Model | Description | Typical Use |
| --- | --- | --- |
| **Self-signed with manual trust (trust list)** | Each side stores the other's certificate in a trusted store | Small systems, development |
| **CA-signed with trusted CA chain** | Certificates issued by an enterprise or public CA | Larger systems |
| **Global Discovery Server (GDS) managed** | Central **GDS** and **Certificate Manager** issue, distribute, and renew certificates and trust lists (Part 12) | Plants with many applications |

#### Certificate Stores (PKI Directory Structure)

The OPC Foundation reference stacks use a standard layout:

```plaintext
pki/
├── own/
│   ├── certs/        # This application's certificate (public)
│   └── private/      # This application's private key
├── trusted/
│   ├── certs/        # Trusted application / CA certificates
│   └── crl/          # CRLs for trusted CAs
├── issuer/
│   ├── certs/        # Issuer CA certificates (for chain building)
│   └── crl/
└── rejected/
    └── certs/        # Rejected certificates (admin review)
```

Storage layout and naming conventions vary between SDKs.

#### Certificate Validation Steps

1. **Structure and signature**: Parse, verify the signature chain up to a trusted root.
2. **Time validity**: `notBefore` ≤ now ≤ `notAfter` (with clock skew handling).
3. **Trust**: The certificate or a chain element must be in the trust list.
4. **Revocation**: Check **CRL** (Certificate Revocation List) for the issuing CA. OPC UA primarily uses CRLs; OCSP is not the baseline mechanism. [Inference: behavior depends on the SDK and deployment policy]
5. **Key usage / extended key usage** compatibility.
6. **Host name validation** (client verifies server's SAN against the endpoint host).
7. **ApplicationUri validation** against the ApplicationDescription.
8. **Key length / algorithm** conformance with the selected SecurityPolicy.

Validation failure returns a `Bad_Certificate*` status code (for example `Bad_CertificateUntrusted`, `Bad_CertificateTimeInvalid`, `Bad_CertificateRevoked`, `Bad_CertificateUriInvalid`, `Bad_CertificateHostNameInvalid`).

### SecurityPolicies and MessageSecurityModes

#### MessageSecurityMode

| Mode | Integrity | Confidentiality | Notes |
| --- | --- | --- | --- |
| `None` | No | No | Test only; no protection |
| `Sign` | Yes | No | Signed messages, readable in transit |
| `SignAndEncrypt` | Yes | Yes | Recommended for production |

#### SecurityPolicy

A **SecurityPolicy** defines the complete algorithm suite used for asymmetric operations (certificate-based), symmetric operations (message protection), key derivation, and key length limits. Each policy is identified by a URI of the form `http://opcfoundation.org/UA/SecurityPolicy#<Name>`.

| SecurityPolicy | Asymmetric Signature | Asymmetric Encryption | Symmetric Signature | Symmetric Encryption | Status |
| --- | --- | --- | --- | --- | --- |
| `None` | none | none | none | none | No security |
| `Basic128Rsa15` | RSA-SHA1 | RSA-PKCS1v1.5 | HMAC-SHA1 | AES-128-CBC | **Deprecated** |
| `Basic256` | RSA-SHA1 | RSA-OAEP (SHA-1) | HMAC-SHA1 | AES-256-CBC | **Deprecated** |
| `Basic256Sha256` | RSA-SHA256 (PKCS1v1.5) | RSA-OAEP (SHA-1) | HMAC-SHA256 | AES-256-CBC | Widely supported |
| `Aes128_Sha256_RsaOaep` | RSA-SHA256 | RSA-OAEP (SHA-1) | HMAC-SHA256 | AES-128-CBC | Current |
| `Aes256_Sha256_RsaPss` | RSA-PSS-SHA256 | RSA-OAEP (SHA-256) | HMAC-SHA256 | AES-256-CBC | Current |
| ECC policies (e.g., `ECC_nistP256`, `ECC_nistP384`, `ECC_brainpoolP256r1`, `ECC_curve25519`) | ECDSA / EdDSA | ECDH key agreement | HMAC or AEAD (per policy) | AES-CBC or ChaCha20-Poly1305 (per policy) | Newer specification versions |

Policy names, status, and exact algorithms evolve with specification releases. [Unverified: the precise set of ECC policy names and deprecation states; confirm against the current Part 7 / Part 6 versions]

Practical guidance:

- Disable `None`, `Basic128Rsa15`, and `Basic256` in production unless a legacy device requires them.
- Prefer `Aes256_Sha256_RsaPss` or `Aes128_Sha256_RsaOaep` for RSA-based deployments, and ECC policies where both endpoints support them.
- Server endpoints advertise one `EndpointDescription` per (SecurityPolicy, SecurityMode, UserTokenPolicy) combination, so disabling a policy means removing its endpoints.

### SecureChannel

A **SecureChannel** is a long-lived, application-level secure association between client and server, layered on the transport (UA-SC over UA TCP, or via HTTPS/WebSockets transport security).

#### Establishment

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: GetEndpoints (discovery, may be unsecured)
    S-->>C: EndpointDescriptions (policies, modes, server certificate, token policies)
    Note over C: Select endpoint, validate server certificate
    C->>S: OpenSecureChannelRequest (client certificate, ClientNonce) - asymmetric security
    Note over S: Validate client certificate
    S-->>C: OpenSecureChannelResponse (ServerNonce, SecurityToken, lifetime)
    Note over C,S: Derive symmetric keys from nonces
    C->>S: CreateSession (client nonce, client certificate)
    S-->>C: CreateSessionResponse (server nonce, server certificate, signature)
    C->>S: ActivateSession (user identity token, client signature)
    S-->>C: ActivateSessionResponse
    Note over C,S: Symmetric-protected service calls
    C->>S: OpenSecureChannel (Renew) before token expiry
```

#### Key Derivation (RSA-based policies)

After `OpenSecureChannel`, both sides hold a **ClientNonce** and **ServerNonce**. Symmetric keys are derived with the **P_SHA** pseudo-random function (P_SHA1 or P_SHA256 depending on policy):

$$\text{Keys} = P\_SHA(\text{secret}, \text{seed})$$

- Client keys: $\text{secret} = \text{ServerNonce},\ \text{seed} = \text{ClientNonce}$
- Server keys: $\text{secret} = \text{ClientNonce},\ \text{seed} = \text{ServerNonce}$

Each direction yields a **signing key**, an **encryption key**, and an **initialization vector (IV)**. Nonce length and generation must use a cryptographically secure random generator.

#### Message Protection (per chunk)

Each message chunk in a SecureChannel consists of:

| Part | Content |
| --- | --- |
| **Message Header** | Message type, chunk type, size, SecureChannelId |
| **Security Header** | Asymmetric: policy URI, sender certificate, receiver thumbprint; Symmetric: TokenId |
| **Sequence Header** | SequenceNumber, RequestId (replay protection, ordering) |
| **Body** | Service request/response payload |
| **Padding** | For block-cipher alignment |
| **Signature** | Signature (asymmetric) or HMAC (symmetric) over the chunk |

For `SignAndEncrypt`, the sequence header, body, padding, and signature are encrypted; header fields needed for routing remain in clear text.

#### Security Token Lifetime and Renewal

The server issues a **ChannelSecurityToken** with a `TokenId`, `CreatedAt`, and `RevisedLifetime`. The client should renew at about 75 percent of the lifetime using `OpenSecureChannel` with `RequestType = Renew`. Renewal causes new nonces and new derived keys, limiting the amount of data protected by any one key set.

#### Replay and Ordering Protection

- **Sequence numbers** are monotonically increasing per channel; the receiver rejects duplicates or out-of-order values beyond the allowed window.
- **Nonces** in OpenSecureChannel and CreateSession prevent replay of handshake messages.
- **Timestamps** in request headers allow detection of stale messages (timeout hints).

### Session and Session Security

A **Session** is an application-level association established over a SecureChannel, and it carries the authenticated **user identity**.

- `CreateSession`: the server returns its certificate, a **ServerNonce**, an **authenticationToken** (session token), and a **ServerSignature** over the client certificate + client nonce. The client verifies this signature to prove the server holds the private key.
- `ActivateSession`: the client provides a **ClientSignature** over the server certificate + server nonce and a **UserIdentityToken** (with its own signature or encryption where required).
- The `authenticationToken` must be treated as a secret session handle. It is only valid within the SecureChannel security context; with `SecurityMode=None`, it is exposed in transit.

### User Authentication

#### UserIdentityToken Types

| Token Type | Description | Protection Needs |
| --- | --- | --- |
| **AnonymousIdentityToken** | No user credentials | Should be limited to read-only, low-privilege roles |
| **UserNameIdentityToken** | Username and password | Password encrypted with the server's public key (per UserTokenPolicy SecurityPolicy) |
| **X509IdentityToken** | User X.509 certificate | Proof-of-possession signature by user private key |
| **IssuedIdentityToken** | External token, e.g., **Kerberos ticket, JWT/OAuth 2.0 access token** | Token must be encrypted/protected; validation via the issuing authority |

Each server endpoint advertises **UserTokenPolicy** entries describing acceptable token types, a policy ID, and an optional SecurityPolicy for protecting the token secret.

#### Username/Password Protection

When a `UserNameIdentityToken` is sent, the password field is encrypted using the **server certificate's public key** following the UserTokenPolicy's SecurityPolicy (or the channel's policy if unspecified). The encrypted blob includes the password and the server nonce, which ties it to the session and prevents replay.

$$\text{EncryptedPassword} = \text{RSA-Encrypt}_{K_{pub,server}}\left(\text{len} \Vert \text{password} \Vert \text{ServerNonce}\right)$$

Sending a password over a channel with `SecurityMode=None` and a `None` token policy is possible in protocol terms but is unsafe; servers should not offer such token policies in production.

#### User Token Flow

```mermaid
flowchart TD
    A[Client selects UserTokenPolicy from endpoint] --> B{Token type}
    B -->|Anonymous| C[AnonymousIdentityToken]
    B -->|UserName| D[Encrypt password with server public key + ServerNonce]
    B -->|X509| E[Sign ServerCertificate + ServerNonce with user private key]
    B -->|Issued| F[Obtain JWT / Kerberos ticket from identity provider]
    C --> G[ActivateSession]
    D --> G
    E --> G
    F --> G
    G --> H{Server validates token}
    H -->|Valid| I[Map identity to Roles, session active]
    H -->|Invalid| J[Bad_IdentityTokenRejected / Bad_UserAccessDenied]
```

#### Server-Side Identity Validation

Servers typically delegate credential verification to a local user database, LDAP/Active Directory, or an external authorization server. Brute-force resistance (rate limiting, lockout, delay on failure) is an implementation and deployment responsibility rather than a protocol guarantee. [Inference]

### Authorization

#### Node-Level Access Control

| Attribute | Purpose |
| --- | --- |
| **AccessLevel** | Capabilities of the Variable independent of user (CurrentRead, CurrentWrite, HistoryRead, etc.) |
| **UserAccessLevel** | Effective access for the current session's user |
| **Executable / UserExecutable** | Whether a Method can be called, and by the current user |
| **RolePermissions / UserRolePermissions** | Permissions per role on a Node (Part 3 / Part 18) |
| **AccessRestrictions** | Requires SigningRequired, EncryptionRequired, or SessionRequired for access to a Node |

#### Role-Based Access Control (Part 18)

A server defines **Roles** (for example, `Anonymous`, `AuthenticatedUser`, `Observer`, `Operator`, `Engineer`, `Supervisor`, `ConfigureAdmin`, `SecurityAdmin`). **Identity mapping rules** assign a session to roles based on:

- UserName
- Anonymous status
- X.509 certificate subject/thumbprint
- Authenticated group (via issued tokens or directory groups)
- Application URI or endpoint used

Each node carries a set of **RolePermissions** granting permission types such as `Browse`, `Read`, `Write`, `Call`, `ReadHistory`, `ReceiveEvents`, `WriteAttribute`, and `AddNode`.

**Example:** Role-permission matrix for a pump control node

| Role | Browse | Read | Write | Call (StartPump) |
| --- | --- | --- | --- | --- |
| Anonymous | Yes | No | No | No |
| Observer | Yes | Yes | No | No |
| Operator | Yes | Yes | Yes (setpoint) | Yes |
| Engineer | Yes | Yes | Yes | Yes |
| SecurityAdmin | Yes | Limited | No | No |

### Auditing

OPC UA defines **audit events** (AuditEvent hierarchy) for security-relevant actions, such as:

- `AuditOpenSecureChannelEventType`
- `AuditSessionEventType` / `AuditCreateSessionEventType` / `AuditActivateSessionEventType`
- `AuditCertificateEventType` (and subtypes for untrusted, expired, revoked certificates)
- `AuditWriteUpdateEventType`, `AuditUpdateMethodEventType`
- `AuditNodeManagementEventType`

The **AuditEntryId** in request headers lets a client pass an identifier that is carried into audit records, supporting end-to-end traceability. Audit events are provided through Event subscriptions and should also be recorded in the server's local log.

### Certificate Lifecycle Management

#### Global Discovery Server (GDS) and Certificate Management

| Function | Description |
| --- | --- |
| **Application registration** | Applications register with the GDS (Part 12) |
| **Certificate request** | `StartSigningRequest` / `StartNewKeyPairRequest` and `FinishRequest` methods |
| **Trust list distribution** | `TrustList` objects read and updated through push or pull management |
| **Push management** | The GDS/administrator pushes certificates and trust lists to the **ServerConfiguration** object on the application |
| **Pull management** | The application requests its certificate and trust list from the GDS |
| **Revocation** | CRLs distributed as part of the trust list |

#### Lifecycle Stages

```mermaid
flowchart LR
    A[Key Generation] --> B[Certificate Request CSR]
    B --> C[CA Issuance]
    C --> D[Install and Trust List Update]
    D --> E[Operation and Validation]
    E --> F{Near expiry or compromise?}
    F -->|Yes| G[Renewal or Revocation + CRL update]
    G --> B
    F -->|No| E
```

**Best practices**

- Generate private keys on the device or in a secure element/TPM/HSM where feasible; do not distribute private keys across the network.
- Use certificate validity periods that balance operational burden and risk.
- Maintain CRLs and push updated trust lists promptly.
- Keep the `rejected` store for administrator review, and never auto-trust unknown certificates in production.

### Security for PubSub

For PubSub (Part 14), there is no session or SecureChannel between publisher and subscriber, so security is applied at the **NetworkMessage** level.

| Element | Description |
| --- | --- |
| **SecurityMode** | `None`, `Sign`, `SignAndEncrypt` at the WriterGroup/ReaderGroup level |
| **Policies** | `PubSub-Aes128-CTR`, `PubSub-Aes256-CTR` (symmetric AES-CTR with HMAC-SHA256 signature) |
| **SecurityGroup** | Named set of publishers/subscribers sharing a key |
| **SecurityGroupId / SecurityTokenId** | Identifies the key set and the current key |
| **Security Key Service (SKS)** | OPC UA server that distributes keys via `GetSecurityKeys` (authenticated and encrypted through a normal Client/Server session) |
| **Key rotation** | Keys change per `KeyLifetime`; publishers and subscribers fetch current and future keys |

Nonce/IV construction for AES-CTR uses a message-specific nonce combining key-set-specific material and per-message counters. Nonce reuse with the same key breaks confidentiality in counter mode, so implementations must guarantee uniqueness. [Inference: exact nonce composition is defined normatively in Part 14; verify against the current version]

### Transport-Level Options

| Transport Mapping | Security Approach |
| --- | --- |
| **opc.tcp (UA-SC)** | Application-level SecureChannel (as described above) |
| **HTTPS** | TLS at the transport; OPC UA SecurityPolicy typically `None` at the application layer, but the application and user authentication still apply |
| **WebSockets (opc.wss)** | TLS with the OPC UA WebSockets mapping; may combine with UA-SC depending on the subprotocol |

Behavior of combined TLS and UA security differs by subprotocol and SDK. [Unverified: the exact subprotocol combinations supported by each stack]

### Hardening and Deployment Checklist

1. **Disable weak endpoints**: remove `SecurityPolicy=None`, `Basic128Rsa15`, and `Basic256` and `MessageSecurityMode=None` outside of lab use.
2. **Require encryption** for user tokens (`UserTokenPolicy` with a modern SecurityPolicy).
3. **Do not allow anonymous** access beyond minimal, read-only needs.
4. **Enforce certificate validation**: never enable "accept all certificates" flags in production.
5. **Manage trust lists** through a GDS or a controlled process; review the `rejected` store.
6. **Limit resource usage**: maximum sessions, subscriptions, monitored items, message size, chunk count, and channel count, to reduce DoS exposure.
7. **Segment the network**: separate OT and IT with firewalls/DMZs; restrict the OPC UA port (default `4840`) to required peers.
8. **Synchronize time** (NTP/PTP) because certificate validity and timestamps depend on accurate clocks.
9. **Protect private keys** with file permissions, TPM/HSM, or secure elements.
10. **Enable auditing** and forward logs to a SIEM.
11. **Patch SDKs and stacks** regularly; track security advisories.
12. **Plan certificate renewal** with monitoring of expiry dates.
13. **Test with a compliance tool** and third-party security assessments.

### Practical Example: Secure Server and Client (Python, asyncua)

The example uses the open-source `asyncua` library. API details and policy class names may differ across library versions.

```python
import asyncio
from asyncua import Server, ua
from asyncua.crypto import security_policies, validator
from asyncua.server.user_managers import CertificateUserManager

async def run_server():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/secure/")
    server.set_server_name("SecureDemoServer")

    # Application Instance Certificate and private key
    await server.load_certificate("pki/own/certs/server_cert.der")
    await server.load_private_key("pki/own/private/server_key.pem")

    # Only offer strong policies and modes
    server.set_security_policy([
        ua.SecurityPolicyType.Basic256Sha256_SignAndEncrypt,
        ua.SecurityPolicyType.Aes256Sha256RsaPss_SignAndEncrypt,
    ])

    # Certificate-based user authentication: trusted user certificates
    cert_user_manager = CertificateUserManager()
    await cert_user_manager.add_admin("pki/trusted/certs/admin_user.der", name="admin")
    server.user_manager = cert_user_manager

    async with server:
        await asyncio.sleep(3600)

asyncio.run(run_server())
```

```python
import asyncio
from asyncua import Client
from asyncua.crypto.security_policies import SecurityPolicyBasic256Sha256
from asyncua import ua

async def run_client():
    client = Client("opc.tcp://localhost:4840/secure/")
    client.application_uri = "urn:example:client"

    # Channel security: policy, mode, client cert, client key, server cert
    await client.set_security(
        SecurityPolicyBasic256Sha256,
        certificate="pki/own/certs/client_cert.der",
        private_key="pki/own/private/client_key.pem",
        server_certificate="pki/trusted/certs/server_cert.der",
        mode=ua.MessageSecurityMode.SignAndEncrypt,
    )

    # User authentication with username/password (encrypted by the stack)
    client.set_user("operator")
    client.set_password("S3cure-P@ssw0rd")

    async with client:
        node = client.get_node("ns=2;s=Pump.Setpoint")
        print("Value:", await node.read_value())

asyncio.run(run_client())
```

**Output** (conceptual): The client performs `GetEndpoints`, validates the server certificate against its trusted copy, opens a SecureChannel using `Basic256Sha256` with `SignAndEncrypt`, creates a session, activates it with an encrypted username/password token, and reads the node value. If the server certificate is untrusted or expired, the connection fails with a `Bad_Certificate*` status.

### Practical Example: Generating an Application Instance Certificate (OpenSSL)

```bash
# 1. Create a private key (RSA 2048 here; use 3072/4096 or ECC where policy requires)
openssl genrsa -out server_key.pem 2048

# 2. Create an OpenSSL config with required OPC UA extensions
cat > opcua_cert.cnf <<'EOF'
[req]
distinguished_name = dn
x509_extensions    = v3_ext
prompt             = no

[dn]
CN = SecureDemoServer
O  = Example Plant
C  = PH

[v3_ext]
basicConstraints     = CA:FALSE
keyUsage             = critical, digitalSignature, nonRepudiation, keyEncipherment, dataEncipherment, keyCertSign
extendedKeyUsage     = serverAuth, clientAuth
subjectAltName       = @alt_names

[alt_names]
URI.1 = urn:example:securedemoserver
DNS.1 = plc01.plant.local
IP.1  = 192.168.10.20
EOF

# 3. Generate a self-signed certificate (valid 1 year)
openssl req -new -x509 -key server_key.pem -out server_cert.pem \
    -days 365 -sha256 -config opcua_cert.cnf

# 4. Convert to DER for OPC UA stacks that expect .der
openssl x509 -in server_cert.pem -outform DER -out server_cert.der

# 5. Inspect the result
openssl x509 -in server_cert.pem -noout -text | grep -A1 "Subject Alternative Name"
```

Requirements on extensions (for example, whether `keyCertSign` is required for self-signed certificates) differ by specification version and SDK. Verify against the profile being targeted.

### Common Pitfalls

**Key Points**

- **Trusting all certificates** in client/server configuration removes authentication entirely and exposes the system to man-in-the-middle attacks.
- **ApplicationUri mismatch** between the certificate SAN and the application's configured URI causes validation failures that are often misdiagnosed as trust problems.
- **Hostname/SAN mismatch** when connecting through an alias or IP address that is not listed in the certificate.
- **Clock skew** between devices leads to `Bad_CertificateTimeInvalid` errors.
- **Leaving `SecurityPolicy=None` endpoints enabled** alongside secure ones lets clients downgrade or bypass protection.
- **Anonymous access with write permissions** makes authorization the only barrier.
- **Expired certificates** in long-running plants; no monitoring leads to sudden outages.
- **Sharing one certificate and key across many devices** breaks per-instance identity and makes revocation impractical.
- **Weak private key storage** (world-readable files, keys in source control).
- **Confusing transport TLS with OPC UA application authentication** when using HTTPS mappings: user and application identity requirements still apply.

### Comparison: OPC UA Security vs. Typical Industrial Protocol Security

| Aspect | OPC UA | Modbus TCP | EtherNet/IP (CIP) | MQTT |
| --- | --- | --- | --- | --- |
| Built-in authentication | X.509 app + user tokens | None | CIP Security optional | Username/password, TLS client certs |
| Message signing/encryption | Yes (SecurityPolicy) | No | With CIP Security (TLS/DTLS) | Via TLS |
| Authorization model | Access levels, roles | None | Profile dependent | Broker ACLs |
| Key/certificate management | GDS, trust lists | None | Device-level PKI (CIP Security) | Broker/PKI |
| Auditing | Standardized audit events | None | Vendor specific | Broker logging |

### Conclusion

The OPC UA Security Model combines certificate-based application authentication, configurable signing and encryption through SecurityPolicies and MessageSecurityModes, user authentication through multiple token types, and role-based authorization with auditing. For PubSub, message-level protection and the Security Key Service bring the same principles to one-to-many, sessionless communication. Effective security depends on correct deployment: strong policies only, disciplined certificate lifecycle management, least-privilege roles, network segmentation, and ongoing monitoring.

**Related Topics**

- OPC UA Part 2 security model and threat analysis
- X.509 PKI fundamentals for industrial systems
- Global Discovery Server (GDS) and certificate management (Part 12)
- OPC UA Role-Based Security and permission models (Part 18)
- OPC UA PubSub security and Security Key Service
- ECC-based SecurityPolicies and post-RSA migration
- IEC 62443 alignment for OPC UA deployments
- OPC UA over TSN network-level protections (802.1Qci, MACsec)
- Secure provisioning of constrained devices (LDevID, IDevID, IEEE 802.1AR)
- OPC UA audit logging and SIEM integration