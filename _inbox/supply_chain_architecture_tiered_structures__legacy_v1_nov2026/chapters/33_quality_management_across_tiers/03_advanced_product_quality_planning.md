## Advanced Product Quality Planning

<syllabot_broad_topic/>

### Overview and Scope

Advanced Product Quality Planning (APQP) is a structured, phase-gated framework for planning and launching new or changed products and processes so that customer requirements are met at start of production (SOP) and sustained afterwards. It converts customer needs into engineering requirements, a risk-analysed process, a validated production system and a plan for controlling that process, and it manages timing, responsibilities and evidence across functions and suppliers.

The framework originated in the automotive industry, where the Supplier Quality Requirements Task Force of Chrysler, Ford and General Motors issued an APQP and Control Plan reference manual in 1994. It is part of the automotive "Core Tools" (APQP, FMEA, MSA, SPC, PPAP and the Control Plan) and is referenced by the IATF 16949 quality management standard. Comparable disciplines exist elsewhere, for example AS9145 for aerospace and design-control and process-validation requirements for medical devices. Customer-specific requirements (CSRs) always take precedence over general guidance.

In a tiered supply chain, each tier is simultaneously a customer of the tier below and a supplier to the tier above. APQP therefore operates as a cascade: requirements flow down to sub-tier suppliers, and validated evidence (such as production part approval) flows back up.

**Key Points**

- APQP is a risk-management and prevention discipline. It front-loads effort into design and process planning, where changes are cheapest.
- The five phases overlap and are controlled by gate reviews, with defined inputs and outputs for each phase.
- The key evidence chain runs from customer requirements and special characteristics, through DFMEA and PFMEA, to the Control Plan, measurement system analysis, capability studies and production part approval (PPAP).
- In tiered structures, sub-tier approval must be sequenced ahead of the higher tier's own approval, so schedules for lower tiers finish earlier than they appear to need.
- APQP's value comes from execution quality (real analysis, real cross-functional engagement, living documents), not from completing forms.

### Principles

1. **Cross-functional team:** design, manufacturing, quality, purchasing, logistics, maintenance, sales and (where relevant) software and safety work from the start (concurrent engineering).
2. **Voice of the customer first:** requirements, special characteristics and performance targets drive every subsequent decision.
3. **Prevention over detection:** risk analysis and error-proofing are planned before tooling and process release.
4. **Front-loading:** effort invested in early phases avoids costly late changes. A common heuristic is that the cost to correct a defect rises roughly tenfold at each later stage (for example $1 at concept, $10 at design verification, $100 at process validation, $1,000 in the field). The multiple is illustrative and varies by industry.
5. **Gated progress:** each phase ends with a review against defined exit criteria.
6. **Lessons learned and carry-over:** history from previous programs and from warranty and field data is fed into the new program.
7. **Continuous improvement:** the feedback phase feeds improvement and the next program.

### Current Documentation Landscape

Practitioners should confirm the current editions of governing documents and the customer's CSRs.

