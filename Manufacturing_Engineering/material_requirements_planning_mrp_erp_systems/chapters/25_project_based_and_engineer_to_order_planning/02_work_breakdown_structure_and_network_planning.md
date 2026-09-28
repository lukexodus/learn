## Work Breakdown Structure and Network Planning

### Overview

Work Breakdown Structure (WBS) and Network Planning form the backbone of Project-Based and Engineer-to-Order (ETO) planning within ERP/MRP systems. Unlike repetitive manufacturing, project-based production requires decomposing a unique deliverable into manageable, schedulable, and costable units, then sequencing the dependencies between them. WBS provides the *structural* decomposition (what work exists), while Network Planning provides the *temporal and logical* decomposition (when and in what order work happens).

### Work Breakdown Structure (WBS)

#### Definition

A WBS is a hierarchical, deliverable-oriented decomposition of the total scope of work into smaller, more manageable components. Each descending level represents an increasingly detailed definition of the project work.

#### Core Principles

- **100% Rule**: The WBS must capture 100% of the work defined by the project scope, including project management activities. Child elements must sum to 100% of the parent.
- **Deliverable-oriented, not activity-oriented**: Top levels describe *outcomes* (e.g., "Gearbox Assembly Delivered"), not verbs (e.g., "Assemble Gearbox").
- **Mutually exclusive elements**: No overlap in scope between sibling WBS elements, to avoid double-counting cost or effort.
- **8/80 Rule (heuristic)**: Work packages at the lowest level should typically represent between 8 and 80 hours of effort — small enough to control, large enough to avoid micromanagement overhead.

#### WBS Hierarchy in ERP Context



```
Level 0: Project (e.g., "Custom Press Machine #4471")
Level 1: Major Deliverables / Phases (e.g., "Engineering", "Procurement", "Fabrication", "Assembly", "Commissioning")
Level 2: Sub-deliverables (e.g., "Hydraulic Subsystem", "Control Panel")
Level 3: Work Packages (e.g., "Design Hydraulic Manifold")
Level 4: Activities/Tasks (e.g., "Draft manifold schematic", "Review with client")
```

In ERP systems (SAP PS, Oracle Projects, Microsoft Dynamics 365 Project Operations), the WBS element is a master data object that:

- Carries its own cost center/controlling object
- Can be assigned a planned budget, actual cost, and revenue
- Links to network activities for scheduling
- Serves as the account assignment object for purchase requisitions, production orders, and material reservations tied to that specific project scope

#### WBS Coding Structure

Most ERP systems use a structured numbering convention (WBS element code) that encodes hierarchy directly:



```
E-4471           (Project)
E-4471.10        (Engineering)
E-4471.10.20     (Hydraulic Subsystem Design)
E-4471.20        (Procurement)
E-4471.30        (Fabrication)
```

This coding allows automatic roll-up of costs and progress from child to parent elements — a WBS element's actual cost is the sum of all cost postings against it and its descendants.

**Key Points**

- WBS elements are *account assignment objects*, not scheduling objects — they answer "where does cost/revenue post?"
- WBS is typically built top-down (decomposition) but validated bottom-up (aggregation)
- Standard WBS templates ("template projects") are commonly reused for repeat ETO product families to accelerate quoting and planning

### Network Planning

#### Definition

A network plan (or project network) represents the *activities* required to execute the WBS work packages, along with their logical dependencies, durations, and resource requirements. Where WBS answers "what," the network answers "when" and "in what sequence."

#### Network Activities

Each network activity typically carries:

- **Activity ID and description**
- **Duration** (fixed, or calculated from work/resource capacity)
- **Predecessor/successor relationships**
- **Assigned WBS element** (for cost roll-up)
- **Resource assignments** (labor, machine, or capacity-planned work centers)
- **Material components** (linked to reservations or purchase requisitions — this is the critical bridge to MRP)

#### Relationship Types (Precedence Diagramming Method)

| Type | Name | Meaning |
| --- | --- | --- |
| FS | Finish-to-Start | Successor cannot start until predecessor finishes (most common) |
| SS | Start-to-Start | Successor cannot start until predecessor starts |
| FF | Finish-to-Finish | Successor cannot finish until predecessor finishes |
| SF | Start-to-Finish | Successor cannot finish until predecessor starts (rare) |

