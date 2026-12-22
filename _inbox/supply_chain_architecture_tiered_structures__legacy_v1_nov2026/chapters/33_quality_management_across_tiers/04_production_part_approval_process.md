## Production Part Approval Process

The Production Part Approval Process (PPAP) is a standardized method for proving that a supplier understands every engineering design record and specification requirement, and that its manufacturing process can consistently produce conforming parts at the quoted production rate. It was developed by the Automotive Industry Action Group (AIAG) and is one of the automotive "Core Tools." It is now referenced by IATF 16949 and by many customer-specific requirements (CSRs). In a tiered supply chain, PPAP acts as the formal gate that converts a nominated part into an approved source of production supply, at every tier from the raw material producer to the vehicle or equipment manufacturer.

### Purpose and Scope

PPAP answers one question for the customer: **can this supplier, using this process, on this tooling, at this rate, repeatedly make parts that meet all requirements?**

Specific objectives:

- Verify that the supplier correctly interpreted drawings, specifications, and special characteristics.
- Demonstrate process capability and process control (not just one good part).
- Confirm that the measurement systems used to judge conformance are adequate.
- Create a retained, auditable evidence baseline (the "approved state") against which later changes are judged.
- Provide a documented customer disposition (approved, interim approved, or rejected) before volume shipments begin.

PPAP applies to production parts, service parts, production materials, and bulk materials (with a bulk-material-specific checklist). It does not apply to prototype builds, although prototype learnings feed the evidence.

**Key Points**

- PPAP is *evidence-based approval*, not an inspection of a single sample.
- The package consists of up to 18 elements, and a Part Submission Warrant (PSW) summarizes and certifies them.
- Five submission levels determine what is sent to the customer versus retained at the supplier.
- Approval is tied to a specific part number, revision level, tooling, process, plant location, and rate. Changing any of these can trigger resubmission.
- Requirements vary by customer, industry, and edition of the manual. Behavior described here reflects the commonly referenced AIAG fourth edition (2006) and IATF 16949 expectations, and a customer's CSR always takes precedence.

### Where PPAP Fits in Quality Planning

PPAP is the final output gate of a broader quality planning framework. The related Core Tools it draws on are summarized below.

| Core Tool | One-Line Refresher | Role in PPAP |
| --- | --- | --- |
| Advanced Product Quality Planning (APQP) | A phased framework (plan, design, process development, validation, feedback) for launching products | PPAP is the validation-phase deliverable of APQP |
| Failure Mode and Effects Analysis (FMEA) | Structured risk analysis of design (DFMEA) or process (PFMEA) failure modes | DFMEA and PFMEA are PPAP elements and drive the Control Plan |
| Control Plan | A document specifying how each characteristic is controlled, measured, and reacted to | Mandatory PPAP element, aligned to the PFMEA |
| Measurement System Analysis (MSA) | Statistical evaluation of gauge and measurement variation | Required evidence that data in the package is trustworthy |
| Statistical Process Control (SPC) | Use of control charts and capability indices to monitor process behavior | Source of the initial process study results |

```mermaid
flowchart TD
    A["Trigger: new part or significant change"] --> B["Confirm submission level and CSRs"]
    B --> C["Compile 18-element evidence"]
    C --> D["Significant production run at production rate"]
    D --> E["Dimensional, material, capability and MSA results"]
    E --> F["Complete PSW and submit"]
    F --> G{"Customer review"}
    G -->|"Full approval"| H["Ship production quantities"]
    G -->|"Interim approval"| I["Ship limited quantity and execute corrective action plan"]
    I --> C
    G -->|"Rejected"| J["Root cause analysis and resubmit"]
    J --> C
```

### PPAP Across Tiered Supply Structures

In a multi-tier supply chain, every supplier is simultaneously a *customer* of the tier beneath it and a *supplier* to the tier above it. PPAP therefore operates as a cascade:

