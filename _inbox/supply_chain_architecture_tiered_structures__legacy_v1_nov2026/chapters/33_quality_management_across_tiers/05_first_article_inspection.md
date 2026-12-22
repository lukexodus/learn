## First Article Inspection

First Article Inspection (FAI) is a documented, independent-style verification that a production process can produce a part or assembly that meets every design requirement. It is performed on a representative item from the first production run, or from the first run after a qualifying change, and it records objective evidence for every design characteristic. In aerospace and defense supply chains, FAI is governed by the SAE AS9102 standard, "Aerospace First Article Inspection Requirement." It is also widely used in medical devices, industrial equipment, and electronics manufacturing, often by contractual reference to AS9102 or an equivalent customer procedure.

In a tiered supply structure, FAI is a repeating control point. Each supplier proves its own process to the tier above, and each tier relies on or re-verifies the evidence from the tier below before building higher-level assemblies.

### Purpose and Scope

FAI answers a narrower question than ongoing quality control: **did the planned process, using the released design data, tooling, programs, materials, and measurement methods, produce one article that conforms to all requirements?**

Specific objectives:

- Confirm that the supplier understood the design data, including drawings, models, notes, and specifications.
- Verify that all design characteristics were measured or tested, with traceable results.
- Confirm that raw materials, special processes, and functional tests are specified, performed, and certified.
- Establish a retained baseline of the approved manufacturing state for later change assessment.
- Provide the customer with objective evidence to authorize production deliveries.

**Key Points**

- FAI verifies the *process and its inputs*, not just one part. A conforming article from an uncontrolled process proves little.
- FAI is not a statistical capability study. It normally inspects 100% of characteristics on the first article, whereas capability studies analyze many pieces.
- FAI is tied to part number, revision level, manufacturing process, location, tooling, and programs. A change to any of these can trigger a new or partial FAI.
- Requirements depend on the governing standard revision and the customer's contract flow-down. This document reflects AS9102 Revision C (2014), the revision most widely cited. [Unverified] Confirm the current revision and the customer-specific supplemental requirements before use.

### Governing Standards and Related Frameworks

| Framework | Role in FAI |
| --- | --- |
| SAE AS9102 | Defines FAI requirements, the three-form report structure, triggers, and actions |
| AS9100 series (quality management system for aviation, space, and defense) | Requires a production process verification activity, commonly satisfied through FAI per AS9102 (AS9100D clause 8.5.1.3) |
| AS9100 external provider controls | Require flow-down of FAI and records requirements to sub-tier suppliers (AS9100D clause 8.4.3) |
| AS9145 | Aerospace APQP and PPAP requirements, with FAI as a related product verification method |
| Production Part Approval Process (PPAP) | An automotive approval framework in which a supplier submits a package of evidence plus a Part Submission Warrant. It is the automotive analogue of FAI |
| ISO 14253-1 | Decision rules for proving conformity or nonconformity with specifications, accounting for measurement uncertainty |
| ISO/IEC 17025 | Competence of testing and calibration laboratories, often required for material and functional test data |
| ASME Y14.5 and ISO GPS | Geometric dimensioning and tolerancing rules that define the characteristics to be verified |

### FAI Compared to PPAP

| Aspect | FAI (AS9102) | PPAP (AIAG) |
| --- | --- | --- |
| Primary sector | Aerospace and defense | Automotive and heavy equipment |
| Sample basis | Typically one representative first article (per production process variant) | Significant production run, commonly at least 300 pieces for process studies |
| Core report | Forms 1, 2, and 3 | 18 elements with a Part Submission Warrant |
| Statistical capability evidence | Not inherently required | Required for special characteristics (Cpk or Ppk) |
| Verification depth | Every design characteristic ballooned and verified | Dimensional results for all characteristics, plus capability for special ones |
| Planning documents | Referenced as manufacturing process evidence | PFMEA, Control Plan, and process flow are explicit elements |

The two approaches are complementary rather than competing, and many suppliers serving multiple sectors maintain both.

### Triggers for FAI

AS9102 requires a full FAI for new parts and a new or partial FAI when a qualifying event occurs. The commonly cited triggers are:

