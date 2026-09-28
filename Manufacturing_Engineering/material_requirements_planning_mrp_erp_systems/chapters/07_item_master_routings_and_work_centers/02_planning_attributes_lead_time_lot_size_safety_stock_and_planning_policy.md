## Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy


### Overview

Planning attributes are the item-master parameters that govern how the MRP engine converts net requirements into planned orders. While the BOM defines *what* is needed and the demand signal defines *how much and when*, planning attributes define *how the system responds* — when to place an order, how much to order, how much buffer to hold, and by what method the order quantity is determined. These parameters live primarily in the MRP/Planning view of the item master (see Item Master Data Structure and Views) and are among the highest-leverage settings in the entire ERP configuration: small errors here produce systemic distortions in purchasing, production scheduling, and inventory levels.

### The Four Core Planning Attributes

```mermaid
flowchart LR
    A[Net Requirement Identified] --> B[Lead Time: When must order be placed?]
    B --> C[Lot Size: How much to order?]
    C --> D[Safety Stock: How much buffer to protect against variability?]
    D --> E[Planning Policy: What method governs order generation overall?]
    E --> F[Planned Order Created]
```

### 1. Lead Time

**Definition**: Lead time is the elapsed time between initiating an order (purchase or production) and having the item available for use. MRP uses lead time for **backward scheduling** — working backward from the required date to determine the order release date.

**Key Points**

- **Planned/Cumulative Lead Time**: The total lead time used for high-level planning purposes, often used in Master Production Scheduling and rough-cut capacity planning.
- **Purchasing Lead Time**: Time from PO release to receipt of purchased material; typically supplier-quoted and includes any internal processing/inspection time.
- **Manufacturing Lead Time**: For produced items, composed of multiple sub-components:

| Component | Description |
| --- | --- |
| Queue Time | Time a job waits before a work center is available |
| Setup Time | Time to configure equipment/tooling for the operation |
| Run Time | Time to actually process the quantity through the operation |
| Move Time | Time to transport the item between work centers |
| Wait Time | Time waiting after an operation before the next begins (inspection, cooling, curing) |

$$\text{Manufacturing Lead Time} = \sum (\text{Queue} + \text{Setup} + \text{Run} + \text{Move} + \text{Wait})_{\text{per operation}}$$

- **Cumulative Lead Time**: The longest path through the entire multi-level BOM structure, accounting for the lead time of every component at every level plus the assembly lead time at each level. This determines the absolute minimum time to build an item from raw materials if nothing is held in stock — a critical number for quoting delivery dates on make-to-order or engineer-to-order products.

**Backward Scheduling Formula**

$$\text{Order Release Date} = \text{Required Date} - \text{Lead Time}$$

**Example**

If a component is required on the production floor on 2026-11-01 and its purchasing lead time is 21 days, MRP calculates the order release (PO issue) date as 2026-10-11. If today's date is past that release date when MRP runs, the system generates an **exception message** (e.g., "Start Date in the Past" or "Order Past Due").

**Common Pitfalls**

- **Static lead times not updated with actual supplier performance**: Lead time set once at item creation and never recalibrated against actual receipt history, causing chronic early or late signals.
- **Ignoring lead time variability**: Using a single point-estimate lead time when actual supplier performance varies significantly understates the risk MRP should be planning against (addressed partially through safety stock/safety lead time).
- **Cumulative lead time not recalculated after BOM changes**: An ECO that adds a long-lead component to a sub-assembly can silently extend cumulative lead time for the top-level item if the system/planners don't recheck it.

### 2. Lot Sizing Rules

**Definition**: Lot sizing determines how MRP converts a net requirement quantity into an actual order quantity — the two are frequently different due to economic, operational, or supplier constraints.

**Key Points and Common Lot Sizing Techniques**