- The OEM defines the PPAP requirements, the submission level, and CSRs. It approves the Tier 1 submission.
- The Tier 1 supplier submits to the OEM. It then imposes equivalent (or risk-adjusted) PPAP requirements on its own Tier 2 suppliers for purchased components, sub-assemblies, and special processes.
- The Tier 2 supplier submits to Tier 1 and flows requirements to Tier 3 (typically raw material, resin, castings, or commodity inputs).
- Each approval is logically dependent on the tier beneath it. A Tier 1 PPAP is only credible if the sub-tier inputs it consumes were themselves approved.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" role="img" aria-label="PPAP cascade across supply tiers">
<rect width="800" height="450" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">PPAP Cascade Across Supply Tiers (svg_diagram)</text>
<rect x="40" y="60" width="260" height="60" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="170" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">OEM</text>
<rect x="40" y="150" width="260" height="60" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="170" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">Tier 1 Supplier</text>
<rect x="40" y="240" width="260" height="60" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="170" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">Tier 2 Supplier</text>
<rect x="40" y="330" width="260" height="60" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="170" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">Tier 3 Supplier (Raw Material)</text>
<line x1="100" y1="120" x2="100" y2="148" stroke="#334155" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="240" y1="148" x2="240" y2="122" stroke="#334155" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="100" y1="210" x2="100" y2="238" stroke="#334155" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="240" y1="238" x2="240" y2="212" stroke="#334155" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="100" y1="300" x2="100" y2="328" stroke="#334155" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="240" y1="328" x2="240" y2="302" stroke="#334155" stroke-width="2" marker-end="url(#arrowhead)" />
<text font-family="Arial, sans-serif" font-size="13" fill="#0f172a">
<tspan x="330" y="86">Defines PPAP level, CSRs and special characteristics;</tspan>
<tspan x="330" y="104">issues disposition on the Tier 1 submission</tspan>
<tspan x="330" y="176">Submits PPAP to OEM; approves Tier 2 PPAP for</tspan>
<tspan x="330" y="194">purchased components and special processes</tspan>
<tspan x="330" y="266">Submits PPAP to Tier 1; flows requirements to</tspan>
<tspan x="330" y="284">Tier 3 and sub-tier special-process providers</tspan>
<tspan x="330" y="356">Provides material certifications, lab reports,</tspan>
<tspan x="330" y="374">lot traceability and process capability evidence</tspan>
</text>

<text x="40" y="425" font-family="Arial, sans-serif" font-size="13" fill="`#334155`">Down arrows: requirements flow-down (drawings, CSRs, special characteristics)</text>

<text x="40" y="443" font-family="Arial, sans-serif" font-size="13" fill="`#334155`">Up arrows: PSW and evidence submitted for approval</text>

</svg>

#### Responsibilities by Tier

| Concern | OEM | Tier 1 | Tier 2 / Tier 3 |
| --- | --- | --- | --- |
| Sets submission level | Yes, for Tier 1 | Yes, for its own sub-suppliers | Yes, if it has sub-suppliers |
| Reviews and dispositions PSW | Tier 1 submissions | Tier 2 submissions | Tier 3 submissions |
| Owns DFMEA | Often, for build-to-print parts | Only if design-responsible | Rarely |
| Owns PFMEA and Control Plan | Not applicable | For its processes | For its processes |
| Controls special processes (heat treat, plating, welding) | Defines requirements | Assesses or audits sub-tier providers | Executes under assessed control |
| Retains approved-state records | For its own file | For all sub-tier PPAPs it approved | For its own submission |

#### Directed-Buy and Nominated Sources

When an OEM nominates (directs) a specific Tier 2 supplier to a Tier 1, commercial and PPAP responsibility can become ambiguous. A well-governed arrangement specifies in writing:

- Who receives and dispositions the Tier 2 PPAP (typically the Tier 1, with OEM visibility).
- Who bears the cost of resubmissions and delays.
- How change notifications travel (Tier 2 to Tier 1 to OEM) and within what notice period.

#### Backward Scheduling of a Multi-Tier Cascade

Because each tier needs the tier below it approved before it can build its own representative production run, submission dates must be scheduled backward from the start of production (SOP). A simple planning model is:

$$S_{k+1} = S_k - (R_k + B_k + L_k)$$

Where $S_k$ is the submission date of tier $k$, $R_k$ is the time tier $k$ needs to review the sub-tier submission, $B_k$ is a buffer for one resubmission cycle, and $L_k$ is tier $k$'s lead time to run its production trial with approved inputs.

**Example** (illustrative durations in weeks)

| Tier | Submission Date | Computation |
| --- | --- | --- |
| Tier 1 to OEM | SOP − 8 | OEM-required lead time before SOP |
| Tier 2 to Tier 1 | SOP − 15 | $-8 - (2 + 2 + 3) = -15$ |
| Tier 3 to Tier 2 | SOP − 20 | $-15 - (2 + 1 + 2) = -20$ |