1. A new part number, or the first production of a part.
2. A change in the design that affects form, fit, or function.
3. A change in manufacturing source, process, inspection method, location of manufacture, tooling, or materials that can affect form, fit, or function.
4. A change in a numerical control (NC) program or its translation to another medium (for example, a post-processor or CAM change) that can affect form, fit, or function.
5. A natural or man-made event that may adversely affect the manufacturing process (for example, a fire, flood, or equipment relocation after damage).
6. A lapse in production for two years or for the period set by the customer contract.

#### Full Versus Partial FAI

| Situation | Typical Scope |
| --- | --- |
| First production of a new part | Full FAI: every characteristic, material, special process, and functional test |
| Drawing revision changing three dimensions | Partial FAI: the changed characteristics and any affected by the change, plus updated forms |
| Machine moved to a new building | Full or partial per risk assessment, often full for critical features |
| NC program edit for a single pocket | Partial FAI: characteristics produced by the edited program section and any related interactions |
| Production lapse over two years | Full FAI, unless the customer permits a reduced scope |

A partial FAI references the baseline FAI report number and part number so reviewers can see which characteristics were reverified and which carry forward. The rationale for partial scope should be documented, since reviewers expect a defensible link from the change to the characteristics selected.

### FAI Workflow

```mermaid
flowchart TD
    A["Trigger event: new part or qualifying change"] --> B["Plan FAI scope: full or partial, detail or assembly"]
    B --> C["Verify design data, manufacturing plan and approved sources"]
    C --> D["Select article from first production run using production process"]
    D --> E["Balloon drawing and assign characteristic numbers"]
    E --> F["Inspect and test all characteristics with calibrated equipment"]
    F --> G["Verify raw materials, special processes and functional tests"]
    G --> H["Complete Forms 1, 2 and 3 with supporting evidence"]
    H --> I{"All characteristics conforming?"}
    I -->|"Yes"| J["Approve FAI internally and release to customer if required"]
    I -->|"No"| K["Document nonconformances, correct process or request disposition"]
    K --> D
    J --> L{"Customer review"}
    L -->|"Accepted"| M["Authorize production deliveries and retain records"]
    L -->|"Rejected"| K
```

### The FAI Report Structure

An AS9102 FAI report contains three standardized forms, supported by evidence attachments such as ballooned drawings, certificates, test reports, and inspection data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" role="img" aria-label="AS9102 FAI report structure">
<rect width="820" height="400" fill="#ffffff" />
<text x="410" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">AS9102 FAI Report Structure (svg_diagram)</text>
<rect x="290" y="55" width="240" height="60" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="410" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Form 1</text>
<text x="410" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Part Number Accountability</text>
<rect x="40" y="190" width="300" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="190" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Form 2</text>
<text x="190" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Product Accountability: materials,</text>
<text x="190" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">special processes, functional testing</text>
<rect x="480" y="190" width="300" height="80" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="630" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Form 3</text>
<text x="630" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Characteristic Accountability:</text>
<text x="630" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">verification and compatibility results</text>
<line x1="360" y1="115" x2="220" y2="188" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="460" y1="115" x2="600" y2="188" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<rect x="160" y="320" width="500" height="50" rx="8" fill="#f1f5f9" stroke="#475569" stroke-width="2" />
<text x="410" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Supporting evidence</text>
<text x="410" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Ballooned drawings, certificates, test reports, inspection data</text>
<line x1="190" y1="270" x2="300" y2="318" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="630" y1="270" x2="520" y2="318" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
</svg>

#### Form 1: Part Number Accountability

Form 1 identifies the item, the scope of the FAI, and the authority for the report. Its content generally includes:

- Part number, part name, serial number or lot identifier, and the FAI report number.
- Part revision level, drawing number, and drawing revision level.
- Additional changes (for example, authorized engineering changes not yet incorporated in the drawing revision).
- Manufacturing process reference (a routing, work instruction, or traveler identifier).
- Organization name, supplier code, and purchase order number.
- Whether the FAI is a **detail** FAI (a single part) or an **assembly** FAI.
- Whether the FAI is **full** or **partial**, and, for a partial FAI, the baseline part number and the reason.
- Indication of whether the report includes Forms 2 and 3 or whether any are not applicable.
- Reviewer and approver signatures, dates, and customer approval where required.

