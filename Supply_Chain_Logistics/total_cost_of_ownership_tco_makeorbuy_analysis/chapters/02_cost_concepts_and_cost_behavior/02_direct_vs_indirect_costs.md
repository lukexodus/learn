## Direct vs Indirect Costs

### Overview

The direct/indirect classification determines whether a cost can be traced explicitly to a specific asset, system, project, or cost object, or whether it must be allocated across multiple cost objects using an allocation method. This distinction is separate from the fixed/variable classification (Item "Fixed, Variable, and Semi Variable Costs") — a cost can be direct and fixed, direct and variable, indirect and fixed, or indirect and variable simultaneously.

### Direct Costs

**Definition**: Costs that can be traced specifically and unambiguously to a single cost object (a product, project, system, or department) without the need for allocation.

**Characteristics**:

- Attribution is unambiguous — the cost exists because of, and only because of, the specific cost object
- Typically appear as explicit line items on invoices or contracts tied to the cost object
- Removing the cost object would eliminate the cost entirely

**Typical Examples**:

- Software license fees for a specific system
- Hardware purchased exclusively for a specific project
- Salary of a developer assigned full-time to a single system's build
- Vendor support contract for a specific platform

### Indirect Costs

**Definition**: Costs that support multiple cost objects simultaneously and cannot be traced to a single one without using an allocation method or estimation basis.

**Characteristics**:

- Benefit shared across multiple projects, systems, or departments
- Require an allocation basis (e.g., headcount, square footage, usage hours) to assign a proportional share to a specific cost object
- Persist even if any single cost object is removed, since other cost objects continue to draw on the same resource

**Typical Examples**:

- IT department overhead supporting multiple systems
- Shared data center infrastructure serving several applications
- General facilities costs (electricity, building maintenance)
- Management and administrative salaries not dedicated to one system

### Allocation Methods for Indirect Costs

Because indirect costs cannot be traced directly, they require an allocation basis to assign a representative share to each cost object being analyzed in a TCO model.

| Allocation Basis | Common Use Case |
| --- | --- |
| Headcount / FTE | Allocating shared IT support staff cost across systems by number of users |
| Usage hours / compute time | Allocating shared server infrastructure cost by resource consumption |
| Square footage | Allocating facility costs across departments or systems housed in a building |
| Revenue or budget share | Allocating shared administrative overhead proportional to each unit's budget |
| Transaction volume | Allocating shared processing infrastructure cost by number of transactions handled |

**Allocation Formula (general form)**:

$$\text{Allocated Cost}_i = \text{Total Indirect Cost} \times \frac{\text{Allocation Basis}_i}{\sum \text{Allocation Basis}}$$

### Relationship to Fixed/Variable Classification

Direct/indirect and fixed/variable are independent classification dimensions. The following matrix illustrates that all four combinations are possible:

|  | Fixed | Variable |
| --- | --- | --- |
| **Direct** | Dedicated server lease for one system | Per-transaction fee for a system's dedicated payment gateway |
| **Indirect** | Shared building lease supporting multiple systems | Shared cloud infrastructure billed per aggregate usage, allocated across systems |

### Why the Distinction Matters for TCO

1. **Comparability across options**: When comparing build vs. buy, direct costs are usually straightforward to attribute to each option, but indirect costs (e.g., existing shared IT support overhead) require consistent allocation logic across both options to avoid bias.
2. **Avoiding double-counting**: Indirect costs already allocated to a baseline (e.g., existing infrastructure) should not be re-added when evaluating an incremental option that uses the same shared resource, unless the option requires expanding that shared capacity.
3. **Marginal vs. fully-loaded cost analysis**: TCO models must decide whether to use marginal cost (only the incremental indirect cost caused by the new option) or fully-loaded cost (a proportional share of all existing indirect costs) — the choice materially affects the outcome and must be stated explicitly as a modeling assumption.

### Illustrative Diagram: Direct vs. Indirect Cost Attribution (svg_diagram)

```mermaid
flowchart TD
    A[Total Organizational Cost] --> B[Direct Costs]
    A --> C[Indirect Costs]
    B --> D[System A dedicated license]
    B --> E[System B dedicated hardware]
    C --> F[Shared IT support staff]
    C --> G[Shared data center infrastructure]
    F --> H{Allocation Basis}
    G --> H
    H --> I[Allocated to System A]
    H --> J[Allocated to System B]
    D --> K[System A TCO]
    I --> K
    E --> L[System B TCO]
    J --> L
```

**Example**

An organization evaluating a document management system compares two options: a dedicated cloud instance (Option 1) versus deployment on existing shared on-premise infrastructure (Option 2).

- **Direct costs** for Option 1 include the cloud subscription fee and any system-specific configuration work — easily traceable and fully attributable.
- **Indirect costs** for Option 2 include a proportional share of the existing data center's power, cooling, and shared IT administrator time — these costs exist regardless of this specific system, so only the *incremental* indirect cost (e.g., marginal increase in administrator time to support the new system) should be counted in a marginal-cost TCO comparison, while a fully-loaded comparison would include a proportional allocation of the full shared infrastructure cost.

Choosing the wrong basis (marginal vs. fully-loaded) here can reverse which option appears cheaper — this assumption must be documented explicitly as part of the TCO model.

**Key Points**

- Direct costs are traceable to a single cost object without allocation; indirect costs require an allocation basis across multiple cost objects
- Direct/indirect is an independent classification dimension from fixed/variable — all four combinations occur in practice
- Indirect cost allocation requires a defined basis (headcount, usage, square footage, transaction volume) applied consistently across compared options
- TCO models must explicitly state whether they use marginal or fully-loaded indirect cost treatment, since this choice can change the outcome

**Related Topics**

- Activity-Based Costing (ABC) as an Allocation Method
- Marginal Cost vs. Fully-Loaded Cost Analysis
- Overhead Allocation Methods in Shared Infrastructure Environments
- Fixed, Variable, and Semi Variable Costs
- Cost Category Taxonomies for TCO
- Avoiding Double-Counting in Multi-Option Cost Comparisons