## Comparing TOC, MRP, and JIT Philosophies


### Overview

Theory of Constraints (TOC), Material Requirements Planning (MRP), and Just-In-Time/Lean (JIT) represent three distinct philosophical approaches to production planning and control, each developed to solve different core problems and each carrying different assumptions about how a manufacturing system should be scheduled, buffered, and improved. Rather than being strictly competing alternatives, mature manufacturing operations frequently blend elements of all three — using MRP for long-horizon material planning and BOM explosion, JIT/Kanban for repetitive-flow execution control, and TOC/DBR for constraint-focused scheduling and improvement prioritization — selecting the appropriate tool for each segment of the value stream rather than treating any single philosophy as universally superior.

### Key Points

- **MRP** originated to solve the **dependent-demand calculation problem**: given a forecast/order for a finished good, mathematically explode the Bill of Materials to determine time-phased component requirements — fundamentally a *push* logic driven by forecast and planned orders.
- **JIT/Lean** originated to solve the **waste and flow-time problem**: eliminate the seven/eight wastes and minimize inventory by producing only what is consumed, when it is consumed — fundamentally a *pull* logic driven by actual downstream consumption.
- **TOC** originated to solve the **system-constraint problem**: identify and exploit the single resource limiting overall system throughput, subordinating everything else to it — a hybrid logic (push at the constraint's drum-derived schedule, pull-like restraint everywhere else via the rope).
- Each philosophy defines "waste" or "the problem to solve" differently: MRP is concerned with material availability and coordination; JIT is concerned with eliminating non-value-added activity and excess inventory; TOC is concerned with maximizing throughput relative to the one binding constraint.
- No single philosophy is universally superior — each has environments where its core assumptions hold well and environments where they break down, which is why hybrid architectures (MRP+Kanban, MRP+DBR, DBR+Kanban) are common in practice rather than a "pure" implementation of any one philosophy.

### Foundational Comparison

| Dimension | MRP | JIT / Lean | TOC (DBR) |
| --- | --- | --- | --- |
| Core question answered | "What materials/components are needed, and when?" | "How do we eliminate waste and produce only what's consumed?" | "What is limiting system throughput, and how do we exploit it?" |
| Control logic | Push (forecast/order-driven planned orders) | Pull (downstream consumption triggers replenishment) | Hybrid (constraint-paced drum; rope restrains release) |
| Primary unit of control | Time-phased planned orders per part number | Kanban cards/containers per stage | The single system constraint (CCR) |
| Scheduling detail | Every work center/operation scheduled via lead-time offsetting | No central schedule; each stage pulls independently | Only the constraint is scheduled in detail; others subordinate |
| Inventory philosophy | Buffer via safety stock/safety lead time against forecast error | Minimize inventory; treat it as waste (muda) | Buffer via *time*, strategically placed only where needed to protect constraint/due date |
| Improvement focus | Not inherently prescriptive (accuracy of data/forecast) | Continuous waste elimination (kaizen) across the whole system | Focused improvement (Five Focusing Steps) targeted specifically at the constraint |
| Best-fit environment | Complex multi-level BOMs, long lead times, engineer/make-to-order | Stable, repetitive, high-volume, low product-mix variety | Environments with an identifiable, relatively stable bottleneck; high-mix or variable-routing job shops |
| Origin | 1960s–1970s, Joseph Orlicky / IBM | Toyota Production System, Taiichi Ohno | Eliyahu Goldratt, *The Goal* (1984) |

### Different Definitions of "The Problem"

```mermaid
flowchart TD
    ROOT["Same production system,<br/>three different lenses (svg_diagram)"] --> MRP_L["MRP Lens:<br/>'Do we have the right materials<br/>at the right time?'"]
    ROOT --> JIT_L["JIT Lens:<br/>'Where is waste/excess<br/>in the flow?'"]
    ROOT --> TOC_L["TOC Lens:<br/>'What single resource<br/>caps our throughput?'"]
    MRP_L --> MRP_TOOL[Tool: BOM explosion,<br/>time-phased planned orders]
    JIT_L --> JIT_TOOL[Tool: Kanban,<br/>5S, SMED, value stream mapping]
    TOC_L --> TOC_TOOL[Tool: Five Focusing Steps,<br/>Drum-Buffer-Rope, Throughput Accounting]
```

### Where Each Philosophy Excels

**MRP excels when:**

- BOMs are deep/complex with many levels and shared components across products.
- Lead times are long and variable across many purchased items, requiring forward-looking coordination.
- Demand is genuinely forecast-dependent (make-to-stock or engineer-to-order with long horizons) rather than steadily repetitive.
- Capacity planning across many resources simultaneously (via CRP/MPS) is needed to validate schedule feasibility.

**JIT/Lean excels when:**

- Product mix is stable and repetitive, with limited variant proliferation per production line/cell.
- Lead times are short and reliable enough that pull replenishment can respond quickly without stockouts.
- The organization has the discipline for continuous, incremental process-level improvement (5S, standardized work, quick changeover) across the whole value stream.
- Minimizing inventory carrying cost and WIP-driven lead time is a primary strategic objective.

**TOC/DBR excels when:**

- A genuine, identifiable, relatively stable bottleneck exists (physical, market, or policy).
- Product/routing mix is too variable for classical kanban's per-part, per-stage card loops to be practical (job shops, high-mix low-volume).
- Rapid, focused improvement prioritization is needed — TOC's discipline of concentrating effort on the single constraint avoids the diffusion of improvement resources across many simultaneously-pursued initiatives.
- Traditional cost-accounting-driven decisions (batch-size optimization, local efficiency maximization) are demonstrably producing throughput-harmful outcomes.

### Where Each Philosophy Struggles

| Philosophy | Struggles When |
| --- | --- |
| MRP | Demand is highly variable at the execution level (bullwhip effect); planning cycles lag real shop-floor conditions; "MRP nervousness" from frequent re-planning destabilizes schedules |
| JIT/Lean | Demand is highly variable or seasonal; lead times are long (especially internationally sourced components); product mix/variant count is very high, causing kanban card proliferation |
| TOC/DBR | Multiple shifting or ambiguous constraints (frequent re-identification overhead); organizational resistance to intentional non-constraint idle capacity; weak support for long-horizon multi-level material coordination (TOC is not itself a material-requirements-calculation methodology) |

### Common Hybrid Architectures in Practice

| Hybrid | Combines | Typical Application |
| --- | --- | --- |
| MRP + Kanban | MRP for planning/supplier scheduling; Kanban for shop-floor execution and WIP control | Repetitive manufacturing with predictable component demand (see Hybrid Push-Pull Systems) |
| MRP + DBR | MRP for material requirements and long-horizon supplier commitments; DBR for constraint-focused scheduling and release pacing | Job shops or complex-BOM environments with an identifiable bottleneck |
| DBR + Kanban | DBR governs overall pacing via the drum/constraint; Kanban governs replenishment at non-constraint, high-repetition stages | Mixed environments with both a clear bottleneck and stable repetitive sub-processes |
| Lean Six Sigma + TOC | Six Sigma/TQM variation-reduction tools applied specifically at the constraint (highest leverage point); Lean waste-elimination applied plant-wide | Organizations pursuing both flow efficiency and statistical process control simultaneously |

Rather than asking "which philosophy is correct," practitioners generally benefit from asking "which segment of my value stream, and which problem within it, does each philosophy's core assumptions actually fit" — a complex-BOM, long-lead-time purchased casting is well-served by MRP logic; a high-repetition final-assembly stage feeding from a small number of common subassemblies is well-served by Kanban; and a genuinely capacity-constrained heat-treatment furnace shared across many product lines is well-served by DBR/TOC scheduling and Throughput Accounting-based product-mix decisions.

### Integration Implications for ERP System Design

- **No single ERP module natively implements all three philosophies equally well** — most ERP/MRP systems are architecturally rooted in MRP's time-phased planned-order logic, with Kanban functionality (e.g., SAP PP-KAB) and DBR/constraint-based finite scheduling typically requiring either specialized configuration, bolt-on APS (Advanced Planning and Scheduling) modules, or third-party TOC-specific software.
- **Item-level and segment-level configuration, not plant-wide philosophy selection**: Modern practice generally configures the planning strategy (MRP type, procurement type, kanban control cycle, or constraint-scheduling designation) at the individual item or work-center level rather than selecting one philosophy for the entire plant — reflecting the reality that different parts of the same BOM/routing often genuinely warrant different control logic.
- **Reporting and metrics divergence**: MRP-native ERP systems typically default to standard-cost variance and efficiency reporting, which can directly conflict with TOC's throughput-accounting decision logic and JIT's flow-time/inventory-reduction metrics — organizations blending philosophies often need supplementary reporting (buffer-penetration dashboards, T/CU rankings, kanban replenishment-cycle metrics) alongside the ERP's native cost-accounting reports.

### Common Pitfalls

- Treating MRP, JIT, and TOC as mutually exclusive ideological choices rather than complementary tools appropriate to different segments of the same value stream.
- Applying kanban's fixed-quantity, part-specific card logic to a high-mix, low-volume environment where card proliferation makes the system unmanageable — a case better served by CONWIP, POLCA, or DBR.
- Relying on MRP's standard-cost/efficiency metrics to evaluate a plant that has also adopted TOC's subordination principle, creating a direct metrics conflict where supervisors are incentivized to violate subordination in pursuit of local efficiency scores.
- Assuming "leaner is always better" — pursuing aggressive inventory/WIP reduction in an environment with a genuine, unaddressed capacity constraint can starve the constraint and reduce, not improve, system throughput.
- Failing to re-evaluate which philosophy fits which segment of the value stream as product mix, demand variability, or lead times change over time — the optimal MRP/JIT/TOC blend is not static.

### Related Topics

- Hybrid Push-Pull Systems and MRP Integration
- Drum-Buffer-Rope (DBR) scheduling mechanics
- Repetitive Manufacturing and Backflush Costing
- Throughput Accounting vs. standard cost accounting
- Five Focusing Steps and constraint-focused continuous improvement
- CONWIP and Paced Systems as a high-mix alternative to classical Kanban
- Advanced Planning and Scheduling (APS) system architecture