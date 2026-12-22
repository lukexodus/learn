## Airworthiness Certification and Supplier Approval


### Definition and Scope

**Airworthiness** is the condition of an aircraft, engine, propeller, or part in which it conforms to its approved design and is in a condition for safe operation. **Airworthiness certification** is the set of regulatory processes by which a civil or military authority determines and attests that a product meets applicable design standards (type or design certification), that each individual product conforms to that design (production certification and airworthiness certificates), and that it continues to do so in service (continuing airworthiness).

**Supplier approval** is the process by which a design holder, production organization, or maintenance organization qualifies, authorizes, and controls the suppliers whose parts, materials, processes, and services feed into an airworthy product. It sits at the intersection of **regulatory compliance** (the authority's requirements on the certificate holder) and **commercial supply chain management** (the contractual and quality obligations imposed on each tier).

Related terms:

- **Type Certificate (TC):** approval of the design of an aircraft, engine, or propeller, issued by the authority after showing compliance with the certification basis.
- **Supplemental Type Certificate (STC):** approval of a major modification to a type-certificated product.
- **Production Certificate (PC)** or **Production Organisation Approval (POA):** approval of an organization's ability to produce products conforming to approved design.
- **Design Organisation Approval (DOA):** EASA approval of an organization's design capability, allowing it to make certain compliance findings.
- **Airworthiness Certificate:** document for an individual aircraft stating that it conforms to type design and is in a condition for safe operation.
- **Certification basis:** the set of airworthiness standards, special conditions, exemptions, and equivalent safety findings applicable to a specific product.
- **Type design:** drawings, specifications, material and process data, airworthiness limitations, and dimensions defining the product configuration.
- **Technical Standard Order (TSO) authorization / European Technical Standard Order (ETSO):** design and production approval for specified articles meeting a minimum performance standard.
- **Parts Manufacturer Approval (PMA):** FAA approval to produce a replacement or modification part for sale.
- **Authorized release certificate:** documentation attesting that an item conforms to approved data and is in a condition for safe operation (EASA Form 1, FAA Form 8130-3).
- **Approved supplier / qualified supplier:** a supplier that the certificate holder has evaluated and approved to provide specified items.
- **Critical part / critical characteristic:** a part whose failure could cause a catastrophic event, or a feature whose variation could affect that failure risk, which receives enhanced controls.
- **Conformity:** the demonstration that a product or part matches the approved design data.

**Key Points**

- Responsibility for airworthiness rests with the **certificate holder** (design and production approval holder), who remains accountable even when work is delegated to suppliers. Delegation of work does not delegate regulatory responsibility.
- Approval attaches to **organizations, products, and parts** at different levels, and the correct instrument depends on the item type and supply path.
- Regulatory frameworks are harmonized in principle but differ in detail across authorities. Bilateral agreements allow mutual acceptance within defined scopes.
- Regulatory citations, thresholds, forms, and procedures change over time. Verify against current rule text and authority guidance before relying on any specific reference.

### Regulatory Landscape

| Authority / Framework | Scope | Representative Instruments |
| --- | --- | --- |
| **FAA (United States)** | Civil design, production, maintenance, and operations | 14 CFR Part 21 (certification procedures for products and articles), Part 25 (transport category), Part 23 (normal category), Part 27 and 29 (rotorcraft), Part 33 (engines), Part 35 (propellers), Part 43 and 145 (maintenance and repair stations) |
| **EASA (European Union)** | Civil design, production, maintenance, continuing airworthiness | Regulation (EU) 2018/1139 (basic regulation), Part 21 (design and production), Part-145 (maintenance organizations), Part-M and Part-CAMO / Part-CAO (continuing airworthiness), Certification Specifications (CS-25, CS-E, and others) |
| **Transport Canada, ANAC (Brazil), CAAC (China), JCAB (Japan), CASA (Australia), DGCA (India), others** | National civil authorities | National regulations, many aligned with FAA or EASA, with bilateral agreements |
| **ICAO** | International standards and recommended practices | Annex 8 (Airworthiness of Aircraft), Annex 6 (Operation), Annex 1 (Personnel licensing) |
| **Military airworthiness authorities** | Military aircraft, engines, and equipment | Examples include the European Defence Agency's European Military Airworthiness Requirements (EMAR), the UK Military Aviation Authority regulatory articles, and U.S. service-level airworthiness authorities using standards such as MIL-HDBK-516 |
| **Space and unmanned systems regulators** | Launch, reentry, and uncrewed aircraft | Separate frameworks that increasingly draw on airworthiness concepts |

**Bilateral agreements.** Bilateral Aviation Safety Agreements (BASA) with Technical Implementation Procedures (TIP) between FAA and EASA, and equivalent agreements with other authorities, allow mutual acceptance of design approvals, production oversight, and maintenance approvals within defined scopes. They reduce duplicate audits but do not eliminate importing-authority validation requirements. Scope varies by agreement and revision.

### Certification Architecture

```mermaid
flowchart TD
    AUTH["Aviation Authority<br/>FAA, EASA, others"] -->|"Certification basis,<br/>oversight"| TCH["Type / Design Certificate Holder<br/>Airframer or Engine OEM"]
    AUTH -->|"Production approval,<br/>oversight"| PAH["Production Approval Holder<br/>PC / POA"]
    AUTH -->|"Maintenance approval"| MRO["Maintenance Organization<br/>Part 145 / Part-145"]
    TCH -->|"Design data,<br/>specifications"| PAH
    PAH -->|"Supplier control:<br/>approval, audits, flowdown"| T1["Tier 1 Suppliers"]
    T1 -->|"Flowdown"| T2["Tier 2 Suppliers"]
    T2 -->|"Flowdown"| T3["Tier 3, special processes,<br/>material producers"]
    TCH -->|"Instructions for<br/>continued airworthiness"| MRO
    TCH -->|"Service bulletins,<br/>airworthiness limitations"| OPR["Operators"]
    AUTH -->|"Airworthiness directives"| OPR
    PAH -->|"Conformity statement,<br/>airworthiness certificate request"| AUTH
    AUTH -->|"Airworthiness certificate<br/>per aircraft"| OPR
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 500" width="100%" role="img" aria-labelledby="t7 d7">
<title id="t7">Certification Lifecycle Stages (svg_diagram)</title>
<desc id="d7">Horizontal lifecycle from design certification through production approval, individual aircraft airworthiness certificate, and continuing airworthiness, with supplier approval running through each stage.</desc>
<rect width="820" height="500" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Certification Lifecycle Stages (svg_diagram)</text>
<rect x="20" y="52" width="170" height="130" rx="6" fill="#e8eaf6" stroke="#3949ab" />
<text x="105" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">1. Design</text>
<text x="105" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Certification basis</text>
<text x="105" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Compliance showing</text>
<text x="105" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Test and analysis</text>
<text x="105" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Type certificate</text>
<line x1="190" y1="117" x2="215" y2="117" stroke="#444" stroke-width="1.5" marker-end="url(#a7)" />
<rect x="217" y="52" width="170" height="130" rx="6" fill="#ffe0b2" stroke="#e65100" />
<text x="302" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">2. Production</text>
<text x="302" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Quality system</text>
<text x="302" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Supplier control</text>
<text x="302" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Conformity inspection</text>
<text x="302" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">PC / POA</text>
<line x1="387" y1="117" x2="412" y2="117" stroke="#444" stroke-width="1.5" marker-end="url(#a7)" />
<rect x="414" y="52" width="170" height="130" rx="6" fill="#c8e6c9" stroke="#2e7d32" />
<text x="499" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">3. Individual Aircraft</text>
<text x="499" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Conformity to type design</text>
<text x="499" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Ground and flight tests</text>
<text x="499" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Export or standard</text>
<text x="499" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">airworthiness certificate</text>
<line x1="584" y1="117" x2="609" y2="117" stroke="#444" stroke-width="1.5" marker-end="url(#a7)" />
<rect x="611" y="52" width="190" height="130" rx="6" fill="#f3e5f5" stroke="#8e24aa" />
<text x="706" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">4. Continuing Airworthiness</text>
<text x="706" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Maintenance program</text>
<text x="706" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Airworthiness directives</text>
<text x="706" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Repairs and modifications</text>
<text x="706" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Parts approvals</text>
<rect x="20" y="220" width="781" height="150" rx="6" fill="#fff9c4" stroke="#f9a825" />
<text x="410" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Supplier Approval Layer (runs through all stages)</text>
<text x="410" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Supplier survey and selection | Quality system certification (AS9100) | Special process accreditation (Nadcap)</text>
<text x="410" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">First Article Inspection (AS9102) | Production part approval (AS9145) | Source and process change control</text>
<text x="410" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Flowdown of regulatory and customer requirements | Surveillance, audits, scorecards</text>
<text x="410" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Release documentation and traceability | Nonconformance and escape management</text>
<text x="410" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Counterfeit and unapproved parts prevention</text>
<line x1="105" y1="182" x2="105" y2="218" stroke="#444" stroke-width="1.5" marker-end="url(#a7)" />
<line x1="302" y1="182" x2="302" y2="218" stroke="#444" stroke-width="1.5" marker-end="url(#a7)" />
<line x1="499" y1="182" x2="499" y2="218" stroke="#444" stroke-width="1.5" marker-end="url(#a7)" />
<line x1="706" y1="182" x2="706" y2="218" stroke="#444" stroke-width="1.5" marker-end="url(#a7)" />
<rect x="20" y="395" width="781" height="80" rx="6" fill="#eceff1" stroke="#546e7a" />
<text x="410" y="419" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Regulator Oversight</text>
<text x="410" y="443" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Audits of certificate holders | Review of supplier control systems | Bilateral validation | Enforcement and corrective action</text>
<text x="410" y="463" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Authorities generally audit the certificate holder and may inspect suppliers, but the certificate holder is accountable</text>
</svg>

### Design Approval

#### Type Certification Process

Type certification, in general terms, proceeds through these stages (names and details vary by authority):

1. **Application and familiarization:** the applicant submits an application and briefs the authority on the design.
2. **Certification basis establishment:** the authority determines the applicable airworthiness standards, special conditions for novel features, and any exemptions or equivalent level of safety findings.
3. **Certification plan and means of compliance:** the applicant proposes how each requirement will be shown (analysis, test, inspection, similarity, simulation).
4. **Compliance demonstration:** analyses, laboratory tests, ground tests, and flight tests are conducted. Part of the compliance work is delegated to approved organizations or individuals (FAA Organization Designation Authorization and Designated Engineering Representatives, EASA Design Organisation Approval).
5. **Conformity inspections:** test articles are inspected for conformity to the design being certified.
6. **Authority findings and approval:** the authority finds compliance and issues the type certificate with its type certificate data sheet and associated operating limitations.
7. **Post-certification:** changes follow change classification (minor or major, or significant or not significant), with associated approvals.

#### Safety Assessment

Design certification relies on structured safety assessment methodologies such as **SAE ARP4754A** (development of civil aircraft and systems) and **ARP4761** (safety assessment process: functional hazard assessment, preliminary system safety assessment, system safety assessment, fault tree analysis, failure modes and effects analysis). Hazards are classified by severity, and acceptable probability targets are tied to severity. For transport category aircraft the commonly cited relationships are:

| Failure Condition Severity | Qualitative Probability Target | Quantitative Order of Magnitude (per flight hour) |
| --- | --- | --- |
| Catastrophic | Extremely improbable | Less than about $10^{-9}$ |
| Hazardous | Extremely remote | Less than about $10^{-7}$ |
| Major | Remote | Less than about $10^{-5}$ |
| Minor | Probable | Less than about $10^{-3}$ |
| No safety effect | Not applicable | Not applicable |

Values are commonly cited guidance from advisory material. Applicability depends on the product category and the authority's specific guidance.

**Development assurance levels.** Software and complex hardware are assigned **Development Assurance Levels (DAL A to E)** based on failure condition severity, with assurance objectives defined in **DO-178C** (airborne software), **DO-254** (airborne electronic hardware), and related standards. DAL A (catastrophic) carries the most extensive objectives. Suppliers of DAL A and B items face the heaviest verification burden, which shapes supplier eligibility.

**System probability combination.** For independent contributors with failure probabilities $p_i$ per flight hour, the probability that at least one occurs is approximately their sum when probabilities are small:

$$P_{\text{any}} \approx \sum_i p_i, \qquad \text{and for redundancy where all must fail:} \quad P_{\text{all}} = \prod_i p_i$$

**Example.** A flight control function uses three independent channels, each with failure rate $10^{-4}$ per flight hour over a one-hour exposure. If loss of all three is required for a catastrophic condition and failures are independent, $P = (10^{-4})^3 = 10^{-12}$, which meets a $10^{-9}$ target with margin. [Inference] Real analyses must account for common-cause and common-mode failures (shared power, shared software, shared manufacturing defect) that can invalidate the independence assumption, which is why supplier diversity and process control matter to certification arguments.

### Production Approval

Production approval demonstrates that an organization can repeatedly produce conforming products. Elements typically include:

- A **quality system** covering design data control, document control, supplier control, manufacturing process control, inspection and testing, control of inspection and test equipment, handling and storage, nonconforming product control, corrective action, record keeping, and internal audits.
- **Production Certificate (PC)** or **Production Organisation Approval (POA)** (and in some cases an **Approved Production Inspection System (APIS)** or an FAA **Production Approval Holder** under a Parts Manufacturer Approval or TSO authorization).
- **Conformity determination** that each product conforms to type design and is in a condition for safe operation, followed by issuance of an authorized release certificate or airworthiness certificate request.
- **Oversight** by the authority through audits, and in some cases delegated inspection.

**Supplier control requirement.** Under production approval rules (for example FAA 14 CFR 21.137 on quality system requirements and EASA Part 21 Subpart G), the production approval holder must establish and maintain procedures for supplier control, which include:

- Assuring that each supplied product or service conforms to approved design data.
- Requiring suppliers to apply applicable quality and conformity controls.
- Ensuring the supplier flows down requirements to its own suppliers where relevant.
- Maintaining evidence of supplier evaluation, selection, and monitoring.
- Verifying incoming product conformity through receiving inspection, source inspection, or supplier release documents, as appropriate.

Authorities do not directly license most suppliers. They hold the production approval holder accountable for supplier performance. Some suppliers hold their own production approvals (for example for TSO articles or PMA parts) and issue release documents on their own authority.

### Part and Article Approval Paths

The route by which a part reaches an aircraft determines the approval instrument and documentation.

| Path | Description | Typical Release Evidence |
| --- | --- | --- |
| **Part of the type design** | Produced under the type certificate holder's production approval or by an approved supplier per approved data | Certificate of conformity from supplier, production approval holder's release |
| **Technical Standard Order (TSO) / ETSO article** | Article meeting a defined minimum performance standard, with design and production authorization | TSO authorization marking, release certificate |
| **Parts Manufacturer Approval (PMA)** | FAA approval to produce a replacement or modification part, by identicality to the type design (licensing agreement), test and computation, or STC | FAA Form 8130-3 or PMA marking |
| **Supplemental Type Certificate (STC) parts** | Parts defined in an STC for a modification | STC data, production approval or approved supplier release |
| **Standard parts** | Parts conforming to an established industry or government specification (for example AN, MS, NAS, ISO standards) | Manufacturer's certificate of conformity, lot traceability |
| **Owner/operator-produced parts** | Parts produced by an operator for its own use under specific rules | Limited applicability, subject to authority rules |
| **Repair and overhaul parts** | Items restored by an approved repair station using approved data | Authorized release certificate (EASA Form 1 or FAA Form 8130-3) |
| **Used serviceable material** | Parts removed from other aircraft, inspected, and certified | Back-to-birth traceability, release certificate |
| **Military specification and qualified product parts** | Items listed on a Qualified Products List (QPL) or conforming to military specifications | Source approval, certificate of conformance |
| **Commercial off-the-shelf (COTS) items in avionics** | Electronic and mechanical items adopted in airborne systems | Assurance per DO-254 or DO-178C process, supplier qualification, obsolescence considerations |

**Unapproved parts.** An **unapproved part** is one that lacks evidence of conformity to approved data or an approved source. Installing unapproved parts is a regulatory violation. Detection and quarantine procedures are part of supplier control and maintenance quality systems. Suspected unapproved parts are reportable to authorities in many jurisdictions.

### Quality Standards and Industry Approvals

Industry standards provide the framework that primes use to qualify suppliers. They complement, but do not replace, regulatory approvals.

| Standard / Program | Purpose |
| --- | --- |
| **AS9100 / EN 9100 / JISQ 9100** | Aerospace quality management system based on ISO 9001 with additional requirements (configuration management, risk, product safety, counterfeit prevention, special requirements, critical items) |
| **AS9110** | Quality management for maintenance organizations |
| **AS9120** | Quality management for stockist distributors |
| **AS9102** | First Article Inspection requirements |
| **AS9103** | Variation management of key characteristics |
| **AS9145** | Advanced Product Quality Planning (APQP) and Production Part Approval Process (PPAP) for aerospace |
| **AS9146** | Foreign object damage prevention |
| **AS9100-series Sector Schemes (IAQG OASIS database)** | Registry of certified aerospace suppliers and certificates, with certification body and audit reports |
| **AS13100** | Aero engine supplier quality requirements |
| **AS9015** | Quality system requirements for ground-based and stationary systems |
| **Nadcap (PRI)** | Industry-managed accreditation of special processes (heat treating, chemical processing, coatings, welding, non-destructive testing, materials testing, composites, and others) |
| **AS5553, AS6081, AS6174, AS6171** | Counterfeit electronic parts, distributor controls, material counterfeits, and test methods |
| **IAQG Supply Chain Management Handbook (SCMH)** | Guidance on supplier management practices |
| **Prime-specific supplier requirements** (for example Boeing D6-82479, Airbus AQS, Collins, GE, Pratt and Whitney, Rolls-Royce, Safran supplier quality manuals) | Customer-specific flowdowns and approvals |

**Nadcap.** For special processes (where output cannot be fully verified by subsequent inspection), many primes require supplier accreditation to the relevant Nadcap checklist, and the supplier appears on the prime's approved process source list. Accreditation merit status and audit cycle depend on audit performance.

### Supplier Approval Workflow

```mermaid
flowchart TD
    A["Need identified:<br/>new part, process, or source change"] --> B["Supplier screening:<br/>capability, financial health,<br/>ownership, export status"]
    B --> C["Quality system review:<br/>AS9100, AS9110 / AS9120, Nadcap, OASIS check"]
    C --> D["On-site survey or audit:<br/>process capability, controls, workforce"]
    D --> E{"Approved for<br/>trial lots?"}
    E -- "No" --> F["Corrective action<br/>or reject supplier"]
    E -- "Yes" --> G["First Article Inspection<br/>AS9102 and PPAP (AS9145)"]
    G --> H{"Conforms to<br/>design data?"}
    H -- "No" --> I["Corrective action<br/>and resubmit"]
    H -- "Yes" --> J["Add to approved source list<br/>with scope and conditions"]
    J --> K["Production release:<br/>certificates, traceability, lot control"]
    K --> L["Ongoing surveillance:<br/>delivery, quality, audits, scorecards"]
    L --> M{"Change, escape,<br/>or performance trigger?"}
    M -- "Yes" --> N["Re-evaluation, re-audit,<br/>or re-approval"]
    N --> G
    M -- "No" --> L
```

**Detailed steps**

1. **Define requirements.** Specify the part, material, process, applicable design data, characteristics that are key or critical, regulatory category (for example critical part), and flowdowns.
2. **Screen and select.** Review the supplier's regulatory status, certifications, financial strength, capacity, ownership (including foreign ownership and export control status), and past performance.
3. **Audit.** Perform quality system and process audits, using process-specific checklists. For special processes, verify Nadcap accreditation scope covers the specific process and specification.
4. **Pilot or trial production.** Produce first articles under production-intent conditions.
5. **First Article Inspection (FAI).** Verify that all design characteristics are inspected and meet requirements, using AS9102 forms (part number accountability, product accountability, and characteristic accountability). Perform FAI again after changes to design, process, location, tooling, or after specified production lapses.
6. **Production Part Approval (AS9145).** Demonstrate process capability and control plans through APQP and PPAP elements, including Failure Modes and Effects Analysis (PFMEA), control plans, measurement system analysis, and capability studies.
7. **Approve with scope and conditions.** Record exactly what the supplier is approved to supply, in terms of part numbers, processes, specifications, locations, and any restrictions.
8. **Flowdown and contract.** Include regulatory requirements, quality clauses, right of access for the prime and the authority, record retention, notification of changes, and counterfeit prevention.
9. **Surveillance.** Monitor delivery and quality performance, perform periodic audits, review corrective actions, and track certification status.
10. **Re-approval triggers.** Re-evaluate after change of ownership, location, key personnel, process, material source, major quality escape, or lapse of certification.

### Process Capability and Statistical Control

Production approval commonly relies on process capability indices for key characteristics. With specification limits $USL$ and $LSL$, process mean $\mu$, and standard deviation $\sigma$:

$$C_p = \frac{USL - LSL}{6\sigma}, \qquad C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

Many aerospace primes require $C_{pk}$ of at least 1.33 for key characteristics, and some require 1.67 for critical characteristics. Specific thresholds are set in customer requirements (for example under AS9103) and vary by prime and characteristic.

**Example.** A bore diameter has specification $25.000 \pm 0.020$ mm, so $USL = 25.020$ and $LSL = 24.980$. A capability study yields $\mu = 25.003$ mm and $\sigma = 0.0045$ mm:

$$C_p = \frac{0.040}{6 \times 0.0045} = \frac{0.040}{0.027} \approx 1.48$$



$$C_{pk} = \min\left(\frac{25.020 - 25.003}{0.0135},\ \frac{25.003 - 24.980}{0.0135}\right) = \min(1.26,\ 1.70) = 1.26$$

The process is capable in spread ($C_p = 1.48$) but off center, giving $C_{pk} = 1.26$, which falls short of a 1.33 requirement. The supplier must re-center the process or reduce variation before approval, or the prime must apply 100% inspection as an interim control.

```python
def capability(usl, lsl, mean, sigma):
    cp = (usl - lsl) / (6 * sigma)
    cpu = (usl - mean) / (3 * sigma)
    cpl = (mean - lsl) / (3 * sigma)
    return cp, min(cpu, cpl)

cp, cpk = capability(usl=25.020, lsl=24.980, mean=25.003, sigma=0.0045)
print(f"Cp  = {cp:.2f}")
print(f"Cpk = {cpk:.2f}")
print("Meets 1.33 requirement" if cpk >= 1.33 else "Below 1.33 requirement")
```

**Output**

```text
Cp  = 1.48
Cpk = 1.26
Below 1.33 requirement
```

**Sampling and acceptance.** Where full inspection is not performed, acceptance sampling uses plans such as those in ISO 2859 or ANSI/ASQ Z1.4. For critical characteristics, many programs require 100% inspection or statistical process control with defined reaction plans instead of reliance on sampling.

### Critical Items, Key Characteristics, and Special Processes

- **Critical items:** items with significant impact on product safety, such as rotating engine parts (fracture-critical parts), flight control components, primary structure, and landing gear. AS9100 requires organizations to establish processes for managing critical items. Engine regulations (for example FAA Part 33 and EASA CS-E) define **life-limited parts** and require controls on their design, manufacture, and records.
- **Key characteristics (KC):** features whose variation has a significant influence on fit, performance, or service life, controlled via variation management (AS9103).
- **Fracture-critical and safety-critical parts:** require enhanced controls including materials and process lock, restricted sourcing, enhanced inspection (for example fluorescent penetrant and eddy current), and complete material heat-lot traceability.
- **Special processes:** processes whose results cannot be fully verified by subsequent inspection (heat treatment, welding, plating, shot peening, non-destructive testing). They require process qualification, trained and certified personnel, controlled equipment, and often Nadcap accreditation.
- **Process and material lock:** once a supplier, process, and material route are approved for a critical part, changes require prior approval. Changes in melt source, forging vendor, heat-treat facility, or machining location can require re-qualification and sometimes authority notification.

### Traceability and Release Documentation

Traceability allows the history of each part to be reconstructed from raw material to installation.

| Level | Information Tracked |
| --- | --- |
| **Material** | Heat or lot number, mill certificate (chemistry and mechanical properties), specification, melt source |
| **Process** | Process specification, operator and equipment, batch, inspection results, special process certifications |
| **Part** | Part number, serial number or lot number, drawing revision, inspection records, FAI reference |
| **Release** | Certificate of conformance, authorized release certificate (EASA Form 1, FAA Form 8130-3), packing and shipping records |
| **Installation and service** | Aircraft or engine serial, installation date, time or cycles since new, repair and overhaul history |

For life-limited parts, **back-to-birth** records document the complete history from manufacture, and loss or gap in these records can render a part unusable. Electronic record systems and serialized part marking (for example data matrix marking per applicable standards) support traceability. Adoption of digital part passports varies. [Unverified] Specific regulatory acceptance of blockchain-based records varies by authority.

### Configuration and Change Control

Airworthiness depends on the as-built configuration matching approved design data.

- **Configuration management** covers identification, change control, status accounting, and audit (ISO 10007 and AS9100 requirements).
- **Change classification.** Changes to type design are classified (for example "minor" versus "major" under FAA Part 21 and EASA Part 21). Major changes require approval before implementation.
- **Supplier-initiated changes.** Suppliers must notify the production approval holder of changes to process, location, tooling, material, or subcontractors that may affect conformity. Unauthorized changes are a frequent source of findings.
- **Deviations and concessions.** Nonconforming parts can be used only under approved dispositions (use-as-is or repair with engineering authority and, where required, design authority approval). Dispositions by suppliers without delegated authority are not valid for critical items.
- **Material review board (MRB) authority** for nonconformance dispositions is typically held by the design authority or its delegated organizations.
- **Software configuration.** Airborne software versions, databases, and loadable parts must be controlled with configuration indices and part numbering (DO-178C and ARINC 667 guidance on loadable software).

### Quantifying Supplier Risk

Primes prioritize audits and surveillance by risk.

**Supplier risk score.**

$$R_j = \sum_{k} w_k\, x_{jk}$$

where $x_{jk}$ is the normalized score of supplier $j$ for factor $k$ (criticality of supplied items, process complexity, quality escape history, delivery performance, financial fragility, certification status, single-source dependency, geopolitical exposure), and $w_k$ are management-set weights summing to 1. [Inference] Weights are judgment-based and should be reviewed against actual escape and audit data.

**Quality performance metrics.** Parts per million defective:

$$PPM = \frac{\text{defective units}}{\text{units delivered}} \times 10^{6}$$

**Escape probability and detection.** If a defect occurs with probability $p_d$ and the inspection step detects it with probability $\delta$, the probability of an escaped defect per unit is $p_d(1 - \delta)$. With $m$ independent inspections of detection probability $\delta_i$:

$$p_{\text{escape}} = p_d \prod_{i=1}^{m} (1 - \delta_i)$$

**Example.** A critical defect occurs in 0.5% of units ($p_d = 0.005$). Supplier final inspection detects 90% ($\delta_1 = 0.90$) and receiving inspection at the prime detects 80% ($\delta_2 = 0.80$):

$$p_{\text{escape}} = 0.005 \times 0.10 \times 0.20 = 1.0 \times 10^{-4}$$

or 100 per million units reaching installation. If inspections share a common weakness (same method, same blind spot), they are not independent and the true escape rate is higher. [Inference] Layered inspection assumptions should be validated with seeded-defect or probability-of-detection studies, particularly for non-destructive testing, where **probability of detection (POD)** curves characterize inspection capability by flaw size.

```python
from math import prod

def escape_probability(defect_rate, detection_probs):
    return defect_rate * prod(1 - d for d in detection_probs)

p = escape_probability(0.005, [0.90, 0.80])
print(f"Escape probability: {p:.2e}")
print(f"Escapes per million units: {p * 1e6:.0f}")
```

**Output**

```text
Escape probability: 1.00e-04
Escapes per million units: 100
```

### Continuing Airworthiness and Aftermarket Supplier Approval

Supplier approval and airworthiness extend into service.

- **Instructions for Continued Airworthiness (ICA)** and airworthiness limitations are defined by the design holder and must be followed by operators and maintenance organizations.
- **Airworthiness Directives (ADs)** mandate inspections, repairs, or replacements when an unsafe condition exists. Supplier quality escapes and design issues commonly trigger ADs.
- **Service Bulletins (SBs)** are non-mandatory unless made mandatory by an AD.
- **Maintenance organization approvals** (FAA Part 145 repair stations, EASA Part-145) are ratings-based and scope-limited.
- **Repair design approval:** repairs outside approved data require approval from the design authority or an authorized organization.
- **Parts sourcing in maintenance:** installed parts must be approved and traceable. Distributors in the aftermarket may be accredited under programs such as FAA Advisory Circular 00-56 (voluntary industry distributor accreditation) and AS9120.
- **Reporting systems:** service difficulty reports, mandatory occurrence reports, and supplier notifications provide feedback into design and supplier control.
- **Fleet leader and reliability programs:** monitor service experience to detect emerging issues (for example material degradation, counterfeit parts, or process escapes).

### Defense and Military Airworthiness

Military airworthiness shares concepts with civil certification but differs in structure.

| Aspect | Civil | Military |
| --- | --- | --- |
| **Authority** | Civil aviation authority (FAA, EASA) | National military airworthiness authority or service-level authority |
| **Standard** | Published certification specifications | Mission-tailored requirements such as MIL-HDBK-516 or national equivalents, often negotiated per program |
| **Certification basis** | Fixed by regulation with special conditions | Tailored to mission, risk acceptance, and operational environment |
| **Operator** | Many independent operators | Government as operator and often as the certifier |
| **Risk acceptance** | Regulatory thresholds | Operational commanders and authorities accept residual risk within defined processes |
| **Supplier approval** | Production approval, quality standards | Contract quality requirements, government source approval, Defense Contract Management Agency or national equivalents surveillance, qualified product lists |
| **Parts governance** | PMA, TSO, approved data | Source control drawings, Qualified Products Lists, government-furnished equipment, Critical Safety Item (CSI) programs |

**Critical Safety Items (CSI).** In U.S. defense practice, parts whose failure could cause loss of life or aircraft are designated Critical Safety Items and procured only from approved sources that have demonstrated capability through source approval processes. Qualification of a new source can take considerable time. Similar programs exist in other countries.

**Convergence efforts.** EMAR and national regulations align military certification more closely with civil practice for multinational programs. Military aircraft derived from civil types often use civil design approval for the base aircraft and military approvals for modifications.

### Supply Chain Challenges

1. **Sub-tier visibility.** Authorities and primes audit mainly Tier 1, but quality escapes frequently originate in Tier 2 or lower. Effective flowdown and verification at depth are difficult.
2. **Single and sole sources.** Approved source lists with one qualified supplier for a critical process or material create schedule risk because qualification of an alternate is lengthy.
3. **Qualification lead time.** New source approval for critical parts can take years because of testing, FAI, audit cycles, and authority or customer approvals.
4. **Change control gaps.** Unreported supplier process, location, or tooling changes have caused major quality events.
5. **Counterfeit and unapproved parts.** Obsolete parts and distributor channels carry elevated risk. Controls rely on authorized sources, testing, and reporting.
6. **Fraudulent documentation.** Falsified certificates and test data have been documented in aerospace supply chains, including falsified material test reports. Verification practices include independent testing and source audits. [Unverified] The incidence rate in the broader supply chain is difficult to establish from public sources.
7. **Delegation and oversight limits.** Regulatory authorities have reviewed the adequacy of oversight when design and production responsibilities are heavily delegated or outsourced. Reviews of certification and production quality issues in recent years prompted regulatory and industry changes in several jurisdictions. [Unverified] Specific findings and resulting rule changes should be checked against current authority publications.
8. **Workforce and competency.** Certified inspectors, NDT personnel, and engineers with delegated authority are scarce and slow to train.
9. **Rate ramp pressure.** Production rate increases can strain quality systems and tempt shortcuts in inspection or documentation, which supplier audits and rate readiness reviews aim to detect.
10. **Digital data integrity.** Model-based definition and electronic records require secure, validated, and traceable data environments.
11. **Cross-border approval friction.** Validation of foreign design or production approvals, and import and export documentation, add lead time. Differences among authorities can require duplicate evidence.
12. **Export control interaction.** Approved suppliers must also be eligible under export control and sanctions regimes, which constrains qualification of foreign sources.

### Case Patterns

**Pattern 1: Process change escapes.** Several documented quality events in aerospace have involved an unreported change in a supplier's process, material source, or location, leading to nonconforming parts delivered to production or the fleet. These events are typically traced to weaknesses in change notification, flowdown, and verification.

**Pattern 2: Special process findings.** Audit findings in heat treatment, non-destructive testing, and chemical processing are recurring causes of rework and delivery delay. Nadcap audit outcomes and corrective action cycle times affect supplier eligibility.

**Pattern 3: Counterfeit or fraudulently certified materials.** Government and industry investigations have documented falsified material certifications and counterfeit electronic and mechanical parts entering aviation supply chains, leading to tightened traceability, testing, and distributor accreditation programs.

**Pattern 4: Production quality and oversight reviews.** Following high-profile incidents, regulators and independent review panels have examined production quality systems, supplier control, and the extent of delegated oversight, resulting in enhanced audits, production rate constraints in some cases, and revisions to safety management expectations. [Unverified] Specific actions and outcomes should be verified against current regulatory announcements.

**Pattern 5: Engine life-limited part records.** Cases involving incomplete or falsified life-limited part records have led to part removals and fleet inspections, underscoring the role of back-to-birth traceability.

**Pattern 6: New source qualification for critical parts.** Qualifying an additional casting or forging source for a rotating engine part commonly involves material testing, process validation, FAI, engine testing, and customer and authority approval, taking multiple years. This is a frequent constraint on resilience actions.

### Metrics and KPIs

| Metric | Definition | Use |
| --- | --- | --- |
| **Supplier quality PPM** | Defective parts per million delivered | Overall quality performance |
| **Supplier on-time delivery (OTD)** | Share of lines delivered by promised date | Delivery performance |
| **Escape rate** | Nonconforming parts detected after supplier release (at prime or in service) | Effectiveness of supplier controls |
| **First pass yield at FAI** | Share of first articles accepted without rework | Supplier readiness |
| **Corrective action closure time** | Days to close supplier corrective action requests | Responsiveness |
| **Audit finding rate and severity** | Findings per audit, major versus minor | Quality system health |
| **Certification status coverage** | Share of suppliers with current AS9100, Nadcap, and other required approvals | Compliance coverage |
| **Percent of spend with approved sources** | Spend on suppliers on the approved list | Governance |
| **Change notification compliance** | Share of supplier changes notified and approved before implementation | Change control effectiveness |
| **Cpk attainment on key characteristics** | Share of KCs meeting capability thresholds | Process control |
| **Sub-tier visibility depth** | Tiers mapped for critical items | Risk transparency |
| **Counterfeit and suspect part reports** | Number and severity of cases | Counterfeit control |
| **Traceability record completeness** | Share of serialized critical parts with complete records | Airworthiness evidence |
| **Time to qualify new source** | Months from selection to production approval | Resilience planning |

### Best Practices

1. **Treat supplier approval as risk-based.** Apply intensity of audits, FAI, and surveillance based on item criticality, process complexity, and supplier history.
2. **Flow down requirements explicitly** and verify that suppliers pass them to sub-tiers, including regulatory access rights, record retention, and change notification.
3. **Verify, do not assume.** Check certificates in OASIS and the accrediting body, confirm Nadcap scope covers the exact process and specification, and perform independent verification testing where risk warrants.
4. **Lock down critical processes.** Control changes to material source, process parameters, location, and tooling for critical items through prior approval.
5. **Require FAI and PPAP discipline**, including re-performance after defined change triggers or production lapses.
6. **Use statistical control** on key characteristics, with defined reaction plans and capability thresholds.
7. **Maintain complete traceability** for materials, processes, and serialized parts, with controls against document falsification.
8. **Qualify alternate sources early** for critical items, accounting for realistic lead times.
9. **Monitor supplier health**, including financial strength, workforce stability, and rate readiness, before production increases.
10. **Integrate counterfeit and unapproved parts controls** into receiving, stores, and maintenance processes.
11. **Maintain direct sub-tier engagement** for high-risk items, including resident source inspectors where justified.
12. **Align with the regulator.** Engage early on novel suppliers, changes to supply chain structure, and delegation arrangements, and maintain readiness for authority audits.
13. **Manage digital records securely**, with validated systems, access control, backups, and audit trails.
14. **Close the loop with service data.** Feed in-service findings, ADs, and reliability data into supplier performance and design improvement.
15. **Coordinate export control, security, and quality** approvals so that a supplier is eligible on all dimensions before production dependence develops.

### Common Pitfalls

- Assuming that a supplier's quality certification (such as AS9100) equals approval for a specific part, process, or specification.
- Treating Nadcap accreditation as universal rather than scope-limited by process and customer approval.
- Allowing suppliers to disposition nonconformances on critical items without design authority involvement.
- Accepting parts with incomplete or inconsistent traceability or release documentation.
- Failing to re-perform FAI after changes in process, tooling, location, or long production gaps.
- Overreliance on receiving inspection to catch defects that should be prevented at the source.
- Assuming independent inspection layers are statistically independent when they share methods and blind spots.
- Neglecting sub-tier approvals and relying only on Tier 1 attestations.
- Approving a sole-source supplier without an alternate qualification plan for critical items.
- Treating production rate increases as a purely commercial decision without confirming quality system and workforce readiness at suppliers.
- Ignoring the regulatory distinction between organization approvals, product approvals, and part approvals when selecting a sourcing path.
- Underestimating the lead time of validation across authorities for foreign suppliers or foreign-certified products.

**Conclusion**

Airworthiness certification establishes that an aircraft, engine, or part meets approved design standards and is built and maintained in conformity with that design, while supplier approval is the structured control that lets the certificate holder demonstrate that every contributing tier meets the same standard. Regulatory accountability stays with the design and production approval holders, so supplier selection, audit, first article inspection, process capability, change control, and traceability are the operational mechanisms through which airworthiness is actually delivered. Because critical processes and materials are tightly locked, qualification lead times are long, and sub-tier visibility is imperfect, effective programs combine risk-based surveillance, explicit flowdowns, verified certifications, statistical control, early alternate-source qualification, and complete traceability, while staying aligned with evolving regulatory expectations. Rules, standards revisions, advisory material, and authority practices change over time and differ by jurisdiction, so specific determinations should be verified against current regulations and authority guidance.

**Related Topics**

- Prime Contractors and Risk Sharing Partners
- Tier Structure in Commercial Aerospace
- Specialty Materials and Single Source Constraints
- Maintenance, Repair and Overhaul Networks
- Spare Parts and Obsolescence in Long Life Platforms
- Special Process Control and Nadcap Accreditation
- First Article Inspection and Production Part Approval
- Counterfeit Parts Prevention and Traceability
- Defense Export Control Regimes
- Military Airworthiness and Critical Safety Item Programs