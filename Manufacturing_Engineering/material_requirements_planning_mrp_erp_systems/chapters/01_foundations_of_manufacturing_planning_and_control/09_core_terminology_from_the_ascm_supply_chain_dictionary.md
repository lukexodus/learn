## Core Terminology from the ASCM Supply Chain Dictionary


### Introduction

The **ASCM Supply Chain Dictionary** is the reference glossary published by **ASCM** (the Association for Supply Chain Management, formerly APICS, the American Production and Inventory Control Society). It is the standard vocabulary for the CPIM, CSCP, and CLTD certifications and is widely used in MRP and ERP practice. ASCM revises the dictionary periodically, and edition numbers and exact wording change over time. The definitions below are **paraphrased and summarized** for study purposes; they follow the dictionary's meanings and conventions but are not verbatim quotations. Consult the current edition for authoritative wording.

Shared terminology matters in planning and control for a practical reason: an ERP system encodes these terms as **fields, parameters, and transaction types**. Confusion between, for example, *scheduled receipts* and *planned order receipts*, or *available* and *on-hand* inventory, produces configuration errors and planning errors.

**Key Points**

- Many terms have **multiple senses** in industry (for example, "lead time," "backlog," "safety stock"). The dictionary fixes one primary sense and often notes alternatives.
- Terms fall into families: **demand**, **inventory**, **planning and scheduling**, **MRP record fields**, **BOM and product structure**, **capacity**, **execution**, **lean and pull**, and **performance and cost**.
- Symbols and abbreviations used in this reference match those of earlier topics in this chapter.
- Vendor ERP systems often use different labels for the same concept; a mapping table appears near the end.

---

### How the Terminology Is Organized

```mermaid
flowchart TD
    A[MPC Terminology] --> B[Demand terms]
    A --> C[Inventory terms]
    A --> D[Planning and scheduling terms]
    A --> E[MRP record terms]
    A --> F[BOM and product structure terms]
    A --> G[Capacity terms]
    A --> H[Execution and control terms]
    A --> I[Lean, pull, and TOC terms]
    A --> J[Performance and cost terms]
    B --> B1[independent, dependent, forecast, ATP]
    C --> C1[on-hand, safety stock, cycle stock, ABC]
    D --> D1[S and OP, MPS, MRP, lead time, time fence]
    E --> E1[gross requirement, net requirement, planned order]
    F --> F1[BOM, phantom, where-used, low-level code]
    G --> G1[rated capacity, RCCP, CRP, utilization]
    H --> H1[dispatching, routing, work order, back-flush]
    I --> I1[kanban, JIT, takt, DBR, CONWIP]
    J --> J1[turns, OTIF, fill rate, MAPE]
```

---

### Demand Terms

| Term | Meaning (paraphrased) | Notes |
| --- | --- | --- |
| **Independent demand** | Demand for an item unrelated to demand for any other item planned by the firm | Forecast or taken from customer orders; finished goods, service parts |
| **Dependent demand** | Demand derived directly from the planned production of a parent item | Calculated through the BOM, not forecast |
| **Forecast** | An estimate of future demand | Statistical, judgmental, or a combination |
| **Customer order** | A firm request from a customer for a specific quantity and date | Also called sales order |
| **Backorder** | A customer order not filled on time and kept for later delivery | Distinct from *backlog* |
| **Backlog** | All customer orders received but not yet shipped, whether or not past due | Includes future-dated orders; a backorder is past due |
| **Demand management** | Function of recognizing and managing all demands for products, so as to affect and prioritize demand | Includes forecasting, order entry, order promising |
| **Demand time fence (DTF)** | A point inside the planning horizon within which the forecast is normally disregarded and only customer orders drive the schedule | Beyond it, forecast and orders are blended per the netting rule |
| **Forecast consumption** | Reduction of the forecast as actual orders arrive within a time window | Avoids double counting |
| **Available-to-promise (ATP)** | Uncommitted portion of inventory and planned production, maintained in the MPS to support order promising | Calculated from MPS quantities and booked orders |
| **Capable-to-promise (CTP)** | Order promising that also considers uncommitted capacity and material that could be used to produce more | Extends ATP |
| **Order promising** | Process of determining a delivery date for a customer order | Uses ATP or CTP |
| **Consensus forecast** | Forecast agreed among sales, marketing, and operations | Input to S&OP |
| **Bias (forecast)** | Persistent tendency of forecast to be above or below actual | Positive or negative mean error |
| **Forecast error** | Difference between actual and forecast | Measured by MAD, MAPE, and related statistics |

**ATP for the first period**

$$ATP_1 = OH + MPS_1 - \sum_{\tau \in W_1} CO_\tau$$

where $OH$ is on-hand inventory, $MPS_1$ is the first master schedule receipt, and $W_1$ is the window of periods up to (not including) the next MPS receipt.

**Forecast error measures**

$$MAD = \frac{1}{n}\sum_{t=1}^{n}|A_t - F_t|, \qquad MAPE = \frac{100\%}{n}\sum_{t=1}^{n}\left|\frac{A_t - F_t}{A_t}\right|$$



$$\text{Bias} = \frac{1}{n}\sum_{t=1}^{n}(A_t - F_t), \qquad \text{Tracking signal} = \frac{\sum (A_t - F_t)}{MAD}$$

**Backorder versus backlog (common confusion)**

| Situation | Classification |
| --- | --- |
| Order due next month, not yet shipped | Backlog (not a backorder) |
| Order due last week, not shipped | Backlog and backorder |

---

### Inventory Terms

