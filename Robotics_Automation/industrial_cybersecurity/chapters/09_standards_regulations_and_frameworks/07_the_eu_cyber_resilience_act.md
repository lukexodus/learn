## The EU Cyber Resilience Act


### Overview

The Cyber Resilience Act (CRA), formally Regulation (EU) 2024/2847, is the European Union's first horizontal, mandatory cybersecurity regulation governing **products with digital elements** placed on the EU market. Where NIS2 regulates *organizations* operating critical infrastructure and services, and NERC CIP/IEC 62443 address *operational environments*, the CRA regulates the **products themselves** — hardware and software, including components intended for integration into other products — at the point of manufacture and throughout their lifecycle. Critically, unlike NIS2 (a Directive requiring national transposition), the CRA is a **Regulation**, meaning it applies directly and uniformly across all EU Member States without local implementing legislation.

Adopted in October 2024, the CRA uses a phased enforcement approach spanning from 2025 to 2027, filling a gap where previously most connected products had no mandatory cybersecurity baseline. [presencis](https://cdn.presencis.com/regulations/cra/timeline/)

### Rationale and Position in the EU Framework Landscape

**Key Points**

- The CRA's overarching goals are to enhance the cybersecurity of digital products, protect consumers and businesses against risks posed by inadequate cybersecurity measures, encourage manufacturers to integrate security by design across the product lifecycle, and complement existing regulations such as NIS2 and DORA. [mondaq](https://www.mondaq.com/security/1556696/the-eu-cyber-resilience-act)
- Addresses a longstanding gap: prior to the CRA, connected/IoT products could be sold in the EU with no baseline cybersecurity requirement, unlike safety requirements long mandated under CE marking for other product categories
- Functions as a **product-security complement** to NIS2's organizational risk-management obligations — an OT asset owner subject to NIS2 will increasingly depend on CRA-compliant products (PLCs, HMIs, industrial gateways, firmware) from their vendors to satisfy their own supply-chain risk obligations under NIS2 Article 21

### Implementation Timeline

```mermaid
flowchart TD
    A["10 Dec 2024 (svg_diagram)<br/>Entry into force"]
    B["11 Jun 2026<br/>Conformity assessment body<br/>notification framework applies"]
    C["11 Sep 2026<br/>Vulnerability & incident<br/>reporting obligations apply"]
    D["11 Dec 2027<br/>Full application —<br/>all obligations enforceable"]

    A --> B --> C --> D
```

Three critical milestones define 2026 and 2027: on June 11, 2026, the framework for notification of conformity assessment bodies takes effect, requiring EU member states to designate the notifying authorities responsible for assessing and designating the bodies that will evaluate product compliance; on September 11, 2026, the obligation for manufacturers to report actively exploited vulnerabilities and severe security incidents takes effect via ENISA's Single Reporting Platform; and on December 11, 2027, the main obligations, including full conformity assessment requirements, apply, after which non-compliant products cannot be placed on the EU market. Notably, the September 2026 reporting obligation applies to all in-scope products already on the EU market at that date — not merely new product launches, which is a frequent point of confusion for manufacturers assuming reporting obligations only affect future releases. [algeriatech](https://algeriatech.news/eu-cyber-resilience-act-cra-product-security-2026/)[algeriatech](https://algeriatech.news/eu-cyber-resilience-act-cra-product-security-2026/)

### Scope: What Counts as a "Product with Digital Elements"

The regulation applies to hardware and software products with a digital element, including IoT devices, operating systems, firmware, desktop applications, mobile apps, and components sold for integration into other products. Only a few categories are excluded — medical devices, vehicles, aviation, and products already covered by existing sectoral cybersecurity rules. [presencis](https://cdn.presencis.com/regulations/cra/timeline/)[presencis](https://cdn.presencis.com/regulations/cra/timeline/)

For OT/industrial contexts specifically, this scope directly captures: PLCs, industrial gateways and protocol converters, HMI software, industrial routers/switches with embedded firmware, engineering workstation software, and industrial IoT sensors/edge devices sold into the EU market.

### Product Risk Categories

The CRA applies a tiered conformity assessment burden based on product criticality:

| Category | Examples | Assessment Requirement |
| --- | --- | --- |
| Default (non-critical) | Most general-purpose hardware/software | Self-assessment against Annex I |
| Important Class I | Password managers, network management software, industrial automation/control software | Self-assessment or third-party, depending on standard harmonization |
| Important Class II | Firewalls, intrusion detection systems, tamper-resistant microprocessors | Mandatory third-party conformity assessment |
| Critical | Hardware security modules, smart meter gateways, secure elements, and smartcards | Mandatory third-party evaluation by notified bodies, most stringent |

[Inference] Industrial control system components such as PLC firmware and SCADA software are likely to fall predominantly into the "Important" categories given their function in managing critical processes, though exact classification depends on delegated acts and harmonized standards still being finalized as of 2026.

### Essential Cybersecurity Requirements (Annex I)

Products must be designed with security by default: no known exploitable vulnerabilities at delivery, secure default configurations, protection of stored and transmitted data, and the ability to receive security updates. [presencis](https://cdn.presencis.com/regulations/cra/timeline/)

Additional Annex I obligations include:

- Minimizing attack surface and negative impact of incidents
- Providing security updates for a defined **support period** communicated to users, addressing vulnerabilities without degradation of intended functionality
- Ensuring protection against unauthorized access via appropriate control mechanisms (authentication, identity/access management)
- Recording and monitoring relevant internal activity (logging), with user ability to review/export logs
- Providing a **Software Bill of Materials (SBOM)** in a commonly used, machine-readable format, at least covering top-level dependencies

### Manufacturer Obligations Across the Product Lifecycle

```mermaid
flowchart TB
    DESIGN["Planning & Design (svg_diagram)<br/>Security-by-design, risk assessment"]
    DEV["Development<br/>Secure coding, SBOM generation"]
    CONFORM["Conformity Assessment<br/>Self or third-party, per risk class"]
    MARKET["Placing on Market<br/>CE marking, Declaration of Conformity"]
    MAINTAIN["Post-Market<br/>Vulnerability handling, security updates"]
    REPORT["Ongoing Reporting<br/>ENISA notification of exploited vulns/incidents"]

    DESIGN --> DEV --> CONFORM --> MARKET --> MAINTAIN --> REPORT
    REPORT -.feeds back.-> MAINTAIN
```

**Key Points**

- Manufacturers must perform a **cybersecurity risk assessment** during planning and design, documented and kept up to date across the product's expected lifetime or support period
- **Vulnerability handling** obligations include establishing a coordinated vulnerability disclosure policy, providing a contact point, and addressing vulnerabilities through security updates "without delay"
- **CE marking** for cybersecurity becomes mandatory upon full application (11 December 2027), indicating conformity with CRA Annex I requirements — analogous to existing CE marking for product safety, but specific to cybersecurity
- Importers and distributors bear due-diligence obligations to verify manufacturer conformity before making products available on the EU market, extending compliance responsibility along the supply chain

### Reporting Obligations (Article 14)

From 11 September 2026, manufacturers must notify:

- **Actively exploited vulnerabilities** — within 24 hours of becoming aware (early warning), followed by more detailed notifications
- **Severe incidents** having an impact on the security of the product with digital elements — similarly tight windows

Reporting is submitted via **ENISA's Single Reporting Platform**, echoing (and intended to interoperate with) the incident-reporting infrastructure being stood up under NIS2, though the CRA's reporting channel and triggers are legally distinct from NIS2's organizational incident reporting.

### Relevance to OT/ICS Vendors and Integrators

**Example**

For an industrial automation vendor selling PLCs and SCADA software into the EU market, practical CRA compliance activities include:

- Generating and maintaining an SBOM for firmware and control software, tracking third-party/open-source components (a common source of undisclosed vulnerabilities in legacy ICS software)
- Establishing a security update mechanism for firmware — historically a weak point in OT, where field devices often ran unpatched for years; the CRA effectively mandates a formal update/support lifecycle commitment
- Implementing a vulnerability disclosure program and coordinated response process aligned with ENISA reporting timelines
- Reassessing default configurations shipped with industrial devices (a long-standing OT security criticism — many ICS devices historically shipped with default/hardcoded credentials or no authentication, which Annex I's "secure by default" requirement directly targets)

[Inference] Because much industrial control system software is developed by a relatively small number of automation vendors (e.g., Siemens, Schneider Electric, Rockwell, ABB) serving global markets, the CRA's EU-market requirements are likely to influence global baseline product security practices for these vendors' product lines, similar to how GDPR influenced global data-protection practices beyond the EU.

### Relationship to Other EU Instruments

| Instrument | Regulatory Object | Type |
| --- | --- | --- |
| CRA | Products with digital elements | Regulation (direct effect) |
| NIS2 | Organizations operating critical services | Directive (national transposition) |
| DORA | Financial-sector operational resilience | Regulation (direct effect) |
| Radio Equipment Directive (RED) Delegated Act | Wireless-enabled products (subset overlap with CRA) | Directive |

The CRA and NIS2 are explicitly designed to be complementary: an NIS2-regulated OT asset owner's supply-chain risk-management obligations are substantially easier to satisfy once their vendors are independently CRA-compliant, since CRA compliance provides externally verifiable assurance about the security posture of purchased products rather than requiring the asset owner to independently audit every vendor.

### Conclusion

The Cyber Resilience Act closes a structural gap in EU cybersecurity regulation by placing enforceable, product-level security obligations directly on manufacturers, importers, and distributors of digital products — a category that includes the bulk of industrial control system hardware and software. With reporting obligations activating September 2026 and full conformity requirements applying December 2027, OT vendors and integrators face a compressed compliance runway that intersects directly with existing security-by-design practices from IEC 62443-4-1 and 4-2. For OT asset owners, the CRA's practical significance lies in shifting greater default-security assurance upstream to vendors, complementing (rather than replacing) their own NIS2 and IEC 62443-driven risk-management programs.

**Related Topics**

- IEC 62443-4-1/4-2 Secure Product Development Lifecycle Requirements
- Software Bill of Materials (SBOM) Standards and Formats (SPDX, CycloneDX)
- CRA Conformity Assessment Categories for Industrial Automation Products
- ENISA Single Reporting Platform Architecture
- Coordinated Vulnerability Disclosure Programs for ICS Vendors
- CRA and NIS2 Supply-Chain Risk Management Interplay
- CE Marking for Cybersecurity vs. Traditional Product Safety CE Marking