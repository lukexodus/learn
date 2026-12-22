## Nonconformance and Corrective Action Systems


### Purpose and Scope

A **nonconformance** (also called a nonconformity) is the failure of a product, process, or service to fulfil a specified requirement. The requirement may come from a drawing, a specification, a contract, a regulation, or an internal procedure. A **nonconformance and corrective action system** is the set of procedures, records, roles, and software that detects such events, controls the affected material, determines why they happened, and prevents them from happening again.

Three terms are often confused:

| Term | Meaning | Example |
| --- | --- | --- |
| Correction | Action to eliminate a detected nonconformance | Sort out and scrap the bad parts |
| Corrective action | Action to eliminate the *cause* of a nonconformance and prevent recurrence | Add an automatic tool-wear lockout |
| Preventive / risk-reduction action | Action to eliminate the cause of a *potential* nonconformance | Apply the lockout to similar machines that have not yet failed |

In a tiered supply chain the problem is more complex than in a single plant:

- A defect found at the OEM may have been created at Tier-3 (for example a raw-material property) and passed unnoticed through Tier-2 and Tier-1.
- Containment must happen at every tier that holds suspect material, and each tier needs its own records.
- Root cause analysis and corrective action must cross organizational boundaries, with different confidentiality, cost, and authority concerns.

**Key Points**

- Containment stops the spread, disposition handles the material, and corrective action fixes the cause. These are three different jobs, and closing a case after only the first two is the most common failure of such systems.
- Every serious nonconformance has two root causes to find: why it *occurred* and why it *escaped* detection.
- The system's maturity shows in its effectiveness checks and recurrence rates, not in how fast reports are closed.

### Standards and Regulatory Foundations

Requirements vary by industry, contract, and edition, so confirm the current text before relying on any clause number.

| Framework | Relevant elements (summary) |
| --- | --- |
| ISO 9001:2015 | Clause 8.7 control of nonconforming outputs; clause 10.2 nonconformity and corrective action |
| IATF 16949:2016 (automotive) | Control of nonconforming product, problem solving (10.2.3), error-proofing (10.2.4), customer-specific requirements such as controlled shipping |
| AS9100D (aerospace) | Clauses 8.7 and 10.2, with customer approval often required for use-as-is and repair dispositions per contract |
| ISO 13485:2016 (medical devices) | Control of nonconforming product (8.3), corrective action (8.5.2), preventive action (8.5.3) |
| 21 CFR Part 820 (US medical devices) | Quality management system regulation with corrective and preventive action expectations; it was revised to align with ISO 13485, with the revision taking effect in 2026 |

ISO 9001:2015 keeps the requirement to react to nonconformities and take corrective action, and replaces the older standalone "preventive action" clause with risk-based thinking. Regulated sectors typically retain explicit preventive action language.

### Nonconformance Lifecycle

```mermaid
flowchart TD
    A["Detect nonconformance"] --> B["Identify and segregate"]
    B --> C["Record NCR and notify"]
    C --> D["Interim containment across tiers"]
    D --> E{"Material disposition by MRB"}
    E --> F["Scrap, rework, repair, return, sort, or use as is"]
    F --> G{"Recurrence risk or systemic cause?"}
    G -- No --> Z["Close as correction only"]
    G -- Yes --> H["Issue SCAR or open CAPA"]
    H --> I["Root cause: occurrence and escape"]
    I --> J["Define and verify permanent corrective action"]
    J --> K["Implement and validate"]
    K --> L{"Effectiveness verified?"}
    L -- No --> I
    L -- Yes --> M["Standardize: update FMEA, control plan, flow down"]
    M --> N["Close and record lessons learned"]
```

| Stage | Output |
| --- | --- |
| Detect | Observation tied to a requirement, with lot, serial, and location data |
| Identify and segregate | Tagged, physically or electronically quarantined material |
| Record | Nonconformance report (NCR) with unique ID |
| Contain | Documented search and sort across all locations holding suspect stock |
| Disposition | Approved decision with named authority |
| Investigate | Verified root causes and an escape analysis |
| Correct and prevent | Implemented actions with owners and dates |
| Verify | Objective evidence that the problem has not recurred |
| Close | Updated documents and recorded lessons learned |