| Term | Meaning (paraphrased) | Notes |
| --- | --- | --- |
| **Inventory** | Stock of materials held for sale, production, or use | Raw materials, WIP, finished goods, MRO |
| **Raw materials** | Purchased items or extracted materials converted through the process into components or products |  |
| **Work-in-process (WIP)** | Product in various stages of completion, from raw material release to finished goods |  |
| **Finished goods** | Completed products ready for sale or shipment |  |
| **MRO (maintenance, repair, and operating supplies)** | Items consumed in operations but not part of the product | Typically independent demand |
| **Anticipation inventory** | Stock built ahead of expected seasonal demand, promotion, or shutdown |  |
| **Pipeline (in-transit) inventory** | Inventory in movement between locations | Relates to lead time and mode of transport |
| **Cycle stock** | Portion of inventory that depletes through regular demand between replenishments | Average is about $Q/2$ |
| **Safety stock** | Quantity held in excess of expected demand to protect against variability in demand and supply | In MRP, often set selectively |
| **Buffer stock** | Alternative label for safety stock in some contexts; also used in TOC for protective stock or time |  |
| **Decoupling inventory** | Stock placed between operations or stages to make them independent of each other | Defines the decoupling point |
| **On-hand balance** | Quantity shown in the inventory record as physically in stock |  |
| **Allocated (committed) inventory** | On-hand or on-order stock reserved for a specific order |  |
| **Available inventory** | On-hand plus scheduled receipts minus allocations (formulation varies by system) | Not the same as on-hand |
| **Inventory position** | On-hand plus on-order minus backorders (minus committed, where applicable) | Basis of reorder decisions |
| **Scheduled receipt** | An open order (purchase or production) with a firm due date, already released | MRP treats as supply |
| **Planned order** | A suggested supply order created by MRP, not yet released | Becomes a scheduled receipt on release |
| **Firm planned order (FPO)** | A planned order fixed by the planner so MRP will not reschedule it automatically | Used for stability and control |
| **Cycle counting** | Inventory accuracy technique in which items are counted on a scheduled basis rather than a single annual count | Often ABC-driven |
| **Inventory record accuracy (IRA)** | Percentage of records that match physical counts within tolerance |  |
| **ABC classification** | Ranking of items by annual usage value: A (high value, small share of items), B (middle), C (low value, large share of items) | Often approximated by the Pareto principle |
| **Obsolete inventory** | Stock no longer usable or saleable because of design changes, demand decline, or expiry |  |
| **Consignment inventory** | Supplier-owned stock at the customer site until used | Ownership transfers at consumption |
| **Vendor-managed inventory (VMI)** | Supplier monitors and replenishes the customer's stock |  |

**Inventory position**

$$IP = OH + SR - BO - AL$$

where $OH$ is on-hand, $SR$ is scheduled receipts (on-order), $BO$ is backorders, and $AL$ is allocated stock.

**Average inventory and turns**

$$\bar{I} = \frac{Q}{2} + SS, \qquad \text{Inventory turns} = \frac{\text{COGS}}{\text{Average inventory}}$$



$$\text{Days of supply} = \frac{\text{On-hand}}{\text{Average daily usage}}$$

**ABC illustration**

| Class | Share of Items (typical) | Share of Annual Usage Value (typical) | Control Intensity |
| --- | --- | --- | --- |
| A | About 10 to 20% | About 70 to 80% | Tight: frequent review, accurate records, close supplier management |
| B | About 30% | About 15 to 20% | Moderate |
| C | About 50 to 60% | About 5 to 10% | Simple: bulk issue, two-bin, kanban |

Percentages are typical patterns, not fixed rules.

---

### Planning and Scheduling Terms

| Term | Meaning (paraphrased) | Notes |
| --- | --- | --- |
| **Manufacturing planning and control (MPC)** | The system of planning and controlling all aspects of manufacturing, including materials, capacity, suppliers, and customers |  |
| **Business plan** | Long-range statement of the firm's financial and strategic targets | Top of the planning hierarchy |
| **Sales and operations planning (S&OP)** | Cross-functional process reconciling demand and supply plans at an aggregate level to produce one agreed plan | Monthly cycle typical |
| **Production plan** | Aggregate statement of planned output by product family, usually monthly | Output of S&OP |
| **Resource planning** | Long-range capacity planning to test the production plan against key resources | Precedes MPS |
| **Master production schedule (MPS)** | Statement of what the firm plans to produce, by item, quantity, and date | Drives MRP |
| **Master scheduler** | Person responsible for maintaining the MPS |  |
| **Planning bill of material (planning BOM)** | An artificial grouping of items used to plan at family or option level using planning percentages |  |
| **Final assembly schedule (FAS)** | Schedule of the last assembly operations, based on actual orders, that converts MPS modules into finished products | Used in assemble-to-order |
| **Planning horizon** | The span of time covered by a plan | Should equal or exceed cumulative lead time |
| **Time bucket** | Unit of time in which requirements are expressed (day, week, month) |  |
| **Planning time fence (PTF)** | Point inside the horizon beyond which the system may automatically reschedule; within it changes need planner review |  |
| **Time fence (general)** | A boundary in the planning horizon marking different levels of change control | Demand and planning fences |
| **Rolling horizon** | Planning approach in which the horizon moves forward each period, keeping its length constant |  |
| **Lead time** | The span of time required to perform a process or series of operations | Several kinds; see below |
| **Cumulative lead time** | Longest planned length of time to accomplish the activity in question, obtained by summing lead times along the critical path of a product structure | Also called stacked lead time |
| **Manufacturing lead time** | Total time required to manufacture an item, exclusive of lower-level lead times | Includes queue, setup, run, wait, move |
| **Purchasing lead time** | Time from placing a purchase order to receiving the goods |  |
| **Customer lead time** | Time from customer order to delivery |  |
| **Order release** | Authorizing an order to begin, converting a planned order to a scheduled receipt |  |
| **Pegging** | Tracing a requirement back to its source (parent order, customer order, forecast) | Single-level and full pegging |
| **Action message (exception message)** | System output telling a planner to release, expedite, de-expedite, reschedule, or cancel an order |  |
| **Regenerative MRP** | MRP processing that recalculates the entire plan from scratch at each run |  |
| **Net-change MRP** | MRP processing that recalculates only items affected by changes since the last run |  |
| **Bucketless MRP** | MRP that processes requirements by date rather than in fixed time buckets |  |
| **Rough-cut capacity planning (RCCP)** | Approximate capacity check of critical resources against the MPS |  |
| **Capacity requirements planning (CRP)** | Detailed calculation of work-center load from planned and open orders |  |
| **Bill of resources (bill of capacity)** | List of critical resources and hours per unit of an item, used in RCCP |  |
| **Closed-loop MRP** | MRP with capacity planning and execution feedback |  |
| **MRP II (Manufacturing Resource Planning)** | Method for planning all resources of a manufacturing company, integrating operational and financial planning |  |
| **ERP (Enterprise Resource Planning)** | Framework for organizing and integrating business functions on a common database |  |
| **Advanced planning and scheduling (APS)** | Techniques and software that plan and schedule considering finite constraints simultaneously |  |
| **Distribution requirements planning (DRP)** | Time-phased replenishment logic extending MRP concepts to distribution networks |  |