The negative-offset arithmetic shows why raw-material and sub-tier PPAPs are on the critical path of a launch, even though they are the least visible to the OEM.

### Triggers for Submission

PPAP is required before first production shipment of a new part and whenever a significant change occurs. Commonly cited triggers include:

1. A new part or product, or a new part number.
2. Use of a different construction or material than the previously approved part.
3. Production from new or modified tooling (excluding perishable tools), including replacement or additional tooling.
4. Production after refurbishment or rearrangement of existing tooling or equipment.
5. Production from tooling or equipment transferred to a different plant site, or from an additional site.
6. A change of sub-supplier for parts, non-equivalent materials, or services (such as heat treating or plating) that affect fit, form, function, durability, or performance.
7. Production after tooling has been inactive for volume production for twelve months or more.
8. Engineering changes to the product, production part drawings, specifications, or materials.
9. A new or changed test or inspection method.
10. Correction of a discrepancy on a previously submitted part.

**Key Points**

- Some changes require submission only if the customer is notified and requests it. The supplier must still notify the customer of the change, because suppliers do not decide alone what is "insignificant."
- A sub-tier change (item 6) is a primary mechanism by which PPAP obligations propagate up the chain. A Tier 3 change in resin grade can force Tier 2, Tier 1, and potentially OEM re-approval.
- The exact list varies by customer and by industry. Verify against the applicable CSR.

### The 18 PPAP Elements

| # | Element | Content | Notes |
| --- | --- | --- | --- |
| 1 | Design Records | Ballooned drawing of the part and a copy of the design record, including drawings for components | Ballooned drawings number each characteristic for traceability to results |
| 2 | Authorized Engineering Change Documents | Documents for any change not yet reflected in the design record | Engineering change notices (ECNs) with customer approval |
| 3 | Customer Engineering Approval | Evidence of engineering approval, for example engineering trial approval | Required when specified by the customer |
| 4 | Design FMEA | Design risk analysis | Typically required only when the supplier is design-responsible |
| 5 | Process Flow Diagram | Flow from receiving through shipping, including outsourced steps | Must correspond to the PFMEA and Control Plan |
| 6 | Process FMEA | Risk analysis of each process step | Drives the Control Plan and special characteristics |
| 7 | Control Plan | Controls, methods, sample sizes, frequencies, and reaction plans | Covers prototype, pre-launch, and production phases as required |
| 8 | Measurement System Analysis Studies | Gage R&R, bias, linearity, stability, attribute agreement studies | For all new or modified gauges listed in the Control Plan |
| 9 | Dimensional Results | Measured values for every dimension on the ballooned drawing | One part per production process or cavity |
| 10 | Material and Performance Test Results | Chemical, physical, mechanical, and functional results | Per the drawing, specification, or Control Plan |
| 11 | Initial Process Studies | Capability and performance data for special characteristics | Control charts and capability indices |
| 12 | Qualified Laboratory Documentation | Lab scope and accreditation evidence | Commonly accredited to ISO/IEC 17025 or accepted by the customer |
| 13 | Appearance Approval Report (AAR) | Approval of color, grain, texture, and surface for appearance items | Applicable only to parts with appearance requirements |
| 14 | Sample Production Parts | Parts from the significant production run | Quantity and labeling per customer |
| 15 | Master Sample | Signed sample retained as a reference | Retained at the supplier and the customer as applicable |
| 16 | Checking Aids | Description of aids, with dimensional verification for each | Calibration and fitment evidence |
| 17 | Customer-Specific Requirements | Records proving each CSR was addressed | A customer-defined list that varies |
| 18 | Part Submission Warrant (PSW) | The summary certificate attesting to the whole package | Always submitted, at every level |

#### Element Details

##### Design Records and Engineering Changes (Elements 1–3)

The ballooned drawing assigns a unique number to each dimension, note, and specification. Dimensional and material results are cross-referenced to those balloon numbers so a reviewer can trace every requirement to a result. If the production part reflects a change that has not yet been formally released in the design record, an authorized engineering change document must exist and be referenced on the PSW.

##### Process Flow Diagram, PFMEA, and Control Plan (Elements 5–7)

These three documents must be consistent, forming a traceable chain:



```
Process Flow step  ->  PFMEA failure mode / cause / control  ->  Control Plan row
```

