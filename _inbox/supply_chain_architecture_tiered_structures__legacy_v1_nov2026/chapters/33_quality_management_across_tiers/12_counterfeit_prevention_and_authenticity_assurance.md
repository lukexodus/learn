## Counterfeit Prevention and Authenticity Assurance


### Learning Path and Prerequisites

**We need vocabulary first** because counterfeit controls are decisions about *provenance* (where something came from) and *evidence* (what proves it). Without terms like OCM, chain of custody, and nonconformance, the topic looks like generic inspection. The progression is:

1. **Level 0, Vocabulary:** counterfeit versus related terms, tiers, provenance, traceability.
2. **Level 1, Threat understanding:** counterfeit types and how tiered structures create entry points.
3. **Level 2, Prevention:** governance, risk-based sourcing, supplier flow-down, and authenticity-by-design technologies.
4. **Level 3, Detection and response:** inspection and test, quantitative reasoning, incident handling.
5. **Level 4, Multi-tier orchestration:** extending assurance past Tier 1, plus metrics and cost models.

If a Level 0 term is unclear, pause there. Confusion later usually traces to a weak foundation here.

#### Level 0: Prerequisite Vocabulary

| Term | Plain-language definition | Why it matters here |
| --- | --- | --- |
| Tiered supply chain | A hierarchy where the OEM (original equipment manufacturer, the brand owner doing final assembly) buys from Tier 1 suppliers, Tier 1 buys from Tier 2, and so on. | Counterfeits can enter at any tier but surface downstream. |
| OCM | Original Component Manufacturer: the company that designed and made a part. | The root of trust for provenance. |
| Authorized (franchised) distributor | A reseller with a contractual relationship with the OCM. | Parts from here carry the OCM's chain of custody. |
| Independent distributor / broker | A reseller with no OCM authorization, often buying from surplus or the open market. | Highest exposure channel. |
| Counterfeit | A copy, imitation, or misrepresented item made or sold with intent to deceive about its origin, identity, or quality. | The core threat. Intent distinguishes it from ordinary defects. |
| Suspect counterfeit | An item with indicators of being counterfeit that has not been confirmed. | Formal language matters for legal and reputational reasons. |
| Nonconformance | Any item failing a stated requirement, with no implied intent. | A counterfeit is a nonconformance, but most nonconformances are not counterfeit. |
| Grey market | Genuine goods sold outside the OCM's authorized channels. | Authentic but with weak provenance, so it carries elevated risk. |
| Falsified / substandard | WHO's terminology for medical products: falsified means deliberately misrepresented, substandard means failing quality standards. | Pharmaceutical analogues of counterfeit and nonconforming. |
| Provenance | Documented origin and ownership history of an item. | What authenticity assurance tries to prove. |
| Chain of custody | An unbroken record of every party that held the item. | A single gap breaks assurance. |
| Traceability | Ability to link an item to its lot, source, and downstream use. | Enables both prevention and containment. |
| Flow-down | Passing a customer's requirements to one's own suppliers through contracts. | How OEM anti-counterfeit rules reach Tier 2 and Tier 3. |
| SQE | Supplier Quality Engineer: the customer-side engineer who qualifies, audits, and monitors suppliers. | Primary owner of supplier-side controls. |
| CoC | Certificate of Conformance: a supplier's statement that goods meet requirements. | Easy to forge, so insufficient alone. |
| MRB | Material Review Board: the cross-functional group that dispositions nonconforming material. | Decides fate of suspect items. |
| DMSMS | Diminishing Manufacturing Sources and Material Shortages: parts becoming obsolete or scarce. | A principal driver of open-market buying. |
| GIDEP | Government-Industry Data Exchange Program: a US platform for sharing nonconformance and suspect-counterfeit reports. | A reporting channel in defense and aerospace. |
| 8D | Eight Disciplines: a structured corrective-action report. | Used to document root cause after an incident. |

**Checkpoint 0.** Without looking back, explain why a grey-market part is not a counterfeit, yet is still treated as higher risk than a part from an authorized distributor.

*Answer:* A grey-market part is genuinely made by the OCM, so it is not an imitation. It was sold outside the authorized channel, so its storage, handling, and chain of custody are undocumented, and counterfeits can be mixed into the same channels.

---

### Concrete Scenario: How a Counterfeit Gets In

**Example** (hypothetical, for illustration):

An OEM builds industrial motor controllers. A Tier 1 supplier assembles the control board. A Tier 2 contract manufacturer (EMS) buys components and places them on the board. A memory chip on the board goes end-of-life.

1. The EMS buyer faces a 10-month lead time at authorized distributors. The production line will stop in six weeks.
2. A broker offers 2,000 units at 60% of the last known price, with a Certificate of Conformance and a plausible date code.
3. Receiving inspection does a visual check and a room-temperature functional test on 20 units. All pass.
4. The boards ship. Months later, units fail in hot environments. Investigation reveals the chips were commercial-temperature-grade parts remarked as industrial-grade.
5. The OEM issues a corrective-action request to the Tier 1 supplier. The Tier 1 SQE traces the part to the EMS purchase and finds that the EMS had no policy restricting open-market buys.
6. The OEM bears warranty cost, brand damage, and a field campaign.

**Principles extracted from the scenario:**

- Counterfeit risk enters through **purchasing decisions** (channel choice under shortage pressure), not just manufacturing errors.
- A passing functional test at room temperature does not prove the part meets its full rated specification.
- Documentation (CoC, date codes) is forgeable. It is evidence, not proof.
- The failure appears far downstream and late. Cost grows with distance from the source.
- Accountability flows through contracts, so flow-down to the EMS was the real control point.