**Lead-time components (manufacturing)**

$$LT_{mfg} = T_{queue} + T_{setup} + T_{run} + T_{wait} + T_{move}$$

Queue time frequently accounts for the largest share of the total in job-shop environments. Reported shares vary by plant.

**Cumulative lead time**

$$CLT = \max_{\text{paths}} \sum_{j \in \text{path}} LT_j$$

**Time fence zones**

| Zone | Boundary | Typical Change Rule |
| --- | --- | --- |
| Frozen | Inside the demand time fence | Changes only with senior approval; customer orders drive demand |
| Slushy | Between demand and planning time fences | Changes allowed within capacity and material feasibility |
| Liquid | Beyond the planning time fence | System may reschedule freely |

Naming and defaults vary by ERP product.

---

### MRP Record Terms

The MRP record is a time-phased grid. Its rows have precise meanings.

| Row / Field | Meaning (paraphrased) | Formula or Rule |
| --- | --- | --- |
| **Gross requirements (GR)** | Total demand for an item in a period before netting | Dependent (from parent planned releases) plus independent |
| **Scheduled receipts (SR)** | Open orders already released, due in a period | Supply already committed |
| **Projected on-hand (POH)** | Expected inventory balance at the end of a period | $POH_t = POH_{t-1} + SR_t + PR_t - GR_t$ |
| **Net requirements (NR)** | The shortfall after netting, before lot sizing | $NR_t = \max(0, GR_t + SS - POH_{t-1} - SR_t)$ |
| **Planned order receipts (PR)** | Quantity planned to arrive in a period after lot sizing | Covers net requirements |
| **Planned order releases (POR)** | Quantity planned to be released in a period | $POR_t = PR_{t+LT}$ |
| **Safety stock (SS)** | Reserve maintained in projected on-hand |  |
| **Lot size** | Quantity of an item ordered or produced as a batch | Set by lot-sizing rule |
| **Lot-for-lot (L4L)** | Lot-sizing rule that orders exactly the net requirement of each period | Also called discrete or exact order |
| **Fixed order quantity (FOQ)** | Lot-sizing rule that always orders a set quantity, or multiples of it |  |
| **Period order quantity (POQ)** | Lot-sizing rule covering the net requirements of a fixed number of periods |  |
| **Economic order quantity (EOQ)** | Lot size minimizing the sum of ordering and holding costs under constant demand | $Q^* = \sqrt{2DS/h}$ |
| **Part period balancing (PPB)** | Lot-sizing technique that balances setup cost against holding cost by comparing cumulative part-periods to the economic part period |  |
| **Wagner-Whitin algorithm** | Dynamic programming method that finds the cost-minimizing lot sizes for a known time-varying demand pattern | Optimal for the model's assumptions |
| **Safety lead time** | Planning an order to arrive earlier than needed to absorb timing variability | Alternative to safety stock |
| **Yield / scrap factor** | Adjustment to planned quantities for expected process loss | $Q_{planned} = Q_{net}/y$ |
| **Shrinkage factor** | Allowance for expected loss of inventory |  |
| **Low-level code (LLC)** | The lowest level at which an item appears in any product structure | Ensures items are planned after all parents |
| **Netting** | The process of calculating net requirements by subtracting inventory and scheduled receipts from gross requirements |  |
| **Explosion** | Conversion of parent requirements into component requirements using quantity-per |  |
| **Offsetting** | Shifting a requirement earlier in time by a lead time |  |
| **Time-phased order point (TPOP)** | Order-point logic applied to time-phased forecast requirements |  |

**Reference MRP record**

| Item: E, LT = 2, L4L, SS = 0, on-hand = 20 | Week 1 | Week 2 | Week 3 | Week 4 | Week 5 |
| --- | --- | --- | --- | --- | --- |
| Gross requirements | 0 | 30 | 0 | 40 | 0 |
| Scheduled receipts | 0 | 0 | 0 | 0 | 0 |
| Projected on-hand | 20 | 0 | 0 | 0 | 0 |
| Net requirements | 0 | 10 | 0 | 40 | 0 |
| Planned order receipts | 0 | 10 | 0 | 40 | 0 |
| Planned order releases | 10 | 0 | 40 | 0 | 0 |

Week 2: gross 30 minus available 20 gives net 10. With a two-week lead time, the release is in week 0, shown here as week 1 for a system whose record begins at week 1 (in practice, a release before the first period is a past-due action message). The week 4 net of 40 releases in week 2 in this convention; the table above shows week 3 for the second release, so treat the table as illustrative of row meanings and recompute the offset from the lead time (release period = receipt period minus 2). Corrected releases: receipt in week 2 releases in week 0 (past due), and receipt in week 4 releases in week 2.

