## Rough Cut Capacity Planning Validation

### Definition and Purpose

Rough-Cut Capacity Planning (RCCP) Validation is the process of checking a proposed or draft Master Production Schedule against the availability of key critical resources — before the MPS is formally released and allowed to drive MRP explosion — to confirm that the schedule is realistically achievable. It is the item-level counterpart to the aggregate-level resource checks performed in S&OP (see Resource and Rough Capacity Requirements at the Aggregate Level), but applied with the specificity of actual end-item quantities and time buckets rather than family-level volumes. RCCP validation is the last significant feasibility checkpoint before a schedule is committed to as the basis for material ordering and shop floor execution — an infeasible MPS that passes uncaught into MRP produces a material plan and set of purchase/production orders that cannot actually be executed as scheduled.

### Position in the Master Scheduling Workflow

```mermaid
flowchart TD
    A[Draft MPS Created via Disaggregation] --> B[RCCP Validation]
    B -->|Feasible| C[MPS Released / Firmed]
    B -->|Infeasible| D[Identify Constraining Resource]
    D --> E[Adjust MPS Quantities/Timing or Resolve Capacity Gap]
    E --> A
    C --> F[MRP Explosion]
    F --> G[Detailed Capacity Requirements Planning - CRP]
```

**Key Points**

- RCCP validation is performed **before** MRP explosion, not after — its purpose is to prevent an infeasible schedule from ever reaching the more detailed (and more time-consuming to fully validate) MRP and CRP stages.
- Unlike full Capacity Requirements Planning (CRP), which checks every work center against every open and planned order after MRP explosion, RCCP validation checks only a small number of **critical/bottleneck resources**, using a simplified **Bill of Resources** or **Resource Profile** rather than full routing detail.
- RCCP validation is typically re-run each time the MPS is revised (whether from a new S&OP cycle disaggregation, a demand time fence exception, or routine schedule maintenance), functioning as a repeated gate rather than a one-time check.

### The Bill of Resources / Resource Profile

**Key Points**

- A **Bill of Resources (BOR)**, also called a resource profile or load profile, lists the critical resources an item consumes and the standard time required per unit at each — structurally analogous to a Bill of Materials, but expressing capacity consumption rather than material composition.
- Only resources genuinely likely to constrain the schedule are included (consistent with the principle that only bottleneck resources meaningfully limit system throughput) — including every work center in the BOR undermines the "rough-cut" simplicity that makes RCCP fast enough to run repeatedly during schedule maintenance.
- The BOR is typically maintained by industrial engineering or manufacturing engineering functions and periodically updated as processes, equipment, or standard times change.

**Example — Bill of Resources for an end item:**

| Critical Resource | Standard Hours per Unit |
| --- | --- |
| Extrusion Line 1 | 0.15 |
| Assembly Cell A | 0.08 |
| Final Test Station | 0.05 |

### RCCP Validation Calculation

**Step 1 — Convert MPS quantities to required resource hours per period**

$$H_{required,r,t} = \sum_{i=1}^{n} MPS_{i,t} \times BOR_{i,r}$$

where $MPS_{i,t}$ is the MPS quantity of item $i$ in period $t$, and $BOR_{i,r}$ is the standard hours per unit of item $i$ at resource $r$.

**Step 2 — Compare to available capacity**

$$Gap_{r,t} = H_{available,r,t} - H_{required,r,t}$$

A negative gap in any period/resource combination flags an infeasible schedule at that point.

**Example — RCCP validation output for Extrusion Line 1:**

| Week | MPS Item A (units) | MPS Item B (units) | Required Hours (0.15/unit + 0.10/unit) | Available Hours | Gap |
| --- | --- | --- | --- | --- | --- |
| Week 1 | 800 | 400 | 160 | 150 | -10 |
| Week 2 | 600 | 500 | 140 | 150 | +10 |
| Week 3 | 700 | 450 | 150 | 150 | 0 |

```mermaid
flowchart LR
    A[Week 1: -10 hr gap] --> B{Resolution Options}
    B --> C[Add overtime capacity]
    B --> D[Shift some Item A volume to Week 2]
    B --> E[Subcontract overflow quantity]
    B --> F[Negotiate delivery delay with affected customer]
```

In this example, Week 1 shows a 10-hour shortfall at the constraining resource — the master scheduler must resolve this before releasing the MPS, either through a capacity-side action (overtime, subcontracting) or a schedule-side action (shifting quantity to Week 2, which shows 10 hours of slack).

### Techniques for RCCP Calculation

**Key Points**