---

### Threat Landscape

#### Counterfeit Types

The following categories are commonly used in industry guidance for electronic parts, and similar logic applies to other goods:

| Type | Description | Typical detection clue |
| --- | --- | --- |
| Recycled / reclaimed | Used parts harvested from scrap or e-waste, cleaned, and resold as new | Worn or re-tinned leads, board residue, heat-damaged packaging |
| Remarked | Original part with its marking changed (grade, speed, temperature range, manufacturer) | Marking differs in font, depth, or permanence from the OCM norm |
| Resurfaced ("blacktopped") | Package surface re-coated to hide original markings | Surface texture inconsistent, solvent affects coating |
| Cloned | Unauthorized copy of an OCM design from reverse engineering | Internal die or architecture differs from OCM reference |
| Overproduced | Genuine process, but made beyond authorized quantity by a contract manufacturer and sold outside control | Often hard to distinguish physically, so provenance records matter most |
| Rejected / out-of-spec | Parts that failed OCM quality gates and were diverted to the market | Electrical test failures at limits |
| Forged documentation | Fake CoCs, test reports, mill certificates, or labels | Inconsistent lot data, wrong format, no traceability to OCM |
| Counterfeit packaging / labels | Fake reels, trays, moisture-barrier bags, or authentication marks | Poor print, wrong barcode structure, packaging inconsistent with OCM conventions |
| Tampered | Genuine item deliberately modified (for example, malicious hardware or firmware changes) | Often undetectable by visual inspection |

**Key Points**

- The type determines the detection method. Overproduced parts may pass every physical test, so provenance becomes the main control.
- Counterfeiting is not limited to electronics. Materials with falsified mill test reports, fasteners with fake grade marks, falsified pharmaceuticals, counterfeit batteries, and unsigned or tampered firmware all share the same logic.

#### Product Domains

| Domain | Typical counterfeit forms | Primary assurance approach |
| --- | --- | --- |
| Electronic components | Remarked, recycled, cloned, overproduced | Authorized sourcing, test, traceability |
| Metals and fasteners | Wrong alloy or grade, falsified mill test reports | Positive material identification, certificate verification |
| Pharmaceuticals | Falsified or diverted medicines | Serialization, verification at dispensing |
| Medical devices | Imitation devices, falsified labeling | Unique device identification, controlled distribution |
| Consumables and accessories | Imitation batteries, chargers, cartridges | Cryptographic authentication chips, secure packaging |
| Software and firmware | Unsigned, cloned, or tampered code | Code signing, secure boot, software bill of materials |

#### Why Tiered Structures Amplify the Risk

- **Opacity:** the OEM often cannot see Tier 2 or Tier 3 purchasing decisions.
- **Compounding exposure:** each tier is another point where a spot buy or a forged certificate can enter.
- **Shortage pressure:** obsolescence and allocation push buyers to the open market.
- **Price pressure:** cost-focused buyers are attracted to below-market offers, which are themselves a warning sign.
- **Diffused accountability:** each tier assumes the one above or below has checked.
- **Documentation hand-offs:** a forged certificate gets passed along as trusted paper.

#### Sourcing Channel Trust Spectrum

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="svgtitle2">
<title id="svgtitle2">Sourcing Channel Trust Spectrum (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Sourcing Channel Trust Spectrum (svg_diagram)</text>
<rect x="20" y="55" width="165" height="110" rx="6" fill="#e6f6ec" stroke="#2f855a" stroke-width="1.5" />
<text x="102" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">OCM</text>
<text x="102" y="104" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Original manufacturer</text>
<text x="102" y="122" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Direct purchase</text>
<text x="102" y="148" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Lowest exposure</text>
<rect x="205" y="55" width="165" height="110" rx="6" fill="#f0f7e0" stroke="#6b8e23" stroke-width="1.5" />
<text x="287" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Authorized</text>
<text x="287" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Distributor</text>
<text x="287" y="122" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Contractual OCM link</text>
<text x="287" y="148" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Low exposure</text>
<rect x="390" y="55" width="165" height="110" rx="6" fill="#fff4d6" stroke="#b7791f" stroke-width="1.5" />
<text x="472" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Independent</text>
<text x="472" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Distributor</text>
<text x="472" y="122" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">No OCM authorization</text>
<text x="472" y="148" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Elevated exposure</text>
<rect x="575" y="55" width="165" height="110" rx="6" fill="#fde8e8" stroke="#c53030" stroke-width="1.5" />
<text x="657" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Broker /</text>
<text x="657" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Open Market</text>
<text x="657" y="122" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Unknown provenance</text>
<text x="657" y="148" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Highest exposure</text>
<text x="380" y="190" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Increasing counterfeit exposure and required verification effort</text>
<line x1="30" y1="200" x2="735" y2="200" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead2)" />
<rect x="20" y="218" width="165" height="60" rx="5" fill="#f7f7f7" stroke="#888888" stroke-width="1" />
<text x="102" y="242" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Receiving inspection</text>
<text x="102" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">and record review</text>
<rect x="205" y="218" width="165" height="60" rx="5" fill="#f7f7f7" stroke="#888888" stroke-width="1" />
<text x="287" y="242" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Verify authorization</text>
<text x="287" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">and traceability</text>
<rect x="390" y="218" width="165" height="60" rx="5" fill="#f7f7f7" stroke="#888888" stroke-width="1" />
<text x="472" y="242" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Supplier audit plus</text>
<text x="472" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">risk-based lab testing</text>
<rect x="575" y="218" width="165" height="60" rx="5" fill="#f7f7f7" stroke="#888888" stroke-width="1" />
<text x="657" y="242" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Exception approval,</text>
<text x="657" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">full test, enhanced records</text>
<text x="20" y="310" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Top row: sourcing channel. Bottom row: typical verification response. Exact policies are organization-specific.</text>
</svg>

