## Fixed, Programmable and Flexible Automation


### Purpose and Framing

Production automation is traditionally divided into three classes based on how easily the system can be changed to handle different products or sequences: **fixed (hard) automation**, **programmable automation**, and **flexible (soft) automation**. The classification captures a fundamental engineering trade-off between **throughput/unit cost** on one side and **adaptability/changeover time** on the other. Selecting the wrong class produces either a line that is too rigid to survive product changes or a system that is over-engineered and too slow for high-volume demand.

This reference defines each class, explains the underlying technologies and architectures, provides quantitative models for comparing them, and describes selection criteria and modern hybrid approaches.

**Key Points**

- **Fixed automation** uses dedicated equipment whose operation sequence is determined by the physical configuration. It offers the highest rates and lowest unit cost at high volume but has minimal flexibility.
- **Programmable automation** uses reprogrammable equipment, with production organized in batches. A changeover (reprogramming plus physical retooling) is required between batches.
- **Flexible automation** extends programmable automation so that changeover time is negligible or zero, allowing mixed-model production without stopping.
- The classes form a continuum, not discrete boxes; real systems often combine elements of all three.
- The classification is commonly visualized on a **volume-variety** chart, where fixed automation occupies high-volume/low-variety, flexible automation occupies medium-volume/high-variety, and programmable automation sits between.
- Economic justification depends on production volume, product life cycle, changeover cost, and demand variability.

---

### 1. Definitions

| Term | Definition |
| --- | --- |
| **Fixed (hard) automation** | Automated production in which the sequence of processing operations is fixed by the equipment configuration (mechanical linkages, cams, dedicated tooling, hard-wired or fixed logic) |
| **Programmable automation** | Automated production in which equipment is designed to change the operation sequence to accommodate different product configurations, via a stored program; products are made in **batches** |
| **Flexible automation** | An extension of programmable automation where the system can produce a variety of products with virtually no time lost for changeover; different products can be produced in **mixed sequence** |
| **Changeover (setup) time** | Time required to prepare a system for a different product: reprogramming, tool exchange, fixture changes, material replenishment, and first-article verification |
| **Cycle time** | Time between successive completed units at a station or line |
| **Takt time** | Available production time divided by customer demand; the pace required to meet demand |
| **Batch** | A quantity of identical items produced consecutively before changeover |
| **Economies of scale** | Reduction in unit cost as production volume rises, because fixed costs are spread across more units |
| **Economies of scope** | Cost advantage from producing multiple different products on shared equipment |

---

### 2. Positioning on the Volume-Variety Spectrum

```mermaid
flowchart LR
    subgraph Spectrum[Automation Spectrum]
        direction LR
        F[Fixed Automation<br/>High volume<br/>Low variety<br/>Lowest unit cost] --> P[Programmable Automation<br/>Medium volume<br/>Medium variety<br/>Batch changeover] --> X[Flexible Automation<br/>Low to medium volume<br/>High variety<br/>Near-zero changeover]
    end
    F -.->|Increasing flexibility| X
    X -.->|Increasing rate and rigidity| F
```

Conceptually:

| Dimension | Fixed | Programmable | Flexible |
| --- | --- | --- | --- |
| Production volume | Very high | Medium | Low to medium (per model) |
| Product variety | Very low (often one) | Medium (batches) | High (mixed models) |
| Changeover time | Very long or impractical (may require rebuild) | Hours (reprogramming plus retooling) | Minutes or zero |
| Initial investment | High (custom-engineered) | Medium to high (general-purpose equipment) | Very high (integration, software, material handling) |
| Unit cost at scale | Lowest | Moderate | Moderate to higher |
| Production rate | Highest | Medium | Medium |
| Risk from demand change | High | Medium | Low |
| Typical lifecycle fit | Long, stable products | Seasonal or batch products | Short cycles, custom or mass-customized products |

*Ratings are generalizations; specific systems can deviate depending on design and implementation.*

---

### 3. Fixed (Hard) Automation

#### 3.1 Characteristics

