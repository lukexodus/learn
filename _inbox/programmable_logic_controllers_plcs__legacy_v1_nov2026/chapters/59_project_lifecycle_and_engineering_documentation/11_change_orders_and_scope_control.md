## Change Orders and Scope Control


### Overview

**Scope** is the total set of work, deliverables, and acceptance criteria that a Programmable Logic Controller (PLC) project must produce. **Scope control** is the discipline of keeping the delivered work aligned with the agreed scope baseline, and of handling every deviation through a formal, documented process. A **change order** (also called a variation order, or VO) is the formal contractual document that authorizes a change to the scope, price, schedule, or other terms of an agreement.

PLC and automation projects are especially exposed to scope change for several reasons:

- Requirements are often discovered progressively. Operators and process engineers refine their expectations once they see the HMI, alarm lists, and sequences.
- Software is easy to change, so small requests appear cheap even when their test, documentation, and validation impact is large.
- Field conditions (undocumented wiring, existing equipment behavior, changed process) frequently differ from design assumptions.
- Safety, cybersecurity, and regulatory requirements can alter the design late in the project.
- Hardware obsolescence and supply chain changes can force component substitutions.

**Key Points**

- A change is any deviation from the approved scope baseline. It is not a change if the work was already within the contracted scope, and it is not a change if it corrects a defect in delivered work.
- No change work should start without written authorization, except under a defined emergency procedure that is itself documented.
- Every change must be assessed for impact on cost, schedule, quality, safety, cybersecurity, risk, testing, and documentation, not just on programming hours.
- Approved changes update the scope baseline, schedule baseline, cost baseline, and all affected engineering documents. An approved change that is not reflected in the documents produces mismatched drawings, programs, and test records.
- Cumulative effect matters. Many individually small changes can add up to a significant overrun ("scope creep").
- Contractual rights and obligations depend on the specific contract and jurisdiction. This content is general technical and project management guidance and is not legal advice. Contract terms should be confirmed with qualified legal counsel.

### Defining the Scope Baseline

The **scope baseline** is the approved reference against which all change is measured. In PMBOK terms, it consists of the scope statement, the Work Breakdown Structure (WBS), and the WBS dictionary. In a PLC project, the baseline is made concrete through a set of controlled documents:

| Document | Role in Scope Definition |
| --- | --- |
| Scope of Work (SOW) | Contractual statement of what is and is not included |
| Functional Design Specification (FDS) | Describes control philosophy, sequences, interlocks, alarms, modes |
| I/O list | Defines every input and output point, its type, signal range, and tag |
| Network architecture drawing | Defines controllers, remote I/O, switches, drives, and protocols |
| Interface list | Defines boundaries with other systems and other contractors |
| P&IDs or machine layout drawings | Define the process or machine being controlled |
| Hardware bill of materials | Defines PLC, I/O, panels, and field instruments supplied |
| Safety Requirements Specification (SRS) | Defines safety functions and required integrity levels |
| Acceptance criteria and test plan | Defines how completion will be demonstrated at FAT and SAT |
| Assumptions, exclusions, and clarifications | Records what was assumed and what is out of scope |

**Factory Acceptance Test (FAT)** is verification of the control system at the vendor or integrator facility before shipment. **Site Acceptance Test (SAT)** is verification at the final installation site.

#### Example WBS Structure

```text
1.0 Project Management
    1.1 Planning and reporting
    1.2 Risk and change control
2.0 Engineering
    2.1 Functional design
    2.2 Electrical design (schematics, panel layout, cable schedule)
    2.3 Network design
3.0 Procurement and Fabrication
    3.1 PLC and I/O hardware
    3.2 Control panel build
4.0 Software
    4.1 PLC program
    4.2 HMI / SCADA
    4.3 Alarm and historian configuration
5.0 Testing
    5.1 FAT
    5.2 SAT
6.0 Installation and Commissioning
7.0 Documentation and Training
    7.1 As-built documents
    7.2 O&M manuals
    7.3 Operator and maintenance training
```

#### Clarity Mechanisms That Prevent Disputes