**Checkpoint 1.** A buyer reports that an independent distributor's price is 40% below the authorized price and offers a clean Certificate of Conformance. Name two reasons this should increase, not decrease, suspicion.

*Possible answers:* an unusually low price is a recognized indicator of recycled, rejected, or counterfeit stock. The certificate is the easiest artifact to forge and does not prove OCM traceability. Authorized channels rarely sell below the OCM's own pricing.

---

### Governance Framework

#### Counterfeit Prevention Plan

A **Counterfeit Prevention Plan** (CPP) is a documented, organization-wide set of policies and procedures. Elements commonly drawn from SAE AS5553 and similar guidance:

| Element | Content |
| --- | --- |
| Scope and policy | Which products, commodities, and sites are covered, and management commitment |
| Roles and responsibilities | Procurement, SQE, receiving inspection, design engineering, quality assurance, legal, MRB |
| Training | Awareness for buyers, inspectors, engineers, and supplier-facing staff |
| Purchasing controls | Preferred-source rules, approved supplier lists, exception approval workflow |
| Supplier selection and monitoring | Qualification criteria, audits, performance history |
| Obsolescence and shortage management | Lifecycle forecasting, lifetime buys, last-time buys, redesign options |
| Flow-down | Contract clauses to all relevant sub-tiers |
| Inspection and test | Risk-based incoming verification and laboratory testing |
| Traceability and records | Lot, date code, serial, and custody records with retention periods |
| Reporting | Internal reporting, customer notification, external databases, authorities |
| Quarantine and disposition | Isolation, evidence preservation, controlled disposal |
| Audit and continuous improvement | Internal audits, effectiveness reviews, lessons learned |

#### Standards and Regulatory Reference Points

Requirements vary by industry, customer, and jurisdiction. The references below are commonly used starting points, and the current revision of each should be confirmed before use. This content is not legal advice.

| Reference | Relevance |
| --- | --- |
| SAE AS5553 | Counterfeit electronic parts: avoidance, detection, mitigation, and disposition (for users of parts) |
| SAE AS6081 | Counterfeit electronic parts avoidance for distributors |
| SAE AS6496 | Counterfeit parts avoidance for authorized/franchised distribution |
| SAE AS6171 | Test methods for suspect counterfeit electrical, electronic, and electromechanical parts |
| SAE AS6174 | Counterfeit materiel: assuring acquisition of authentic and conforming materiel |
| IDEA-STD-1010 | Acceptability of electronic components distributed on the open market (visual inspection criteria) |
| AS9100 series | Aerospace quality systems. AS9100D includes a clause on prevention of counterfeit parts (8.1.4) |
| DFARS 252.246-7007 / 252.246-7008 | US defense contractor counterfeit electronic part detection and avoidance system, and sources of electronic parts, originating from Section 818 of the FY2012 NDAA |
| FAR 52.246-26 | US federal clause on reporting nonconforming items |
| FAA Advisory Circular 21-29 | Guidance on detecting and reporting suspected unapproved parts in civil aviation |
| ISO 12931 | Performance criteria for authentication solutions against counterfeiting of material goods |
| ISO 22380 / 22381 / 22383 | Brand protection and product fraud risk, interoperability of object identification systems, and selection of authentication solutions |
| ISO 28000 | Supply chain security management systems |
| NIST SP 800-53 (control SR-11) and SP 800-161 | Component authenticity and cybersecurity supply chain risk management |
| US DSCSA and EU Falsified Medicines Directive (2011/62/EU) with Delegated Regulation 2016/161 | Pharmaceutical serialization, verification, and tracing |
| GS1 standards (GTIN, application identifiers, EPCIS) | Identification and event-capture data standards used in serialization and tracking |

**Key Points**

- Many requirements are written for a specific sector, such as defense or pharma, but the control logic is transferable.
- Customer-specific requirements often add or override general standards, so always check the contract.

#### Roles Across Tiers

| Role | Counterfeit-related responsibility |
| --- | --- |
| OEM SQE | Sets requirements, audits Tier 1, approves exceptions for critical items |
| Tier 1 SQE | Flows requirements down, qualifies and audits Tier 2, reviews sub-tier purchasing practices |
| Procurement | Enforces approved-source rules, escalates unusual offers |
| Receiving inspection | Verifies packaging, labels, documentation, and executes the test plan |
| Design engineering | Reduces exposure by design: avoid single-source obsolete parts, plan for lifecycle |
| Legal / compliance | Advises on reporting duties, supplier communication, and evidence handling |
| MRB | Dispositions suspect material |

---

### Risk-Based Sourcing

#### Source Trust Hierarchy

Buyers should follow a documented hierarchy and justify every step down from the top:

1. Buy from the OCM.
2. Buy from an OCM-authorized distributor.
3. Buy from an authorized aftermarket manufacturer, where available (an entity authorized to produce discontinued parts).
4. Buy from an independent distributor on the approved list, only through a formal exception process.
5. Buy from a broker or unknown source, normally prohibited, or permitted only with executive-level approval and maximum verification.

#### Illustrative Risk Scoring Model

This is a teaching model, not an industry standard. Score each factor from 1 (low risk) to 5 (high risk):

$$R = \sum_{i=1}^{n} w_i s_i, \qquad \sum_i w_i = 1$$

**Example:**

