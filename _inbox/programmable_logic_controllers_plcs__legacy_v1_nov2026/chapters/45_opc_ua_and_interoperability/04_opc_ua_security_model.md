## OPC UA Security Model


### Overview

The **OPC UA security model** is the set of mechanisms defined in the OPC UA specification (IEC 62541, Part 2 for the security model and Part 4 and Part 6 for the services and stack) that protects communication between OPC UA applications. It is part of the protocol itself and does not depend on the operating system or on network-level protections alone.

Where OPC Classic relied on Windows and DCOM security, OPC UA defines security at the application level, so the same model applies on Windows, Linux, embedded controllers, and cloud services.

The model addresses these classic threats to industrial communication:

| Threat | Description | Main countermeasure |
| --- | --- | --- |
| **Eavesdropping** | An attacker reads process data or credentials on the network | Message encryption |
| **Message tampering** | An attacker modifies a message in transit, such as a setpoint | Message signing |
| **Replay** | An attacker records valid messages and sends them again | Nonces, sequence numbers, and secure channel tokens |
| **Spoofing / impersonation** | An attacker pretends to be a legitimate server or client | Application certificates and user authentication |
| **Unauthorized access** | A legitimate but unprivileged user reads or writes data | Authorization, roles, and access levels |
| **Denial of service** | An attacker exhausts server resources | Resource limits, message size limits, and connection limits |
| **Repudiation** | A user denies having performed an action | Audit events and logging |
| **Session hijacking** | An attacker takes over an existing session | Session-to-channel binding and signatures during session activation |

**Key Points**

- Security operates on **three levels**: application authentication (certificates), channel protection (sign and encrypt), and user authentication and authorization (identity, roles, permissions).
- A **security mode** (`None`, `Sign`, `SignAndEncrypt`) combined with a **security policy** (algorithm suite) defines how a channel is protected. `None` provides no protection and should not be used in production.
- **Trust** is based on X.509 certificates. Each application keeps an own certificate and private key, a **trust list**, and a **rejected list**. Trust management is the most common operational challenge.
- **Certificate validity depends on correct system time**, a matching hostname or application URI, and non-revoked, non-expired certificates.
- Authorization is separate from authentication: a user can be authenticated and still be denied access to a particular node or method.
- OPC UA security protects the application data exchange. It does **not** replace network segmentation, firewalls, host hardening, or patch management, and it is not a safety function.
- Available policies, features, and defaults vary by product and specification version, so verify them against the product documentation and current OPC Foundation guidance.

### Security Architecture Layers

```mermaid
flowchart TD
    A[Application layer: authorization, roles, audit] --> B[Session layer: user authentication, session binding]
    B --> C[Secure channel layer: application authentication, signing, encryption]
    C --> D[Transport: UA TCP, HTTPS, WebSockets]
    D --> E[Network and host security: segmentation, firewalls, hardening, patching]
```

| Layer | Security function |
| --- | --- |
| **Secure channel** | Authenticates the applications to each other, and provides integrity and confidentiality for all messages |
| **Session** | Authenticates the user on top of the channel, and binds the session to the channel |
| **Application** | Authorizes operations on nodes, according to user identity and roles, and generates audit records |
| **Network and host (outside the protocol)** | Zone separation, firewalls, operating system hardening, and physical security that UA depends on but does not provide |

This is **defense in depth**: a failure at one layer, for example a compromised network segment, should not by itself give an attacker full access to the data.

### Application Authentication with Certificates

Every OPC UA application (client or server) has an **application instance certificate**, an X.509 v3 certificate with a matching private key. During the secure channel setup, the two applications exchange certificates and prove possession of their private keys through signatures.

#### Certificate Content Requirements

An application instance certificate identifies one installed instance of an application. The specification requires or recommends fields such as:

| Field | Purpose |
| --- | --- |
| **Subject (common name, organization)** | Human-readable identity |
| **Subject Alternative Name: Application URI** | The unique application identifier, which must match the `ApplicationUri` that the application reports in its description |
| **Subject Alternative Name: DNS name or IP address** | Host names or addresses at which the server is reached, used to verify that a client connects to the intended host |
| **Validity period** | Not-before and not-after dates |
| **Key usage / extended key usage** | Allowed uses, including digital signature, key encipherment, and client and server authentication |
| **Public key and signature algorithm** | Key length and hash algorithm, which must satisfy the chosen security policy |
| **Issuer** | The CA that signed it, or the same subject for self-signed certificates |

A mismatch between the certificate and the server's actual hostname or application URI is a frequent cause of connection failures. A certificate generated for a different IP address or hostname than the one a client uses can be rejected.

#### Trust Models

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Self-signed with manual trust** | Each application generates its own certificate. An administrator moves each peer's certificate to the trusted store. | Simple, no infrastructure | Does not scale, error-prone, and renewal requires touching every peer |
| **CA-signed with a trusted CA** | A certificate authority issues the certificates. Applications trust the CA, and so accept any certificate it issued. | Scales, easier renewal, revocation support | Needs a CA and its management |
| **GDS push or pull management** | A **Global Discovery Server** with certificate management distributes certificates and trust lists to applications | Central control, automated renewal | Needs GDS-capable products and infrastructure |

[Unverified] Support for CA-based trust and GDS certificate management differs between products, and many embedded devices support only manual trust, so check the product documentation.

#### Certificate Stores

Each application typically maintains stores such as:

| Store | Content |
| --- | --- |
| **Own (application) store** | The application's own certificate and private key |
| **Trusted store** | Peer certificates and CA certificates that the application trusts |
| **Issuer store** | Intermediate CA certificates, used to build certificate chains |
| **Rejected store** | Certificates that were presented and not trusted, kept so an administrator can review and promote them |
| **Revocation lists (CRLs)** | Lists of revoked certificates for trusted CAs |

#### Certificate Validation Steps

```mermaid
flowchart TD
    A[Certificate received] --> B{Signature valid and chain builds to a trusted certificate?}
    B -- No --> R1[Reject: untrusted or invalid chain]
    B -- Yes --> C{Within validity period?}
    C -- No --> R2[Reject: expired or not yet valid]
    C -- Yes --> D{Key usage and key length acceptable for the policy?}
    D -- No --> R3[Reject: inappropriate key usage or weak key]
    D -- Yes --> E{Application URI and hostname match?}
    E -- No --> R4[Reject: URI or host mismatch]
    E -- Yes --> F{Revoked?}
    F -- Yes --> R5[Reject: revoked]
    F -- No --> G[Accept]
    R1 --> H[Store in rejected list for review]
    R2 --> H
    R3 --> H
    R4 --> H
    R5 --> H
```

Each failed check maps to a specific status code in the response, such as one for an untrusted certificate, an expired certificate, or a host name mismatch. Reading the status code shortens troubleshooting.

### Secure Channel: Modes and Policies

A **secure channel** is a logical connection between a client and a server that protects every message. Its protection is defined by two settings that the server advertises in each **endpoint**.

#### Security Modes

| Mode | Integrity | Confidentiality | Notes |
| --- | --- | --- | --- |
| **None** | No | No | No application authentication of messages, and user credentials may be exposed. Use only in isolated test setups. |
| **Sign** | Yes (signed) | No | Detects tampering and verifies the sender, but data is readable on the network |
| **SignAndEncrypt** | Yes | Yes | Full protection. The usual choice for production. |

#### Security Policies

A **security policy** defines the algorithms and key lengths used for signing, encryption, key derivation, and the asymmetric handshake. The policy is identified by a URI, for example `http://opcfoundation.org/UA/SecurityPolicy#Basic256Sha256`.