- Equipment is **dedicated** to a specific product or narrow product family.
- Sequence and motion are embedded in physical hardware: cams, Geneva mechanisms, mechanical linkages, fixed pneumatic circuits, hard-wired relay logic, or fixed-program controllers.
- Very high production rates, often limited only by the physics of the process (for example, filling, stamping, or cutting speed).
- High initial engineering cost and long lead time, offset by low per-unit cost at high volume.
- Design changes to the product typically require redesign or rebuild of the tooling.

#### 3.2 Typical Architectures

**Transfer lines (in-line and rotary)**: workpieces move sequentially through stations, each performing a fixed operation; a transfer mechanism indexes parts between stations. Rotary **indexing tables** perform operations around a circular layout.

**Special-purpose machines (SPMs)**: dedicated machines built for one operation set, such as multi-spindle drilling heads or automatic screw machines.

**Continuous-flow process equipment**: chemical reactors, refining, bottling and canning lines, and web-processing lines (paper, film) where material flows continuously through fixed process stages.

**Mechanical timing systems**: a camshaft driving multiple mechanisms in synchronized motion; the cam profile defines motion law.

#### 3.3 Control Approaches

| Approach | Description | Modern Status |
| --- | --- | --- |
| **Cam and mechanical linkage** | Motion sequences encoded in cam profiles | Still used in high-speed packaging and textile machinery |
| **Relay logic** | Hard-wired electromechanical relays | Largely replaced by PLCs; found in legacy systems |
| **Pneumatic/hydraulic sequencing** | Fluid logic valves determine sequence | Used in simple, robust, explosion-proof settings |
| **Fixed-program controllers/PLCs used as fixed logic** | Program exists but is not intended to change | Common modern implementation; the *architecture* remains fixed even though the controller is programmable |

Note: a system using a PLC is not automatically "programmable automation" in the classification sense. The classification concerns whether the *production system* is intended to be reconfigured for different products. A PLC running an unchanging sequence on dedicated tooling is typically fixed automation.

#### 3.4 Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Highest production rates | High upfront cost and lead time |
| Lowest unit cost at sufficient volume | Inflexible to product design changes |
| Mature, robust, predictable performance | Risk of obsolescence with product change |
| Simple operation and maintenance for the fixed task | Long payback dependent on sustained volume |
| Excellent repeatability | Downtime on any critical station stops the whole line (serial dependency) |

#### 3.5 Line Efficiency of a Serial Transfer Line

For a serial line with $n$ stations that stop the whole line on failure, a standard approximation (for a line without buffers) gives line efficiency (the fraction of time the line is producing):

$$E = \frac{T_c}{T_c + F\,T_d}$$

where $T_c$ is the ideal cycle time, $F = \sum_{i=1}^{n} p_i$ is the line stoppage frequency (sum of station failure probabilities per cycle, $p_i$), and $T_d$ is the average downtime per stoppage. The average production rate is then:

$$R_p = \frac{E}{T_c} = \frac{1}{T_c + F\,T_d}$$

**Example**

A 10-station transfer line has $T_c = 0.5$ min, each station has failure probability $p_i = 0.01$ per cycle, and average downtime $T_d = 5$ min.

$$F = 10 \times 0.01 = 0.10$$



$$T_p = T_c + F\,T_d = 0.5 + 0.10 \times 5 = 1.0 \text{ min}$$



$$R_p = \frac{1}{1.0} = 1.0 \text{ units/min}$$



$$E = \frac{0.5}{1.0} = 0.50 \;(50\%)$$

**Output**

```plaintext
Ideal rate:   2.00 units/min
Actual rate:  1.00 units/min
Line efficiency: 50 %
```

This illustrates why buffers between stations (which decouple failures) and reliability engineering are critical for fixed transfer lines: adding stations multiplies stoppage frequency.

*This is a simplified model. Real lines have variable downtime distributions, buffer effects, and partial stoppages; results vary by configuration.*

---

### 4. Programmable Automation

#### 4.1 Characteristics