| Factor | Weight $w_i$ | Score $s_i$ | $w_i s_i$ |
| --- | --- | --- | --- |
| Source channel (broker = 5) | 0.30 | 5 | 1.50 |
| Part susceptibility (obsolete, high-demand, high-value) | 0.20 | 4 | 0.80 |
| Consequence of failure (safety, regulatory) | 0.25 | 5 | 1.25 |
| Documentation and traceability gaps | 0.15 | 3 | 0.45 |
| Supplier history | 0.10 | 2 | 0.20 |

**Output:** $R = 4.20$. With an organization-defined policy such as "$R \ge 4.0$ requires executive exception approval plus a full laboratory test plan," this purchase would escalate. The threshold is a policy choice, not a standard.

#### Sourcing Decision Flow

```mermaid
flowchart TD
    A["Part or material requirement"] --> B{"Available from OCM or authorized source within need date?"}
    B -- "Yes" --> C["Buy authorized and retain traceability documents"]
    B -- "No" --> D["Engineering and quality exception request"]
    D --> E{"Alternatives: redesign, equivalent, authorized aftermarket?"}
    E -- "Yes" --> C
    E -- "No" --> F["Select independent distributor from approved list"]
    F --> G["Build risk-based test plan"]
    G --> H{"Documents and tests pass?"}
    H -- "Yes" --> I["Release with enhanced records"]
    H -- "No" --> J["Quarantine and run suspect-counterfeit procedure"]
    C --> K["Receiving inspection"]
    K --> L{"Anomaly found?"}
    L -- "No" --> M["Release to production"]
    L -- "Yes" --> J
    I --> M
```

#### Reducing Exposure at the Source (Obsolescence Management)

Most open-market buying is a symptom of poor lifecycle planning. Preventive tactics:

- Monitor OCM product-change and end-of-life notices.
- Screen new designs for single-source and near-end-of-life parts.
- Place lifetime buys through authorized channels before discontinuation.
- Qualify second sources and pre-approved substitutes.
- Maintain buffer stock for high-risk items, balanced against shelf-life limits.
- Include counterfeit risk in design reviews.

**Checkpoint 2.** A part has a 12-month lead time at authorized sources, and production stops in 8 weeks. Name three actions *other than* buying from a broker.

*Possible answers:* ask the OCM about allocation or expedited release; query multiple authorized distributors for inventory; check for authorized aftermarket manufacturers; evaluate a qualified equivalent part or redesign; consider the OCM-authorized excess inventory programs; adjust the production schedule.

---

### Supplier Qualification and Flow-Down

#### Distributor and Supplier Assessment Checklist

| Area | What to verify |
| --- | --- |
| Authorization | Written OCM authorization status, confirmed directly with the OCM |
| Quality system | Relevant certifications and a counterfeit avoidance policy aligned to a recognized standard |
| Purchasing practices | Sources used, due diligence on upstream suppliers, willingness to disclose OCM or authorized source |
| Traceability | Ability to supply lot, date code, and custody documents back to the OCM |
| Storage and handling | Moisture control, ESD control, segregation of returned or recycled stock |
| Inspection and test capability | In-house or accredited lab access, with documented procedures |
| Personnel | Training records, competence in visual inspection criteria |
| Performance history | Past nonconformances, reports in industry databases, corrective-action responsiveness |
| Reporting culture | Willingness to report suspect items and cooperate in investigations |

#### Documentation Authenticity Checks

- Verify the CoC independently with the named issuer where possible, not with contact details printed on the document itself.
- Cross-check date and lot codes against OCM production information, if the OCM can confirm them.
- Check that label formats, barcode structures, and packaging conventions match the OCM's known practice.
- For materials, confirm that heat or lot numbers on mill certificates match markings on the material, and that the certificate type matches the contract (for example, EN 10204 inspection documents range from type 2.1 declaration of compliance to type 3.1 and 3.2 certificates that involve inspection representatives).
- Treat missing, inconsistent, or re-issued documents as indicators.

#### Flow-Down Clause Template

```text
COUNTERFEIT PREVENTION FLOW-DOWN (illustrative; legal review required)

1. Supplier shall purchase parts and materials only from the OCM or
   OCM-authorized sources, unless the Buyer approves an exception in writing
   before purchase.
2. Supplier shall provide traceability to the OCM (lot/date code, original
   invoice or authorized-distributor documentation) for each delivery.
3. Supplier shall maintain a documented counterfeit prevention program
   consistent with [named standard/requirement] and flow equivalent
   requirements to all sub-tier suppliers.
4. Supplier shall notify Buyer within [X] business days of any suspect or
   confirmed counterfeit item, and shall quarantine affected inventory.
5. Supplier shall not return suspect items to any source without Buyer's
   written consent, and shall preserve items and records as evidence.
6. Supplier is responsible for [cost recovery terms] arising from delivery
   of counterfeit items, including investigation, replacement, and rework.
7. Buyer and its customers retain the right to audit Supplier and
   sub-tier facilities and records relevant to this clause.
```

**Key Points**

- Requirements must be flowed down by contract at every tier, with equivalent audit rights.
- Quality agreements should spell out who owns containment and cost recovery when counterfeit items escape.
- Placement of a Resident Engineer (a customer engineer embedded at a supplier site) can support verification at high-risk suppliers, but contractual access and authority limits should be defined first.

---

### Detection: Inspection and Test

#### Principles