- State **spare capacity** explicitly (for example, "20% spare I/O points per module type, installed and wired to terminals"). Without a stated figure, "adequate spare" is a common source of disagreement.
- Define who owns each interface (for example, who supplies the communication protocol documentation for a third-party skid).
- Define how many HMI screens, alarms, trend groups, and reports are included, or give unit rates for extras.
- Record the **revision** of every baseline document in the contract.
- List exclusions as carefully as inclusions (for example, "field instrument calibration is excluded").

### Scope Management Processes

| Process | Purpose |
| --- | --- |
| Plan Scope Management | Define how scope will be defined, validated, and controlled |
| Collect Requirements | Gather and document stakeholder needs |
| Define Scope | Convert requirements into a detailed scope statement |
| Create WBS | Decompose scope into manageable work packages |
| Validate Scope | Obtain formal acceptance of deliverables (FAT, SAT, document approval) |
| Control Scope | Monitor status and manage changes to the baseline |

### Understanding What Counts as a Change

Before a change order is raised, the first question is whether the request is truly a change. Three outcomes are possible: it is already in scope (a clarification), it is a defect or nonconformance (rework), or it is new or different work (a change).

```mermaid
flowchart TD
    A["Request or discovery received"] --> B{"Is the work described in the approved baseline documents?"}
    B -->|"Yes"| C{"Does delivered work fail to meet the baseline?"}
    C -->|"Yes"| D["Defect or nonconformance: corrective action at supplier cost, per contract and warranty terms"]
    C -->|"No"| E["Clarification: no change; record answer in RFI log"]
    B -->|"No"| F{"Is the baseline ambiguous or silent on this item?"}
    F -->|"Yes"| G["Escalate for interpretation under contract terms; record decision"]
    F -->|"No"| H["Raise Change Request"]
    G --> H
```

#### Typical PLC Project Examples

| Situation | Usual Classification | Notes |
| --- | --- | --- |
| Customer asks for 24 extra I/O points beyond the agreed spare allowance | Change | Priced by unit rate or estimate |
| Logic does not follow the approved FDS sequence | Defect | Correct at supplier cost; retest |
| Operator requests a different alarm priority scheme after FDS sign-off | Change | Affects FDS, program, HMI, test procedures |
| Existing field device found wired differently than drawings the customer supplied | Depends on the contract | Often a change if the customer owns drawing accuracy; confirm in contract |
| Vendor discontinues a specified I/O module and a substitute is required | Depends on the contract | Responsibility for obsolescence is a contractual matter |
| Regulator introduces a new safety requirement during the project | Usually a change | Check contract clauses on change in law or standards |
| Engineer adds extra diagnostics screens not requested by anyone | Not a change (gold plating) | Unauthorized extras consume budget and add risk; avoid |
| FDS says "pump alternation" without specifying logic and customer expects duty/standby/assist | Ambiguity | Interpretation required; document decision |

#### Related Terms

| Term | Meaning |
| --- | --- |
| Change Request (CR) | A proposal to change the baseline; may be approved, rejected, or deferred |
| Change Order (CO) / Variation Order (VO) | The approved contractual instrument that implements the change |
| Engineering Change Request / Notice (ECR/ECN) | Technical change to a design, product, or document set |
| Request for Information (RFI) / Technical Query (TQ) | A question about unclear requirements; may lead to a CR |
| Change Directive | A written instruction to proceed with work before price and time are finally agreed |
| Field Change Request | A change raised on site during installation or commissioning |
| Management of Change (MOC) | Formal safety-focused process for changes to process, equipment, procedures, or control systems |
| Scope creep | Uncontrolled growth in scope without matching adjustment in time, cost, or resources |
| Gold plating | Adding unrequested features beyond requirements |
| Redline | A marked-up drawing or document recording a field modification |

### Sources of Change

