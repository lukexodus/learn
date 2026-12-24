## Secure Communication and Authentication Between Nodes


### Conceptual Overview

Secure communication and authentication between nodes addresses how distributed components of a robotic or industrial automation system — nodes in a ROS 2 graph, controllers on a fieldbus, services in a fleet backend — establish that messages are genuinely from who they claim to be from (authentication), have not been altered in transit (integrity), and are not readable by unauthorized parties (confidentiality), while still meeting the real-time and resource constraints that distinguish this domain from typical enterprise networking. Unlike a conventional web application where TLS termination at a load balancer is a largely solved, low-overhead default, securing inter-node communication in robotics must account for many-to-many publish/subscribe topologies, hard latency budgets, and resource-constrained embedded nodes that cannot always absorb the computational cost of conventional cryptographic protocols without impact on control-loop timing.

**Key Points**

- Authentication (verifying identity) and authorization (verifying permission to perform a specific action) are distinct concerns frequently conflated: a node might be correctly authenticated as itself while still lacking authorization to publish on a safety-critical command topic — a distributed robotics security architecture generally needs both mechanisms, since strong identity verification alone does not constrain what an authenticated-but-compromised or authenticated-but-overprivileged node is permitted to do.
- Historically, many industrial and robotics communication protocols (early fieldbus standards, the base ROS 1 transport, several SCADA protocols) were designed under an assumption of physical network isolation, with little or no built-in authentication or encryption — a legacy that continues to shape the current security posture of many deployed systems and motivates the retrofit-oriented approaches (network-layer security, protocol wrapping) covered later in this material.

### DDS Security for ROS 2

ROS 2's default middleware is built on the Data Distribution Service (DDS) standard, and the **DDS Security specification** (implemented by DDS vendors such as Fast DDS, Cyclone DDS, and Connext) provides a standardized security framework specifically designed for publish/subscribe, many-to-many communication patterns, distinct in architecture from the point-to-point TLS model more familiar from web contexts.

```mermaid
flowchart TD
    A[DDS Security Plugins] --> B[Authentication Plugin:<br/>verifies participant identity<br/>via X.509 certificates]
    A --> C[Access Control Plugin:<br/>governs which topics a<br/>participant may publish/subscribe]
    A --> D[Cryptographic Plugin:<br/>encrypts and signs<br/>data at rest in transit]
    A --> E[Logging Plugin:<br/>security-relevant event auditing]
    B --> F[Participant joins<br/>secure DDS domain]
    C --> F
    D --> F
```

**Key Points**

- DDS Security's **Access Control plugin** operates at topic granularity, governed by a **Governance document** (domain-wide security policy) and per-participant **Permissions documents** (XML files specifying exactly which topics a given signed identity may publish or subscribe to) — this allows fine-grained authorization distinct from and layered on top of authentication, directly addressing the authentication-versus-authorization distinction above: a node can be a verified, legitimately-certificated participant in the DDS domain while still being denied permission to publish on a topic outside its declared role.
- A practical deployment challenge specific to DDS Security is that enabling it introduces genuine computational and latency overhead (certificate validation at discovery time, per-message encryption/signing) that must be weighed against a given topic's actual real-time deadline requirements — a common pragmatic pattern applies DDS Security selectively to safety- or security-sensitive topics (command topics, configuration topics) while leaving high-frequency, lower-sensitivity sensor topics on standard unencrypted transport, rather than applying uniform security overhead across every topic in the graph regardless of its actual sensitivity or risk profile. [Inference] This selective application requires the underlying network segment itself to be reasonably trusted for the non-DDS-Security topics, since those topics remain unprotected by this specific mechanism.

```xml
<!-- Simplified example: DDS Security Permissions document excerpt -->
<permissions>
  <grant name="planning_node_grant">
    <subject_name>CN=planning_node</subject_name>
    <allow_rule>
      <publish><topics><topic>cmd_vel</topic></topics></publish>
      <subscribe><topics><topic>scan</topic><topic>odom</topic></topics></subscribe>
    </allow_rule>
  </grant>
</permissions>
```

### Mutual TLS for Service-Oriented and Fleet-Backend Communication

For non-DDS communication — HTTP/gRPC-based fleet management APIs, backend microservices, or bridge components connecting a robot's onboard system to cloud infrastructure — **mutual TLS (mTLS)** is the standard approach, extending conventional TLS so that both client and server present and verify certificates, rather than only the server authenticating to the client as in typical web TLS usage.

```mermaid
flowchart LR
    A[Robot client] -->|Presents client certificate| B[TLS Handshake]
    C[Fleet backend server] -->|Presents server certificate| B
    B --> D{Both certificates<br/>verified against<br/>trusted CA?}
    D -->|Yes| E[Encrypted, mutually<br/>authenticated session established]
    D -->|No| F[Connection rejected]
```

**Key Points**

- mTLS is particularly well suited to robot-to-backend communication specifically because it authenticates the *device*, not merely a user session — appropriate for a robot that operates autonomously without a human present to enter credentials, where the robot's own certificate (often provisioned during manufacturing or initial deployment, and tied to hardware-backed key storage where available) serves as its durable identity credential.
- Certificate lifecycle management — issuance, rotation, and revocation — is a frequently underestimated operational burden at fleet scale: a robot with a compromised or expiring certificate needs a defined, ideally automated process for renewal or revocation that does not require physical access to every affected unit, connecting directly to the remote diagnostics and fleet management infrastructure covered elsewhere in this material.

### Hardware-Backed Identity: TPM and Secure Elements

**Key Points**

