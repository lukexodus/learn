## OPC UA Security Model


### Overview

The OPC UA Security Model (IEC 62541, chiefly Part 2 plus the security-relevant portions of Parts 4, 6, 7, 12, 14 and 18) is a built-in, multi-layer framework for protecting industrial communication. It authenticates **applications** (via X.509 certificates), authenticates and authorizes **users** (via identity tokens and roles), protects **messages** (signing and encryption within a SecureChannel), and records security-relevant activity (via audit events).

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, OPC UA is typically the interoperability backbone between PLCs, edge gateways, MES/SCADA, historians and cloud platforms. Its security model is the mechanism that allows these IT/OT boundaries to be crossed without relying only on network perimeter controls.

**Key Points**

- Security is designed in at the protocol level, independent of the transport (`opc.tcp`, HTTPS, WebSockets).
- Application authentication (certificates) and user authentication (identity tokens) are separate concerns.
- A SecurityPolicy selects the cryptographic algorithm suite. A MessageSecurityMode (`None`, `Sign`, `SignAndEncrypt`) selects the protection level.
- Authorization is enforced by the server using access-level attributes, role permissions and access restrictions.
- Auditability is provided by standardized `AuditEvent` types.
- Certificate lifecycle management can be centralized with the Global Discovery Server (GDS) and its push/pull models.
- Behavior and algorithm availability vary by specification version and by stack (open62541, .NET Standard, asyncua, Eclipse Milo, vendor SDKs). Always validate against the exact version in use.

### Standards Landscape

| Specification Part | Security-Relevant Content |
| --- | --- |
| Part 2 | Security Model: threats, objectives, security architecture, best practices |
| Part 3 | Address Space attributes for access control (`AccessLevel`, `UserAccessLevel`, `RolePermissions`, `AccessRestrictions`) |
| Part 4 | Services: `OpenSecureChannel`, `CreateSession`, `ActivateSession`, certificate validation, user identity tokens |
| Part 5 | Information model: audit event types, `Server` object diagnostics, `RoleSet` |
| Part 6 | Mappings: UA Secure Conversation (UASC) binary protocol, chunk structure, key derivation, HTTPS and WebSockets bindings |
| Part 7 | Profiles and SecurityPolicy definitions (algorithms, key sizes) |
| Part 12 | Discovery and Global Services: GDS, certificate management, trust lists |
| Part 14 | PubSub security: SecurityGroups, Security Key Service (SKS), message-level signing and encryption |
| Part 18 | Role-based user management: `Role` objects, identity mapping rules |

### Security Objectives and Threat Model

Part 2 frames security around these objectives: **authentication, authorization, confidentiality, integrity, auditability, availability**.

| Threat | Description | Primary Countermeasure |
| --- | --- | --- |
| Eavesdropping | Passive capture of process data or credentials | `SignAndEncrypt` mode, encrypted user tokens |
| Message spoofing / alteration | Forged or modified requests (e.g., altered setpoint writes) | Message signatures (HMAC, RSA/ECDSA), certificate trust |
| Message replay | Re-sending captured valid messages | Sequence numbers, nonces, token lifetimes |
| Rogue server / client | Impersonation of a legitimate application | Application instance certificates, trust lists |
| Man-in-the-middle / downgrade | Forcing weak policy selection | Endpoint verification in `CreateSession`, `securityLevel`, disabling weak policies |
| Session hijacking | Stealing a session identifier | Session bound to SecureChannel, unpredictable `authenticationToken`, encryption |
| Credential compromise | Stolen or weak passwords | Strong credential handling, X.509 or issued tokens (e.g., JWT), encrypted transmission |
| Message flooding / DoS | Exhausting server resources | Resource limits (sessions, channels, chunk and message sizes), timeouts |
| Malformed messages | Crafted inputs exploiting parsers | Strict decoding limits, patched stacks, fuzz-tested implementations |
| Server profiling | Enumerating endpoints and capabilities | Restrict discovery, require authentication for browsing sensitive nodes |
| Repudiation | Denying an action occurred | Audit events with client identity and audit entry IDs |