A common audit finding is a PFMEA that lists a high-severity failure mode with no corresponding Control Plan control, or a Control Plan containing a characteristic that does not appear in the process flow.

The Control Plan for each characteristic typically specifies:

- The characteristic (product or process) and whether it is a special characteristic.
- The specification or tolerance.
- The evaluation or measurement technique and the gauge identification.
- Sample size and frequency.
- The control method (for example, an X-bar and R chart, a poka-yoke, or 100% inspection).
- The reaction plan for out-of-control or nonconforming conditions.

##### Measurement System Analysis (Element 8)

Data is only as credible as the instrument that produced it. For variable data, Gage Repeatability and Reproducibility (Gage R&R) quantifies measurement variation. The common calculations are:

$$\%GRR = \frac{\sigma_{GRR}}{\sigma_{TV}} \times 100$$



$$\sigma_{TV} = \sqrt{\sigma_{GRR}^2 + \sigma_{PV}^2}$$



$$ndc = 1.41 \times \frac{\sigma_{PV}}{\sigma_{GRR}}$$

Where $\sigma_{GRR}$ is the combined repeatability and reproducibility standard deviation, $\sigma_{PV}$ is the part-to-part variation, $\sigma_{TV}$ is the total variation, and $ndc$ is the number of distinct categories the gauge can discriminate.

| %GRR | Common Interpretation |
| --- | --- |
| Below 10% | Generally acceptable |
| 10% to 30% | May be acceptable depending on importance, cost, and customer agreement |
| Above 30% | Generally unacceptable, so improve the measurement system |

A common expectation is $ndc \geq 5$. Some customers evaluate %GRR against tolerance instead of total variation. Confirm the basis the customer expects.

##### Dimensional Results (Element 9)

The supplier measures parts from the significant production run and records the actual value for each balloon-numbered characteristic. One part per production process (for example, per cavity, mold, die, or line) is normally included. The result table commonly contains:

| Balloon | Characteristic | Specification | Measured | Evaluation Tool | Result |
| --- | --- | --- | --- | --- | --- |
| 1 | Bore diameter | 10.00 ± 0.30 mm | 10.04 mm | Air gauge G-117 | OK |
| 2 | Flange thickness | 6.50 ± 0.20 mm | 6.57 mm | Micrometer M-042 | OK |
| 3 | Surface hardness | 58–62 HRC | 60 HRC | Hardness tester H-009 | OK |

##### Material and Performance Tests (Element 10) and Qualified Laboratory (Element 12)

Each material or performance requirement on the drawing or in the Control Plan needs a corresponding test result showing the specification, the test method, the quantity tested, the date, and the accept or reject verdict. Testing must be performed by a laboratory whose scope covers the test, normally an internal lab with documented scope or an accredited external lab (commonly ISO/IEC 17025) acceptable to the customer.

##### Initial Process Studies (Element 11)

The study demonstrates that the process is stable and capable for characteristics designated as special by the customer or the supplier. Unless the customer states otherwise, the typical baseline is:

- Data taken from a significant production run, commonly a minimum of 300 consecutive pieces.
- Control charts (for example, X-bar and R, or individuals and moving range) showing stability before capability indices are interpreted.
- Capability and performance indices computed for each special characteristic.

The indices are defined as:

$$C_p = \frac{USL - LSL}{6\sigma_{within}}$$



$$C_{pk} = \frac{\min(USL - \bar{x},\ \bar{x} - LSL)}{3\sigma_{within}}$$



$$P_{p} = \frac{USL - LSL}{6s}$$



$$P_{pk} = \frac{\min(USL - \bar{x},\ \bar{x} - LSL)}{3s}$$

Where $USL$ and $LSL$ are the upper and lower specification limits, $\bar{x}$ is the process mean, $\sigma_{within}$ is the short-term (within-subgroup) estimate of variation, and $s$ is the overall (long-term) sample standard deviation.

The widely used acceptance guidance is:

| Index Value | Customer Interpretation |
| --- | --- |
| Greater than 1.67 | Process currently meets the requirement, so generally acceptable |
| 1.33 to 1.67 | Process is acceptable but may need improvement, and customer review is common |
| Less than 1.33 | Process does not meet the requirement, so generally not acceptable without a plan |

Performance indices ($P_{pk}$) are commonly used for initial studies because long-term stability has not yet been demonstrated, and capability indices ($C_{pk}$) apply once the process is shown to be stable. Customers differ on which index and which threshold they apply, so confirm in the CSR. For attribute characteristics, customers commonly expect evidence such as a very low defect rate over a defined sample, or an equivalent statistical demonstration.