| Source | Examples |
| --- | --- |
| Client-driven | New product variants; expanded production rate; added reports; changed operating philosophy |
| Design errors and omissions | Missing I/O; incorrect signal types; unclear interlocks |
| Site and field conditions | Undocumented existing wiring; unexpected electrical noise; space constraints |
| Regulatory and safety | New standard edition; findings from hazard review; safety validation gaps |
| Cybersecurity | Network segmentation requirements; remote access rules |
| Supplier and logistics | Obsolescence; long lead times; substitute components |
| Process or operational | Revised sequences after trials; changed raw materials |
| Internal engineering | Optimization, standardization, or correction of internal design |

Changes discovered late are more expensive than the same change made early, because more work must be redone and re-verified. The following diagram illustrates the general relationship qualitatively. The curve shape is illustrative and the actual magnitude varies widely by project and organization [Inference].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380" width="600" height="380" role="img" font-family="sans-serif">
<title>Relative Cost of Change by Project Phase (svg_diagram)</title>
<text x="300" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Relative Cost of Change by Project Phase (svg_diagram)</text>
<line x1="80" y1="60" x2="80" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="300" x2="560" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="236" y1="60" x2="236" y2="300" stroke="#888" stroke-width="1" stroke-dasharray="5,4" />
<text x="240" y="75" font-size="11" fill="currentColor">Design freeze</text>
<polyline points="110,293 194,285 278,271 362,241 446,183 530,80" fill="none" stroke="#d9534f" stroke-width="3" />
<circle cx="110" cy="293" r="5" fill="#d9534f" />
<circle cx="194" cy="285" r="5" fill="#d9534f" />
<circle cx="278" cy="271" r="5" fill="#d9534f" />
<circle cx="362" cy="241" r="5" fill="#d9534f" />
<circle cx="446" cy="183" r="5" fill="#d9534f" />
<circle cx="530" cy="80" r="5" fill="#d9534f" />
<text x="110" y="325" text-anchor="middle" font-size="11" fill="currentColor">Concept</text>
<text x="194" y="325" text-anchor="middle" font-size="11" fill="currentColor">Design</text>
<text x="278" y="325" text-anchor="middle" font-size="11" fill="currentColor">Software</text>
<text x="362" y="325" text-anchor="middle" font-size="11" fill="currentColor">FAT</text>
<text x="446" y="325" text-anchor="middle" font-size="11" fill="currentColor">Commissioning</text>
<text x="530" y="325" text-anchor="middle" font-size="11" fill="currentColor">Operation</text>
<text x="74" y="304" text-anchor="end" font-size="11" fill="currentColor">Low</text>
<text x="74" y="74" text-anchor="end" font-size="11" fill="currentColor">High</text>
<text transform="translate(28,180) rotate(-90)" text-anchor="middle" font-size="12" fill="currentColor">Relative cost of change</text>
<text x="320" y="355" text-anchor="middle" font-size="12" fill="currentColor">Project phase</text>
</svg>

### The Change Control Process

```mermaid
flowchart TD
    A["1. Identify and raise Change Request"] --> B["2. Log and assign unique CR number"]
    B --> C["3. Preliminary screening: valid, duplicate, or already in scope"]
    C --> D["4. Technical and commercial impact analysis"]
    D --> E["5. Estimate cost and schedule effect"]
    E --> F{"6. Change Control Board decision"}
    F -->|"Approve"| G["7. Issue Change Order; customer and supplier sign"]
    F -->|"Reject"| H["Record reason; notify requester"]
    F -->|"Defer"| I["Hold with review date"]
    G --> J["8. Update baselines and engineering documents"]
    J --> K["9. Implement change under configuration control"]
    K --> L["10. Verify, test, and obtain acceptance"]
    L --> M["11. Close change and update change log"]
```

#### Step Details

**1. Identify and raise.** Anyone may identify a potential change, but a controlled request form must be completed. Verbal requests are converted to written requests promptly.

**2. Log.** The document controller or project manager assigns a unique number (for example, CR-017) and records it in the change register.

**3. Screen.** The request is checked for validity, duplication, and whether it is actually within scope, using the classification logic shown earlier.

**4. Impact analysis.** Every discipline assesses its effect (see the impact table below).