### Detection Points and Escape Analysis

Nonconformances are found at different points, and the point of detection says a great deal about system strength.

| Detection point | Notes |
| --- | --- |
| Supplier in-process or final inspection | Cheapest to fix, since the defect never ships |
| Buyer incoming inspection | The tier-to-tier checkpoint; sampling-based detection is probabilistic |
| In-process at the buyer | Defect has already consumed material and labor |
| Final inspection or test | Late detection raises rework and scrap cost |
| Customer or field return | Highest cost, and a signal that earlier controls failed |
| Audit or data analysis | Systemic issues found before product failures |

The **escape point** is the earliest control step that *should* have caught the defect but did not. Finding it is the second half of any investigation, because a corrected process without a stronger detection layer remains vulnerable to the next unknown failure.

### Classification, Severity, and Triage

| Class | Typical meaning | Typical response |
| --- | --- | --- |
| Critical | Safety, regulatory, or legal exposure | Immediate stop-ship, executive notification, full 8D or CAPA |
| Major | Likely failure or functional impact | Formal SCAR and root cause analysis |
| Minor | No functional impact | Correction and trend monitoring |

Triage should also weigh recurrence (new versus repeat event), quantity affected, customer impact, and whether product has left the building. Failure Mode and Effects Analysis (FMEA) links naturally here. The older risk priority number is calculated as $RPN = S \times O \times D$ (severity, occurrence, detection). The current AIAG & VDA FMEA handbook replaces it with an action-priority rating, so check which method your customers require.

### Containment

**Containment** limits the exposure while the investigation proceeds. The key question is where suspect material might be, and the answer is usually broader than the first report suggests.

| Location | Containment action |
| --- | --- |
| Supplier finished goods | Hold and sort before any further shipment |
| Supplier WIP and raw material | Check for the same cause |
| In transit | Identify and divert or intercept |
| Buyer receiving and stores | Quarantine, tag, block in the inventory system |
| Buyer WIP and finished goods | Trace, sort, or segregate affected builds |
| Downstream customers or field | Notification; field action or recall assessment where severity warrants |

A critical output of containment is the **clean point**: the first lot, date code, or serial number known to be free of the defect. It lets the team stop sorting once evidence is solid, and it feeds traceability for the field.

Traceability must reach **one step up and one step down** at minimum, meaning each tier can say which lot of its input went into which lot of its output. Without that genealogy, containment collapses into either sorting everything or guessing.

### Disposition and Material Review

A **Material Review Board (MRB)** decides what to do with nonconforming material. Its members usually include quality, engineering, and supply chain, with the customer involved where the contract requires.

| Disposition | Definition | Authority note |
| --- | --- | --- |
| Scrap | Destroy or discard | Internal authority; track cost |
| Rework | Reprocess so the item meets the original requirement | Needs an approved procedure and reinspection |
| Repair | Action so the item is usable but may not fully meet the original requirement | Often needs customer approval under contract |
| Return to supplier (RTV) | Send back with a SCAR | Cost-recovery and replacement terms apply |
| Sort | 100% inspection to segregate good from bad | Who pays should be defined in the agreement |
| Use as is (concession or deviation) | Accept with a documented technical justification | Frequently needs customer concession; never a default choice |

Disposition criteria should be written down: engineering risk assessment, impact on fit, form, function, and safety, regulatory limits, and cost.

**Example**

A nonconformance event costs a Tier-1 plant the following (illustrative figures):

| Cost element | Calculation | Cost |
| --- | --- | --- |
| Scrap | 1,200 units × $3.50 | $4,200 |
| Sorting labor | 2 operators × 16 h × $22 | $704 |
| Expedited freight | Replacement shipment | $1,850 |
| Line downtime | 3 h × $900 | $2,700 |
| **Total** |  | **$9,454** |

This sum is the amount a chargeback or cost-recovery clause would typically be measured against. Recording it per event also feeds cost-of-poor-quality reporting.

### Root Cause Analysis Methods