For assemblies, Form 1 also records the components and their FAI status, so the assembly's approval can be traced to the approval of every constituent part.

#### Form 2: Product Accountability

Form 2 documents the inputs that cannot be fully proven by dimensional inspection of the finished part. It lists, in separate sections:

| Section | Content |
| --- | --- |
| Raw material or specification | Material name, specification number, and revision |
| Supplier and code | The source of the material or process |
| Certificate of conformance number | Certification traceable to the material lot |
| Special processes | Heat treat, plating, coating, welding, nondestructive testing, and similar processes, with process specification and approved source |
| Functional testing | Tests such as leak, pressure, torque, electrical, or flow, with specification and report reference |
| Customer approval verification | Whether a source or process requires customer approval, with evidence |

**Example (Form 2 entries)**

| Item | Specification | Supplier | Certificate No. | Notes |
| --- | --- | --- | --- | --- |
| Raw material | Aluminum alloy bar per customer material specification | Material Supplier A | CofC-24-0781 | Heat lot recorded |
| Special process | Anodize per applicable process specification | Processor B | CofC-24-1190 | Customer-approved source |
| Functional test | Helium leak test per test specification | In-house lab | TR-5531 | Pass |

Because special processes and materials are often supplied by sub-tier providers, Form 2 is where the sub-tier approval status of the supply chain becomes visible.

#### Form 3: Characteristic Accountability, Verification and Compatibility Evaluation

Form 3 is the heart of the report. Each design characteristic receives a row. A characteristic is any dimension, tolerance, note, or specification requirement on the design data, including geometric tolerances, surface finish, marking, and workmanship notes.

| Field | Description |
| --- | --- |
| Characteristic number | The balloon number linking the drawing to the result |
| Reference location | Drawing sheet, zone, or model view containing the requirement |
| Characteristic designator | Optional classification such as key, critical, major, or minor, when the customer defines them |
| Requirement | The specification or tolerance as stated in the design data |
| Results | The actual measured or observed value |
| Designed tooling | Tooling, gauge, or measurement device used where applicable, as identified by the organization |
| Nonconformance number | Reference to a nonconformance record if the result is out of tolerance |
| Additional data or comments | Remarks, such as a reference to a supporting report |

**Example (Form 3 excerpt)**

| No. | Reference Location | Requirement | Results | Equipment | NCR | Comments |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Sheet 1, B3 | Bore diameter 10.00 ± 0.05 mm | 10.02 mm | Air gauge G-117 | None |  |
| 2 | Sheet 1, C3 | Flange thickness 6.50 ± 0.10 mm | 6.57 mm | Micrometer M-042 | None |  |
| 3 | Sheet 2, A1 | Surface roughness Ra 1.6 µm max | 1.2 µm | Profilometer P-005 | None |  |
| 4 | Note 3 | Deburr all edges | Conforms | Visual, 10x | None |  |

### Characteristic Accountability

Characteristic accountability is the discipline of ensuring no requirement is missed. The usual method is **ballooning**.

1. Assign a unique, sequential number to every dimension, tolerance, note, and specification on the drawing or model.
2. Where one requirement contains several verifiable features (for example, a note covering several surfaces), split the requirement or sub-number it so each can be verified.
3. Where the same feature repeats (for example, eight identical holes), either number each instance or document the sampling or grouping logic, since customers differ on whether grouped results are acceptable.
4. Cross-reference each number to a Form 3 row.
5. Confirm completeness with a two-way check: every balloon has a result, and every result has a balloon.

Characteristic categories that are commonly overlooked:

| Category | Examples |
| --- | --- |
| Drawing notes | Marking, finishing, cleanliness, packaging, and handling requirements |
| Referenced specifications | Process, material, and test specifications invoked by notes |
| Geometric tolerances | Position, flatness, profile, runout, and datum structure |
| Basic and reference dimensions | Handling varies by customer; basic dimensions are verified through the tolerance that references them [Inference] |
| Assembly attributes | Torque values, gap, clearance, wire routing, and safety wire |
| Software or firmware | Version and configuration identification, where part of the design data |