| Policy (name) | Notes |
| --- | --- |
| **None** | No security |
| **Basic128Rsa15** | Deprecated, because of weaknesses in its algorithms |
| **Basic256** | Deprecated, because of its use of SHA-1 |
| **Basic256Sha256** | Widely supported baseline with SHA-256 and RSA |
| **Aes128_Sha256_RsaOaep** | AES-128 with SHA-256 and RSA-OAEP |
| **Aes256_Sha256_RsaPss** | AES-256 with SHA-256 and RSA-PSS |
| **ECC-based policies** | Newer policies based on elliptic curve cryptography, defined in more recent versions of the specification |

[Unverified] Which policies are current, deprecated, or required changes across specification versions, and ECC policy support in products is still developing. Check the product documentation and the current OPC Foundation guidance before selecting policies, and do not enable deprecated policies unless a legacy device requires it and compensating controls exist.

#### How the Secure Channel Works

1. The client retrieves the server's **endpoints** with `GetEndpoints`, learning the supported modes, policies, user token types, and the server certificate.
2. The client calls `OpenSecureChannel`. The request is protected with **asymmetric cryptography**: signed with the client's private key and encrypted with the server's public key, depending on the policy. It carries the client certificate and a random **client nonce**.
3. The server responds with its own **server nonce** and a **security token** with an identifier and a lifetime.
4. Both sides **derive symmetric keys** (signing keys, encryption keys, and initialization vectors) from the two nonces using a key-derivation function.
5. All following messages are protected with the faster **symmetric cryptography**.
6. Before the token's lifetime expires, the client **renews** the channel with a new `OpenSecureChannel` request, generating new keys. Periodic renewal limits the amount of data protected by one key.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: GetEndpoints
    S-->>C: Endpoints: URL, mode, policy, token types, server certificate
    C->>S: OpenSecureChannel (client certificate, client nonce) signed and encrypted asymmetrically
    S-->>C: Response (server nonce, token ID, lifetime)
    Note over C,S: Both derive symmetric keys from the two nonces
    C->>S: Messages signed and encrypted with symmetric keys
    S-->>C: Messages signed and encrypted with symmetric keys
    C->>S: OpenSecureChannel renew before token lifetime expires
```

**Message protection details:**

- Every message carries a **sequence number** and a **request ID**, and the receiver rejects messages with an unexpected sequence number, which blocks replay of captured messages.
- With **Sign**, a message authentication code (HMAC) is attached to each message. With **SignAndEncrypt**, the message is also encrypted with a symmetric cipher.
- Messages larger than the negotiated size are split into **chunks**, and each chunk is protected individually.

### Session and User Authentication

The secure channel authenticates the **applications**. The **session** authenticates the **user** (or the service identity) on whose behalf the client acts.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: CreateSession (client nonce, client certificate)
    S-->>C: Session ID, authentication token, server nonce, server signature
    Note over C: Client verifies the server signature
    C->>S: ActivateSession (client signature, user identity token)
    S-->>C: Session activated
```

- In `CreateSession`, the server proves its identity by **signing the client's nonce** with its private key. The client verifies the signature.
- In `ActivateSession`, the client signs the server's nonce, proving it holds its private key, and sends a **user identity token**.
- The server validates the user identity and then links the session to a **user** with specific permissions.
- The session is bound to the secure channel, and a session can be re-attached to a new channel only if it is validated again, which prevents another party from taking over a session with a stolen authentication token.

#### User Identity Token Types

| Token type | Description | Considerations |
| --- | --- | --- |
| **Anonymous** | No user identity | Only for data that may be public to any authenticated application. Disable where possible. |
| **UserName** | User name and password | The password is encrypted in the token using the server's public key, so it requires a secure channel with a policy other than `None`, or the token's own encryption policy. Never send over `None` unless the token itself is protected. |
| **X509 certificate** | User identified by a certificate and proof of the private key | Stronger than passwords, needs user certificate management |
| **IssuedToken** | A token from an external identity provider, such as a JSON Web Token (JWT) or a Kerberos ticket | Supports central identity management and single sign-on, with product support varying |

Servers advertise accepted token types per endpoint. A common design uses `SignAndEncrypt` endpoints with `UserName` or `X509` tokens for production, and no anonymous access.