1. **Tests produce evidence of suspicion or consistency, not proof of authenticity.** A part that passes every test could still be an overproduced or high-quality clone.
2. **Provenance first, testing second.** Documented chain of custody to the OCM is the strongest assurance. Testing compensates when provenance is weak.
3. **Sequence from non-destructive to destructive,** and from low cost to high cost, stopping or escalating based on findings.
4. **Sample representatively.** Sample across reels, trays, and date codes so that mixed lots are not missed.
5. **Match the test depth to risk,** using a graded approach such as the risk-based test sequences in SAE AS6171.

#### Test Methods for Electronic Parts

| Method | What it can reveal | Limitations |
| --- | --- | --- |
| Packaging, label, and documentation review | Fake labels, wrong barcode structure, missing humidity indicators, tampered seals | Skilled forgeries can look correct |
| External visual inspection under magnification | Resurfacing, sanding, inconsistent marking, lead wear, scratches, mold anomalies | Operator-dependent, and high-quality remarks may pass |
| Marking permanency / solvent tests | Ink or overcoat that dissolves or smears | Can damage markings, so used on samples |
| Dimensional and weight measurement | Deviations from OCM datasheet | Requires reference data |
| X-ray radiography | Die size, bond-wire pattern, lead frame, missing or mismatched die | Needs known-good reference, and clones with similar internals are harder |
| X-ray fluorescence (XRF) | Lead-finish composition, restricted-substance presence | Surface technique, and finish may vary legitimately by lot |
| Scanning acoustic microscopy | Internal delamination, thermal or reflow damage | Indicates handling history, not authenticity by itself |
| Decapsulation / delid and internal die inspection | Die markings, OCM logo, die revision | Destructive and costly |
| SEM / EDS | Material composition and microstructure | Specialist equipment, high cost |
| Electrical testing (parametric, functional, temperature extremes) | Remarked grade, out-of-spec or reclaimed parts | Functional clones may pass basic tests, and room-temperature-only tests miss downgrades |

#### Test Methods for Materials and Fasteners

| Method | Purpose |
| --- | --- |
| Positive material identification (handheld XRF or optical emission spectroscopy) | Verify alloy composition against specification |
| Hardness and mechanical testing | Verify strength grade |
| Chemical analysis and metallography | Confirm composition and microstructure |
| Marking and head-mark inspection | Check manufacturer identification and grade marks against the applicable standard |
| Certificate authentication | Match heat or lot numbers and test values to the physical lot |

#### Incoming Inspection Checklist (Electronic Parts)

```text
[ ] Purchase source recorded and matches approved-source rule
[ ] Exception approval attached (if non-authorized source)
[ ] Packing list, invoice, CoC, and OCM traceability reviewed
[ ] Packaging intact: seals, moisture-barrier bag, humidity indicator, ESD bag
[ ] Label content and barcode structure consistent with OCM convention
[ ] Date and lot codes consistent across parts, reels, and paperwork
[ ] Visual inspection per applicable criteria completed, photos retained
[ ] Test plan executed per risk level, results recorded
[ ] Anomalies escalated to MRB; suspect lots quarantined
```

#### Quantitative Reasoning

##### Sample Size for Detecting at Least One Counterfeit

If a fraction $p$ of a large lot is counterfeit and $n$ parts are drawn independently, the probability of drawing at least one counterfeit is $1-(1-p)^n$. To reach confidence $C$:

$$n \ge \frac{\ln(1-C)}{\ln(1-p)}$$

**Example:** confidence $C = 0.95$.

- For $p = 0.05$: $n \ge \frac{\ln 0.05}{\ln 0.95} \approx 58.4$, so $n = 59$.
- For $p = 0.01$: $n \ge \frac{\ln 0.05}{\ln 0.99} \approx 298.1$, so $n = 299$.

**Output:** detecting a 1% counterfeit rate with 95% confidence needs about 299 samples, and destructive tests at that sample size are rarely practical. For small lots, the hypergeometric distribution replaces this approximation. For this reason sampling alone is weak protection against low-rate contamination, and the provenance controls above carry the main load.

##### What a Positive Screen Actually Means

Let $\pi$ be the prior probability that a lot is counterfeit, $Se$ the test's sensitivity (probability of flagging a counterfeit), and $Sp$ its specificity (probability of passing a genuine part). The probability a flagged lot is truly counterfeit is:

$$PPV = \frac{Se\cdot \pi}{Se\cdot \pi + (1-Sp)(1-\pi)}$$

**Example (illustrative assumptions):** $\pi = 0.02$, $Se = 0.90$, $Sp = 0.95$.

$$PPV = \frac{0.90 \times 0.02}{0.90 \times 0.02 + 0.05 \times 0.98} = \frac{0.018}{0.067} \approx 0.269$$

**Output:** only about 27% of flagged lots are truly counterfeit, because the prior is low. A screening failure should therefore be labeled **suspect** and sent to confirmatory testing, not declared counterfeit.

**Follow-up:** apply a second test with $Se_2 = 0.95$ and $Sp_2 = 0.98$ to a flagged lot, assuming the tests are conditionally independent (an assumption that may not hold in practice). The prior odds for this step are $0.269/0.731 \approx 0.368$, and the likelihood ratio of a positive is $0.95/0.02 = 47.5$. Posterior odds are $0.368 \times 47.5 \approx 17.5$, so the probability is $17.5/18.5 \approx 0.946$. Two independent positive results move the probability from about 27% to about 95%.

**Checkpoint 3.** A lot passes visual inspection, X-ray, and electrical testing at room temperature. Can the buyer conclude the lot is authentic? Name one reason it might not be.

*Answer:* No. Tests show consistency with expectations, not proof of authenticity. Overproduced parts from the genuine process can pass every physical test, and parts remarked from a lower grade can pass room-temperature tests while failing at rated temperature extremes.

---

### Authenticity Assurance by Design

