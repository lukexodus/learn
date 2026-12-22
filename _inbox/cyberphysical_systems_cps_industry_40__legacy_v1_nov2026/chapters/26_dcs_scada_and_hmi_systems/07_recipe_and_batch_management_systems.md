## Recipe and Batch Management Systems


### Overview

A **batch process** produces a finite quantity of material by subjecting defined quantities of input materials to an ordered set of processing activities, using one or more pieces of equipment, over a finite period. Typical industries are specialty chemicals, pharmaceuticals and biotechnology, food and beverage, cosmetics, paints and coatings, and fine chemicals. Unlike continuous processes, batch plants are usually **multi-product and flexible**: the same equipment is reused to make different products by changing the recipe.

A **recipe** is the set of information that uniquely defines the production requirements for a specific product: what materials are used, in what quantities, what equipment is needed, and what sequence of actions with which parameters produces the product. A **batch management system** is the software and control infrastructure that stores, versions, schedules, executes, monitors, and documents recipes on plant equipment.

**Refresher:** a Distributed Control System (DCS) is a plant-wide process automation platform with distributed controllers and shared operator stations; a Programmable Logic Controller (PLC) is a ruggedized controller executing deterministic scan-cycle logic. Both execute the equipment-level control that a batch system coordinates. A Supervisory Control and Data Acquisition (SCADA) platform supervises data and commands across the same equipment.

The governing standard is **ANSI/ISA-88 (IEC 61512), "Batch Control."** It defines models, terminology, and data structures so that batch control is organized consistently across vendors and plants. A central design principle is the **separation of product knowledge (recipes) from equipment capability (equipment control)**, which allows new products to be introduced by editing recipes rather than reprogramming controllers.

Why it matters in Cyber-Physical Systems (CPS) and Industry 4.0:

- **Flexibility and mass customization:** short production runs and frequent changeovers require recipe-driven automation.
- **Traceability and compliance:** regulated industries need complete, tamper-evident batch records.
- **Quality and yield:** repeatable execution and batch analytics reduce variability.
- **Integration:** recipes and batch results connect to enterprise planning, MES, laboratory systems, and analytics through ISA-95 and related interfaces.
- **Modular production:** modular plant concepts (for example Module Type Package, MTP) rely on ISA-88-style procedural abstractions.

### The ISA-88 Models

ISA-88 describes batch control through several models that describe the same plant from different viewpoints.

#### Physical Model

The physical model organizes equipment in a hierarchy. ISA-88 defines the lower levels; the upper levels align with the enterprise hierarchy of ISA-95.

| Level | Definition | Examples |
| --- | --- | --- |
| Enterprise | Organization responsible for manufacturing | Company |
| Site | Physical, geographical, or logical grouping | Plant location |
| Area | Grouping within a site | Chemical building |
| **Process Cell** | Group of units and associated equipment required to make one or more batches | Reactor train, formulation suite |
| **Unit** | Collection of equipment modules and control modules that carries out major processing activities; operates on one batch at a time | Reactor, mixer, crystallizer, dryer |
| **Equipment Module** | Functional group of equipment that carries out a finite activity | Charge system, heating/cooling loop, agitation, vacuum system |
| **Control Module** | Lowest-level grouping that is a single control entity | Control valve with feedback, motor, PID loop, transmitter |

#### Procedural Control Model

The procedural model hierarchically decomposes a recipe procedure into executable elements:

| Level | Definition | Example |
| --- | --- | --- |
| **Procedure** | Strategy for carrying out a batch, spanning units | Make Product A |
| **Unit Procedure** | Strategy for a batch in a single unit | Reaction |
| **Operation** | Independent processing activity within a unit | Charge, React, Cool |
| **Phase** | Lowest-level procedural element that accomplishes a specific process-oriented task and can be commanded | Add Water, Agitate, Heat to Setpoint |

The same four-level pattern appears in the equipment: an equipment phase runs on an equipment entity (unit or equipment module) and is the executable counterpart of the recipe phase.

#### Process Model

The process model describes the chemical or physical transformation independent of equipment: **process stages**, **process operations**, and **process actions**. It underpins general and site recipes, which are written before specific equipment is chosen.

#### Control Activity Model

ISA-88 distinguishes three kinds of control:

- **Basic control:** regulatory control, interlocks, and discrete device control in control modules and equipment modules (typically in DCS or PLC controllers).
- **Procedural control:** sequencing of equipment actions according to a recipe (phases, operations, unit procedures).
- **Coordination control:** management of resource allocation, scheduling, and interactions among units (arbitration, train and path selection, campaign management).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 470" width="840" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>ISA-88 Physical and Procedural Models (svg_diagram)</title>
<text x="420" y="24" text-anchor="middle" font-size="16" font-weight="bold">ISA-88 Physical and Procedural Models (svg_diagram)</text>
<text x="170" y="52" text-anchor="middle" font-weight="bold">Physical Model (Equipment)</text>
<text x="670" y="52" text-anchor="middle" font-weight="bold">Procedural Model (Recipe)</text>
<rect x="50" y="64" width="240" height="46" fill="#e8eef9" stroke="#34495e" />
<text x="170" y="92" text-anchor="middle">Enterprise / Site / Area</text>
<rect x="50" y="128" width="240" height="46" fill="#eaf7ee" stroke="#27ae60" />
<text x="170" y="156" text-anchor="middle" font-weight="bold">Process Cell</text>
<rect x="50" y="192" width="240" height="46" fill="#fff7e0" stroke="#e67e22" />
<text x="170" y="220" text-anchor="middle" font-weight="bold">Unit</text>
<rect x="50" y="256" width="240" height="46" fill="#f3e8fa" stroke="#8e44ad" />
<text x="170" y="284" text-anchor="middle" font-weight="bold">Equipment Module</text>
<rect x="50" y="320" width="240" height="46" fill="#eeeeee" stroke="#555" />
<text x="170" y="348" text-anchor="middle" font-weight="bold">Control Module</text>
<line x1="170" y1="110" x2="170" y2="128" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="170" y1="174" x2="170" y2="192" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="170" y1="238" x2="170" y2="256" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="170" y1="302" x2="170" y2="320" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<rect x="550" y="128" width="240" height="46" fill="#eaf7ee" stroke="#27ae60" />
<text x="670" y="156" text-anchor="middle" font-weight="bold">Procedure</text>
<rect x="550" y="192" width="240" height="46" fill="#fff7e0" stroke="#e67e22" />
<text x="670" y="220" text-anchor="middle" font-weight="bold">Unit Procedure</text>
<rect x="550" y="256" width="240" height="46" fill="#f3e8fa" stroke="#8e44ad" />
<text x="670" y="284" text-anchor="middle" font-weight="bold">Operation</text>
<rect x="550" y="320" width="240" height="46" fill="#eeeeee" stroke="#555" />
<text x="670" y="348" text-anchor="middle" font-weight="bold">Phase</text>
<line x1="670" y1="174" x2="670" y2="192" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="670" y1="238" x2="670" y2="256" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="670" y1="302" x2="670" y2="320" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="290" y1="215" x2="550" y2="215" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<text x="420" y="207" text-anchor="middle" font-size="11" fill="#c0392b">Unit procedure runs on a unit</text>
<line x1="290" y1="343" x2="550" y2="343" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<text x="420" y="335" text-anchor="middle" font-size="11" fill="#c0392b">Phase commands equipment phases</text>
<rect x="50" y="392" width="740" height="56" fill="#fdecea" stroke="#c0392b" />
<text x="420" y="416" text-anchor="middle" font-weight="bold">Separation Principle</text>
<text x="420" y="436" text-anchor="middle" font-size="12">Recipes hold product knowledge; equipment control holds equipment capability and safety logic</text>
</svg>

### Recipe Types

ISA-88 defines four recipe levels, from generic to executable:

| Recipe Type | Defined At | Content | Purpose |
| --- | --- | --- | --- |
| **General recipe** | Enterprise | Raw materials, relative proportions, process stages, independent of site or equipment | Corporate product definition, technology transfer basis |
| **Site recipe** | Site | General recipe adapted to site constraints (local materials, regulations, equipment families) | Site-specific product definition |
| **Master recipe** | Process cell | Recipe tailored to the equipment class of a process cell; includes equipment requirements; scalable | The recipe stored and managed in the batch system |
| **Control recipe** | Batch instance | Copy of the master recipe, scaled and with equipment assigned for one specific batch | The executable recipe for one batch |

Master recipes are the primary managed asset: they are created, reviewed, approved, versioned, and released. A **control recipe** is created when a batch is scheduled or started, binds equipment, and carries actual values and history as the batch runs.

#### Recipe Contents

Each recipe, regardless of type, includes the following categories of information:

1. **Header:** recipe ID, version, product, status (draft, approved, released, obsolete), approval history, batch size limits, effective dates.
2. **Formula:** process inputs (materials and quantities), process parameters (setpoints, times, rates, limits), and process outputs (expected products and by-products, yields).
3. **Equipment requirements:** required unit class or equipment capabilities (for example a jacketed, agitated vessel of 1,000 to 2,000 L, glass-lined, with vacuum), not specific equipment instances.
4. **Recipe procedure:** the procedural sequence (procedure, unit procedures, operations, phases) including branching, parallelism, and conditional logic.
5. **Other information:** safety notes, regulatory references, quality hold points, sampling plans, and administrative data.

**Formula parameters** are classified as:

- **Process inputs:** materials and quantities to be consumed.
- **Process parameters:** values that control how operations are carried out (temperature setpoint, hold time, ramp rate).
- **Process outputs:** products and quantities expected (and, in some systems, reported actuals).

#### Recipe Scaling

Formula quantities are commonly defined for a reference batch size $B_{ref}$ and scaled to the actual batch size $B$:

$$m_i = m_i^{ref}\,\frac{B}{B_{ref}}$$

Some parameters scale linearly (ingredient masses), others do not scale (temperature, pressure, hold time, pH targets) or scale by engineering relationships (for example agitator speed with vessel geometry, heating time with mass and heat transfer area). Scaling rules must be explicit in the recipe, and the equipment's minimum and maximum working volumes constrain valid batch sizes.

**Heat-up time estimate** for a mass $m$ with specific heat $c_p$ heated through $\Delta T$ by a net heat input $Q$ (kW):

$$t_{heat} \approx \frac{m\,c_p\,\Delta T}{Q}$$

