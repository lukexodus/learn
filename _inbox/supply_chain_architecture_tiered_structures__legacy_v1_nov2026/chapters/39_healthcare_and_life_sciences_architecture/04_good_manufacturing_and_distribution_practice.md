## Good Manufacturing and Distribution Practice


Good Manufacturing Practice (GMP) is the body of quality requirements for making medicines, active pharmaceutical ingredients (APIs), and related materials so that every batch is consistently produced and controlled to its specification. Good Distribution Practice (GDP) is the corresponding body of requirements for storing, transporting, handling, and trading medicines after release, so that quality, integrity, and authenticity survive until the patient. Together with Good Laboratory, Clinical, and Pharmacovigilance Practices they form "GxP". In a tiered supply chain, GMP and GDP are the **rules of admission** at every node. Each tier must meet them, and the focal firm (usually the Marketing Authorization Holder, MAH) must be able to show that they are met upstream and downstream. Accountability for product quality stays with the MAH even when execution is outsourced.

> Regulatory texts, guidance versions, enforcement dates, and numerical limits change over time and differ by jurisdiction and product. Figures in examples are illustrative. Verify against current official sources and the product's approved label before operational or compliance use.

### Scope and Definitions

| Term | Definition |
| --- | --- |
| **GMP / cGMP** | Requirements governing manufacture and testing. The US term "current GMP" signals that expectations track current technology and practice. |
| **GDP** | Requirements governing wholesale, storage, transport, handling, returns, and recall of medicines. In China the distribution regime is called GSP (Good Supply Practice). Elsewhere GSP can mean Good Storage Practice. |
| **Pharmaceutical Quality System (PQS)** | The management system that directs and controls a site with regard to quality (ICH Q10). |
| **Quality unit / QA** | The function with authority to approve or reject materials, intermediates, and finished product (21 CFR 211.22). |
| **Quality Control (QC)** | Sampling, specification, testing, and release documentation. |
| **Qualified Person (QP)** | In the EU, the individual who certifies each batch before release (EudraLex Vol. 4, Annex 16). |
| **Responsible Person (RP)** | In EU and UK wholesale distribution, the named individual accountable for GDP compliance under a wholesale distribution authorization. |
| **MIA / WDA** | Manufacturing and Importation Authorisation, and Wholesale Distribution Authorisation (EU and UK). |
| **Site Master File (SMF)** | A document describing the manufacturer's GMP activities at a site. |
| **Deviation / OOS / OOT** | Departure from an approved procedure or specification, out-of-specification result, and out-of-trend result. |
| **CAPA** | Corrective and preventive action. |
| **Change control** | A formal process to evaluate, approve, and implement changes with assessment of impact on validated state and regulatory filings. |
| **Qualification / Validation** | Documented demonstration that equipment, utilities, systems (qualification) or processes and methods (validation) perform as intended. |
| **ALCOA+** | Data integrity attributes: Attributable, Legible, Contemporaneous, Original, Accurate, plus Complete, Consistent, Enduring, Available. |
| **Cold chain** | A temperature-controlled supply chain, typically 2–8 °C for refrigerated products. |
| **Excursion** | Temperature (or other condition) outside the labeled or validated range during storage or transport. |
| **MKT** | Mean kinetic temperature, a single value expressing the cumulative thermal stress of a variable temperature history. |
| **Falsified medicine** | A medicine with a false representation of identity, source, or history. |
| **Diversion** | Movement of product outside legitimate channels, including controlled substances. |

### Position in the Tier Structure

GMP applies from the point where a material is designated for regulated manufacture (progressively from the key starting material toward the API), through drug product manufacture, packaging, and testing. Batch disposition is the gate where manufacturing control hands over to distribution control. GDP then governs every holder of the product until dispensing.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" font-family="Arial, Helvetica, sans-serif">
<title>GMP and GDP Coverage Across the Pharmaceutical Supply Chain (svg_diagram)</title>
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">GMP and GDP Coverage Across the Pharmaceutical Supply Chain (svg_diagram)</text>
<rect x="8" y="40" width="98" height="70" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="57" y="68" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">Raw Materials</text>
<text x="57" y="84" text-anchor="middle" font-size="11" fill="#1a1a1a">&amp; Excipients</text>
<rect x="120" y="40" width="98" height="70" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="169" y="68" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">KSM &amp;</text>
<text x="169" y="84" text-anchor="middle" font-size="11" fill="#1a1a1a">Intermediates</text>
<rect x="232" y="40" width="98" height="70" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="281" y="68" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">API</text>
<text x="281" y="84" text-anchor="middle" font-size="11" fill="#1a1a1a">Manufacture</text>
<rect x="344" y="40" width="98" height="70" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="393" y="68" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">Drug Product</text>
<text x="393" y="84" text-anchor="middle" font-size="11" fill="#1a1a1a">Manufacture</text>
<rect x="456" y="40" width="98" height="70" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="505" y="68" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">Packaging &amp;</text>
<text x="505" y="84" text-anchor="middle" font-size="11" fill="#1a1a1a">Serialization</text>
<rect x="568" y="40" width="98" height="70" rx="8" fill="#e0e7ff" stroke="#4f46e5" />
<text x="617" y="68" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">Batch</text>
<text x="617" y="84" text-anchor="middle" font-size="11" fill="#1a1a1a">Disposition</text>
<rect x="680" y="40" width="98" height="70" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="729" y="68" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">Wholesale,</text>
<text x="729" y="84" text-anchor="middle" font-size="11" fill="#1a1a1a">3PL, Transport</text>
<rect x="792" y="40" width="98" height="70" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="841" y="68" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">Dispensing</text>
<text x="841" y="84" text-anchor="middle" font-size="11" fill="#1a1a1a">&amp; Patient</text>
<path d="M106,75 H120" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#ga)" />
<path d="M218,75 H232" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#ga)" />
<path d="M330,75 H344" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#ga)" />
<path d="M442,75 H456" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#ga)" />
<path d="M554,75 H568" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#ga)" />
<path d="M666,75 H680" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#ga)" />
<path d="M778,75 H792" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#ga)" />
<rect x="8" y="125" width="98" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="57" y="143" text-anchor="middle" font-size="10" fill="#1a1a1a">Supplier</text>
<text x="57" y="158" text-anchor="middle" font-size="10" fill="#1a1a1a">qualification,</text>
<text x="57" y="173" text-anchor="middle" font-size="10" fill="#1a1a1a">specifications</text>
<rect x="120" y="125" width="210" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="225" y="143" text-anchor="middle" font-size="10" fill="#1a1a1a">ICH Q7, EU GMP Part II</text>
<text x="225" y="158" text-anchor="middle" font-size="10" fill="#1a1a1a">API GMP, progressive from the</text>
<text x="225" y="173" text-anchor="middle" font-size="10" fill="#1a1a1a">regulatory starting material</text>
<rect x="344" y="125" width="210" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="449" y="143" text-anchor="middle" font-size="10" fill="#1a1a1a">Drug product GMP</text>
<text x="449" y="158" text-anchor="middle" font-size="10" fill="#1a1a1a">21 CFR 210/211, EU GMP Part I</text>
<text x="449" y="173" text-anchor="middle" font-size="10" fill="#1a1a1a">and product-specific annexes</text>
<rect x="568" y="125" width="98" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="617" y="148" text-anchor="middle" font-size="10" fill="#1a1a1a">US quality unit</text>
<text x="617" y="165" text-anchor="middle" font-size="10" fill="#1a1a1a">EU QP, Annex 16</text>
<rect x="680" y="125" width="210" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="785" y="143" text-anchor="middle" font-size="10" fill="#1a1a1a">GDP and supply chain security</text>
<text x="785" y="158" text-anchor="middle" font-size="10" fill="#1a1a1a">EU GDP, WHO GDP, 21 CFR 205</text>
<text x="785" y="173" text-anchor="middle" font-size="10" fill="#1a1a1a">DSCSA, EU FMD safeguards</text>
<rect x="8" y="196" width="882" height="30" rx="6" fill="#fff7ed" stroke="#ea580c" stroke-dasharray="6,4" />
<text x="449" y="216" text-anchor="middle" font-size="11" fill="#1a1a1a">Cross-cutting: ICH Q9(R1) risk management, ICH Q10 quality system, ALCOA+ data integrity, change control, CAPA</text>
<rect x="8" y="236" width="882" height="30" rx="6" fill="#fff7ed" stroke="#ea580c" stroke-dasharray="6,4" />
<text x="449" y="256" text-anchor="middle" font-size="11" fill="#1a1a1a">Outsourcing: quality agreements and audits bind each tier, and the sponsor or MAH keeps accountability</text>
<rect x="8" y="276" width="882" height="30" rx="6" fill="#fff7ed" stroke="#ea580c" stroke-dasharray="6,4" />
<text x="449" y="296" text-anchor="middle" font-size="11" fill="#1a1a1a">Reverse flow: complaints, returns, quality defects, recalls, and falsified-product reporting</text>
</svg>

