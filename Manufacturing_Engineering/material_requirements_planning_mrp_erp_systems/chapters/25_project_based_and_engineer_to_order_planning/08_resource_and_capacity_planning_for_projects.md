## Resource and Capacity Planning for Projects

### Overview

Resource and Capacity Planning for Projects addresses how Engineer-to-Order (ETO) and project-based manufacturing environments allocate finite labor, equipment, and material capacity across concurrent, often unique, project structures. Unlike repetitive manufacturing where capacity planning works against stable routings and forecasted volumes, project-based planning must reconcile capacity against a **Work Breakdown Structure (WBS)**, project schedules (often Gantt/critical-path driven), and shared resource pools spanning multiple simultaneous projects.

### Core Concepts

#### Project Structure Integration with MRP

In ERP systems supporting ETO/project manufacturing, the **Project** or **WBS Element** becomes an account assignment object that ties together sales orders, planned/production orders, purchase requisitions, and resource assignments. Demand does not flow from a forecast but from the project schedule itself:

$$Capacity\ Requirement_{task} = f(WBS\ Element, Task\ Duration, Resource\ Assignment, \%Allocation)$$

#### Resource Types

- **Labor/Human Resources**: Engineers, technicians, skilled trades — often modeled with skill/competency attributes, not just headcount.
- **Equipment/Machine Resources**: Shared fabrication equipment, test benches, tooling — capacity-constrained like a standard work center but shared across project and non-project work.
- **Bottleneck/Critical Resources**: Specialized resources (e.g., a single certified welder, a unique test chamber) that constrain multiple projects simultaneously and require explicit finite scheduling.

#### Capacity Planning Levels

- **Rough-Cut Capacity Planning (RCCP)**: High-level feasibility check at the project proposal/bidding stage, using aggregate resource profiles per project type rather than detailed task-level scheduling.
- **Finite Capacity Scheduling**: Detailed, resource-constrained scheduling once the project is approved, sequencing tasks against actual available capacity per resource/resource group.
- **Infinite Capacity Loading**: A planning pass that ignores capacity constraints to reveal total demand before reconciling against actual availability — used to identify overload before finite scheduling.

### Capacity Calculation

#### Available Capacity per Resource

$$Available\ Capacity = Calendar\ Working\ Days \times Hours\ per\ Day \times Efficiency\ Factor \times Utilization\ Factor$$

Where the efficiency factor accounts for planned productivity loss, and the utilization factor accounts for planned downtime (maintenance, training).

#### Capacity Load vs. Available Comparison

$$Load\% = \frac{\sum Required\ Hours\ (all\ assigned\ tasks/projects)}{Available\ Capacity} \times 100$$

A load percentage exceeding 100% indicates an overload requiring either resource leveling, schedule adjustment, capacity expansion (overtime, subcontracting), or project re-sequencing.

### Resource Leveling and Critical Path Interaction

Because project tasks are interdependent (predecessor/successor relationships), capacity constraints interact with the **Critical Path Method (CPM)**:

$$Project\ Duration = Length\ of\ Longest\ Path\ through\ Dependent\ Tasks$$

When a shared resource is overloaded across concurrent tasks on different paths, **resource leveling** algorithms delay non-critical-path tasks (using available float/slack) before delaying critical-path tasks, since delaying the critical path directly extends the overall project completion date.

$$Total\ Float = Late\ Start - Early\ Start = Late\ Finish - Early\ Finish$$

Tasks with zero float are on the critical path and cannot absorb resource-driven delays without pushing project completion.

### Process Flow

```mermaid
flowchart TD
    A[Project WBS Created] --> B[Task Network with Dependencies Defined]
    B --> C[Resource Assignment per Task]
    C --> D[Rough-Cut Capacity Check at Bid Stage]
    D --> E{Feasible?}
    E -- No --> F[Adjust Scope, Timeline, or Resource Pool]
    F --> D
    E -- Yes --> G[Project Approved / Baseline Set]
    G --> H[Infinite Capacity Load Pass]
    H --> I[Identify Overloaded Resources]
    I --> J[Finite Capacity Scheduling / Resource Leveling]
    J --> K{Critical Path Impacted?}
    K -- Yes --> L[Escalate: Overtime, Subcontract, or Re-baseline]
    K -- No --> M[Level Using Non-Critical Float]
    L --> N[Execute Project Tasks]
    M --> N
    N --> O[Actual Progress and Resource Usage Captured]
    O --> P[Re-forecast Remaining Capacity Needs]
    P --> H
```

