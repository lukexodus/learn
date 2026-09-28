## Discrete, Process, Batch, Repetitive, and Continuous Manufacturing


### Definition and Core Concept

Discrete, Process, Batch, Repetitive, and Continuous manufacturing describe **manufacturing environment types** — a classification orthogonal to the customer-order-strategy spectrum (MTS/ATO/CTO/MTO/ETO). Where the MTS-through-ETO spectrum answers "when does production start relative to the customer order?", this classification answers "**how is the physical production process structured and executed?**" A given item can, in principle, be planned under any CODP strategy while being physically produced under any of these manufacturing environment types — the two classifications are independent dimensions of the manufacturing model, though certain combinations are far more common in practice than others.

### The Five Environment Types Defined

**Discrete Manufacturing**

Production of distinct, individually identifiable, countable units, typically assembled from separately identifiable components via a BOM and routing. Units can be counted, tracked, and often serialized individually. Output is measured in whole units (each, pieces).

**Process Manufacturing**

Production via chemical or physical transformation (mixing, reacting, heating, blending) of ingredients/raw materials into a product where the output typically cannot be disassembled back into its original inputs — the transformation is not reversible in the way a discrete assembly can be taken apart. Formulas/recipes replace BOMs; output is typically measured in variable units (weight, volume) rather than fixed countable pieces.

**Batch Manufacturing** (a sub-mode most commonly associated with process manufacturing, though applicable to discrete production too)

Production organized into discrete, finite-quantity batches or lots, each batch completed before the next begins (or run on shared equipment that must be changed over between batches). Batch manufacturing sits conceptually between one-at-a-time production and fully continuous flow — it exists specifically because equipment or process constraints prevent (or make uneconomical) continuous, uninterrupted operation.

**Repetitive Manufacturing**

Production of standardized discrete products at a steady, predictable rate on dedicated or semi-dedicated production lines, using rate-based scheduling (units per hour/day) rather than discrete work orders per lot. Repetitive manufacturing is a *scheduling and execution methodology* applied to discrete products with stable, high-volume, low-variety demand — it is not a separate physical transformation type from discrete manufacturing but a distinct planning/control approach to it.

**Continuous Manufacturing**

Production runs as an uninterrupted, ongoing flow with no natural start/stop points for individual units or batches — the process operates around the clock (or for extended campaigns) with output measured as a continuous rate over time rather than as discrete batches or units. Most closely associated with process industries where shutting down and restarting the process is costly, technically difficult, or both.

### Relationship Between the Five Types

These five terms are not five mutually exclusive, parallel categories at the same level of abstraction — they form a layered classification:

```mermaid
flowchart TD
    A[Manufacturing Environment] --> B[Discrete Manufacturing]
    A --> C[Process Manufacturing]
    B --> D[Job Shop / Discrete Work Orders]
    B --> E[Repetitive Manufacturing - rate-based discrete]
    C --> F[Batch Process Manufacturing]
    C --> G[Continuous Process Manufacturing]
```

- The **primary split** is Discrete vs. Process, based on whether the transformation is assembly-based (reversible, countable) or formula-based (chemical/physical, typically irreversible).
- **Repetitive** is a scheduling/execution sub-mode of Discrete manufacturing — applied when a discrete product's demand is stable and high-volume enough to justify rate-based line scheduling instead of discrete work-order-based job-shop scheduling.
- **Batch** and **Continuous** are the two sub-modes of Process manufacturing — batch when the process must run in finite, separated lots (due to reactor capacity, quality/regulatory lot control, or process chemistry constraints), continuous when the process can and does run as uninterrupted flow.

**[Inference]** Some ERP vendors and texts use "batch manufacturing" more loosely to also describe discrete production organized into fixed-quantity lots (a "batch" of assembled units), rather than exclusively a process-industry sub-mode; this document treats batch primarily as the process-industry sub-mode (the dominant usage in MRP/ERP literature) while noting the discrete-lot usage exists.

### Discrete Manufacturing: Planning and Execution Mechanics

