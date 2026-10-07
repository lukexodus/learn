## OPC UA Discovery and Global Discovery Server


### Overview

**OPC UA Discovery** is the set of services, information models, and procedures that let OPC UA clients find servers, learn how to connect to them securely, and let administrators manage application identity and certificates at scale. It is defined mainly in **OPC UA Part 4 (Services)**, **Part 6 (Mappings)**, and **Part 12 (Discovery and Global Services)** of the IEC 62541 series.

Discovery covers two related concerns:

1. **Finding applications and endpoints**: which servers exist, where they are, and which security settings they offer.
2. **Global services**: a central **Global Discovery Server (GDS)** that registers applications, issues and renews certificates, and distributes trust lists.

**Key Points**

- Discovery is a separate service set from session services; most discovery calls can be made **without a session** and, optionally, without security.
- The **Discovery Endpoint** of a server exposes `GetEndpoints`, `FindServers`, and (for discovery servers) `RegisterServer` / `RegisterServer2`.
- The **Local Discovery Server (LDS)** gives a host a single well-known registration point (default port `4840`).
- The **Global Discovery Server (GDS)** adds a central registry and a **Certificate Manager** for enterprise-wide PKI management.
- Discovery results are not trusted by themselves. Clients must validate server certificates and endpoint descriptions before use.

### Discovery Concepts

| Concept | Description |
| --- | --- |
| **ApplicationDescription** | Describes an application: `ApplicationUri`, `ProductUri`, `ApplicationName`, `ApplicationType`, `GatewayServerUri`, `DiscoveryProfileUri`, `DiscoveryUrls` |
| **EndpointDescription** | Describes one way to connect: `EndpointUrl`, `Server` (ApplicationDescription), `ServerCertificate`, `SecurityMode`, `SecurityPolicyUri`, `UserIdentityTokens`, `TransportProfileUri`, `SecurityLevel` |
| **Discovery URL** | URL of a discovery endpoint, for example `opc.tcp://host:4840` |
| **Discovery Endpoint** | An endpoint that serves discovery services, often on the same port as the server |
| **Discovery Server** | An application that holds a registry of servers (LDS, LDS-ME, or GDS) |
| **ApplicationType** | `Server`, `Client`, `ClientAndServer`, or `DiscoveryServer` |

### Discovery Services (Part 4)

| Service | Purpose | Session Required |
| --- | --- | --- |
| **FindServers** | Returns `ApplicationDescription` entries for servers known to the queried discovery endpoint, optionally filtered by `serverUris` and `localeIds` | No |
| **FindServersOnNetwork** | Returns servers discovered on the local network via mDNS, with `recordId` paging | No |
| **GetEndpoints** | Returns `EndpointDescription` entries (security modes, policies, user token policies, server certificate) | No |
| **RegisterServer** | A server registers itself with a discovery server, with a semaphore file or periodic re-registration | No (secured recommended) |
| **RegisterServer2** | Extended version adding `DiscoveryConfiguration`, such as mDNS settings | No (secured recommended) |

#### Typical Client Discovery Flow

```mermaid
sequenceDiagram
    participant C as Client
    participant D as Discovery Endpoint (LDS / GDS)
    participant S as Target Server
    C->>D: FindServers (optional filter by ApplicationUri)
    D-->>C: ApplicationDescriptions (with DiscoveryUrls)
    C->>S: GetEndpoints (via DiscoveryUrl)
    S-->>C: EndpointDescriptions (policies, modes, certificate, token policies)
    Note over C: Select endpoint with acceptable SecurityPolicy, SecurityMode, and UserTokenPolicy
    Note over C: Validate server certificate (trust, time, ApplicationUri, hostname)
    C->>S: OpenSecureChannel (selected policy and mode)
    C->>S: CreateSession
    S-->>C: CreateSessionResponse (server endpoints again)
    Note over C: Compare endpoints from CreateSession to earlier GetEndpoints result
    C->>S: ActivateSession (user identity)
```

#### Endpoint Verification

Because `GetEndpoints` may be called over an unsecured channel, a client must guard against a spoofed list. During `CreateSession`, the server returns its endpoint list again (signed as part of the secured exchange when security is enabled). The client must compare this list with the earlier `GetEndpoints` result and abort if they differ, which protects against downgrade or tampering attacks.

### Discovery Server Types