Detection is reactive. **Authenticity assurance** builds verifiable identity into the product or its data so that authentication is a routine step, not a forensic one.

#### Technology Taxonomy

| Category | Examples | Verified by | Main weakness |
| --- | --- | --- | --- |
| Overt features | Holograms, color-shifting inks, security threads | Anyone, by eye | Copied by skilled counterfeiters |
| Covert features | Microtext, UV or IR fluorescent inks | Simple tools | Features can be discovered and replicated |
| Forensic markers | Chemical taggants, isotopic markers, DNA taggants | Laboratory | Cost, turnaround, lab availability |
| Digital identity | Unique serial numbers, 2D barcodes, RFID/NFC tags with server-side lookup | Database check | Clonable if the code alone is trusted without server logic |
| Cryptographic authentication | Secure elements with embedded keys and challenge-response | Verifier with trusted root | Key management, integration cost |
| Intrinsic fingerprints | Physically Unclonable Functions (PUFs) in chips, surface microstructure signatures | Measurement and matching | Environmental drift, enrollment infrastructure |
| Tamper-evident packaging | Seals, destructible labels | Visual inspection | Resealing skill, and it protects the package, not the contents |

#### Serialization and Digital Identity

A **serial number** is a unique identifier per item. For it to authenticate, a trusted registry must record which serials the OCM issued and their status.

**Example** (illustrative GS1 Digital Link form, with placeholder values). GS1 application identifiers include (01) GTIN, (10) batch or lot, (17) expiry date, and (21) serial number:

```text
https://id.example.com/01/09506000134352/10/LOT42B/21/SN000187
```

Verification logic:

1. Scan the code and parse GTIN, lot, and serial.
2. Query the registry owner's verification service.
3. Registry responds: serial valid and unused, valid but already dispensed or sold, or unknown.
4. Duplicate, unknown, or already-consumed serials indicate suspect items.

**Pitfall:** a printed code can be copied onto a counterfeit. Serial verification works because the registry detects *duplicates and anomalies*, not because the code is secret. Higher-assurance schemes add cryptographic proof.

#### Cryptographic Challenge-Response (Conceptual)

A secure authentication chip holds a private key that never leaves the chip. The verifier sends a random challenge, and only the genuine chip can sign it:

```python
import os
from cryptography import x509
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.exceptions import InvalidSignature

def verify_device(device, trusted_roots):
    nonce = os.urandom(32)                      # fresh random challenge
    cert_der, signature = device.respond(nonce) # hardware-specific call
    cert = x509.load_der_x509_certificate(cert_der)

    # 1. Validate the certificate chain to a trusted OCM root (omitted here).
    # 2. Check revocation status and the serial against the OCM registry (omitted).

    try:
        cert.public_key().verify(signature, nonce, ec.ECDSA(hashes.SHA256()))
    except InvalidSignature:
        return False
    return True
```

**Key Points**

- A fresh nonce prevents replay of an earlier valid response.
- Security depends on key protection in manufacturing, certificate management, and revocation, which are operational controls beyond this snippet.
- Library APIs and hardware interfaces vary, so treat this as a conceptual sketch.

#### Provenance Ledgers

Shared ledgers (including blockchain-based systems) can record custody events in a tamper-evident log. Their value is in making records auditable and hard to rewrite. They do not by themselves prove that the *physical* item matches the record, because a counterfeit item can be paired with a legitimate-looking entry if the entry point is not controlled. The strength of any ledger depends on the integrity of the data entered and the binding between the item and its identity (for example, a cryptographic tag). Effectiveness in specific deployments varies and should be evaluated per case [Unverified].

#### Software and Firmware Authenticity

- **Code signing:** vendors sign binaries so devices and users can verify origin and integrity.
- **Secure boot:** hardware verifies each stage of boot software against a trusted root before running it.
- **Software Bill of Materials (SBOM):** a machine-readable inventory of components in a software product, supporting provenance review.
- **Update channel integrity:** signed, versioned updates with rollback protection.
- Control families such as NIST SP 800-53 SR-11 (component authenticity) frame these as supply chain controls.

#### Selecting an Authentication Solution

Evaluation criteria commonly used (compare with ISO 12931 and ISO 22383):

| Criterion | Question |
| --- | --- |
| Security level | How hard is it to clone or defeat, and how fast could that happen? |
| Verifiability | Who can verify it (consumer, inspector, lab) and with what equipment? |
| Cost per unit and at scale | Does cost fit the product value? |
| Durability | Does it survive process steps, handling, and lifetime conditions? |
| Interoperability | Does it work across tiers and with standard identifiers? |
| Governance | Who owns the keys, registry, and dispute process? |
| Privacy and compliance | Does it expose sensitive data or conflict with regulation? |

Layered features (overt plus covert plus digital) are generally preferred over a single feature, because defeating all layers raises the counterfeiter's cost [Inference].

---

### Traceability and Chain of Custody Across Tiers

#### Traceability Record Model

| Field | Purpose |
| --- | --- |
| Part number and OCM identity | What the item is and who made it |
| Lot code, date code, serial number (as applicable) | Granularity of identification |
| Source transaction (supplier, order, invoice, date) | Who sold it |
| Custody events (receipt, storage, transfer, test, installation) | Chain of custody |
| Documents (CoC, test reports, mill certificates, OCM authorization proof) | Evidence package |
| Verification results | Inspection and test outcomes |
| Downstream usage (assembly lot, product serial, customer shipment) | Enables trace-forward |

**Example** (illustrative record):

