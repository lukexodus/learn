## Project Management Module


### Overview

The Project Management module extends ERP's transactional and financial integration to work organized around discrete, time-bound projects rather than the repeating transactional flows of standard sales orders or production runs — engineering projects, capital construction, professional services engagements, and internal initiatives. It draws directly on several concepts established earlier: the multi-dimensional GL posting discussed in the Finance and Accounting Module, the milestone billing referenced in the Sales and Distribution Module, and the resource/capacity concepts paralleling capacity requirements planning in the Manufacturing and Production Module.

### Project Structure: WBS and Hierarchies

**Definition**: Projects are typically organized via a **Work Breakdown Structure (WBS)** — a hierarchical decomposition of the total project scope into progressively smaller, manageable work elements, down to individual tasks or activities that can be scheduled, resourced, and costed.

**Key Points**

- **WBS as a costing/reporting dimension**: Similar to the cost center and department dimensions discussed in the Finance and Accounting Module, WBS elements serve as an additional posting dimension — costs (labor, materials, external services) can be tracked and reported at any level of the WBS hierarchy, enabling project profitability analysis distinct from standard product/customer profitability reporting.
- **Project types**: Internal projects (capital investments, process improvement initiatives, with costs typically capitalized or expensed but no external billing) versus customer projects (professional services engagements, construction, engineer-to-order manufacturing) which additionally require revenue recognition and customer billing functionality.

```mermaid
flowchart TD
    Project[Project (svg_diagram)] --> Phase1[Phase 1: Design]
    Project --> Phase2[Phase 2: Build]
    Project --> Phase3[Phase 3: Deployment]
    Phase1 --> Task1[Task: Requirements Gathering]
    Phase1 --> Task2[Task: Design Review]
    Phase2 --> Task3[Task: Component Development]
    Phase2 --> Task4[Task: Integration Testing]
```

### Scheduling: Network Planning and Critical Path

**Key Points**

- **Task dependencies and sequencing**: Project tasks are linked via dependency relationships (finish-to-start, start-to-start, and other dependency types), forming a network from which the overall project timeline is calculated — a scheduling logic conceptually related to, but distinct from, the routing/operation sequencing discussed in the Manufacturing and Production Module, since project tasks are typically unique, one-time activities rather than repeatable production operations.
- **Critical Path Method (CPM)**: The critical path is the longest sequence of dependent tasks determining the minimum possible project duration — any delay to a task on the critical path directly delays the overall project completion date, while tasks with "float" (slack time) can be delayed somewhat without affecting the overall timeline.

$$\text{Project Duration} = \text{Sum of task durations along the Critical Path}$$

- **Gantt chart visualization**: The standard visual representation of project schedules — tasks as horizontal bars positioned along a timeline, showing duration, dependencies, and (often) percent-complete status.

```mermaid
gantt
    title Sample Project Schedule - Critical Path Highlighted (svg_diagram)
    dateFormat YYYY-MM-DD
    section Design
    Requirements Gathering :crit, 2026-10-01, 10d
    Design Review          :crit, after Requirements Gathering, 5d
    section Build
    Component Development  :crit, after Design Review, 20d
    Documentation          :2026-10-11, 15d
    section Deployment
    Integration Testing    :crit, after Component Development, 8d
```

### Resource Planning for Projects

**Key Points**

- **Resource assignment and leveling**: Project tasks require assigned resources (people with specific skills, equipment) with defined availability — resource leveling adjusts the schedule to avoid over-allocating any single resource beyond their available capacity, conceptually parallel to the Capacity Requirements Planning (CRP) logic discussed in the Manufacturing and Production Module, but applied to project-based, often non-repeating work rather than repetitive production operations.
- **Skill-based resource matching**: Unlike a manufacturing work center (a relatively fixed piece of equipment with defined capacity), project resource planning frequently involves matching tasks to individuals based on specific skill requirements, introducing a resource-qualification dimension not present in most manufacturing capacity planning.
- **Multi-project resource contention**: Organizations running multiple concurrent projects must manage resource allocation *across* projects, not just within a single project's schedule — a portfolio-level resource planning concern that becomes increasingly important as the number of concurrent projects grows relative to available skilled resource capacity.

### Project Costing and Budgeting

**Key Points**

- **Budget vs. actual tracking**: Projects are typically budgeted (planned cost by WBS element, cost category, and time period) with actual costs (labor hours at standard or actual rates, materials consumed, external service invoices) tracked against that budget throughout execution — directly analogous to the standard costing variance analysis discussed in the Finance and Accounting Module, but applied at the project/WBS level rather than the manufactured-item level.
- **Earned Value Management (EVM)**: A more sophisticated project performance measurement technique comparing three values at a given point in time: **Planned Value** (budgeted cost of work scheduled to be complete by now), **Earned Value** (budgeted cost of work actually completed), and **Actual Cost** (real cost incurred) — enabling calculation of schedule and cost performance indices that indicate whether a project is ahead/behind schedule and under/over budget, independent of simple percent-elapsed-time metrics that can be misleading on their own.

