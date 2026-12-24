## Third Party and Vendor Risk Assessment


### Overview

Third-party and vendor risk assessment in OT contexts is the structured process of identifying, evaluating, and managing cybersecurity risk introduced by external organizations — system integrators, equipment manufacturers, maintenance contractors, and managed service providers — that have access to, supply components for, or otherwise influence the security posture of an industrial environment. Given that OT compromises frequently trace back to third-party access paths (vendor remote connections, compromised integrator credentials, or supply-chain-embedded malware) rather than direct external attack, vendor risk management has become a central rather than peripheral element of mature OT security programs.

### Why Third-Party Risk Is Disproportionately Significant in OT

**Key Points**

- Service providers and integrators frequently require **privileged access** — remote connectivity into control networks, physical access to control rooms, and administrative credentials on engineering workstations — that often exceeds the access level of the asset owner's own internal IT security staff
- The long OT asset lifespan (15–25+ years) means a facility may accumulate relationships with dozens of vendors and integrators over decades, many predating current vendor risk management practices and lacking documented security agreements
- Supply-chain compromise (malicious or vulnerable firmware, compromised software updates, tainted hardware) can affect every deployment of a given product across multiple asset owners simultaneously, making vendor-level risk assessment a force-multiplying control point compared to asset-owner-level mitigation alone
- Regulatory frameworks increasingly mandate formal supply-chain risk management — NERC CIP-013, NIS2's supply-chain security provisions, and the EU Cyber Resilience Act's manufacturer obligations all reflect converging recognition that vendor risk cannot be treated as out of scope for the asset owner's own security program

```mermaid
flowchart TD
    VENDOR["Third-Party / Vendor (svg_diagram)"]
    ACCESS["Privileged Remote/<br/>Physical Access"]
    SUPPLY["Supplied Products,<br/>Firmware, Software"]
    INTEGRATION["Integration &<br/>Maintenance Services"]

    VENDOR --> ACCESS
    VENDOR --> SUPPLY
    VENDOR --> INTEGRATION
    ACCESS --> RISK["Asset Owner<br/>Risk Exposure"]
    SUPPLY --> RISK
    INTEGRATION --> RISK
```

### Categories of Third-Party Relationships in OT

| Category | Examples | Primary Risk Vector |
| --- | --- | --- |
| Product Suppliers | PLC/HMI/network equipment vendors | Firmware/software vulnerabilities, supply-chain tampering |
| System Integrators | Engineering firms performing commissioning | Privileged access during deployment, secure design practices |
| Maintenance Service Providers | Contracted technicians, OEM field service | Ongoing remote/physical access, removable media use |
| Managed Security/Monitoring Providers | Third-party SOC monitoring OT networks | Broad visibility into environment, credential/data handling |
| Cloud/SaaS Providers | Cloud-hosted historians, predictive maintenance platforms | Data exposure, availability dependency on external provider |

### The Vendor Risk Assessment Lifecycle

```mermaid
flowchart TD
    S1["1. Pre-Engagement (svg_diagram)<br/>Due Diligence"]
    S2["2. Contractual<br/>Security Requirements"]
    S3["3. Onboarding &<br/>Access Provisioning"]
    S4["4. Ongoing Monitoring<br/>& Periodic Reassessment"]
    S5["5. Incident Coordination"]
    S6["6. Offboarding &<br/>Access Revocation"]

    S1 --> S2 --> S3 --> S4 --> S5
    S4 --> S6
    S5 --> S6
```

#### 1. Pre-Engagement Due Diligence

Before contracting with a vendor or integrator, asset owners assess the prospective third party's security posture:

- Requesting evidence of relevant IEC 62443 conformance (62443-4-1 for product suppliers' secure development process; 62443-2-4 for system integrators' service delivery practices)
- Reviewing the vendor's own vulnerability disclosure and incident history where available
- Assessing financial stability and business continuity (a vendor's own insolvency or major disruption can itself become an asset-owner risk if critical maintenance support becomes unavailable)

#### 2. Contractual Security Requirements

**Key Points**

- Embedding specific, verifiable security obligations into procurement contracts and service level agreements — rather than relying on generic "vendor will maintain reasonable security" language that provides no enforceable basis for remediation if standards are not met
- Common contractual elements include: mandatory adherence to defined remote access procedures (jump hosts, MFA, time-bounded sessions), malware-free media requirements, patch verification/testing obligations before deployment, incident notification timelines, and right-to-audit clauses
- For product suppliers specifically, contracts increasingly specify minimum required SL-Capability ratings (per IEC 62443-4-2) for supplied components and mandatory vulnerability disclosure/patch delivery commitments

#### 3. Onboarding and Access Provisioning

- Implementing the technical controls (per IEC 62443-2-4 remote access requirements) before granting any vendor connectivity: routing through monitored intermediate systems, enforcing multi-factor authentication, and provisioning access scoped to the minimum necessary systems for the specific engagement
- Documenting the access grant itself — which vendor personnel, what systems, what access level, and for what duration — as part of the asset owner's own access control and audit trail

#### 4. Ongoing Monitoring and Periodic Reassessment

- Continuously monitoring vendor remote access sessions (session recording, anomaly detection on vendor account activity) rather than treating the initial onboarding review as a one-time gate
- Periodically reassessing vendor security posture — particularly following any security incident affecting the vendor, a significant change in the vendor's own IT environment, or contract renewal — since a vendor's risk profile is not static over a multi-year relationship

#### 5. Incident Coordination

- Establishing clear, pre-agreed communication channels and responsibilities for security events discovered during vendor engagements or originating from vendor systems, avoiding ambiguity about escalation responsibility during an actual incident
- IEC 62443-2-4's event/incident management requirements directly inform this element, requiring vendors to have documented procedures for coordinating with the asset owner's own incident response process

#### 6. Offboarding and Access Revocation

- Formal, verified revocation of all remote access credentials, physical access badges, and any standing accounts upon contract termination or project completion — a frequently overlooked step that leaves "orphaned" vendor access as a latent risk long after the engagement has formally ended

### Risk Assessment Criteria for Vendor Classification

**Example**

A practical tiering approach for prioritizing vendor risk assessment depth:

| Tier | Criteria | Assessment Depth |
| --- | --- | --- |
| Tier 1 — Critical | Ongoing privileged remote access to safety/BPCS zones; supplies core control system components | Full due diligence, contractual SLAs, continuous monitoring, annual reassessment |
| Tier 2 — Significant | Periodic on-site maintenance access; supplies non-critical components | Standard due diligence, contractual baseline requirements, periodic reassessment |
| Tier 3 — Limited | No direct system access; supplies commodity hardware with no network connectivity | Lightweight due diligence, standard procurement terms |

### Supply Chain Risk: Beyond Access, Into the Product Itself

**Key Points**

- Vendor risk assessment must extend beyond *access-based* risk (what a vendor's personnel can do) to *product-based* risk (what vulnerabilities or malicious content the vendor's supplied hardware/firmware/software might itself introduce)
- Software Bill of Materials (SBOM) review — increasingly available as a deliverable given EU Cyber Resilience Act requirements on manufacturers — allows asset owners to assess whether a supplied product depends on components with known vulnerabilities, even where the vendor's own code is sound
- Firmware/software integrity verification (digital signatures, hash validation) upon receipt and before deployment helps detect tampering introduced anywhere in the supply chain between manufacture and installation

### Relationship to Standards and Regulatory Frameworks

- **IEC 62443-2-4:** provides the direct technical/organizational capability requirements asset owners should verify service providers meet — remote access controls, configuration management, malware protection, and incident coordination
- **IEC 62443-2-1:** requires the asset owner's own CSMS to include supply chain and third-party risk management as an element of its risk-addressing measures, making vendor risk assessment a mandatory, not optional, CSMS component
- **NERC CIP-013:** legally mandates documented supply chain cyber security risk management plans for BES Cyber Systems, covering vendor remote access, software integrity verification, and vendor risk assessment during procurement — directly codifying much of the lifecycle described above as a regulatory requirement for the electric sector
- **NIS2:** Article 21's risk-management measures explicitly include supply chain security covering relationships with direct suppliers and service providers, extending vendor risk obligations across NIS2-regulated critical sectors broadly
- **EU Cyber Resilience Act:** by placing direct obligations on manufacturers (vulnerability handling, SBOM provision, security update commitments), the CRA effectively raises the baseline security assurance asset owners can expect from product suppliers, reducing (though not eliminating) the verification burden asset owners must independently perform

### Common Pitfalls

- Treating vendor risk assessment as a one-time procurement gate rather than an ongoing lifecycle activity — a vendor's risk profile, and the asset owner's actual exposure through that relationship, evolves over the engagement's duration
- Granting standing, always-on remote access to vendors for convenience, rather than time-bounded, on-demand access tied to specific authorized maintenance activities
- Failing to formally revoke vendor access upon contract termination, leaving orphaned credentials as latent risk
- Focusing exclusively on access-based risk while neglecting product/supply-chain risk — a vendor with excellent access-control practices can still supply a product with embedded vulnerabilities or compromised firmware
- Applying uniform, maximal due diligence to every vendor regardless of actual risk tier, consuming disproportionate resources on low-risk relationships while under-resourcing scrutiny of the highest-access, highest-criticality vendors

### Conclusion

Third-party and vendor risk assessment addresses one of the most consequential and historically underappreciated risk vectors in OT security — the privileged access and product supply relationships that vendors, integrators, and service providers maintain with critical industrial environments. A mature program treats vendor risk management as a continuous lifecycle spanning pre-engagement due diligence through contractual requirements, controlled onboarding, ongoing monitoring, coordinated incident response, and verified offboarding, grounded in the technical capability requirements of IEC 62443-2-4 and increasingly reinforced by regulatory mandates such as NERC CIP-013 and NIS2 that make supply-chain risk management a legal obligation rather than a discretionary best practice.

**Related Topics**

- IEC 62443-2-4 Service Provider Security Requirements in Depth
- NERC CIP-013 Supply Chain Risk Management Plan Requirements
- Remote Access Architecture Patterns for Vendor Connectivity (Jump Hosts, PAM)
- Software Bill of Materials (SBOM) Review in Vendor Risk Assessment
- EU Cyber Resilience Act Manufacturer Obligations and Downstream Asset Owner Benefit
- Contractual Security Requirements and Right-to-Audit Clauses for OT Vendors
- Vendor Access Offboarding and Orphaned Credential Risk