[Inference] Password-based user tokens are still common in PLC servers because they are simple to configure, but they depend on good password practices, and where central identity management is available, certificates or issued tokens are generally preferable.

### Authorization

After authentication, **authorization** decides what the user may do on each node. OPC UA has several layers of permissions.

| Mechanism | Scope | Description |
| --- | --- | --- |
| **AccessLevel** | Variable | The operations the variable supports at all: read, write, history read, history write |
| **UserAccessLevel** | Variable | The subset allowed for the current user |
| **WriteMask / UserWriteMask** | Node | Which attributes may be written, in general and for the current user |
| **Executable / UserExecutable** | Method | Whether the method can be called, in general and by this user |
| **RolePermissions** | Node | Permissions per role, for example Browse, Read, Write, Call, ReceiveEvents |
| **UserRolePermissions** | Node | The permissions that apply to the current user's roles |
| **DefaultRolePermissions** | Namespace | Default permissions applied to nodes that do not define their own |
| **AccessRestrictions** | Node | Conditions such as requiring a signed or encrypted channel, or requiring a session |

#### Roles

The specification defines **well-known roles** that servers can use:

| Role | Typical meaning |
| --- | --- |
| **Anonymous** | Unauthenticated users |
| **AuthenticatedUser** | Any user with valid credentials |
| **Observer** | May read and browse, but not change |
| **Operator** | May operate the process: write setpoints, call operational methods |
| **Engineer** | May change configuration |
| **Supervisor** | Elevated operational privileges |
| **SecurityAdmin** | May manage security settings and certificates |
| **ConfigureAdmin** | May change the server configuration |

Users or applications are mapped to roles through **identity mapping rules** (by user name, by group, by certificate, or by application), and the server evaluates the combined permissions of all roles the user holds. A role can be assigned permissions per node or per namespace.

[Unverified] Role-based permissions and the management of role definitions were added in later versions of the specification, and many products implement only a subset, such as user-level access levels or a simple user list with read and write rights. Check which model the product supports.

**Design rules for authorization:**

- Apply **least privilege**: read-only by default, with write and method-call rights granted only to the roles that need them.
- Separate **operator** functions (setpoints, start/stop) from **engineering** functions (configuration, parameters).
- Protect **dangerous methods and writes** (for example those that change limits, modes, or interlock parameters) with higher roles and with `AccessRestrictions` requiring encryption.
- Do not rely on **client-side** hiding of controls. The server must enforce the permissions.
- Review the permissions of **standard server nodes**, such as diagnostics and node management, since they can expose internal information.

### Auditing

OPC UA defines **audit events** that servers can generate and that clients can subscribe to or that servers can write to logs.

| Audit event category | Examples |
| --- | --- |
| **Channel events** | Secure channel opened, renewed, or failed |
| **Session events** | Session created, activated, closed, or failed (including authentication failures) |
| **Certificate events** | Certificate validation failures, such as untrusted or expired certificates |
| **Node management events** | Nodes added or deleted |
| **Update events** | Writes to values or attributes, history updates |
| **Method call events** | Methods invoked, with inputs and results |

Audit events record the identity, the time, the action, and its result. They support security monitoring, incident investigation, and compliance records. Forward them to a central logging or monitoring system where possible, and protect the log from tampering, since an attacker may try to erase evidence.

[Unverified] Many PLC-embedded servers support only part of the audit event set, or log to the controller's own diagnostic buffer, so confirm what is available.

### Key Management and Certificate Lifecycle

Certificate problems are the leading operational cause of OPC UA connection failures, so the lifecycle needs explicit management.

```mermaid
flowchart LR
    A[Generate key pair and certificate request] --> B[Issue certificate: self-signed or CA]
    B --> C[Install certificate and trust list]
    C --> D[Operate and monitor expiry]
    D --> E[Renew before expiry]
    E --> C
    D --> F[Revoke on compromise or decommissioning]
    F --> G[Distribute updated revocation lists]
```

