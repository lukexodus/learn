## Public Key Infrastructure for OT Devices

### Overview

Public Key Infrastructure (PKI) is the set of policies, processes, and technologies required to create, manage, distribute, use, store, and revoke digital certificates and manage public-key encryption more broadly. While earlier material in this curriculum addressed certificate management within specific contexts — OPC UA's application instance certificates, TLS/VPN authentication — this material examines PKI as a distinct organizational and technical capability in its own right, specifically as it applies to the unique constraints and requirements of OT environments, which differ meaningfully from the enterprise IT contexts in which PKI practices originally matured.

### PKI Fundamentals in the OT Context

**Key Points**

- **Certificate Authority (CA) Hierarchy**: A PKI deployment centers on one or more Certificate Authorities, which issue digital certificates binding a public key to a verified identity; larger deployments typically use a hierarchical structure with a root CA (kept offline and highly protected) issuing certificates to intermediate CAs, which in turn issue the day-to-day end-entity certificates used by actual devices and applications.
- **Registration Authority (RA) Function**: The Registration Authority function handles the verification of identity and authorization for certificate requests before they are passed to the CA for issuance — in an OT context, this verification process must account for the practical reality that many certificate requests originate from devices (PLCs, IEDs, field instruments) rather than human users, requiring device-appropriate identity verification procedures.
- **Certificate Revocation Mechanisms**: PKI systems provide mechanisms — Certificate Revocation Lists (CRLs) or the Online Certificate Status Protocol (OCSP) — for communicating that a previously issued certificate should no longer be trusted, though as noted in the OPC UA security material, the practical effectiveness of revocation depends on relying parties actively checking revocation status rather than relying solely on cached trust information.
- **Why OT Needs Its Own PKI Considerations**: While the cryptographic fundamentals of PKI are identical between IT and OT contexts, OT environments introduce distinct practical constraints — device connectivity limitations, extended equipment lifecycles, and availability-first operational priorities — that necessitate OT-specific PKI architecture decisions rather than a direct, unmodified transplant of enterprise IT PKI practices.

### Distinctive OT PKI Challenges

**Key Points**

- **Intermittent or Limited Connectivity for Revocation Checking**: Many OT devices, particularly RTUs and field instruments in geographically remote locations as discussed in the remote site architecture material, may have limited or intermittent network connectivity, making real-time CRL or OCSP revocation checking impractical — this often necessitates alternative approaches, such as longer certificate validity periods combined with more conservative trust assumptions, or scheduled, batched revocation status updates during planned connectivity windows.
- **Extended Device Lifecycles Versus Certificate Validity Periods**: Given the multi-decade service life common to ICS field devices and controllers discussed throughout this curriculum, OT PKI design must reconcile certificate validity periods (typically measured in months to a few years, per general cryptographic best practice) with device deployment periods that may span 15-20+ years, necessitating robust, sustained certificate renewal processes rather than a "set and forget" issuance model.
- **Constrained Device Computational Resources**: Some OT field devices, particularly older or lower-power hardware, may have limited processing capability for cryptographic operations, which can constrain the practical key sizes and algorithms usable for that device's certificate, requiring PKI architecture to accommodate a potentially heterogeneous mix of cryptographic capability across the device fleet rather than assuming uniform modern cryptographic support.
- **Availability-First Operational Priority Affecting Certificate Expiration Handling**: Given OT's general prioritization of availability discussed in the foundational material on OT security priorities, an expired certificate causing a control system communication failure represents a potentially more operationally severe consequence than an equivalent failure in an IT context, making proactive certificate expiration monitoring and renewal scheduling a particularly high-priority operational practice in OT PKI management.
- **Offline or Air-Gapped Environment Considerations**: Some OT environments, particularly those maintaining strict air-gap or near-air-gap isolation (as discussed in the IT/OT convergence material), may require PKI architectures that can function with limited or no connectivity to a centralized CA, necessitating offline certificate issuance and distribution procedures distinct from the typically always-connected enterprise PKI model.

```mermaid
graph TD
    RootCA[Root CA: Offline, Highly Protected] --> IntermediateCA[Intermediate CA: OT-Specific Issuance]
    IntermediateCA --> RA[Registration Authority: Device Identity Verification]
    RA --> DeviceCert[End-Entity Certificates: PLCs, IEDs, Field Devices]
    DeviceCert --> Revocation[Revocation: CRL or OCSP]
    Revocation -.->|Intermittent Connectivity Constraint| BatchUpdate[Scheduled Batch Revocation Updates]
```