Relationships may include **lag** (mandatory delay, e.g., FS+5 days for curing time) or **lead** (overlap, e.g., SS−3 days for fast-tracking).

#### Critical Path Method (CPM)

The network is scheduled using forward and backward pass calculations:

- **Forward Pass**: Computes Early Start (ES) and Early Finish (EF) for each activity, moving from project start to end.
- **Backward Pass**: Computes Late Start (LS) and Late Finish (LF), moving from project end to start.
- **Total Float (Slack)**: $TF = LS - ES = LF - EF$
- **Critical Path**: The sequence of activities with zero (or minimum) float; any delay on this path delays the entire project.

$$EF = ES + Duration$$



$$LS = LF - Duration$$

**Example**

| Activity | Duration (days) | Predecessor | ES | EF | LS | LF | Float |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A - Design Manifold | 5 | — | 0 | 5 | 0 | 5 | 0 |
| B - Procure Casting | 10 | A | 5 | 15 | 5 | 15 | 0 |
| C - Machine Fixture | 4 | A | 5 | 9 | 11 | 15 | 6 |
| D - Assemble Unit | 3 | B, C | 15 | 18 | 15 | 18 | 0 |

Critical path: A → B → D (18 days total). Activity C has 6 days of float and can slip without affecting the project finish date.