- **Bill of Materials (BOM)**: A structured, hierarchical list of exact component quantities required to build one unit of the parent item; components remain individually identifiable and are in principle recoverable/disassemblable.
- **Routing**: A sequence of discrete operations, each performed at a specific work center with a defined setup time and run time per unit.
- **Production/work orders**: Discrete manufacturing typically executes via individually numbered work orders or production orders, each representing a defined quantity to be produced, with its own scheduling, cost collection, and completion confirmation.
- **Standard costing structure**: 



  $$\text{Unit Cost} = \text{Material Cost} + \text{Labor Cost} + \text{Overhead Allocation}$$



  $$\text{Labor Cost} = \left(\text{Setup Time} / \text{Lot Size} + \text{Run Time per Unit}\right) \times \text{Labor Rate}$$
- **Serialization/lot traceability**: Individual units can carry serial numbers; components can be traced to specific finished units (important for warranty, recall, and regulatory traceability in discrete industries like automotive and electronics).

Typical industries: automotive, electronics, machinery, furniture, appliances, aerospace components.

### Process Manufacturing: Planning and Execution Mechanics

- **Formula / Recipe**: The process-industry equivalent of a BOM, specifying ingredient quantities (often as percentages or ratios rather than fixed unit counts) needed to produce a specified batch size or unit volume of output. Formulas frequently scale non-linearly for certain ingredients (e.g., catalysts, preservatives) rather than scaling strictly proportionally with batch size — a key structural difference from discrete BOMs, where quantity-per is generally assumed linear.
- **Process order / batch record**: The process-industry equivalent of a discrete work order — specifies the formula, batch size, process instructions (often including in-process parameters like temperature, pressure, mixing time), and captures actual consumption and yield.
- **Yield variability**: Process manufacturing frequently exhibits **variable yield** — actual output quantity/quality can differ from the theoretical formula-based expectation due to reaction efficiency, moisture content, temperature variance, etc. — requiring yield-based planning adjustments that discrete manufacturing (with generally fixed 1:1 component-to-output ratios) does not typically require to the same degree.

$$\text{Actual Yield \%} = \frac{\text{Actual Output Quantity}}{\text{Theoretical Output Quantity (per formula)}} \times 100\%$$

- **Co-products and by-products**: Process manufacturing frequently produces multiple outputs from a single production run (e.g., refining crude oil yields gasoline, diesel, and other fractions simultaneously) — a **co-product/by-product costing** structure is needed to allocate input costs across multiple simultaneous outputs, a scenario that does not arise in typical discrete assembly.
- **Batch/lot genealogy and quality hold**: Regulatory-driven industries (pharmaceuticals, food) require strict batch traceability (which raw material lots went into which finished batch) and quality-release hold points before a batch can be moved to available stock or shipped.
- **Unit of measure conversions**: Process manufacturing frequently requires conversion between weight, volume, and count units (e.g., density-based conversions between liters and kilograms), adding a UOM management dimension less prominent in discrete manufacturing.

Typical industries: chemicals, pharmaceuticals, food and beverage, paints/coatings, petroleum refining, cement.

### Batch Manufacturing: Planning and Execution Mechanics

Batch manufacturing (as a process sub-mode) is characterized by:

- **Fixed or bounded batch/lot sizes** driven by equipment capacity (reactor volume, mixer capacity, oven size) rather than by economic lot-sizing calculations alone.
- **Sequential batch execution with changeover**: Equipment must typically be cleaned, purged, or reconfigured between batches, especially when switching between different products/formulas on shared equipment (critical in regulated industries to prevent cross-contamination).
- **Batch-based quality control**: Each batch is tested and released (or rejected) as a discrete unit of quality assurance — a batch either passes and is released to stock, or fails and is quarantined/reworked/scrapped, rather than continuous in-line quality monitoring.
- **Campaign scheduling**: Where changeover cost/time between different products is significant, batches of the same product are frequently grouped into **campaigns** (a run of consecutive batches of the same or related products) to minimize total changeover time, similar in principle to economic lot-sizing logic but applied at the batch-sequencing level.

$$\text{Effective Capacity} = \text{Batches per Period} \times \text{Batch Size} \quad \text{subject to changeover time constraints}$$