- A cryptographic identity (a private key used for authentication) is only as trustworthy as the protection of the key material itself — storing a device's private key as an ordinary file on a general-purpose filesystem leaves it vulnerable to extraction if the device is physically compromised or the OS is exploited, which is why higher-assurance deployments increasingly rely on **hardware-backed key storage**: a Trusted Platform Module (TPM) or a dedicated secure element that performs cryptographic operations internally without ever exposing the raw private key to the host OS or application software.
- [Inference] The cost and integration complexity of hardware-backed identity is generally justified in proportion to the consequence of key compromise — a robot whose compromised identity could be used to inject malicious commands into a fleet, or to impersonate a legitimate unit for safety-relevant command authorization, represents a stronger case for hardware-backed key protection than a purely informational telemetry-reporting device with comparatively low-consequence compromise.

### Field-Level Protocols and the Retrofit Security Challenge

**Key Points**

- Legacy industrial fieldbus protocols (Modbus, many implementations of PROFIBUS, and numerous proprietary sensor/actuator interfaces) frequently have no native authentication or encryption capability at all, having been designed under the historical assumption of physical network isolation — securing communication over these protocols typically requires either a **protocol-level successor with built-in security** (where available and adoptable, such as newer secure variants of common industrial protocols) or **network-layer security wrapping** (VPN tunnels, IPsec, or a dedicated security gateway device positioned between the legacy field segment and the broader network) rather than modifying the protocol itself, which is often infeasible for already-deployed hardware.
- This retrofit reality means a comprehensive secure-communication architecture for a real industrial or robotics deployment frequently must accommodate a mix of natively-secured modern protocols (DDS Security, mTLS-protected services) and legacy protocols secured only at the network perimeter — a heterogeneous security posture that must be explicitly documented and accounted for in threat modeling, rather than assumed uniform across the entire system.

```mermaid
flowchart TD
    A[Legacy Modbus field devices<br/>no native security] --> B[Security Gateway /<br/>Protocol Converter]
    B -->|Encrypted tunnel| C[Fleet backend / SCADA]
    D[Modern ROS 2 nodes<br/>DDS Security enabled] -->|Native encryption/auth| C
    E[Backend microservices<br/>mTLS] -->|Native encryption/auth| C
```

### Key Management and Rotation

**Key Points**

- A secure communication architecture's long-term robustness depends heavily on **key rotation** practice — periodically issuing new cryptographic credentials and retiring old ones, limiting the window of exposure if a key is ever compromised without the compromise being immediately detected — but rotation introduces its own operational complexity in a distributed fleet, since all parties trusting a given identity must be updated consistently, and a poorly coordinated rotation can itself cause a communication outage functionally similar to an availability-impacting security incident.
- **Revocation** (immediately invalidating a specific compromised credential, rather than waiting for its natural rotation/expiry) requires either a distributed certificate revocation list (CRL) check or an online status protocol (OCSP-style), both of which introduce a dependency on connectivity to a revocation authority at the moment of verification — a dependency that must be reconciled with the intermittent-connectivity reality of field-deployed robots, since a node unable to reach a revocation service should have a defined, deliberately chosen fallback behavior (fail closed, refusing to trust any credential it cannot freshly verify, versus fail open with cached/stale revocation status) rather than an unspecified or accidental default.

### Common Pitfalls

- **Applying uniform security overhead without regard to real-time budget**: enabling full DDS Security or equivalent encryption/authentication indiscriminately across every topic, including the tightest real-time control loops, without evaluating the resulting latency and jitter impact against the fault tolerant time interval and deadline requirements those loops actually carry.
- **Conflating authentication with authorization**: assuming that because a node successfully authenticated (proved its identity), it is therefore entitled to perform any action — omitting a separate, explicit authorization layer (DDS Security's Access Control plugin, or equivalent role-based permissions in an mTLS-secured service) leaves a legitimately-identified but compromised or misconfigured node free to act outside its intended role.
- **Private key material stored without hardware protection for high-consequence identities**: storing a device identity's private key as a plain file accessible to the host OS, for a device whose compromised identity could enable safety-relevant command injection, forfeits a meaningfully stronger security posture available at generally modest incremental cost via TPM or secure element-backed key storage.
- **No defined offline/degraded-connectivity behavior for certificate validation or revocation checking**: a security architecture that assumes constant connectivity to a certificate authority or revocation service can leave a field-deployed robot either unable to establish any secure communication during a connectivity gap (if failing closed without provision for legitimate offline operation) or silently trusting a potentially revoked credential (if failing open without a deliberate, risk-assessed justification) — either extreme reached by default rather than deliberate design choice is a gap worth explicitly closing.
- **Treating legacy fieldbus segments as secured because a gateway exists somewhere in the architecture**: assuming a security gateway or VPN tunnel at the network perimeter fully addresses field-level security without verifying that the legacy protocol segment itself is not also reachable through some other, undocumented path (a maintenance laptop plugged in locally, an unmanaged wireless bridge) that bypasses the gateway entirely.
- **Uncoordinated key rotation causing self-inflicted outages**: rotating credentials without ensuring all trusting parties across a distributed fleet have the updated trust material before the old credentials expire can produce a communication outage that is operationally indistinguishable from an actual security incident, undermining confidence in the security architecture's operational reliability.

**Related Topics**

- DDS Security Governance and Permissions document authoring and validation tooling
- Public Key Infrastructure (PKI) design for fleet-scale device identity issuance and lifecycle management
- IEC 62443 zone and conduit security models for industrial network segmentation
- Hardware security modules (HSM), TPM 2.0, and secure element integration for embedded identity
- Post-quantum cryptography considerations for long-lifecycle industrial and robotics deployments