- **Capacity Planning Using Overall Factors (CPOF)**: The simplest technique, applying a single historical ratio of total resource hours to total production volume, without item-level or resource-specific detail — fast but low precision, generally used only for very high-level, early-stage feasibility screening.
- **Bill of Resources approach**: The standard, more precise technique described above, using item-specific standard hours per critical resource — this is the most commonly referenced RCCP methodology in master scheduling practice.
- **Resource Profile with lead time offsetting**: An enhancement to the basic Bill of Resources approach that accounts for the fact that different stages of production (and their resource consumption) occur at different points relative to the item's completion date, rather than assuming all resource consumption happens in the same period as the MPS due date. [Inference: the degree of lead-time offsetting sophistication varies by system and is more common in systems with integrated routing/lead-time data]

### RCCP Validation vs. Detailed Capacity Requirements Planning (CRP)

| Aspect | RCCP Validation | Detailed CRP |
| --- | --- | --- |
| Timing | Before MRP explosion, on the draft/proposed MPS | After MRP explosion, on planned and open orders |
| Resource Scope | Critical/bottleneck resources only | All work centers |
| Data Detail | Simplified Bill of Resources | Full routing data (setup time, run time, queue time, move time) |
| Speed | Fast — designed for repeated, iterative use during schedule maintenance | Slower — comprehensive but less frequently re-run |
| Purpose | Quick feasibility gate before MPS commitment | Comprehensive shop-floor load verification |

### Resolution Options When RCCP Validation Identifies a Gap

**Key Points**

- **Adjust the MPS**: Shift quantities between periods (within time fence constraints — see Demand Time Fence and Planning Time Fence), change lot sizing to redistribute load, or reduce quantity if demand can be delayed or partially unmet.
- **Add capacity**: Overtime, additional shifts, temporary labor, or capital investment (the latter generally impractical within the short RCCP horizon and more appropriate as a longer-term S&OP-level action).
- **Subcontract or outsource**: Route overflow production to an external partner for the constrained resource/period.
- **Escalate to S&OP/IBP governance**: If the gap reflects a sustained, structural capacity shortfall rather than a short-term timing issue, it should be escalated back to the S&OP/IBP process for a strategic capacity decision, rather than being repeatedly patched at the master scheduling level — a recurring RCCP gap on the same resource is itself a signal of aggregate-level capacity misalignment.

### ERP/APS System Support

**Key Points**

- SAP ERP/S4HANA and SAP APO support RCCP through **Rough-Cut Planning Profiles** linked to Bill of Resources-style capacity data at the MPS level.
- Oracle Fusion Supply Planning provides RCCP checks as a defined step before detailed supply plan generation.
- Most APS/advanced planning platforms integrate RCCP validation directly into the interactive master scheduling workbench, allowing schedulers to see capacity gap warnings in real time as they adjust MPS quantities, rather than as a separate offline batch process. [Inference: the degree of real-time interactivity varies by specific platform and version; verify against current vendor documentation]

### Common Pitfalls

- **Skipping RCCP validation for "routine" schedule changes**: Assuming a minor MPS adjustment couldn't possibly create a capacity conflict, without actually re-running validation, can allow small cumulative changes to silently push a resource into infeasibility.
- **Outdated Bill of Resources data**: If standard hours per unit at critical resources are not kept current with actual process changes, RCCP validation produces a false sense of feasibility (or infeasibility) that doesn't reflect real capability.
- **Treating RCCP feasibility as a guarantee of CRP feasibility**: A schedule that passes rough-cut validation at the handful of critical resources checked can still reveal a problem at a non-critical work center once full detailed CRP is run after MRP explosion — RCCP reduces but does not eliminate the risk of downstream infeasibility.
- **Resolving every gap locally without escalating structural patterns**: Repeatedly absorbing the same recurring capacity shortfall through overtime or subcontracting at the master scheduling level, without escalating it as a structural capacity issue to S&OP/IBP, can mask a decision that genuinely requires an aggregate-level, longer-term resolution (e.g., a capital investment or sourcing change).

**Conclusion**

RCCP Validation serves as the critical feasibility gate between the disaggregated draft Master Production Schedule and its formal release into MRP execution — using a simplified, fast-to-calculate Bill of Resources check against critical bottleneck resources to catch capacity infeasibility while corrective options (schedule adjustment, overtime, subcontracting) remain relatively low-cost, before the schedule cascades into firm material and capacity commitments.

### Related Topics

- Purpose and Role of the Master Production Schedule
- Resource and Rough Capacity Requirements at the Aggregate Level
- Order Policies and Lot Sizing in the MPS
- Capacity Requirements Planning (CRP) at the Detailed/MRP Level
- Bill of Resources and Planning Bills
- Demand Time Fence and Planning Time Fence