- The APQP third edition and the first edition of the Control Plan manual were released in March 2024. Highlights include more explanation of the reasons behind requirements, guidance for new product launches, updates reflecting agile product management, and a Safe Launch requirement in the control plan phases. Some sources also describe a preparation stage (sometimes called "Section 0") covering sourcing decisions, program readiness and team formation. [control plan first edition +2](https://en-standard.eu/control-plan-first-edition)
- The Control Plan first edition adds a Safe Launch requirement, examples for highly automated manufacturing, and guidance on using software to develop and manage control plans. [dinmedia](https://www.dinmedia.de/en/publication/control-plan/375688889)
- One distributor reports that GM and Stellantis required implementation of the new APQP and Control Plan from 1 September 2024, and Ford from 31 December 2024. Confirm dates and applicability in each customer's CSRs. [en-standard](https://www.en-standard.eu/apqp-control-plan-first-edition)
- Customer-specific requirements for PPAP continue to be issued against the PPAP fourth edition, as shown by Ford's update effective February 2025. [iatfglobaloversight](https://www.iatfglobaloversight.org/news/12-february-2025-ford-csr-update-iatf-16949-ppap/)
- The AIAG and VDA FMEA Handbook (2019) provides the harmonised failure mode and effects analysis method used with APQP, including Action Priority in place of the legacy risk priority number.
- The harmonised AIAG and VDA SPC Manual (first edition) was released for sale from 1 July 2026. [dqsglobal](https://www.dqsglobal.com/en/explore/blog/release-of-aiag-vda-spc-manual-1st-edition)
- The IATF Rules, 6th Edition, took effect on 1 January 2025 and changed how audits are conducted without revising the requirements of IATF 16949:2016. A second edition of IATF 16949 is in development, with publication planned for mid-2027, with dates indicative and subject to change. [amtivo](https://amtivo.com/us/resources/technical/iatf-16949-revision/)[smithers](https://prd-b4f.smithers.com/resources/2026/august/iatf-16949-second-edition-update)

IATF 16949 clause references in this text follow the 2016 edition and should be checked against the controlled copy and any later revision.

### APQP Across Tiers

#### Responsibilities by Tier

| Tier | Role | Key APQP responsibilities |
| --- | --- | --- |
| OEM / customer | Defines product, requirements and timing | Requirements and special characteristics, program timing and gates, CSRs, approval of Tier-1 PPAP, launch management |
| Tier-1 | Supplies systems or modules to the OEM | Own APQP for its product, sourcing of sub-tier suppliers, flow-down of requirements, review and approval of sub-tier evidence, PPAP to OEM |
| Tier-2 | Supplies components or sub-assemblies to Tier-1 | APQP for its part, flow-down to Tier-3, PPAP to Tier-1, capacity and capability evidence |
| Tier-3 and below | Supplies materials and basic processing | Material certification, process control for critical characteristics, PPAP or equivalent evidence as required by the next tier |

IATF 16949 expects a supplier to manage its own external providers: requirements for supplier quality system development (clause 8.4.2.3), monitoring (clause 8.4.2.4), and communicating requirements, including special characteristics, to external providers (clause 8.4.3.1). Responsibility for sub-tier quality remains with the tier that selected or directed the source.

```mermaid
flowchart TD
    OEM["OEM: requirements, special characteristics, timing"] -->|"flow-down"| T1["Tier-1 APQP"]
    T1 -->|"flow-down"| T2["Tier-2 APQP"]
    T2 -->|"flow-down"| T3["Tier-3 APQP"]
    T3 -->|"PPAP and status"| T2
    T2 -->|"PPAP and status"| T1
    T1 -->|"PPAP and status"| OEM
    T1 -.->|"escalation of risks and delays"| OEM
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img" aria-label="Staggered APQP timelines across tiers (svg_diagram)">
<title>Staggered APQP Timelines Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" stroke="#cbd5e1" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Staggered APQP Timelines Across Tiers (svg_diagram)</text>
<line x1="600" y1="58" x2="600" y2="280" stroke="#b91c1c" stroke-width="2" stroke-dasharray="6 4" />
<text x="600" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#b91c1c">SOP</text>
<text x="10" y="93" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">OEM / customer</text>
<rect x="150" y="70" width="65" height="36" fill="#dbeafe" stroke="#475569" />
<rect x="215" y="70" width="95" height="36" fill="#dcfce7" stroke="#475569" />
<rect x="310" y="70" width="95" height="36" fill="#fef3c7" stroke="#475569" />
<rect x="405" y="70" width="195" height="36" fill="#fce7f3" stroke="#475569" />
<rect x="600" y="70" width="140" height="36" fill="#ede9fe" stroke="#475569" />
<text x="182" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">1</text>
<text x="262" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">2</text>
<text x="357" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">3</text>
<text x="502" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">4</text>
<text x="670" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">5</text>
<polygon points="594,61 606,61 600,69" fill="#b91c1c" />
<text x="10" y="148" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Tier-1</text>
<rect x="190" y="125" width="45" height="36" fill="#dbeafe" stroke="#475569" />
<rect x="235" y="125" width="85" height="36" fill="#dcfce7" stroke="#475569" />
<rect x="320" y="125" width="80" height="36" fill="#fef3c7" stroke="#475569" />
<rect x="400" y="125" width="160" height="36" fill="#fce7f3" stroke="#475569" />
<rect x="560" y="125" width="180" height="36" fill="#ede9fe" stroke="#475569" />
<text x="212" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">1</text>
<text x="277" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">2</text>
<text x="360" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">3</text>
<text x="480" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">4</text>
<text x="650" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">5</text>
<polygon points="554,116 566,116 560,124" fill="#b91c1c" />
<text x="10" y="203" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Tier-2</text>
<rect x="220" y="180" width="35" height="36" fill="#dbeafe" stroke="#475569" />
<rect x="255" y="180" width="70" height="36" fill="#dcfce7" stroke="#475569" />
<rect x="325" y="180" width="60" height="36" fill="#fef3c7" stroke="#475569" />
<rect x="385" y="180" width="135" height="36" fill="#fce7f3" stroke="#475569" />
<rect x="520" y="180" width="220" height="36" fill="#ede9fe" stroke="#475569" />
<text x="237" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">1</text>
<text x="290" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">2</text>
<text x="355" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">3</text>
<text x="452" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">4</text>
<text x="630" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">5</text>
<polygon points="514,171 526,171 520,179" fill="#b91c1c" />
<text x="10" y="258" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Tier-3</text>
<rect x="250" y="235" width="30" height="36" fill="#dbeafe" stroke="#475569" />
<rect x="280" y="235" width="55" height="36" fill="#dcfce7" stroke="#475569" />
<rect x="335" y="235" width="40" height="36" fill="#fef3c7" stroke="#475569" />
<rect x="375" y="235" width="105" height="36" fill="#fce7f3" stroke="#475569" />
<rect x="480" y="235" width="260" height="36" fill="#ede9fe" stroke="#475569" />
<text x="265" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">1</text>
<text x="307" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">2</text>
<text x="355" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">3</text>
<text x="427" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">4</text>
<text x="610" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">5</text>
<polygon points="474,226 486,226 480,234" fill="#b91c1c" />
<rect x="10" y="296" width="12" height="12" fill="#dbeafe" stroke="#475569" />
<text x="28" y="306" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">1 Plan and define program</text>
<rect x="200" y="296" width="12" height="12" fill="#dcfce7" stroke="#475569" />
<text x="218" y="306" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">2 Product design and verification</text>
<rect x="400" y="296" width="12" height="12" fill="#fef3c7" stroke="#475569" />
<text x="418" y="306" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">3 Process design and verification</text>
<rect x="10" y="318" width="12" height="12" fill="#fce7f3" stroke="#475569" />
<text x="28" y="328" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">4 Validation and PPAP</text>
<rect x="200" y="318" width="12" height="12" fill="#ede9fe" stroke="#475569" />
<text x="218" y="328" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">5 Production feedback and corrective action</text>
<polygon points="494,318 506,318 500,326" fill="#b91c1c" />
<text x="512" y="328" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">PPAP approved (end of phase 4)</text>
<text x="380" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#0f172a">Each tier's PPAP approval precedes the next-higher tier's PPAP submission, so sub-tier schedules finish earlier.</text>
</svg>

#### Tiered Execution Practices

- **Sourcing and feasibility:** assess technical capability, capacity, financial health, prior quality performance and the supplier's own sub-tier control before nomination. IATF 16949 requires organisation manufacturing feasibility analysis (clause 8.2.3.1.3).
- **APQP kickoff with sub-tiers:** joint kickoff for critical and high-risk components, including shared timing plans, special characteristics, packaging, logistics and change-control rules.
- **Status reporting:** a common APQP status format (for example red/amber/green by deliverable) reported upward at fixed intervals, with escalation triggers.
- **Directed-buy accountability:** where the customer designates a sub-tier source, responsibilities (quality, delivery, commercial, liability) must be defined in writing.
- **Reverse scheduling:** the customer's SOP and approval date fix Tier-1's submission date, which fixes Tier-2's, and so on. Tooling lead times and trial runs often make sub-tier tasks the critical path.
- **Quality agreements:** quality targets (PPM, capability), containment rules, change notification and audit rights defined at each interface.

### APQP Phases

Phase names and deliverable lists vary slightly between editions and customers. The following reflects the commonly used five-phase structure, with an optional preparation stage ahead of Phase 1.

```mermaid
flowchart LR
    P0["Prepare: sourcing, feasibility, team"] --> P1["1 Plan and define"]
    P1 --> G1{"Gate 1"}
    G1 --> P2["2 Product design and verification"]
    P2 --> G2{"Gate 2"}
    G2 --> P3["3 Process design and verification"]
    P3 --> G3{"Gate 3"}
    G3 --> P4["4 Validation and PPAP"]
    P4 --> G4{"Gate 4: launch readiness"}
    G4 --> P5["5 Launch, feedback and corrective action"]
    P5 -.->|"lessons learned"| P1
```

#### Phase Summary

| Phase | Principal inputs | Key activities | Principal outputs |
| --- | --- | --- | --- |
| 1. Plan and define program | Customer requirements, voice of the customer, business plan, historical warranty and quality data, benchmarking | Define goals, assumptions and timing; assess feasibility; select team; preliminary risk review | Design, reliability and quality goals; preliminary bill of materials (BOM); preliminary process flow; preliminary special characteristics list; product assurance plan; management support |
| 2. Product design and verification | Phase 1 outputs, customer specifications | Design (DFMEA, design for manufacturing and assembly), prototyping, design verification, design reviews | Design records and specifications; DFMEA; design verification plan and report; prototype control plan; gauge and test equipment requirements; updated special characteristics; team feasibility commitment |
| 3. Process design and verification | Design outputs | Process flow, layout, PFMEA, characteristics matrix, packaging, measurement planning, process instructions | Process flow diagram; PFMEA; pre-launch control plan; process instructions; MSA plan; initial capability study plan; packaging specifications |
| 4. Product and process validation | Process design outputs, trial tooling and equipment | Significant production run, MSA, capability studies, validation testing, capacity verification, PPAP | PPAP package and Part Submission Warrant; production control plan; packaging evaluation; quality planning sign-off |
| 5. Feedback, assessment and corrective action | Production data, customer feedback | Reduce variation, confirm delivery and service, collect lessons learned, run corrective action | Reduced variation, customer satisfaction evidence, lessons learned, improved standards |

#### Phase 1: Plan and Define Program

- **Customer requirements and special characteristics:** collect drawings, specifications, regulatory and safety requirements, and customer-specific requirements. Identify product and process special characteristics (safety, regulatory, function-critical) early. IATF 16949 requires an organisation-wide process for special characteristics, including identification and flow-down (clause 8.3.3.3).
- **Targets:** set quantitative targets such as defect rate (PPM), capability (Ppk, Cpk), reliability, cost and launch quality.
- **Feasibility commitment:** the team formally assesses whether the design can be produced consistently at the required rate, and documents conditions and risks.
- **Timing plan:** program timing with gates, tooling lead times, PPAP date and SOP, backed by resources.

#### Phase 2: Product Design and Development Verification

- **DFMEA:** analyses how product design could fail to meet requirements, using the harmonised method.
- **Design for manufacturing and assembly (DFMA):** simplifies the product and reduces process risk.
- **Design verification (DVP&R):** tests confirming that design outputs meet design inputs, with results tracked to requirements.
- **Design reviews:** formal cross-functional reviews against criteria, with action tracking.
- **Software and mechatronics:** products with embedded software need software development process control (for example Automotive SPICE where the customer requires it), and safety and cybersecurity processes where applicable (for example ISO 26262 for functional safety and ISO/SAE 21434 for cybersecurity).

#### Phase 3: Process Design and Development Verification

- **Process flow diagram:** all steps from receiving to shipping, including inspection, storage and rework.
- **PFMEA:** analyses how the process could fail to produce conforming product, linked to the DFMEA.
- **Characteristics matrix:** relates product characteristics to the process steps that affect them.
- **Pre-launch control plan:** extra controls for the launch period.
- **Process instructions and layout:** standard work, floor layout, material flow, packaging and handling.
- **Measurement planning:** gauge selection and MSA plans.

#### Phase 4: Product and Process Validation

- **Significant production run:** production with production tooling, equipment, operators, environment, material and cycle time. Many customers define a minimum quantity or duration, so check the CSR.
- **Measurement system analysis and capability studies** on the characteristics designated by the customer.
- **Production validation testing:** confirms performance with production parts.
- **Capacity verification (run-at-rate):** demonstrates the ability to produce at the quoted rate.
- **PPAP submission and approval:** documented evidence that the supplier understands the requirements and that the process can meet them at the quoted rate.
- **Production control plan:** the sustained control strategy.

#### Phase 5: Feedback, Assessment and Corrective Action

- Monitor early production and field performance, containment and reaction plan effectiveness.
- Reduce variation using SPC and structured problem solving.
- Capture lessons learned and update templates, DFMEA and PFMEA libraries, and standards.
- Confirm customer satisfaction and delivery performance.

### Core Tools in Depth

#### Special Characteristics

Special characteristics are product or process features whose variation can affect safety, regulatory compliance, fit, function or performance. They are identified from customer drawings, design analysis and risk analysis. Symbols and classification schemes are customer-specific, and IATF 16949 requires the organisation's own symbols to be defined and cross-referenced to the customer's. Special characteristics are traced through DFMEA, PFMEA, Control Plan, work instructions and flow-down to sub-tier suppliers.

| Level | Example |
| --- | --- |
| Product special characteristic | Sealing surface porosity class on a housing |
| Process special characteristic | Die temperature and vacuum level in casting |
| Sub-tier flow-down | Material specification and certification requirement to the alloy supplier |

#### FMEA (Design and Process)

The AIAG and VDA harmonised method has seven steps: planning and preparation, structure analysis, function analysis, failure analysis, risk analysis, optimisation, and results documentation. Risk is assessed by severity (S), occurrence (O) and detection (D) ratings. The method uses **Action Priority (AP)** (High, Medium, Low) determined from lookup tables, rather than ranking by the legacy risk priority number:

$$RPN = S \times O \times D$$

The legacy RPN can mislead. A failure with S = 10, O = 2, D = 1 has RPN 20, while S = 4, O = 5, D = 5 has RPN 100, yet the first has the more serious consequence. Action Priority gives severity more weight.

**Illustrative PFMEA row (Tier-2 die casting)**

| Item | Entry |
| --- | --- |
| Process step | High-pressure die casting of housing |
| Function | Produce sealing surface free of porosity |
| Failure mode | Porosity at sealing surface |
| Effect (Tier-1 / end user) | Leak at machining test, or coolant leak in the field, with loss of function |
| Cause | Insufficient vacuum assist; die temperature variation |
| Prevention control | Vacuum level monitoring; die temperature control |
| Detection control | Sampling X-ray; 100% leak test at machining |
| S / O / D | 8 / 5 / 6 (illustrative) |
| Action Priority | High (illustrative; apply the handbook's AP table) |
| Recommended action | Improve vent design; add vacuum level alarm; capability study on vacuum level |

#### Control Plan

A Control Plan is a living document that describes the controls for each process step, derived from the DFMEA, PFMEA and special characteristics. It is developed in phases (prototype, pre-launch, production) and updated when processes, products or risks change.

Typical elements:

- Part and process identification, process description, machine or tool.
- Product and process characteristics, with special characteristic classification.
- Specification and tolerance.
- Evaluation and measurement technique.
- Sample size and frequency.
- Control method (SPC, error-proofing, inspection, setup verification).
- Reaction plan when a characteristic is out of control or non-conforming.

Safe Launch adds enhanced controls and containment around launch, with explicit exit criteria rather than an automatic expiry date. Typical Safe Launch practices include additional inspection, tighter sampling, extra layered process audits and heightened data review until the exit criteria are met. [umbrex](https://umbrex.com/resources/frameworks/manufacturing-industrial-equipment-frameworks/aiag-control-plan-methodology/)

#### Measurement System Analysis (MSA)

MSA verifies that the measurement system is adequate for the characteristic being controlled. Typical studies include gage repeatability and reproducibility (GRR), bias, linearity, stability and, for attribute gauges, attribute agreement studies.

$$GRR = \sqrt{EV^{2} + AV^{2}} \qquad TV = \sqrt{GRR^{2} + PV^{2}}$$



$$\%GRR = 100 \times \frac{GRR}{TV} \qquad ndc = 1.41 \times \frac{PV}{GRR}$$

where $EV$ is equipment variation (repeatability), $AV$ is appraiser variation (reproducibility), $PV$ is part variation, $TV$ is total variation and $ndc$ is the number of distinct categories (rounded down). Commonly used guidance is: %GRR below 10% generally acceptable, 10% to 30% conditionally acceptable depending on application and cost, above 30% not acceptable, and $ndc$ of at least 5. Customers may specify other criteria.

#### Process Capability and Performance

$$P_p = \frac{USL - LSL}{6s} \qquad P_{pk} = \min\left(\frac{USL - \bar{x}}{3s},\ \frac{\bar{x} - LSL}{3s}\right)$$

where $s$ is the overall (long-term) standard deviation. $C_p$ and $C_{pk}$ use the within-subgroup (short-term) standard deviation $\hat{\sigma}$ in the same form. In PPAP, initial process studies commonly use $P_{pk}$ with these customary interpretations (verify against the customer's requirements):

| Index | Typical interpretation |
| --- | --- |
| Greater than 1.67 | Acceptable |
| 1.33 to 1.67 | May be acceptable, subject to customer review and a plan |
| Below 1.33 | Not acceptable; corrective action and possibly 100% inspection |

Stability matters before capability: an unstable process does not have a meaningful capability index. Control charts should show statistical control before capability is calculated.

For non-normal data, use methods specified by the customer or the harmonised SPC guidance, and do not apply capability formulas blindly.

#### Sample Size for Validation Tests

When validation relies on a zero-failure demonstration, the success-run relationship gives the required sample size for reliability $R$ at confidence $C$:

$$n = \left\lceil \frac{\ln(1 - C)}{\ln R} \right\rceil$$

For example, demonstrating 95% reliability at 95% confidence with no failures needs 59 samples, and 99% reliability at 95% confidence needs 299.

#### Capacity Verification

Quoted capacity is checked using available time, cycle time and expected effectiveness:

$$Capacity = \frac{T_{available}}{t_{cycle}} \times OEE$$

For two shifts with 15 productive hours per day (54,000 seconds), a 30-second cycle time and a target OEE of 85%: $54{,}000 / 30 \times 0.85 = 1{,}530$ parts per day. The run-at-rate should demonstrate this under production conditions, with attention to bottlenecks, material supply and sub-tier capacity.

#### PPAP

The Production Part Approval Process demonstrates that the supplier understands all customer requirements and that the production process can consistently meet them at the quoted rate.

**The 18 PPAP elements**

1. Design records
2. Authorised engineering change documents
3. Customer engineering approval
4. Design FMEA
5. Process flow diagrams
6. Process FMEA
7. Control Plan
8. Measurement system analysis studies
9. Dimensional results
10. Records of material and performance test results
11. Initial process studies
12. Qualified laboratory documentation
13. Appearance Approval Report
14. Sample production parts
15. Master sample
16. Checking aids
17. Customer-specific requirements records
18. Part Submission Warrant (PSW)

**Submission levels**

| Level | Content |
| --- | --- |
| 1 | PSW only (plus appearance report where required) |
| 2 | PSW with product samples and limited supporting data |
| 3 | PSW with product samples and complete supporting data (commonly the default) |
| 4 | PSW and other requirements defined by the customer |
| 5 | PSW with samples and complete supporting data reviewed at the supplier's site |

**PSW dispositions:** approved, interim approval (with conditions and a time limit) and rejected. Interim approval needs a documented corrective plan and should not be treated as full approval.

**Resubmission triggers** typically include new or modified product, engineering changes, tooling transfer, replacement or refurbishment, a change of sub-supplier or material source, a change of production site, a change of test or inspection method, and resumption of production after tooling has been inactive for a long period (commonly twelve months). Customers may add their own triggers.

### Change Management

Process, product, source and site changes during and after launch need controlled evaluation. IATF 16949 requires control of changes affecting product realisation, with verification and validation as appropriate and customer approval where required (clause 8.5.6.1), plus rules for temporary changes of process controls (clause 8.5.6.1.1).

```mermaid
flowchart TD
    C["Proposed change"] --> Q1{"Product, process, source, site or tool change?"}
    Q1 -->|"No"| N["Normal documentation update"]
    Q1 -->|"Yes"| Q2{"Affects form, fit, function, safety or special characteristics?"}
    Q2 -->|"Yes"| R["Notify customer, validate, resubmit PPAP as required"]
    Q2 -->|"No"| Q3{"Customer-specific notification trigger?"}
    Q3 -->|"Yes"| R
    Q3 -->|"No"| I["Internal validation and record"]
    R --> U["Update FMEA, Control Plan, MSA and capability evidence"]
    I --> U
    U --> F["Flow down to affected sub-tier suppliers"]
```

### Metrics and Gate Reviews

| Metric | Use |
| --- | --- |
| Schedule adherence by deliverable | Early warning of timing risk |
| Open issues and overdue actions | Program health |
| First-time PPAP approval rate | Quality of planning and execution |
| Initial Ppk on special characteristics | Process readiness |
| %GRR and ndc on key gauges | Measurement readiness |
| Launch PPM and early-life defect rate | Launch quality |
| Safe Launch exit criteria met | Release from heightened control |
| Sub-tier PPAP status | Supply readiness across tiers |
| Cost of poor quality during launch | Financial impact |

$$PPM = \frac{\text{Defective units}}{\text{Units produced or received}} \times 10^{6}$$

**Gate criteria** should be defined in advance and evidence-based. Typical examples are a signed feasibility commitment at the end of Phase 1, a completed DFMEA with action tracking and verified special characteristics at the end of Phase 2, a PFMEA and Control Plan linked to the DFMEA and an MSA plan at the end of Phase 3, and PPAP and run-at-rate success before launch release at the end of Phase 4. A gate decision of "pass with conditions" needs owners and due dates.

Customers may also use maturity-based assurance schemes that assess part readiness at defined program stages. These complement APQP gates but have their own criteria.

### Worked Example: Tier-2 Casting Supplier in a Tiered Launch

#### Scenario

An OEM launches a vehicle with SOP in week 52. A Tier-1 supplier produces a machined housing and relies on a Tier-2 foundry for castings, which uses a Tier-3 alloy supplier. The OEM requires Tier-1 PPAP approval eight weeks before SOP. The Tier-1 submits PPAP at week 44 (the OEM takes four weeks to review), and each lower tier must submit six weeks before the next tier up.

A leak-critical sealing surface is a special characteristic. The Tier-2 foundry's first initial process study shows insufficient capability, and a corrective action is run before PPAP.

**Example**

```python
import math

# 1. Success-run (zero-failure) sample sizes: n = ln(1 - C) / ln(R)
print("Success-run sample sizes (zero failures allowed)")
for conf in (0.90, 0.95):
    for rel in (0.90, 0.95, 0.99):
        n = math.ceil(math.log(1 - conf) / math.log(rel))
        print(f"  confidence {conf:.0%}, reliability {rel:.0%} -> n = {n}")

# 2. Measurement system analysis summary (illustrative study values, mm)
EV, AV, PV = 0.0042, 0.0031, 0.0215
GRR = math.sqrt(EV**2 + AV**2)
TV = math.sqrt(GRR**2 + PV**2)
pct_grr = 100 * GRR / TV
ndc = int(1.41 * PV / GRR)
print()
print(f"MSA: GRR={GRR:.4f}  TV={TV:.4f}  %GRR={pct_grr:.1f}%  ndc={ndc}")

# 3. Initial process study (Ppk) before and after corrective action
def ppk(mean, std, lsl, usl):
    return min((usl - mean) / (3 * std), (mean - lsl) / (3 * std))

LSL, USL = 9.90, 10.10
print()
for label, mean, std in [("Initial study", 10.020, 0.021), ("After corrective action", 10.005, 0.012)]:
    p = ppk(mean, std, LSL, USL)
    verdict = "acceptable" if p > 1.67 else ("conditional" if p >= 1.33 else "not acceptable")
    print(f"{label:<24} Ppk={p:.2f}  ({verdict} against 1.67 / 1.33 criteria)")

# 4. Back-scheduling PPAP submission weeks across tiers
sop_week = 52
oem_review_weeks = 4
tier_gap_weeks = 6
tier1_submit = sop_week - 8 - 0           # OEM approval needed 8 weeks before SOP
oem_approval = tier1_submit + oem_review_weeks
tier2_submit = tier1_submit - tier_gap_weeks
tier3_submit = tier2_submit - tier_gap_weeks
print()
print(f"SOP week {sop_week}; OEM approval needed week {oem_approval}")
print(f"Tier-1 PPAP submission week {tier1_submit}")
print(f"Tier-2 PPAP submission week {tier2_submit}")
print(f"Tier-3 PPAP submission week {tier3_submit}")

# 5. Legacy RPN vs severity
for s, o, d in [(10, 2, 1), (4, 5, 5)]:
    print(f"S={s} O={o} D={d} -> RPN={s*o*d}")
```

**Output**

```text
Success-run sample sizes (zero failures allowed)
  confidence 90%, reliability 90% -> n = 22
  confidence 90%, reliability 95% -> n = 45
  confidence 90%, reliability 99% -> n = 230
  confidence 95%, reliability 90% -> n = 29
  confidence 95%, reliability 95% -> n = 59
  confidence 95%, reliability 99% -> n = 299

MSA: GRR=0.0052  TV=0.0221  %GRR=23.6%  ndc=5

Initial study            Ppk=1.27  (not acceptable against 1.67 / 1.33 criteria)
After corrective action  Ppk=2.64  (acceptable against 1.67 / 1.33 criteria)

SOP week 52; OEM approval needed week 48
Tier-1 PPAP submission week 44
Tier-2 PPAP submission week 38
Tier-3 PPAP submission week 32
S=10 O=2 D=1 -> RPN=20
S=4 O=5 D=5 -> RPN=100
```

**Interpretation**

- **Sample size:** a 95% reliability demonstration at 95% confidence needs 59 zero-failure samples. A test plan with fewer samples cannot support that claim.
- **MSA:** %GRR of 23.6% falls in the conditional range, and $ndc$ of 5 is at the minimum. The gauge may be accepted only with a documented rationale (for example, the characteristic is not safety-critical or the process capability is high), or improved before use on a tight tolerance.
- **Capability:** the initial Ppk of 1.27 is below the 1.33 threshold and is not acceptable for a special characteristic. After centring the process and reducing variation, Ppk is 2.64. The corrective action must be reflected in the PFMEA, Control Plan and process instructions, and the study repeated on production-representative data.
- **Back-scheduling:** the tier submission weeks (44, 38, 32) show how sub-tier deadlines move earlier. A six-week slip at Tier-3 delays Tier-2 and Tier-1 unless there is schedule buffer, which is why sub-tier risks are escalated early.
- **RPN limitation:** the RPN ranks the lower-severity item five times higher than the high-severity item, which supports using Action Priority.

All values are illustrative.

### Integration with Quality Management Standards

| Standard or document | Connection to APQP |
| --- | --- |
| IATF 16949 | Design and development (clause 8.3), special characteristics, product approval process, control plans (clause 8.5.1.1), change control, supplier management |
| ISO 9001 | Design and development, control of externally provided processes, products and services, and production control. ISO 9001:2026 was published on 16 September 2026, with transition arrangements set by the accreditation community, so confirm the current requirements |
| AS9145 | Aerospace APQP and PPAP requirements |
| ISO 13485 | Design controls and process validation for medical devices |
| AIAG and VDA FMEA Handbook | Harmonised DFMEA and PFMEA method |
| AIAG and VDA SPC Manual | Statistical process control and capability guidance |
| MSA reference manual | Measurement system studies |
| VDA volumes (for example volume 4 and maturity assurance schemes) | European product creation and assurance approaches |

### Common Pitfalls

- **Form-filling APQP:** documents completed to satisfy a checklist, with no real cross-functional analysis. FMEAs written by one engineer after tooling release are a typical sign.
- **Late supplier involvement:** nominating sub-tier suppliers after design freeze limits manufacturability input and compresses PPAP time.
- **Feasibility signed without analysis:** a "feasible" commitment that ignores capacity, tool lead time or measurement capability.
- **Special characteristics not flowed down:** sub-tier suppliers unaware of which features are critical.
- **FMEA and Control Plan disconnected:** controls on the plan that are not linked to identified failure modes, or high-risk failure modes with no control.
- **Weak measurement systems:** capability studies built on gauges with inadequate resolution or GRR.
- **PPAP built from non-production conditions:** parts made with prototype tooling, special operators or manual processes that cannot be sustained.
- **Unrealistic sub-tier schedules:** no buffer for tooling rework, failed trials or resubmission.
- **Poor change control:** undocumented sub-tier changes (material source, site, process parameter) that bypass notification and resubmission.
- **Control Plan not maintained:** the plan diverges from actual practice after launch, so audits find a gap between documents and the shop floor.
- **Treating Safe Launch as a formality:** no explicit exit criteria, so heightened controls end by calendar rather than evidence.
- **Applying automotive practice blindly elsewhere:** other sectors need confirmation of which requirements actually apply. Thresholds, document sets and gates in this text are typical and not universal, and customer requirements govern.

**Conclusion**

Advanced Product Quality Planning provides the structure that links customer requirements, risk analysis, process design, validation and sustained control. Its five phases, gate reviews and evidence chain (special characteristics, DFMEA, PFMEA, Control Plan, MSA, capability and PPAP) reduce late changes and launch problems when they are applied with real engineering analysis. In a tiered supply chain, the framework works as a cascade of requirements flowing down and approvals flowing up, and schedules must be back-planned so that each sub-tier is validated before the next tier up. Current practice is shaped by the 2024 APQP and Control Plan editions, the harmonised FMEA and SPC documents, and evolving IATF and ISO requirements, so teams should verify current editions and customer-specific requirements for each program.

**Related Topics**

- Production Part Approval Process (PPAP) submission management and customer-specific requirements
- AIAG and VDA FMEA method and Action Priority tables
- Control Plan development, Safe Launch and layered process audits
- Measurement system analysis (variable and attribute studies)
- Statistical process control and process capability for non-normal data
- Special characteristics identification and sub-tier flow-down
- Supplier quality management, quality agreements and supplier development
- IATF 16949 requirements and the second edition revision
- Corrective action methods (8D, root cause analysis) and containment
- Engineering change management and re-validation triggers
- Automotive SPICE, functional safety and cybersecurity in product development
- Sector adaptations: aerospace AS9145 and medical device design controls