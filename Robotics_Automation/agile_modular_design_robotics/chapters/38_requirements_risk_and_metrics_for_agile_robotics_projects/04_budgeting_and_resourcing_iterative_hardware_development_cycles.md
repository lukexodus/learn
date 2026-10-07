## Budgeting and Resourcing Iterative Hardware Development Cycles

### Overview

Budgeting and resourcing iterative hardware development cycles addresses how agile programs allocate money, personnel, and physical resources (fabrication capacity, test rigs, lab time) across sprints when a portion of the work involves physical materials and long-lead procurement, rather than the near-zero marginal cost typical of software iteration. Traditional agile budgeting assumes primarily labor-cost variability; hardware-inclusive programs must additionally budget for materials, tooling, fabrication services, and iteration-driven scrap, all of which behave differently from labor cost under an iterative development model.

### Why Hardware Budgeting Differs from Pure Software Budgeting

**Key Points**

- Software iteration cost is dominated by engineering labor time; re-running a failed build or test costs compute time, which is typically negligible relative to labor
- Hardware iteration cost includes materials consumed (machined stock, PCB fabrication runs, consumable components), tooling setup costs, and often non-recoverable engineering (NRE) charges from external fabrication vendors, none of which have a software equivalent
- Agile's preference for frequent, incremental delivery directly conflicts with hardware's economies of scale: fabricating one prototype unit per iteration is typically far more expensive per-unit than a single larger production run, creating tension between iteration frequency and cost efficiency that must be explicitly budgeted for, not treated as free
- Physical resources (test rigs, environmental chambers, machining capacity) are scarce and schedulable, unlike compute resources, which can typically be provisioned on demand

### Cost Categories Specific to Hardware Iteration

| Cost Category | Description | Software Equivalent |
| --- | --- | --- |
| Materials/consumables | Raw stock, fasteners, adhesives consumed per prototype iteration | None (software has no consumed materials) |
| Fabrication service/NRE | Vendor charges for machining, PCB fabrication, injection mold tooling | Loosely analogous to cloud compute cost, but often far higher per-iteration |
| Long-lead component procurement | Cost of components with extended order-to-delivery time | None; software dependencies are typically instantly available |
| Test rig/lab capacity | Cost or opportunity cost of scarce shared physical test infrastructure | Loosely analogous to shared CI infrastructure, but far less elastic |
| Scrap/rework | Cost of parts rendered unusable by design iteration or fabrication error | None (software "scrap" has negligible cost) |
| Calibration and certification | Cost of formal testing/certification required before or after design changes | Rare in software except for certain regulated domains |

### Budgeting Models for Iterative Hardware Development

#### 1. Milestone-Based Budget Gates

**Key Points**

- Rather than a single upfront fixed budget, hardware-inclusive agile programs commonly use milestone-based budget gates, releasing funding tranches tied to demonstrated progress (e.g., design freeze, first-article fabrication, integration test pass) rather than purely time-based sprint cadence
- This mirrors a stage-gate funding model layered on top of agile's iterative development cadence, reconciling agile's preference for continuous delivery with hardware's need for larger, discrete capital commitments at key transition points

```mermaid
flowchart LR
    A[Concept Budget Gate] --> B[Design Freeze Budget Gate]
    B --> C[First-Article Fabrication Gate]
    C --> D[Integration Test Gate]
    D --> E[Production-Readiness Gate]
```

#### 2. Iteration Budget Reserves

**Key Points**

- A dedicated iteration/rework reserve (a budget line explicitly allocated for expected design-iteration scrap and re-fabrication) should be planned from the outset rather than treated as an unplanned overrun when it occurs, since iterative hardware development inherently produces some fraction of discarded prototype material
- The size of this reserve is typically informed by the program's risk register (see risk identification for hardware-software co-development): higher-risk, less-mature subsystems warrant a larger iteration reserve than well-understood, low-risk components [Inference — the specific reserve percentage is program-specific and calibrated from historical iteration data rather than a universal fixed ratio]

#### 3. Batch-Sizing Prototype Runs

**Key Points**