| Technique | Logic | Best Suited For |
| --- | --- | --- |
| Lot-for-Lot (L4L) | Order exactly the net requirement quantity, no more, no less | Expensive items, make-to-order, minimizing inventory carrying cost |
| Fixed Order Quantity (FOQ) | Always order a fixed, predetermined quantity regardless of net requirement | Items with fixed container sizes, fixed batch/kettle sizes |
| Economic Order Quantity (EOQ) | Order quantity that minimizes total ordering + carrying cost | Steady, predictable demand items where cost trade-off analysis is valuable |
| Period Order Quantity (POQ) | Aggregate net requirements over a fixed time period into a single order | Reducing order frequency for moderate-demand items |
| Min-Max | Order up to a maximum level whenever inventory falls below a minimum | Simple, low-value, high-volume items |
| Least Unit Cost / Least Total Cost | Algorithmically selects lot size that minimizes cost per unit or total cost across a lookahead horizon | Complex demand patterns where cost-driven optimization is prioritized over simplicity |

**EOQ Formula**

$$EOQ = \sqrt{\frac{2DS}{H}}$$

Where $D$ = annual demand, $S$ = cost per order (setup/ordering cost), $H$ = annual holding cost per unit.

**Example**

If annual demand $D = 12{,}000$ units, ordering cost $S = \$150$, and holding cost $H = \$4$/unit/year:

$$EOQ = \sqrt{\frac{2 \times 12000 \times 150}{4}} = \sqrt{900{,}000} \approx 949 \text{ units}$$

**Common Pitfalls**

- **Mismatched lot sizing to demand pattern**: Applying EOQ-style techniques to highly lumpy, intermittent demand (common in dependent-demand MRP environments) can produce erratic and economically suboptimal order quantities; lot-for-lot is generally preferred for dependent demand items per classical MRP theory.
- **Ignoring supplier/process minimums**: Lot size calculated without regard to supplier MOQs or minimum batch sizes, causing the system-recommended quantity to be operationally infeasible.
- **Order multiple/rounding rules misconfigured**: Failing to round to pack size or container quantity, causing fractional or awkward order quantities.

### 3. Safety Stock

**Definition**: Safety stock is a buffer quantity maintained above calculated net requirements to protect against demand variability, supply variability, or lead time variability — essentially insurance against forecast error and supply disruption.

**Key Points**

- Safety stock is incorporated into the net requirements calculation as an additional deduction against availability:

$$\text{Net Requirement} = \text{Gross Requirement} - \text{On-Hand} - \text{Scheduled Receipts} + \text{Safety Stock}$$

- **Statistical Safety Stock**: Calculated using service level targets and demand/lead time variability:

$$SS = Z \times \sigma_{d} \times \sqrt{LT}$$

Where $Z$ = service level factor (from the standard normal distribution, e.g., 1.65 for ~95% service level), $\sigma_d$ = standard deviation of demand, and $LT$ = lead time.

- **Fixed Safety Stock**: A flat quantity or number of days' supply set manually, common for items where demand variability is hard to model statistically or where simplicity is prioritized.
- **Safety Lead Time**: An alternative/complementary buffering method — instead of (or in addition to) holding extra quantity, the system plans as if the item's lead time were longer than actual, causing orders to be released earlier. This buffers against lead time variability specifically, distinct from quantity variability.
- Safety stock is a trade-off: higher safety stock improves service level/fill rate but increases carrying cost and risk of obsolescence.

**Example**

| Parameter | Value |
| --- | --- |
| Average Daily Demand | 40 units |
| Demand Std. Deviation | 8 units/day |
| Lead Time | 10 days |
| Target Service Level | 95% (Z = 1.65) |
| Calculated Safety Stock | $1.65 \times 8 \times \sqrt{10} \approx 42$ units |

**Common Pitfalls**

- **Blanket safety stock policy across all items**: Applying the same safety stock rule (e.g., "2 weeks of supply") to every item regardless of value, variability, or criticality, wasting carrying cost on low-risk items and under-protecting high-risk ones.
- **Safety stock and safety lead time both applied redundantly**: Stacking both buffering mechanisms without understanding the combined effect can substantially over-buffer, inflating inventory unnecessarily.
- **Not revisiting safety stock after demand pattern shifts**: A parameter calculated once against historical variability that becomes stale as product lifecycle stage or demand volatility changes.

