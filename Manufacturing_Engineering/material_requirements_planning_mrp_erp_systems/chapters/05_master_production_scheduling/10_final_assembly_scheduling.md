## Final Assembly Scheduling

### Definition and Purpose

Final Assembly Scheduling (FAS) is the detailed, short-horizon scheduling process that sequences and executes the last stage of production — combining pre-planned modules, subassemblies, and options into a specific, customer-configured finished unit. It is the execution-level counterpart to the planning-level Master Production Schedule in Two-Level Master Scheduling environments: where the MPS forecasts and schedules at the option/module level, the Final Assembly Schedule is driven directly by actual, firm customer orders specifying the exact configuration to be built, and it operates over a much shorter time horizon than the MPS itself.

FAS is most prominent in **Assemble-to-Order (ATO)** and **Configure-to-Order (CTO)** manufacturing environments, where the decoupling point between forecast-driven and order-driven activity sits at the module/subassembly level rather than at the finished-goods level — making final assembly the specific stage where actual customer demand, rather than forecast, takes over as the scheduling driver.

### Position Relative to the MPS and Planning Bill Structure

```mermaid
flowchart TD
    A[Level 1: MPS at Option/Module Level<br/>via Planning Bill] --> B[Modules and Options<br/>Procured/Built to Forecast]
    C[Actual Customer Order Received<br/>Specific Configuration Selected] --> D[Final Assembly Schedule Created]
    B --> D
    D --> E[Final Assembly Execution]
    E --> F[Configured Unit Completed and Shipped]
```

**Key Points**

- FAS begins only once an actual, firm customer order is received specifying the precise combination of options/modules desired — unlike the MPS, which is driven by forecast (consumed by orders as they arrive), FAS is driven purely by real, committed demand.
- FAS draws on the inventory of modules and options that were already planned and built according to the Level 1 MPS/planning bill quantities — its feasibility depends entirely on those upstream module quantities having been correctly forecast and produced in advance.
- The FAS horizon is typically very short — often days rather than weeks or months — reflecting the fact that final assembly is usually a comparatively quick operation (fitting, combining, and testing pre-built modules) rather than a full manufacturing cycle from raw materials.

### Core Functions of Final Assembly Scheduling

**Key Points**

- **Order sequencing**: Determines the order in which received customer orders are queued for final assembly, typically based on promised ship date, priority rules, or resource/changeover efficiency considerations (e.g., grouping similar configurations to minimize changeover time).
- **Module/component allocation**: Confirms and reserves the specific modules and options required for each order from available inventory, checking against Available-to-Promise or Capable-to-Promise logic established at order entry.
- **Final assembly capacity scheduling**: Schedules the actual final assembly line/cell/work center capacity required to complete each order, distinct from (and typically much shorter-cycle than) the upstream module production capacity already accounted for in RCCP/CRP.
- **Exception handling**: Manages situations where a specific module or option required for a promised order is not actually available when expected (a component shortage discovered at final assembly), which requires expediting or, in some cases, customer communication about delivery delay.

### Final Assembly Schedule vs. Master Production Schedule

| Aspect | Master Production Schedule (Level 1) | Final Assembly Schedule (Level 2) |
| --- | --- | --- |
| Demand driver | Forecast (consumed by orders per time fence logic) | Actual, firm customer orders only |
| Scheduling unit | Base model / option / module (planning bill) | Specific finished configuration |
| Horizon | Weeks to months (aligned to time fences) | Days (short-cycle, order-triggered) |
| Primary decision | How much of each option/module to plan | Sequence and timing of specific order builds |
| Capacity check | Rough-Cut Capacity Planning (RCCP) | Final assembly line/cell detailed scheduling |
| Stability expectation | Managed via time fences (frozen/trading/liquid zones) | Generally firm once order is confirmed and sequenced |

### Example: Final Assembly Schedule

Building on the Two-Level Master Scheduling planning bill example (Base Model XJ-100 with Color, Engine, and Trim options planned at the module level), actual customer orders drive the final assembly sequence:

| Order # | Customer | Configuration | Promised Date | FAS Sequence Position |
| --- | --- | --- | --- | --- |
| SO-4471 | Customer A | Red / Standard Engine / Base Trim | Day 2 | 1 |
| SO-4472 | Customer B | Blue / Performance Engine / Premium Trim | Day 2 | 2 |
| SO-4473 | Customer C | Red / Standard Engine / Premium Trim | Day 3 | 3 |
| SO-4474 | Customer D | Green / Performance Engine / Base Trim | Day 3 | 4 |

```mermaid
flowchart LR
    A[Order Received: SO-4471] --> B[Check Module Availability: Red, Standard Engine, Base Trim]
    B -->|Available| C[Sequence into FAS: Position 1]
    C --> D[Execute Final Assembly]
    D --> E[Complete and Ship on Day 2]
```

Each order's configuration is checked against actual on-hand module/option inventory (built to the Level 1 plan) before being sequenced — if a required module is unexpectedly unavailable, the order must be resequenced or escalated rather than proceeding as planned.

### Relationship to Available-to-Promise and Capable-to-Promise

**Key Points**

- When a customer order is initially promised (at order entry), the delivery date commitment typically reflects Available-to-Promise or Capable-to-Promise logic applied at the module/option level, plus an assumed final assembly lead time — FAS is what actually executes against that assumed lead time once the order is firm.
- If final assembly lead time itself is variable (due to configuration complexity, changeover requirements between dissimilar configurations, or final assembly capacity constraints), this variability should be reflected in the ATP/CTP calculations used at order promising — a disconnect between the assumed FAS lead time used for promising and the actual FAS lead time achieved in execution is a common source of delivery reliability problems in ATO environments.

### Stability and Sequencing Considerations

**Key Points**

- Because FAS operates on firm, already-committed customer orders, it generally does not face the same "nervousness" concerns from shifting forecasts that affect the MPS — however, changeover time between dissimilar configurations at the final assembly resource can be a genuine scheduling constraint, making sequencing decisions non-trivial even though demand itself is firm.
- Sequencing algorithms may prioritize grouping similar configurations together (to minimize changeover/setup time at final assembly), balanced against the need to honor promised ship dates in the order they were committed — this is a classic scheduling optimization trade-off between efficiency and due-date performance.
- Emergency/priority orders (a key account requesting expedited delivery) may require re-sequencing the FAS queue, which should be governed by a defined exception/priority policy rather than ad hoc case-by-case negotiation, to maintain fairness and predictability for other committed orders.

### Common Pitfalls

- **Insufficient module/option inventory due to inaccurate planning bill percentages**: If Level 1 planning bill mix percentages don't reflect actual customer ordering patterns, FAS will repeatedly encounter shortages of specific options even while aggregate module inventory appears adequate overall — directly linking FAS execution problems back to planning bill maintenance quality.
- **Ignoring final assembly changeover time in capacity assumptions**: Treating final assembly as instantaneous or negligible-time in ATP/CTP delivery promises, when significant configuration-to-configuration changeover actually exists, produces promise dates that execution cannot reliably meet.
- **Poor sequencing discipline**: Allowing ad hoc reprioritization of the FAS queue without a defined exception policy can create unpredictable delivery performance and erode trust in the promising process for orders that are bumped without clear justification.
- **Treating FAS as needing no capacity validation**: Assuming final assembly capacity is always sufficient because upstream RCCP validated module-level capacity can overlook a genuine final-assembly-specific bottleneck (e.g., a limited number of final test stations) that only manifests at the FAS stage.

**Conclusion**

Final Assembly Scheduling is the short-horizon, order-driven execution layer that completes the Two-Level Master Scheduling structure — taking pre-planned, forecast-driven modules and options and combining them into specific, firm customer-ordered configurations. Its reliability depends directly on the quality of the upstream planning bill forecast, making FAS execution performance a practical, real-time indicator of how well the Level 1 master scheduling assumptions are actually holding up against real customer demand.

### Related Topics

- Planning Bills and Two Level Master Scheduling
- Available to Promise Logic: Discrete and Cumulative
- Capable to Promise
- Purpose and Role of the Master Production Schedule
- Demand Time Fence and Planning Time Fence
- Order Policies and Lot Sizing in the MPS