### Multi-Project Resource Contention

```mermaid
flowchart LR
    subgraph Shared Resource Pool
    R1[Senior Design Engineer - svg_diagram]
    R2[CNC Machining Center]
    R3[Certified Welder]
    end
    P1[Project Alpha - Task 3.2] --> R1
    P2[Project Beta - Task 1.5] --> R1
    P3[Project Gamma - Task 2.1] --> R2
    P1 --> R2
    P2 --> R3
```

*Note: This diagram illustrates capacity contention where a single resource (e.g., R1) is demanded by multiple concurrent projects, requiring priority-based or date-driven allocation logic.*

### Worked Example

**Scenario**: Two ETO projects share a single certified welding resource with 40 hours/week capacity.

- Project Alpha, Task "Chassis Welding": requires 25 hours, due by end of Week 3, zero float (critical path).
- Project Beta, Task "Bracket Welding": requires 20 hours, due by end of Week 4, 8 hours of float (non-critical).

**Week 3 demand**: $25 + 20 = 45$ hours against 40 hours available → **112.5% load**, an overload of 5 hours.

**Resource leveling decision**: Since Project Beta's task has 8 hours of float and Alpha's task has zero float, the system (or planner) shifts 5 hours of Beta's welding work into Week 4, using available float without impacting Beta's due date and without touching Alpha's critical path.

**Resulting Week 3 load**: $25 + 15 = 40$ hours → **100% load**, feasible.

This demonstrates the standard leveling priority: critical-path tasks are protected first, and float is consumed on non-critical tasks to resolve contention. [Inference: exact leveling behavior — automatic vs. planner-directed — depends on the specific scheduling engine and configured leveling rules in use.]

### Module Implementation by ERP System

- **SAP S/4HANA**: Project System (PS) module integrated with PP/MRP via network activities and work centers; Capacity Planning (`CM01`, `CM21` — Capacity Leveling); RCCP typically performed via aggregated work center capacity evaluation at the project structure level.
- **Oracle Fusion Cloud Project Management / SCM**: Project Financial Management integrated with Resource Management app for skill-based resource assignment; capacity analysis via Project Resource Management workbench.
- **Microsoft Dynamics 365 Project Operations**: Resource Scheduling Optimization (RSO) engine for constraint-based scheduling; integrated with resource pools shared across Project Operations and Supply Chain Management.
- **Oracle Primavera P6** (often integrated alongside ERP for large ETO/EPC projects): Native resource leveling and critical path scheduling, frequently interfaced to the ERP's procurement and cost modules.

Specific transaction names, leveling algorithms, and integration touchpoints vary by release and configuration; validate against current documentation for the deployed version.

### Common Pitfalls

- **RCCP Skipped at Bid Stage**: Committing to a project delivery date without a feasibility check against aggregate resource availability, leading to systemic overcommitment.
- **Ignoring Shared Resource Pools**: Planning each project in isolation without visibility into cross-project contention for the same specialized resource.
- **Treating All Float as Free**: Consuming float on a task without checking whether that float is also shared by a parallel near-critical path, which can silently create a new critical path.
- **Static Resource Calendars**: Not reflecting planned absences, training, or equipment maintenance in available capacity, causing chronic overload signals to be ignored as "normal."
- **No Re-forecasting Cadence**: Baseline capacity plan never revisited as actual progress deviates from schedule, causing capacity plans to drift out of sync with reality.

### Related Topics

- Work Breakdown Structure (WBS) and Project Costing Integration
- Critical Path Method (CPM) and Schedule Network Analysis
- Rough-Cut Capacity Planning (RCCP) vs. Detailed Scheduling
- Engineer-to-Order (ETO) Bill of Materials Configuration
- Finite vs. Infinite Capacity Scheduling
- Skill-Based Resource Matching and Competency Management
- Earned Value Management (EVM) for Project Cost Control
- Subcontracting and Outsourced Capacity Management