**5. Estimate.** Cost, schedule, resources, and risk are quantified.

**6. Decision.** The authorized body or person approves, rejects, or defers.

**7. Change order.** For approved changes, a formal change order is signed by authorized representatives of both parties.

**8. Update baselines.** Scope, schedule, cost baselines and all affected documents are revised and re-issued.

**9. Implement.** Work proceeds under configuration management, with each revision traceable to the change number.

**10. Verify.** Affected tests are re-executed, regression testing is performed where needed, and acceptance is recorded.

**11. Close.** The change is marked closed only after all documents and test records are updated.

#### Change Request Form: Recommended Fields

| Field | Purpose |
| --- | --- |
| CR number and revision | Unique reference |
| Date raised and requester | Traceability and notice dating |
| Title and detailed description | What is proposed |
| Reason and category | Client request, design error, site condition, regulatory, and so on |
| Affected baseline documents | Which documents must change |
| Priority (urgent, normal, low) | Drives review speed |
| Impact assessment summary | Cost, schedule, quality, safety, cybersecurity, risk |
| Alternatives considered | Cheaper or simpler options |
| Decision, date, and approver | Authorization record |
| Implementation owner and due date | Execution accountability |
| Verification evidence | Tests or reviews that prove completion |

### Impact Analysis for PLC Projects

An impact analysis that considers only programming hours systematically underestimates changes. The following table lists the dimensions that should be considered.

| Dimension | PLC-Specific Questions |
| --- | --- |
| Hardware | Do additional I/O points exceed available spare slots, rack capacity, or power supply budget? Are new modules or panels needed? |
| Software logic | Which function blocks, sequences, and interlocks are affected? Does the change alter scan time or memory use? |
| HMI/SCADA | New screens, tags, faceplates, alarms, trends, reports? |
| Network | New nodes, IP addresses, bandwidth load, switch ports, protocol configuration? |
| Safety | Does the change affect a safety function? Is re-verification of Performance Level (PL) or Safety Integrity Level (SIL) required? |
| Cybersecurity | New firewall rules, new remote access paths, new devices to harden? |
| Electrical | Schematic, panel layout, cable schedule, terminal drawings, load calculations? |
| Documentation | FDS, I/O list, test procedures, O&M manuals, as-built drawings, spare parts list? |
| Testing | Which FAT and SAT tests must be repeated? Is regression testing needed for untouched logic that shares data or interlocks? |
| Procurement | Lead time for new items; effect on delivery schedule |
| Commissioning | Additional site time, shutdown window, outage coordination |
| Training | Revised operator and maintenance training content |
| Risk | New or changed risks; effect on contingency reserve |
| Other work packages | Ripple effects on mechanical, piping, or other contractor interfaces |

**Regression testing** means re-running previously passed tests to confirm that a change has not broken existing behavior.

### Pricing a Change

A transparent and repeatable pricing method reduces negotiation time. A common structure is:

$$C_{labor} = \sum_{j} H_j \, r_j$$



$$C_{mat} = M \, (1 + m)$$



$$C_{time} = D \cdot d$$



$$S = C_{labor} + C_{mat} + C_{time}$$



$$C_{CO} = S \, (1 + \rho)$$

where $H_j$ is the hours for activity $j$, $r_j$ is the rate for that activity, $M$ is raw material cost, $m$ is the material markup, $D$ is the number of days of schedule extension, $d$ is the daily cost of extended project overhead, and $\rho$ is a risk allowance.

#### Pricing Methods

| Method | Description | Typical Use |
| --- | --- | --- |
| Lump sum | Fixed price agreed for the change | Well-defined changes |
| Unit rate | Pre-agreed price per I/O point, HMI screen, loop, or alarm | Repetitive small changes; fast approval |
| Time and materials (T&M) | Paid on actual hours and materials | Uncertain scope |
| T&M not-to-exceed (NTE) | T&M with a ceiling price | Uncertain scope with budget protection |
| Cost-plus | Actual cost plus fee | Cost-reimbursable contracts |

