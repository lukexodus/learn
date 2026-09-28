## Historical Evolution from Inventory Control to MRP, MRP II, and ERP


### Introduction

The systems that plan and control manufacturing today are the product of roughly a century of incremental invention. Each generation solved a problem that the previous generation exposed:

1. **Statistical inventory control** (reorder point, EOQ) managed stock item by item but could not handle **dependent demand**.
2. **Material Requirements Planning (MRP)** in the 1960s and 1970s computed **what to order and when** by exploding the master schedule through the bill of material.
3. **Closed-loop MRP** added **capacity planning and execution feedback** so that plans could be made feasible.
4. **Manufacturing Resource Planning (MRP II)** in the 1980s extended the logic to **all manufacturing resources and to the financial plan**, with a single set of numbers.
5. **Enterprise Resource Planning (ERP)** in the 1990s integrated **the whole enterprise** (finance, HR, sales, procurement, quality, maintenance) on one database, then progressively extended across the supply chain and onto cloud platforms.

Each step is best understood as **widening the scope of integration** (from item, to material, to resources, to money, to the enterprise, to the network of partners) while **shortening the feedback loop** between plan and reality.

**Key Points**

- The conceptual break came with the recognition that **component demand is derived, not forecast** (Orlicky, 1960s to 1975).
- MRP is **logic**; MRP II is a **method for planning all resources**, including financial; ERP is a **software architecture and business scope**.
- Enabling technology mattered as much as ideas: batch mainframes, then online transactions and relational databases, then client-server, then web and cloud.
- Dates below are approximate and attributions simplified. Several developments occurred in parallel at multiple firms, and secondary sources differ on exact years and credit.

---

### Timeline Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Evolution from Inventory Control to ERP (svg_diagram)</title>
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Evolution from Inventory Control to ERP (svg_diagram)</text>
<line x1="40" y1="260" x2="860" y2="260" stroke="#333" stroke-width="2" marker-end="url(#tl)" />
<line x1="90" y1="250" x2="90" y2="270" stroke="#333" />
<text x="90" y="290" text-anchor="middle" font-size="11">1910s-50s</text>
<rect x="35" y="90" width="110" height="130" rx="6" fill="#f2f2f2" stroke="#999" />
<text x="90" y="112" text-anchor="middle" font-weight="bold">Inventory</text>
<text x="90" y="128" text-anchor="middle" font-weight="bold">Control</text>
<text x="90" y="150" text-anchor="middle" font-size="11">EOQ, reorder</text>
<text x="90" y="165" text-anchor="middle" font-size="11">point, ledger</text>
<text x="90" y="180" text-anchor="middle" font-size="11">cards, Kardex</text>
<line x1="90" y1="220" x2="90" y2="250" stroke="#999" />
<line x1="250" y1="250" x2="250" y2="270" stroke="#333" />
<text x="250" y="290" text-anchor="middle" font-size="11">1960s-70s</text>
<rect x="195" y="300" width="110" height="130" rx="6" fill="#dbe8f7" stroke="#4a78b5" />
<text x="250" y="322" text-anchor="middle" font-weight="bold">MRP</text>
<text x="250" y="342" text-anchor="middle" font-size="11">BOM explosion,</text>
<text x="250" y="357" text-anchor="middle" font-size="11">netting, lead-time</text>
<text x="250" y="372" text-anchor="middle" font-size="11">offsetting,</text>
<text x="250" y="387" text-anchor="middle" font-size="11">batch mainframe</text>
<line x1="250" y1="270" x2="250" y2="300" stroke="#999" />
<line x1="410" y1="250" x2="410" y2="270" stroke="#333" />
<text x="410" y="290" text-anchor="middle" font-size="11">late 1970s</text>
<rect x="355" y="90" width="110" height="130" rx="6" fill="#e2f0e2" stroke="#4f9a4f" />
<text x="410" y="112" text-anchor="middle" font-weight="bold">Closed-loop</text>
<text x="410" y="128" text-anchor="middle" font-weight="bold">MRP</text>
<text x="410" y="150" text-anchor="middle" font-size="11">MPS, CRP,</text>
<text x="410" y="165" text-anchor="middle" font-size="11">shop floor and</text>
<text x="410" y="180" text-anchor="middle" font-size="11">purchasing</text>
<text x="410" y="195" text-anchor="middle" font-size="11">feedback</text>
<line x1="410" y1="220" x2="410" y2="250" stroke="#999" />
<line x1="570" y1="250" x2="570" y2="270" stroke="#333" />
<text x="570" y="290" text-anchor="middle" font-size="11">1980s</text>
<rect x="515" y="300" width="110" height="130" rx="6" fill="#fbecd9" stroke="#c98a3d" />
<text x="570" y="322" text-anchor="middle" font-weight="bold">MRP II</text>
<text x="570" y="342" text-anchor="middle" font-size="11">S&amp;OP, finance,</text>
<text x="570" y="357" text-anchor="middle" font-size="11">simulation,</text>
<text x="570" y="372" text-anchor="middle" font-size="11">one set of</text>
<text x="570" y="387" text-anchor="middle" font-size="11">numbers</text>
<line x1="570" y1="270" x2="570" y2="300" stroke="#999" />
<line x1="730" y1="250" x2="730" y2="270" stroke="#333" />
<text x="730" y="290" text-anchor="middle" font-size="11">1990s</text>
<rect x="675" y="90" width="110" height="130" rx="6" fill="#f3e3f3" stroke="#9a4f9a" />
<text x="730" y="112" text-anchor="middle" font-weight="bold">ERP</text>
<text x="730" y="132" text-anchor="middle" font-size="11">Enterprise-wide,</text>
<text x="730" y="147" text-anchor="middle" font-size="11">single database,</text>
<text x="730" y="162" text-anchor="middle" font-size="11">client-server,</text>
<text x="730" y="177" text-anchor="middle" font-size="11">HR, finance,</text>
<text x="730" y="192" text-anchor="middle" font-size="11">sales, quality</text>
<line x1="730" y1="220" x2="730" y2="250" stroke="#999" />
<line x1="850" y1="250" x2="850" y2="270" stroke="#333" />
<text x="820" y="290" text-anchor="middle" font-size="11">2000s onward</text>
<rect x="790" y="300" width="100" height="130" rx="6" fill="#e6f4f7" stroke="#3f8aa0" />
<text x="840" y="322" text-anchor="middle" font-weight="bold">ERP II /</text>
<text x="840" y="338" text-anchor="middle" font-weight="bold">Cloud</text>
<text x="840" y="358" text-anchor="middle" font-size="11">SCM, CRM,</text>
<text x="840" y="373" text-anchor="middle" font-size="11">APS, web, SaaS,</text>
<text x="840" y="388" text-anchor="middle" font-size="11">analytics, IoT</text>
<line x1="850" y1="270" x2="840" y2="300" stroke="#999" />