### Selecting the First Article

The article should be produced using the intended production process, with these conditions:

- Production tooling, fixtures, NC programs, and inspection methods.
- Approved materials and approved special-process providers.
- Operators and methods representative of production, rather than engineering prototypes.
- For multi-cavity tools, multi-station fixtures, or parallel machines, one article from each variant, or a documented rationale accepted by the customer.

[Inference] Many organizations also verify that the manufacturing plan, routing, and work instructions in use are the released versions, since discrepancies between the written and actual process are a frequent source of later nonconformance.

### Measurement Quality in FAI

FAI results are only as credible as the instruments that generated them. Common requirements and practices include:

- Use of calibrated equipment traceable to national or international standards.
- Selection of measurement methods capable for the tolerance being verified.
- Documented measurement equipment identification on the report.
- Use of qualified personnel and, as a widely adopted good practice, verification by someone independent of production [Inference].

Two common sizing rules apply when selecting a gauge for a characteristic with total tolerance $T = USL - LSL$.

The **rule of ten** for resolution:

$$Resolution \leq \frac{T}{10}$$

The **test uncertainty ratio** (TUR), where $U$ is the expanded measurement uncertainty (commonly at a coverage factor $k = 2$, roughly 95% coverage):

$$TUR = \frac{T}{2U}$$

A TUR of at least 4:1 is a commonly used target. For example, a bore toleranced at $10.00 \pm 0.05$ mm has $T = 0.10$ mm. With $U = 0.005$ mm, the ratio is $TUR = 0.10 / 0.01 = 10$, which is comfortably adequate, and the gauge resolution should be no coarser than $0.01$ mm.

#### Decision Rules and Guard Banding

When the measured value is close to a limit, uncertainty affects whether conformity can be claimed. A conservative decision rule, aligned with the default approach in ISO 14253-1, reduces the acceptance zone by the expanded uncertainty:

$$A_{lower} = LSL + U \qquad A_{upper} = USL - U$$

A result between $LSL$ and $A_{lower}$, or between $A_{upper}$ and $USL$, is neither clearly conforming nor clearly nonconforming. The organization should follow the decision rule specified by the customer contract. Where none is specified, it should document and apply a consistent rule. [Inference] Many aerospace customers accept simple acceptance (measured value within limits) when the rule is declared and the measurement system is demonstrably capable, but practices vary.

### Worked Example: FAI Characteristic Evaluator

The following script classifies each characteristic as accepted, indeterminate, nonconforming, or incomplete, and reports FAI readiness. It requires Python 3.8 or later.

**Example**

```python
from dataclasses import dataclass
from typing import Optional


@dataclass
class Characteristic:
    balloon: int
    description: str
    nominal: float
    tol_minus: float
    tol_plus: float
    measured: Optional[float]
    expanded_uncertainty: float


def evaluate(c: Characteristic) -> str:
    if c.measured is None:
        return "INCOMPLETE"
    lsl = c.nominal - c.tol_minus
    usl = c.nominal + c.tol_plus
    if c.measured < lsl or c.measured > usl:
        return "NONCONFORMING"
    if c.measured > usl - c.expanded_uncertainty or \
       c.measured < lsl + c.expanded_uncertainty:
        return "INDETERMINATE"
    return "ACCEPT"


characteristics = [
    Characteristic(1, "Bore diameter", 10.00, 0.05, 0.05, 10.02, 0.005),
    Characteristic(2, "Flange thickness", 6.50, 0.10, 0.10, 6.595, 0.01),
    Characteristic(3, "Slot width", 4.00, 0.00, 0.10, 4.12, 0.005),
    Characteristic(4, "Hole position", 2.00, 0.05, 0.05, None, 0.005),
]

results = [(c, evaluate(c)) for c in characteristics]
for c, status in results:
    print(f"{c.balloon:>3} {c.description:<18} {status}")

accepted = sum(1 for _, s in results if s == "ACCEPT")
ready = accepted == len(results)
print(f"FAI status: {'READY' if ready else 'NOT READY'} "
      f"({accepted} accepted of {len(results)})")
```

**Output**