Including a **rate card** (labor rates by role) and **unit price list** in the contract at signing greatly speeds up pricing and reduces disputes later.

#### Worked Example

A customer requests a new conveyor section with 32 digital inputs, 16 digital outputs, two variable frequency drives on Ethernet, a new HMI screen, and an interlock with the existing line.

| Activity | Hours | Rate ($/h) | Cost |
| --- | --- | --- | --- |
| Electrical design update | 20 | 95 | $1,900 |
| PLC programming | 40 | 110 | $4,400 |
| HMI/SCADA development | 16 | 110 | $1,760 |
| Documentation update | 12 | 85 | $1,020 |
| FAT retest | 16 | 110 | $1,760 |
| Site commissioning | 24 | 120 | $2,880 |
| Project management | 8 | 100 | $800 |
| **Labor total** | **136** |  | **$14,520** |

Materials: 32-point DI module $680, 16-point DO module $540, terminals and wiring $900, panel modification $1,200, network switch ports and cabling $380, for a raw total of $3,700. With a 15% markup, the material charge is $4,255.

Schedule impact: 3 days of extension at $450 per day equals $1,350. The risk allowance is 5%.

**Python pricing and change-log script**

```python
labor = [
    ("Electrical design update", 20, 95),
    ("PLC programming", 40, 110),
    ("HMI/SCADA development", 16, 110),
    ("Documentation update", 12, 85),
    ("FAT retest", 16, 110),
    ("Site commissioning", 24, 120),
    ("Project management", 8, 100),
]
materials = [
    ("32-point DI module", 680),
    ("16-point DO module", 540),
    ("Terminals, wiring, ferrules", 900),
    ("Panel modification", 1200),
    ("Network switch ports and cabling", 380),
]
MATERIAL_MARKUP = 0.15
DAYS_EXTENDED = 3
DAILY_SITE_COST = 450
RISK_ALLOWANCE = 0.05

total_hours = sum(h for _, h, _ in labor)
c_labor = sum(h * r for _, h, r in labor)
m_raw = sum(c for _, c in materials)
c_mat = m_raw * (1 + MATERIAL_MARKUP)
c_time = DAYS_EXTENDED * DAILY_SITE_COST
subtotal = c_labor + c_mat + c_time
c_co = subtotal * (1 + RISK_ALLOWANCE)

print(f"Labour hours       : {total_hours}")
print(f"Labour cost        : {c_labor:,.2f}")
print(f"Material (raw)     : {m_raw:,.2f}")
print(f"Material (+markup) : {c_mat:,.2f}")
print(f"Schedule impact    : {c_time:,.2f}")
print(f"Subtotal           : {subtotal:,.2f}")
print(f"Risk allowance     : {subtotal * RISK_ALLOWANCE:,.2f}")
print(f"Change order price : {c_co:,.2f}")

print()
original = 250000.00
log = [
    ("CO-001", "Approved", round(c_co, 2)),
    ("CO-002", "Approved", 6400.00),
    ("CO-003", "Rejected", 5200.00),
    ("CO-004", "Pending", 9250.00),
]
approved = sum(v for _, s, v in log if s == "Approved")
pending = sum(v for _, s, v in log if s == "Pending")
print(f"Approved total     : {approved:,.2f}")
print(f"Change growth      : {approved / original * 100:.1f}%")
print(f"Revised contract   : {original + approved:,.2f}")
print(f"Pending exposure   : {pending:,.2f}")
```

**Output**

```text
Labour hours       : 136
Labour cost        : 14,520.00
Material (raw)     : 3,700.00
Material (+markup) : 4,255.00
Schedule impact    : 1,350.00
Subtotal           : 20,125.00
Risk allowance     : 1,006.25
Change order price : 21,131.25

Approved total     : 27,531.25
Change growth      : 11.0%
Revised contract   : 277,531.25
Pending exposure   : 9,250.00
```

The cumulative growth and revised contract value are computed as:

$$G = \frac{\sum_{k} CO_k}{C_0} \times 100\%$$



$$C_{rev} = C_0 + \sum_{k} CO_k$$