```mermaid
flowchart LR
    A["Batch manufactured"] --> B["Batch record review"]
    B --> C["QC testing complete and in specification"]
    C --> D{"Deviations closed or assessed as non-impacting"}
    D -- "No" --> E["Hold, investigate, decide reject or rework"]
    E --> D
    D -- "Yes" --> F["Quality unit release or QP certification"]
    F --> G["Release to saleable stock"]
    G --> H["Distribution under GDP"]
```

**Key Points**

- GMP controls the **process**, and GDP controls the **environment and custody** of finished product. A batch that passed GMP can still be ruined by a distribution failure, and a perfect distribution chain cannot repair a bad batch.
- Batch disposition is the formal hand-off. Only product released by the quality unit (US) or certified by a QP (EU) should enter saleable distribution.
- GMP expectations tighten progressively upstream of the API: raw materials and early intermediates are mostly controlled commercially, while the regulatory starting material marks the start of formal GMP and change control.
- Quality agreements, audits, and supplier qualification extend both regimes across tiers. The focal firm cannot delegate accountability.

### Regulatory Landscape

| Region / Body | Manufacturing Instruments | Distribution Instruments | Notes |
| --- | --- | --- | --- |
| **ICH** | Q7 (API GMP), Q8 (development), Q9(R1) (risk), Q10 (PQS), Q11 (drug substance), Q12 (lifecycle), Q13 (continuous manufacturing), Q2(R2) and Q14 (analytical procedures) | None (distribution is outside ICH quality scope) | Harmonized principles adopted into regional frameworks |
| **WHO** | GMP main principles for pharmaceutical products (TRS 986, Annex 2) | GDP for pharmaceutical products (TRS 957, Annex 5); good storage and distribution practices for medical products (TRS 1025, Annex 7); guidance for time- and temperature-sensitive products (TRS 961, Annex 9) | Reference for many national regulators and procurement programs |
| **PIC/S** | PIC/S GMP Guide (PE 009), aligned with EU GMP | PIC/S distribution guidance | Network of inspectorates enabling cooperation and reliance |
| **United States** | FD&C Act; 21 CFR Parts 210 and 211 (finished pharmaceuticals); Parts 600–680 (biologics); Part 11 (electronic records); Part 212 (PET drugs); Part 820 (devices, with the Quality Management System Regulation aligned to ISO 13485, **[Unverified]** confirm effective date and scope for combination products) | State wholesale distributor licensing; 21 CFR Part 205 (state licensing guidelines); DSCSA (federal standards for wholesale distributors and third-party logistics providers, product tracing, verification) | FDA drug GMP is deliberately framed as minimum requirements that rely on risk-based implementation |
| **European Union** | Directive 2001/83/EC (MIA, QP), EudraLex Vol. 4 Part I (chapters 1–9), Part II (APIs), Part III, and Annexes; GMP principles directives (2003/94/EC and later instruments, **[Unverified]** confirm which instrument applies to each product class) | Directive 2001/83/EC Title VII (wholesale distribution); EU GDP Guidelines 2013/C 343/01; GDP for active substances (2015/C 95/01); Falsified Medicines Directive 2011/62/EU and Delegated Regulation 2016/161 (unique identifier and anti-tampering device, in force since 9 February 2019) | QP certification and RP oversight are distinctive features |
| **United Kingdom** | Human Medicines Regulations 2012; MHRA guidance ("Orange Guide") | Wholesale dealer's licence, Responsible Person | Post-exit framework retains the QP and RP concepts |
| **Japan** | MHLW GMP ministerial ordinance, PMDA inspection | MHLW distribution guidance | **[Unverified]** Confirm current guideline versions |
| **China** | GMP (2010 revision), Drug Administration Law (2019 revision, MAH system) | GSP (Good Supply Practice) | **[Unverified]** Confirm current revisions and traceability requirements |
| **India** | Schedule M of the Drugs and Cosmetics Rules (revised version notified in late 2023 with phased compliance deadlines) | State licensing for wholesale | **[Unverified]** Confirm compliance deadlines and any extensions |
| **Other** | Health Canada (Food and Drug Regulations Part C Division 2, GUI-0001), ANVISA (Brazil), TGA (Australia, a PIC/S member) | Local licensing | Verify against national sources |