```text
  1 Bore diameter      ACCEPT
  2 Flange thickness   INDETERMINATE
  3 Slot width         NONCONFORMING
  4 Hole position      INCOMPLETE
FAI status: NOT READY (1 accepted of 4)
```

The script illustrates why a complete FAI needs more than "no failures so far." A characteristic can be missing a result, sit inside the uncertainty guard band, or fail outright. Each condition requires a defined action before the report can be approved. Real implementations would also check that every balloon in the drawing has a corresponding row.

### Handling Nonconformances

When a characteristic does not meet its requirement, the FAI cannot simply be marked complete. The typical options are:

| Option | Description |
| --- | --- |
| Correct and re-inspect | Fix the process, tooling, or program, produce a new article, and re-inspect the affected characteristics (and any others the correction could influence) |
| Rework or repair | Where permitted, apply an approved rework and re-verify |
| Request disposition | Submit the nonconformance to the design authority or customer for use-as-is or repair disposition, referencing the nonconformance number on Form 3 |
| Revise the requirement | If the requirement is incorrect, pursue an authorized design change and update the design data |

The nonconformance number on Form 3 connects the FAI to the organization's nonconforming-product control process. A reported FAI with unresolved nonconformances is incomplete for delivery purposes.

### FAI in Tiered Supply Structures

In a multi-tier chain, one end item can contain hundreds of parts and assemblies, each produced by a different supplier, so FAI responsibilities cascade.

| Concern | OEM | Tier 1 (Integrator) | Tier 2 / Tier 3 |
| --- | --- | --- | --- |
| Flows down FAI requirement | To Tier 1 in the contract or purchase order | To its own suppliers, adding any customer requirements | Flows to sub-tier processors such as plating or heat treat providers |
| Performs FAI | On parts it makes | On parts and assemblies it makes | On parts and processes it performs |
| Reviews and accepts FAI | Tier 1 submissions as required | Tier 2 submissions | Tier 3 submissions |
| Evidence retained | Approved FAI reports it requires | FAI reports for its make parts, plus accepted sub-tier reports | Its own reports |
| Handles changes | Accepts or rejects change notices | Assesses sub-tier changes for FAI impact | Notifies the customer of triggering events |

#### Assembly FAI and Component Evidence

For an assembly FAI, the supplier verifies the assembly's own characteristics (for example, overall dimensions, interfaces, torque values) and also needs evidence that each component or sub-assembly was itself verified. Common practice is to maintain one of the following for each component:

- A detail FAI report for components made in-house.
- An accepted sub-tier FAI report for purchased components.
- A documented alternative accepted by the customer (for example, for standard catalog hardware, a certificate of conformance and receiving inspection).

The assembly FAI should reference these so a reviewer can trace the assembly back to every component's approval state.

#### Flow-Down Package for Sub-Tier Suppliers

A purchase order or quality agreement from a higher tier typically includes:

- The requirement to perform FAI per AS9102 (or the stated equivalent) and the triggers that apply.
- The format and submission method of reports, including whether Forms 1 to 3 must be submitted before the first production delivery.
- Special process approval requirements, including approved source lists.
- Change notification obligations before changes occur.
- Records retention duration and customer access rights.
- Applicability of key or critical characteristics requiring enhanced verification.

#### Special Process Providers

Sub-tier processors rarely produce a dimensional part of their own. Their FAI evidence typically appears on Form 2 of the higher-tier supplier's report as a process specification, an approved source, and a certificate. Accreditation or approval programs such as Nadcap (for aerospace special processes) are commonly required by primes and are verified during source approval. [Inference] A processor that changes equipment or location should notify the customer, because the change may trigger a partial FAI for every part that uses the process.

#### Propagation of Change

```mermaid
sequenceDiagram
    participant T3 as Tier 3 Processor
    participant T2 as Tier 2 Supplier
    participant T1 as Tier 1 Integrator
    participant OEM as OEM
    T3->>T2: Notify oven replacement for heat treat
    T2->>T2: Identify affected part numbers and assess FAI trigger
    T2->>T1: Change notification with partial FAI plan
    T1->>T1: Assess impact on its detail and assembly FAI
    T1->>OEM: Notify change if required by contract
    OEM-->>T1: Acceptance or additional requirements
    T1-->>T2: Authorization to proceed
    T2-->>T3: Release for production after partial FAI
```