with only **approved** change orders included in the sums. Pending change orders represent exposure but are not yet contractual. Schedule is handled the same way, but only changes that extend the critical path extend the completion date:

$$T_{rev} = T_0 + \sum_{k} \Delta T_k$$

where $\Delta T_k$ is the critical-path extension caused by change $k$ (often zero).

### Change Order Document Template

```text
CHANGE ORDER No.: CO-001            Revision: 0
Project:          Packaging Line 3 Control Upgrade
Contract No.:     ______            Date: ______

1. Description of change
   Add conveyor section C4: 32 DI, 16 DO, 2 VFDs (Ethernet), 1 HMI screen,
   interlock with existing line sequence.

2. Reason for change
   Customer request CR-001 dated ______ (new conveyor added to layout).

3. Affected baseline documents (current -> new revision)
   FDS Rev B -> Rev C ; I/O List Rev D -> Rev E ; Network Drawing Rev A -> Rev B ;
   Test Procedure FAT-01 Rev A -> Rev B

4. Price adjustment
   Labor ..................... 14,520.00
   Materials (incl. markup) ..  4,255.00
   Schedule impact ...........  1,350.00
   Risk allowance ............  1,006.25
   TOTAL ..................... 21,131.25
   Pricing basis: Lump sum

5. Schedule adjustment
   FAT date moves from ______ to ______ (+3 working days)
   Final completion date: unchanged / revised to ______

6. Other terms
   Warranty, payment milestones, and exclusions as per main contract.

7. Authorization
   Customer: ____________  Name/Title: ________  Date: ______
   Supplier: ____________  Name/Title: ________  Date: ______
```

### Governance: The Change Control Board and Delegated Authority

A **Change Control Board (CCB)** is the group authorized to approve or reject changes. Smaller changes are usually delegated to individuals so that the board does not become a bottleneck. The following thresholds are illustrative; actual limits depend on organization and contract.

| Change Value or Effect | Approval Authority (Example) |
| --- | --- |
| Up to $5,000, no schedule effect, no safety effect | Project manager |
| $5,000 to $25,000, or minor schedule effect | Project manager plus customer representative |
| Above $25,000, or critical-path delay, or any safety-function effect | Full CCB (customer sponsor, supplier management, safety engineer) |

| Role | Responsibility |
| --- | --- |
| Requester | Raises the request with a clear reason |
| Project manager | Owns the process, logs, and communicates decisions |
| Lead controls engineer | Technical impact analysis and estimate |
| Estimator or commercial manager | Pricing and contractual position |
| Safety engineer | Assesses effect on safety functions and validation |
| OT security lead | Assesses cybersecurity impact |
| Customer representative | Approves on behalf of the owner; confirms operational need |
| Document controller | Logs changes and controls document revisions |
| Configuration manager | Controls software versions, baselines, and releases |

#### Change Request Status Values

| Status | Meaning |
| --- | --- |
| Draft | Being prepared by requester |
| Submitted | Awaiting screening |
| Under review | Impact analysis in progress |
| Approved / Approved with conditions | Authorized, possibly with limits |
| Rejected | Not authorized; reason recorded |
| Deferred | Postponed with defined review date |
| Withdrawn | Requester cancelled |
| Implemented | Work complete, awaiting verification |
| Verified | Tested and accepted |
| Closed | All documents and records updated |

### Contractual Considerations

Contract structure strongly influences how changes are handled. The points below are general and must be checked against the actual agreement.

| Contract Type | Change Handling Tendency |
| --- | --- |
| Lump sum (fixed price) | Any change in scope needs a priced change order; scope definition is critical |
| Unit price | Changes priced by pre-agreed unit rates |
| Time and materials | Scope change affects budget forecasts more than price, but approvals are still needed |
| Cost-plus | Changes tracked mainly for budget and fee, but control remains necessary |

Points to verify in any contract:

- **Notice requirements and time limits.** Some contracts require that a party notify the other within a stated number of days of becoming aware of a change event, and failure to notify can affect entitlement. Confirm the exact clause.
- **Authority to instruct.** Who on the customer side is permitted to order changes? Instructions from unauthorized personnel can create disputes.
- **Change directives.** If urgent work must start before pricing is agreed, a written directive with a not-to-exceed value is safer than a verbal instruction.
- **Pricing mechanism.** Check whether rate cards, unit prices, markups, and overhead recovery are defined.
- **Time impact.** Check whether schedule extension claims require supporting analysis, and what form it must take.
- **Dispute resolution.** Understand the escalation path if parties disagree on whether work is a change.

Good records are the foundation of any claim or defense. Time sheets should be coded to the change number, daily logs should record instructions received, and correspondence should be filed with the change.

### Technical Change Control for PLC Software and Configuration

Scope control is closely linked to configuration management, which makes sure that each approved change is implemented exactly once, in the right place, and traceably.

#### Freeze Points

| Freeze Point | Meaning |
| --- | --- |
| I/O list freeze | No additions or signal-type changes without a change order |
| FDS approval | Control philosophy baselined |
| Hardware freeze | Procurement and panel build proceed on a fixed bill of materials |
| Software freeze before FAT | Only defect fixes and approved changes enter the FAT release |
| Post-SAT freeze | Changes handled as modifications under operational change control |

After each freeze, the effort and risk of change increase, so approval thresholds should tighten accordingly.

#### Linking Changes to Software Revisions

Each approved change should be traceable to a software revision. A header comment in each program unit helps maintain an audit trail:

```pascal
(*
  Program unit : PRG_Conveyor_C4
  Description  : Control of conveyor section C4 (added under CO-001)
  Revision history
  Rev  Date        Author   Change No.  Description
  1.0  2026-03-02  ABC      ----        Initial release
  1.1  2026-06-18  DEF      CO-001      Added section C4 sequence and line interlock
  1.2  2026-07-09  DEF      DEF-044     Corrected start delay (defect fix, no scope change)
*)
PROGRAM PRG_Conveyor_C4
VAR
    // ...
END_VAR
```

Comment-based revision tracking supplements, but does not replace, a version control system. Commit messages and tags can record the change number as well:

```text
git commit -m "CO-001: Add conveyor C4 sequence and interlock to line start permissive"
git tag -a FAT_RELEASE_2026-07-15 -m "Software baseline for FAT, includes CO-001 and CO-002"
```

#### Safe Implementation Practices

- Back up the existing project and controller before any modification, and store the backup with the change record.
- Compare the modified project with the baseline using a compare tool and review every difference.
- Do not use online (run-mode) changes on critical process equipment unless the procedure and platform behavior have been verified; behavior varies by PLC platform and firmware version.
- Prepare a rollback procedure and confirm it works before deployment.
- Re-run affected tests plus a regression test of related logic.
- Update the as-built documents at the same time as the code, not later.
- Where safety functions are touched, follow the applicable functional safety modification procedure and re-verify according to the standard used for the project (for example, IEC 61508, IEC 61511, ISO 13849-1, or IEC 62061 as applicable).

#### Management of Change (MOC) in Operating Plants

After handover, changes to an operating control system are typically governed by a facility **Management of Change** process. Some jurisdictions and industries require formal MOC for process-related changes (for example, certain process safety regulations). Requirements vary by region and sector, so verify the applicable regulations and company procedures. A typical MOC review considers the technical basis, safety and health effects, operating procedure changes, training needs, and authorization before the change is made and before start-up.

### Emergency and Field Changes

Urgent situations (for example, a safety concern or a production-stopping problem found during commissioning) may need immediate action. A defined expedited route prevents informal workarounds:

1. Make the area safe first; follow site permit-to-work rules.
2. Obtain verbal authorization from a named person with authority and record it immediately in writing.
3. Perform only the minimum work needed to resolve the immediate problem.
4. Raise a formal change request within an agreed time (for example, one working day) referencing the emergency.
5. Capture all field modifications as redlines and incorporate them into the as-built documents.
6. Review retrospectively to confirm the change was appropriate and fully documented.