### Layered Security Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="100%" role="img" aria-labelledby="t1 d1">
<title id="t1">OPC UA Layered Security Architecture (svg_diagram)</title>
<desc id="d1">Four stacked layers: application, communication, transport, and network, with a cross-cutting services panel.</desc>
<rect x="0" y="0" width="820" height="470" fill="#ffffff" />
<text x="410" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">OPC UA Layered Security Architecture (svg_diagram)</text>
<rect x="20" y="50" width="560" height="78" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="36" y="74" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Application Layer: Session, User, Authorization</text>
<text x="36" y="96" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">CreateSession / ActivateSession, UserIdentityToken (Anonymous,</text>
<text x="36" y="114" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">UserName, X509, IssuedToken), roles, permissions, AuditEvents</text>
<rect x="20" y="140" width="560" height="78" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="36" y="164" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Communication Layer: SecureChannel</text>
<text x="36" y="186" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Application authentication (X.509 instance certificates), SecurityPolicy</text>
<text x="36" y="204" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">+ MessageSecurityMode, nonce-based key derivation, sequence numbers</text>
<rect x="20" y="230" width="560" height="78" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="36" y="254" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Transport Layer</text>
<text x="36" y="276" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">opc.tcp (UA-SC binary), HTTPS (TLS), opc.wss (WebSockets)</text>
<text x="36" y="294" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">PubSub: UDP / MQTT / AMQP with SecurityGroups + SKS</text>
<rect x="20" y="320" width="560" height="78" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="36" y="344" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Network / Plant Architecture</text>
<text x="36" y="366" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">IEC 62443 zones and conduits, firewalls, DMZ, segmentation</text>
<text x="36" y="384" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Default ports 4840 (opc.tcp) / 4843 (https), reverse connect</text>
<rect x="600" y="50" width="200" height="348" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="700" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Cross-Cutting Services</text>
<text x="616" y="112" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">PKI + trust lists</text>
<text x="616" y="144" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">GDS push / pull certs</text>
<text x="616" y="176" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">CRL revocation</text>
<text x="616" y="208" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Time synchronization</text>
<text x="616" y="240" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Key storage (TPM / HSM)</text>
<text x="616" y="272" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Patch management</text>
<text x="616" y="304" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Logging + SIEM</text>
<text x="410" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Defense in depth: each layer contributes controls, none replaces the others.</text>
</svg>

### Application Authentication: Certificates and PKI

Every OPC UA application (client or server) has an **Application Instance Certificate**, an X.509 v3 certificate that identifies one installed instance of the application. Applications use it to authenticate each other during `OpenSecureChannel` and `CreateSession`.

#### Certificate Requirements (Part 6 / Part 4)

- **Subject Alternative Name**:
  - A URI entry that must equal the `ApplicationUri` in the application description.
  - One or more DNS names or IP addresses (servers) for host-name validation.
- **Key Usage**: `digitalSignature`, `nonRepudiation`, `keyEncipherment`, `dataEncipherment`. `keyCertSign` is used for self-signed certificates.
- **Extended Key Usage**: `serverAuth` and `clientAuth`.
- **Key and signature algorithms** must satisfy the chosen SecurityPolicy (for RSA-based policies, typically 2048 to 4096 bit keys with SHA-256 signatures).
- The `ApplicationUri` must be unique per application instance, and the certificate must be reissued if the URI or host name changes.

#### Trust Models

| Model | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Self-signed + peer trust list | Each application explicitly trusts peer certificates (certificate pinning) | Simple, no CA needed, strong pinning | Does not scale, manual rotation |
| CA-signed + trusted issuers | Applications trust a CA; peers' certificates are validated by chain | Scales, centralized revocation (CRL) | Requires PKI operations |
| GDS-managed | GDS acts as a certificate manager and distributes trust lists | Automated lifecycle, fleet-scale | Requires GDS infrastructure and its own hardening |

Many stacks use a directory-based store with a convention similar to the following. Names vary by stack:

```text
pki/
├── own/
│   ├── certs/        # application instance certificate (.der)
│   └── private/      # private key (.pem), restricted permissions
├── trusted/
│   ├── certs/        # trusted peer certificates
│   └── crl/
├── issuers/
│   ├── certs/        # CA / intermediate certificates
│   └── crl/
└── rejected/         # untrusted certificates seen at runtime (for admin review)
```

#### Certificate Validation Flow

```mermaid
flowchart TD
    A["Receive peer certificate"] --> B{"Valid X.509 structure?"}
    B -- No --> E1["Bad_CertificateInvalid"]
    B -- Yes --> C{"Signature + issuer chain valid?"}
    C -- No --> E2["Bad_SecurityChecksFailed"]
    C -- Yes --> D{"Trusted: in trust list or chains to trusted CA?"}
    D -- No --> E3["Bad_CertificateUntrusted"]
    D -- Yes --> F{"Within validity period?"}
    F -- No --> E4["Bad_CertificateTimeInvalid"]
    F -- Yes --> G{"Meets SecurityPolicy: key length + algorithms?"}
    G -- No --> E5["Bad_CertificatePolicyCheckFailed"]
    G -- Yes --> H{"Host name + ApplicationUri match?"}
    H -- No --> E6["Bad_CertificateHostNameInvalid / Bad_CertificateUriInvalid"]
    H -- Yes --> I{"Key usage allowed?"}
    I -- No --> E7["Bad_CertificateUseNotAllowed"]
    I -- Yes --> J{"Revocation check: CRL"}
    J -- Revoked --> E8["Bad_CertificateRevoked"]
    J -- OK --> K["Certificate accepted"]
```

The exact order of checks and the status code returned can differ between stacks. Treat the flow as a model rather than a guaranteed sequence.

### SecureChannel

The **SecureChannel** is a long-lived logical channel that provides message integrity and confidentiality between a client and server, independent of the user session. It is established by the `OpenSecureChannel` service and carried by the UA Secure Conversation (UASC) protocol.