| Type | Scope | Key Features |
| --- | --- | --- |
| **Local Discovery Server (LDS)** | One host (or machine) | Servers register at startup; clients query one well-known address |
| **Local Discovery Server with Multicast Extension (LDS-ME)** | One subnet | Adds mDNS announcement/lookup based on multicast DNS / DNS-SD |
| **Global Discovery Server (GDS)** | Enterprise / plant | Application registry, certificate management, trust list distribution, query by application |

### Local Discovery Server (LDS)

An LDS runs on a host and maintains a list of registered server applications.

**Registration behavior**

- A server calls `RegisterServer` or `RegisterServer2` at startup and at intervals (commonly about every 10 minutes, with the LDS expiring registrations that are not refreshed).
- On shutdown, the server sends a registration with `IsOnline = false` to de-register.
- The LDS may support a **semaphore file** mechanism: if the file path provided at registration is missing, the registration is considered stale.
- Registration requires a secure channel in well-configured systems to prevent rogue registrations. [Inference: the degree to which this is enforced differs between LDS implementations]

**Well-known ports and names**

| Item | Value |
| --- | --- |
| Default OPC UA TCP port | `4840` |
| Default OPC UA HTTPS port | `4843` |
| Default registration target | `opc.tcp://localhost:4840` |
| IANA service names for mDNS | `_opcua-tcp._tcp`, `_opcua-https._tcp` |

Port assignments are conventions. Actual deployments vary by product and configuration.

### mDNS and Network-Wide Discovery

**LDS-ME** announces registered servers on the local network using **multicast DNS (mDNS)** and **DNS-SD**.

| Aspect | Description |
| --- | --- |
| **Announcement** | LDS-ME publishes a service record for each registered server |
| **Query** | Clients use `FindServersOnNetwork` to get `ServerOnNetwork` records (`RecordId`, `ServerName`, `DiscoveryUrl`, `ServerCapabilities`) |
| **Capabilities** | Tags such as `NA` (no capability), `DA`, `HD`, `AC`, `HE`, `GDS`, `LDS`, `DI`, `ADI`, `FDI`, `FDIC`, `PLC`, `S95` [Unverified: exact current capability identifier list] |
| **Scope** | Usually limited to one link-local multicast domain; routers do not forward mDNS by default |
| **Risk** | Multicast discovery exposes server information and should be restricted in secure OT zones |

### Global Discovery Server (GDS)

The **Global Discovery Server** is an OPC UA server (defined in Part 12) that provides:

1. **Directory services**: a registry of applications that can be queried.
2. **Certificate management**: issue, renew, and distribute application instance certificates and trust lists.
3. **Support for push and pull management models** for both servers and clients.

A GDS is typically paired with a **Certificate Manager**, which is the CA functionality (internal, or an interface to an enterprise CA such as Microsoft AD CS or an external PKI). The exact separation between GDS and CA is an implementation decision.

#### GDS Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>GDS Architecture (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">Global Discovery Server Architecture (svg_diagram)</text>
<rect x="250" y="45" width="260" height="90" fill="#e8f0fe" stroke="#1a56db" />
<text x="380" y="70" text-anchor="middle" font-weight="bold">Global Discovery Server (GDS)</text>
<text x="380" y="92" text-anchor="middle">Application Registry</text>
<text x="380" y="112" text-anchor="middle">Directory + Trust List Store</text>
<rect x="560" y="45" width="170" height="90" fill="#fce8e6" stroke="#d93025" />
<text x="645" y="70" text-anchor="middle" font-weight="bold">Certificate Manager</text>
<text x="645" y="92" text-anchor="middle">CA (internal / enterprise)</text>
<text x="645" y="112" text-anchor="middle">Issue / Revoke / CRL</text>
<line x1="510" y1="90" x2="560" y2="90" stroke="#3c4043" stroke-width="2" />
<rect x="30" y="200" width="200" height="80" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="130" y="225" text-anchor="middle" font-weight="bold">OPC UA Server A</text>
<text x="130" y="247" text-anchor="middle">ServerConfiguration object</text>
<text x="130" y="265" text-anchor="middle">(Push target)</text>
<rect x="280" y="200" width="200" height="80" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="380" y="225" text-anchor="middle" font-weight="bold">OPC UA Client B</text>
<text x="380" y="247" text-anchor="middle">Pull: request cert + trust list</text>
<rect x="530" y="200" width="200" height="80" fill="#fff4e5" stroke="#c77700" />
<text x="630" y="225" text-anchor="middle" font-weight="bold">Administrator / Tool</text>
<text x="630" y="247" text-anchor="middle">Push management client</text>
<text x="630" y="265" text-anchor="middle">(GDS Admin role)</text>
<line x1="130" y1="200" x2="330" y2="135" stroke="#3c4043" />
<line x1="380" y1="200" x2="380" y2="135" stroke="#3c4043" />
<line x1="630" y1="200" x2="430" y2="135" stroke="#3c4043" />
<rect x="30" y="330" width="700" height="80" fill="#f1f3f4" stroke="#5f6368" />
<text x="380" y="358" text-anchor="middle" font-weight="bold">Network: OPC UA SecureChannel (Sign and Encrypt) to GDS</text>
<text x="380" y="380" text-anchor="middle">Applications authenticate with existing certificates or a bootstrap credential</text>
<text x="380" y="398" text-anchor="middle">Users authenticate with roles (ApplicationSelfAdmin, CertificateAuthorityAdmin, DiscoveryAdmin)</text>
</svg>