### 4. Planning Policy (MRP Type / Order Policy)

**Definition**: Planning policy defines the overall method by which the system decides an item needs to be planned at all, and which replenishment logic governs it.

**Key Points — Common Planning Policy Types**

| Policy | Logic | Best Suited For |
| --- | --- | --- |
| MRP-Planned (Time-Phased) | Full net requirements calculation against time-phased demand; generates planned orders with specific dates | Dependent-demand items, components used in multiple parent assemblies |
| Reorder Point (ROP) | Order triggered when on-hand + on-order falls below a fixed reorder point | Independent-demand items, low-value/high-volume C-class items, MRO supplies |
| Manual/No Planning | System does not auto-generate planned orders; planner manually creates orders as needed | Highly unpredictable or strategically controlled items |
| Kanban/Pull-Based | Visual/signal-based replenishment triggered by consumption rather than calculated forecast | Repetitive/lean manufacturing environments, stable high-volume items |
| Make-to-Order (MTO) | No stock held; production/purchase order triggered directly by a specific sales order | Custom or highly configurable products |
| Assemble-to-Order (ATO) | Sub-assemblies stocked per forecast; final assembly triggered by sales order | Products with many end-item variations built from common modules |

**Reorder Point Formula**

$$ROP = (\text{Average Daily Demand} \times \text{Lead Time}) + \text{Safety Stock}$$

**Decision Framework: MRP vs. Reorder Point**

```mermaid
flowchart TD
    A[Is demand dependent on a parent BOM?] -->|Yes| B[Use MRP-Planned / Time-Phased]
    A -->|No - independent demand| C{Is item high value or ABC-A class?}
    C -->|Yes| D[Consider MRP-Planned with forecast]
    C -->|No - low value, C class| E[Use Reorder Point or Kanban]
```

- ABC classification (from inventory/cycle counting practice) commonly informs planning policy selection: A-items often warrant more sophisticated MRP time-phased planning and tighter safety stock tuning, while C-items are frequently managed more simply via reorder point or kanban to reduce planning overhead.

### Interaction of the Four Attributes in a Single Planning Cycle

**Example — Full Planning Scenario**

| Attribute | Value |
| --- | --- |
| Item | Motor-Assembly-220 |
| Gross Requirement (week of 2026-11-09) | 150 units |
| On-Hand | 20 units |
| Scheduled Receipt | 30 units (arriving 2026-11-02) |
| Safety Stock | 25 units |
| Net Requirement | $150 - 20 - 30 + 25 = 125$ units |
| Lot Sizing Rule | Fixed Order Quantity = 140 |
| Order Quantity Generated | 140 units (rounds up to FOQ) |
| Lead Time | 14 days |
| Order Release Date | 2026-10-26 (backward-scheduled from 2026-11-09) |

This single example demonstrates how all four planning attributes interact sequentially: safety stock adjusts the net requirement upward, lot sizing rounds the order quantity, and lead time determines when the order must be released.

### Common Cross-Attribute Pitfalls

- **Attributes configured in isolation by different roles**: Lead time set by purchasing, safety stock set by planning, lot sizing left at system default — with no coordinated review of how they interact for a given item.
- **Nervousness from over-tight parameters**: Combining lot-for-lot with very short lead times and minimal safety stock on volatile-demand items can cause excessive re-planning and schedule instability (system "nervousness") as small demand changes ripple into frequent order quantity/date changes.
- **No periodic parameter review cadence**: Planning attributes treated as "set once" data rather than being reviewed on a regular cycle (e.g., quarterly or upon significant demand/supply pattern change) alongside forecast accuracy and service level performance reviews.

### Related Topics

- Item Master Data Structure and Views
- BOM Accuracy Auditing
- Master Production Scheduling (MPS) and Demand Time Fencing
- Net Requirements Calculation and MRP Logic
- ABC Classification and Cycle Counting
- System Nervousness and Planning Time Fences
- Kanban and Pull-Based Replenishment Systems
- Capacity Requirements Planning (CRP)