For $m = 1000$ kg of a water-dominated mixture ($c_p \approx 4.18$ kJ/kg·K), $\Delta T = 55$ K, and $Q = 150$ kW: $t_{heat} \approx 229{,}900 / 150 \approx 1533$ s, about 25.5 minutes. This ignores vessel and jacket heat capacity and heat losses, and real heat-up depends on heat transfer limits, so it is a first estimate for recipe planning and not a substitute for process data [Inference].

### Equipment Phases and the Phase Interface

An **equipment phase** is the executable control logic in a controller (DCS or PLC) that performs a specific task on a unit or equipment module, for example "Charge Material," "Heat," "Agitate," "Transfer." The batch system's recipe phase sends commands and parameters to the equipment phase and receives states and reports.

**Phase interface (conceptual):**

- **Commands** from the batch engine: Start, Hold, Restart, Stop, Abort, Reset, and (in some implementations) Pause and Resume.
- **Parameters (inputs):** values the recipe passes to the phase (target quantity, setpoint, timeout).
- **States (outputs):** the phase's current state, reported back so the batch engine can sequence.
- **Reports (outputs):** actual values (quantity charged, final temperature, elapsed time).
- **Handshaking:** command and state exchange is defined so that commands are acknowledged and there is no ambiguity about phase status.

#### Phase State Model

ISA-88-aligned systems use a standard state model for phases (and for units in related machine-state guidance). The typical states are:

| State | Type | Meaning |
| --- | --- | --- |
| **Idle** | Wait | Ready to be started |
| **Running** | Acting | Executing normal logic |
| **Complete** | Wait | Normal logic finished; waiting for reset |
| **Pausing / Paused** | Acting / Wait | Temporary suspension by the batch or operator in a way that preserves state (support varies) |
| **Holding / Held** | Acting / Wait | Safe, controlled suspension (for example after an abnormal condition) with defined hold actions |
| **Restarting** | Acting | Resuming from Held to Running |
| **Stopping / Stopped** | Acting / Wait | Orderly termination, ends in Stopped |
| **Aborting / Aborted** | Acting / Wait | Fast termination due to a serious condition, ends in Aborted |

Acting states run logic until the logic finishes; wait states hold until a command arrives. Hold, Stop, and Abort commands are available from the running family of states, and Reset returns Complete, Stopped, or Aborted to Idle. The precise set of states and transitions implemented differs between vendors and configurations, and some systems omit Pausing.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running : START
    Running --> Complete : Logic finished
    Running --> Holding : HOLD
    Holding --> Held : Hold actions finished
    Held --> Restarting : RESTART
    Restarting --> Running : Restart logic finished
    Running --> Stopping : STOP
    Held --> Stopping : STOP
    Stopping --> Stopped : Stop logic finished
    Running --> Aborting : ABORT
    Holding --> Aborting : ABORT
    Held --> Aborting : ABORT
    Stopping --> Aborting : ABORT
    Aborting --> Aborted : Abort logic finished
    Complete --> Idle : RESET
    Stopped --> Idle : RESET
    Aborted --> Idle : RESET
```

**Illustrative Python: phase state model and recipe scaling**

```python
TRANSITIONS = {
    ("Idle", "START"): "Running",
    ("Running", "DONE"): "Complete",
    ("Running", "HOLD"): "Holding",
    ("Holding", "DONE"): "Held",
    ("Held", "RESTART"): "Restarting",
    ("Restarting", "DONE"): "Running",
    ("Running", "STOP"): "Stopping",
    ("Held", "STOP"): "Stopping",
    ("Stopping", "DONE"): "Stopped",
    ("Running", "ABORT"): "Aborting",
    ("Holding", "ABORT"): "Aborting",
    ("Held", "ABORT"): "Aborting",
    ("Stopping", "ABORT"): "Aborting",
    ("Aborting", "DONE"): "Aborted",
    ("Complete", "RESET"): "Idle",
    ("Stopped", "RESET"): "Idle",
    ("Aborted", "RESET"): "Idle",
}

def step(state, command):
    try:
        return TRANSITIONS[(state, command)]
    except KeyError:
        raise ValueError(f"Command {command} not allowed in state {state}")

state = "Idle"
for cmd in ["START", "HOLD", "DONE", "RESTART", "DONE", "DONE", "RESET"]:
    new_state = step(state, cmd)
    print(f"{state} --{cmd}--> {new_state}")
    state = new_state

# Recipe scaling from a reference batch to a target batch size
reference_kg = 1000.0
formula = {"Water": 600.0, "MonomerA": 300.0, "Initiator": 5.0, "Additive": 95.0}

def scale_formula(formula, b_ref, b_target):
    factor = b_target / b_ref
    return {name: qty * factor for name, qty in formula.items()}

scaled = scale_formula(formula, reference_kg, 1500.0)
print()
for name, qty in scaled.items():
    print(f"{name:<10} {qty:7.1f} kg")
print(f"{'Total':<10} {sum(scaled.values()):7.1f} kg")
```

**Output (illustrative):**



```
Idle --START--> Running
Running --HOLD--> Holding
Holding --DONE--> Held
Held --RESTART--> Restarting
Restarting --DONE--> Running
Running --DONE--> Complete
Complete --RESET--> Idle