#### GDS Information Model

The GDS exposes a **Directory** object and **CertificateManager** object in its address space, with these primary Methods.

| Object / Method | Purpose |
| --- | --- |
| `Directory.RegisterApplication` | Register an application record and receive an `ApplicationId` |
| `Directory.UpdateApplication` | Update registered application information |
| `Directory.UnregisterApplication` | Remove an application (and its certificates) |
| `Directory.FindApplications` | Find applications by ApplicationUri |
| `Directory.QueryApplications` | Query with filters (name, product URI, capabilities, paging) |
| `Directory.QueryServers` | Query servers with filters (legacy-style query) |
| `Directory.GetApplication` | Get one application record by `ApplicationId` |
| `Directory.GetCertificateGroups` | List certificate groups for an application |
| `Directory.GetCertificateStatus` | Check whether an application's certificate needs an update |
| `Directory.StartSigningRequest` | Submit a CSR, where the private key stays on the application |
| `Directory.StartNewKeyPairRequest` | Ask the GDS to generate the key pair |
| `Directory.FinishRequest` | Retrieve the issued certificate (and private key if GDS-generated) |
| `Directory.RevokeCertificate` | Revoke a certificate and update the CRL |
| `Directory.GetTrustList` | Get the `NodeId` of the trust list for a group |

Method names and argument lists should be confirmed against the current Part 12 release. [Unverified: per-version argument differences]

#### Certificate Groups and Certificate Types

| Concept | Description |
| --- | --- |
| **CertificateGroup** | A named set of CA certificates and policy (for example `DefaultApplicationGroup`, `DefaultHttpsGroup`, `DefaultUserTokenGroup`) |
| **CertificateType** | The type of certificate, for example `RsaSha256ApplicationCertificateType`, `RsaMinApplicationCertificateType`, `EccNistP256ApplicationCertificateType` [Unverified: exact list in current version] |
| **TrustList** | An object holding trusted and issuer certificates and CRLs, read or written through file-transfer-style methods (`Open`, `Read`, `Write`, `CloseAndUpdate`) |

#### Trust List Data Format

A trust list carries four collections:

| Collection | Content |
| --- | --- |
| `TrustedCertificates` | Certificates trusted directly |
| `TrustedCrls` | CRLs for trusted CAs |
| `IssuerCertificates` | CA certificates used for chain building |
| `IssuerCrls` | CRLs for issuer CAs |

The `TrustListMasks` bitmask (`TrustedCertificates`, `TrustedCrls`, `IssuerCertificates`, `IssuerCrls`, `All`) controls which parts are read or updated.

### Certificate Management Models

#### Pull Management

The **application** initiates the interaction with the GDS and pulls its certificate and trust list.

```mermaid
sequenceDiagram
    participant A as Application
    participant G as GDS
    participant CA as Certificate Manager (CA)
    A->>G: Connect (SecureChannel, authenticate)
    A->>G: RegisterApplication (ApplicationRecord)
    G-->>A: ApplicationId
    A->>A: Generate key pair locally
    A->>G: StartSigningRequest (ApplicationId, CertificateGroup, CSR)
    G-->>A: RequestId
    G->>CA: Validate and sign CSR (may require admin approval)
    CA-->>G: Signed certificate
    A->>G: FinishRequest (RequestId)
    G-->>A: Signed certificate + issuer chain
    A->>G: GetTrustList then read trust list via TrustList.Open/Read
    G-->>A: Trust list (trusted certs, issuers, CRLs)
    A->>A: Install certificate and trust list, restart or reload security
```