<text x="450" y="470" text-anchor="middle" font-size="12">Widening scope of integration: item, material, resources, money, enterprise, partners</text>

<text x="450" y="490" text-anchor="middle" font-size="12">Dates are approximate; developments overlapped across firms and regions</text>

</svg>

| Era | Approximate Period | Dominant Concept | Primary Question Answered | Typical Technology |
| --- | --- | --- | --- | --- |
| Scientific management and early inventory control | 1900s to 1950s | Records, EOQ, reorder point | How much to order, and when stock is low? | Paper ledgers, Kardex, punched cards |
| Computerized inventory control | 1950s to early 1960s | Automated stock records and statistical ordering | Can we track and reorder faster? | Early mainframes, batch processing, tape |
| MRP | Mid 1960s to 1970s | BOM explosion, netting, offsetting | What components do we need, and when? | Mainframe batch, flat and hierarchical files |
| Closed-loop MRP | Late 1970s | Feasibility and feedback | Can the plan actually be executed? | Online entry, terminals, early databases |
| MRP II | 1980s | Integrated resource and financial planning | What resources and money does the plan need? | Minicomputers, relational databases begin |
| ERP | 1990s | Enterprise-wide integration | Can one system serve the whole business? | Client-server, relational DBMS |
| Extended ERP, ERP II, cloud | 2000s to present | Collaboration, analytics, delivery model | How do we coordinate beyond the firm and adapt quickly? | Web, SOA, SaaS, in-memory databases, IoT, AI |

---

### Stage 1: Inventory Control Before MRP

#### Intellectual foundations

| Development | Approximate Date | Contribution |
| --- | --- | --- |
| Scientific management (Taylor and contemporaries) | 1900s to 1910s | Systematic study of work, standards, and production control; early production planning offices |
| Gantt charts | 1910s | Visual scheduling of jobs against time |
| Economic lot size (F. W. Harris) | 1913 | The square-root formula balancing setup and holding cost |
| Statistical quality and inventory ideas | 1920s to 1930s | Application of probability to stock and quality decisions |
| Operations research | 1940s to 1950s | Formal inventory theory, queueing, linear programming |
| R. H. Wilson's analysis | 1934 | Popularized the EOQ formula and reorder-point application; the model is often called the Wilson lot size |

$$Q^{*} = \sqrt{\frac{2DS}{h}}$$

#### Practice

- **Stock record cards** (Kardex-type systems) tracked on-hand and on-order quantities by item.
- **Reorder point** rules triggered replenishment: order $Q$ when stock reached $s = \bar{d}L + SS$.
- **Two-bin systems** provided visual triggers for low-value items.
- **Expediting** and manual "shortage lists" compensated for what the statistical rules missed.
- Production control was largely **manual and reactive**: planners used their experience, wall boards, and telephone calls.

#### The core weakness exposed

Statistical inventory control was designed for **independent demand**. Manufacturers applied it to **components**, where it produced the symptoms later described by Orlicky:

| Symptom | Cause |
| --- | --- |
| Shortages of some parts and excess of others for the same assembly | Items planned independently; no coordination through the product structure |
| High inventory with poor service | Safety stocks at every level, based on averages, ignoring known schedules |
| Reactive expediting | Orders triggered after stock fell, rather than lead time before need |
| Poor response to schedule changes | No link between the end-item schedule and component orders |

Component demand is **lumpy and time-phased** because parent items are made in lots. A reorder-point rule that assumes smooth consumption is therefore structurally wrong for these items (see the earlier topics on dependent demand and reorder point limitations).

**Key Points**

- The tools were sound for their intended domain. The error was **applying independent-demand tools to dependent-demand items**.
- The insight that demand could be **calculated** rather than **forecast** was the conceptual precondition for MRP.

---

### Stage 2: The Emergence of MRP (1960s to Early 1970s)

#### Enabling conditions

