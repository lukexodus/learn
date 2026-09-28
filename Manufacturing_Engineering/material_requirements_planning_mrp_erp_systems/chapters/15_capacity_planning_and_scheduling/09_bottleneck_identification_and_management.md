## Bottleneck Identification and Management

### Definition and Scope

**Key Points**

- A bottleneck is any resource — machine, work center, labor pool, or supplier — whose available capacity is less than or equal to the demand placed upon it, constraining the throughput of the entire production system.
- In MRP/ERP contexts, bottleneck management determines the realistic master production schedule (MPS) capacity ceiling, since finite scheduling around constrained resources prevents infeasible plans.
- The Theory of Constraints (TOC), developed by Eliyahu Goldratt, frames bottleneck management as a continuous five-step improvement cycle rather than a one-time fix.

### Types of Bottlenecks

- **Capacity (Resource) Bottleneck**: A physical resource with insufficient throughput capacity — e.g., a single heat-treatment furnace serving multiple production lines.
- **Policy Bottleneck**: A rule, batch-size policy, or procedure that artificially restricts flow, such as a minimum order quantity that delays downstream work.
- **Market Bottleneck**: Demand itself constrains throughput; the plant has more capacity than orders.
- **Supplier/Material Bottleneck**: An upstream vendor's lead time or capacity limits the pace of internal production, relevant to Dual Sourcing and SRM strategies used to mitigate this risk.

**Distinguishing Floating vs. Fixed Bottlenecks**

A bottleneck can be **fixed** (a permanent, physically constrained resource) or **floating/shifting** — moving between work centers as product mix, demand, or absenteeism changes week to week. ERP capacity planning modules must reassess constraint location dynamically, not assume a static bottleneck.

### Identification Methods

#### 1. Capacity Requirements Planning (CRP) Analysis

CRP compares **required capacity** (derived from MRP-planned orders and routing/work-center data) against **available capacity** (from shift calendars, efficiency, and utilization factors) for each work center, period by period.

$$\text{Capacity Utilization} = \frac{\text{Required Hours}}{\text{Available Hours}} \times 100$$

A work center consistently showing utilization at or above 100% (or above a practical ceiling, typically 85–90% given setup/downtime variance) across multiple planning periods is a candidate bottleneck.

#### 2. Load Profile / Bill of Capacity Review

ERP systems generate load profiles (horizontal or vertical bar charts of required vs. available hours per period per work center). Sustained overload signals a structural bottleneck rather than a transient spike.

#### 3. Theory of Constraints Five-Step Focusing Process

1. **Identify** the constraint (the bottleneck resource).
2. **Exploit** the constraint — ensure it is never starved or idle (buffer stock ahead of it, prioritize its scheduling).
3. **Subordinate** everything else — non-bottleneck resources pace to the bottleneck's rate, not their own maximum output.
4. **Elevate** the constraint — invest in additional capacity (overtime, new equipment, outsourcing) if exploitation alone is insufficient.
5. **Repeat** — once resolved, a new constraint emerges elsewhere; return to Step 1 (avoid inertia becoming the new constraint).

#### 4. Drum-Buffer-Rope (DBR) Scheduling

A TOC-derived scheduling method:

- **Drum**: The bottleneck sets the production pace (rhythm) for the entire line.
- **Buffer**: A time or inventory buffer is placed before the bottleneck to protect it from upstream disruptions.
- **Rope**: A signal ("rope") ties material release at the start of the line to the bottleneck's consumption rate, preventing excess work-in-process (WIP) accumulation elsewhere.

```mermaid
flowchart LR
    A[Raw Material Release - Rope Signal] --> B[Non-Bottleneck Op 1]
    B --> C[Buffer Stock]
    C --> D[Bottleneck Resource - Drum]
    D --> E[Non-Bottleneck Op 2]
    E --> F[Finished Goods]
    D -.paces release rate.-> A
```

### Quantitative Example

**Example**

A fabrication shop has three sequential work centers with weekly available capacity of 200 hours each. Weekly required load (from CRP, based on open and planned orders):

| Work Center | Required Hours | Available Hours | Utilization |
| --- | --- | --- | --- |
| Cutting | 160 | 200 | 80% |
| Welding | 210 | 200 | 105% |
| Finishing | 150 | 200 | 75% |

Welding is the bottleneck (utilization exceeds available capacity by 10 hours/week). Applying TOC:

- **Exploit**: Eliminate unnecessary setup changeovers at Welding; prioritize jobs to minimize changeover time.
- **Subordinate**: Cutting and Finishing schedules are paced to Welding's output rate — running them at full speed would only build excess WIP inventory ahead of and starve behind Welding.
- **Elevate**: If exploitation doesn't close the 10-hour gap, add a Saturday overtime shift (16 hours) or qualify a second welder.

### Bottleneck Buffer Sizing

Buffer time (or stock) ahead of the bottleneck must absorb upstream variability without starving the constraint. A common heuristic sets the buffer at a duration covering the **cumulative lead time variability** of feeding operations:

$$\text{Buffer Time} \approx k \times \sigma_{\text{upstream lead time}}$$

where $k$ is a service-level multiplier (commonly 2–3 for high protection) and $\sigma$ is the standard deviation of upstream process completion times. [Inference] Exact buffer sizing is typically refined iteratively using buffer-management reporting (red/yellow/green zone penetration) rather than derived purely analytically, since real shop-floor variability rarely fits clean statistical assumptions.

### ERP System Implementation Considerations

- **Finite vs. Infinite Loading**: Standard MRP performs infinite capacity loading (assumes unlimited resource availability); Advanced Planning and Scheduling (APS) modules layered on ERP perform finite loading that explicitly respects bottleneck constraints when sequencing orders.
- **Rough-Cut Capacity Planning (RCCP)**: Validates the MPS against key/critical (bottleneck) resources only, before full CRP is run against all work centers — a faster feasibility check.
- **Alerts and Exception Messages**: Modern ERP/APS systems generate exception messages when planned load exceeds a defined threshold at a flagged critical work center, prompting planner action (reschedule, overtime, subcontract).
- **Data Accuracy Dependency**: Bottleneck identification is only as reliable as routing data, standard time estimates, and work-center calendar accuracy in the ERP master data; [Unverified] stale or inaccurate routing times are a commonly cited cause of misidentified bottlenecks in practice, though the magnitude varies by implementation.

### Management Strategies

- **Elevate capacity**: Add shifts, overtime, machines, or cross-trained labor at the constraint.
- **Reduce setup/changeover time** (SMED techniques) to reclaim effective bottleneck capacity without capital investment.
- **Offload work**: Subcontract or outsource a portion of bottleneck-routed operations.
- **Improve quality upstream**: Defects reaching the bottleneck waste its scarce capacity reprocessing bad units; quality control should be positioned before the constraint.
- **Batch-size optimization**: Larger batch sizes at the bottleneck reduce the frequency of setups, effectively increasing net throughput time, even if this increases WIP or violates lot-sizing policy elsewhere (policy bottleneck trade-off).

### Related Topics

- Rough-Cut Capacity Planning (RCCP) vs. Capacity Requirements Planning (CRP)
- Theory of Constraints (TOC) and Throughput Accounting
- Advanced Planning and Scheduling (APS) Systems
- Single-Minute Exchange of Die (SMED) and Setup Reduction
- Finite Scheduling Algorithms
- Work-in-Process (WIP) Control and Little's Law
- Overall Equipment Effectiveness (OEE) Measurement