| Lifecycle step | Guidance |
| --- | --- |
| **Key generation** | Generate private keys on the device or in a secure environment, with key lengths that satisfy the policy. Prefer keys that never leave the device. |
| **Certificate content** | Include the correct application URI and all host names and IP addresses that clients use. |
| **Validity period** | Choose a period that balances security and operational effort. Short periods require automation. |
| **Distribution** | Use a GDS or a defined manual procedure. Verify certificate fingerprints through a separate channel when trusting a peer manually. |
| **Expiry monitoring** | Keep an inventory of certificates with expiry dates, and alert well before expiry. |
| **Renewal** | Renew and distribute new certificates before expiry, with an overlap period for peers to trust the new one. |
| **Revocation** | Revoke the certificates of compromised or decommissioned applications, and distribute revocation lists. |
| **Private key protection** | Store private keys with restricted file or hardware permissions, and never share one key among several applications. |
| **Backup** | Back up certificate stores securely, since restoring a replaced device otherwise requires re-establishing trust. |

**Time dependence.** Certificate validity checks use the system clock, so devices need accurate time, through network time synchronization. A device with a wrong clock can reject valid certificates (not yet valid or expired), and this often appears after a battery-backed clock fails or a device restarts with a default date.

**Replacing a device.** A replacement device generates a new key pair and certificate (unless the old private key is restored). Peers must be updated to trust the new certificate, or the CA-based trust must be extended to it. Include this step in the replacement procedure.

### Endpoint Configuration

A server can offer multiple endpoints with different protection levels. A defensible production configuration looks like this:

| Endpoint | Mode | Policy | User tokens | Use |
| --- | --- | --- | --- | --- |
| Production endpoint | SignAndEncrypt | Current strong policy | UserName or X509 | Normal client access |
| Diagnostic endpoint (optional, restricted) | Sign or SignAndEncrypt | Current strong policy | Specific roles only | Engineering and maintenance |
| `None` endpoint | None | None | Anonymous | **Disabled in production** |

Practical rules:

- **Disable** the `None` security mode and anonymous access on production servers.
- **Disable deprecated policies** unless a legacy client requires them, and record the exception.
- **Restrict the endpoint** to the network interfaces that clients use, so it is not reachable from unrelated networks.
- **Match the hostname** in the certificate to the endpoint URL that clients use, and include all relevant names.
- **Choose which security policies the client accepts**, so that a client does not silently fall back to a weaker endpoint offered by an impostor.

```plaintext
Client endpoint selection (conceptual):

endpoints = GetEndpoints(serverUrl)
FOR EACH ep IN endpoints
    IF ep.securityMode = SignAndEncrypt
       AND ep.securityPolicy IN approvedPolicies THEN
        selected = ep
    END IF
END FOR
IF selected IS NULL THEN
    Fail("No acceptable secure endpoint")        // Do not fall back to None
END IF
```

Another point: a client should **not trust the endpoint list from an unauthenticated discovery response alone**. The specification has the client compare the endpoints returned during `CreateSession` (which are signed in the session handshake) with those from discovery, to detect manipulation of the unprotected discovery step.

### PubSub Security

In the PubSub model there are no sessions and no per-client secure channels, so protection works at the **message level**.

| Element | Description |
| --- | --- |
| **Message security modes** | `None`, `Sign`, `SignAndEncrypt` for network messages |
| **Security group** | A set of publishers and subscribers that share the same keys |
| **Security Key Service (SKS)** | A service that generates, rotates, and distributes group keys to authorized publishers and subscribers, using the client/server model (a method call such as `GetSecurityKeys`, which itself requires authorization) |
| **Key rotation** | Keys are changed periodically, and subscribers can fetch current and future keys |
| **Broker transport security** | With broker-based transports (MQTT, AMQP), the connection to the broker uses TLS and broker authentication, in addition to message-level security |

Subscribers only obtain keys if they are authorized for the security group, so authorization of key access controls who can read the data. [Inference] Using UA message-level security with a broker gives end-to-end protection even when the broker itself is not fully trusted, but this depends on the product's PubSub security support, which is less uniform than that for client/server.