| Method | Best used for |
| --- | --- |
| 5 Whys | Simple, single-path problems; quick drill-down |
| Ishikawa (fishbone) | Brainstorming across man, machine, method, material, measurement, environment |
| Is / Is-not analysis | Narrowing a problem by comparing where and when it does and does not occur |
| Change analysis | Defects that began recently, by listing what changed |
| Fault tree analysis | Complex systems with multiple interacting failures |
| Pareto analysis | Prioritizing which problem to attack first |
| FMEA review | Checking whether the failure mode was anticipated and what its detection control was |

Two practical rules improve quality of investigations:

1. **Ask both questions.** Why did it occur, and why was it not detected earlier?
2. **Reach the system level.** "Operator error" and "inspector missed it" are rarely root causes. The question is why the system allowed that error to happen or go unnoticed (unclear work instruction, tooling that permits wrong assembly, inadequate gauge, missing control).

**Example (5 Whys)**

A crimped terminal exceeds the crimp-height limit.

1. *Why did the crimp height exceed the limit?* The applicator die was worn.
2. *Why was the die worn beyond its limit?* It ran past its service life.
3. *Why did it run past its service life?* Maintenance was scheduled by calendar time, not by stroke count.
4. *Why was it scheduled by calendar time?* The maintenance plan was written when volumes were low and never revised.
5. *Why was it never revised?* The process for reviewing maintenance plans after volume changes does not exist.

The fifth answer points to a system cause, which is where a durable corrective action belongs.

**Pareto illustration**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 440" width="640" height="440" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="640" height="440" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Pareto Chart of Receiving Nonconformances by Category (svg_diagram)</text>

<g stroke="#dddddd" stroke-width="1">
<line x1="70" y1="50" x2="570" y2="50" />
<line x1="70" y1="127.5" x2="570" y2="127.5" />
<line x1="70" y1="205" x2="570" y2="205" />
<line x1="70" y1="282.5" x2="570" y2="282.5" />
</g>

<g stroke="#111111" stroke-width="1.5">
<line x1="70" y1="50" x2="70" y2="360" />
<line x1="70" y1="360" x2="570" y2="360" />
<line x1="570" y1="50" x2="570" y2="360" />
</g>

<g font-size="11" fill="#333333" text-anchor="end">
<text x="64" y="364">0</text>
<text x="64" y="286.5">25</text>
<text x="64" y="209">50</text>
<text x="64" y="131.5">75</text>
<text x="64" y="54">100</text>
</g>

<g font-size="11" fill="#333333" text-anchor="start">
<text x="576" y="364">0%</text>
<text x="576" y="286.5">25%</text>
<text x="576" y="209">50%</text>
<text x="576" y="131.5">75%</text>
<text x="576" y="54">100%</text>
</g>

<g fill="#1f77b4">
<rect x="90" y="217.4" width="60" height="142.6" />
<rect x="190" y="276.3" width="60" height="83.7" />
<rect x="290" y="316.6" width="60" height="43.4" />
<rect x="390" y="335.2" width="60" height="24.8" />
<rect x="490" y="344.5" width="60" height="15.5" />
</g>

<polyline fill="none" stroke="#ff7f0e" stroke-width="2.5" points="120,217.4 220,133.7 320,90.3 420,65.5 520,50" />
<g fill="#ff7f0e">
<circle cx="120" cy="217.4" r="4" />
<circle cx="220" cy="133.7" r="4" />
<circle cx="320" cy="90.3" r="4" />
<circle cx="420" cy="65.5" r="4" />
<circle cx="520" cy="50" r="4" />
</g>
<g font-size="11" fill="#111111" text-anchor="middle">
<text x="120" y="207">46%</text>
<text x="220" y="123">73%</text>
<text x="320" y="80">87%</text>
<text x="420" y="56">95%</text>
<text x="520" y="42">100%</text>
</g>

<g font-size="11" fill="#333333" text-anchor="middle">
<text x="120" y="377">Dimensional</text>
<text x="120" y="391">n = 46</text>
<text x="220" y="377">Surface</text>
<text x="220" y="391">n = 27</text>
<text x="320" y="377">Wrong part</text>
<text x="320" y="391">n = 14</text>
<text x="420" y="377">Documents</text>
<text x="420" y="391">n = 8</text>
<text x="520" y="377">Packaging</text>
<text x="520" y="391">n = 5</text>
</g>