- Equipment is **general-purpose** and controlled by a stored program that specifies the sequence of operations.
- Production is organized in **batches**. Between batches, the system is **reprogrammed** and often **physically retooled** (fixtures, grippers, cutting tools, material feeders).
- Setup time is non-trivial: hours or more in many cases, so batch size must be large enough to amortize setup.
- Well suited to medium volumes and moderate product variety, especially with recurring or seasonal demand.

#### 4.2 Typical Technologies

| Technology | Description |
| --- | --- |
| **Numerical control (NC) / CNC machine tools** | Motion defined by a part program (G-code, ISO 6983); tool and fixture changes between jobs |
| **Industrial robots** | Programmed via teach pendant, offline programming, or lead-through; program stored per product |
| **PLCs with recipe/parameter sets** | Discrete sequence logic (IEC 61131-3 languages) with selectable programs |
| **Batch process control** | Recipe-driven control per ISA-88 (S88) |
| **Programmable pick-and-place** | Reprogrammable positions and sequences |

#### 4.3 Program and Data Structure

A typical programmable cell stores product-specific data as **recipes** or **part programs**:

```plaintext
Product Recipe (conceptual)
--------------------------------
ProductID:        A-2041
FixtureID:        FX-07
ToolSet:          [T01, T05, T12]
RobotProgram:     PICK_PLACE_A2041.prg
Parameters:
  SpindleSpeed:   8000 rpm
  FeedRate:       1200 mm/min
  GripperForce:   35 N
QualityPlan:      QP-A2041-rev3
```

Changeover then consists of loading the recipe, exchanging physical elements (fixture, tools, grippers), and running a first-article inspection.

#### 4.4 Batch Economics and Setup

Let $Q$ be batch size, $T_{su}$ the setup (changeover) time per batch, and $T_c$ the cycle time per unit. The total time to produce a batch is:

$$T_b = T_{su} + Q\,T_c$$

The average production time per unit is:

$$T_p = \frac{T_b}{Q} = \frac{T_{su}}{Q} + T_c$$

and the average production rate is:

$$R_p = \frac{1}{T_p}$$

**Example**

Setup time $T_{su} = 3$ h $= 180$ min, cycle time $T_c = 2$ min.

| Batch size $Q$ | $T_b$ (min) | $T_p$ (min/unit) | $R_p$ (units/h) | Setup share |
| --- | --- | --- | --- | --- |
| 10 | 200 | 20.0 | 3.0 | 90% |
| 100 | 380 | 3.8 | 15.8 | 47% |
| 1,000 | 2,180 | 2.18 | 27.5 | 8% |

**Output**

```plaintext
Q=10    -> 3.0  units/h  (setup dominates)
Q=100   -> 15.8 units/h
Q=1000  -> 27.5 units/h  (approaches ideal 30 units/h)
```

The **ideal rate** is $1/T_c = 30$ units/h. As $Q$ grows, setup is amortized and the rate approaches the ideal, which is why programmable automation favors batch production.

#### 4.5 Economic Batch Quantity (EBQ)

Balancing setup cost against inventory holding cost, the classic **economic batch quantity** (finite production-rate model) is:

$$Q^{*} = \sqrt{\frac{2\,D\,S}{H\,\left(1 - \dfrac{d}{p}\right)}}$$

where $D$ is annual demand, $S$ is setup cost per batch, $H$ is annual holding cost per unit, $d$ is the demand rate, and $p$ is the production rate (with $p > d$).

**Example**

$D = 12{,}000$ units/year, $S = \$400$ per setup, $H = \$5$ per unit-year, $d/p = 0.25$.

$$Q^{*} = \sqrt{\frac{2 \times 12000 \times 400}{5 \times (1 - 0.25)}} = \sqrt{\frac{9{,}600{,}000}{3.75}} = \sqrt{2{,}560{,}000} = 1{,}600 \text{ units}$$

Note the escaped dollar signs in prose: setup cost of $400 and holding cost of $5 per unit-year.

**Output**

```plaintext
Q* = 1600 units per batch
Batches per year = 12000 / 1600 = 7.5
```