The principle is that a trigger event at any tier must reach every customer whose approved baseline it affects before the changed product ships.

### Electronic and Model-Based FAI

Traditional FAI relies on 2D drawings, manually ballooned PDFs, and spreadsheet forms. Digital approaches reduce transcription errors and speed completion:

- **Automated ballooning** extracts dimensions and notes from CAD drawings or PDFs and numbers them automatically.
- **Model-based definition (MBD)** places tolerances and product manufacturing information (PMI) directly on the 3D model, from which characteristics can be extracted.
- **Quality Information Framework (QIF)**, a standard XML-based data format for metrology, can carry characteristic definitions and inspection results between CAD, coordinate measuring machine software, and FAI tools.
- **Direct data capture** from CMMs, scanners, and digital gauges populates Form 3 results without manual retyping.
- **Electronic submission portals** let customers review and annotate FAI reports and dispositions.

[Inference] Digital FAI tools improve completeness and consistency, but the supplier remains accountable for verifying extracted characteristics against the released design data, since automated extraction can mis-read notes or tolerance stacks.

### Indicators for FAI Performance

| Indicator | Formula or Definition |
| --- | --- |
| First-pass FAI acceptance rate | $\dfrac{N_{accepted\ first\ submission}}{N_{submitted}} \times 100\%$ |
| FAI cycle time | Days from trigger to customer acceptance |
| Characteristic completeness | Percentage of balloons with a recorded result at first review |
| Late-detected triggers | Count of qualifying changes found after production resumed without FAI |
| Open interim dispositions | Number and age of FAI reports accepted with conditions |

### Common Rejection Reasons and Pitfalls

1. Characteristics missing from Form 3, usually drawing notes or referenced specifications.
2. Revision mismatches among the drawing, Form 1, and the evidence attachments.
3. Article produced with prototype tooling or a non-production process, so the result does not represent the approved process.
4. Missing special process certificates or approvals, or processors that were not on the approved source list.
5. Results recorded without equipment identification, or with out-of-calibration equipment.
6. Unresolved or unreferenced nonconformances.
7. Partial FAI scopes that cannot be justified against the triggering change.
8. Failure to perform FAI after a trigger event, such as a program change, tool replacement, or production lapse.
9. Assembly FAI with no evidence of component-level verification.
10. Copy-forward of a previous FAI report without actually re-inspecting affected characteristics.

### Best Practices

- Plan the FAI during manufacturing process planning so tooling, gauges, and inspection programs exist before the first run.
- Balloon from the released design data, and perform a two-way completeness check before inspection starts.
- Qualify measurement methods and uncertainties for tight-tolerance and geometric characteristics in advance.
- Link engineering change, tooling, and program management systems to FAI triggers so qualifying events automatically open a review.
- Maintain a documented rule for partial FAI scope, and record the rationale in each partial report.
- Include sub-tier FAI and process approval status in the supplier management system, not only in paper files.
- Retain FAI records for the period required by contract and keep them retrievable, since customers and regulators may request them years after delivery.

**Conclusion**

First Article Inspection establishes, with objective evidence, that a defined process and its inputs can deliver a conforming article against every design requirement. Across a tiered supply chain, FAI is most effective when requirements flow down clearly, evidence flows up traceably, and change triggers are detected at every tier before changed product ships. Treating FAI as a living baseline, rather than a one-time deliverable, protects form, fit, and function through the full production life of a part.

**Related Topics**

- SAE AS9102 form-by-form completion and common audit findings
- Production Part Approval Process (PPAP) and its comparison with FAI
- AS9145 and aerospace advanced product quality planning
- Special process control and Nadcap accreditation
- Measurement uncertainty, decision rules, and guard banding (ISO 14253-1)
- Geometric dimensioning and tolerancing (ASME Y14.5, ISO GPS) for characteristic definition
- Nonconforming product control and customer concession processes
- Configuration and change management across tiers
- Model-based definition and the Quality Information Framework (QIF)
- Supplier approval, flow-down of requirements, and sub-tier surveillance