**Planned orders versus scheduled receipts**

| Feature | Planned Order | Scheduled Receipt |
| --- | --- | --- |
| Created by | MRP | Planner or system on release |
| Status | Suggestion | Committed order |
| Rescheduled by MRP automatically | Yes | No (action messages only) |
| Consumes components | Not yet (no allocation until release, in most systems) | Yes (component allocations exist) |

---

### Bill of Material and Product Structure Terms

| Term | Meaning (paraphrased) | Notes |
| --- | --- | --- |
| **Bill of material (BOM)** | List of all subassemblies, parts, and materials needed to produce a parent item, with quantities required |  |
| **Product structure** | Hierarchical representation of the BOM showing parent-component relationships and levels |  |
| **Parent** | Item produced from one or more components |  |
| **Component** | Item that goes into a parent |  |
| **End item** | Product sold to a customer, not used as a component | Level 0 |
| **Subassembly** | Assembly used at a lower level in a higher assembly |  |
| **Intermediate** | Item that is both a component of a higher item and a parent of lower items |  |
| **Quantity per (usage quantity)** | Number of units of a component required to make one unit of the parent |  |
| **Single-level BOM** | Lists only the direct components of a parent |  |
| **Indented BOM** | Multilevel listing showing all components at all levels, indented by level |  |
| **Where-used report** | Lists all parents in which a component is used | Inverse of BOM explosion |
| **Modular BOM** | Structure organized in buildable modules or options, used for configurable products |  |
| **Planning BOM** | Artificial grouping of items for planning (see above) | Includes planning percentages for options |
| **Phantom BOM (phantom item)** | Subassembly that is built and consumed at once and not stocked; MRP passes requirements through it | Also called transient or blow-through |
| **Pseudo-BOM** | BOM used for planning that does not correspond to a physical product |  |
| **Super bill** | Planning BOM combining common items and option percentages |  |
| **Manufacturing BOM** | BOM structured according to how the product is built |  |
| **Engineering BOM** | BOM structured according to design |  |
| **Costed BOM** | BOM extended with cost values used for cost roll-up |  |
| **Kit** | Set of components issued together for an assembly |  |
| **Bulk (floor stock) item** | Low-value component not tracked individually to the work order |  |
| **Common item / commonality** | Component used in more than one parent | Supports pooling |
| **Engineering change order (ECO)** | Authorized change to a product design, BOM, or routing | Requires effectivity dating |
| **Effectivity date** | Date (or serial number) at which a BOM or component change takes effect |  |
| **Yield** | Ratio of usable output to input |  |
| **Co-product / by-product** | Output produced together with the main product, either of intended value (co-product) or secondary value (by-product) | Process industries |
| **Routing** | Description of the sequence of operations, work centers, and standard times needed to make an item |  |
| **Work center** | A specific production area consisting of one or more people and machines with similar capabilities, treated as one unit for capacity planning and scheduling |  |
| **Operation** | A step in a routing performed at a work center |  |
| **Standard time** | Established time to perform an operation (setup and run) |  |

**Product structure example**

```mermaid
flowchart TD
    A[Bicycle - Level 0 end item] -->|1| B[Frame assembly - Level 1]
    A -->|2| C[Wheel assembly - Level 1]
    A -->|1| D[Handlebar - Level 1]
    C -->|1| E[Rim - Level 2]
    C -->|36| F[Spoke - Level 2]
    C -->|1| G[Hub - Level 2]
    B -->|1| H[Tube set - Level 2]
    B -->|4| I[Fastener - Level 2 - bulk item]
```

Low-level code: a part used at level 2 in one structure and level 3 in another receives low-level code 3 so that all requirements are consolidated before it is planned.

**Requirement calculation through quantity-per**

$$GR_{j,t} = \sum_{i \in P(j)} q_{ij}\,PO_{i,t} + ID_{j,t}$$



---

### Capacity Terms

| Term | Meaning (paraphrased) | Formula or Notes |
| --- | --- | --- |
| **Capacity** | Ability to produce output per unit of time | Limits throughput |
| **Available capacity** | Capacity that can be used in a period given calendars and staffing |  |
| **Installed (design) capacity** | Theoretical maximum output under ideal conditions |  |
| **Rated (calculated) capacity** | Capacity computed from available time, utilization, and efficiency | $C = H \cdot N \cdot U \cdot E$ |
| **Demonstrated capacity** | Proven output level actually achieved, typically averaged over a period | Empirical |
| **Utilization** | Ratio of time a resource is actually used to time available | $U = \text{Hours worked} / \text{Hours available}$ |
| **Efficiency** | Ratio of actual output to standard output for the time worked | $E = \text{Standard hours earned} / \text{Actual hours}$ |
| **Load** | Amount of work assigned to a resource in a period | $L_{w,t} = \sum (S_o + q_o r_o)$ |
| **Load profile** | Display of future capacity requirements based on planned and released orders |  |
| **Bottleneck** | Resource whose capacity is less than or equal to demand placed on it |  |
| **Constraint** | Anything that limits the system from achieving higher performance (TOC) | Physical or policy |
| **Capacity constraint resource (CCR)** | Resource that, if not scheduled carefully, can become a constraint |  |
| **Infinite loading** | Calculating load without regard to capacity limits, then reviewing overloads | Standard MRP/CRP approach |
| **Finite loading** | Assigning work to a resource only up to its available capacity |  |
| **Forward scheduling** | Scheduling from a start date forward to find the earliest completion |  |
| **Backward scheduling** | Scheduling from a due date backward to find the latest start |  |
| **Input/output control** | Technique monitoring work entering and leaving a work center to manage queue and lead time | $Queue_t = Queue_{t-1} + In_t - Out_t$ |
| **Capacity planning** | Determining the resources required to meet the plan, at various levels of detail |  |
| **Capacity cushion** | Reserve capacity above expected demand | Buffer against variability |
| **Overtime, subcontracting, alternate routing** | Common short-term capacity adjustments |  |
| **Load leveling** | Smoothing the load across periods or resources |  |
| **Throughput (TOC)** | Rate at which the system generates money through sales | Distinguished from production output |