**Regulatory change watch.** The EU is revising several GMP elements (a draft revision of Chapter 4 on documentation, Annex 11 on computerised systems, and a proposed Annex 22 on artificial intelligence were circulated for consultation) and reforming general pharmaceutical legislation. **[Unverified]** Confirm the final status and dates of each before use. The revised EU Annex 1 on sterile manufacturing was published in 2022 and became applicable on 25 August 2023, with one provision on sterilization of lyophilizers applying a year later.

### GMP and GDP Compared

| Dimension | GMP | GDP |
| --- | --- | --- |
| **Objective** | Consistent production to specification | Preserve quality, integrity, and authenticity during custody |
| **Typical entities** | API makers, CMOs, CDMOs, packagers, QC labs | Wholesalers, 3PLs, carriers, repackagers, distributors, pharmacies |
| **Primary risks** | Contamination, mix-ups, process drift, data falsification | Temperature excursion, diversion, counterfeits, mislabeling, theft, mishandled returns |
| **Authorization** | Manufacturing licence or MIA, product approval, site inspection | Wholesale licence or WDA, RP or equivalent, state and national licences |
| **Key person** | Quality unit head, QP (EU) | Responsible Person (EU, UK), designated representative (US state licensing) |
| **Critical records** | Batch records, QC data, validation reports, deviations | Receipts, storage and temperature records, shipping and transport records, returns, recalls |
| **Typical inspection focus** | Data integrity, investigations, cleaning, contamination control, change control | Temperature control, segregation, supplier verification, returns, transport qualification |
| **Evidence of control** | Validation, qualification, PPQ, CPV | Temperature mapping, lane and packaging qualification, monitoring, excursion management |

### GMP Fundamentals

#### Pharmaceutical Quality System and Risk Management

ICH Q10 describes the PQS as a lifecycle model: management responsibility, process performance and product quality monitoring, CAPA, change management, management review, and knowledge management. ICH Q9(R1) supplies quality risk management tools such as FMEA, fault tree analysis, HACCP, and HAZOP, and the 2023 revision emphasizes reducing subjectivity and managing **product availability risk**. The depth of formality should scale with risk. Regulators expect documented rationale, not a particular tool.

#### Personnel, Premises, and Equipment

- **Personnel:** documented training, role-based qualification, gowning and hygiene, defined key personnel (EU: heads of production, quality control, and the QP).
- **Premises:** layout designed to prevent mix-ups and cross-contamination, controlled air handling, pressure cascades, material and personnel flows, and segregation for high-risk products. US rules require separation and dedicated facilities and equipment for penicillin-class products (21 CFR 211.42).
- **Equipment:** qualified, calibrated, maintained, and cleaned by validated procedures. Health-based exposure limits (for example, a permitted daily exposure, PDE) drive shared-facility cleaning acceptance criteria.

#### Documentation and Data Integrity

Records must be created at the time of the activity, controlled, and retained. In the US, batch production and control records are retained for at least one year after the batch expiration date (21 CFR 211.180). Data integrity expectations are expressed through ALCOA+:

| Attribute | Practical Meaning |
| --- | --- |
| Attributable | Every entry traceable to a person or system |
| Legible | Readable for the whole retention period |
| Contemporaneous | Recorded when performed |
| Original | First capture or a certified true copy |
| Accurate | Error-free, with changes explained |
| Complete | All data including repeats and rejected results |
| Consistent | Time sequence and format coherent |
| Enduring | Preserved on durable media |
| Available | Retrievable for review and inspection |

Electronic systems need validated audit trails, access control, and periodic audit-trail review (21 CFR Part 11; EU Annex 11; FDA, MHRA, and PIC/S data integrity guidance). Hybrid systems (paper plus electronic) and shared logins are recurring inspection findings.

#### Production Controls

Master and batch records define the process. Line clearance prevents mix-ups. In-process controls, yield reconciliation, and verification of labeling operations catch errors early. Reprocessing and rework are allowed only under defined, approved procedures, and are controlled more tightly where the filing does not cover them.

#### Quality Control

QC covers sampling, specifications, validated methods, OOS and OOT investigations, stability testing, reference standards, and retention samples. For OOS results, FDA's guidance expects a documented, phased investigation, and discarding data without scientific justification is a serious violation. Reliance on a supplier's Certificate of Analysis requires an identity test on receipt and demonstrated reliability of the supplier's results (21 CFR 211.84).

#### Qualification and Validation

| Stage | Purpose |
| --- | --- |
| **URS / DQ** | Define requirements and verify the design meets them |
| **IQ** | Verify correct installation |
| **OQ** | Verify operation across the intended range |
| **PQ** | Verify performance under routine conditions |
| **Process validation, Stage 1** | Process design and development |
| **Process validation, Stage 2 (PPQ)** | Commercial-scale demonstration of reproducibility |
| **Process validation, Stage 3 (CPV)** | Ongoing verification during routine production |
| **Method validation** | Demonstrate analytical procedures are fit for purpose (ICH Q2(R2), Q14) |
| **Cleaning validation** | Show residues of product, cleaning agents, and microbes are controlled |
| **Computerized system validation** | Risk-based assurance that systems are fit for intended use (for example, GAMP 5 second edition) |

No regulation sets a universal number of PPQ batches. The number is justified by risk and process knowledge.

#### Sterile Manufacturing

EU Annex 1 (2022) requires a documented **Contamination Control Strategy (CCS)** covering design, utilities, personnel, materials, cleaning, monitoring, and process. Aseptic processing relies on isolators or restricted access barrier systems (RABS) and media fills. A summary of cleanroom grades follows.