Reducing setup cost $S$ (for example, through quick-changeover practices) lowers $Q^{*}$, enabling smaller batches and greater responsiveness, which is the economic bridge toward flexible automation.

#### 4.6 Changeover Reduction: SMED

**SMED (Single-Minute Exchange of Die)** is a methodology for reducing changeover time by:

1. Separating **internal setup** (done while the machine is stopped) from **external setup** (done while it is running).
2. Converting internal activities to external where possible (pre-staging tools, pre-heating dies, offline fixture prep).
3. Streamlining remaining internal activities (quick-release clamps, standardized fixtures, pre-set tooling).
4. Eliminating adjustments through repeatable locating features.

Effective SMED programs move a programmable system toward flexible behavior without a complete architectural change.

#### 4.7 Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Handles multiple products via reprogramming | Setup/changeover time reduces utilization |
| General-purpose equipment is reusable across products | Batch production creates work-in-process and finished-goods inventory |
| Lower risk than fixed automation if products change | Lower rate than dedicated fixed equipment |
| Well-suited to seasonal or recurring batch demand | Reprogramming errors and first-article validation add cost |

---

### 5. Flexible Automation

#### 5.1 Characteristics

Flexible automation is an extension of programmable automation in which changeover is effectively **eliminated from the critical path**. Key enabling attributes:

1. **Automatic program selection**: the control system selects and loads the correct program for each workpiece without manual intervention.
2. **Automatic tooling and fixture handling**: tool magazines, automatic tool changers, pallet systems, and adaptive fixtures reconfigure without operator involvement.
3. **Automated material handling**: workpieces are routed and identified automatically.
4. **Mixed-model sequencing**: different products can be processed one after another (batch size of one).
5. **Central coordination**: a supervisory system schedules and dispatches jobs.

#### 5.2 Types of Flexibility

Sethi and Sethi and related literature define several dimensions of manufacturing flexibility; the most commonly cited are:

| Flexibility Type | Meaning |
| --- | --- |
| **Machine flexibility** | Ability of a machine to perform varied operations and change quickly between them |
| **Product (mix) flexibility** | Ability to switch among different products with little penalty |
| **Routing flexibility** | Ability to process a part via alternative paths/machines |
| **Volume flexibility** | Ability to operate profitably at varying output levels |
| **Expansion flexibility** | Ease of adding capacity |
| **Operation flexibility** | Ability to change the order of operations for a part |
| **Process flexibility** | Set of part types that can be produced without major setup |
| **Production flexibility** | Universe of part types the system can produce |

#### 5.3 Typical Systems

**Flexible Manufacturing System (FMS)**: a group of CNC machines connected by an automated material handling system (AGVs, conveyors, or robots), under central computer control, capable of processing varied part types.

Components of a typical FMS:

- **Processing stations**: CNC machining centers, inspection stations (CMMs), washing stations.
- **Material handling system**: AGVs/AMRs, rail-guided vehicles, robots, pallet shuttles.
- **Load/unload stations**: where raw workpieces are fixtured on pallets.
- **Tool management**: central tool crib, tool presetting, and automated tool delivery.
- **Central control computer / supervisory software**: scheduling, dispatching, monitoring, NC program distribution (DNC).

**Flexible Manufacturing Cell (FMC)**: a smaller unit, typically one or two machines with a robot or pallet pool for loading, offering some flexibility at lower complexity.

**Reconfigurable Manufacturing Systems (RMS)**: systems designed for **rapid structural change** (adding/removing modules, changing machine layouts) to adjust capacity and functionality; positioned between dedicated and flexible systems, emphasizing scalability and customizable flexibility rather than general flexibility.

**Robotic assembly cells with vision and adaptive grasping**: use perception to handle part variation without part-specific fixtures.

#### 5.4 Architecture of a Flexible System