$$\text{Cost Performance Index (CPI)} = \frac{\text{Earned Value}}{\text{Actual Cost}}$$



$$\text{Schedule Performance Index (SPI)} = \frac{\text{Earned Value}}{\text{Planned Value}}$$

- **Materials and inventory consumption on projects**: Direct materials consumed by a project draw from inventory (connecting to the Supply Chain and Logistics Module), with the cost posting to the project's WBS element rather than to a standard manufacturing production order.

### Project Billing and Revenue Recognition

**Key Points**

- **Time and materials (T&M) billing**: Billing based on actual hours worked (at agreed rates) and materials/expenses incurred, common in professional services engagements — requiring tight integration with time tracking (connecting to the Human Capital Management Module's time and attendance functionality) to generate accurate billing.
- **Fixed-price and milestone billing**: As introduced in the Sales and Distribution Module's discussion of billing plans, project-based work is frequently billed against defined milestones (e.g., "30% upon contract signing, 40% upon design completion, 30% upon final delivery") rather than tied to a specific shipment event as in standard product sales.
- **Percentage-of-completion revenue recognition**: For longer-duration projects, accounting standards (connecting to the GAAP/IFRS compliance discussion in the Finance and Accounting Module) often require revenue recognition proportional to project completion progress (frequently measured via cost-based or effort-based percentage complete) rather than only at final delivery or billing milestones — directly connecting to the revenue recognition timing complexity noted as [Inference] in the Sales and Distribution Module's discussion of billing plans.

```mermaid
flowchart LR
    Actual[Actual Costs Incurred - by WBS (svg_diagram)] --> PctComplete[Calculate % Complete]
    PctComplete --> RevRec[Recognize Proportional Revenue]
    Budget[Original Project Budget] --> PctComplete
    RevRec --> GL[Post to General Ledger]
```

### Engineer-to-Order (ETO) and Project-Based Manufacturing

**Key Points**

- **Convergence with manufacturing**: For organizations building highly customized, one-off products (large industrial equipment, custom construction), the project management module frequently integrates directly with manufacturing functionality discussed in the Manufacturing and Production Module — a project WBS element may correspond to a specific production order, with the BOM and routing for a unique, project-specific configuration created essentially from scratch for that single project rather than reused across standard production runs, unlike the repeatable BOM/routing structures typical of discrete manufacturing.
- **Project-specific procurement**: Materials and services procured specifically for a project (as opposed to standard inventory replenishment) connect to the procurement functionality discussed in the Procurement Module, with project WBS elements serving as the cost object that purchase requisitions and orders reference.

### Comparative Summary: Project-Based vs. Standard Transactional Processes

| Dimension | Standard Sales/Production | Project-Based Work |
| --- | --- | --- |
| Repeatability | Recurring, standardized transactions | Typically unique, one-time scope |
| Costing structure | Item/order-level costing | WBS-element hierarchical costing |
| Scheduling logic | Routing/operation sequence (Manufacturing Module) | Task dependency network, critical path |
| Billing trigger | Shipment confirmation (Sales and Distribution Module) | Milestones, T&M, or percentage-of-completion |
| Resource planning | Work center capacity (CRP) | Skill-based individual resource assignment |
| Revenue recognition | Point-of-sale/shipment | Often percentage-of-completion over time |

**Example**

An engineering firm executes a custom equipment installation project for a client, structured as a WBS with phases for design, fabrication, and on-site installation. Labor hours logged by engineers against specific WBS tasks (via time tracking, connecting to the Human Capital Management Module) accumulate as actual project cost, compared against the original budget to calculate cost performance index (CPI) at each reporting period. Materials specifically procured for this project (via the Procurement Module, referencing the project's WBS element as the cost object) and fabrication labor (connecting to the Manufacturing and Production Module for the custom-built equipment component) both post to the project's cost structure. As the project reaches defined milestones — design approval, fabrication completion, installation completion — corresponding percentage-of-completion revenue is recognized and milestone invoices generated, posting to Accounts Receivable in the Finance and Accounting Module.

**Conclusion**

The Project Management module extends ERP's core cross-module integration principle to work that doesn't fit the standard repeating transactional patterns of sales orders or production runs — organizing cost, schedule, resource, and billing data around a project-specific WBS rather than a product or customer master record. Its close integration points with Human Capital Management (time tracking), Procurement (project-specific purchasing), Manufacturing (for engineer-to-order scenarios), and Finance (percentage-of-completion revenue recognition) illustrate that project-based work is not a separate system bolted onto ERP but a distinct organizing principle applied across the same underlying financial and operational integration fabric discussed throughout this chapter.

**Related Topics**

- Earned Value Management (EVM) Metrics and Project Health Reporting
- Engineer-to-Order (ETO) Manufacturing Integration with Project WBS
- Percentage-of-Completion Revenue Recognition Under ASC 606/IFRS 15
- Multi-Project Resource Portfolio Management and Skill-Based Allocation
- Time and Materials vs. Fixed-Price Contract Billing Structures