| Grade | Typical Use | Max Airborne Particles ≥0.5 µm per m³ (at rest / in operation) | Recommended Microbial Limit, Air (CFU per m³) |
| --- | --- | --- | --- |
| A | Aseptic filling, open product operations | 3,520 / 3,520 | No growth |
| B | Background to Grade A | 3,520 / 352,000 | 10 |
| C | Less critical stages | 352,000 / 3,520,000 | 100 |
| D | Least critical stages, component handling | 3,520,000 / not predetermined | 200 |

**[Unverified]** Particle limits for ≥5.0 µm and other microbial limits (settle and contact plates) should be taken from the current Annex 1 text and ISO 14644-1 classification. Sterility testing under pharmacopoeial methods has a 14-day incubation period, which sets a floor on release time unless validated rapid methods are used.

#### Biologics, ATMPs, and APIs

- **Biologics:** cell banks, viral safety, aseptic process control, and cold chain (EU Annex 2, FDA 21 CFR 600-series).
- **Advanced therapy medicinal products:** chain of identity and custody, short shelf lives, cryogenic shipping, specific EU GMP guidelines for ATMPs.
- **APIs:** ICH Q7 and EU Part II apply GMP progressively. Early synthetic steps need less control than final isolation and purification, but the regulatory starting material marks where change control and GMP expectations begin.
- **Excipients:** no single global GMP regulation exists. EU requires the manufacturing authorization holder to perform a risk-based assessment of excipient suppliers (guideline 2015/C 95/02), and industry standards (for example, IPEC-PQG) are commonly used.

#### Materials Management and Supplier Qualification

Approved supplier lists, quality agreements, audits, specifications, incoming inspection, and quarantine until release. Sampling plans must be statistically justified. A common practice for identity testing of containers in a delivery is the $n=1+\sqrt{N}$ plan (rounded up) from WHO sampling guidance. EU Annex 8 allows other validated approaches.

#### Batch Release

In the US the quality unit approves or rejects each batch (21 CFR 211.22 and 211.165). In the EU a QP certifies that each batch was manufactured and checked in compliance with the marketing authorization and GMP (Annex 16). Imports from third countries require EU-based certification and testing unless a mutual recognition arrangement applies.

### Quality Event Management

```mermaid
flowchart TD
    A["Event detected"] --> B["Containment and impact assessment"]
    B --> C["Classify: critical, major, minor"]
    C --> D["Root cause investigation"]
    D --> E["Product impact and batch disposition decision"]
    E --> F["CAPA plan"]
    F --> G{"Change to validated state or filed process?"}
    G -- "Yes" --> H["Change control and regulatory assessment"]
    G -- "No" --> I["Implement CAPA"]
    H --> I
    I --> J["Effectiveness check"]
    J --> K{"Effective?"}
    K -- "No" --> D
    K -- "Yes" --> L["Close and trend"]
```

| Classification | Example | Typical Handling |
| --- | --- | --- |
| Critical | Sterility failure, data falsification, contamination affecting multiple batches | Immediate hold, management escalation, regulator and customer notification as required |
| Major | Out-of-specification result, missed in-process control with possible product impact | Investigation and sponsor notification within agreed timelines |
| Minor | Documentation error with no product impact | Local correction and trending |

Investigation depth should match the risk. A common inspection finding is a root cause stated as "operator error" without analysis of why the system allowed it. Changes that touch the filed process, specifications, sites, or suppliers need a regulatory assessment, and the MAH must be notified in line with the quality agreement.

### GDP Fundamentals

#### Authorization and Accountability

Wholesale distributors in the EU and UK hold a licence and name a Responsible Person. In the US, wholesale distributors and third-party logistics providers are licensed by states, and federal DSCSA standards apply. Authorized trading partners must verify that their suppliers and customers hold valid authorizations. In the US, voluntary accreditation programs for wholesale distributors exist, **[Unverified]** and their current names and scope should be confirmed.

#### Elements of EU GDP

| Topic | Core Requirement |
| --- | --- |
| Quality system | Documented system, management review, risk management, change control, and CAPA |
| Personnel | Trained, with defined responsibilities and a named RP |
| Premises and equipment | Suitably sized, secure, clean, pest-controlled, with temperature mapping and qualified equipment |
| Documentation | Procedures and records for receipts, storage, picking, dispatch, deviations, and returns |
| Operations | Qualification of suppliers and customers, receipt checks, segregation, stock rotation (first-expired, first-out, FEFO), picking, and dispatch |
| Complaints, returns, falsified products, recalls | Documented handling, quarantine, and notification |
| Outsourcing | Written contract and oversight for outsourced activities |
| Self-inspection | Regular audits with follow-up |
| Transportation | Product protected from breakage, adulteration, theft, and temperature extremes, with qualified vehicles and containers |
| Brokers | Brokering requires registration and compliance with relevant GDP provisions |

#### Storage Conditions and Segregation

Storage follows the label. Pharmacopoeial definitions (for example, USP general chapter <659>) typically define controlled room temperature as 20–25 °C, with excursions permitted between 15 °C and 30 °C provided the mean kinetic temperature does not exceed 25 °C, refrigerator as 2–8 °C, and freezer as −25 °C to −10 °C. The label and stability data govern the allowed ranges for each product.

Physical or validated electronic segregation is required for quarantine, approved, rejected, expired, returned, and recalled stock. Controlled substances, high-value, and flammable products need additional security and safety measures.

#### Temperature Control and Cold Chain

| Control | Description |
| --- | --- |
| Mapping | Thermal mapping of warehouses and chambers to find hot and cold spots and to place sensors, including seasonal extremes |
| Monitoring | Calibrated sensors with alarms, defined action limits, and response procedures |
| Packaging qualification | Passive shippers qualified against summer and winter design profiles, with defined conditioning of coolants |
| Lane qualification | Evaluation of routes, hand-offs, dwell points, and transit time variability |
| Carrier qualification | Audits, contracts, training, and performance monitoring |
| Excursion management | Documented assessment of duration and magnitude against stability data, with MAH input on disposition |
| Last-mile control | Qualified packaging and delivery windows for direct-to-patient shipments |

Industry references include PDA Technical Reports on temperature-controlled transport and last-mile delivery, and USP <1079> on risk and mitigation strategies for storage and transportation. **[Unverified]** Confirm current report numbers and editions.