```mermaid
flowchart TD
    ERP[ERP / Order Management] --> MES[MES / Production Scheduling]
    MES --> SUP[FMS Supervisory Controller<br/>Scheduling and Dispatching]
    SUP --> DNC[DNC / Program Server]
    SUP --> MHS[Material Handling Controller<br/>AGV / AMR / Conveyor]
    SUP --> TM[Tool Management System]
    DNC --> M1[CNC Machine 1]
    DNC --> M2[CNC Machine 2]
    DNC --> R1[Robot Cell]
    MHS --> LU[Load / Unload Station]
    MHS --> M1
    MHS --> M2
    MHS --> INS[Inspection CMM]
    TM --> M1
    TM --> M2
    LU --> MHS
    INS --> SUP
    M1 --> SUP
    M2 --> SUP
    R1 --> SUP
```

#### 5.5 Layout Configurations

| Layout | Description | Best For |
| --- | --- | --- |
| **In-line** | Machines arranged along a straight material handling path | Similar routings, moderate variety |
| **Loop** | Circular conveyor/AGV loop with stations on the periphery | Variable routing, easy recirculation |
| **Ladder** | Rungs between two rails allow flexible routing | High routing flexibility |
| **Open field** | Multiple machines and workstations connected by AGV network | Highest variety, complex scheduling |
| **Robot-centered cell** | Robot at center serving surrounding machines | Small, compact flexible cells |

#### 5.6 Scheduling and Dispatching

Flexible systems require **real-time scheduling** because part mix, machine states, and tool availability vary. Common approaches include:

- **Dispatching rules**: FIFO, shortest processing time (SPT), earliest due date (EDD), least slack, critical ratio.
- **Optimization-based scheduling**: mixed-integer programming, constraint programming; often computationally heavy for large systems.
- **Metaheuristics**: genetic algorithms, simulated annealing, tabu search.
- **Simulation-based validation**: discrete-event simulation to evaluate policy performance before deployment.

Deadlock is a known hazard in FMS (circular wait for machines/AGVs/buffers); designs include deadlock avoidance or detection.

#### 5.7 Quantifying Flexibility Effects

For a flexible system producing $m$ product types with negligible changeover, the mean processing time per part is weighted by product mix. If product $j$ has proportion $x_j$ (with $\sum x_j = 1$) and processing time $T_{cj}$ per unit:

$$\bar{T}_c = \sum_{j=1}^{m} x_j\,T_{cj}$$

The system's maximum production rate is approximately:

$$R_{max} = \frac{1}{\bar{T}_c}$$

**Example**

Three products with mix $x = (0.5, 0.3, 0.2)$ and cycle times $(4, 6, 10)$ minutes:

$$\bar{T}_c = 0.5(4) + 0.3(6) + 0.2(10) = 2.0 + 1.8 + 2.0 = 5.8 \text{ min}$$



$$R_{max} = \frac{1}{5.8} \approx 0.172 \text{ units/min} \approx 10.3 \text{ units/h per station}$$

**Output**

```plaintext
Mean cycle time: 5.8 min
Max rate: 10.3 units/h per station
```

This is a station-level simplification; a full FMS analysis uses queuing networks (for example, the Buzacott and Solberg/CAN-Q mean value analysis approach) to account for material handling and contention.

#### 5.8 Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Very short or zero changeover | Very high capital cost (machines, handling, software) |
| Mixed-model production with low inventory | Complex software, scheduling, and integration |
| Quick response to demand changes | Lower throughput per unit of capital than dedicated lines |
| Improved machine utilization across variable demand | Requires skilled personnel and rigorous data/tool management |
| Supports mass customization | Justification is difficult with deterministic volume forecasts |

---

### 6. Comparative Economics

#### 6.1 Cost Model

Total production cost for a system can be modeled as fixed cost plus variable cost:

$$C(Q) = C_f + c_v\,Q$$

where $C_f$ is the (annualized) fixed cost, $c_v$ is the variable cost per unit, and $Q$ is annual quantity. Average cost per unit is:

$$\bar{c}(Q) = \frac{C_f}{Q} + c_v$$

Fixed automation typically has high $C_f$ and low $c_v$; manual or programmable systems tend toward lower $C_f$ and higher $c_v$; flexible systems have high $C_f$ with moderate $c_v$.

**Break-even quantity** between two alternatives A and B:

$$Q_{BE} = \frac{C_{f,A} - C_{f,B}}{c_{v,B} - c_{v,A}}$$

(valid where system A has higher fixed cost and lower variable cost than B).

**Example**

| System | Annualized fixed cost $C_f$ | Variable cost $c_v$ |
| --- | --- | --- |
| Fixed automation | $900,000 | $2.00/unit |
| Programmable automation | $300,000 | $6.00/unit |
| Flexible automation | $600,000 | $4.00/unit |

Fixed vs. programmable:

$$Q_{BE} = \frac{900{,}000 - 300{,}000}{6 - 2} = \frac{600{,}000}{4} = 150{,}000 \text{ units/year}$$

Fixed vs. flexible:

$$Q_{BE} = \frac{900{,}000 - 600{,}000}{4 - 2} = 150{,}000 \text{ units/year}$$

Flexible vs. programmable:

$$Q_{BE} = \frac{600{,}000 - 300{,}000}{6 - 4} = 150{,}000 \text{ units/year}$$

**Output**

```plaintext
All three pairwise break-even points coincide at 150,000 units/year.
Below 150,000: programmable is cheapest.
Above 150,000: fixed is cheapest.
```

In this constructed example the three cost lines intersect at a single point, so flexible automation is never strictly cheapest on cost alone. Its value in practice comes from factors *not captured* by the simple linear model: lower changeover losses, reduced inventory, avoided obsolescence when the product mix changes, and faster response. A complete evaluation incorporates those through scenario analysis or net present value.

#### 6.2 Net Present Value Under Uncertainty

Decision-makers often compare alternatives using NPV of cash flows:

$$NPV = -I_0 + \sum_{t=1}^{N} \frac{CF_t}{(1+r)^t}$$

where $I_0$ is the initial investment, $CF_t$ is net cash flow in year $t$, and $r$ is the discount rate. Flexible automation's option value (the ability to switch products) can be modeled with **real options analysis** [Inference: results are sensitive to assumptions about volatility and product lifecycle, and methodology choices vary].

---

### 7. Selection Framework

```mermaid
flowchart TD
    A[Start: Product and Demand Analysis] --> B{Annual volume very high<br/>and product stable?}
    B -- Yes --> C{Product life cycle<br/>longer than payback period?}
    C -- Yes --> FIX[Fixed Automation]
    C -- No --> D
    B -- No --> D{Multiple products<br/>in batches?}
    D -- Yes --> E{Changeover cost/time<br/>tolerable at planned batch size?}
    E -- Yes --> PROG[Programmable Automation]
    E -- No --> F
    D -- No --> F{High mix, small lots,<br/>frequent design change?}
    F -- Yes --> FLEX[Flexible Automation<br/>FMS / FMC / RMS]
    F -- No --> PROG
    FIX --> G[Validate: ROI, risk, scalability]
    PROG --> G
    FLEX --> G
```

**Selection Criteria Checklist**

| Criterion | Favors Fixed | Favors Programmable | Favors Flexible |
| --- | --- | --- | --- |
| Annual volume per product | Very high | Medium | Low to medium |
| Number of product variants | 1 to few | Several | Many |
| Product life cycle | Long | Medium | Short |
| Demand predictability | High | Medium | Low |
| Batch size | Very large | Medium to large | 1 to small |
| Changeover cost | Not relevant (rare changes) | Moderate; amortized | Must be minimal |
| Capital availability | High | Moderate | High |
| Workforce skills | Lower (operation) | Medium (programming) | High (software, integration) |
| Time-to-market pressure | Low | Medium | High |

---

### 8. Hybrid and Modern Approaches

Real systems frequently combine classes.

**Fixed core with flexible periphery**: a high-speed dedicated process (for example, a stamping press or filling machine) is combined with flexible upstream feeding and downstream packaging or palletizing performed by programmable robots.

**Modular/Reconfigurable lines**: standardized modules (stations, conveyors, tool interfaces) are reconfigured as product needs change. Plug-and-produce approaches use standardized mechanical, electrical, and data interfaces (for example, OPC UA information models) so modules self-describe.