<g font-size="12" fill="#111111">
<rect x="300" y="408" width="14" height="10" fill="#1f77b4" />
<text x="320" y="417">Count (left axis)</text>
<line x1="430" y1="413" x2="456" y2="413" stroke="#ff7f0e" stroke-width="2.5" />
<text x="462" y="417">Cumulative % (right axis)</text>
</g>
</svg>

The illustrative data (100 nonconformances in one quarter) shows that the first two categories account for 73% of events. A Pareto view like this directs corrective action effort to the few causes that dominate.

### The 8D Method

The **8D** (Eight Disciplines) process is a structured team-based problem-solving format widely used in automotive and related industries, and often the required format for SCAR responses.

| Step | Name | Key output |
| --- | --- | --- |
| D0 | Prepare and emergency response | Symptom, need for the 8D, any immediate protective action |
| D1 | Establish the team | Cross-functional members with a named champion and leader |
| D2 | Describe the problem | Quantified is/is-not description, tied to the requirement |
| D3 | Interim containment | Verified containment actions at all locations |
| D4 | Identify root causes | Verified occurrence cause and escape cause |
| D5 | Choose and verify permanent corrective actions | Selected actions with evidence they resolve the cause |
| D6 | Implement and validate | Actions in place, with validation data |
| D7 | Prevent recurrence | Updates to FMEA, control plan, procedures; horizontal deployment to similar products and processes |
| D8 | Recognize the team | Closure and lessons learned |

Related formats include PDCA (Plan-Do-Check-Act), A3 reports, and DMAIC for problems needing deeper statistical analysis. The format matters less than the discipline: verified causes, verified actions, verified results.

### Strength of Corrective Actions

Not all actions are equally durable. A useful ranking, from strongest to weakest:

| Strength | Type | Example |
| --- | --- | --- |
| Strongest | Eliminate the cause by design change or error-proofing | Redesign the part so it cannot be assembled backwards |
| Strong | Engineered controls that prevent or automatically detect | Stroke counter that locks the press at die life |
| Moderate | Process controls and monitoring | Statistical process control with defined reaction plan |
| Weak | Procedures, checklists, warnings | Updated work instruction |
| Weakest | Training, reminders, added inspection | "Retrain the operator" |

An action plan built solely from the bottom two rows is a signal that the root cause was not reached or that the system lacks the will to change.

### Verifying Effectiveness

Closing an action does not prove it worked. Effectiveness verification means gathering objective evidence over a defined period or volume:

- No recurrence across a stated number of lots, units, or time period.
- Process capability or control chart evidence on the affected characteristic.
- Confirmation that the improved detection control catches a deliberately introduced test condition (for example a known-bad sample).
- Audit of the changed process to confirm the new method is actually in use.

For attribute data, a **success-run** calculation gives a statistical basis. If $n$ consecutive units are all conforming, the minimum $n$ for confidence $C$ that the true conforming proportion is at least $R$ is:

$$n = \left\lceil \frac{\ln(1-C)}{\ln R} \right\rceil$$

**Output**

| Required reliability $R$ | Confidence $C$ | Consecutive conforming units needed |
| --- | --- | --- |
| 95% | 90% | 45 |
| 99% | 95% | 299 |
| 99.9% | 95% | 2,995 |

This calculation assumes independent units, random selection, and a process stable enough that the sample represents future output, so it supports verification rather than replacing process monitoring.

### Nonconformance and Corrective Action Across Tiers

#### SCAR Flow-Down

A **Supplier Corrective Action Request (SCAR)** is the formal request from a buyer asking a supplier to contain a problem, identify root causes, and implement corrective action. In a chain, SCARs cascade downward, and responses cascade back up.

```mermaid
flowchart LR
    C["Customer or OEM"] -- "Complaint or NCR" --> T1["Tier-1 supplier"]
    T1 -- "SCAR flow-down" --> T2["Tier-2 supplier"]
    T2 -- "SCAR flow-down" --> T3["Tier-3 supplier"]
    T3 -- "Containment and root cause" --> T2
    T2 -- "Containment and root cause" --> T1
    T1 -- "Consolidated 8D response" --> C
```