#### Push Management

An **administrator or management tool** connects to the application's `ServerConfiguration` object and pushes certificates and trust lists to it. This is useful for devices that cannot act as GDS clients or that are deployed without a GDS connection.

| ServerConfiguration Method | Purpose |
| --- | --- |
| `CreateSigningRequest` | Application generates a CSR and returns it |
| `UpdateCertificate` | Installs a new certificate (and optionally a private key and issuer chain) |
| `GetRejectedList` | Returns rejected certificates for admin review |
| `ApplyChanges` | Applies pending changes, which may reset channels or restart security |
| `GetCertificates` | Returns installed certificates for a group and type |
| `CertificateGroups/<Group>/TrustList` | Read and write the trust list for that group |

A pushing client needs a role such as `SecurityAdmin` and a secure, encrypted channel because certificate updates and private keys are sensitive.

#### Comparison of Models

| Aspect | Pull | Push |
| --- | --- | --- |
| Initiator | Application | Administrator / management tool |
| Requires app to be a GDS client | Yes | No |
| Typical targets | Servers/clients with GDS connectivity | Embedded devices, legacy, isolated zones |
| Private key location | Stays on the app (CSR) or generated by GDS | Usually generated on the device (CSR), or pushed by the tool |
| Scaling | Good with automation | Requires tooling for fleet-wide rollout |

### Roles and Authorization in the GDS

| Role | Capabilities |
| --- | --- |
| **DiscoveryAdmin** | Manage application registrations (register, update, delete any application) |
| **CertificateAuthorityAdmin** | Manage certificates and trust lists (sign, revoke, configure groups) |
| **RegistrationAuthorityAdmin** | Approve or deny certificate requests (where a registration authority is used) |
| **ApplicationSelfAdmin** | An application manages its own registration and certificates (identified by its existing Application Instance Certificate) |
| **SecurityAdmin / ConfigureAdmin** | Used on the application side for push management |

Role names and exact privileges should be verified against the Part 12 and Part 18 versions in use. [Unverified: exact role set per release]

### Bootstrapping Trust

A new device has no trusted relationship with the GDS. Common bootstrap approaches:

| Approach | Description | Consideration |
| --- | --- | --- |
| **Manual trust of GDS certificate** | Administrator places GDS certificate into the device trust list | Simple, manual, error-prone at scale |
| **Factory certificate (IDevID, IEEE 802.1AR)** | Device ships with a manufacturer-signed identity usable to authenticate to the GDS | Requires trust in the manufacturer CA |
| **Out-of-band token** | One-time password or registration token to authenticate the first GDS session | Token handling needs care |
| **Push by engineering tool** | Engineering tool pushes the first trust list and certificate | Works for isolated networks |

### Discovery and Security

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Spoofed discovery results** | Attacker returns fake endpoints | Validate server certificate; compare `CreateSession` endpoints with `GetEndpoints`; use signed application URIs |
| **Rogue server registration** | Unauthenticated `RegisterServer` adds fake entries | Require secure channel for registration; restrict LDS registration to localhost or trusted hosts |
| **Information disclosure** | Discovery reveals hosts, products, and policies | Network segmentation; disable mDNS in sensitive zones; restrict discovery endpoint exposure |
| **Denial of service** | Flooding discovery endpoints | Rate limits, firewall rules, resource limits |
| **Compromised GDS** | A GDS can issue certificates trusted by the whole plant | Harden and isolate the GDS, use HSM-protected CA keys, audit all actions, restrict admin roles |
| **Stale registrations** | Dead servers remain listed | Registration lifetimes, semaphore files, periodic refresh |

### Practical Example: Querying Discovery with Python (asyncua)

The example uses the open-source `asyncua` library. Method names and return structures can vary between versions.

```python
import asyncio
from asyncua import Client

async def discover(lds_url: str):
    client = Client(lds_url)

    # FindServers: ask the discovery endpoint for registered applications
    servers = await client.connect_and_get_server_endpoints() if False else None
    apps = await client.find_servers()
    for app in apps:
        print("Application:", app.ApplicationName.Text)
        print("  URI:      ", app.ApplicationUri)
        print("  Type:     ", app.ApplicationType.name)
        print("  Discovery:", list(app.DiscoveryUrls))

    # GetEndpoints: list security options for a selected server
    endpoints = await client.connect_and_get_server_endpoints()
    for ep in endpoints:
        print(ep.EndpointUrl, ep.SecurityMode.name, ep.SecurityPolicyUri.split("#")[-1])
        for token in ep.UserIdentityTokens:
            print("    token:", token.PolicyId, token.TokenType.name)

asyncio.run(discover("opc.tcp://localhost:4840"))
```