### Scope Validation and Acceptance

**Scope validation** is the formal acceptance of completed deliverables by the customer. In PLC projects, it is usually achieved through:

- Approval of design documents at each revision
- Witnessed FAT with signed test sheets
- SAT with signed completion certificates
- Punch-list closure
- Delivery of final as-built documentation and training records

A **Requirements Traceability Matrix (RTM)** links each requirement to its design element, code module, and test case. It is a strong scope-control tool because it shows immediately which requirements, and therefore which tests, a change touches.

| Req. ID | Requirement | Design Reference | Code Module | Test Case | Status |
| --- | --- | --- | --- | --- | --- |
| REQ-014 | Line starts only if all guards closed | FDS 4.2 | PRG_Line / FB_Permissive | FAT-021 | Verified |
| REQ-031 | Conveyor C4 interlocked with C3 | FDS 4.7 (CO-001) | PRG_Conveyor_C4 | FAT-044 | Verified |

### Metrics for Scope Control

| Metric | Insight |
| --- | --- |
| Number of change requests raised, approved, rejected, deferred | Overall change volume and acceptance rate |
| Cumulative change growth $G$ | Total scope growth relative to baseline |
| Average decision cycle time | Process efficiency |
| Changes after design or software freeze | Indicator of requirements instability |
| Changes by source or cause | Targets for prevention (for example, many design errors suggests poor early review) |
| Rework hours versus change hours | Distinguishes defect correction from true change |
| Pending change exposure | Unapproved potential cost and delay |
| Unauthorized work incidents | Compliance with the process |

### Common Pitfalls

- Starting work on verbal instructions and later disputing payment
- Treating "small" requests as free, resulting in cumulative overrun
- Pricing only programming time and omitting testing, documentation, commissioning, and ripple effects
- Vague scope language such as "a complete control system" or "adequate spare capacity"
- No defined freeze points or no consequences for late changes
- Failing to update drawings, I/O lists, and test procedures after approved changes
- Mixing defect fixes with scope changes in the same record, so true change cost is unclear
- Not tracking contractual notice deadlines
- Neglecting safety and cybersecurity assessment for apparently minor software changes
- Skipping regression testing after a change
- Letting multiple people instruct the contractor without a single authorized channel
- Closing change records before documents and tests are complete

### Best Practice Checklist

1. Baseline scope with controlled documents, explicit exclusions, and stated spare capacity.
2. Agree a rate card and unit price list at contract signature.
3. Define freeze points and tighten approval as the project advances.
4. Use a single change register with unique numbers and statuses.
5. Classify each request: clarification, defect, or change.
6. Perform a multidisciplinary impact analysis, including safety, cybersecurity, and testing.
7. Price transparently using a standard method.
8. Obtain written approval from an authorized person before starting work.
9. Update baselines and all affected documents with every approved change.
10. Link software revisions and test records to change numbers.
11. Review cumulative change growth and pending exposure at each progress meeting.
12. Close each change only when verified, documented, and accepted.

**Conclusion**

Change orders and scope control protect both the customer and the supplier. A precise scope baseline reduces ambiguity, a classification step prevents defects and clarifications from being confused with changes, and a structured impact analysis exposes the full technical and commercial effect of a request. Transparent pricing and written authorization keep commercial relationships healthy, while configuration management ties each approved change to specific code, documents, and test evidence. Monitoring cumulative change growth helps teams spot scope creep before it becomes a major overrun. In PLC projects, where software appears easy to change but verification and safety implications can be significant, disciplined change control is a central part of delivering a reliable and maintainable control system.

**Related Topics**

- Requirements gathering and Functional Design Specification development
- Requirements Traceability Matrix development and maintenance
- Configuration management and version control for PLC programs
- Management of Change (MOC) in process safety
- Contract types and commercial terms for automation projects
- Estimating engineering effort and unit-rate pricing
- Risk management and contingency reserves
- FAT and SAT planning and regression testing
- As-built documentation and redline control
- Earned value management and project reporting
- Functional safety modification and re-validation procedures