**Capacity example**

A work center has 2 machines, 8 hours per shift, 2 shifts per day, 5 days per week, utilization 85%, efficiency 90%.

$$C = (8 \times 2 \times 5) \times 2 \times 0.85 \times 0.90 = 160 \times 0.765 = 122.4 \text{ standard hours per week}$$

**Utilization and queues (single-server approximation)**

$$W_q \approx \left(\frac{\rho}{1-\rho}\right)\left(\frac{c_a^2 + c_s^2}{2}\right) t_s$$

Queue time grows sharply as utilization approaches one.

---

### Execution and Control Terms

| Term | Meaning (paraphrased) | Notes |
| --- | --- | --- |
| **Shop floor control (SFC)** | Function of scheduling, dispatching, and monitoring production orders on the floor | Also production activity control (PAC) |
| **Production activity control (PAC)** | Term for the execution-level activities including order release, dispatching, and data collection |  |
| **Work order (shop order, production order, manufacturing order)** | Authorization to produce a specific quantity of an item, with routing and materials |  |
| **Order release** | Issuing the work order to the shop |  |
| **Dispatching** | Selecting and sequencing available jobs at a work center |  |
| **Dispatch list** | Ranked list of jobs at a work center in priority order |  |
| **Priority rule (sequencing rule)** | Logic for ordering jobs, such as EDD, SPT, critical ratio |  |
| **Earliest due date (EDD)** | Priority rule selecting the job with the earliest due date |  |
| **Shortest processing time (SPT)** | Priority rule selecting the job with the shortest operation time |  |
| **Critical ratio (CR)** | Priority index equal to time remaining until due divided by work time remaining | $CR = \frac{\text{Due date} - \text{Today}}{\text{Remaining lead time}}$ |
| **Slack** | Time remaining until due minus work time remaining |  |
| **Expediting** | Accelerating an order past normal flow |  |
| **Queue** | Waiting line of jobs at a work center |  |
| **Setup (changeover)** | Preparing a machine or process for a different item |  |
| **Run time** | Time to process units after setup |  |
| **Move time / wait time** | Transfer time between operations / time after operation before moving |  |
| **Back-flushing (post-deduct)** | Reducing component inventory automatically when finished units are reported, based on the BOM | Common in repetitive environments |
| **Issue (material issue)** | Transaction moving material from stock to a work order |  |
| **Backorder / shortage list** | List of components missing for open orders |  |
| **Pick list / picking** | Document or process of retrieving materials for orders |  |
| **Cycle time** | Elapsed time to complete one unit or one cycle of an operation | Distinguish from lead time |
| **Throughput time / flow time** | Time from entry into a process to exit | Related to WIP by Little's law |
| **Yield loss / scrap / rework** | Output lost, discarded, or reprocessed |  |
| **Shop calendar** | Calendar showing working days used in scheduling |  |
| **Pegging (execution use)** | Ability to trace a work order to the demand it supports |  |
| **Lot traceability** | Ability to track a batch through supply and use |  |
| **Manufacturing execution system (MES)** | System that tracks and documents transformation of raw materials to finished goods in real time | Between ERP and equipment |

**Little's law**

$$WIP = TH \times CT$$



---

### Lean, Pull, and Theory of Constraints Terms

| Term | Meaning (paraphrased) | Notes |
| --- | --- | --- |
| **Push system** | Production authorized by a schedule computed in advance | MRP archetype |
| **Pull system** | Production authorized by downstream consumption signals | Kanban archetype |
| **Just-in-time (JIT)** | Philosophy of producing and delivering only what is needed, when needed, in the amount needed, with elimination of waste |  |
| **Lean manufacturing** | Approach to eliminating waste and creating flow, developed from the Toyota Production System |  |
| **Kanban** | Signal (card, container, or electronic message) authorizing production or movement |  |
| **Supermarket** | Controlled inventory location holding items for downstream withdrawal |  |
| **CONWIP (constant work-in-process)** | Card-controlled system that limits total WIP across a routing |  |
| **Takt time** | Available production time divided by customer demand; the pace at which product must be completed | $T_{takt} = \frac{\text{Available time}}{\text{Demand}}$ |
| **Heijunka (production leveling)** | Smoothing volume and mix of production over time |  |
| **Single-minute exchange of die (SMED)** | Methodology for reducing setup and changeover time |  |
| **Kaizen** | Continuous incremental improvement |  |
| **Poka-yoke** | Error-proofing device or method |  |
| **Value stream mapping** | Tool to document and analyze material and information flow |  |
| **Muda (waste)** | Any activity that consumes resources without adding value; often classified into seven or eight types | Overproduction, waiting, transport, over-processing, inventory, motion, defects, unused talent |
| **Total productive maintenance (TPM)** | Program to maximize equipment effectiveness through maintenance and operator involvement |  |
| **Overall equipment effectiveness (OEE)** | Measure combining availability, performance, and quality | $OEE = A \times P \times Q$ |
| **Theory of constraints (TOC)** | Management philosophy focusing on identifying and managing constraints to improve system throughput | Goldratt |
| **Drum-buffer-rope (DBR)** | TOC scheduling method: constraint sets the pace (drum), protective time buffer, and release signal (rope) |  |
| **Five focusing steps (TOC)** | Identify, exploit, subordinate, elevate, repeat |  |
| **Demand-driven MRP (DDMRP)** | Method using strategically positioned decoupling buffers and demand-signal replenishment | Net flow position |
| **Net flow position** | On-hand plus on-order minus qualified demand, compared to buffer zones | DDMRP term |
| **Decoupling point** | Point in the supply chain where inventory positioned to decouple forecast-driven from order-driven activity |  |
| **Customer order decoupling point (CODP)** | Point where customer orders penetrate the supply chain | Determines MTS, ATO, MTO, ETO |