A cleaner form with endpoint selection:

```python
import asyncio
from asyncua import Client, ua

async def pick_secure_endpoint(discovery_url: str):
    client = Client(discovery_url)
    endpoints = await client.connect_and_get_server_endpoints()

    # Prefer SignAndEncrypt with a strong policy; ignore None
    acceptable = [
        ep for ep in endpoints
        if ep.SecurityMode == ua.MessageSecurityMode.SignAndEncrypt
        and ep.SecurityPolicyUri.endswith(("Basic256Sha256", "Aes256_Sha256_RsaPss"))
    ]
    if not acceptable:
        raise RuntimeError("No acceptable secure endpoint offered")
    return max(acceptable, key=lambda e: e.SecurityLevel)

print(asyncio.run(pick_secure_endpoint("opc.tcp://plc01.plant.local:4840")))
```

**Output** (conceptual): A list of `ApplicationDescription` records from `FindServers`, followed by `EndpointDescription` rows showing each combination of `SecurityMode`, `SecurityPolicy`, and user token policy. The second script returns the endpoint with the highest `SecurityLevel` among the acceptable ones.

The `SecurityLevel` field is a server-assigned relative ranking (higher is considered more secure by that server) and is not a normative security guarantee.

### Practical Example: Registering a Server with an LDS (conceptual)

```plaintext
RegisterServer2 request (simplified):
  Server:
    ServerUri:        urn:example:plc01:pumpcontrol
    ProductUri:       urn:example:products:pumpcontrol
    ServerNames:      [ { en: "Pump Control Server" } ]
    ServerType:       Server
    GatewayServerUri: (empty)
    DiscoveryUrls:    [ "opc.tcp://plc01.plant.local:4840" ]
    SemaphoreFilePath:(empty)
    IsOnline:         true
  DiscoveryConfiguration:
    MdnsDiscoveryConfiguration:
      MdnsServerName:     "PumpControl@plc01"
      ServerCapabilities: [ "NA" ]

Re-register every ~10 minutes while online.
On shutdown: RegisterServer2 with IsOnline = false.
```

### Practical Example: GDS Pull Certificate Request (conceptual call sequence)

```plaintext
1. Connect to GDS: opc.tcp://gds.plant.local:4840
     SecurityPolicy = Aes256_Sha256_RsaPss, Mode = SignAndEncrypt
     Identity       = existing application certificate or provisioning credential

2. RegisterApplication(
     ApplicationUri     = "urn:example:plc01:pumpcontrol"
     ProductUri         = "urn:example:products:pumpcontrol"
     ApplicationType    = Server
     ApplicationNames   = ["Pump Control Server"]
     DiscoveryUrls      = ["opc.tcp://plc01.plant.local:4840"]
   ) -> ApplicationId

3. StartSigningRequest(
     ApplicationId       = <from step 2>
     CertificateGroupId  = DefaultApplicationGroup
     CertificateTypeId   = RsaSha256ApplicationCertificateType
     CertificateRequest  = <PKCS#10 CSR, SAN: URI + DNS + IP>
   ) -> RequestId

4. Poll FinishRequest(ApplicationId, RequestId)
     -> Bad_NothingToDo while awaiting approval (if manual approval is enabled)
     -> Certificate + IssuerCertificates on success

5. GetTrustList(ApplicationId, CertificateGroupId) -> TrustList NodeId
     Open (read) -> Read chunks -> Close

6. Install certificate and trust list; call ApplyChanges or reload the stack.
```

### GDS Deployment Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| **Single-site GDS** | One GDS for a plant | Simple, single point of failure |
| **Hierarchical PKI** | Enterprise root CA, plant-level subordinate CAs behind the GDS | Good separation; supports revocation per plant |
| **Segmented OT zones** | GDS per zone or cell, or push management into isolated zones | Fits IEC 62443 zone and conduit models |
| **Integration with enterprise CA** | GDS acts as a front end to Microsoft AD CS or similar | Reuses IT PKI; needs careful automation |
| **Cloud-hosted GDS** | Central GDS for distributed sites | Latency, connectivity, and trust-boundary considerations [Inference] |

### Discovery in Aggregated and Gateway Scenarios