Water       900.0 kg
MonomerA    450.0 kg
Initiator     7.5 kg
Additive    142.5 kg
Total      1500.0 kg
```

The code shows that illegal commands are rejected by the state model and that proportional scaling preserves the formula's total. Production systems add parameter limits, units of measure, rounding rules for weighing accuracy, and non-scaling parameters.

### Batch Management System Architecture

A batch system is typically organized into functional components, which may reside in one product or be spread across several:

| Component | Function |
| --- | --- |
| **Recipe management and editor** | Create, edit, validate, approve, version, and release master recipes; graphical procedure editors (often based on sequential function charts or similar notation); recipe libraries and reusable operations |
| **Equipment model and configuration** | Define the physical model, unit classes and instances, equipment capabilities, phase classes, phase parameters and reports |
| **Batch scheduler / production planner** | Assign batches to units, schedule orders and campaigns, handle changeovers and cleaning |
| **Batch execution engine (batch server)** | Create control recipes, allocate units, sequence phases, exchange commands and states with controllers, handle exceptions and operator interaction |
| **Equipment arbitration and resource management** | Manage exclusive and shared use of units and equipment modules, avoid conflicts and deadlock |
| **Operator interface** | Batch list, batch overview, phase and unit faceplates, prompts for manual additions and verifications, hold/restart/abort control |
| **Material management** | Material master data, lots, inventory, dispensing and weighing, barcode verification |
| **Batch history and records** | Capture events, parameters, actuals, alarms, operator actions, signatures; generate batch reports and electronic batch records |
| **Integration layer** | Interfaces to ERP, MES, LIMS, historian, and warehouse systems |
| **Controllers (DCS/PLC)** | Run equipment phases, equipment modules, control modules, interlocks, and safety-relevant logic |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 540" width="840" height="540" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Batch Management System Architecture (svg_diagram)</title>
<text x="420" y="24" text-anchor="middle" font-size="16" font-weight="bold">Batch Management System Architecture (svg_diagram)</text>
<rect x="30" y="44" width="780" height="70" fill="#e8eef9" stroke="#34495e" />
<text x="420" y="66" text-anchor="middle" font-weight="bold">Level 4: Enterprise (ERP, Planning, Quality Management)</text>
<text x="420" y="88" text-anchor="middle" font-size="12">Production orders, material master data, product release</text>
<text x="420" y="104" text-anchor="middle" font-size="11">Exchange via ISA-95 / B2MML</text>
<rect x="30" y="134" width="780" height="206" fill="#eaf7ee" stroke="#27ae60" />
<text x="420" y="156" text-anchor="middle" font-weight="bold">Level 3: Batch and Manufacturing Operations</text>
<rect x="50" y="170" width="170" height="70" fill="#ffffff" stroke="#27ae60" />
<text x="135" y="194" text-anchor="middle" font-weight="bold">Recipe Management</text>
<text x="135" y="212" text-anchor="middle" font-size="11">Editor, versioning,</text>
<text x="135" y="226" text-anchor="middle" font-size="11">approval</text>
<rect x="235" y="170" width="170" height="70" fill="#ffffff" stroke="#27ae60" />
<text x="320" y="194" text-anchor="middle" font-weight="bold">Scheduler</text>
<text x="320" y="212" text-anchor="middle" font-size="11">Orders, campaigns,</text>
<text x="320" y="226" text-anchor="middle" font-size="11">changeovers</text>
<rect x="420" y="170" width="170" height="70" fill="#ffffff" stroke="#27ae60" />
<text x="505" y="194" text-anchor="middle" font-weight="bold">Batch Execution</text>
<text x="505" y="212" text-anchor="middle" font-size="11">Control recipes,</text>
<text x="505" y="226" text-anchor="middle" font-size="11">arbitration, sequencing</text>
<rect x="605" y="170" width="185" height="70" fill="#ffffff" stroke="#27ae60" />
<text x="697" y="194" text-anchor="middle" font-weight="bold">Batch History</text>
<text x="697" y="212" text-anchor="middle" font-size="11">Records, reports, e-signatures,</text>
<text x="697" y="226" text-anchor="middle" font-size="11">audit trail</text>
<rect x="50" y="256" width="360" height="66" fill="#ffffff" stroke="#27ae60" />
<text x="230" y="280" text-anchor="middle" font-weight="bold">Material Management</text>
<text x="230" y="300" text-anchor="middle" font-size="11">Lots, inventory, dispensing, barcode verification</text>
<rect x="430" y="256" width="360" height="66" fill="#ffffff" stroke="#27ae60" />
<text x="610" y="280" text-anchor="middle" font-weight="bold">Operator Interface and Integration</text>
<text x="610" y="300" text-anchor="middle" font-size="11">Batch views, prompts, LIMS, historian, warehouse links</text>
<line x1="420" y1="114" x2="420" y2="134" stroke="#333" stroke-width="2" marker-end="url(#c1)" />
<rect x="30" y="360" width="780" height="80" fill="#fff7e0" stroke="#e67e22" />
<text x="420" y="382" text-anchor="middle" font-weight="bold">Levels 1-2: Control Layer (DCS / PLC Controllers)</text>
<text x="420" y="404" text-anchor="middle" font-size="12">Equipment phases, equipment modules, control modules, interlocks, safety logic</text>
<text x="420" y="424" text-anchor="middle" font-size="11">Phase interface: commands, parameters, states, reports</text>
<line x1="420" y1="340" x2="420" y2="360" stroke="#333" stroke-width="2" marker-end="url(#c1)" />
<rect x="30" y="460" width="780" height="60" fill="#eeeeee" stroke="#555" />
<text x="420" y="484" text-anchor="middle" font-weight="bold">Level 0: Process Equipment</text>
<text x="420" y="504" text-anchor="middle" font-size="12">Reactors, mixers, heat exchangers, pumps, valves, scales, instruments</text>
<line x1="420" y1="440" x2="420" y2="460" stroke="#333" stroke-width="2" marker-end="url(#c1)" />
</svg>

### Batch Execution

#### Batch Life Cycle

1. **Order creation:** an order or work request specifies product, quantity, due date, and possibly campaign membership.
2. **Recipe selection and scaling:** the batch system selects an approved master recipe version suitable for the order and scales the formula to the batch size.
3. **Control recipe creation:** a control recipe is instantiated with a batch ID and a lot number.
4. **Equipment allocation:** units are chosen (statically assigned by the scheduler or operator, or dynamically by the system using unit class requirements and availability) and acquired under arbitration rules.
5. **Material verification:** material lots are verified (barcode scan, status, expiry), and weigh/dispense steps are enabled.
6. **Execution:** the engine steps through unit procedures, operations, and phases, sending commands and parameters, receiving states and reports. Parallel branches, loops, and conditions are processed.
7. **Operator interaction:** manual additions, sampling, verifications, and approvals are requested by prompts with signatures where required.
8. **Exception handling:** failures, interlocks, and deviations trigger hold, abort, or recovery logic according to the recipe and operator decisions.
9. **Completion and cleanup:** batch ends, equipment is released, and cleaning or changeover procedures are scheduled.
10. **Record generation and review:** the batch history is compiled into a batch report, reviewed (often review by exception), and released or rejected by quality.

#### Equipment Arbitration

Units and equipment modules are shared among batches. Arbitration policies include:

- **Exclusive use:** only one batch (or one phase) may use the equipment at a time (typical for units).
- **Shared use:** multiple batches may use the equipment concurrently within defined limits (for example a utility header or a shared transfer line).
- **Requests and queuing:** batches request equipment, and requests are granted by priority and arrival order.
- **Deadlock avoidance:** policies such as acquiring all required units before starting, or defined acquisition order, prevent circular waits. Systems differ in how they implement this.

Resource allocation can be **static** (units fixed by the order) or **dynamic** (selected from a pool of units of the required class at run time, which improves utilization but requires clear rules and cleaning status checks).

#### Trains, Paths, and Campaigns

- **Train:** the set of units (and associated equipment) assigned to produce a batch.
- **Path:** the route of material flow between units (for example through a transfer line, selected from several possible lines).
- **Campaign:** a series of batches of the same product run consecutively to reduce changeovers; campaign management also tracks campaign-level quantities and cleaning requirements.

#### Operation Modes

Batches and phases may run in **automatic** mode (the batch system sequences without operator action), **semi-automatic** mode (operator confirmation required at steps), or **manual** mode (the operator commands equipment directly with the batch system tracking or stepping aside). Mode changes and manual actions must be logged in the batch record, because they influence reproducibility and compliance.

### Exception Handling and Recovery

Typical exception classes:

- **Equipment failures:** pump trip, valve fail-to-open, instrument bad quality.
- **Process deviations:** temperature out of range, charge quantity error, pressure excursion.
- **Material issues:** wrong lot, expired material, insufficient inventory.
- **Operator actions:** manual overrides, omitted steps.
- **System failures:** communication loss between batch server and controllers, server failover.

Typical responses:

- **Phase-level handling:** the equipment phase detects the condition and transitions itself to Holding or Aborting, with defined hold actions (for example maintain temperature, stop additions, keep agitation).
- **Recipe-level handling:** the recipe includes exception branches (for example "if charge timeout then hold and prompt operator").
- **Operator recovery options:** restart from Held, skip a step (with authorization), re-run a phase, adjust a parameter within limits, or abort and dispose of the batch.
- **Persistence:** the batch engine saves state so a server restart or failover can resume the batch without losing position. Some systems require operator confirmation to reconcile the engine's view with controller states after a communication outage.

Where hold-and-restart is not process-safe (for example exothermic reactions that cannot pause), the recipe and equipment logic must define safe paths explicitly. Safety functions that protect people, equipment, and the environment belong in independent safety systems (for example Safety Instrumented Systems designed to IEC 61511) and must not depend on the batch system.

### Design Principles and Where Logic Belongs

- **Equipment-centric design:** equipment phases encapsulate equipment-specific logic (interlocks, device sequencing, failure handling, safe states). The recipe contains only product-specific logic (what to do, with which parameters, in what order).
- **Reusable phases:** define a library of phase classes (Charge, Heat, Cool, Agitate, Hold, Transfer, Clean) with parameters, so new recipes reuse tested building blocks.
- **Phase granularity:** phases that are too fine cause excessive communication and complex recipes; phases that are too coarse limit flexibility and make recipes inflexible. A phase typically corresponds to a task an operator would describe as one step.
- **Parameterization:** all values that may change between products (setpoints, quantities, durations) are parameters, not hard-coded in controller logic.
- **State-driven phase logic:** implement the state model consistently, including hold and abort behaviors for every phase.
- **Interlocks remain in the controller:** the batch system cannot override control-level interlocks.
- **Unit and class modeling:** define unit classes (for example "Reactor 1000-2000 L, glass-lined") so recipes can run on any qualified instance.
- **Consistent naming and structure:** standard naming conventions and templates simplify engineering and validation.
- **Testing:** simulate equipment phases and run full batch scenarios (normal, hold, abort, communication loss) in a test environment before release.

### Recipe Lifecycle and Management of Change

Recipe states commonly include **Draft, In Review, Approved, Released (Effective), Obsolete/Archived**. Practices include:

- **Version control:** every edit creates a new version, and executed batches reference an immutable recipe version.
- **Approval workflow:** electronic review and approval by process engineering, quality, and, where relevant, safety, with electronic signatures.
- **Verification and validation:** syntax and consistency checks (for example parameter ranges and unit mismatches), simulation, and trial batches.
- **Access control and segregation of duties:** authors cannot approve their own changes, and permissions differ between viewing, editing, approving, and executing.
- **Change history and audit trail:** all changes recorded with who, when, what, and why.
- **Technology transfer:** moving recipes from development to pilot scale to production uses general and site recipes with scaling studies and equipment capability comparisons.

### Batch Records, Traceability, and Compliance

An **electronic batch record (EBR)** compiles:

- Batch ID, product, recipe ID and version, order reference.
- Equipment used (unit, equipment modules), cleaning status and previous product.
- Material lots consumed (genealogy), quantities (target and actual), and weighing details.
- Phase and operation start and end times, process parameter setpoints and actuals.
- Alarms, events, deviations, manual interventions, and operator comments.
- Samples, laboratory results, and in-process controls.
- Electronic signatures with meaning (performed, verified, approved).
- Calculated results such as yield and cycle time.

**Genealogy and traceability:** forward and backward tracing links finished product lots to raw material lots, equipment, and process conditions, supporting recalls and investigations.

**Regulatory considerations (regulated industries):** electronic records and signatures follow requirements such as 21 CFR Part 11 and EU GMP Annex 11, computerized system validation following GAMP 5 principles, and data integrity expectations such as ALCOA+ (attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring, available). **Review by exception** focuses quality reviewers on deviations and alarms instead of reading every data point, which depends on validated exception detection. Applicability depends on the product, jurisdiction, and regulatory status [verify with local requirements].

### Performance Metrics and Capacity Planning

**Overall yield** of a batch:

$$Y = \frac{m_{product,actual}}{m_{product,theoretical}} \times 100\%$$

**Material balance** closure for a batch (including losses and accumulation):

$$\sum m_{in} - \sum m_{out} = \Delta m_{accumulated}$$

**Cycle time in a multi-unit train.** For a train of units in sequence with stage occupation times $t_u$, and no additional blocking or waiting, steady-state throughput is limited by the slowest (bottleneck) stage:

$$T_{cycle} = \max_u \, t_u$$

**Unit utilization:**

$$U_u = \frac{t_u}{T_{cycle}}$$

**Annual batch capacity** for operating hours $H$ and batch size $B$:

$$N_{batches} = \frac{H}{T_{cycle}}, \qquad P_{annual} = B \cdot N_{batches}$$

**Example:** a train with reactor 8 h, crystallizer 6 h, and dryer 5 h per batch, batch size 1,500 kg, and 8,000 operating hours per year has $T_{cycle} = 8$ h (the reactor is the bottleneck), so $N_{batches} = 1000$ and $P_{annual} = 1.5 \times 10^{6}$ kg. Utilization of the crystallizer is $6/8 = 75\%$ and of the dryer is $5/8 = 62.5\%$. Real capacity is lower because of cleaning and changeover times, failures, waiting for approvals or laboratory results, and scheduling constraints, so such formulas give an upper bound [Inference].

Other KPIs: right-first-time rate, batch cycle time distribution, equipment utilization, changeover and cleaning time, deviation rate per batch, number of manual interventions, schedule adherence, and energy or material consumption per batch.

### Batch Analytics

- **Batch trajectory comparison (golden batch):** align batch trajectories by phase or by dynamic time warping and compare with reference envelopes.
- **Multiway statistical models:** multiway PCA and PLS applied to batch data (unfolded batch-wise or variable-wise) to detect abnormal batches early and relate process variables to quality. Model validity depends on well-aligned, representative training batches [Inference].
- **Soft sensors:** models inferring unmeasured quality attributes from online variables.
- **Root-cause analysis:** correlate deviations with equipment, material lots, operators, or environmental conditions through genealogy-enabled queries.
- **Continuous improvement:** use analytics to tighten recipe parameters, shorten phases, and increase yield, with changes controlled through the recipe change process.

### Integration With MES, ERP, and Industry 4.0

- **ISA-95 integration:** production schedules, performance results, and material definitions are exchanged between enterprise and manufacturing operations; B2MML (an XML implementation of ISA-95 models) is commonly used. Using ISA-88 and ISA-95 together is covered in ISA technical guidance (ISA-TR88.95.01).
- **BatchML:** an XML schema family for ISA-88 data, used for recipe and batch record exchange in some environments.
- **LIMS and quality systems:** sample requests, results, and release decisions linked to batch steps and hold points.
- **Historian:** process data for the batch is time-aligned with batch context (batch ID, phase) so trend analysis can be performed per batch and per phase.
- **Modular production (MTP):** process modules described with the Module Type Package (VDI/VDE/NAMUR 2658) expose services, which are analogous to equipment phases, to a process orchestration layer that executes recipes across modules. This approach aims at faster plant reconfiguration, and tooling maturity varies [Inference].
- **Digital twin and simulation:** recipes are tested on simulated plants to verify sequencing and timing before use on real equipment.
- **Cloud and analytics platforms:** batch records and trajectories shared with cloud analytics through governed, secured interfaces.
- **PackML relationship:** ISA-TR88.00.02 (machine and unit states) and PackML apply a related state model to discrete packaging machines, enabling consistent state reporting at the machine level.

### Cybersecurity and Validation

- **Access control:** unique user accounts, role-based permissions (operator, supervisor, recipe author, approver, administrator), enforced segregation of duties, and authority levels for critical actions.
- **Network segmentation:** batch servers in the operations zone, with controlled connections to controllers and the enterprise per IEC 62443 zones and conduits.
- **Data integrity controls:** protected audit trails, tamper-evident storage, time synchronization, and secured backups with tested restoration.
- **Change control:** controlled changes to software, configuration, recipes, and phase logic with impact assessment and re-testing.
- **Validation:** documented requirements, specifications, risk assessments, test protocols (installation, operational, performance qualification), traceability matrices, and periodic review in regulated environments.
- **Availability:** redundant batch servers and database, failover tests, and procedures for batch recovery after outages.

### Example: Batch Reactor Recipe

**Scenario:** A specialty polymer is produced in a 2,000 L jacketed reactor at a reference batch size of 1,000 kg. The process: charge water, charge monomer, charge additive, heat to 75 °C, add initiator, hold for 120 minutes, cool to 35 °C, and transfer to a holding tank.

**Recipe structure (illustrative):**

| Level | Element | Parameters |
| --- | --- | --- |
| Procedure | MAKE_POLYMER_A |  |
| Unit procedure | REACTION (on unit class Reactor) |  |
| Operation | CHARGE |  |
| Phase | ADD_WATER | Target 600 kg, tolerance ±1 % |
| Phase | ADD_MONOMER | Target 300 kg, rate max 40 kg/min |
| Phase | ADD_ADDITIVE | Target 95 kg, manual verification of lot |
| Operation | REACT |  |
| Phase | HEAT | Setpoint 75 °C, ramp max 2 °C/min, agitator 80 rpm |
| Phase | ADD_INITIATOR | Target 5 kg, time window 10 min |
| Phase | HOLD_TEMP | 75 °C ± 1 °C, duration 120 min |
| Operation | COOL |  |
| Phase | COOL_DOWN | Setpoint 35 °C, ramp max 1.5 °C/min |
| Unit procedure | TRANSFER (on unit class Hold Tank) |  |
| Phase | TRANSFER_OUT | Source reactor, destination tank, flow rate limit, final weight check |

**Illustrative master recipe definition (generic pseudo-configuration, not tied to a vendor):**

```yaml
master_recipe:
  id: MR-POLYMER-A
  version: "3.2"
  status: released
  product: "Polymer A"
  batch_size: {min_kg: 500, reference_kg: 1000, max_kg: 1800}
  approvals:
    - {role: process_engineer, user: "jdoe", date: "2026-09-02"}
    - {role: quality, user: "asmith", date: "2026-09-03"}
  equipment_requirements:
    - unit_class: Reactor_1000_2000L
      capabilities: [jacketed, agitated, glass_lined, vacuum]
    - unit_class: HoldTank
  formula:
    inputs:
      - {material: Water,     qty_kg: 600.0, scales: true,  tolerance_pct: 1.0}
      - {material: MonomerA,  qty_kg: 300.0, scales: true,  tolerance_pct: 0.5}
      - {material: Initiator, qty_kg: 5.0,   scales: true,  tolerance_pct: 1.0}
      - {material: Additive,  qty_kg: 95.0,  scales: true,  tolerance_pct: 1.0}
    parameters:
      - {name: ReactionTemp_C, value: 75.0, scales: false}
      - {name: HoldTime_min,   value: 120,  scales: false}
      - {name: CoolTemp_C,     value: 35.0, scales: false}
    outputs:
      - {material: PolymerA, expected_yield_pct: 97.0}
  procedure:
    unit_procedures:
      - name: REACTION
        unit_class: Reactor_1000_2000L
        operations:
          - name: CHARGE
            phases: [ADD_WATER, ADD_MONOMER, ADD_ADDITIVE]
          - name: REACT
            phases:
              - {phase: HEAT, params: {setpoint_C: "${ReactionTemp_C}", ramp_C_per_min: 2.0}}
              - {phase: ADD_INITIATOR, params: {window_min: 10}}
              - {phase: HOLD_TEMP, params: {setpoint_C: "${ReactionTemp_C}", duration_min: "${HoldTime_min}"}}
          - name: COOL
            phases:
              - {phase: COOL_DOWN, params: {setpoint_C: "${CoolTemp_C}", ramp_C_per_min: 1.5}}
      - name: TRANSFER
        unit_class: HoldTank
        operations:
          - name: TRANSFER_PRODUCT
            phases: [TRANSFER_OUT]
  exceptions:
    - when: "HOLD_TEMP deviation > 3 C for 5 min"
      action: hold_batch_and_prompt_operator
  quality:
    hold_points:
      - {after_phase: HOLD_TEMP, sample: viscosity, release_by: lab_supervisor}