**Production strategy terms**

| Term | Definition (paraphrased) |
| --- | --- |
| **Make-to-stock (MTS)** | Product produced to forecast and held as finished goods |
| **Assemble-to-order (ATO)** | Components stocked, final assembly after order |
| **Make-to-order (MTO)** | Production begins after customer order, from raw or purchased materials |
| **Engineer-to-order (ETO)** | Design and production per customer specification after order |
| **Mass customization** | Producing individually tailored products at near-mass-production efficiency |
| **Postponement** | Delaying differentiation or commitment of resources until customer demand is known |

**Kanban sizing**

$$N = \left\lceil \frac{D \cdot L \cdot (1 + \alpha)}{C} \right\rceil$$

where $D$ is demand rate, $L$ is replenishment lead time, $\alpha$ is a safety factor, and $C$ is container capacity.

---

### Order Winner and Strategy Terms

| Term | Meaning (paraphrased) |
| --- | --- |
| **Order winner** | Criterion that differentiates a firm's products or services from competitors' and wins the order |
| **Order qualifier** | Criterion that must be met at a minimum level for a firm to be considered by customers |
| **Competitive priorities** | Dimensions such as cost, quality, delivery, flexibility that a firm emphasizes |
| **Operations strategy** | Pattern of decisions aligning operations capabilities with business strategy |
| **Product-process matrix** | Framework relating product structure (volume and variety) to process type |
| **Value chain / supply chain** | Sequence of processes and partners that convert inputs to customer outputs |
| **Bullwhip effect** | Amplification of order variability as it moves upstream in the supply chain |
| **Postponement / risk pooling** | See above |

---

### Supply Chain and Sourcing Terms

| Term | Meaning (paraphrased) |
| --- | --- |
| **Supply chain management (SCM)** | Design, planning, execution, control, and monitoring of supply chain activities to create net value |
| **Supplier scheduling** | Communicating planned requirements and delivery schedules to suppliers |
| **Blanket purchase order** | Long-term commitment to buy a quantity over a period, with releases against it |
| **Scheduling agreement** | Outline agreement with delivery schedule lines released against it |
| **Advance ship notice (ASN)** | Electronic notice of shipment contents and arrival |
| **Electronic data interchange (EDI)** | Structured electronic exchange of business documents |
| **Collaborative planning, forecasting, and replenishment (CPFR)** | Process in which trading partners jointly plan and forecast |
| **Sourcing** | Selecting suppliers and terms |
| **Make-or-buy decision** | Choice of producing internally or purchasing |
| **Total cost of ownership (TCO)** | All costs associated with acquiring and using an item over its life |
| **Total landed cost** | Purchase price plus transport, duties, insurance, handling, and related costs |
| **Incoterms** | Standard trade terms defining responsibilities and risk transfer between buyers and sellers |
| **Third-party logistics (3PL)** | Outsourced logistics services |
| **Cross-docking** | Transferring inbound goods directly to outbound without storage |
| **Multi-echelon inventory** | Inventory held at multiple stages or locations of the network |
| **Reverse logistics** | Movement of goods from customer back toward the source for return, repair, recycling, or disposal |

---

### Performance and Cost Terms

| Term | Meaning (paraphrased) | Formula |
| --- | --- | --- |
| **Inventory turnover (turns)** | How many times inventory is sold or used in a period | $\text{COGS} / \text{Average inventory}$ |
| **Days of supply** | Number of days inventory would last at current usage | $\text{On-hand} / \text{Daily usage}$ |
| **On-time delivery (OTD)** | Share of orders delivered on or before the promise date |  |
| **On-time in full (OTIF)** | Share of orders delivered on time and complete |  |
| **Fill rate** | Fraction of demand satisfied from stock |  |
| **Service level (cycle)** | Probability of no stockout during a replenishment cycle |  |
| **Schedule adherence** | Extent to which orders are completed as scheduled |  |
| **Plan attainment** | Actual output as a percentage of planned output |  |
| **First-pass yield** | Share of units meeting quality standards without rework |  |
| **Cash-to-cash cycle time** | Time between paying for materials and collecting from customers | $C2C = DIO + DSO - DPO$ |
| **Carrying (holding) cost** | Cost of holding inventory: capital, storage, insurance, taxes, obsolescence, handling | Often expressed as a percentage of unit cost per year |
| **Ordering (setup) cost** | Cost of placing an order or changing over a process |  |
| **Stockout cost** | Cost of not having stock: lost sales, expediting, penalties, goodwill |  |
| **Standard cost** | Predetermined cost per unit used for planning and variance analysis |  |
| **Cost roll-up** | Aggregation of component, labor, and overhead costs through the BOM |  |
| **Variance** | Difference between actual and standard (or plan) |  |
| **Landed cost** | See above |  |
| **Cost of goods sold (COGS)** | Direct costs of producing goods sold in a period |  |
| **SCOR model** | ASCM reference model organizing supply chain processes (plan, source, make, deliver, return, enable) and performance attributes |  |
| **Balanced scorecard** | Performance framework combining financial and non-financial measures |  |

**Holding cost and safety stock**

$$SS = z\,\sigma_d\sqrt{L}, \qquad \text{Annual holding cost of safety stock} = SS \times h$$