Typical industries/applications: pharmaceuticals (batch release is often a regulatory requirement, not merely an operational choice), specialty chemicals, bakery/food production, brewing.

### Repetitive Manufacturing: Planning and Execution Mechanics

Repetitive manufacturing departs from discrete work-order-based execution in favor of **rate-based, line-oriented planning**:

- **Production rate scheduling**: Rather than issuing individual work orders per lot, the line is scheduled at a target rate (units per hour/shift/day), and the MRP/production planning system generates a **repetitive schedule** or **line schedule** rather than discrete order numbers.

$$\text{Line Throughput} = \frac{1}{\text{Cycle Time per Unit}} \quad \text{(units per unit time)}$$

- **Backflushing**: Component consumption is frequently **backflushed** — deducted from inventory automatically based on the quantity of finished units reported complete, rather than issued individually against a discrete work order. This substantially reduces transaction volume in high-throughput environments where issuing materials against thousands of individual small orders would be impractical.

$$\text{Components Consumed} = \text{Units Completed} \times \text{BOM Quantity-per (backflushed)}$$

- **Period-based or rate-based cost collection**: Costs are frequently collected and absorbed on a period basis (e.g., daily/weekly production quantity times standard cost) rather than order-by-order variance analysis typical of discrete job-shop costing.
- **Line balancing**: Because repetitive lines run at a fixed target rate, **line balancing** — allocating work content evenly across workstations so no single station becomes the rate-limiting bottleneck — is a central planning activity.

$$\text{Theoretical Minimum Stations} = \left\lceil \frac{\text{Total Work Content Time}}{\text{Target Cycle Time}} \right\rceil$$

Typical industries: automotive final assembly, consumer electronics assembly, appliance manufacturing — generally high-volume, low-mix discrete products with stable demand.

### Continuous Manufacturing: Planning and Execution Mechanics

- **Rate-based planning with no natural batch boundary**: Production is planned and measured as a continuous rate (units of output per hour, tons per day) over an extended **campaign** — a continuous run that may last days, weeks, or (in some process industries) run essentially uninterrupted except for scheduled maintenance shutdowns (turnarounds).
- **Turnaround/shutdown scheduling**: Because starting and stopping a continuous process is costly and sometimes technically difficult (e.g., restarting a blast furnace or a continuous chemical reactor), planned maintenance shutdowns ("turnarounds") are major, infrequent, carefully scheduled events rather than routine changeovers.
- **Inventory as a continuous flow buffer**: Raw material and finished goods inventory serve primarily as buffers to decouple the continuous process rate from variability in upstream supply and downstream demand, rather than as discrete replenishment lots.
- **Quality monitoring is typically continuous/in-line** (sensors, statistical process control sampling at intervals) rather than discrete batch release testing.

$$\text{Output over Period} = \text{Process Rate} \times \text{Operating Hours} \times \text{Uptime \%}$$

Typical industries: petroleum refining, steel production, paper manufacturing, cement, some bulk chemicals, utilities (power generation).

### How the Environment Type Interacts with the CODP Strategy

While independent dimensions, certain combinations dominate in practice:

| Environment Type | Common CODP Strategy Pairing | Rationale |
| --- | --- | --- |
| Discrete + Repetitive | MTS or ATO | High volume/stable demand justifies both a repetitive line and forecast-driven stocking |
| Discrete + Job Shop (non-repetitive) | MTO or ETO | Low volume/high variety fits discrete work-order flexibility |
| Process + Continuous | MTS | Continuous processes are typically expensive to start/stop and produce commodity-like output best matched to forecast-driven stocking |
| Process + Batch | MTS, MTO, or hybrid | Batch flexibility supports both stocked commodity batches and customer/regulatory-specific batch runs |

**[Inference]** These pairings represent common practice, not rigid rules — e.g., continuous processes can and do supply MTO-like customer-specific runs (a "continuous campaign dedicated to one customer's order"), and discrete job shops can serve MTS finished-goods lines for standard catalog parts; the environment type constrains *how* production is executed but does not by itself dictate *when* it is triggered relative to the customer order.