```

The structure is illustrative. Actual recipes are created in the batch system's recipe editor and stored in its own format.

**Illustrative phase interface definition for HEAT (generic pseudo-configuration):**

```yaml
phase_class: HEAT
parameters:
  - {name: setpoint_C,     type: real, range: [20, 120], unit: "degC"}
  - {name: ramp_C_per_min, type: real, range: [0.1, 5.0], unit: "degC/min"}
reports:
  - {name: final_temp_C,   type: real, unit: "degC"}
  - {name: elapsed_s,      type: real, unit: "s"}
commands: [START, HOLD, RESTART, STOP, ABORT, RESET]
states: [Idle, Running, Complete, Holding, Held, Restarting, Stopping, Stopped, Aborting, Aborted]
hold_actions:
  - "Maintain current temperature setpoint"
  - "Keep agitator running"
abort_actions:
  - "Set jacket valves to safe position"
  - "Stop additions"
```

### Common Design Pitfalls

- Embedding product logic in controller code, which defeats the separation of recipe and equipment and makes changes costly and error-prone.
- Embedding equipment logic and interlocks in recipes, which hides safety-relevant behavior in a layer that is edited frequently.
- Phases that lack well-defined Hold, Stop, and Abort behavior, leaving equipment in unsafe or ambiguous states.
- Phase granularity mismatched to the process (too fine or too coarse).
- No unit class modeling, so every recipe is bound to specific equipment instances.
- Ignoring non-scaling parameters when scaling batch sizes.
- Weak recipe version control, allowing batches to run on unapproved or modified recipes.
- Relying on the batch server for safety or protective functions.
- No tested recovery path for communication loss or server failover during an active batch.
- Insufficient material verification and lot tracking, leaving genealogy gaps.
- Overlooking cleaning and changeover in scheduling and capacity calculations.
- Batch records that cannot be reviewed efficiently, producing long review delays before release.
- Inadequate operator training on exceptions, manual modes, and recovery procedures.

### Standards and References

- ANSI/ISA-88.00.01 (IEC 61512-1): Batch Control, Part 1: Models and Terminology.
- ANSI/ISA-88.00.02 (IEC 61512-2): Data Structures and Guidelines for Languages.
- ANSI/ISA-88.00.03 (IEC 61512-3): General and Site Recipe Models and Representation.
- ANSI/ISA-88.00.04 (IEC 61512-4): Batch Production Records.
- ISA-TR88.00.02: Machine and Unit States (PackML-related state model).
- ISA-TR88.95.01: Using ISA-88 and ISA-95 together.
- ISA-95 / IEC 62264 and B2MML: enterprise-control system integration.
- BatchML: XML schemas for ISA-88 data exchange.
- IEC 61131-3: programming languages, including Sequential Function Chart often used for phase logic.
- IEC 61511 and IEC 61508: functional safety.
- IEC 62443: industrial cybersecurity.
- 21 CFR Part 11 and EU GMP Annex 11: electronic records and signatures (regulated industries).
- ISPE GAMP 5: risk-based approach to computerized system validation.
- VDI/VDE/NAMUR 2658: Module Type Package and modular automation.
- NAMUR NE 33 and related user guidance on requirements for batch systems.

### Conclusion

Recipe and batch management systems enable flexible, repeatable, and traceable multi-product production by applying the ISA-88 models. The physical model describes equipment (process cell, unit, equipment module, control module), the procedural model decomposes recipes (procedure, unit procedure, operation, phase), and the recipe hierarchy (general, site, master, control) manages product knowledge from corporate definition to a single executable batch. The batch system coordinates recipes with equipment through a well-defined phase interface and state model while controllers retain equipment logic, interlocks, and safe-state behavior. Robust designs combine reusable equipment phases, parameterized and version-controlled recipes, equipment arbitration, defined exception handling, secure and validated operation, complete electronic batch records with genealogy, and integration with MES, quality, and analytics. Capacity formulas, scaling rules, and performance figures in this reference are planning-level estimates, and the exact features and terminology of specific batch products vary by vendor and version.

**Related Topics**

- ISA-88 phase logic design patterns and state model implementation in IEC 61131-3
- Recipe scaling, equipment capability matching, and technology transfer
- Batch scheduling, campaign planning, and changeover optimization
- Equipment arbitration, unit allocation, and deadlock avoidance
- Electronic batch records, review by exception, and data integrity (ALCOA+)
- 21 CFR Part 11, EU GMP Annex 11, and GAMP 5 validation
- ISA-95 and ISA-88 integration, B2MML, and BatchML
- Batch analytics, golden batch, and multiway PCA/PLS monitoring
- Modular plants and Module Type Package (MTP) orchestration
- Material management, weigh-and-dispense, and lot genealogy
- Cleaning-in-place (CIP) sequencing as a batch process
- PackML and ISA-TR88.00.02 machine state models