### Transport-Level Considerations

| Transport | Security approach |
| --- | --- |
| **UA TCP (`opc.tcp`)** | UA Secure Conversation provides the channel security described above |
| **HTTPS (`https`)** | TLS secures the transport, and the OPC UA application layer still handles sessions and user authentication. Certificate handling follows TLS and UA trust rules. |
| **WebSockets (`opc.wss`)** | TLS secures the connection, and UA Secure Conversation can additionally be used on top |

Default port: UA TCP uses a registered default of 4840. Using a single, configurable port makes firewall rules simple compared with OPC Classic.

### Network and Host Security Around OPC UA

OPC UA security does not make a poorly protected network safe. The surrounding controls matter:

- **Network segmentation**: keep controllers in a control zone, place OPC UA aggregating servers or gateways at zone boundaries, and use a **DMZ** between control and enterprise networks, in line with the zone and conduit concepts of the IEC 62443 standards.
- **Firewall rules**: allow only the required client addresses to reach the server port, in the required direction. A **client-initiated outbound connection** from the control zone to a higher zone is often preferred, since inbound connections into the control zone are avoided.
- **Host hardening**: for PCs and servers running OPC UA software, apply patches, remove unneeded services, and restrict local accounts.
- **Physical and local access**: protect certificate stores and private keys from unauthorized access.
- **Time synchronization**: use a trusted time source, since certificate validation depends on it.
- **Monitoring**: monitor connections, failed authentication, and certificate events, and use network monitoring suited to industrial protocols.
- **Firmware management**: keep PLC and device firmware current, because security fixes for the UA stack are delivered in firmware or SDK updates.

[Inference] Because many OPC UA stacks and SDKs are shared across products, vulnerabilities in a stack can affect many vendors, so tracking vendor advisories for the UA components is part of operations.

### Mapping to Security Standards

| Standard | Relevance |
| --- | --- |
| **IEC 62443** | Series for industrial automation and control system security, covering zones and conduits, secure development, and system and component requirements. OPC UA features such as authentication, integrity, confidentiality, and audit support meeting several technical requirements, but the standard also covers organizational and process controls that UA alone does not satisfy |
| **OPC UA specification Part 2** | Defines the security model and threat analysis |
| **OPC UA specification Part 12 and 14** | Discovery and global services, including certificate management, and PubSub, including the Security Key Service |
| **Guidance from national agencies** | Some national cybersecurity agencies publish OPC UA-specific hardening guidance. [Unverified] Check current publications in the relevant country |

Compliance is a property of the whole system and its processes, not of a protocol alone.

### Typical Secure Deployment

```mermaid
flowchart TD
    subgraph Control[Control zone]
        PLC1[PLC: UA server, SignAndEncrypt only]
        PLC2[PLC: UA server, SignAndEncrypt only]
    end
    subgraph Boundary[Boundary / DMZ]
        AGG[Aggregating UA server or gateway]
        GDS[GDS / certificate management]
        FW1[Firewall control to DMZ]
        FW2[Firewall DMZ to enterprise]
    end
    subgraph Enterprise[Enterprise zone]
        MES[MES / Historian: UA clients]
        CLOUD[Cloud connector]
    end
    PLC1 --> FW1
    PLC2 --> FW1
    FW1 --> AGG
    AGG --> FW2
    FW2 --> MES
    FW2 --> CLOUD
    GDS -.certificates and trust lists.-> PLC1
    GDS -.certificates and trust lists.-> AGG
    GDS -.certificates and trust lists.-> MES
```

Design points of this pattern:

- Only one controlled path crosses each zone boundary.
- Enterprise clients talk to the aggregating server, not directly to controllers, so controllers see few connections.
- Certificates and trust lists are managed centrally where products support a GDS.
- Each hop uses encrypted, authenticated UA communication.