```mermaid
flowchart TD
    A["Goods arrive"] --> B["Check seals, paperwork, supplier authorization"]
    B --> C{"Temperature data within label range?"}
    C -- "No" --> D["Quarantine and open excursion investigation"]
    C -- "Yes" --> E{"Serialization or authenticity check passes?"}
    E -- "No" --> F["Quarantine suspect product, notify authority and MAH"]
    E -- "Yes" --> G["Put away in approved stock, FEFO"]
    D --> H{"MAH or quality decision supports use?"}
    H -- "Yes" --> G
    H -- "No" --> I["Reject and destroy or return per procedure"]
```

#### Returns, Complaints, and Recalls

Returned product may be returned to saleable stock only if it is in unopened original packaging, in good condition, has a documented storage history showing proper conditions, and has been examined by authorized staff. Otherwise it is rejected. Complaints are logged, investigated, and shared with the MAH. In the US, FDA recall classes are Class I (reasonable probability of serious adverse health consequences or death), Class II (temporary or medically reversible effects), and Class III (unlikely to cause adverse health consequences). A recall system must be able to determine where each lot went (21 CFR 211.150), and mock recalls test it.

#### Supply Chain Security

| Regime | Mechanism |
| --- | --- |
| **US DSCSA** | Authorized trading partners, product identifiers (NDC, serial number, lot, expiry), transaction information, history, and statement exchanged at each change of ownership, verification and quarantine of suspect product, notification of illegitimate product. Interoperable electronic exchange requirements took effect on 27 November 2023, followed by phased enforcement flexibilities and exemptions. **[Unverified]** Confirm the current status of any remaining exemption on FDA's DSCSA page. |
| **EU FMD** | Unique identifier and anti-tampering device on prescription packs, with verification against a repository system at dispensing and decommissioning on supply to the patient |
| **Other markets** | Several countries operate their own track-and-trace programs. Requirements differ widely. **[Unverified]** |

Distributors must report suspected falsified or illegitimate product to the competent authority and the MAH and must not distribute it.

#### Controlled Substances and Special Categories

Controlled substances require licensing, secure storage, order records, and reconciliation under national law (in the US, DEA regulations in 21 CFR Part 1300 and following). Medical gases, radiopharmaceuticals, and hazardous goods are subject to additional safety and transport rules.

### Allocation of Responsibilities Across Tiers

| Activity | MAH / Sponsor | API or Drug Product Manufacturer (CMO / CDMO) | Wholesaler / 3PL | Dispenser |
| --- | --- | --- | --- | --- |
| Specifications and filings | Owns | Implements | None | None |
| Supplier and material qualification | Oversees critical suppliers | Executes | Qualifies suppliers and customers | Uses licensed suppliers |
| Manufacturing and in-process control | Approves master records | Executes and documents | None | None |
| Batch disposition | Final decision, or QP certification (EU) | Provides records and CoA | None | None |
| Storage conditions | Defines label conditions and stability limits | Applies to manufacturer stock | Executes, monitors, and records | Executes |
| Transport qualification | Specifies requirements, often approves lanes | Applies for shipments from the site | Qualifies carriers and packaging | Receives and checks |
| Serialization data | Owns product identity | Applies and transmits | Verifies and exchanges data | Verifies, decommissions where required |
| Complaints and quality defects | Leads investigation and regulator reporting | Supports root cause | Reports, quarantines | Reports |
| Recall | Leads decisions and communication | Supports | Executes stock retrieval | Executes at point of care |
| Audits | Audits tier 1 and risk-based sub-tiers | Hosts and responds | Hosts and audits own carriers | Subject to regulator inspection |

A written **quality agreement** should allocate these tasks, state change-notification periods, deviation and complaint timelines, audit rights, and subcontractor approval rules. For GDP, agreements with 3PLs and carriers should define temperature ranges, monitoring data ownership, excursion notification times, and security requirements.

### Inspections and Compliance Intelligence

| Item | Description |
| --- | --- |
| **Inspection types** | Pre-approval, routine surveillance, and for-cause inspections. Remote regulatory assessments are also used. |
| **US outcomes** | Form 483 observations at close-out, then classification as No Action Indicated (NAI), Voluntary Action Indicated (VAI), or Official Action Indicated (OAI). Warning letters and import alerts can follow. |
| **EU outputs** | GMP or GDP certificates and statements of non-compliance recorded in the EudraGMDP database |
| **Reliance** | PIC/S membership and mutual recognition agreements (for example, between the US and EU for human drug GMP inspections) reduce duplicate inspections |
| **Frequent findings** | Data integrity gaps, inadequate investigations, weak quality unit oversight, cleaning and cross-contamination controls, laboratory control deficiencies, change control failures, temperature mapping gaps, unqualified transport |

Regulator databases and enforcement actions are an early-warning source for supplier risk, because a site under enforcement can lose the ability to ship quickly.

### Performance Measurement

| KPI | Definition |
| --- | --- |
| Right-first-time | Batches released without a product-impacting deviation divided by batches produced |
| Invalidated OOS rate | OOS results invalidated after investigation divided by total OOS results |
| Deviation recurrence | Deviations with the same root cause within a window divided by total deviations |
| CAPA on-time closure | CAPAs closed by due date divided by CAPAs due |
| Complaint rate | Product quality complaints per million units distributed |
| Excursion rate | Shipments with confirmed temperature excursions per 1,000 shipments |
| Release lead time | Days from batch completion to disposition |
| Audit finding closure | Observations closed by due date divided by total observations |
| Mock recall time | Time to identify and account for all affected stock |
| Training compliance | Staff with current required training divided by staff requiring it |

Reviewing these metrics at management review closes the PQS loop and gives early warning before regulators or customers see problems.

### Quantitative Modeling

#### Mean Kinetic Temperature

MKT weights higher temperatures more heavily, reflecting the exponential dependence of degradation rate on temperature (Arrhenius behavior):

$$T_K=\frac{\Delta H/R}{-\ln\left(\dfrac{1}{n}\sum_{i=1}^{n}e^{-\Delta H/(R\,T_i)}\right)}$$

where $T_i$ are temperatures in kelvin and $\Delta H/R$ is commonly taken as $10{,}000$ K (an activation energy of about 83.144 kJ/mol).