#### Network Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300">
\<style\>
.node { fill: #eef4fb; stroke: #2a5d8f; stroke-width: 2; }
.crit { fill: #fdecea; stroke: #c0392b; stroke-width: 3; }
.label { font-family: sans-serif; font-size: 13px; fill: #222; }
.small { font-family: sans-serif; font-size: 11px; fill: #555; }
.edge { stroke: #333; stroke-width: 2; fill: none; marker-end: url(#arrow); }
.critedge { stroke: #c0392b; stroke-width: 3; fill: none; marker-end: url(#arrow); }
\</style\>
<rect x="30" y="120" width="110" height="60" rx="6" class="crit" />
<text x="85" y="145" text-anchor="middle" class="label">A: Design</text>
<text x="85" y="162" text-anchor="middle" class="small">5d | Float 0</text>
<rect x="230" y="120" width="110" height="60" rx="6" class="crit" />
<text x="285" y="145" text-anchor="middle" class="label">B: Procure</text>
<text x="285" y="162" text-anchor="middle" class="small">10d | Float 0</text>
<rect x="230" y="30" width="110" height="60" rx="6" class="node" />
<text x="285" y="55" text-anchor="middle" class="label">C: Machine</text>
<text x="285" y="72" text-anchor="middle" class="small">4d | Float 6</text>
<rect x="430" y="120" width="110" height="60" rx="6" class="crit" />
<text x="485" y="145" text-anchor="middle" class="label">D: Assemble</text>
<text x="485" y="162" text-anchor="middle" class="small">3d | Float 0</text>
<rect x="630" y="120" width="100" height="60" rx="6" class="node" />
<text x="680" y="150" text-anchor="middle" class="label">Milestone</text>
<path d="M140,150 L230,150" class="critedge" />
<path d="M140,150 Q180,80 230,60" class="edge" />
<path d="M340,150 L430,150" class="critedge" />
<path d="M340,60 Q400,100 430,140" class="edge" />
<path d="M540,150 L630,150" class="critedge" />

<text x="380" y="280" text-anchor="middle" class="small">Red = Critical Path (zero float). Gray = non-critical, has float.</text>

</svg>

#### Network Planning in ERP: The MRP Linkage

This is the crucial ETO-specific mechanism: network activities can carry **material components**, which is how project scheduling drives material requirements:

1. Each network activity is assigned components (raw materials, purchased parts, sub-assemblies) with required quantities and dates derived from the activity's scheduled start/finish.
2. These component assignments generate **individual/project-specific requirements** (as opposed to anonymous stock requirements) in MRP.
3. MRP runs against these project-specific requirements, generating purchase requisitions or planned orders that are **account-assigned to the WBS element and network activity**.
4. Any reschedule of the network activity (due to a predecessor slip) triggers an MRP exception message, prompting rescheduling of the associated procurement or production order — this is the mechanism that keeps procurement synchronized with the evolving project schedule.

```mermaid
flowchart LR
    WBS[WBS Element<br/>Cost Object] --> NET[Network Activity<br/>Scheduling Object]
    NET --> COMP[Material Component<br/>Assignment]
    COMP --> MRP[MRP Run]
    MRP --> PR[Purchase Requisition /<br/>Planned Order]
    PR -->|account assigned to| WBS
    NET -->|reschedule triggers| EXC[MRP Exception Message]
    EXC --> PR
```

#### Individual vs. Collective Requirements

- **Individual (project) requirements**: Materials are procured and stocked specifically for one project/WBS element; typically segregated using a **project stock** or **special stock indicator** so they cannot be consumed by other orders. This is the default mode for high-value, long-lead, or customer-specific ETO components.
- **Collective (anonymous) requirements**: Materials go into general/plant stock and are available to any demand. Used for common, low-value, standard components even within an ETO project (e.g., standard fasteners).

This distinction is configured at the material/project level and materially affects both inventory valuation (project stock is typically valuated separately) and MRP net requirements calculation logic.

#### Resource Leveling and Capacity

Network activities assigned to internal work centers consume finite capacity. Systems perform:

- **Capacity requirements planning (CRP)** against the network, checking for overloads
- **Resource leveling**: shifting non-critical (float-bearing) activities within their float window to smooth peak loads without extending the project end date
- **Resource-constrained scheduling**: extending the schedule when leveling within float is insufficient — this can shift the critical path (creating a "resource-critical path")

**Example**

If "Machine Fixture" (Activity C, float = 6 days) and another unrelated activity both need the same CNC machine in the same week, the scheduler can delay C by up to 6 days without impacting the project finish date — a leveling decision the system can automate or flag for planner review.

### Integration with Milestone Billing and Progress Tracking

In ETO environments, WBS elements and network milestones commonly drive:

- **Milestone billing**: Revenue recognition or customer invoicing tied to completion of specific WBS elements/milestones (e.g., "30% on design approval, 40% on shipment, 30% on commissioning")
- **Earned Value Management (EVM)**: WBS work packages carry Planned Value (PV); % complete on network activities feeds Earned Value (EV) calculations
  - $CPI = EV / AC$ (Cost Performance Index)
  - $SPI = EV / PV$ (Schedule Performance Index)

[Inference] Not all ERP implementations activate EVM out of the box — it's frequently a configured add-on (e.g., SAP PS Progress Analysis, MS Project Server EVM fields) rather than a default feature, so availability should be confirmed against the specific system version in use.

### Common Pitfalls

- **Over-decomposition**: WBS levels pushed too deep create excessive administrative overhead in status updates and cost postings.
- **Activity-oriented WBS**: Naming WBS elements as verbs/tasks instead of deliverables blurs the WBS/network distinction and complicates the 100% rule.
- **Ignoring float in resource decisions**: Treating all activities as equally urgent wastes leveling opportunities and can artificially extend schedules.
- **Missing material lead time in network durations**: If procurement lead time isn't reflected as network activity duration/lag, MRP-generated requisition dates can be infeasible on receipt.

**Conclusion**

WBS and Network Planning together give project-based/ETO manufacturers the two complementary lenses ERP systems need: a cost/scope hierarchy (WBS) and a time/logic sequence (Network). Their integration point — material components on network activities feeding MRP with WBS-based account assignment — is what allows a one-off, highly configured product to be procured, scheduled, and costed with the same systematic rigor as repetitive manufacturing, while preserving full project traceability.

**Related Topics**

- Critical Chain Project Management (CCPM) vs. traditional CPM
- Project Stock vs. Sales Order Stock (Special Stock Indicators)
- Milestone Billing and Revenue Recognition in Project Systems
- Capacity Leveling Algorithms (Forward/Backward Scheduling)
- Engineering Change Management impact on Network Rescheduling
- Make-to-Order vs. Engineer-to-Order Planning Strategies
- Earned Value Management (EVM) Configuration in ERP