A complete SCAR typically carries:

- Part number, lot or serial numbers, quantity affected, and detection location
- Requirement violated, with evidence (measurements, photos, test data)
- Required response dates
- Containment expectations
- Cost implications, per the supplier quality agreement

#### Illustrative Response Timelines

Timelines are set by contract and customer-specific requirements, so treat the following as an example of common structure rather than a standard.

| Milestone | Example target |
| --- | --- |
| Acknowledge receipt | Within 1 business day |
| Interim containment confirmed | Within 24–48 hours |
| Root cause and corrective action plan | Within 5–10 business days |
| Implementation and effectiveness evidence | Within 30–90 days |

When a customer sets a deadline for the whole chain, the Tier-1 must allocate part of that time to its own sub-tiers, so flow-down should state sub-tier due dates explicitly.

#### Escalation Ladder

| Level | Trigger | Typical response |
| --- | --- | --- |
| Standard SCAR | Single nonconformance | Normal 8D response |
| Formal escalation | Late response, ineffective action, or repeat event | Management review with supplier leadership |
| Controlled shipping | Serious or repeated escapes | Additional containment at the supplier's expense, verified by the buyer |
| Business hold / probation | Persistent failure | Restriction on new awards |
| Disqualification or re-sourcing | Continued failure after support | Exit plan with transition controls |

Names and levels differ by company and by customer-specific requirements.

#### Tier-Specific Issues

- **Attribution.** Cause may sit at a sub-tier. The Tier-1 remains accountable to its customer and must manage the investigation rather than simply forwarding the SCAR.
- **Confidentiality.** Sub-tier process data may be proprietary. Agreements should define what evidence is shared and with whom.
- **Cost recovery.** Chargeback terms should be defined in advance, including whether they cover sorting, rework, line downtime, and field costs.
- **Common causes across suppliers.** A Tier-3 material problem may appear as unrelated defects at several Tier-2 suppliers, so cross-supplier trending is part of the system.

### Worked Example

**Example**

A Tier-1 plant receives a lot of 2,000 crimp terminals from a Tier-2 supplier.

1. **Detection.** The incoming inspection sample of 125 shows 4 terminals above the upper crimp-height limit. The plan's accept number is 3, so the lot is rejected.
2. **Containment.** The remaining 1,875 units stay in quarantine. The plant traces 230 terminals already issued to the line and finds no completed harnesses affected after checking the genealogy records. The supplier identifies 5,000 more units in its warehouse and 2,000 in transit, and sorts all of them.
3. **Disposition.** The MRB returns the lot to the supplier for 100% sort, with sorting cost charged back per the quality agreement. Conforming units are replaced from sorted stock.
4. **Root cause, occurrence.** The applicator die was worn past its limit. Maintenance was scheduled by calendar days, not stroke count.
5. **Root cause, escape.** The supplier's in-process check measured the first piece of each shift with a gauge of limited resolution, so gradual drift went unseen.
6. **Corrective action.** A stroke counter with automatic lockout at die life (strong), and in-line crimp monitoring with a defined reaction plan (moderate). The control plan and FMEA are updated, and the same controls are deployed on similar presses (horizontal deployment).
7. **Effectiveness verification.** 299 consecutive conforming units give 95% confidence that the nonconforming proportion is below 1%. The buyer also tracks the next three lots, and the SCAR closes only after those pass.

### Data Model and Workflow Automation

An electronic quality management system (eQMS) usually models the process as a record with a controlled workflow.

| Entity | Typical fields |
| --- | --- |
| NCR | ID, date, location, part and lot, quantity, requirement violated, severity class, detector, status |
| Containment record | Location, quantity checked, quantity affected, verified by, date |
| Disposition | Decision, justification, approver, customer concession reference |
| CAPA / SCAR | Linked NCR IDs, root causes, actions, owners, due dates, effectiveness criteria, closure evidence |
| Supplier record | Rating, escalation level, open SCARs, PPM history |

Integration points include the ERP (to block or release inventory), the supplier portal (to send SCARs and receive responses), and the product data system (to link to FMEA and control plans).