```json
{
  "part_number": "MCU-1234-IND",
  "ocm": "ExampleSemi Inc.",
  "lot_code": "L2431A",
  "date_code": "2431",
  "source": {"supplier": "Example Authorized Distribution", "invoice": "INV-88231"},
  "evidence": ["OCM_traceability_cert.pdf", "packing_list.pdf"],
  "custody_events": [
    {"event": "received", "site": "EMS-Plant-2", "timestamp": "2026-09-14T08:12:00Z"},
    {"event": "inspected", "result": "pass", "timestamp": "2026-09-14T10:40:00Z"},
    {"event": "installed", "assembly_serial": "BRD-004591", "timestamp": "2026-09-16T13:05:00Z"}
  ]
}
```

#### Event-Based Tracking

GS1's EPCIS standard defines a common format for capturing and sharing supply chain events (what, where, when, why). Standardized events let multiple tiers exchange custody data without custom integrations. Adoption levels vary by industry.

#### Trace-Back and Trace-Forward

- **Trace-back:** from a suspect item, identify its source lot, supplier, and upstream suppliers.
- **Trace-forward:** from a suspect lot, identify every assembly, product serial, and customer shipment that received it.

Both directions are needed. Trace-back finds the entry point, and trace-forward scopes containment.

#### Tier Compounding of Assurance (Simplified Model)

If each tier $t$ has a probability $a_t$ of not introducing a counterfeit into the flow, and events are independent, the probability that the end item is free of counterfeit content is:

$$P_{authentic} = \prod_{t} a_t$$

**Example (illustrative assumptions):** Tier 3 at 0.999, Tier 2 at 0.995, Tier 1 at 0.998.

$$0.999 \times 0.995 \times 0.998 \approx 0.992$$

**Output:** about 0.8% residual exposure, even though each tier looks strong individually. Real chains differ, since screening at each tier can remove contamination, but the model shows why assurance must extend to sub-tiers and why a gap at a single tier matters.

---

### Incident Response

#### Handling a Suspect Counterfeit

| Stage | Actions |
| --- | --- |
| 1. Detect | Anomaly found at receiving, test, assembly, or field return |
| 2. Quarantine | Isolate affected stock physically and in the inventory system, and block use |
| 3. Preserve evidence | Retain items, packaging, labels, documents, and photos with chain-of-custody records |
| 4. Verify | Confirmatory laboratory analysis, and comparison with OCM reference where possible |
| 5. Notify | Internal management, affected customers, the OCM, and external parties as required by contract and law (for example, GIDEP, regulators, or law enforcement, depending on sector and jurisdiction) |
| 6. Scope | Trace-forward to find all affected assemblies and shipments, and trace-back to the entry point |
| 7. Contain | Stop shipment, recall or retrofit as needed, and replace with authentic parts |
| 8. Root cause | Determine how the item entered, and why controls failed to stop it (both the entry cause and the detection cause) |
| 9. Corrective action | Update purchasing rules, supplier status, flow-down, training, and test plans |
| 10. Disposition | Retain as evidence or destroy under controlled procedure, and never return suspect items to the open market |

**Key Points**

- Use the term **suspect counterfeit** until confirmed. Premature accusations can create legal and commercial risk, so involve legal counsel before external statements.
- Do not return suspect items to the supplier without authorization, as this can recirculate them and destroy evidence.
- Reporting obligations vary by contract, sector, and jurisdiction, so confirm them in advance rather than during an incident.

#### Supplier Consequences

A graduated response is common: corrective-action request, enhanced verification, placement on a restricted or disqualified list, and contractual remedies including cost recovery. The OEM may also require sub-tier actions, such as disqualifying a Tier 2 source, as a condition of continued business.

---

### Metrics and Cost Model

#### Metrics

| Metric | Insight |
| --- | --- |
| Share of spend from OCM or authorized sources | Exposure trend |
| Number and value of exception purchases | Shortage pressure and policy discipline |
| Percent of exception lots with full documentation and testing | Control compliance |
| Suspect items detected per quarter, by source | Source risk ranking |
| Time from detection to quarantine | Responsiveness |
| Training coverage of buyers and inspectors | Culture |
| Obsolescence exposure (parts near end-of-life without a plan) | Leading risk indicator |
| Flow-down coverage (percent of relevant suppliers with signed clauses) | Tier reach |
| Audit finding closure rate | Program effectiveness |

#### Expected-Cost Model for Testing

Let $n$ be lots per year bought from non-authorized sources, $p$ the probability a lot contains counterfeits, $L$ the loss per undetected counterfeit lot, $c_t$ the test cost per lot, $d$ the probability testing detects a counterfeit lot, and $h$ the handling cost per detected lot.

$$E[C_{no\ test}] = n\,p\,L$$



$$E[C_{test}] = n\,c_t + n\,p\,(1-d)\,L + n\,p\,d\,h$$

**Example (all figures illustrative assumptions):** $n = 40$, $p = 0.02$, $L = \$500{,}000$, $c_t = \$3{,}000$, $d = 0.90$, $h = \$20{,}000$.

- $E[C_{no\ test}] = 40 \times 0.02 \times 500{,}000 = \$400{,}000$
- $E[C_{test}] = 120{,}000 + 40{,}000 + 14{,}400 = \$174{,}400$

**Output:** a net expected benefit of $225,600 per year from testing under these assumptions.

**Sensitivity:**

| Scenario | Expected cost with testing | Net benefit |
| --- | --- | --- |
| Baseline ($p = 0.02$, $d = 0.90$) | $174,400 | $225,600 |
| Weaker detection ($d = 0.60$) | $289,600 | $110,400 |
| Low-risk population ($p = 0.005$, $d = 0.90$) | $133,600 | $-33,600 |