| Condition | Effect |
| --- | --- |
| Commercial computers (IBM System/360 announced 1964) | Made large-scale batch calculation affordable for large manufacturers |
| Growth of product variety and complexity | Manual planning could not keep pace with multilevel structures |
| Accurate product structure data available in engineering | BOMs could be maintained as data files |
| Post-war competitive pressure on inventory investment | Management interest in reducing working capital |

#### Key contributors and milestones

The following attributions are widely cited; sources differ in detail, so treat the dates as approximate.

| Contributor | Contribution |
| --- | --- |
| **Joseph Orlicky** (IBM, later consultant) | Early 1960s work on an MRP-type system at J. I. Case (tractors and farm equipment) with IBM colleagues, and the 1975 book *Material Requirements Planning*, which articulated the logic and the independent-versus-dependent-demand argument |
| **Oliver Wight** | Promoted MRP and later MRP II through consulting, writing, and education; associated with the "closed loop" and "MRP II" terminology |
| **George Plossl** | Co-author with Wight of early production and inventory control texts; associated with the educational spread of MRP concepts |
| **APICS (American Production and Inventory Control Society), founded 1957** | Professional society that ran the "MRP Crusade" in the 1970s, training tens of thousands of practitioners |
| **IBM and other vendors** | Software such as IBM's Production Information and Control System (PICS), and later Communications Oriented Production Information and Control System (COPICS) as a conceptual framework |
| **Early adopters** | Manufacturers of discrete, assembled products (machinery, vehicles, electrical equipment) |

**The "MRP Crusade"** (approximately 1972 onward) refers to the APICS campaign to educate the industry about MRP. Adoption grew from a handful of installations in the early 1970s to many hundreds by the mid-1970s, and to widespread use in the following decade. Exact installation counts vary by source.

#### Core logic introduced

MRP takes three inputs and produces planned orders:

```mermaid
flowchart LR
    MPS[Master Production Schedule] --> MRP[MRP logic]
    BOM[Bill of Material] --> MRP
    INV[Inventory status: on-hand, on-order] --> MRP
    MRP --> PO[Planned order releases]
    MRP --> AM[Action messages: expedite, reschedule, cancel]
    MRP --> PS[Pegging and requirements reports]
```

**Fundamental computations**

1. **BOM explosion**: Convert end-item requirements into component requirements using quantity-per.
2. **Netting (gross to net)**:

$$NR_t = \max\left(0,\; GR_t + SS - POH_{t-1} - SR_t\right)$$

3. **Lot sizing**: Group net requirements into order quantities.
4. **Lead-time offsetting**:

$$\text{Release}_t = \text{Receipt}_{t+LT}$$

5. **Low-level coding**: Process each item only after all its parents have been planned, so that requirements are consolidated once per item. The low-level code (LLC) of an item is the deepest level at which it appears in any product structure.

**Worked micro-example**

End item E needs 100 in week 5 (assembly lead time 1 week). Component C is used 2 per E, lead time 2 weeks, on-hand 30, lot-for-lot.

| Item | Week 1 | Week 2 | Week 3 | Week 4 | Week 5 |
| --- | --- | --- | --- | --- | --- |
| E: gross requirement |  |  |  |  | 100 |
| E: planned order release |  |  |  | 100 |  |
| C: gross requirement |  |  |  | 200 |  |
| C: projected on-hand (start 30) | 30 | 30 | 30 | 0 | 0 |
| C: net requirement |  |  |  | 170 |  |
| C: planned order release |  |  | 170 |  |  |

Wait: with a 2-week lead time, a net requirement in week 4 requires a release in week 2. The corrected release row is:

| Item | Week 1 | Week 2 | Week 3 | Week 4 | Week 5 |
| --- | --- | --- | --- | --- | --- |
| C: planned order release |  | 170 |  |  |  |

Orders are released exactly one lead time before the need, which a reorder-point rule cannot do.

#### Characteristics of first-generation MRP

| Characteristic | Description |
| --- | --- |
| Processing | Batch, typically weekly regeneration of all plans |
| Time buckets | Weekly (sometimes monthly) |
| Data | Item master, BOM, inventory and open-order files |
| Outputs | Planned orders, action notices, printed reports |
| Capacity | **Not considered** (infinite-capacity assumption) |
| Feedback | Manual; limited transaction capture |
| Scope | Materials only |

#### Problems encountered

| Problem | Explanation |
| --- | --- |
| Unrealistic master schedules | MPS loaded beyond capacity, producing plans no one could execute |
| Data inaccuracy | Errors in BOMs, inventory records, and lead times produced errors in planned orders (data integrity became a central discipline) |
| Nervousness | Small MPS changes cascaded into large reschedules |
| Planned lead time inflation | Planners lengthened lead times to compensate for lateness, creating more WIP and further lateness |
| Lack of user credibility | Shop floor and buyers ignored the system's dates ("MRP says, we do what we want") |
| Batch latency | Weekly regeneration meant plans were stale between runs |

These problems drove the next stage: not abandoning MRP, but **closing the loop**.

---

### Stage 3: Closed-Loop MRP (Late 1970s)

**Closed-loop MRP** adds planning and control functions that make the plan **valid** and keep it valid as execution proceeds.