### PKI Deployment Models for OT

**Key Points**

- **Enterprise-Extended PKI**: Some organizations extend their existing enterprise IT PKI infrastructure to cover OT devices, leveraging existing organizational investment and expertise in CA operation, though this approach requires careful attention to network segmentation (ensuring OT devices do not require direct, unbrokered connectivity to an IT-hosted CA in a way that would violate the IDMZ brokering principles discussed elsewhere in this curriculum) and to the OT-specific constraints noted above.
- **Dedicated OT PKI**: Other organizations establish a separate, dedicated PKI infrastructure specifically for OT devices, potentially hosted within the OT network itself or the industrial DMZ, providing greater architectural independence from IT infrastructure and potentially better alignment with OT-specific operational and connectivity constraints, at the cost of additional infrastructure and expertise investment distinct from existing enterprise PKI capability.
- **Vendor-Managed PKI**: Some OT equipment vendors offer PKI services as part of their platform offering, managing certificate issuance and lifecycle for their specific devices — this can reduce the organization's own PKI management burden but introduces a dependency on the vendor's PKI practices and potentially complicates certificate management in multi-vendor environments where different vendors' PKI approaches must coexist.
- **Global Discovery Server Integration**: As discussed in the OPC UA security material, OPC UA's Global Discovery Server capability provides a protocol-specific mechanism for centralizing certificate management tasks, representing one example of how PKI functions can be integrated with specific OT protocol ecosystems rather than existing purely as generic, protocol-independent infrastructure.

### Practical Implementation Considerations

**Key Points**

- **Root CA Protection**: Consistent with general PKI best practice, the root CA's private key represents the foundation of trust for the entire PKI hierarchy and should be protected with the highest level of security available — typically kept offline, in a hardware security module (HSM), and used only for the infrequent operation of issuing or renewing intermediate CA certificates.
- **Establishing Device Provisioning Procedures**: A clear, documented procedure for provisioning new OT devices with their initial certificates — whether during manufacturing, during commissioning, or through a field provisioning process — reduces the risk of ad hoc, inconsistent certificate issuance practices that could undermine the overall PKI's integrity.
- **Certificate Inventory and Expiration Tracking**: Given the operational severity of unexpected certificate expiration in availability-prioritized OT environments, maintaining a comprehensive inventory of all issued OT certificates and their expiration dates, with proactive renewal alerting well in advance of expiration, is a particularly important operational practice.
- **Coordinating PKI Changes with Change Management Processes**: Because certificate issuance, renewal, or revocation can affect device communication and, in some architectures, control system functionality, PKI-related changes should be coordinated with the same change management and maintenance window scheduling practices applied to other OT system modifications discussed throughout this curriculum.
- **Planning for Cryptographic Algorithm Transition**: Given the extended device lifecycles characteristic of OT, PKI architecture should anticipate the eventual need to transition to updated cryptographic algorithms as older ones are deprecated over time, a planning consideration distinct from, though related to, the general OT equipment lifecycle management challenges discussed throughout this curriculum. [Inference: specific algorithm deprecation timelines are governed by evolving cryptographic standards guidance and should be tracked against current recommendations from relevant standards bodies rather than treated as a fixed, one-time consideration.]

### Conclusion

Public Key Infrastructure provides the foundational trust and identity verification capability underlying the certificate-based security models discussed throughout this curriculum's protocol and cryptography material, from OPC UA's application instance certificates to TLS-secured VPN connections. However, effectively deploying PKI in OT environments requires adapting standard enterprise PKI practices to account for OT's distinctive constraints — intermittent device connectivity complicating real-time revocation checking, extended equipment lifecycles spanning far longer than typical certificate validity periods, constrained device computational resources, and the operational severity of availability disruption from certificate-related failures. Organizations pursuing OT PKI deployment, whether through enterprise-extended, dedicated, or vendor-managed models, benefit from treating certificate lifecycle management as an ongoing operational discipline requiring proactive monitoring and planning, rather than a one-time technical implementation exercise.

**Related Topics**

- Hardware Security Module (HSM) usage for OT root CA key protection
- Certificate provisioning procedures during OT device manufacturing and commissioning
- Vendor-managed PKI considerations in multi-vendor OT environments
- Cryptographic algorithm deprecation and transition planning for long-lifecycle OT devices
- OPC UA Global Discovery Server as protocol-specific PKI integration
- Offline and air-gapped certificate issuance procedures for isolated OT environments