**Cobots and mobile manipulators** shift programmable automation toward flexible behavior by shortening programming time (lead-through teaching, skill-based programming) and enabling relocation between tasks.

**Industry 4.0 / smart manufacturing concepts**: digital twins, MES integration, and data-driven scheduling aim to make **mass customization** economically viable. Marketing claims about "lot size one at mass-production cost" should be evaluated against specific process constraints [Unverified: claims vary widely by vendor and industry].

**Software-defined automation**: separation of control logic from hardware (for example, virtualized PLCs, container-based control, IEC 61499 event-driven function blocks) can reduce the effort of reconfiguring logic, though real-time determinism and safety certification impose constraints.

**Vision-guided and AI-assisted adaptation**: perception-based part localization, bin picking, and adaptive grasping reduce the need for part-specific fixtures, a major source of changeover time. Performance depends heavily on part characteristics, lighting, and training data.

**Example: Automotive body shop**

| Zone | Automation Type | Rationale |
| --- | --- | --- |
| Stamping press lines | Fixed/programmable (die changes) | Very high volume; die changeover via SMED |
| Body-in-white welding cell | Programmable/flexible | Robots handle multiple body styles on the same line with automatic program selection |
| Paint shop | Flexible within fixed conveyor path | Mixed-color sequencing with automatic color changes |
| Final assembly | Flexible/manual-hybrid | High option variety per vehicle; cobots and AGVs support mixed-model flow |

*Actual practice varies by manufacturer and plant.*

---

### 9. Control System Architecture Across the Classes

The automation hierarchy (ISA-95 / Purdue model) applies to all three classes, but the *emphasis* differs.

| Layer | Fixed | Programmable | Flexible |
| --- | --- | --- | --- |
| **Level 0-1 (sensors, actuators, PLC/drive control)** | Dominant; fixed logic | Program per product | Standardized modular logic; parameter-driven |
| **Level 2 (supervisory/HMI/SCADA)** | Monitoring | Recipe/program management | Cell coordination, dispatching |
| **Level 3 (MES)** | Production tracking | Batch scheduling, genealogy | Dynamic scheduling, tool/pallet tracking, traceability |
| **Level 4 (ERP)** | Long-run plans | Batch orders | Order-driven, high-frequency updates |

A conceptual **recipe-driven PLC** pattern for programmable/flexible cells (IEC 61131-3 Structured Text):

```plaintext
(* Structured Text sketch: recipe-driven station control *)
TYPE Recipe : STRUCT
    ProductID   : STRING[16];
    SpindleRPM  : REAL;
    FeedRate    : REAL;
    GripForce_N : REAL;
    ProgramNo   : INT;
END_STRUCT
END_TYPE

VAR
    ActiveRecipe : Recipe;
    RecipeTable  : ARRAY[1..50] OF Recipe;
    ReqProductID : STRING[16];
END_VAR

(* On new job: look up recipe, load into active parameters *)
FOR i := 1 TO 50 DO
    IF RecipeTable[i].ProductID = ReqProductID THEN
        ActiveRecipe := RecipeTable[i];
        LoadProgram(ActiveRecipe.ProgramNo);
        EXIT;
    END_IF;
END_FOR;
```

This pattern separates **process logic** (constant) from **product data** (variable), which is a core design principle for reducing changeover effort.

---

### 10. Reliability, Maintenance, and Risk Considerations

| Concern | Fixed | Programmable | Flexible |
| --- | --- | --- | --- |
| **Single point of failure** | Serial lines stop entirely on a station fault | Machine-level | Alternative routing can mitigate |
| **Obsolescence risk** | High if product changes | Moderate | Lower for product changes; higher for software/IT lifecycle |
| **Software risk** | Low | Program errors during changeover | High (scheduling, integration, cybersecurity) |
| **Maintenance skills** | Mechanical/electrical | Mechanical plus programming | Mechatronics, IT/OT, data |
| **Safety validation** | Fixed guarding, stable | Re-validate on program/tool change | Requires dynamic risk assessment for changing configurations |
| **Cybersecurity exposure** | Low (isolated) | Medium | High (networked, supervisory, cloud) |