**Example.** Six readings of 22, 24, 26, 30, 28, and 23 °C all lie between 15 °C and 30 °C, but their arithmetic mean is 25.50 °C and their MKT is 25.93 °C. Against a controlled-room-temperature definition that requires MKT not above 25 °C, the history is non-compliant despite every reading being inside the allowed excursion band.

#### Process Capability

$$C_{pk}=\min\left(\frac{USL-\mu}{3\sigma},\;\frac{\mu-LSL}{3\sigma}\right)$$

**Example.** Assay specification 95.0–105.0%, mean 99.6%, standard deviation 1.1%: $C_{pu}=1.64$, $C_{pl}=1.39$, so $C_{pk}=1.39$. Under a normal approximation, the expected out-of-specification fraction is about 14.9 parts per million. Capability indices assume a stable, approximately normal process and are only as good as the sampling behind them.

#### Success-Run Sample Size

For zero allowed failures, the number of samples needed to demonstrate reliability $R$ at confidence $C$ is

$$n=\frac{\ln(1-C)}{\ln R}$$

Examples: $C=0.95$, $R=0.95$ gives 59 samples. $C=0.95$, $R=0.99$ gives 299 samples. $C=0.90$, $R=0.90$ gives 22 samples. This is often used to justify sample sizes for validation and verification, and the choice of $C$ and $R$ should reflect risk.

#### Passive Shipper Hold Time

A simplified energy balance estimates how long a phase-change-material (PCM) payload can hold temperature:

$$t_{hold}=\frac{m\,L}{UA\,(\bar T_{amb}-T_{set})}$$

with PCM mass $m$, latent heat $L$, shipper conductance $UA$, mean ambient temperature $\bar T_{amb}$, and setpoint $T_{set}$.

**Example (illustrative).** $m=6$ kg, $L=200$ kJ/kg, $UA=0.35$ W/K, ambient 30 °C, setpoint 5 °C: $t_{hold}\approx38.1$ hours. If the lane needs 48 hours of transit plus a 24-hour dwell buffer, 72 hours are required, so this configuration is inadequate. **[Inference]** This model ignores payload sensible heat, door-opening events, and real thermal gradients. Qualification should rely on empirical thermal profiling under design temperature profiles.

### Data and Systems Architecture

```mermaid
flowchart LR
    subgraph MFG["Manufacturing"]
        MES["MES and EBR"]
        LIMS["LIMS"]
        SER["Serialization line systems"]
    end
    subgraph QMS["Quality"]
        EQMS["eQMS: deviations, CAPA, change, audits"]
        DMS["Document and training management"]
    end
    subgraph DIST["Distribution"]
        WMS["WMS"]
        TMS["TMS and carrier portals"]
        IOT["Temperature loggers and IoT sensors"]
    end
    ERP["ERP and planning"]
    MES --> EQMS
    LIMS --> EQMS
    MES --> ERP
    SER --> ERP
    ERP --> WMS
    WMS --> TMS
    IOT --> TMS
    TMS --> EQMS
    WMS --> EQMS
    DMS --- EQMS
```

| System | GxP Role | Typical Controls |
| --- | --- | --- |
| MES / EBR | Electronic batch records | Audit trail, access control, validated recipes |
| LIMS | Laboratory data and results | Audit trail review, method version control |
| eQMS | Deviations, CAPA, change control, audits | Workflow, e-signatures, trending |
| ERP / WMS | Inventory, status, and genealogy | Status-controlled stock (quarantine, released), lot traceability |
| Serialization systems | Product identifiers and event exchange | Data integrity, reconciliation |
| Temperature monitoring | Storage and in-transit data | Calibration, alarms, tamper-evident data transfer |
| TMS | Shipment planning and tracking | Lane and carrier master data tied to qualification |

Computerized systems must be validated for intended use, with periodic review, backup and restore testing, and access management. Data exchanged with partners should preserve source, time stamps, and identity.

#### Temperature Excursion Detection (SQL)

This query is written for PostgreSQL syntax, and window function and interval behavior may differ in other databases.

```sql
CREATE TABLE shipment (
  shipment_id TEXT PRIMARY KEY,
  lot_id      TEXT NOT NULL,
  lane_id     TEXT,
  ship_ts     TIMESTAMPTZ,
  recv_ts     TIMESTAMPTZ,
  label_min_c NUMERIC NOT NULL,
  label_max_c NUMERIC NOT NULL
);

CREATE TABLE temp_reading (
  shipment_id TEXT REFERENCES shipment(shipment_id),
  ts          TIMESTAMPTZ NOT NULL,
  temp_c      NUMERIC NOT NULL,
  PRIMARY KEY (shipment_id, ts)
);

-- Consecutive out-of-range readings form one excursion ("gaps and islands")
WITH flagged AS (
  SELECT r.shipment_id, r.ts, r.temp_c,
         (r.temp_c < s.label_min_c OR r.temp_c > s.label_max_c) AS out_of_range
  FROM temp_reading r
  JOIN shipment s USING (shipment_id)
), islands AS (
  SELECT *,
         SUM(CASE WHEN out_of_range THEN 0 ELSE 1 END)
           OVER (PARTITION BY shipment_id ORDER BY ts) AS island
  FROM flagged
)
SELECT shipment_id,
       MIN(ts)      AS excursion_start,
       MAX(ts)      AS excursion_end,
       MAX(ts) - MIN(ts) AS span_between_readings,
       MAX(temp_c)  AS peak_c,
       MIN(temp_c)  AS trough_c
FROM islands
WHERE out_of_range
GROUP BY shipment_id, island
ORDER BY shipment_id, excursion_start;
```

The reported span understates true duration by up to one logging interval, because the excursion may have begun after the previous in-range reading and ended before the next. Conservative assessments add one interval. Excursion disposition decisions should use stability data and the MAH's quality review, not the query output alone.

### Python Example: GxP Calculations

The script computes MKT, process capability, success-run sample sizes, identity-test sampling, shipper hold time, excursion detection on logger data, and a risk-based supplier audit interval. Floating-point results can differ slightly across platforms and library versions.