```mermaid
flowchart TD
    BP[Business plan / production plan] --> MPS[Master production scheduling]
    MPS --> RCCP[Rough-cut capacity planning]
    RCCP -->|not feasible| MPS
    RCCP -->|feasible| MRP[Material requirements planning]
    MRP --> CRP[Capacity requirements planning]
    CRP -->|not feasible| MPS
    CRP -->|feasible| REL[Release orders]
    REL --> SFC[Shop floor control]
    REL --> PUR[Purchasing and supplier scheduling]
    SFC -->|status, completions, delays| MRP
    PUR -->|receipts, delays| MRP
    SFC -->|performance feedback| MPS
```

#### Added capabilities

| Function | Purpose |
| --- | --- |
| **Sales and operations planning / production planning** | Set aggregate output consistent with business goals |
| **Master production scheduling (MPS)** | Formal statement of what will be built and when; time fences for stability |
| **Rough-cut capacity planning (RCCP)** | Test the MPS against critical resources before releasing it to MRP |
| **Capacity requirements planning (CRP)** | Convert planned and open orders into work-center hours using routings |
| **Shop floor control and dispatching** | Release, sequence, and track orders; input/output control |
| **Purchasing and supplier scheduling** | Convert planned purchase orders into firm orders and supplier schedules |
| **Feedback loops** | Execution status returns to planning, triggering replanning |

**Capacity calculation**

$$L_{w,t} = \sum_{o \in O_{w,t}} \left( S_o + q_o \cdot r_o \right)$$

where $L_{w,t}$ is the load on work center $w$ in period $t$, $S_o$ is setup time, $q_o$ is order quantity, and $r_o$ is run time per unit. Load is compared with rated capacity:

$$C_w = H \cdot N \cdot U \cdot E$$

**Cultural and procedural elements**

- **Data integrity targets** (commonly cited rules of thumb: BOM about 98% or better, inventory records about 95% or better, routings about 95% or better; these are not universal standards).
- **Cycle counting** replacing annual physical inventories to maintain record accuracy.
- **Formal planning meetings** and disciplined use of time fences.
- **Education and top-management ownership**, promoted heavily by Wight and APICS.

**Key Points**

- The defining feature was **feasibility checking with feedback**, turning MRP from a materials calculator into a planning and control system.
- Capacity planning in this generation is still **infinite-loading followed by review**; finite scheduling came later and remains a feature of APS rather than standard MRP.

---

### Stage 4: MRP II, Manufacturing Resource Planning (1980s)

#### Definition and motivation

Oliver Wight and colleagues introduced the term **MRP II** (Manufacturing Resource Planning) around 1980 to distinguish the expanded method from MRP (material requirements planning). It is often described, in the Wight formulation, as a method for the effective planning of **all resources of a manufacturing company**, with operational planning in units and financial planning in dollars, and a simulation capability to answer "what if" questions.

The name was chosen so that "MRP" would keep its meaning (material requirements planning) while "MRP II" represented the broader method. The acronym is written with a Roman numeral "II" to signal a second generation, not a second-order system.

#### What MRP II added

| Extension | Description |
| --- | --- |
| **Integrated financial planning** | Production plan translated into currency; a single set of numbers used by operations, sales, and finance |
| **Sales and operations planning as a formal process** | Monthly cross-functional review; demand and supply reconciled at the family level |
| **Demand management** | Forecasting, order entry, order promising (available-to-promise) |
| **Distribution requirements planning (DRP)** | Time-phased replenishment logic across warehouses and distribution centers |
| **Simulation / what-if capability** | Test the effect of demand or supply changes before committing |
| **Cost accounting integration** | Standard costs, cost roll-up, WIP valuation, variance reporting driven by shop transactions |
| **Tooling, maintenance, and quality links** | Extended resource planning beyond materials and labor |
| **Performance measurement** | Metrics for schedule adherence, inventory accuracy, on-time delivery |
| **Online, transaction-oriented processing** | Terminals and interactive updates replacing batch-only operation, moving toward net-change processing |

**MRP II planning hierarchy**

| Level | Element |
| --- | --- |
| Strategic | Business plan |
| Tactical | Sales and operations planning; master production scheduling; rough-cut capacity planning |
| Operational | MRP; capacity requirements planning; purchasing; shop floor control |

This is the same hierarchy described in the planning hierarchy topic. MRP II is the historical origin of the standard MPC framework taught in operations management.

#### Technology of the period

| Technology | Effect on MRP II |
| --- | --- |
| Minicomputers and later PC-class servers | Made MRP II affordable for mid-sized manufacturers |
| Relational databases (commercially available from the early 1980s) | Better data integrity and query flexibility than earlier file structures |
| Interactive terminals | Real-time transaction entry and inquiry |
| Vendor packages | Software firms (for example, Manufacturing Systems vendors of the era) sold configurable MRP II packages; market leaders and names changed considerably over the decade |

#### Related movements running in parallel

| Movement | Relationship to MRP II |
| --- | --- |
| **Just-in-Time / Toyota Production System** | Introduced pull, kanban, setup reduction, and waste elimination; initially presented as an alternative to MRP, later combined with it (MRP for planning, pull for execution) |
| **Theory of Constraints (Goldratt)** | Optimized Production Technology and Drum-Buffer-Rope emphasized bottleneck scheduling; criticized MRP's infinite-capacity assumption |
| **Total Quality Management** | Emphasis on quality and process control that supported data accuracy and stable lead times |
| **Computer-Integrated Manufacturing (CIM)** | Aimed to integrate design, planning, and shop-floor automation |
| **Advanced Planning and Scheduling (early forms)** | Finite-capacity scheduling and optimization outside the MRP core |