### Illustration: Security Levels

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" font-family="sans-serif" font-size="12">
<title>OPC UA Security Levels (svg_diagram)</title>
<text x="40" y="22" font-size="15" font-weight="bold" fill="currentColor">OPC UA Security Levels (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="60" y="45" width="480" height="50" rx="6" />
<rect x="60" y="105" width="480" height="50" rx="6" />
<rect x="60" y="165" width="480" height="50" rx="6" />
<rect x="60" y="225" width="480" height="50" rx="6" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="300" y="68">Authorization: roles, access levels, audit</text>
<text x="300" y="84" font-size="11">What may this user do on each node?</text>
<text x="300" y="128">User authentication: session and identity token</text>
<text x="300" y="144" font-size="11">Who is the user?</text>
<text x="300" y="188">Application authentication: certificates and secure channel</text>
<text x="300" y="204" font-size="11">Is this the right application, and are messages protected?</text>
<text x="300" y="248">Network and host: segmentation, firewalls, hardening, patching</text>
<text x="300" y="264" font-size="11">Outside the protocol, but required</text>
</g>
<line x1="600" y1="270" x2="600" y2="55" stroke="#d9534f" stroke-width="2" />
<polygon points="600,45 593,61 607,61" fill="#d9534f" />
<text x="615" y="150" fill="#d9534f">Defense</text>
<text x="615" y="168" fill="#d9534f">in depth</text>
</svg>

### Troubleshooting Security Problems

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Client reports an untrusted certificate (server side) | The server's certificate is not in the client's trusted store | Compare the fingerprint, then move the certificate from the rejected store to the trusted store, or trust the issuing CA |
| Server rejects the client | The client certificate is not trusted by the server | Check the server's rejected store, verify the fingerprint, and trust it |
| Certificate expired or not yet valid | Expiry, or a wrong system clock | Check dates and synchronize time on both sides |
| Host name or URI mismatch | The certificate lacks the host name, IP, or application URI that is used | Regenerate the certificate with the correct names, or connect using a name that matches |
| No matching endpoint | The client's allowed policies and the server's endpoints have no overlap | Compare the policies and modes on both sides, and align them |
| Security policy rejected | A deprecated or unsupported policy | Use a supported, current policy |
| User authentication fails | Wrong credentials, a token type not accepted by the endpoint, or user not mapped to a role | Check the endpoint's accepted token types and the user configuration |
| Access denied on a node or method | Insufficient role permissions or access level | Review the roles, `UserAccessLevel`, and permissions for the node |
| Works on `None`, fails when secured | A trust, certificate, or policy issue that `None` bypassed | Examine the status codes returned, and the rejected stores |
| Connection drops at regular intervals | Failed channel renewal, or session timeout | Check token lifetimes, clock differences, and the client's renewal behavior |
| Breaks after a device replacement | The new device has a new certificate that peers do not trust | Update trust lists, or issue a certificate from the trusted CA |
| Intermittent failures after a time change | Clock jumps affecting certificate validity | Fix time synchronization, and avoid large clock steps |

The **status codes** in the response identify many of these cases directly (for example codes for untrusted, expired, or host-mismatched certificates, or for an identity token that is not accepted), and **audit events and the rejected-certificates store** often identify the failing peer quickly. Use a generic UA client with the same security settings to separate configuration issues from application issues.

### Common Pitfalls

1. **Running with `None` security in production**, often because it was enabled for commissioning and never disabled.
2. **Allowing anonymous access** on endpoints that expose process data or writable nodes.
3. **Automatically trusting all certificates.** Some clients offer an "accept untrusted certificate" option, which removes the authentication benefit and exposes the system to impersonation.
4. **Leaving deprecated security policies enabled**, which allows downgrade to weaker algorithms.
5. **No certificate expiry management**, leading to sudden outages when certificates expire.
6. **Incorrect system time** causing validation failures.
7. **Certificates without the proper host names or application URI**, causing validation failures or forcing insecure workarounds.
8. **Sharing one certificate and key across many applications**, which defeats application identity, and makes revocation impossible without affecting all.
9. **Storing private keys unprotected**, or copying them between devices.
10. **Using shared accounts** (one operator password for everyone), which prevents accountability and weakens audit records.
11. **Granting write access too broadly**, or relying on the client interface to restrict operations.
12. **Assuming UA security replaces network security.** Exposed servers remain vulnerable to resource exhaustion, stack vulnerabilities, and misconfiguration.
13. **Not monitoring audit and security events**, so attacks or misconfigurations go unnoticed.
14. **Ignoring firmware and SDK updates** for the UA stack.
15. **Treating OPC UA security as a safety mechanism.** Safety-rated functions need certified safety protocols and are outside the scope of UA security.

### Commissioning and Review Checklist

- Identify all UA servers and clients, their roles, and the data they exchange.
- Select the security policies and modes, and disable `None` and deprecated policies in production.
- Disable anonymous access, and configure user authentication with individual accounts, certificates, or an identity provider.
- Define roles and permissions by least privilege, and review write and method-call permissions for sensitive nodes.
- Generate certificates with correct application URIs and host names, using a managed trust process (CA or GDS where available).
- Establish trust deliberately, verifying fingerprints for manual trust.
- Synchronize time on all devices.
- Record certificate expiry dates, and set up renewal and alerting.
- Restrict network access by firewall rules and segmentation, and restrict the server to the intended interfaces.
- Enable audit logging and forward events to central monitoring where possible.
- Test with a generic client: trusted and untrusted certificates, wrong credentials, restricted roles, expired certificates, and channel renewal.
- Test failure and recovery, including device replacement and certificate renewal.
- Document the configuration, trust relationships, and procedures for renewal, revocation, and replacement.
- Track vendor security advisories and plan firmware and SDK updates.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Channel protection | Use `SignAndEncrypt` with a current strong policy, and disable `None` and deprecated policies |
| Application trust | Use CA-based trust or a GDS where possible, and verify fingerprints for manual trust |
| Certificates | Include the correct URI and host names, one certificate per application instance, and protect private keys |
| Lifecycle | Inventory expiry dates, renew before expiry, revoke on compromise or decommissioning |
| Time | Synchronize clocks on all UA devices |
| User authentication | Use individual accounts, preferably certificates or issued tokens, and disable anonymous access |
| Authorization | Apply least privilege with roles, protect sensitive writes and methods, and enforce on the server |
| Client behavior | Select only approved endpoints, never fall back to `None`, and never accept untrusted certificates automatically |
| Audit | Enable audit events and send them to central logging |
| PubSub | Use message-level security with a Security Key Service, and secure the broker connection |
| Network | Segment zones, use DMZs and boundary gateways, restrict ports and addresses |
| Maintenance | Update firmware and UA stacks, and follow vendor security advisories |
| Verification | Test with a generic client, including negative tests for certificates, users, and roles |
| Scope | Use OPC UA security as one layer of defense in depth, and do not use it for safety functions |

**Conclusion**

The OPC UA security model combines application authentication through X.509 certificates, message signing and encryption on the secure channel, user authentication in the session, role-based authorization on nodes, and auditing of security-relevant actions. Its strength in practice depends on correct configuration and operation: strong policies instead of `None`, a managed trust process, valid and monitored certificates, accurate time, least-privilege roles, and a surrounding network design with segmentation and monitoring. Most real-world failures arise from certificate lifecycle problems, convenience settings left enabled, and overly broad permissions, not from weaknesses in the protocol itself. Supported policies, role models, GDS features, audit coverage, and PubSub security vary by product and specification version, so confirm them in the vendor documentation and conformance statements, and verify the configuration on the actual system.

**Related Topics**

- OPC UA architecture
- Address space and information models
- Certificate management and Global Discovery Server
- OPC UA PubSub and Security Key Service
- IEC 62443 zones, conduits, and security levels
- Network segmentation and DMZ design for industrial networks
- Public key infrastructure basics for industrial systems
- Role-based access control in industrial applications
- OPC UA audit events and security monitoring
- OPC UA gateways and aggregating servers
- OPC Classic to OPC UA migration and DCOM risks
- Secure firmware and patch management for controllers