**Conclusion of the model:** testing every lot is economical only when risk is high enough. At low prior risk, the same test program costs more than it saves, which is why testing intensity should be risk-tiered and why reducing $p$ through authorized sourcing is the most efficient lever. Intangible costs such as brand damage and safety consequences are excluded and may justify higher spending for critical items.

---

### Industry Variations

| Sector | Typical frameworks | Emphasis |
| --- | --- | --- |
| Aerospace and defense | AS9100 (clause 8.1.4), AS5553, AS6081, AS6171, DFARS 252.246-7007/7008, GIDEP, FAA AC 21-29 | Approved-source rules, test regimes, reporting, flow-down |
| Pharmaceuticals | US DSCSA, EU Falsified Medicines Directive and Delegated Regulation 2016/161, GS1 serialization | Package-level serialization, verification at dispensing, authorized trading partners |
| Medical devices | Unique Device Identification systems (US and EU) | Device identification, distribution control, labeling integrity |
| Automotive | General supplier-control clauses and customer-specific requirements | Part traceability, sourcing restrictions via contract, safety-critical part controls |
| Industrial metals and fasteners | Material specifications, EN 10204 certificates, positive material identification | Certificate authentication and material verification |
| Information technology | NIST SP 800-53 SR-11, SP 800-161, code signing, SBOM | Component and firmware authenticity |
| Consumer and luxury goods | ISO 22380 family, brand protection programs | Authentication features, market surveillance, enforcement |

Specific obligations and implementation deadlines (for example, phased pharmaceutical tracing requirements) change over time and differ by jurisdiction, so confirm current requirements before relying on this table.

---

### Anti-Patterns and Pitfalls

| Anti-pattern | Why it hurts | Mitigation |
| --- | --- | --- |
| Trusting the CoC alone | Certificates are easily forged | Require OCM traceability and independent verification |
| Price-driven source selection | Below-market offers are a recognized warning sign | Escalate anomalous offers, and compare to authorized pricing |
| Testing without a plan | Wrong tests give false comfort | Choose methods by counterfeit type and risk level |
| Room-temperature-only electrical test | Misses remarked grades and speed downgrades | Include rated-extreme tests for critical parts |
| Declaring "counterfeit" prematurely | Legal and commercial exposure | Use "suspect" until confirmed, and involve legal counsel |
| No flow-down beyond Tier 1 | Sub-tier purchases go uncontrolled | Contractual clauses, audit rights, and sub-tier visibility |
| Returning suspect parts to the broker | Recirculates counterfeits, destroys evidence | Quarantine and preserve |
| Treating authentication tech as a cure-all | Features get defeated or bypassed | Layered controls plus governance of keys and registries |
| Ignoring obsolescence | Drives desperate open-market buying | Proactive lifecycle management |
| Blame culture | Staff hide anomalies | Encourage early reporting and learning from incidents |
| Blockchain as proof of authenticity | Ledgers record claims, not physical truth | Bind physical identity to the record, and control data entry |

**Checkpoint 4.** (Synthesis) A Tier 1 supplier has a strong counterfeit program, but the OEM discovers a counterfeit capacitor traced to a Tier 3 distributor used by the Tier 2 contract manufacturer. List three actions across tiers.

*Possible answers:* quarantine and trace-forward all lots built with that capacitor lot; require the Tier 1 SQE to audit the Tier 2 purchasing practices and extend flow-down clauses to the Tier 2's sources; disqualify the Tier 3 distributor and require OCM-traceable sourcing; report as required by contract and law; update the OEM's flow-down requirements and, if warranted, deploy a Resident Engineer at the Tier 2 site for a time-boxed verification period.

---

### Practical Guidance Summary

**Key Points**

- Counterfeits enter through **purchasing channels and weak provenance**, so the primary control is sourcing from the OCM or authorized sources, supported by documented exception handling.
- **Documentation is evidence, not proof.** Tests show consistency, not authenticity, and overproduced parts can pass physical tests, so chain of custody is the strongest assurance.
- **Risk-tier everything:** channel, part susceptibility, and failure consequence set the depth of verification. Testing every lot is not economical when baseline risk is low.
- **Prevention beats detection.** Lifecycle management reduces shortage-driven buying, and authentication-by-design makes verification routine.
- In tiered chains, **assurance compounds across tiers**, so flow-down, traceability, audit rights, and sub-tier visibility are essential.
- Use **suspect** terminology until confirmation, preserve evidence, and follow sector-specific reporting duties.
- Requirements, thresholds, and revisions of the standards named here vary by industry, customer, and jurisdiction, and should be confirmed for the specific program.

**Conclusion**

Counterfeit prevention and authenticity assurance combine governance (policy, sourcing rules, flow-down), engineering (design for obsolescence, authentication features), verification (inspection, test, traceability), and response (quarantine, trace-forward, corrective action) into one risk-based system. Across tiers, the organization that controls contracts, data, and audit rights can turn an opaque, trust-based chain into one where authenticity is evidenced at every hand-off.

**Related Topics**

- Supplier Quality Agreements and Cost-Recovery Mechanisms
- Obsolescence and DMSMS Management
- Sub-Tier Visibility and Requirement Flow-Down
- Supplier Audits and Special Process Assessments
- Nonconforming Material Control and the Material Review Board
- Serialization, Unique Identification, and Track-and-Trace Data Standards
- Supply Chain Cybersecurity and Software Bill of Materials
- Risk-Based Incoming Inspection and Sampling Plans
- Chain of Custody Design and Evidence Handling
- Supplier Disqualification and Re-qualification Processes