**Debate: MRP versus JIT**

Through the 1980s, practitioners debated whether MRP-style push planning or JIT pull execution was superior. The mature view (see the push versus pull topic) treats them as complementary: MRP II for visibility, capacity, and supplier planning across a complex structure, and pull for execution in repetitive flow. [Inference: the exact mix chosen in practice depends on product, volume, and variability.]

#### Limitations that led toward ERP

| Limitation | Explanation |
| --- | --- |
| **Manufacturing focus** | Sales, HR, procurement, quality, and finance were separate systems with separate data |
| **Fragmented systems ("islands of automation")** | Departments held their own databases; reconciliation was manual |
| **Duplicated and inconsistent data** | The same customer, item, or supplier existed in several systems with different values |
| **Weak support for multi-site and multi-currency operations** | Global firms needed consolidated planning and reporting |
| **Limited integration with distribution, project, service, and process industries** | Different industries needed different logic within the same system |
| **Cost and rigidity of custom integration** | Bridges between systems were expensive and brittle |
| **Technology transition** | Client-server architecture and open systems created an opportunity to rebuild on a shared database |

---

### Stage 5: ERP, Enterprise Resource Planning (1990s)

#### Definition

The term **ERP** was coined by the Gartner Group in the early 1990s (commonly dated to around 1990) to describe the next generation of integrated business software that extended MRP II beyond manufacturing to the whole enterprise. An ERP system is characterized by a **single integrated database** supporting **multiple business functions** through **modules** that share master data and transactions in near real time.

#### Architecture and characteristics

| Characteristic | Description |
| --- | --- |
| **Single, shared database** | One version of item, customer, supplier, and financial data |
| **Modular design** | Finance, controlling, materials management, production, sales and distribution, quality, plant maintenance, human resources, project systems |
| **Real-time or near-real-time transactions** | A shop-floor completion updates inventory, cost, and financial ledgers together |
| **Integrated processes** | Order-to-cash, procure-to-pay, plan-to-produce, record-to-report flow across modules |
| **Client-server architecture** | Presentation, application, and database tiers on separate servers, replacing mainframe monoliths |
| **Configurability** | Parameter-driven customization ("tables") rather than source-code modification |
| **Multi-plant, multi-company, multi-currency, multi-language** | Suited to global firms |
| **Best-practice process templates** | Vendor-supplied reference processes that organizations adopt or adapt |

```mermaid
flowchart TD
    DB[(Integrated enterprise database)]
    FI[Finance and controlling] --- DB
    MM[Materials management and procurement] --- DB
    PP[Production planning: S&OP, MPS, MRP, CRP, SFC] --- DB
    SD[Sales and distribution] --- DB
    QM[Quality management] --- DB
    PM[Plant maintenance] --- DB
    HR[Human resources] --- DB
    PS[Project systems] --- DB
    SD -->|orders and forecasts| PP
    PP -->|requisitions| MM
    MM -->|receipts| FI
    PP -->|WIP and cost postings| FI
    SD -->|billing| FI
    QM -->|inspection results| MM
```

**MRP II versus ERP**

| Dimension | MRP II | ERP |
| --- | --- | --- |
| Primary scope | Manufacturing resources and related financials | Entire enterprise |
| Typical functions | Planning, shop control, purchasing, costing | Plus finance, HR, sales, service, quality, maintenance, projects |
| Data architecture | Often separate files or modules with interfaces | Single integrated database |
| Technology | Mainframe or minicomputer, batch and online | Client-server, relational database, later web |
| Industry coverage | Mainly discrete manufacturing | Discrete, process, retail, services, public sector (via industry solutions) |
| Process orientation | Functional (planning, control) | Cross-functional business processes |
| Implementation focus | Manufacturing organization | Enterprise-wide change management |
| Relationship | Included as the production planning core | Contains MRP II logic as one module set |

Note: ERP does not replace MRP logic. The MRP calculation described earlier still runs inside the production planning module.

#### Drivers of ERP adoption

| Driver | Explanation |
| --- | --- |
| Integration of fragmented legacy systems | Reduce duplicate data and reconciliation effort |
| Global consolidation and reporting | Multi-currency, multi-site accounting and planning |
| Y2K remediation (late 1990s) | Many organizations replaced date-limited legacy systems rather than repair them (widely cited as a major accelerator; the magnitude of the effect is debated) |
| Business process reengineering (Hammer and Champy, early 1990s) | Emphasis on cross-functional process redesign matched ERP's process-integrated design |
| Client-server and open systems | Lower-cost hardware and standard databases |
| Vendor ecosystems | Packaged software vendors, systems integrators, and consultancies |

#### Key vendors and developments (illustrative, not exhaustive)

| Vendor or Product Family | Notes |
| --- | --- |
| **SAP** (R/2 for mainframe, launched late 1970s; R/3 for client-server, 1992) | German vendor whose R/3 became the archetype of 1990s ERP |
| **Oracle** | Extended from database into applications (Oracle Applications, later E-Business Suite) |
| **PeopleSoft** | Strong in human resources and financials; acquired by Oracle in 2005 |
| **Baan** | Dutch ERP vendor, prominent in manufacturing in the 1990s; later absorbed by other companies |
| **J.D. Edwards** | Mid-market ERP; acquired by PeopleSoft (2003), which was then acquired by Oracle |
| **Infor, Epicor, QAD, Microsoft Dynamics and others** | Mid-market and industry-focused products with varied ownership histories |