**Example**

```python
import math
from enum import Enum

class NCRState(str, Enum):
    OPEN = "open"
    CONTAINED = "contained"
    DISPOSITIONED = "dispositioned"
    INVESTIGATING = "investigating"
    ACTION_IMPLEMENTED = "action_implemented"
    VERIFYING = "verifying"
    CLOSED = "closed"

ALLOWED = {
    NCRState.OPEN: {NCRState.CONTAINED},
    NCRState.CONTAINED: {NCRState.DISPOSITIONED},
    # correction-only closure is allowed when no recurrence risk is found
    NCRState.DISPOSITIONED: {NCRState.INVESTIGATING, NCRState.CLOSED},
    NCRState.INVESTIGATING: {NCRState.ACTION_IMPLEMENTED},
    NCRState.ACTION_IMPLEMENTED: {NCRState.VERIFYING},
    # failed verification sends the case back to investigation
    NCRState.VERIFYING: {NCRState.CLOSED, NCRState.INVESTIGATING},
}

def transition(current, target):
    if target not in ALLOWED.get(current, set()):
        raise ValueError(f"Illegal transition {current.value} -> {target.value}")
    return target

def ppm(defective, units):
    return defective / units * 1_000_000

def success_run_n(reliability, confidence):
    return math.ceil(math.log(1 - confidence) / math.log(reliability))

state = NCRState.OPEN
state = transition(state, NCRState.CONTAINED)
print(state.value)                  # contained
print(ppm(36, 120_000))             # about 300
print(success_run_n(0.99, 0.95))    # 299
print(success_run_n(0.95, 0.90))    # 45
```

The state machine blocks closing a case that skipped containment or verification. Real systems add role-based approvals, mandatory fields per state, and audit trails.

### Performance Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Parts per million defective | $PPM = \dfrac{D}{U} \times 10^{6}$, where $D$ is defective units and $U$ is units received | Supplier quality level |
| Lot acceptance rate | Lots accepted ÷ lots inspected | Incoming quality trend |
| SCAR on-time response rate | SCARs answered by due date ÷ SCARs issued | Supplier responsiveness |
| Corrective action cycle time | Days from NCR open to verified closure | Process efficiency |
| Repeat nonconformance rate | Events with the same failure mode as a previous closed case ÷ total events | Effectiveness of corrective actions |
| Cost of poor quality | Internal failure plus external failure costs | Business case for prevention |
| Escape rate | Defects found downstream that an earlier control should have caught | Detection strength |

**Example**

A supplier ships 120,000 units and 36 are found defective: $PPM = 36/120000 \times 10^{6} = 300$.

A low closure cycle time with a high repeat rate indicates cases are being closed without real cause removal.

### Common Pitfalls

- Closing after containment or disposition only, with no investigation.
- Accepting "operator error" or "inspector error" as the end of the analysis.
- Relying on training, reminders, or extra inspection as the sole corrective action.
- Skipping the escape analysis, which leaves detection controls unchanged.
- Not extending the action to similar products, processes, or suppliers (horizontal deployment).
- No effectiveness criteria defined at the time the action is approved.
- Blame-oriented culture that discourages early reporting.
- Treating SCARs as paperwork exchange, with no technical review of the supplier's response.
- Poor traceability, forcing containment to guess rather than target.

**Conclusion**

A nonconformance and corrective action system works when it separates containment, disposition, and corrective action, finds both the occurrence and escape causes, ranks actions by strength, and proves effectiveness with data before closure. In a tiered chain it must also carry that discipline across organizational boundaries through clear flow-down, traceability, defined timelines, and fair cost terms. The measure of the system is falling repeat rates and falling cost of poor quality, not the number of reports closed.

**Related Topics**

- Supplier quality agreements and requirement flow-down across tiers
- Failure mode and effects analysis and control plan maintenance
- Error-proofing (poka-yoke) design principles
- Product traceability, lot genealogy, and recall or field-action management
- Supplier scorecards, rating, and development programs
- Cost of poor quality accounting
- Statistical process control and process capability for effectiveness verification
- Internal and supplier quality auditing