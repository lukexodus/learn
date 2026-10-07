## Security Levels, Maturity Levels, and Security Protection Ratings

### Overview

The IEC 62443 series employs three conceptually distinct but frequently confused rating systems: **Security Levels (SL)**, which measure the technical protection strength of a system or component against a given class of attacker; **Maturity Levels (ML)**, which measure the process rigor of an organization's secure development practices; and derivative or complementary rating concepts sometimes referred to as **security protection ratings**, which capture how SL is qualified across different contexts (target, capability, achieved) and, in some vendor/industry usage, additional labeling schemes built atop the base SL framework. Understanding the distinctions among these is essential to correctly interpreting IEC 62443 conformance claims, since a component, system, and vendor organization can each carry a different — and non-interchangeable — type of rating.

### Why Three Distinct Rating Systems Exist

**Key Points**

- **Security Level (SL)** answers: *"How strong is the technical protection?"* — applied to systems, zones, conduits, and components
- **Maturity Level (ML)** answers: *"How rigorous and consistent is the process that produced this?"* — applied specifically to a vendor's secure development lifecycle under IEC 62443-4-1
- These measure fundamentally different things: a product can be built by an organization with a highly mature (ML 4) development process yet still be assigned a modest SL-Capability rating, because the product was intentionally designed for a lower-threat-tier use case; conversely, a product could theoretically claim a high SL-C rating despite being produced by a less mature organization, though such a claim would typically carry lower confidence absent independent verification
- This separation is intentional: it allows the standard to independently assess "was this built well" (process/ML) versus "how strong is what was built" (technical outcome/SL)

```mermaid
flowchart TD
    ML["Maturity Level (svg_diagram)<br/>(How rigorous is the process?)<br/>IEC 62443-4-1"]
    SL["Security Level<br/>(How strong is the protection?)<br/>IEC 62443-3-2/3-3/4-2"]

    ML -.increases confidence in.-> SL
    ML -.-.->|does not directly determine| SL
```

### Security Levels (SL) in Depth

The base SL framework defines four tiers reflecting the sophistication, resources, and motivation of the threat actor a system or component is designed to resist:

| SL | Threat Characterization |
| --- | --- |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation, simple means, low resources, generic skills, low motivation |
| SL 3 | Intentional violation, sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation, sophisticated means, extended resources, IACS-specific skills, high motivation |

#### The Three SL Qualifiers

The standard distinguishes three ways an SL value can be qualified, each answering a different question about the same underlying four-tier scale:

```mermaid
flowchart LR
    SLT["SL-Target (svg_diagram)<br/>What level is REQUIRED,<br/>per risk assessment"]
    SLC["SL-Capability<br/>What level a component/system<br/>CAN provide when configured correctly"]
    SLA["SL-Achieved<br/>What level is ACTUALLY<br/>realized in the deployed context"]

    SLT -->|drives selection of| SLC
    SLC -->|combined with architecture yields| SLA
    SLA -.compared against.-> SLT
```

- **SL-Target (SL-T):** determined through the IEC 62443-3-2 risk assessment process for a given zone or conduit — this is the *requirement*, derived from consequence and threat analysis, not an inherent property of any product
- **SL-Capability (SL-C):** the level a component or system is capable of achieving under proper configuration, absent additional compensating measures — this is what a vendor claims (ideally verified via IEC 62443-4-2 certification) and represents an inherent, portable property of the product itself
- **SL-Achieved (SL-A):** the level actually realized once a component/system is deployed in its real operational context, accounting for actual configuration, surrounding architecture, and any compensating controls — this is the only one of the three that reflects real-world deployed protection, and it is the value that should be compared against SL-Target to determine whether a zone meets its risk-driven requirement

**Example**

A zone with SL-Target = 3 containing a PLC rated SL-Capability = 2:

- The gap between SL-T (3) and the PLC's native SL-C (2) must be closed through system-level compensating controls (per IEC 62443-3-3) — additional network segmentation, monitoring, or access restriction
- If those compensating controls are properly implemented and verified, the zone's SL-Achieved can reach 3 despite no single component natively rated above SL-C 2
- If compensating controls are absent or improperly implemented, SL-Achieved remains at or near 2, falling short of the SL-Target and leaving residual risk above the asset owner's accepted tolerance

### Maturity Levels (ML) in Depth

Maturity Levels, defined specifically within IEC 62443-4-1, assess how consistently and rigorously a product supplier's organization executes its secure development lifecycle practices — independent of any specific product's technical rating:

| ML | Characterization |
| --- | --- |
| ML 1 — Initial | Practices are performed but typically ad hoc, informal, and undocumented; success depends heavily on individual expertise rather than organizational process |
| ML 2 — Managed | Practices are planned, documented, and consistently performed according to defined policy |
| ML 3 — Defined | Practices are further standardized organization-wide, with defined processes tailored appropriately per project rather than varying arbitrarily |
| ML 4 — Improving | Practices include continuous improvement driven by quantitative process metrics and feedback loops |

**Key Points**