Vendor histories, acquisitions, and product names have changed many times; verify current details with vendor sources.

#### Implementation experience

| Theme | Observation |
| --- | --- |
| Scale and cost | Large programs took years and substantial budgets; overruns were common |
| Business process change | Organizations had to adapt processes to the software or customize it, each with cost and risk |
| Critical success factors | Top-management commitment, clear scope, data cleansing and migration, user training, change management, realistic project governance |
| Failure modes | Underestimating data quality, over-customization, weak change management, unclear ownership, integrating too many changes at once |
| Benefits | Better information consistency, reduced reconciliation, standardized processes; realized financial benefits varied considerably across firms |

Published failure rates and benefit claims vary widely across studies and definitions; they should be read with caution. [Unverified: specific failure percentages often quoted in trade literature.]

---

### Stage 6: Extended ERP, ERP II, and Supply Chain Integration (Late 1990s to 2000s)

#### Motivations

By the late 1990s, ERP had integrated the enterprise but often left it **inward-looking**. Competitive pressure moved toward coordination across supply chains and closer customer relationships.

| Extension | Purpose |
| --- | --- |
| **Supply Chain Management (SCM) and Advanced Planning and Scheduling (APS)** | Finite-capacity scheduling, network optimization, multi-echelon planning, demand planning (vendors such as i2, Manugistics, and later SAP APO, Oracle, and others) |
| **Customer Relationship Management (CRM)** | Sales force automation, marketing, and service integrated with order data |
| **Supplier Relationship Management (SRM) and e-procurement** | Sourcing, contract management, supplier collaboration |
| **Product Lifecycle Management (PLM)** | Engineering data, BOM management, and change control linked to production |
| **Manufacturing Execution Systems (MES)** | Shop-floor execution and data collection between ERP and equipment control |
| **Business intelligence and data warehousing** | Analytical reporting across ERP and other data sources |
| **E-business and web portals** | Customer and supplier self-service through the internet |

**ERP II**

Gartner introduced the term **ERP II** around 2000 to describe the shift from enterprise-inward-focused ERP to **collaborative commerce** with extended partners. In ERP II, the system's scope expands beyond the enterprise boundary, and functions such as CRM, SCM, and e-business are treated as part of an extended architecture. The term was used widely in analysis but did not displace "ERP" in general usage.

#### Architectural evolution

| Era | Architecture |
| --- | --- |
| Mainframe monolith | Single-tier, batch-oriented applications and hierarchical or network databases |
| Client-server ERP | Presentation, application, and database tiers; proprietary application servers |
| Web-enabled ERP | Browser-based access; portals for employees, customers, and suppliers |
| Service-oriented architecture (SOA) | Business functions exposed as services; integration middleware and standards (for example, web services) |
| Cloud and SaaS ERP | Vendor-hosted, subscription-based, multi-tenant or single-tenant deployments |
| In-memory and columnar databases | Fast analytics and planning directly on transactional data (for example, SAP HANA introduced around 2010) |

#### Advanced planning in relation to MRP

| Issue in MRP-based planning | Advanced planning response |
| --- | --- |
| Infinite-capacity assumption | Finite-capacity, constraint-based scheduling |
| Fixed lead times | Lead times that emerge from scheduling and capacity states |
| Sequential planning (MPS then MRP then CRP) | Simultaneous or iterative planning across levels |
| Single-site view | Multi-site, multi-echelon network planning |
| Batch replanning | Continuous or event-driven replanning |
| Deterministic parameters | Scenario planning and stochastic optimization |

APS systems were often implemented alongside ERP, with ERP as the transactional system of record and APS as the planning engine. The extent of integration and the benefits achieved varied, and modern ERP suites have absorbed many APS functions.

#### Demand-driven and lean influences

| Development | Description |
| --- | --- |
| **Lean ERP practices** | Kanban and repetitive manufacturing modules inside ERP; pull execution coexisting with MRP planning |
| **Demand-Driven MRP (DDMRP)** | Introduced in the 2010s; positions decoupling buffers and drives replenishment by net flow position. Adoption and reported results vary by context |
| **Sales and Operations Planning to Integrated Business Planning** | Broader, more frequent, more financially integrated planning cycles, often with scenario capabilities |

---

### Stage 7: Cloud, Real-Time, and Intelligent ERP (2010s to Present)

| Trend | Description | Implication for Planning and Control |
| --- | --- | --- |
| **Cloud and SaaS deployment** | Subscription access, vendor-managed infrastructure, frequent releases | Lower entry cost for mid-sized firms; standardized processes; less customization; ongoing upgrade cadence |
| **In-memory computing** | Transactional and analytical workloads on one memory-resident database | Shorter MRP run times; planning on live data; less need for data aggregation and batch windows |
| **Embedded analytics and real-time dashboards** | KPIs computed from live transactions | Faster detection of shortages, delays, and variances |
| **Industrial Internet of Things (IIoT) and MES integration** | Machine and sensor data flows to planning | Real-time capacity, yield, and downtime visibility; tighter feedback loops |
| **Machine learning and AI** | Forecasting, anomaly detection, lead-time prediction, recommendation of parameter changes | Potential improvements in forecast accuracy and parameter tuning [Speculation: realized benefits depend strongly on data quality and use case] |
| **Digital twins and simulation** | Virtual models of plants and supply networks | What-if evaluation of plans and configuration changes [Speculation: fidelity varies by implementation] |
| **Low-code extensibility and APIs** | Configuration and extension without core modification | Easier integration with partners and specialized tools |
| **Composable and "two-tier" ERP strategies** | Core ERP at headquarters with lighter systems at subsidiaries or plants; best-of-breed components integrated by APIs | Balance between standardization and local fit |
| **Supply chain visibility and control-tower concepts** | Cross-company data integration and exception management | Better response to disruption; dependent on partner data-sharing agreements |
| **Sustainability and traceability requirements** | Carbon accounting, material provenance, regulatory reporting | New data and planning constraints in the ERP core |