- Rather than fabricating a single prototype per sprint (mirroring software's one-story-per-iteration ideal), hardware teams often batch multiple design variants or multiple units into a single fabrication run to amortize NRE and setup costs across several iterations' worth of learning
- This requires adjusting sprint planning to accept that a physical deliverable may not arrive every sprint, but a larger batch of learning arrives less frequently — a deliberate trade-off between iteration frequency and cost efficiency that should be an explicit program decision, not an unplanned compromise

### Resourcing: Personnel and Physical Capacity

#### Cross-Discipline Staffing Ratios

**Key Points**

- Programs should budget staffing not purely by headcount but by discipline mix appropriate to the program's current phase — early phases typically require heavier mechanical/electrical staffing relative to software, shifting toward heavier software/perception staffing as the physical platform stabilizes
- Understaffing a discipline relative to the program's current dependency-graph bottleneck (see managing dependencies between disciplines within a sprint) creates a resourcing-induced critical path independent of the technical critical path

#### Shared Physical Resource Scheduling

**Key Points**

- Test rigs, environmental chambers, and fabrication equipment should be resourced and budgeted as shared capacity with an explicit booking/scheduling system, since — unlike compute — physical resource contention cannot be resolved by simply provisioning more capacity on short notice
- Sprint planning should account for physical resource availability as a constraint alongside personnel availability, since a fully-staffed sprint can still stall if the required test rig is booked by another team

```mermaid
flowchart TD
    A[Sprint Planning] --> B{Personnel Available?}
    B -->|Yes| C{Physical Resource Available?}
    B -->|No| D[Resourcing Constraint Flagged]
    C -->|Yes| E[Task Committed to Sprint]
    C -->|No| F[Resource Contention Flagged]
```

### Cost Tracking and Variance Management

**Key Points**

- Actual-versus-budgeted cost tracking should be segmented by cost category (materials, fabrication service, labor) rather than reported as a single blended program spend figure, since a materials-cost overrun and a labor-cost overrun indicate very different corrective actions
- Cost variance at a milestone gate should trigger a review analogous to a requirements or interface change review — assessing whether the variance reflects a one-time known cause (a specific supplier price increase) or a systemic estimation problem likely to recur at future gates
- Earned value management (EVM) concepts, common in traditional program management, are sometimes adapted into hardware-inclusive agile programs specifically because pure agile velocity metrics do not natively capture budget-to-schedule performance in a way stakeholders funding physical development typically require [Inference — the degree of EVM adoption varies significantly by program size and customer/funding-source reporting requirements, and is not universal across all agile robotics programs]

### Budget Risk Table

| Risk | Category | Mitigation |
| --- | --- | --- |
| Underestimated iteration/scrap reserve | Materials/rework | Calibrate reserve from historical iteration data; review at each milestone gate |
| Long-lead component price volatility | Procurement | Lock pricing early via purchase orders where feasible; track second-source alternatives |
| Shared test rig contention delaying sprint commitments | Resourcing | Explicit booking system; treat rig availability as a sprint-planning constraint |
| Batch fabrication run failure affecting multiple design variants simultaneously | Fabrication/NRE | Stagger critical design variants across separate batches where budget allows |
| Discipline staffing mismatched to current bottleneck | Personnel resourcing | Review staffing mix against current dependency-graph critical path each program phase |

### Common Anti-Patterns

**Key Points**

- **Applying pure software burn-rate budgeting to hardware-inclusive programs**: ignores materials, fabrication NRE, and long-lead procurement cost categories entirely, producing budgets that reliably overrun once physical work begins
- **No dedicated iteration/rework reserve**: treats expected prototype scrap as an unplanned overrun each time it occurs, rather than a budgeted and anticipated cost of iterative hardware development
- **Fabricating a single prototype per sprint without considering batch economics**: forgoes available NRE amortization savings in the name of matching software's per-sprint deliverable cadence, when a deliberate batching trade-off might better serve the program's actual cost constraints
- **Treating physical resource scheduling as a personnel-only capacity question**: a fully staffed sprint can still stall on rig or fabrication-equipment contention if physical capacity isn't explicitly budgeted and scheduled alongside personnel

**Related Topics**

- Risk identification for hardware-software co-development
- Adapted agile metrics: velocity, cycle time, and throughput for hardware
- Managing dependencies between disciplines within a sprint
- Requirements elicitation and management in agile robotics
- Long-lead procurement planning in hardware-inclusive agile roadmaps
- Milestone-based stage-gate funding models for hardware programs