##### Appearance, Samples, Master Sample, and Checking Aids (Elements 13–16)

- The AAR applies only to parts with appearance requirements and records the approval of color (often with color-measurement data), grain, gloss, and texture against a customer-approved standard.
- Sample production parts come from the same significant production run as the dimensional results.
- The master sample is a signed reference used to train operators and calibrate visual judgment. Its retention period follows the customer's requirement, commonly the life of the part plus a defined period.
- Checking aids (fixtures, templates, gauges) need documented dimensional verification, a calibration record, and a description. Any engineering change must be reflected in the aid.

##### Customer-Specific Requirements (Element 17)

Every OEM publishes its own supplier quality requirements covering items such as submission portals, labeling, packaging, extra capability thresholds, and run-at-rate expectations. Element 17 holds objective evidence that each applicable CSR was met.

### The Part Submission Warrant

The Part Submission Warrant (PSW) is the one-page certification that summarizes the PPAP. It is the only element submitted at every level.

The PSW typically carries:

- Part name, part number, drawing and engineering change level, and release date.
- Customer purchase order or tooling number.
- Safety and regulatory indication.
- Organization (manufacturing) name, supplier code, and address.
- Material reporting status (for example, IMDS or other substance reporting).
- Reason for submission (initial, engineering change, tooling change, and so on).
- Requested submission level.
- Submission results (dimensional, material, functional, appearance, statistical).
- A declaration that the samples represent parts made during a significant production run, at the quoted production rate, with the same processes, and that all requirements were met, with any deviations explained.
- Mold, die, tool, line, or cavity numbers, where applicable.
- An authorized supplier signature and the customer disposition.

**Key Points**

- Signing the PSW is a legal-grade declaration. An unsupported or falsified warrant is a serious quality and contractual breach.
- Deviations must be disclosed on the warrant. A "clean" warrant that hides known nonconformance undermines the entire approval.

### Submission Levels

| Level | Definition |
| --- | --- |
| 1 | Warrant only (and the Appearance Approval Report for designated appearance items) submitted to the customer |
| 2 | Warrant with product samples and limited supporting data submitted to the customer |
| 3 | Warrant with product samples and complete supporting data submitted to the customer (default if not otherwise specified) |
| 4 | Warrant and other requirements as defined by the customer |
| 5 | Warrant with product samples and complete supporting data reviewed at the supplier's manufacturing location |

The distribution of evidence by level is commonly presented as follows. In the matrix, **S** means submitted to the customer with a copy retained by the supplier, **R** means retained by the supplier and available to the customer on request, and ***** means retained or submitted as specified by the customer.

| Element | L1 | L2 | L3 | L4 | L5 |
| --- | --- | --- | --- | --- | --- |
| Design Records (proprietary components/details) | R | S | S | * | R |
| Design Records (all other) | R | R | S | * | R |
| Authorized Engineering Change Documents | R | S | S | * | R |
| Customer Engineering Approval | R | R | S | * | R |
| Design FMEA | R | R | S | * | R |
| Process Flow Diagram | R | R | S | * | R |
| Process FMEA | R | R | S | * | R |
| Control Plan | R | R | S | * | R |
| Measurement System Analysis Studies | R | R | S | * | R |
| Dimensional Results | R | S | S | * | R |
| Material and Performance Test Results | R | S | S | * | R |
| Initial Process Studies | R | R | S | * | R |
| Qualified Laboratory Documentation | R | S | S | * | R |
| Appearance Approval Report | S | S | S | * | R |
| Sample Production Parts | R | S | S | * | R |
| Master Sample | R | R | R | * | R |
| Checking Aids | R | R | R | * | R |
| Customer-Specific Requirements | R | R | S | * | R |
| Part Submission Warrant | S | S | S | S | S |

The matrix reflects the commonly published AIAG convention. Always confirm the level and distribution requirements with the specific customer and edition in use.

#### Choosing Levels Between Tiers

Level 3 is the default between OEMs and Tier 1 suppliers. Between a Tier 1 and its sub-suppliers, a risk-based allocation is common:

| Part Risk | Supplier Maturity | Suggested Level (Tier 1 to Tier 2) |
| --- | --- | --- |
| High (safety, regulatory, special characteristics) | New or unproven | 3 or 5 |
| High | Proven, stable history | 3 |
| Medium | New or unproven | 3 |
| Medium | Proven, stable history | 2 |
| Low (standard commodity, no special characteristics) | Proven, stable history | 1 or 2 |

[Inference] This matrix is a common practice pattern rather than a requirement of the published standard, and organizations should define their own rules in a documented supplier quality procedure.

### Customer Disposition

After reviewing the submission, the customer assigns one of three dispositions:

| Disposition | Meaning | Supplier Obligation |
| --- | --- | --- |
| Full approval | The part meets all customer requirements | The supplier may ship production quantities and must be scheduled to maintain the approved state |
| Interim approval | Permits shipment for a limited time or quantity because the submission does not yet meet every requirement | The supplier must submit a corrective action plan with deadlines and resubmit for full approval |
| Rejected | The submission does not meet requirements | Production shipment is not authorized. The supplier must correct and resubmit |

Interim approval is not a pass. It is a time-limited, quantity-limited permission with an obligation, and shipping beyond the authorized quantity or date without full approval is a nonconformance.

### Worked Example: Capability Evaluation of Special Characteristics

The following script computes capability and performance indices from summary statistics of a significant production run and assigns a disposition guide based on the commonly used 1.67 and 1.33 thresholds.

**Example**

```python
from dataclasses import dataclass


@dataclass
class Characteristic:
    name: str
    lsl: float
    usl: float
    mean: float
    sigma_within: float
    sigma_overall: float


def indices(c: Characteristic):
    half_margin = min(c.usl - c.mean, c.mean - c.lsl)
    cp = (c.usl - c.lsl) / (6 * c.sigma_within)
    cpk = half_margin / (3 * c.sigma_within)
    pp = (c.usl - c.lsl) / (6 * c.sigma_overall)
    ppk = half_margin / (3 * c.sigma_overall)
    return cp, cpk, pp, ppk


def disposition(ppk: float) -> str:
    if ppk >= 1.67:
        return "Acceptable"
    if ppk >= 1.33:
        return "Conditionally acceptable (customer review)"
    return "Not acceptable"


characteristics = [
    Characteristic("Bore diameter (mm)", 9.70, 10.30, 10.02, 0.04, 0.05),
    Characteristic("Flange thickness (mm)", 9.70, 10.30, 10.12, 0.05, 0.06),
]

for c in characteristics:
    cp, cpk, pp, ppk = indices(c)
    print(
        f"{c.name}: Cp={cp:.2f} Cpk={cpk:.2f} "
        f"Pp={pp:.2f} Ppk={ppk:.2f} -> {disposition(ppk)}"
    )
```

**Output**

```text
Bore diameter (mm): Cp=2.50 Cpk=2.33 Pp=2.00 Ppk=1.87 -> Acceptable
Flange thickness (mm): Cp=2.00 Cpk=1.20 Pp=1.67 Ppk=1.00 -> Not acceptable
```

The second characteristic shows why centering matters. Its spread alone ($P_p = 1.67$) would look healthy, but the mean sits close to the upper limit, so $P_{pk}$ collapses to 1.00. Real submissions use the full 300-piece data set and chart stability first. Exact floating-point output may differ in the last digit depending on the platform, though the rounded values shown are expected.

### Governing Sub-Tier PPAP

A Tier 1 that merely forwards a Tier 2 certificate without assessing it has not actually controlled its supply base. Mature organizations establish the following controls.

#### Requirements Flow-Down

IATF 16949 expects organizations to communicate applicable requirements, including special characteristics, to external providers. A practical flow-down package contains:

- The released drawing and specification at the correct revision.
- Special characteristic designations and their symbols.
- The required PPAP submission level and the evidence format.
- Applicable CSRs from the OEM.
- Change notification rules and response times.
- Records retention requirements (commonly the part's active production life plus one calendar year).

#### Special Process Control

Processes whose output cannot be fully verified by inspection (heat treating, plating, coating, welding, soldering, molding, casting) deserve additional oversight. AIAG publishes Continuous Quality Improvement (CQI) process assessments for many of these, including CQI-9 for heat treat, CQI-11 for plating, CQI-12 for coating, CQI-15 for welding, CQI-17 for soldering, CQI-23 for molding, and CQI-27 for casting. A Tier 1 commonly requires a satisfactory assessment of the sub-tier special process alongside the PPAP.

#### Change Management Across Tiers

```mermaid
sequenceDiagram
    participant T3 as Tier 3
    participant T2 as Tier 2
    participant T1 as Tier 1
    participant OEM as OEM
    T3->>T2: Notify resin source change
    T2->>T2: Assess impact on form, fit, function
    T2->>T1: Change notification and PPAP resubmission
    T1->>T1: Review sub-tier PPAP and assess own impact
    T1->>OEM: Notify change and resubmit if required
    OEM-->>T1: Disposition
    T1-->>T2: Disposition
    T2-->>T3: Release of approved source
```

The central principle is that no tier is permitted to introduce a significant change silently, and every tier must be able to demonstrate where the change propagates.

### Related Standards and Industry Variants

| Industry or Region | Equivalent Framework | Notes |
| --- | --- | --- |
| Automotive (global) | AIAG PPAP with IATF 16949 clause 8.3.4.4 (product approval process) | IATF 16949 requires conformance to the customer's recognized product approval process |
| German automotive | VDA 2, Production Process and Product Approval | A comparable approach with its own sample and documentation levels |
| Aerospace | AS9102 First Article Inspection and AS9145 (APQP and PPAP for aerospace) | Aerospace emphasizes first article inspection and configuration control |
| Medical devices | Process validation (IQ, OQ, PQ) under ISO 13485 and regulatory rules | Validation protocols and design history files serve the approval purpose |

### Key Performance Indicators

An organization managing PPAP across a supply base can monitor:

$$FTA = \frac{N_{approved\ first\ submission}}{N_{submitted}} \times 100\%$$

Where $FTA$ is the first-time approval rate. Other common indicators include:

- Average PPAP cycle time from request to full approval.
- Number of interim approvals outstanding and their age.
- Percentage of sub-tier PPAPs approved before the dependent tier's submission date.
- Count of PPAP triggers detected late (for example, unnotified sub-supplier changes found at audit).

### Common Rejection Reasons and Pitfalls

1. Dimensional results that do not cover every ballooned characteristic.
2. Parts built on prototype or soft tooling rather than production tooling.
3. Samples not drawn from a significant production run at the quoted rate.
4. Control Plan, PFMEA, and process flow that are inconsistent with each other.
5. MSA studies missing for gauges used to collect the PPAP data.
6. Capability indices below thresholds, or computed on unstable data.
7. Revision level mismatch between the PSW, the drawing, and the evidence.
8. Missing material certifications or lab documentation that falls outside the lab's scope.
9. Submission delayed because a sub-tier PPAP was never completed, which affects the whole cascade.
10. Unnotified process or sub-supplier changes discovered after approval.

### Best Practices

- Start PPAP planning when the part is nominated, not when tooling arrives, and build backward schedules for every tier.
- Maintain a single source of truth for the approved-state baseline: drawing revision, process, tooling, gauges, and sub-suppliers.
- Verify consistency among the process flow, PFMEA, and Control Plan before submitting any evidence.
- Qualify measurement systems first, so data collection does not need to be repeated.
- Use a documented risk-based rule for sub-tier submission levels and audit the rule's results.
- Link PPAP to change management so a trigger event automatically opens a resubmission review.
- Retain records for the required period and ensure they remain retrievable.

[Inference] Electronic supplier portals, digital signatures, and linked product lifecycle management data are increasingly used to speed submission and reduce revision-mismatch errors. Adoption and capabilities vary by organization and customer.

**Conclusion**

PPAP converts quality planning into objective proof. In a tiered supply structure, the approval is only as strong as its weakest tier, so the cascade of requirements flowing down and evidence flowing up must be planned, scheduled, and governed deliberately. Suppliers that treat PPAP as an ongoing baseline-maintenance discipline rather than a one-time document exercise achieve faster launches, fewer escapes, and more resilient multi-tier supply chains.

**Related Topics**

- Advanced Product Quality Planning (APQP) phases and gateway reviews
- Process FMEA and Control Plan alignment, including the AIAG and VDA harmonized FMEA method
- Measurement System Analysis for variable and attribute data
- Statistical Process Control and process capability analysis
- Special characteristics identification and flow-down
- Supplier quality management and sub-tier development under IATF 16949
- Run-at-rate and production capacity verification
- Change management and customer notification requirements
- First Article Inspection (AS9102) and the aerospace AS9145 approach
- Special process assessments (CQI series)