#### Endpoints, Modes, and Policies

Servers publish `EndpointDescription` structures (via `GetEndpoints`) containing:

- `endpointUrl`
- `securityMode`
- `securityPolicyUri`
- `serverCertificate`
- `userIdentityTokens` (the accepted token policies)
- `transportProfileUri`
- `securityLevel` (a relative ranking; higher means more secure)

| MessageSecurityMode | Behavior |
| --- | --- |
| `None` | No signing or encryption. Insecure; intended for discovery or isolated testing |
| `Sign` | Messages carry a signature (integrity and authenticity), but the payload is readable |
| `SignAndEncrypt` | Messages are signed and encrypted (integrity, authenticity, confidentiality) |

#### SecurityPolicies (Part 7)

| Policy | Status | Asym. Signature | Asym. Encryption | Sym. Signature | Sym. Encryption | RSA Key Length |
| --- | --- | --- | --- | --- | --- | --- |
| `None` | No security | n/a | n/a | n/a | n/a | n/a |
| `Basic128Rsa15` | Deprecated | RSA-SHA1 | RSA PKCS#1 v1.5 | HMAC-SHA1 | AES-128-CBC | 1024–2048 |
| `Basic256` | Deprecated | RSA-SHA1 | RSA-OAEP (SHA-1) | HMAC-SHA1 | AES-256-CBC | 1024–2048 |
| `Basic256Sha256` | Widely deployed baseline | RSA-SHA256 (PKCS#1 v1.5) | RSA-OAEP (SHA-1) | HMAC-SHA256 | AES-256-CBC | 2048–4096 |
| `Aes128_Sha256_RsaOaep` | Current | RSA-SHA256 (PKCS#1 v1.5) | RSA-OAEP (SHA-1) | HMAC-SHA256 | AES-128-CBC | 2048–4096 |
| `Aes256_Sha256_RsaPss` | Current | RSA-PSS (SHA-256) | RSA-OAEP (SHA-256) | HMAC-SHA256 | AES-256-CBC | 2048–4096 |
| `ECC_*` (nistP256, nistP384, brainpoolP256r1, brainpoolP384r1, curve25519, curve448) | Newer; version- and stack-dependent | ECDSA / EdDSA | Ephemeral ECDH key agreement | See Part 7 | See Part 7 | n/a (elliptic curves) |

SecurityPolicy URIs have the form `http://opcfoundation.org/UA/SecurityPolicy#Basic256Sha256`. ECC-based policies were introduced in later 1.05.x specification revisions. Support depends on the stack and version, so check the Part 7 revision that applies to your deployment.

#### OpenSecureChannel and Key Derivation

`OpenSecureChannel` messages (type `OPN`) are protected with the **asymmetric** algorithms of the policy using the peers' certificate keys. When the policy is not `None`, OPN messages are signed and encrypted regardless of `Sign` or `SignAndEncrypt`, because they carry the **nonces** that act as the secret input to key derivation.

1. The client generates a random nonce $N_C$ and sends it in the request.
2. The server generates $N_S$ and returns it, along with a `SecurityToken` (`ChannelId`, `TokenId`, `RevisedLifetime`).
3. Both sides derive symmetric keys using the pseudo-random function $P_{\text{SHA256}}$ (for SHA-256 policies):

$$A(0) = \text{seed}, \qquad A(i) = \text{HMAC}_{\text{secret}}(A(i-1))$$



$$P_{\text{SHA256}}(\text{secret}, \text{seed}) = \text{HMAC}_{\text{secret}}(A(1) \Vert \text{seed}) \Vert \text{HMAC}_{\text{secret}}(A(2) \Vert \text{seed}) \Vert \cdots$$

The client-to-server and server-to-client key blocks are derived with the roles of the nonces swapped:

$$K_{C} = P_{\text{SHA256}}(N_S, N_C), \qquad K_{S} = P_{\text{SHA256}}(N_C, N_S)$$

Each key block is split into a **signing key**, an **encrypting key** and an **initialization vector (IV)**. For `Basic256Sha256` these are 32, 32 and 16 bytes respectively. For `Aes128_Sha256_RsaOaep` the encrypting key is 16 bytes. Nonce length is policy-defined (for example 32 bytes for the SHA-256 RSA policies) and must come from a cryptographically secure random generator.

#### Chunk Layout

Large messages are split into **chunks**. The signed/encrypted layout of a symmetric (`MSG`) chunk is:

```text
+--------------------------------+  <- signature covers everything up to (not incl.) Signature
| Message Header (12 bytes)      |  MessageType(3) ChunkType(1) MessageSize(4) SecureChannelId(4)
| Symmetric Security Header (4)  |  TokenId
+--------------------------------+  <- encryption (SignAndEncrypt) starts here
| Sequence Header (8 bytes)      |  SequenceNumber(4) RequestId(4)
| Body                           |
| Padding (+ PaddingSize)        |  aligns plaintext to cipher block size (16 bytes for AES)
| Signature                      |  HMAC-SHA256 = 32 bytes
+--------------------------------+  <- encryption ends
```

For `OPN` chunks, the Symmetric Security Header is replaced by an **Asymmetric Algorithm Security Header** containing `SecurityPolicyUri`, `SenderCertificate` and `ReceiverCertificateThumbprint`. The RSA signature size equals the key size, e.g., 256 bytes for a 2048-bit key.

Monotonically increasing **sequence numbers** allow receivers to reject replayed or reordered chunks. Stacks must handle wrap-around according to Part 6.

#### Token Renewal

A SecurityToken has a limited lifetime $L$ (negotiated as `RevisedLifetime`). Clients should renew it before expiry by sending another `OpenSecureChannel` with `RequestType = Renew`, which yields fresh nonces and derived keys:

$$t_{\text{renew}} \approx 0.75 \cdot L$$

Servers tolerate a limited overlap period during which the old token is still accepted so that in-flight messages are not dropped. The specification expresses this as a fraction of the token lifetime, and exact tolerance varies by stack. Regular renewal limits the amount of data protected by any single key set.

### Session Establishment and Handshake

A **Session** is an application-level context, bound to a SecureChannel, that carries user identity, subscriptions and per-session state.

```mermaid
sequenceDiagram
    autonumber
    participant C as Client Application
    participant S as Server Application
    C->>S: HEL (transport hello)
    S-->>C: ACK
    C->>S: GetEndpoints
    S-->>C: EndpointDescriptions with mode, policy, tokens, certificate, securityLevel
    Note over C: Validate server certificate and select endpoint
    C->>S: OpenSecureChannel with client certificate and ClientNonce, asymmetric
    S-->>C: OpenSecureChannel Response with ServerNonce, TokenId, lifetime
    Note over C,S: Both derive signing keys, encryption keys and IVs
    C->>S: CreateSession with clientNonce and clientCertificate
    S-->>C: CreateSession Response with serverNonce, serverCertificate, serverSignature
    Note over C: Verify serverSignature and compare endpoints
    C->>S: ActivateSession with clientSignature and UserIdentityToken
    S-->>C: ActivateSession Response
    C->>S: Read / Write / Call / CreateSubscription via MSG chunks
    S-->>C: Responses and Publish notifications
```

**Mutual proof-of-possession.**

- In `CreateSessionResponse` the server returns a `serverSignature` over the client certificate concatenated with the client nonce:

$$\sigma_S = \text{Sign}_{sk_S}\left(\text{cert}_C \Vert N_C^{\text{session}}\right)$$

- In `ActivateSessionRequest` the client returns a `clientSignature` over the server certificate concatenated with the server nonce:

$$\sigma_C = \text{Sign}_{sk_C}\left(\text{cert}_S \Vert N_S^{\text{session}}\right)$$

These signatures prove that each side holds the private key matching its certificate and tie the exchange to this specific session.

**Downgrade protection.** The server returns its `serverEndpoints` in `CreateSessionResponse`. The client must compare them with the endpoints obtained from `GetEndpoints` (which may have been fetched over an unsecured channel). A mismatch indicates tampering or a configuration error and should abort the connection.

**Session hardening points.**

- Server session nonces must be unpredictable and are required to be at least 32 bytes.
- The session `authenticationToken` is an opaque, unpredictable identifier carried in each request header. It is only as safe as the channel that carries it, which is another reason to avoid `None` mode.
- Sessions can be re-bound to a new SecureChannel with `ActivateSession` for resilience (session transfer), subject to the server's checks of identity and channel security.
- Sessions have timeouts, and servers should limit sessions that never activate.

### User Authentication

After application authentication, `ActivateSession` carries a `UserIdentityToken` that identifies the **user** (or a service principal).

| Token Type | Content | Notes |
| --- | --- | --- |
| `AnonymousIdentityToken` | Policy ID only | Disable in production unless the data is non-sensitive |
| `UserNameIdentityToken` | Username + encrypted password | Password is encrypted (with the server's public key) bound to the server nonce; the token policy declares the encryption algorithm |
| `X509IdentityToken` | User certificate | Client proves possession through `userTokenSignature` |
| `IssuedIdentityToken` | Token from an external authority | Used for Kerberos tickets, JWT/OAuth 2.0 access tokens; enables SSO and MFA via identity providers |

**Password protection.** In `UserNameIdentityToken`, the password is concatenated with the server nonce (with length framing) and encrypted using the algorithm named by the token policy's `securityPolicyUri`. Binding it to the nonce prevents replay. Two caveats apply:

- If the token policy's security policy is `None` **and** the channel is `None`, the password travels unprotected. Production servers should not offer such combinations.
- Passwords should be validated against salted, slow hashes on the server (not stored in cleartext).

**Why separate application and user authentication?** The application certificate answers "which software instance is calling," while the user token answers "which person or service is responsible." Role-based access then evaluates the user identity (and optionally the application) rather than only the machine.

### Authorization

Authorization is **server-enforced**. Several mechanisms combine.

#### Attribute-Level Access

- `AccessLevel`: capabilities of the Variable (CurrentRead, CurrentWrite, HistoryRead, etc.) regardless of user.
- `UserAccessLevel`: effective access for the **current user**.
- `Executable` / `UserExecutable`: whether a Method can be called, globally and for the current user.
- `WriteMask` / `UserWriteMask`: which node attributes may be modified.

#### Role-Based Permissions (Part 3 and Part 18)

- `RolePermissions` on a Node maps role NodeIds to a set of permissions. A Namespace's `DefaultRolePermissions` apply when a node does not define its own.
- `UserRolePermissions` exposes the effective permissions for the current session.
- Permission flags include: `Browse`, `ReadRolePermissions`, `WriteAttribute`, `WriteRolePermissions`, `WriteHistorizing`, `Read`, `Write`, `ReadHistory`, `InsertHistory`, `ModifyHistory`, `DeleteHistory`, `ReceiveEvents`, `Call`, `AddReference`, `RemoveReference`, `DeleteNode`, `AddNode`.
- Well-known roles: `Anonymous`, `AuthenticatedUser`, `Observer`, `Operator`, `Engineer`, `Supervisor`, `ConfigureAdmin`, `SecurityAdmin`.
- Roles are exposed under the server's `RoleSet`. Identity mapping rules bind sessions to roles using criteria such as `UserName`, `Thumbprint`, `Role`, `GroupId`, `Anonymous`, `AuthenticatedUser` and `Application`. Part 18 defines methods such as `AddIdentity` and `RemoveIdentity` to manage these.

When a session is mapped to multiple roles $R_s$, the effective permission set for a node $n$ is generally the union of the role permissions, subject to access restrictions:

$$P_{\text{eff}}(n) = \bigcup_{r \in R_s} P_r(n)$$

#### Access Restrictions

`AccessRestrictions` on a node can require security properties from the session regardless of role:

- `SigningRequired`
- `EncryptionRequired`
- `SessionRequired`
- `ApplyRestrictionsToBrowse`

This lets an integrator mark, for example, a `StartMotor` Method as requiring `SignAndEncrypt` and the `Operator` role.

Support for role permissions and access restrictions varies between stacks and server profiles. Verify the conformance level of your product before relying on them.

### Auditing

OPC UA defines audit event types so that security-relevant actions are observable through the normal event mechanism. Clients with sufficient permission subscribe to the `Server` object's event notifier and use an `EventFilter` for audit types.

| Audit Event Type | Purpose |
| --- | --- |
| `AuditSecurityEventType` | Base for security-related audit events |
| `AuditChannelEventType` / `AuditOpenSecureChannelEventType` | Channel creation, renewal and closure |
| `AuditSessionEventType`, `AuditCreateSessionEventType`, `AuditActivateSessionEventType` | Session lifecycle and user activation |
| `AuditCertificateEventType` and subtypes (`...UntrustedEventType`, `...ExpiredEventType`, `...InvalidEventType`, `...RevokedEventType`, `...MismatchEventType`, `...DataMismatchEventType`) | Certificate validation failures |
| `AuditUpdateMethodEventType` | Method invocations |
| `AuditWriteUpdateEventType` | Value changes (with old and new values) |
| `AuditNodeManagementEventType` family | Address space modifications |

Clients may include an `auditEntryId` in the request header, allowing OPC UA audit records to be correlated with entries in the client's own log (cross-system traceability). Export audit events to a central log platform (SIEM) for alerting and forensic use.

### Availability and Resilience

Because a secure server must also stay available, implementations enforce limits:

- Maximum concurrent SecureChannels and Sessions, plus timeouts for channels that never create a session.
- `MaxMessageSize`, `MaxChunkCount`, `MaxArrayLength`, `MaxStringLength` and `MaxByteStringLength` to bound decoding work.
- Subscription, monitored-item and queue limits.
- `OperationLimits` (for example, `MaxNodesPerRead`, `MaxNodesPerWrite`, `MaxNodesPerBrowse`).
- Rejecting oversized or malformed messages early, before cryptographic and decoding work where possible.

Pre-authentication paths (`GetEndpoints`, `FindServers`, `OpenSecureChannel`) are the most exposed attack surface and warrant rate limiting and network filtering.

### Transport Variants and Their Security Implications

| Transport | Message Security | Notes |
| --- | --- | --- |
| `opc.tcp` (UA-SC binary) | UASC SecurityPolicy + mode | Default port 4840; most common on the plant floor |
| HTTPS (`https://`) | TLS (version and cipher suites constrained by the spec revision) | Application-level certificates and user tokens still apply; default port 4843 |
| WebSockets (`opc.wss://`) | TLS or UASC | Browser- and cloud-friendly, firewall-traversal friendly |
| Reverse Connect | Same security as the chosen transport | Server initiates the outbound TCP connection to the client, so the OT zone does not need to open inbound ports |

**Reverse Connect** is relevant to IEC 62443 conduits: the server (inside the more trusted zone) opens an outbound connection, and the client then runs the normal secure handshake over that connection. Security properties of the handshake are unchanged, but the firewall rule set becomes simpler and more restrictive.

### PubSub Security

OPC UA PubSub (Part 14) is a publisher/subscriber model with no session or SecureChannel. Security is applied per **NetworkMessage** using shared symmetric keys.

- **SecurityGroup**: a named group of publishers and subscribers that share keys. Key rotation happens at a defined `KeyLifetime`.
- **Security Key Service (SKS)**: distributes keys. Authorized clients call the `GetSecurityKeys` method, passing `SecurityGroupId`, `StartingTokenId` and `RequestedKeyCount`. The response includes the `SecurityPolicyUri`, `FirstTokenId`, `Keys`, `TimeToNextKey` and `KeyLifetime`. Keys can also be pushed to participants.
- **SecurityPolicies** for UADP messages: `PubSub-Aes128-CTR` and `PubSub-Aes256-CTR` (AES in counter mode with HMAC-SHA256 signatures).
- The NetworkMessage security header carries `SecurityTokenId` and a message nonce. Counter-mode security depends on **never reusing** a (key, nonce) pair, so publisher implementations must manage nonces carefully.
- SKS access is itself protected by OPC UA client-server security and by role permissions (`SecurityKeyServerAccess`-type roles in newer revisions).
- JSON-encoded PubSub over brokers (MQTT, AMQP) typically relies on broker/TLS security and broker authorization. Whether message-level UADP-style protection applies depends on the chosen mapping and specification version.

### Certificate Management and the Global Discovery Server

Part 12 defines how certificates and trust lists are provisioned at scale.

- **Pull management**: the application calls GDS methods (`RegisterApplication`, `StartSigningRequest`, `FinishRequest`, `GetTrustList`) to obtain a signed certificate and trust list.
- **Push management**: the GDS (or admin tool) calls methods on the server's `ServerConfiguration` object: `UpdateCertificate`, `CreateSigningRequest`, `GetRejectedList` and `ApplyChanges`. This works for devices that cannot act as GDS clients.
- **CertificateGroups** organize trust: `DefaultApplicationGroup`, `DefaultHttpsGroup`, `DefaultUserTokenGroup`.
- **TrustList** objects (type `TrustListType`) are transferred through a file-like interface (`Open`, `Read`, `Write`, `CloseAndUpdate`).
- Rejected certificates (those the server refused) can be retrieved so an administrator can decide whether to trust them. This is a safer alternative to auto-accepting unknown certificates.
- Revocation is handled via CRLs held in the trust lists.

Securing the GDS itself matters: whoever controls the GDS can issue trust to arbitrary applications. The GDS should be placed in a protected zone with strong role-based access and audit logging.

### Network Architecture and IEC 62443 Alignment

OPC UA security controls map to the Foundational Requirements of IEC 62443 (Identification and Authentication Control, Use Control, System Integrity, Data Confidentiality, Restricted Data Flow, Timely Response to Events, Resource Availability). Specifically:

- **IAC**: application certificates and user tokens.
- **UC**: roles, permissions, access restrictions.
- **SI**: signing, sequence numbers, certificate validation.
- **DC**: `SignAndEncrypt`, encrypted passwords.
- **TRE**: audit events.
- **RA**: resource limits and timeouts.

OPC UA security does not replace network segmentation. A typical layout places OPC UA servers on controllers in a cell zone, an OPC UA aggregating server or gateway in a DMZ, and enterprise or cloud clients outside, with conduits restricted to specific hosts and ports (for example, 4840/tcp from named clients only).

### Practical Implementation

#### Generating an Application Instance Certificate (OpenSSL)

**Example**

```bash
# Self-signed application instance certificate for a client (OpenSSL 1.1.1+ for -addext)
mkdir -p pki/own
openssl req -x509 -newkey rsa:2048 -nodes -sha256 -days 730 \
  -keyout pki/own/client_key.pem -out pki/own/client_cert.pem \
  -subj "/O=ExampleFactory/CN=OpcUaClient" \
  -addext "subjectAltName=URI:urn:example:factory:client,DNS:client.factory.local" \
  -addext "basicConstraints=critical,CA:FALSE" \
  -addext "keyUsage=critical,digitalSignature,nonRepudiation,keyEncipherment,dataEncipherment,keyCertSign" \
  -addext "extendedKeyUsage=serverAuth,clientAuth"

# Many OPC UA stacks expect DER format
openssl x509 -in pki/own/client_cert.pem -outform DER -out pki/own/client_cert.der

# Restrict private key permissions
chmod 600 pki/own/client_key.pem

# Inspect
openssl x509 -in pki/own/client_cert.der -inform DER -noout -text | grep -A1 "Subject Alternative Name"
```

**Output**

```text
            X509v3 Subject Alternative Name:
                URI:urn:example:factory:client, DNS:client.factory.local
```

Extension handling, defaults and accepted formats differ between OpenSSL versions and OPC UA stacks. Verify the generated certificate against your stack's requirements.

#### Secured Server (Python asyncua)

**Example**

```python
import asyncio
import hashlib
import hmac
from asyncua import Server, ua
from asyncua.server.user_managers import UserManager
from asyncua.server.users import User, UserRole   # module paths vary by asyncua version

# Salted PBKDF2 hash store (illustrative; generate real hashes offline)
SALT = b"per-user-random-salt"
USERS = {"operator1": hashlib.pbkdf2_hmac("sha256", b"S3cure-Passw0rd!", SALT, 200_000)}

class FactoryUserManager(UserManager):
    def get_user(self, iserver, username=None, password=None, certificate=None):
        if username in USERS and password is not None:
            digest = hashlib.pbkdf2_hmac("sha256", password.encode(), SALT, 200_000)
            if hmac.compare_digest(digest, USERS[username]):
                return User(role=UserRole.User, name=username)
        return None   # reject: anonymous and unknown users are denied

async def main():
    server = Server(user_manager=FactoryUserManager())
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/factory/server")
    server.set_application_uri("urn:example:factory:server")

    await server.load_certificate("pki/own/server_cert.der")
    await server.load_private_key("pki/own/server_key.pem")

    # Only secured endpoint offered: no 'None', no deprecated policies
    server.set_security_policy([ua.SecurityPolicyType.Basic256Sha256_SignAndEncrypt])
    server.set_security_IDs(["Username"])   # disable anonymous tokens

    idx = await server.register_namespace("urn:example:factory")
    line = await server.nodes.objects.add_object(idx, "Line1")
    temp = await line.add_variable(idx, "OvenTemperature", 21.5)

    async with server:
        while True:
            await asyncio.sleep(1)

asyncio.run(main())
```

#### Secured Client (Python asyncua)

**Example**

```python
import asyncio
import os
from asyncua import Client

URL = "opc.tcp://plc01.factory.local:4840/factory/server"

async def main():
    client = Client(url=URL, timeout=10)
    client.application_uri = "urn:example:factory:client"   # must match certificate SAN URI

    # Format: Policy,Mode,client_cert,client_key,server_cert (server cert pins the peer)
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,"
        "pki/own/client_cert.der,pki/own/client_key.pem,"
        "pki/trusted/server_cert.der"
    )
    client.set_user("operator1")
    client.set_password(os.environ["OPCUA_PASSWORD"])   # never hard-code credentials

    async with client:
        print("Secure channel established: Basic256Sha256 / SignAndEncrypt")
        idx = await client.get_namespace_index("urn:example:factory")
        node = await client.nodes.objects.get_child([f"{idx}:Line1", f"{idx}:OvenTemperature"])
        print("OvenTemperature =", await node.read_value())

asyncio.run(main())
```

**Output**

```text
Secure channel established: Basic256Sha256 / SignAndEncrypt
OvenTemperature = 21.5
```

The output lines come from the script's own `print` calls. If the server does not trust the client certificate, the connection typically fails with a `Bad_SecurityChecksFailed` or `Bad_CertificateUntrusted` style error. Trust-store configuration and exact errors depend on the asyncua version and server settings.

#### Stack Configuration Snippets

**.NET Standard (OPC Foundation) `SecurityConfiguration` excerpt**

```xml
<SecurityConfiguration>
  <ApplicationCertificate>
    <StoreType>Directory</StoreType>
    <StorePath>pki/own</StorePath>
    <SubjectName>CN=FactoryServer, O=ExampleFactory</SubjectName>
  </ApplicationCertificate>
  <TrustedIssuerCertificates>
    <StoreType>Directory</StoreType>
    <StorePath>pki/issuer</StorePath>
  </TrustedIssuerCertificates>
  <TrustedPeerCertificates>
    <StoreType>Directory</StoreType>
    <StorePath>pki/trusted</StorePath>
  </TrustedPeerCertificates>
  <RejectedCertificateStore>
    <StoreType>Directory</StoreType>
    <StorePath>pki/rejected</StorePath>
  </RejectedCertificateStore>
  <AutoAcceptUntrustedCertificates>false</AutoAcceptUntrustedCertificates>
  <RejectSHA1SignedCertificates>true</RejectSHA1SignedCertificates>
  <MinimumCertificateKeySize>2048</MinimumCertificateKeySize>
</SecurityConfiguration>
```

**open62541 (C, v1.3-style API) secured server setup**

```c
UA_Server *server = UA_Server_new();
UA_ServerConfig *config = UA_Server_getConfig(server);

/* certificate, privateKey, trustList, issuerList, revocationList are UA_ByteString inputs */
UA_StatusCode rv = UA_ServerConfig_setDefaultWithSecurityPolicies(
    config, 4840, &certificate, &privateKey,
    trustList, trustListSize,
    issuerList, issuerListSize,
    revocationList, revocationListSize);
if(rv != UA_STATUSCODE_GOOD) { /* handle error */ }
```

Function names and signatures change between open62541 releases and require the library to be built with encryption support (for example, mbedTLS or OpenSSL).

### Common Misconfigurations and Hardening Checklist

**Frequent mistakes**

- Leaving `SecurityPolicy None` endpoints enabled in production.
- Enabling `AutoAcceptUntrustedCertificates` (accepting any certificate defeats application authentication).
- Using deprecated SHA-1-based policies (`Basic128Rsa15`, `Basic256`) for compatibility.
- Allowing anonymous sessions with write access.
- Default or shared passwords and credentials stored in source code or config files.
- `ApplicationUri` or host-name mismatches that push administrators to disable validation.
- Expired certificates, or unsynchronized clocks that cause validity-period failures.
- Unprotected private keys (world-readable files).
- Exposing the server directly to the internet or flat networks.

**Hardening checklist**

1. Offer only modern policies (`Aes256_Sha256_RsaPss`, `Aes128_Sha256_RsaOaep`, or at minimum `Basic256Sha256`) and use `SignAndEncrypt`.
2. Disable `None` and deprecated policies. If `None` is needed for discovery only, restrict what it can reach.
3. Disable anonymous tokens. Use per-user accounts, X.509 or issued tokens (OAuth/JWT or Kerberos) where possible.
4. Maintain explicit trust lists, review the `rejected` store, and never auto-accept.
5. Use a CA or GDS for fleets, and define certificate renewal and revocation procedures.
6. Store private keys with restrictive permissions, ideally in a TPM or HSM.
7. Synchronize time (NTP/PTP) across all nodes.
8. Apply least-privilege `RolePermissions` and `AccessRestrictions` on critical nodes and Methods.
9. Configure message size, session, subscription and operation limits.
10. Forward audit events to a SIEM and alert on certificate or activation failures.
11. Restrict network access to the OPC UA ports using IEC 62443 zones and conduits. Consider Reverse Connect.
12. Keep stacks and firmware patched. Implementation vulnerabilities (such as parser flaws) have occurred in various stacks and are fixed through updates.
13. Verify clients check `GetEndpoints` results against `CreateSession` endpoints.

### Troubleshooting Reference

| Status Code | Typical Meaning |
| --- | --- |
| `Bad_CertificateInvalid` (0x80120000) | Certificate structure invalid or unparseable |
| `Bad_SecurityChecksFailed` (0x80130000) | Generic failure of signature or security checks |
| `Bad_CertificateTimeInvalid` (0x80140000) | Outside validity period (check clock sync) |
| `Bad_CertificateHostNameInvalid` (0x80160000) | Host name not in certificate SAN |
| `Bad_CertificateUriInvalid` (0x80170000) | `ApplicationUri` does not match the SAN URI |
| `Bad_CertificateUseNotAllowed` (0x80180000) | Key usage or extended key usage not permitted |
| `Bad_CertificateUntrusted` (0x801A0000) | Certificate not in trust list or chain not trusted |
| `Bad_CertificateRevoked` (0x801D0000) | Certificate appears on a CRL |
| `Bad_UserAccessDenied` (0x801F0000) | User lacks permission for the operation |
| `Bad_IdentityTokenInvalid` / `Bad_IdentityTokenRejected` (0x80200000 / 0x80210000) | Token malformed or not accepted |
| `Bad_NonceInvalid` (0x80240000) | Nonce too short, repeated or invalid |
| `Bad_SecurityModeRejected` / `Bad_SecurityPolicyRejected` (0x80540000 / 0x80550000) | Requested mode or policy not offered |
| `Bad_UserSignatureInvalid` / `Bad_ApplicationSignatureInvalid` (0x80570000 / 0x80580000) | Signature verification failed during `ActivateSession` or `CreateSession` |

Code values are quoted from the OPC UA StatusCode registry. Confirm them against the specification revision you use, and note that stacks may return different codes for the same underlying cause.

**Conclusion**

The OPC UA Security Model combines application authentication through X.509 certificates, channel protection through SecurityPolicies and message security modes, user authentication through identity tokens, server-enforced role-based authorization, and standardized auditing. Its strength depends on correct operational practice: strong policies, managed trust lists, disciplined certificate lifecycle management, least-privilege roles, and network segmentation aligned with IEC 62443. Weak configurations such as `None` endpoints, anonymous access and auto-accepted certificates remove the protection the model provides.

**Related Topics**

- Global Discovery Server (GDS) deployment and certificate lifecycle automation
- OPC UA PubSub security: SecurityGroups, SKS and MQTT/AMQP integration
- IEC 62443 zones, conduits and security level mapping for OPC UA
- ECC-based SecurityPolicies and forward secrecy
- OAuth 2.0 / JWT issued tokens and enterprise identity integration
- Role-based user management (Part 18) and identity mapping rules
- OPC UA over TSN and OPC UA FX (Field eXchange) security considerations
- Hardware-rooted key storage (TPM, HSM, secure elements) for industrial devices
- Security monitoring and anomaly detection for OPC UA traffic
- Penetration testing and fuzzing OPC UA stacks