| Scenario | Discovery Consideration |
| --- | --- |
| **Aggregating server** | Exposes many downstream servers; each may need its own ApplicationUri or namespace mapping |
| **Gateway server** | Uses `GatewayServerUri` so clients can connect through a gateway, with endpoint URLs carrying the gateway and target server identity |
| **NAT / container networks** | Advertised `EndpointUrl` must be reachable from the client; hostname in the certificate must match the URL used |
| **Redundant servers** | `ServerRedundancy` information and `RedundantServerArray` allow clients to find failover partners |

### Design and Operations Checklist

1. **Decide the discovery model**: LDS only, LDS-ME for subnet browsing, or GDS for enterprise management.
2. **Restrict registration**: allow `RegisterServer` only from localhost or authenticated peers.
3. **Disable mDNS** in zones where network-wide announcement is not wanted.
4. **Publish only secure endpoints** and keep the endpoint list consistent between discovery and session creation.
5. **Use a GDS for certificate lifecycle** in plants with many applications, and integrate with the enterprise PKI where policy requires.
6. **Protect the GDS and CA keys** with HSMs, strict roles, and audit logging.
7. **Automate renewal** before expiry, and monitor certificate status with `GetCertificateStatus`.
8. **Distribute CRLs** as part of trust lists and verify that applications apply them.
9. **Plan bootstrap** for new devices (factory identity, one-time token, or engineering-tool push).
10. **Verify hostnames and ApplicationUris** in every certificate request.
11. **Test failure modes**: GDS unavailable, expired CA, revoked application, and stale LDS registrations.

### Common Pitfalls

**Key Points**

- **Trusting discovery output blindly**: `FindServers` and `GetEndpoints` results must be verified through certificate validation and the `CreateSession` endpoint comparison.
- **Hostname mismatch**: the certificate SAN lacks the DNS name or IP that clients use, which causes `Bad_CertificateHostNameInvalid`.
- **Stale registrations** in the LDS lead clients to dead endpoints; re-registration and semaphore files mitigate this.
- **mDNS blocked by routers or firewalls**, so `FindServersOnNetwork` returns nothing across subnets.
- **Unsecured `RegisterServer`** allows rogue entries in the local registry.
- **Forgetting `ApplyChanges`** after pushing a certificate, so the old certificate remains active.
- **Trust list overwritten unintentionally** by a partial update (incorrect `TrustListMasks`).
- **Single GDS without backup** becomes an operational risk for certificate renewal and recovery.
- **Mixing test and production CAs** in one trust list.
- **Expired CRLs** cause valid certificates to be rejected when CRL checking is strict.

### Comparison: OPC UA Discovery vs. Other Service Discovery Approaches

| Aspect | OPC UA LDS / GDS | DNS-SD / mDNS | Kubernetes / Consul | PROFINET DCP |
| --- | --- | --- | --- | --- |
| Scope | OPC UA applications | Generic network services | Service mesh / cluster | PROFINET devices |
| Data returned | Endpoints, security policies, token types, certificates | Hostname, port, TXT records | Service address and health | Device name, IP, identity |
| Security metadata | Yes (in EndpointDescription) | Limited | Platform dependent | Limited |
| Certificate management | Yes (GDS) | No | Separate (PKI tooling) | No |
| Industrial semantics | Built in | Generic | Generic | PROFINET specific |

### Conclusion

OPC UA Discovery provides the standardized way for clients to locate servers and learn their security requirements through `FindServers`, `FindServersOnNetwork`, and `GetEndpoints`, with Local Discovery Servers handling host-level and subnet-level registration. The Global Discovery Server extends this with an enterprise directory and a Certificate Manager that supports pull and push certificate management, trust list distribution, and revocation. Reliable deployments treat discovery output as untrusted until validated, restrict registration and multicast exposure, protect the GDS and CA as critical assets, and automate the certificate lifecycle.

**Related Topics**

- OPC UA Part 12: Discovery and Global Services in detail
- OPC UA Security Model: certificates, SecurityPolicies, and user authentication
- Trust list management and CRL distribution
- Push and pull certificate management automation
- mDNS and DNS-SD in industrial networks
- PKI design for OT: root CA, subordinate CAs, and HSMs
- Device identity and provisioning (IEEE 802.1AR, IDevID/LDevID)
- OPC UA Role-Based Security (Part 18)
- IEC 62443 zones, conduits, and certificate management
- OPC UA server redundancy and gateway discovery