- ML applies to the **organization's development process** as a whole (or a defined scope within it), not to any individual product — a vendor's ML rating is typically assessed once and applies across the products developed under that certified process
- Higher ML provides increased **confidence** that a vendor's claimed SL-Capability ratings for its products are accurate and will remain consistent across product versions and future releases, but ML itself does not numerically translate into or guarantee any specific SL-C value
- [Inference] In procurement contexts, asset owners increasingly request both ratings together — a vendor's ML (process trustworthiness) alongside a specific product's SL-C (technical capability) — since neither alone gives a complete picture of risk: a high-ML vendor might still offer entry-level products with modest SL-C intentionally suited to lower-risk deployments, while a low-ML vendor's high SL-C claim carries more uncertainty absent independent verification.

### Comparing SL and ML Side by Side

| Dimension | Security Level (SL) | Maturity Level (ML) |
| --- | --- | --- |
| Governing standard | 62443-3-2 (assessment), 62443-3-3 (system), 62443-4-2 (component) | 62443-4-1 |
| What it measures | Technical protection strength | Development process rigor |
| Applies to | Zones, conduits, systems, components | Product supplier's development organization |
| Scale | 4 tiers (SL 1–4) | 4 tiers (ML 1–4) |
| Qualifiers | Target / Capability / Achieved | None — single assessed value per scope |
| Changes with | Deployment context, architecture, configuration | Organizational process improvement over time |

### "Security Protection Ratings" — Contextualizing the Term

The term "security protection rating" is not a single formally defined IEC 62443 artifact distinct from SL — rather, it is commonly used descriptively to refer to the overall qualified SL picture (Target/Capability/Achieved together) presented for a system, zone, or component, or, in some vendor and industry usage, to third-party certification labels (such as those issued by ISASecure) that summarize a product's or system's verified conformance status at a glance.

**Key Points**

- When an asset owner, integrator, or auditor refers to a component's or system's "security rating" in an IEC 62443 context, this typically means its SL-Capability or SL-Achieved value, qualified by which FRs and REs were assessed and at what confidence level (self-attested vs. independently certified)
- Third-party certification marks (e.g., ISASecure's certification levels) function as a practical, externally verifiable proxy for both a component's SL-C (via 4-2 certification) and, where applicable, the supplier's ML (via 4-1 certification) — giving procurement teams a single reference point rather than requiring them to independently verify vendor claims
- [Inference] Because "security protection rating" is not itself a term with a single fixed definition across all IEC 62443 parts, practitioners should clarify with any given source (vendor datasheet, auditor report, certification body) exactly which underlying SL qualifier or certification scheme a stated "rating" refers to, to avoid conflating, for example, a self-attested SL-C claim with an independently certified one.

### Practical Application: Reading a Component Datasheet

**Example**

A hypothetical industrial gateway datasheet might present:

| Field | Value | Interpretation |
| --- | --- | --- |
| SL-C (Capability) | 3 | Vendor's claimed technical capability, per 62443-4-2 |
| Certification | ISASecure CSA Level 2 | Independent verification of the SL-C claim and underlying testing |
| Vendor ML | ML 3 (Defined) | Vendor's development organization independently assessed under 62443-4-1 |
| Deployment guidance | "Assumes network segmentation per 62443-3-2 zone model" | Clarifies assumptions required to actually realize SL-Achieved matching SL-C in the field |

An asset owner evaluating this component for a zone with SL-Target = 3 can reasonably expect the component to help achieve that target — but final SL-Achieved still depends on whether the deployment follows the vendor's stated architectural assumptions (network segmentation, correct configuration) rather than resting on the SL-C or ML ratings alone.

### Common Misinterpretation Pitfalls

- Treating a vendor's **ML rating as equivalent to or predictive of SL-C** — the two are independent axes; a high-ML vendor can offer products across a range of SL-C tiers depending on target market and product positioning
- Treating **SL-Capability as equivalent to SL-Achieved** — SL-C is a component's inherent, portable rating; SL-Achieved depends entirely on the actual deployment context and can fall well short of SL-C if the surrounding system architecture is poorly designed
- Assuming SL is a **single absolute score for an entire IACS** rather than a value that applies per zone/conduit — a facility legitimately has different SL-Targets across different zones (e.g., SL 3 for a safety system zone, SL 1 for a non-critical reporting zone), and describing an entire facility with one blanket SL figure discards this necessary granularity

### Conclusion

Security Levels and Maturity Levels within IEC 62443 measure orthogonal dimensions of trustworthiness — SL captures technical protection strength as it applies to specific zones, conduits, systems, and components, while ML captures the process discipline of the organization producing those components. The three-way SL qualification (Target/Capability/Achieved) further refines SL into a risk-driven requirement, an inherent product property, and a realized deployment outcome respectively, and correctly distinguishing among all these ratings — rather than treating "security rating" as a single undifferentiated concept — is essential for accurate procurement decisions, conformance auditing, and honest communication of an IACS's actual security posture.

**Related Topics**

- IEC 62443-3-2 Risk Assessment and SL-Target Derivation
- IEC 62443-4-1 Secure Development Lifecycle and Maturity Level Assessment
- IEC 62443-4-2 Component SL-Capability Requirements
- ISASecure and Third-Party IEC 62443 Certification Schemes
- Compensating Controls and Closing SL-Target to SL-Achieved Gaps
- Zone-Specific vs. Facility-Wide Security Level Misconceptions
- Procurement Criteria Combining Vendor ML and Product SL-C Ratings