```python
import math
from itertools import groupby

DH_OVER_R = 10_000.0  # K; corresponds to an activation energy of about 83.144 kJ/mol

def mkt_c(temps_c):
    k = [t + 273.15 for t in temps_c]
    mean_exp = sum(math.exp(-DH_OVER_R / t) for t in k) / len(k)
    return DH_OVER_R / -math.log(mean_exp) - 273.15

def norm_cdf(z):
    return 0.5 * math.erfc(-z / math.sqrt(2))

def cpk(mean, sd, lsl, usl):
    cpl = (mean - lsl) / (3 * sd)
    cpu = (usl - mean) / (3 * sd)
    ppm = (norm_cdf((lsl - mean) / sd) + norm_cdf(-(usl - mean) / sd)) * 1e6
    return min(cpl, cpu), ppm

def success_run(conf, rel):
    return math.ceil(math.log(1 - conf) / math.log(rel))

def identity_sample(n_containers):
    return math.ceil(1 + math.sqrt(n_containers))

def hold_hours(m_kg, latent_kj_kg, ua_w_k, t_amb, t_set):
    return m_kg * latent_kj_kg * 1000 / (ua_w_k * (t_amb - t_set)) / 3600

def excursions(readings, lo, hi, interval_min):
    found = []
    for in_range, grp in groupby(enumerate(readings), key=lambda x: lo <= x[1] <= hi):
        if not in_range:
            g = list(grp)
            i0, i1 = g[0][0], g[-1][0]
            temps = [t for _, t in g]
            found.append({"start_min": i0 * interval_min,
                          "end_min": i1 * interval_min,
                          "duration_min": (i1 - i0 + 1) * interval_min,
                          "peak": max(temps), "trough": min(temps)})
    return found

def audit_interval(c, h, x, d):
    score = round((30 * c + 30 * h + 20 * x + 20 * d) / 100, 2)
    months = 12 if score >= 4.0 else 24 if score >= 3.0 else 36
    return score, months

# 1. Mean kinetic temperature
temps = [22, 24, 26, 30, 28, 23]
print(f"Arithmetic mean = {sum(temps)/len(temps):.2f} C, MKT = {mkt_c(temps):.2f} C")

# 2. Process capability
c, ppm = cpk(99.6, 1.1, 95.0, 105.0)
print(f"Cpk = {c:.2f}, expected out-of-spec = {ppm:.1f} ppm")

# 3. Success-run sample sizes
for conf, rel in ((0.95, 0.95), (0.95, 0.99), (0.90, 0.90)):
    print(f"Success-run n (confidence {conf:.2f}, reliability {rel:.2f}) = {success_run(conf, rel)}")

# 4. Identity-test sampling
for n in (10, 50, 100, 400):
    print(f"Containers received N={n}: identity samples = {identity_sample(n)}")

# 5. Passive shipper hold time
h = hold_hours(6.0, 200.0, 0.35, 30.0, 5.0)
need = 48 + 24
print(f"Shipper hold time = {h:.1f} h; required with dwell buffer = {need} h; adequate = {h >= need}")

# 6. Excursion detection on 15-minute logger data
readings = [4.1, 4.3, 4.6, 5.0, 5.4, 5.9, 6.5, 7.2, 7.9, 8.4, 8.9, 9.3,
            9.1, 8.6, 8.1, 7.6, 7.0, 6.4, 5.9, 5.5, 5.1, 4.8, 4.5, 4.3]
for e in excursions(readings, 2.0, 8.0, 15):
    print(f"Excursion: start={e['start_min']} min, end={e['end_min']} min, "
          f"duration={e['duration_min']} min, peak={e['peak']} C")
print(f"MKT of trip = {mkt_c(readings):.2f} C")

# 7. Risk-based audit interval
suppliers = {
    "API-Site-1": (5, 4, 5, 3),
    "CMO-Fill-2": (5, 2, 4, 2),
    "3PL-Cold-3": (4, 3, 3, 3),
    "Excip-4":    (2, 2, 2, 2),
    "Lab-5":      (4, 4, 3, 5),
}
for name, s in suppliers.items():
    score, months = audit_interval(*s)
    print(f"{name}: score={score:.2f} -> audit every {months} months")
```

**Output**

```text
Arithmetic mean = 25.50 C, MKT = 25.93 C
Cpk = 1.39, expected out-of-spec = 14.9 ppm
Success-run n (confidence 0.95, reliability 0.95) = 59
Success-run n (confidence 0.95, reliability 0.99) = 299
Success-run n (confidence 0.90, reliability 0.90) = 22
Containers received N=10: identity samples = 5
Containers received N=50: identity samples = 9
Containers received N=100: identity samples = 11
Containers received N=400: identity samples = 21
Shipper hold time = 38.1 h; required with dwell buffer = 72 h; adequate = False
Excursion: start=135 min, end=210 min, duration=90 min, peak=9.3 C
MKT of trip = 6.61 C
API-Site-1: score=4.30 -> audit every 12 months
CMO-Fill-2: score=3.30 -> audit every 24 months
3PL-Cold-3: score=3.30 -> audit every 24 months
Excip-4: score=2.00 -> audit every 36 months
Lab-5: score=4.00 -> audit every 12 months
```

The 90-minute excursion peaked at 9.3 °C against a 2–8 °C label range, even though the trip MKT was 6.61 °C (the arithmetic mean was 6.43 °C). MKT can look comfortable while a discrete excursion still requires a documented quality assessment, because stability conclusions are tied to specific time-and-temperature limits. The audit scoring weights (30/30/20/20) and interval bands are illustrative, and each organization should justify its own risk model.

### Risk and Resilience

| Risk | Typical Origin | Mitigations |
| --- | --- | --- |
| Data integrity failure | Site culture, uncontrolled systems, shared logins | Audit-trail review, access control, culture programs, unannounced audits |
| Contamination or mix-up | Shared equipment, poor segregation, inadequate cleaning | Health-based exposure limits, dedicated areas for high-risk products, line clearance |
| Inadequate investigation | Resource pressure, weak root cause methods | Training, escalation criteria, effectiveness checks |
| Supplier quality failure | Limited upstream visibility, weak qualification | Risk-based audits, identity testing, quality agreements, sub-tier disclosure |
| Temperature excursion | Unqualified lanes, packaging failure, handoff delays | Lane and packaging qualification, real-time monitoring, contingency stock |
| Diversion and falsification | Unauthorized trading partners, weak verification | Trading-partner checks, serialization, secure storage |
| Change-control failure | Unnotified supplier or process changes | Contractual notification periods, review of supplier change lists |
| Regulatory action at a site | Inspection findings | Monitoring of regulator databases, dual-qualified sites, safety stock |
| Documentation backlog | Release bottleneck | Review by exception, electronic batch records, parallel review |