where $h$ is annual holding cost per unit.

---

### Terms Frequently Confused

| Pair | Distinction |
| --- | --- |
| **Backlog vs. backorder** | Backlog is all unshipped customer orders; a backorder is specifically past due |
| **On-hand vs. available** | On-hand is physical quantity; available accounts for allocations and sometimes scheduled receipts |
| **Scheduled receipt vs. planned order receipt** | Scheduled receipt is a released, committed order; planned order receipt is an MRP suggestion |
| **Planned order release vs. order release** | Planned release is a suggested date in the plan; order release is the action of authorizing the order |
| **Lead time vs. cycle time** | Lead time spans a process including waiting; cycle time is time for one unit or one cycle of work |
| **Cumulative vs. manufacturing lead time** | Cumulative sums the critical path across levels; manufacturing lead time is for one item excluding lower levels |
| **Safety stock vs. safety lead time** | Extra quantity versus extra time; different buffers against different uncertainties |
| **Capacity vs. load** | Capacity is what a resource can do; load is what is assigned |
| **Utilization vs. efficiency** | Utilization measures time used; efficiency measures output relative to standard for time worked |
| **Rated vs. demonstrated capacity** | Calculated from parameters versus proven by history |
| **Rough-cut vs. detailed capacity planning** | RCCP checks critical resources against the MPS; CRP computes load from orders and routings |
| **MPS vs. production plan** | MPS is by item and week; production plan is aggregate by family, usually monthly |
| **MRP vs. MRP II vs. ERP** | Material logic; broader resource planning method with financial integration; enterprise-wide integrated software |
| **Independent vs. dependent demand** | Determined externally versus derived from parent plans |
| **Forecast vs. customer order** | Estimate versus a firm request |
| **Firm planned order vs. scheduled receipt** | Planner-fixed MRP suggestion versus a released order |
| **Fill rate vs. cycle service level** | Fraction of units filled versus probability of no stockout per cycle |
| **Forward vs. backward scheduling** | Start date driven versus due date driven |
| **Pull vs. push** | Consumption-driven versus schedule-driven release |
| **Throughput (TOC) vs. throughput (rate)** | TOC: rate of generating money through sales; general usage: output per unit time |
| **Decoupling point vs. push-pull boundary** | Terms often used interchangeably to mark where forecast-driven meets order-driven |
| **Yield vs. shrinkage** | Yield is output-to-input ratio for a process; shrinkage is inventory loss |
| **BOM vs. routing** | What is needed (materials) versus how it is made (operations, work centers, times) |

---

### Abbreviations Quick Reference

| Abbreviation | Expansion |
| --- | --- |
| APS | Advanced Planning and Scheduling |
| ASN | Advance Ship Notice |
| ATO | Assemble-to-Order |
| ATP | Available-to-Promise |
| BOM | Bill of Material |
| CLT | Cumulative Lead Time |
| CODP | Customer Order Decoupling Point |
| CONWIP | Constant Work-in-Process |
| COGS | Cost of Goods Sold |
| CPFR | Collaborative Planning, Forecasting, and Replenishment |
| CRP | Capacity Requirements Planning |
| CTP | Capable-to-Promise |
| DBR | Drum-Buffer-Rope |
| DDMRP | Demand-Driven Material Requirements Planning |
| DRP | Distribution Requirements Planning |
| DTF | Demand Time Fence |
| ECO | Engineering Change Order |
| EDD | Earliest Due Date |
| EDI | Electronic Data Interchange |
| EOQ | Economic Order Quantity |
| ERP | Enterprise Resource Planning |
| ETO | Engineer-to-Order |
| FAS | Final Assembly Schedule |
| FOQ | Fixed Order Quantity |
| FPO | Firm Planned Order |
| GR | Gross Requirements |
| IRA | Inventory Record Accuracy |
| L4L | Lot-for-Lot |
| LLC | Low-Level Code |
| MAD | Mean Absolute Deviation |
| MAPE | Mean Absolute Percentage Error |
| MES | Manufacturing Execution System |
| MPC | Manufacturing Planning and Control |
| MPS | Master Production Schedule |
| MRO | Maintenance, Repair, and Operating supplies |
| MRP | Material Requirements Planning |
| MRP II | Manufacturing Resource Planning |
| MTO | Make-to-Order |
| MTS | Make-to-Stock |
| NR | Net Requirements |
| OEE | Overall Equipment Effectiveness |
| OTD | On-Time Delivery |
| OTIF | On-Time In Full |
| PAC | Production Activity Control |
| POH | Projected On-Hand |
| POQ | Period Order Quantity |
| POR | Planned Order Release |
| PPB | Part Period Balancing |
| PTF | Planning Time Fence |
| RCCP | Rough-Cut Capacity Planning |
| ROP | Reorder Point |
| S&OP | Sales and Operations Planning |
| SCM | Supply Chain Management |
| SCOR | Supply Chain Operations Reference |
| SFC | Shop Floor Control |
| SMED | Single-Minute Exchange of Die |
| SPT | Shortest Processing Time |
| SR | Scheduled Receipts |
| SS | Safety Stock |
| TCO | Total Cost of Ownership |
| TOC | Theory of Constraints |
| TPM | Total Productive Maintenance |
| TPOP | Time-Phased Order Point |
| VMI | Vendor-Managed Inventory |
| WIP | Work-in-Process |

---

### Mapping Dictionary Terms to ERP Fields

ERP vendors label the same concepts differently. The following table shows typical correspondences; exact names differ by product and version, so verify against your system's documentation.