Changes to programs, tooling, or layout may trigger re-assessment under machinery safety standards (for example, ISO 12100, ISO 13849, and for robots ISO 10218); confirm applicable requirements with a qualified safety engineer.

---

### 11. Worked Case Study: Choosing Automation for a Consumer Electronics Enclosure

**Scenario**

A company plans to manufacture aluminum enclosures. Forecast annual volumes are 1,000,000 units for Model A (expected life 5 years), and 30,000 units each for eight customized variants with 12-month lifecycles.

**Analysis**

| Product | Volume | Variety | Lifecycle | Suggested Class |
| --- | --- | --- | --- | --- |
| Model A | 1,000,000/yr | Single | 5 years | Fixed (dedicated machining/transfer line), possibly with programmable loading |
| Variants B-I | 30,000/yr each | 8 variants | 1 year | Flexible (FMC/FMS with pallet pool and robot loading), or programmable with SMED |

**Rationale**

- Model A's volume and 5-year life likely justify dedicated tooling; break-even against programmable systems is achieved well within the lifecycle (using the cost model of Section 6.1 with actual vendor quotes).
- Variants have short lifecycles and low individual volumes, so dedicated lines would be stranded assets. A flexible cell with quick-change fixturing and automatic program selection processes the variants in mixed sequence and adapts as variants change.
- A shared **inspection and packaging** stage using programmable vision-guided robots serves both product families.

**Output (architecture summary)**

```plaintext
Line 1: Dedicated transfer line for Model A (fixed) + robot loader/unloader (programmable)
Line 2: 4-machine FMS for Variants B-I (flexible), AMR pallet transport, central tool crib
Shared: Vision inspection, laser marking, robotic packaging (programmable)
Governance: MES handling both flows; changeover on Line 2 via automatic recipe selection
```

*This is an illustrative decision; a real project requires detailed cost, capacity, quality, and risk analysis.*

---

### 12. Common Pitfalls

- **Over-flexibility**: buying a flexible system for a product family that will never change, paying for flexibility that is not used.
- **Under-flexibility**: committing to fixed automation for a product whose design is likely to change during the payback period.
- **Ignoring changeover in utilization forecasts**: quoting the ideal cycle rate without accounting for setup, first-article validation, and program proving.
- **Underestimating integration and software effort** in flexible systems, which often dominates schedule and cost.
- **Neglecting buffer design** in fixed serial lines, leading to efficiency far below the ideal rate.
- **Confusing "has a PLC" with "is programmable automation"**: classification depends on product-change capability, not on the presence of a programmable controller.
- **Treating flexibility as binary**: it is multi-dimensional (machine, routing, volume, expansion, and others); specify which dimensions matter.
- **Deterministic forecasting**: justification based on a single volume forecast without sensitivity or scenario analysis.

---

### Conclusion

Fixed, programmable, and flexible automation represent three points on a continuum trading rate and unit cost against adaptability and changeover cost. Fixed automation maximizes throughput for stable, high-volume products; programmable automation serves batch production through reprogramming and retooling; flexible automation eliminates changeover penalties to support mixed-model, small-lot production. Sound selection rests on quantitative analysis of volume, variety, product lifecycle, changeover cost, and risk, and modern architectures increasingly blend the three through modular design, standardized interfaces, and software-defined control.

---

### Next Steps

- Flexible Manufacturing Systems (FMS) design and scheduling
- Reconfigurable Manufacturing Systems (RMS) and modular line design
- Changeover reduction and SMED methodology
- PLC programming and IEC 61131-3 / IEC 61499 control design
- Batch control and recipe management (ISA-88)
- Automation hierarchy and MES integration (ISA-95)
- Discrete-event simulation and digital twins for line design
- Material handling systems: AGVs, AMRs, conveyors, and AS/RS
- Economic evaluation of automation projects (NPV, real options, sensitivity analysis)
- Plug-and-produce architectures and OPC UA information models