**Cloud versus on-premises trade-offs (general tendencies)**

| Dimension | On-Premises | Cloud SaaS |
| --- | --- | --- |
| Cost structure | Capital expense plus maintenance | Subscription operating expense |
| Customization | Extensive possible | Limited to configuration and extensions |
| Upgrades | Project-based, infrequent | Vendor-driven, frequent |
| Control of data location and infrastructure | High | Shared with vendor |
| Time to deploy | Longer | Shorter |
| Integration | Custom, controlled | API-based, dependent on vendor capabilities |

These are tendencies; specific offerings vary.

---

### The Evolution of Planning Logic: What Stayed and What Changed

| Element | Inventory Control | MRP | Closed-Loop MRP | MRP II | ERP and Beyond |
| --- | --- | --- | --- | --- | --- |
| Unit of planning | Item | Item in product structure | Item plus work center | Item, work center, and money | Enterprise process and network |
| Demand treatment | Forecast for all | Dependent demand calculated | Same | Same, plus demand management | Same, plus demand sensing and analytics |
| Time orientation | Backward-looking (history) | Forward-looking, time-phased | Forward-looking, feedback | Forward-looking, simulated | Forward-looking, near real time |
| Capacity | Not modeled | Ignored | RCCP and CRP checks | Integrated in planning hierarchy | Finite-capacity via APS or embedded engines |
| Financial link | Inventory value only | Limited | Limited | Integrated business and financial plan | Full integration (ledger, costing, controlling) |
| Data | Item records | Item, BOM, inventory | Plus routings, work centers | Plus cost, sales, forecasts | Single enterprise database |
| Feedback | Manual expediting | Action messages | Formal loop | Performance measures and reviews | Real-time exceptions and analytics |
| Scope | Stockroom | Materials planner | Production planning department | Manufacturing and finance | Entire enterprise and partners |
| Computing | Manual, early batch | Mainframe batch | Online begins | Minicomputers, relational DB | Client-server, web, cloud, in-memory |

**The persistent core**

The MRP calculation (explosion, netting, lot sizing, offsetting) has changed little in principle since the 1970s. What evolved is **what surrounds it**: data quality discipline, capacity feasibility, the planning hierarchy, financial integration, enterprise integration, and speed of computation.

$$NR_t = \max\left(0,\; GR_t + SS - POH_{t-1} - SR_t\right)$$

remains the central equation in nearly every ERP planning engine.

---

### Timeline Table of Notable Milestones

Dates are approximate and drawn from commonly cited historical accounts; verify specific claims against primary sources where precision is needed.

| Approximate Year | Milestone |
| --- | --- |
| 1913 | Harris publishes the economic lot size formula |
| 1934 | Wilson's analysis popularizes EOQ and reorder point application |
| 1957 | APICS founded |
| Early 1960s | MRP-type systems developed at early adopters (notably the J. I. Case work associated with Orlicky and IBM) |
| 1964 | IBM System/360 announced |
| Late 1960s | Bill of material processors and early MRP packages appear |
| 1972 | APICS "MRP Crusade" begins |
| 1975 | Orlicky's *Material Requirements Planning* published |
| Late 1970s | Closed-loop MRP concept spreads; SAP releases R/2 (mainframe) |
| ~1980 | "MRP II" terminology introduced by Wight and colleagues |
| 1984 | Goldratt and colleagues publish *The Goal* (TOC and Drum-Buffer-Rope reach a wide audience) |
| 1980s | JIT and kanban become widely known in the West; relational databases mature |
| ~1990 | Gartner Group coins "ERP" |
| 1992 | SAP R/3 launched on client-server architecture |
| Mid 1990s | ERP adoption surges; APS vendors emerge |
| Late 1990s | Y2K remediation drives ERP replacement projects |
| ~2000 | "ERP II" introduced by Gartner; SCM, CRM, e-business extensions |
| 2000s | Web-based access, SOA, SaaS emerge |
| ~2010 | In-memory database platforms enter ERP |
| 2010s | Cloud ERP grows; DDMRP is introduced; IIoT and analytics integrate with planning |
| 2020s | AI-assisted planning, composable architectures, and sustainability reporting become prominent |

---

### Worked Illustration: One Order Across the Generations

**Scenario**: A customer order for 100 units of a product requires a purchased component with a 3-week lead time. Demand for the product is lumpy because production runs in lots.