**Key Points**

- Resilience measures such as second sources and buffer stock must themselves be GMP and GDP compliant and filed or authorized where required.
- Quality culture matters as much as procedures: management behavior, speaking-up channels, and response to bad news determine whether the system detects problems early.

### Case Studies

**Elixir sulfanilamide (1937) and the origins of modern controls.** A diethylene glycol–based liquid medicine caused over a hundred deaths in the United States and led to the 1938 Federal Food, Drug, and Cosmetic Act. Thalidomide's effects later led to the 1962 Kefauver–Harris amendments, and the first US GMP regulations followed in 1963. The lesson is that GMP evolved from system failures, which is why it focuses on prevention through controlled materials, processes, and records.

**Compounding pharmacy fungal meningitis outbreak (2012).** Contaminated injectable steroid products from a US compounding facility caused a multistate outbreak with many deaths and illnesses. It led to the Drug Quality and Security Act of 2013, which established oversight categories for compounders and the DSCSA supply chain security framework. The lesson is that sterile process control and traceability gaps can turn local failures into national events.

**Diethylene glycol and ethylene glycol in syrups (multiple events, including 2022).** WHO alerts linked contaminated oral liquid medicines to child deaths in several countries. **[Unverified]** Specific products, sources, and counts should be checked in WHO notices. The recurring lesson is that excipient supplier qualification and identity and purity testing on receipt are essential, and a Certificate of Analysis should not be relied on without verification.

**Data integrity enforcement against a generic manufacturer (2013).** A large generic manufacturer's US subsidiary pleaded guilty to felony charges related to data falsification and manufacturing failures at Indian sites, and agreed to substantial penalties. **[Unverified]** Confirm details from the US Department of Justice record. The lesson is that GMP compliance depends on trustworthy records, and a culture that rewards on-time reports over accurate ones creates systemic risk for every customer.

**Ultra-cold vaccine distribution (2020–2021).** COVID-19 mRNA vaccines required storage at very low temperatures for some presentations, which relied on dry-ice shippers, specialized freezers, and tracked, time-limited handling windows. The lesson is that GDP for novel products needs design-stage collaboration among manufacturer, carrier, and dispenser, including thermal packaging qualification, re-icing rules, and data logging.

**Nitrosamine impurities in sartan products (2018 onward).** NDMA detection in valsartan was linked to a process change at an API site, and recalls spread across many marketers sharing that API. Regulators required industry-wide nitrosamine risk assessments. The lesson is that change control and impurity risk assessment at tier 1 have market-wide effect.

### Implementation Checklist

1. Define the regulatory scope per product and market (GMP, GDP, serialization, controlled substances, special categories).
2. Map every node from supplier through patient, with licences, certificates, and inspection history.
3. Establish a PQS aligned to ICH Q10 with documented management review and risk management under ICH Q9(R1).
4. Execute quality agreements with every contract manufacturer, laboratory, 3PL, and carrier, allocating GMP and GDP tasks and change-notification duties.
5. Qualify suppliers through risk-based audits, with scoring and audit intervals justified in procedure.
6. Validate processes, methods, cleaning, utilities, and computerized systems, and maintain the validated state through change control.
7. Implement data integrity controls (ALCOA+, audit-trail review, access management) across laboratory, manufacturing, and distribution systems.
8. Define batch disposition rules, release authority, and the quality hand-off to distribution.
9. Map and monitor storage areas, qualify shippers and lanes against design temperature profiles, and set alarm and excursion procedures with MAH decision rights.
10. Implement serialization and trading-partner verification appropriate to each market.
11. Define complaint, returns, recall, and falsified-product procedures, and run mock recalls.
12. Track KPIs, trend deviations and excursions, and review at management meetings.
13. Maintain an inspection-readiness program, including regulator database monitoring and mock inspections.
14. Monitor regulatory changes and reassess procedures when guidance is revised.

### Common Pitfalls

- Treating GMP as a manufacturing-site matter and neglecting the quality oversight of distribution partners.
- Relying on supplier Certificates of Analysis without identity testing and validation of supplier reliability.
- Closing deviations with "human error" and no systemic analysis, leading to recurrence.
- Allowing temperature data to be stored but never reviewed, or reviewing only mean values and ignoring discrete excursions.
- Using unqualified packaging or lanes for cold-chain products, or qualifying only for mild seasons.
- Mixing quarantined, rejected, and released stock without enforced status control.
- Failing to notify the MAH or customer of changes at a subcontractor or sub-tier site.
- Assuming a licensed distributor automatically meets the product's labeled conditions.
- Treating data integrity as an IT issue instead of a behavioral and process issue.
- Writing quality agreements that omit timelines, subcontractor controls, or data ownership.
- Returning goods to saleable stock without documented storage history.
- Using a risk assessment tool as a formality instead of as input to decisions.

**Conclusion**

Good Manufacturing and Distribution Practice form a continuous quality chain: GMP establishes that a batch is made correctly and is fit for release, and GDP preserves that status through storage, transport, and delivery to the patient. Both rest on a quality system with documented procedures, validated processes and systems, trustworthy data, risk-based decisions, and clear accountability across tiers. In a multi-tier network, the focal firm keeps responsibility for the product and manages it through quality agreements, audits, shared data, and measured performance. Effective programs pair strong site-level compliance with oversight of partners, quantitative control of conditions such as temperature, and monitoring of regulatory and enforcement signals so that weaknesses are found by the organization before a regulator or a patient finds them.

**Related Topics**

- Quality agreement drafting and responsibility allocation
- Process validation lifecycle and continued process verification
- Data integrity governance and computerized system validation
- EU GMP Annex 1 contamination control strategy
- Temperature mapping and cold chain lane qualification
- Serialization, DSCSA interoperability, and EU FMD verification
- Supplier auditing and risk-based audit programs
- Recall execution, mock recalls, and reverse logistics
- Regulatory inspection readiness and response management
- Controlled substances and special-category distribution