| Dictionary Concept | Typical ERP Label or Location (varies by vendor) |
| --- | --- |
| Item / part | Material master, item master |
| Lead time (purchased) | Planned delivery time, vendor lead time |
| Lead time (manufactured) | In-house production time, planned lead time, routing-derived lead time |
| Lot-sizing rule | Lot-size procedure, order policy |
| Safety stock | Safety stock field, safety stock level |
| Safety lead time | Safety time, scheduling margin |
| Planning time fence | Planning time fence, firming period |
| Demand time fence | Demand time fence, frozen period |
| Firm planned order | Firmed planned order, fixed planned order |
| Planned order | Planned order, requisition suggestion |
| Scheduled receipt | Production order, purchase order, open order |
| Low-level code | MRP level, planning level |
| Yield / scrap factor | Assembly scrap %, component scrap %, operation scrap % |
| Phantom | Phantom assembly, special procurement key, blow-through |
| Routing | Routing, task list, process route |
| Work center | Work center, resource, machine group |
| Dispatch list | Operation dispatch list, work queue |
| Back-flush | Backflush, automatic goods issue on confirmation |
| Kanban | Kanban control cycle, pull list, replenishment cycle |
| Planning BOM | Planning material, planning bill |
| Available-to-promise | ATP check, availability check |
| MPS item | MPS item flag, master planning item |
| Planning strategy | Planning strategy, make-to-stock or make-to-order strategy |
| Action message | Exception message, MRP alert, planning exception |
| Net change vs. regenerative | Net-change planning, total planning |

---

### Worked Example: Reading a Plan Using the Terminology

**Situation**: A planner reviews the following record for component C and interprets each element using the dictionary terms.

| Item C: LT = 2 weeks, lot-sizing = FOQ 100, SS = 20, on-hand = 60 | Wk 1 | Wk 2 | Wk 3 | Wk 4 | Wk 5 | Wk 6 |
| --- | --- | --- | --- | --- | --- | --- |
| Gross requirements | 0 | 30 | 0 | 90 | 0 | 50 |
| Scheduled receipts | 0 | 0 | 100 | 0 | 0 | 0 |
| Projected on-hand (end of period) | 60 | 30 | 130 | 40 | 40 | 90 |
| Net requirements | 0 | 0 | 0 | 0 | 0 | 30 |
| Planned order receipts | 0 | 0 | 0 | 0 | 0 | 100 |
| Planned order releases | 0 | 0 | 0 | 100 | 0 | 0 |

**Reading the record**

- **Gross requirements** total 170 over the horizon. They may include **dependent demand** from parents' planned releases and **independent demand** such as service parts.
- **Scheduled receipt** of 100 in week 3 is an **open order** already released; MRP treats it as committed supply and issues **action messages** only if the date should change.
- **Projected on-hand** in week 2: $60 + 0 + 0 - 30 = 30$, above the **safety stock** of 20. In week 3: $30 + 100 - 0 = 130$. In week 4: $130 - 90 = 40$. In week 6, before any planned receipt: $40 - 50 = -10$, below safety stock.
- **Net requirement** in week 6: $\max(0,\ 50 + 20 - 40 - 0) = 30$.
- **Lot sizing** by **fixed order quantity** of 100 gives a **planned order receipt** of 100 in week 6, so projected on-hand becomes $40 + 100 - 50 = 90$.
- **Lead-time offsetting** by 2 weeks places the **planned order release** in week 4.
- The planner may convert the planned order to a **firm planned order** to protect it from automatic rescheduling, or **release** it, at which point it becomes a **scheduled receipt** and component allocations are created.

The numbers are illustrative and use conventions from this chapter (release period equals receipt period minus lead time).

**Pegging**

Full pegging of the week 4 requirement of 90 would trace it upward to the specific parent planned order (and ultimately to the customer order or forecast that created it), distinguishing dependent demand from independent demand on the same item.

---

### Tips for Using the Dictionary in Study and Practice

| Tip | Explanation |
| --- | --- |
| Learn terms in families | Group by demand, inventory, planning, MRP record, BOM, capacity, execution, lean, performance |
| Tie each term to a formula or a system field | Terms with formulas (ATP, safety stock, CR) are easiest to test and apply |
| Note multiple senses | Where the dictionary lists several definitions, identify which applies in context |
| Distinguish plan from commitment | Planned order versus scheduled receipt, firm planned order versus released order |
| Check the current edition | Definitions are revised; certification exam content follows the version referenced by ASCM |
| Map to your ERP | Build a local glossary linking dictionary terms to system fields and transaction codes |
| Use precise language in cross-functional settings | Ambiguity about backlog, available inventory, or lead time causes real planning errors |

---

**Conclusion**

The ASCM Supply Chain Dictionary provides the shared vocabulary of manufacturing planning and control. Its terms cluster into families (demand, inventory, planning and scheduling, MRP record fields, product structure, capacity, execution, lean and constraint-based methods, and performance measures) that mirror the structure of the MPC system itself. Precision matters because each term corresponds to a calculation, a parameter, or a transaction in MRP and ERP systems, and because many pairs of terms (backlog and backorder, scheduled receipt and planned order, on-hand and available, lead time and cycle time, utilization and efficiency) are routinely confused. Mastering the definitions, the formulas attached to them, and the mapping to ERP fields gives a foundation for the topics that follow: MRP logic, master scheduling, capacity planning, and execution.

---

**Related Topics**

- Dependent versus independent demand and forecast terminology
- MRP record structure and lot-sizing rules
- Bill of material types, product structure, and low-level coding
- Time fences, action messages, and firm planned orders
- Capacity terminology and RCCP versus CRP
- Shop floor control terms and dispatching rules
- Lean, kanban, and Theory of Constraints vocabulary
- Inventory classification (ABC, XYZ) and inventory record accuracy
- Performance metrics: OTIF, fill rate, turns, cash-to-cash cycle
- SCOR model terminology and supply chain performance attributes
- ERP field mapping and master data terminology
- ASCM certification body of knowledge (CPIM, CSCP, CLTD)