| Generation | How the component need is handled |
| --- | --- |
| **Reorder point** | A statistical ROP based on average usage triggers an order only when stock falls; the 100-unit burst may arrive before replenishment, causing a shortage, or stock may be over-held between bursts |
| **MRP** | The MPS entry explodes to a component requirement in the exact week; MRP nets it against on-hand and releases an order three weeks earlier |
| **Closed-loop MRP** | The same, but CRP checks whether the shop can build the item, and shop-floor feedback reports delays that trigger a reschedule message |
| **MRP II** | The plan is also priced: financial projections show the purchase commitment and inventory investment; a what-if simulation tests what happens if the order doubles |
| **ERP** | The order flows automatically from sales order to production plan to purchase requisition to receipt, invoice, and ledger posting on one database; finance and purchasing see the same data |
| **ERP with APS and supplier collaboration** | The supplier's capacity is visible in the plan; the schedule is shared through a portal; finite scheduling confirms the date; analytics flag risk of delay |

```mermaid
flowchart TD
    A[Customer order: 100 units] --> B{Planning approach}
    B -->|Reorder point| C[Wait for stock to fall, then order: reactive, statistical]
    B -->|MRP| D[Explode BOM, net, offset by 3 weeks: time-phased release]
    B -->|Closed-loop MRP| E[MRP plus capacity check and execution feedback]
    B -->|MRP II| F[Plus financial plan and what-if simulation]
    B -->|ERP| G[Plus integrated procurement, inventory, and ledger postings]
    B -->|Extended ERP and APS| H[Plus supplier collaboration, finite scheduling, analytics]
    C --> I[Higher risk of shortage or excess]
    D --> J[Correct timing if data and lead times are accurate]
    E --> K[Feasible, monitored plan]
    F --> L[Plan aligned with financial goals]
    G --> M[Single version of the truth across functions]
    H --> N[Coordinated, capacity-aware, network-visible plan]
```

---

### Lessons and Recurring Themes from the Evolution

| Theme | Explanation |
| --- | --- |
| **Data integrity is foundational** | Every generation of MRP-based systems depends on accurate BOMs, inventory, routings, and lead times; software cannot compensate for bad data |
| **Feasibility matters more than calculation** | The earliest MRP failures came from plans that ignored capacity; closing the loop and adding S&OP addressed this |
| **Integration reduces reconciliation but increases coupling** | ERP improved consistency but made changes and failures propagate more widely |
| **Technology enables but does not define practice** | Faster computing changed how often plans are regenerated and what data can be used, but the planning logic evolved slowly |
| **Process discipline and people determine outcomes** | Education, ownership, and governance (the original MRP Crusade lesson) remained decisive at each stage, including ERP implementation |
| **No single approach fits all environments** | Push planning, pull execution, finite scheduling, and demand-driven buffering each fit different demand, product, and process conditions; mature systems combine them |
| **Scope expansion follows competitive needs** | The move from item, to plant, to enterprise, to supply chain mirrors how firms sought advantage: inventory reduction, then service and reliability, then integration, then network coordination |
| **New terminology often repackages incremental change** | Labels such as MRP II, ERP, ERP II, and IBP mark real shifts in scope, but also serve marketing and analyst purposes; substance should be evaluated by capability |

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "MRP and ERP are the same thing" | MRP is a planning logic for materials; ERP is an enterprise software architecture that contains MRP logic as one part |
| "MRP II is the second version of the MRP software" | MRP II is a broader method (Manufacturing Resource Planning), not a software release |
| "ERP replaced MRP" | ERP subsumed MRP; the MRP calculation still runs inside the production planning module |
| "MRP was invented in the 1980s" | The core logic emerged in the 1960s and 1970s; MRP II was named around 1980 and ERP around 1990 |
| "Reorder point systems are obsolete" | They remain appropriate for independent-demand and low-value items within ERP |
| "JIT made MRP obsolete" | JIT and MRP coexist in most plants; MRP handles planning and visibility, pull handles execution in suitable flows |
| "Buying an ERP system fixes planning problems" | Outcomes depend on data quality, process design, parameter settings, and organizational discipline |
| "Cloud ERP is a different kind of planning logic" | The delivery model changed; core planning logic is largely the same, with more computing power and integrated analytics |

---

**Conclusion**

The path from inventory control to ERP is a story of **widening integration and tightening feedback**. Statistical inventory control managed items in isolation and failed for dependent demand. MRP solved that by **calculating** component needs from the master schedule and bill of material. Closed-loop MRP made plans **feasible and self-correcting** through capacity planning and execution feedback. MRP II extended the method to **all manufacturing resources and the financial plan**, unifying operations and finance around one set of numbers. ERP moved the same logic onto an **enterprise-wide integrated database** serving all business functions, and later generations added supply-chain collaboration, advanced planning, cloud delivery, real-time analytics, and machine intelligence. Throughout, the core MRP calculation remained recognizable; what changed was scope, speed, data architecture, and the organizational discipline required to make planning credible.

---

**Related Topics**

- Dependent versus independent demand and the rationale for MRP
- Reorder point systems and their limitations
- MRP logic: BOM explosion, gross-to-net, lot sizing, low-level coding
- Closed-loop MRP, feedback, and time fences
- Sales and Operations Planning as the MRP II financial link
- Rough-cut and detailed capacity planning
- Just-in-Time, kanban, and the MRP versus JIT debate
- Theory of Constraints and finite-capacity scheduling
- ERP architecture: modules, master data, and integrated processes
- ERP implementation, change management, and data migration
- Advanced Planning and Scheduling and supply chain planning suites
- Cloud ERP, in-memory computing, and intelligent planning
- Demand-Driven MRP and Integrated Business Planning