### ERP/MRP System Implications by Environment Type

- **Discrete**: Requires standard BOM/routing structures, discrete work order management, standard costing with variance analysis, and (often) serialization/lot traceability modules.
- **Process**: Requires formula/recipe management (often as a distinct module from discrete BOM, e.g., a "Process Industries" or "Recipe Management" component), batch/process order management, yield and co-product/by-product costing logic, and UOM conversion handling.
- **Repetitive**: Requires rate-based/line scheduling functionality, backflushing configuration at designated backflush points in the routing, and period-based cost collection — distinct from discrete order-based cost collection even though the underlying BOM/routing structure may otherwise resemble standard discrete manufacturing.
- **Batch (process sub-mode)**: Requires batch/lot genealogy tracking, quality management integration (hold/release workflows), and campaign/changeover-aware scheduling.
- **Continuous**: Requires rate-based production planning distinct from both discrete order quantities and process batch sizes, plus robust maintenance/turnaround scheduling integration with the production plan.

**[Inference]** Whether a given ERP platform implements process manufacturing as a fully separate module (as SAP historically has, with distinct discrete "PP" and process industry "PP-PI" components) or as a unified BOM/routing framework with process-specific extensions varies significantly by vendor and product generation; the functional requirements described above (formula management, yield/co-product handling, batch genealogy) are consistent regardless of specific module architecture.

### Advantages and Disadvantages Summary

| Type | Key Advantage | Key Disadvantage |
| --- | --- | --- |
| Discrete | Precise unit traceability, flexible variety | Higher per-unit transaction/setup overhead at low volume |
| Process | Efficient large-scale transformation | Yield variability, complex co-product costing |
| Batch | Regulatory/quality control fit, changeover flexibility | Changeover time loss, batch-to-batch variability |
| Repetitive | Very high throughput efficiency, low per-unit transaction cost | Inflexible to demand/mix variability, high line-balancing sensitivity |
| Continuous | Lowest per-unit cost at scale, consistent output rate | High cost/risk of shutdown-restart, poor fit for demand variability |

### Worked Example: Backflushing in Repetitive Manufacturing

A repetitive line produces a consumer appliance at a target rate of 120 units/hour across an 8-hour shift. The BOM specifies 1 chassis, 2 side panels, and 4 fasteners per unit.

$$\text{Planned Daily Output} = 120 \times 8 = 960 \text{ units}$$

At end of shift, the line reports 945 units actually completed (below plan due to a minor stoppage). Backflushing automatically deducts:

$$\text{Chassis Consumed} = 945 \times 1 = 945$$



$$\text{Side Panels Consumed} = 945 \times 2 = 1{,}890$$



$$\text{Fasteners Consumed} = 945 \times 4 = 3{,}780$$

No individual material issue transactions were required against a work order — inventory is decremented in a single backflush transaction tied to the completion report, illustrating the transaction-volume efficiency repetitive manufacturing provides at high throughput versus discrete order-by-order issuance.

### Common Pitfalls

- Applying discrete work-order-based costing and scheduling logic to a repetitive or continuous environment, generating excessive low-value transaction volume and obscuring true rate-based performance metrics.
- Treating a process formula as if it scales perfectly linearly like a discrete BOM, causing systematic material shortage or excess when non-linearly-scaling ingredients (catalysts, preservatives) are miscalculated at different batch sizes.
- Underestimating changeover time in batch/campaign scheduling, causing effective capacity to be significantly overstated relative to nameplate/theoretical capacity.
- Failing to configure adequate batch/lot genealogy tracking in regulated process industries, creating compliance and recall-response risk.
- Assuming environment type dictates CODP strategy (e.g., assuming "continuous" must mean MTS), rather than recognizing these as independent design dimensions.

**Related Topics**

- Make to Stock (MTS)
- Formula and Recipe Management in Process Manufacturing
- Batch Genealogy and Lot Traceability
- Line Balancing and Cycle Time Analysis
- Backflushing Configuration and Transaction Efficiency
- Co-Product and By-Product Costing
- Campaign Scheduling and Changeover Optimization
- Yield Management and Variance Analysis in Process Industries