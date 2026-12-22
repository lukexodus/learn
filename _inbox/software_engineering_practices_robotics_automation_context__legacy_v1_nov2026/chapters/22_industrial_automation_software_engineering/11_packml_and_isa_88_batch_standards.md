## PackML and ISA 88 Batch Standards


ISA-88 (ANSI/ISA-88, IEC 61512) and PackML (ISA-TR88.00.02, maintained with the OMAC organization) are complementary standards for structuring industrial control software. ISA-88 defines models and terminology for batch manufacturing: how physical equipment is organized, how recipes are separated from equipment, and how procedures execute on that equipment. PackML defines a standard set of machine modes, states, commands, and data tags (PackTags) for machine and unit control, originally for packaging and now common in discrete and continuous machinery. PackML's state model is derived from the ISA-88 procedural state concept.

This reference covers the standards landscape, the ISA-88 physical, procedural, process, and recipe models, the equipment-phase state model, allocation and arbitration, the PackML mode and state model, PackTags, OEE, line integration, a mapping between the two standards, IEC 61131-3 Structured Text (ST) implementations, MES integration, testing, and design guidance. Standard editions, vendor library names, and platform syntax change over time and differ between CODESYS, TwinCAT 3, Siemens TIA Portal, and Rockwell Studio 5000, so verify against the current standard text and your runtime documentation.

---

### Standards Landscape

| Standard | Title / Scope | Notes |
| --- | --- | --- |
| ANSI/ISA-88.00.01 (IEC 61512-1) | Batch Control Part 1: Models and terminology | Physical model, procedural control model, process model, recipe types, equipment control |
| ANSI/ISA-88.00.02 (IEC 61512-2) | Part 2: Data structures and guidelines for languages | Recipe and data-exchange structures |
| ANSI/ISA-88.00.03 | Part 3: General and site recipe models and representation | Recipes above the process-cell level |
| ANSI/ISA-88.00.04 | Part 4: Batch production records | Batch history content and structure |
| ISA-88.00.05 | Part 5: Implementation models and terminology for modular equipment control | [Unverified: publication status and edition; confirm before citing] |
| ANSI/ISA-TR88.00.02 | Machine and unit states: an implementation example of ISA-88 | The PackML state model and mode definitions; technical report, not a normative standard |
| OMAC PackML Implementation Guide | PackTags, mode and state implementation guidance | Defines tag structures and conventions; versions vary |
| ISA-95 (IEC 62264) | Enterprise-control system integration | Levels and information exchange between MES/ERP and control |

**Distinction.** ISA-88 is a framework of models for *batch process control*, centered on recipes that drive reusable equipment. PackML is a *machine behavior template*, centered on a state machine and a data interface. They are not alternatives for the same problem, and a plant can use both at different levels.

---

### ISA-88 Fundamentals

ISA-88 rests on three separations:

1. **Product definition from equipment capability.** Recipes describe *what* to make and how, while equipment describes *what it can do*. A recipe can run on different equipment that offers the same capability, which is equipment independence.
2. **Procedural control from basic control.** Sequencing, coordination, and regulation are organized in distinct layers.
3. **Modularity.** Equipment and procedural elements are decomposed into reusable pieces with defined interfaces.

#### Physical Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="100%" role="img" aria-label="ISA-88 physical and procedural models">
<title>ISA-88 Physical and Procedural Models (svg_diagram)</title>
<rect x="0" y="0" width="800" height="450" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">ISA-88 Physical and Procedural Models (svg_diagram)</text>
<text x="190" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Physical Model</text>
<text x="610" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Procedural Control Model</text>
<rect x="40" y="64" width="300" height="42" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="190" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Enterprise (business level)</text>
<rect x="40" y="116" width="300" height="42" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="190" y="142" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Site (business level)</text>
<rect x="40" y="168" width="300" height="42" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="190" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Area (business level)</text>
<rect x="40" y="220" width="300" height="42" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="190" y="246" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Process Cell</text>
<rect x="40" y="272" width="300" height="42" rx="6" fill="#e0e7ff" stroke="#4338ca" stroke-width="1.5" />
<text x="190" y="298" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Unit</text>
<rect x="40" y="324" width="300" height="42" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="190" y="350" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Equipment Module</text>
<rect x="40" y="376" width="300" height="42" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="190" y="402" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Control Module</text>
<rect x="460" y="116" width="300" height="42" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="610" y="142" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Procedure</text>
<rect x="460" y="168" width="300" height="42" rx="6" fill="#e0e7ff" stroke="#4338ca" stroke-width="1.5" />
<text x="610" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Unit Procedure</text>
<rect x="460" y="220" width="300" height="42" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="610" y="246" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Operation</text>
<rect x="460" y="272" width="300" height="42" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="610" y="298" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Phase</text>
<line x1="610" y1="158" x2="610" y2="166" stroke="#444444" stroke-width="2" marker-end="url(#arr88)" />
<line x1="610" y1="210" x2="610" y2="218" stroke="#444444" stroke-width="2" marker-end="url(#arr88)" />
<line x1="610" y1="262" x2="610" y2="270" stroke="#444444" stroke-width="2" marker-end="url(#arr88)" />
<rect x="460" y="344" width="300" height="56" rx="6" fill="#fde2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="610" y="368" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Equipment Phase</text>
<text x="610" y="388" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Implemented in a Unit or Equipment Module</text>
<line x1="610" y1="314" x2="610" y2="342" stroke="#444444" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr88)" />
<text x="702" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">executed by</text>
<text x="400" y="440" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Recipe procedural elements (right) run on physical equipment (left) through equipment phases</text>
</svg>

| Level | Definition | Typical Example |
| --- | --- | --- |
| Enterprise, Site, Area | Business and geographic levels; outside the scope of batch control proper | Company, plant, production building |
| Process Cell | Logical grouping of units and associated equipment that produces one or more batches | A reactor suite with shared utilities |
| Unit | Collection of equipment modules and control modules that carries out major processing activities; commonly acts on one batch at a time | Reactor, mixer, blender, filler |
| Equipment Module | Functional group of equipment carrying out a finite set of activities; may belong to a unit or be shared | Dosing station, heating loop, vacuum system |
| Control Module | Lowest grouping that performs basic control on one device or small device group | On/off valve with limit switches, motor, PID loop |

#### Procedural Control Model

| Level | Meaning | Example |
| --- | --- | --- |
| Procedure | The strategy for producing a batch in a process cell | Make Product A |
| Unit Procedure | An ordered set of operations executed within a single unit | Reactor unit procedure |
| Operation | An independent processing activity composed of phases | Charge and React |
| Phase | The lowest procedural element accomplishing a small, finite task; the link between recipe and equipment | Add Ingredient, Agitate, Heat |

A *recipe phase* is the recipe-side reference to a task with parameters. An *equipment phase* is the equipment-side implementation that executes that task. The batch system's job is to bind each recipe phase to an equipment phase on allocated equipment.

#### Process Model

The process model is a hierarchy that describes the chemistry or physical transformation independent of equipment: Process → Process Stage → Process Operation → Process Action. Recipes translate this process description into procedural elements.

#### Recipe Types

| Recipe Type | Scope | Equipment Dependence | Typical Content |
| --- | --- | --- | --- |
| General recipe | Enterprise-level product knowledge | Independent of site and equipment | Raw materials, general process description |
| Site recipe | Site-specific, derived from a general recipe | Independent of specific equipment | Local materials, site constraints |
| Master recipe | Process-cell-specific, expressed against equipment classes | Equipment-dependent | Procedure, formula, equipment requirements |
| Control recipe | One specific batch, an instance of a master recipe | Bound to allocated equipment | Scaled quantities, batch ID, actual equipment |

**Recipe contents** (per ISA-88): header (identification, version, status), formula (process inputs, process parameters, process outputs), equipment requirements, the recipe procedure, and other information such as safety or regulatory data.

**Master recipe example** (illustrative structure, not a normative format):

```plaintext
recipe:
  header:
    id: RCP-2210
    version: "3"
    product: "Syrup Base 12 Brix"
    type: master
  formula:
    inputs:
      - { name: Water, qty: 800, uom: kg }
      - { name: Sugar, qty: 120, uom: kg }
    parameters:
      - { name: MixSpeed, value: 60, uom: rpm }
      - { name: MixTime, value: 600, uom: s }
    outputs:
      - { name: SyrupBase, qty: 920, uom: kg }
  equipment_requirements:
    - { class: MixTank, min_volume_l: 1000, material: SS316 }
  procedure:
    unit_procedure: Mix
    operations:
      - name: Charge
        phases:
          - { phase: AddWater, params: { Target_kg: 800 } }
          - { phase: AddSugar, params: { Target_kg: 120 } }
      - name: Blend
        phases:
          - { phase: Agitate, params: { Speed_rpm: 60, Time_s: 600 } }
```

The recipe names an equipment *class* (`MixTank`), not a specific tank. The batch system selects an available unit of that class at allocation time.

#### Equipment Control and Equipment Entities

ISA-88 describes three kinds of equipment control, which exist within equipment entities:

- **Basic control**: regulatory and discrete control of devices (interlocks, PID, valve sequencing).
- **Procedural control**: execution of equipment phases, which carry out recipe tasks.
- **Coordination control**: allocation, arbitration, and sequencing among equipment entities, including unit supervision and handling of shared resources.

#### Equipment Phase State Model

Procedural elements have a defined state set so a batch manager can command them uniformly. A commonly used set from ISA-88 Part 1 is Idle, Running, Complete, Pausing, Paused, Holding, Held, Restarting, Stopping, Stopped, Aborting, and Aborted. Commands typically include Start, Hold, Restart, Stop, Abort, and Reset, plus Pause and Resume where pausing states are used.

| State | Type | Meaning |
| --- | --- | --- |
| Idle | Waiting | Ready to start |
| Running | Acting | Normal execution of the phase logic |
| Complete | Waiting | Normal end reached |
| Holding | Acting | Orderly suspension of the normal sequence |
| Held | Waiting | Suspended; awaiting Restart, Stop, or Abort |
| Restarting | Acting | Preparing to resume from Held |
| Stopping | Acting | Orderly stop, preserving ability to inspect |
| Stopped | Waiting | Stop complete; awaiting Reset |
| Aborting | Acting | Fast stop to a safe condition |
| Aborted | Waiting | Abort complete; awaiting Reset |

Acting states run logic and end on completion of that logic; waiting states hold until a command arrives.

#### Allocation and Arbitration

Equipment used by only one procedural element at a time is an **exclusive-use resource**.

- **Allocation**: assigning a unit (or other resource) to a batch at the appropriate point in recipe execution.
- **Arbitration**: resolving competing requests for a shared resource, such as one equipment module requested by two units. Policies include first-come-first-served, priority, or queue order.
- **Ownership** is recorded so that only the current owner can command the resource, and release occurs on completion or fault handling.

#### Batch Production Records (Part 4)

A batch record is the permanent history of a batch: recipe identification and version, equipment used, material quantities and lot IDs, parameter values and reports, alarms and events, operator actions with timestamps, and electronic signatures where regulated. In regulated industries, requirements such as FDA 21 CFR Part 11 and GAMP 5 practices affect how these records are generated, secured, and validated.

---

### PackML

#### Purpose and Scope

PackML provides a consistent operating behavior and data interface across machines from different vendors in a line. It standardizes:

1. **Modes**: how the machine is operated.
2. **States**: what the machine is doing.
3. **Commands**: what drives transitions.
4. **PackTags**: a naming and structure convention for command, status, and administrative data.

The benefit is that an operator, a line controller, or an MES can interact with any compliant machine in the same way and collect comparable state and count data for OEE.

#### Modes

A **mode** determines which behaviors the machine is configured to perform and how states are implemented within them.

| Mode | Value | Typical Purpose |
| --- | --- | --- |
| Producing | 1 | Normal automatic production |
| Maintenance | 2 | Technician-oriented operation, for example with safe-limited motion |
| Manual | 3 | Manual operation of individual machine functions |
| Changeover, Clean, Set Up, and user-defined | 4 and above | [Unverified: numbering of additional modes varies between implementation guide versions; confirm against the version you adopt] |

Mode changes are usually permitted only in selected stable states, such as Stopped or Aborted. This is an implementation policy, so confirm it against your adopted guide.

#### State Model

PackML defines 17 states: 6 waiting states (Stopped, Idle, Complete, Held, Suspended, Aborted) and 11 acting states (Resetting, Starting, Execute, Completing, Holding, Unholding, Suspending, Unsuspending, Stopping, Aborting, Clearing).

```mermaid
stateDiagram-v2
    [*] --> Aborted : power-up (implementation choice)
    Stopped --> Resetting : Reset
    Resetting --> Idle : SC
    Idle --> Starting : Start
    Starting --> Execute : SC
    Execute --> Completing : SC
    Completing --> Complete : SC
    Complete --> Resetting : Reset
    Execute --> Holding : Hold
    Holding --> Held : SC
    Held --> Unholding : Unhold
    Unholding --> Execute : SC
    Execute --> Suspending : Suspend
    Suspending --> Suspended : SC
    Suspended --> Unsuspending : Unsuspend
    Unsuspending --> Execute : SC
    state "Any state except Stopped, Stopping, Aborting, Aborted, Clearing" as AnyStop
    AnyStop --> Stopping : Stop
    Stopping --> Stopped : SC
    state "Any state except Aborting, Aborted" as AnyAbort
    AnyAbort --> Aborting : Abort
    Aborting --> Aborted : SC
    Aborted --> Clearing : Clear
    Clearing --> Stopped : SC
```

SC means *State Complete*, an internal event generated when an acting state has finished its work.

| State | Type | Description |
| --- | --- | --- |
| Stopped | Waiting | Controlled stop complete; machine powered and awaiting Reset |
| Resetting | Acting | Prepares machine for production: homing, clearing latched conditions |
| Idle | Waiting | Reset complete; ready to start |
| Starting | Acting | Brings the machine to a producing condition (ramping drives, priming) |
| Execute | Acting | Normal production; behavior depends on the mode |
| Completing | Acting | Normal end of production: clearing product, finishing the order |
| Complete | Waiting | Production finished; awaiting Reset |
| Holding | Acting | Machine-internal pause in progress |
| Held | Waiting | Paused because of a machine-internal condition or local operator request |
| Unholding | Acting | Preparing to resume from Held |
| Suspending | Acting | Pausing because of an external process condition |
| Suspended | Waiting | Waiting on external conditions, for example starved or blocked |
| Unsuspending | Acting | Preparing to resume from Suspended |
| Stopping | Acting | Controlled stop of the machine |
| Aborting | Acting | Fastest possible stop to a safe condition after a serious fault |
| Aborted | Waiting | Abort complete; machine awaiting Clear |
| Clearing | Acting | Clears the fault conditions that caused the abort |

#### Commands and Valid Transitions

| Command | Valid From | Result |
| --- | --- | --- |
| Reset | Stopped, Complete | Resetting |
| Start | Idle | Starting |
| Stop | Any state except Stopped, Stopping, Aborting, Aborted, Clearing | Stopping |
| Hold | Execute | Holding |
| Unhold | Held | Unholding |
| Suspend | Execute | Suspending |
| Unsuspend | Suspended | Unsuspending |
| Abort | Any state except Aborting, Aborted | Aborting |
| Clear | Aborted | Clearing |
| State Complete | Acting states (internal) | Next state per the diagram |

The valid-source sets above reflect the commonly published state-command matrix. Confirm them against the edition and implementation guide you adopt, since refinements such as the availability of Hold in additional states can differ.

#### Stop, Abort, and Emergency Stop

| Aspect | Stop | Abort | Emergency Stop |
| --- | --- | --- | --- |
| Intent | Orderly, controlled shutdown | Fastest safe shutdown after a serious condition | Safety function removing hazardous energy |
| Typical trigger | Operator, line controller, minor fault | Critical fault, safety event | Operator pressing the E-stop device |
| Implemented by | PackML state logic | PackML state logic | Certified safety circuit or safety PLC |
| Product handling | Product may be cleared in an orderly way | Product handling is secondary | Not applicable |

PackML's Abort is a *process-level* response, not a safety function. A safety-rated emergency stop acts independently through the safety layer, and the PackML logic typically observes the result and transitions to Aborting. Safety functions must meet the integrity requirements of IEC 61508 or ISO 13849-1 through certified safety devices and programs.

#### Hold Versus Suspend

- **Hold** is machine-internal. The cause lies inside this machine or is a local request (for example, a local operator hold, or a minor condition at the machine).
- **Suspend** is caused by conditions outside the machine, such as upstream starvation or downstream blockage.

This distinction matters for downtime analysis. Held time is attributed to the machine, while Suspended time is attributed to the surrounding line or process.

#### PackTags

PackTags are named data structures, organized into three groups, that expose control and information in a consistent way. The set below is a simplified representation, since exact tag names, array sizes, and sub-structures depend on the implementation guide version.

| Group | Representative Tags | Purpose |
| --- | --- | --- |
| Command | `UnitMode`, `UnitModeChangeRequest`, `CntrlCmd`, `CmdChangeRequest`, `MachSpeed`, `MaterialInterlock` | Orders from an operator, line controller, or MES |
| Status | `UnitModeCurrent`, `StateCurrent`, `MachSpeed`, `CurMachSpeed`, `EquipmentInterlock` (blocked, starved) | Current machine condition for HMI, SCADA, and MES |
| Admin | `StateCurrentTime`, `StateCumulativeTime[]`, `ModeCumulativeTime[]`, `StopReason`, `Alarm` and alarm history, `ProdConsumedCount`, `ProdProcessedCount`, `ProdDefectiveCount`, `MachDesignSpeed` | Diagnostics, counts, and state-time accounting |

The command interface uses *change request* handshakes: the commander sets the value, then pulses the corresponding change-request flag, and the machine acts on the rising edge.

#### OEE from State Time and Counts

State time and counts feed Overall Equipment Effectiveness:

$$A = \frac{T_{run}}{T_{planned}} \qquad P = \frac{t_{ideal}\,N_{total}}{T_{run}} \qquad Q = \frac{N_{good}}{N_{total}}$$



$$OEE = A \times P \times Q$$

where $T_{run}$ is the time producing (typically time in Execute), $T_{planned}$ is planned production time, $t_{ideal}$ is the ideal cycle time per unit, $N_{total}$ is total units produced, and $N_{good}$ is good units.

**Example**: a shift has $T_{planned} = 480$ min and $T_{run} = 400$ min in Execute. The ideal cycle time is $0.05$ min per unit, with $N_{total} = 7200$ and $N_{good} = 6840$. Then $A = 400/480 = 0.833$, $P = (0.05 \times 7200)/400 = 0.90$, and $Q = 6840/7200 = 0.95$.

**Output**: $OEE = 0.833 \times 0.90 \times 0.95 \approx 0.7125$, or about 71.3 percent.

A typical (site-policy dependent) classification of state time:

| State Group | Typical Classification |
| --- | --- |
| Execute | Run time |
| Holding, Held, Unholding | Machine-attributed stoppage |
| Suspending, Suspended, Unsuspending | Externally attributed wait (starved or blocked) |
| Stopping, Stopped, Aborting, Aborted, Clearing, Resetting | Downtime or recovery |
| Idle, Starting, Completing, Complete | Non-producing or transitional time |

Classification rules are a site decision, so document them consistently.

#### Line Integration

A line controller coordinates multiple PackML machines:

- Machines are commanded through the same mode and command interface, which removes per-vendor translation.
- The line state can be derived from machine states (for example, the line is Execute when all machines are Execute).
- A fault on one machine can drive Suspend on neighbors that become starved or blocked, using the interlock status tags.
- Start and stop sequencing commonly starts downstream machines first and stops upstream machines first, so that product is not fed into a machine that is not ready.

---

### Mapping PackML and ISA-88

PackML's state model descends from the ISA-88 procedural state concept, with additional states for machine operation. The mapping below is approximate and not normative.

| ISA-88 Procedural State | Nearest PackML State(s) | Comment |
| --- | --- | --- |
| Idle | Idle | Equivalent role |
| Running | Starting, Execute, Completing | PackML splits start-up, production, and wind-down |
| Complete | Complete | Equivalent role |
| Holding, Held, Restarting | Holding, Held, Unholding | Restart is named Unhold in PackML |
| Pausing, Paused | Suspending, Suspended | [Inference: similar but not identical meaning; Suspended is tied to external conditions] |
| Stopping, Stopped | Stopping, Stopped | Equivalent role |
| Aborting, Aborted | Aborting, Aborted | Equivalent role |
| Reset command returning to Idle | Resetting, Clearing | PackML adds explicit acting states for preparation and fault clearing |

#### Key Differences

| Aspect | ISA-88 | PackML |
| --- | --- | --- |
| Primary domain | Batch process plants | Machines and units, especially packaging |
| Driver | Recipes composed of phases | Operator, line controller, and machine modes |
| Granularity | Hierarchical physical and procedural models | One machine or unit state model plus tag set |
| Product change | New recipe or control recipe | Product data and parameters in tags |
| Emphasis | Equipment independence, allocation, records | Behavior consistency, OEE data, line interoperability |

#### Combined Architectures

1. **PackML only**: discrete packaging line where machines run continuously and product variation is handled by parameter sets. No batch recipes are needed.
2. **ISA-88 only**: process plant with batch reactors, where phases carry their own state model and a batch manager sequences them.
3. **Hybrid**: a process cell makes a product under ISA-88 control and hands material to packaging machines under PackML control. The MES or order system links the two through ISA-95 style exchanges of orders, material, and results.
4. **Hybrid on one skid**: a skid exposes a PackML unit-level mode and state for operators and OEE, while internal sequencing uses ISA-88 style equipment phases.

---

### Implementation in IEC 61131-3

#### PackML Types

State and command numbering below follows the widely used PackTags numbering convention. Confirm the numbering against the implementation guide you adopt.

```iecst
TYPE E_PmlState :
(
    PML_UNDEFINED    := 0,
    PML_CLEARING     := 1,
    PML_STOPPED      := 2,
    PML_STARTING     := 3,
    PML_IDLE         := 4,
    PML_SUSPENDED    := 5,
    PML_EXECUTE      := 6,
    PML_STOPPING     := 7,
    PML_ABORTING     := 8,
    PML_ABORTED      := 9,
    PML_HOLDING      := 10,
    PML_HELD         := 11,
    PML_UNHOLDING    := 12,
    PML_SUSPENDING   := 13,
    PML_UNSUSPENDING := 14,
    PML_RESETTING    := 15,
    PML_COMPLETING   := 16,
    PML_COMPLETE     := 17
) UINT;
END_TYPE

TYPE E_PmlCmd :
(
    PMC_UNDEFINED := 0,
    PMC_RESET     := 1,
    PMC_START     := 2,
    PMC_STOP      := 3,
    PMC_HOLD      := 4,
    PMC_UNHOLD    := 5,
    PMC_SUSPEND   := 6,
    PMC_UNSUSPEND := 7,
    PMC_ABORT     := 8,
    PMC_CLEAR     := 9,
    PMC_COMPLETE  := 10    // internal State Complete; not issued by operators
) UINT;
END_TYPE

TYPE E_PmlMode :
(
    PMM_UNDEFINED   := 0,
    PMM_PRODUCING   := 1,
    PMM_MAINTENANCE := 2,
    PMM_MANUAL      := 3
) UINT;
END_TYPE
```

#### Command Validity and State Classification

```iecst
FUNCTION F_PmlCmdValid : BOOL
VAR_INPUT
    eState : E_PmlState;
    eCmd   : E_PmlCmd;
END_VAR

CASE eCmd OF
    PMC_RESET:     F_PmlCmdValid := (eState = PML_STOPPED) OR (eState = PML_COMPLETE);
    PMC_START:     F_PmlCmdValid := (eState = PML_IDLE);
    PMC_STOP:      F_PmlCmdValid := (eState <> PML_STOPPED)  AND (eState <> PML_STOPPING)
                                AND (eState <> PML_ABORTING) AND (eState <> PML_ABORTED)
                                AND (eState <> PML_CLEARING) AND (eState <> PML_UNDEFINED);
    PMC_HOLD:      F_PmlCmdValid := (eState = PML_EXECUTE);
    PMC_UNHOLD:    F_PmlCmdValid := (eState = PML_HELD);
    PMC_SUSPEND:   F_PmlCmdValid := (eState = PML_EXECUTE);
    PMC_UNSUSPEND: F_PmlCmdValid := (eState = PML_SUSPENDED);
    PMC_ABORT:     F_PmlCmdValid := (eState <> PML_ABORTING) AND (eState <> PML_ABORTED)
                                AND (eState <> PML_UNDEFINED);
    PMC_CLEAR:     F_PmlCmdValid := (eState = PML_ABORTED);
ELSE
    F_PmlCmdValid := FALSE;
END_CASE
```

```iecst
FUNCTION F_PmlIsActing : BOOL
VAR_INPUT
    eState : E_PmlState;
END_VAR

F_PmlIsActing := (eState = PML_RESETTING)    OR (eState = PML_STARTING)
              OR (eState = PML_EXECUTE)      OR (eState = PML_COMPLETING)
              OR (eState = PML_HOLDING)      OR (eState = PML_UNHOLDING)
              OR (eState = PML_SUSPENDING)   OR (eState = PML_UNSUSPENDING)
              OR (eState = PML_STOPPING)     OR (eState = PML_ABORTING)
              OR (eState = PML_CLEARING);
```

#### PackML State Manager

The state manager owns the state variable. User code (state routines) supplies a *State Complete* signal for the active state. Automatic override conditions have priority over operator commands.

```iecst
FUNCTION_BLOCK FB_PackMLStateManager
VAR_INPUT
    eCmdIn         : E_PmlCmd;     // command value from HMI, line controller, or MES
    bCmdChangeReq  : BOOL;         // rising edge latches eCmdIn
    eModeReq       : E_PmlMode;
    bModeChangeReq : BOOL;         // rising edge requests a mode change
    bStateComplete : BOOL;         // SC, derived from the CURRENT state's routine each scan
    bAbortCond     : BOOL;         // level: condition requiring Abort (e.g. safety circuit tripped)
    bStopCond      : BOOL;         // level: condition requiring a controlled Stop
END_VAR
VAR_OUTPUT
    eState         : E_PmlState := PML_ABORTED;   // power-up state is a design decision
    eMode          : E_PmlMode  := PMM_PRODUCING; // default mode so a mode is always defined
    bActing        : BOOL;
    bCmdRejected   : BOOL;         // one-scan pulse
    bModeRejected  : BOOL;         // one-scan pulse
    tInState       : TIME;
END_VAR
VAR
    rtCmd          : R_TRIG;
    rtMode         : R_TRIG;
    eCmdLatched    : E_PmlCmd := PMC_UNDEFINED;
    eStatePrev     : E_PmlState := PML_ABORTED;
    bEntry         : BOOL;
    bTrans         : BOOL;
    bBlock         : BOOL;
    tonState       : TON;
END_VAR

// ---- 1. Sample ----
rtCmd(CLK := bCmdChangeReq);
rtMode(CLK := bModeChangeReq);
IF rtCmd.Q THEN
    eCmdLatched := eCmdIn;
END_IF
bCmdRejected  := FALSE;
bModeRejected := FALSE;
bEntry        := (eState <> eStatePrev);   // TRUE on the first scan after a state change
eStatePrev    := eState;
bBlock        := bAbortCond OR bStopCond;
bTrans        := FALSE;

// ---- 2. Automatic overrides (highest priority) ----
IF bAbortCond AND F_PmlCmdValid(eState, PMC_ABORT) THEN
    eState := PML_ABORTING;
    bTrans := TRUE;
ELSIF bStopCond AND F_PmlCmdValid(eState, PMC_STOP) THEN
    eState := PML_STOPPING;
    bTrans := TRUE;
END_IF

// ---- 3. Operator / line command ----
IF eCmdLatched <> PMC_UNDEFINED THEN
    IF (NOT bTrans)
       AND F_PmlCmdValid(eState, eCmdLatched)
       AND NOT (bBlock AND ((eCmdLatched = PMC_RESET)
                         OR (eCmdLatched = PMC_START)
                         OR (eCmdLatched = PMC_CLEAR))) THEN
        CASE eCmdLatched OF
            PMC_RESET:     eState := PML_RESETTING;
            PMC_START:     eState := PML_STARTING;
            PMC_STOP:      eState := PML_STOPPING;
            PMC_HOLD:      eState := PML_HOLDING;
            PMC_UNHOLD:    eState := PML_UNHOLDING;
            PMC_SUSPEND:   eState := PML_SUSPENDING;
            PMC_UNSUSPEND: eState := PML_UNSUSPENDING;
            PMC_ABORT:     eState := PML_ABORTING;
            PMC_CLEAR:     eState := PML_CLEARING;
        END_CASE
        bTrans := TRUE;
    ELSE
        bCmdRejected := TRUE;
    END_IF
    eCmdLatched := PMC_UNDEFINED;          // each command is consumed or rejected exactly once
END_IF

// ---- 4. State Complete for acting states (one transition per scan) ----
IF (NOT bTrans) AND bStateComplete THEN
    CASE eState OF
        PML_RESETTING:    eState := PML_IDLE;
        PML_STARTING:     eState := PML_EXECUTE;
        PML_EXECUTE:      eState := PML_COMPLETING;
        PML_COMPLETING:   eState := PML_COMPLETE;
        PML_HOLDING:      eState := PML_HELD;
        PML_UNHOLDING:    eState := PML_EXECUTE;
        PML_SUSPENDING:   eState := PML_SUSPENDED;
        PML_UNSUSPENDING: eState := PML_EXECUTE;
        PML_STOPPING:     eState := PML_STOPPED;
        PML_ABORTING:     eState := PML_ABORTED;
        PML_CLEARING:     eState := PML_STOPPED;
    END_CASE
END_IF

// ---- 5. Mode change (permitted only in selected stable states) ----
IF rtMode.Q THEN
    IF ((eState = PML_STOPPED) OR (eState = PML_ABORTED)) AND (eModeReq <> PMM_UNDEFINED) THEN
        eMode := eModeReq;
    ELSE
        bModeRejected := TRUE;
    END_IF
END_IF

// ---- 6. Time in state and classification (timer called every scan) ----
tonState(IN := NOT bEntry, PT := T#24H);
tInState := tonState.ET;
bActing  := F_PmlIsActing(eState);
```

**Design notes:**

- The manager is the only writer of `eState`.
- One transition occurs per scan, so every state is visible for at least one scan and entry logic is not skipped.
- `bStateComplete` must be recomputed every scan from the *current* state's routine and never latched across states, otherwise a stale SC could skip a state.
- While an abort or stop condition persists, Reset, Start, and Clear are rejected. This prevents a Clear-then-Abort loop and prevents restarting into an unresolved fault.
- Commands are consumed or rejected exactly once, so a stale command cannot fire later in a different state.

#### State Routines in the Machine Program

```iecst
PROGRAM PRG_Packager
VAR
    fbPml        : FB_PackMLStateManager;
    bSC          : BOOL;
    bCriticalFlt : BOOL;
    bMinorFlt    : BOOL;
    bAllHome     : BOOL;
    bDrivesReady : BOOL;
    bDrivesStopped : BOOL;
    bInfeedEmpty : BOOL;
    udiGood      : UDINT;
    udiOrderQty  : UDINT;
END_VAR

// Manager first, so the routines below see the state valid for this scan
fbPml(eCmdIn         := GVL_Pml.Cmd.CntrlCmd,
      bCmdChangeReq  := GVL_Pml.Cmd.CmdChangeRequest,
      eModeReq       := GVL_Pml.Cmd.UnitMode,
      bModeChangeReq := GVL_Pml.Cmd.UnitModeChangeRequest,
      bStateComplete := bSC,
      bAbortCond     := (NOT GVL_Safety.bEnergyOk) OR bCriticalFlt,
      bStopCond      := bMinorFlt);

bSC := FALSE;                                   // default each scan
CASE fbPml.eState OF
    PML_RESETTING:    bSC := bAllHome;          // home axes, clear latched conditions
    PML_STARTING:     bSC := bDrivesReady;      // ramp drives, prime feeders
    PML_EXECUTE:      bSC := (udiGood >= udiOrderQty) AND (udiOrderQty > 0);
    PML_COMPLETING:   bSC := bInfeedEmpty;      // clear product from the machine
    PML_HOLDING:      bSC := TRUE;              // pause infeed; outputs to hold condition
    PML_UNHOLDING:    bSC := bDrivesReady;
    PML_SUSPENDING:   bSC := TRUE;
    PML_UNSUSPENDING: bSC := bDrivesReady;
    PML_STOPPING:     bSC := bDrivesStopped;    // controlled deceleration
    PML_ABORTING:     bSC := bDrivesStopped;    // fastest safe stop strategy for this machine
    PML_CLEARING:     bSC := NOT bCriticalFlt;
END_CASE

// Publish PackTags status
GVL_Pml.Sts.StateCurrent    := fbPml.eState;
GVL_Pml.Sts.UnitModeCurrent := fbPml.eMode;
```

This sketch shows the pattern. A real machine adds mode-specific state behavior, because Execute in Producing mode runs the production sequence while Execute in Manual mode may enable individual jog functions.

#### PackTags Data Structures (Simplified)

```iecst
TYPE ST_PmlCmd :
STRUCT
    UnitMode              : E_PmlMode;
    UnitModeChangeRequest : BOOL;
    CntrlCmd              : E_PmlCmd;
    CmdChangeRequest      : BOOL;
    MachSpeed             : REAL;     // units per minute requested
END_STRUCT
END_TYPE

TYPE ST_PmlInterlock :
STRUCT
    Blocked : BOOL;                    // downstream cannot accept product
    Starved : BOOL;                    // upstream not supplying product
END_STRUCT
END_TYPE

TYPE ST_PmlSts :
STRUCT
    UnitModeCurrent    : E_PmlMode;
    StateCurrent       : E_PmlState;
    CurMachSpeed       : REAL;
    EquipmentInterlock : ST_PmlInterlock;
END_STRUCT
END_TYPE

TYPE ST_PmlAdmin :
STRUCT
    StateCurrentTime    : TIME;
    StateCumulativeTime : ARRAY[0..17] OF TIME;   // indexed by E_PmlState value
    ProdProcessedCount  : UDINT;
    ProdDefectiveCount  : UDINT;
    StopReasonId        : DWORD;
    MachDesignSpeed     : REAL;
END_STRUCT
END_TYPE
```

#### State-Time Accounting

```iecst
FUNCTION_BLOCK FB_PmlTimeAccounting
VAR_INPUT
    eState : E_PmlState;
    tScan  : TIME := T#10MS;           // task cycle time, supplied by the caller
END_VAR
VAR_IN_OUT
    aCum   : ARRAY[0..17] OF TIME;
END_VAR

IF (eState >= 0) AND (eState <= 17) THEN
    aCum[eState] := aCum[eState] + tScan;
END_IF
```

Accumulating a fixed scan time assumes a fixed cyclic task. Runtimes that expose measured cycle time or a system clock give better accuracy, so prefer those where available.

---

### ISA-88 Equipment Phase Implementation

#### Types

```iecst
TYPE E_BatchState :
(
    BS_IDLE       := 0,
    BS_RUNNING    := 1,
    BS_COMPLETE   := 2,
    BS_HOLDING    := 3,
    BS_HELD       := 4,
    BS_RESTARTING := 5,
    BS_STOPPING   := 6,
    BS_STOPPED    := 7,
    BS_ABORTING   := 8,
    BS_ABORTED    := 9
) UINT;
END_TYPE

TYPE E_BatchCmd :
(
    BC_NONE    := 0,
    BC_START   := 1,
    BC_HOLD    := 2,
    BC_RESTART := 3,
    BC_STOP    := 4,
    BC_ABORT   := 5,
    BC_RESET   := 6
) UINT;
END_TYPE

TYPE ST_DosePar :                       // phase parameters, downloaded by the batch manager
STRUCT
    rTargetMass_kg : REAL;
    rInFlight_kg   : REAL;              // expected material falling after valve closure
    tTimeout       : TIME := T#10M;
END_STRUCT
END_TYPE

TYPE ST_DoseRep :                       // phase reports, uploaded to the batch manager
STRUCT
    rActualMass_kg : REAL;              // mass delivered at valve closure
    tRunTime       : TIME;              // duration of the most recent running segment
END_STRUCT
END_TYPE
```

#### Dosing Phase

The phase receives commands and parameters, executes against a scale, fails to Hold on abnormal conditions, and reports results. It holds no recipe values of its own.

```iecst
FUNCTION_BLOCK FB_PhDose
VAR_INPUT
    eCmd              : E_BatchCmd;     // from the batch manager; acted on when it changes
    bPermissive       : BOOL;           // equipment interlocks satisfied
    rMeasuredMass_kg  : REAL;           // scale reading
END_VAR
VAR_OUTPUT
    eState            : E_BatchState := BS_IDLE;
    bValveOpen        : BOOL;
    bFailure          : BOOL;
    wFailCode         : WORD;
    stRep             : ST_DoseRep;
END_VAR
VAR_IN_OUT
    stPar             : ST_DosePar;
END_VAR
VAR
    eCmdPrev          : E_BatchCmd;
    bNewCmd           : BOOL;
    rMassStart_kg     : REAL;
    bTrack            : BOOL;
    tonTimeout        : TON;
END_VAR

// ---- 1. Edge on command change; timer called every scan ----
bNewCmd  := (eCmd <> eCmdPrev) AND (eCmd <> BC_NONE);
eCmdPrev := eCmd;
tonTimeout(IN := (eState = BS_RUNNING), PT := stPar.tTimeout);

// ---- 2. Mass tracking while material may be moving ----
bTrack := (eState = BS_RUNNING) OR (eState = BS_HOLDING) OR (eState = BS_HELD)
       OR (eState = BS_RESTARTING) OR (eState = BS_STOPPING) OR (eState = BS_ABORTING);
IF bTrack THEN
    stRep.rActualMass_kg := rMeasuredMass_kg - rMassStart_kg;
    stRep.tRunTime       := tonTimeout.ET;
END_IF

// ---- 3. Commands (Abort has priority by being valid from nearly every state) ----
IF bNewCmd THEN
    CASE eCmd OF
        BC_ABORT:
            IF (eState <> BS_ABORTING) AND (eState <> BS_ABORTED) THEN
                eState := BS_ABORTING;
            END_IF
        BC_STOP:
            IF (eState = BS_RUNNING) OR (eState = BS_HOLDING)
               OR (eState = BS_HELD) OR (eState = BS_RESTARTING) THEN
                eState := BS_STOPPING;
            END_IF
        BC_HOLD:
            IF eState = BS_RUNNING THEN
                eState := BS_HOLDING;
            END_IF
        BC_RESTART:
            IF eState = BS_HELD THEN
                eState := BS_RESTARTING;
            END_IF
        BC_START:
            IF (eState = BS_IDLE) AND bPermissive AND (stPar.rTargetMass_kg > 0.0) THEN
                rMassStart_kg := rMeasuredMass_kg;
                stRep.rActualMass_kg := 0.0;
                wFailCode := 16#0000;
                eState := BS_RUNNING;
            END_IF
        BC_RESET:
            IF (eState = BS_COMPLETE) OR (eState = BS_STOPPED) OR (eState = BS_ABORTED) THEN
                eState := BS_IDLE;
            END_IF
    END_CASE
ELSE
    // ---- 4. Autonomous progression ----
    CASE eState OF
        BS_RUNNING:
            IF NOT bPermissive THEN
                wFailCode := 16#0001;              // permissive lost: fail to Hold
                eState    := BS_HOLDING;
            ELSIF tonTimeout.Q THEN
                wFailCode := 16#0002;              // dosing timeout: fail to Hold
                eState    := BS_HOLDING;
            ELSIF stRep.rActualMass_kg >= (stPar.rTargetMass_kg - stPar.rInFlight_kg) THEN
                eState := BS_COMPLETE;
            END_IF
        BS_HOLDING:
            eState := BS_HELD;                      // valve already closed by the output logic
        BS_RESTARTING:
            IF bPermissive THEN
                wFailCode := 16#0000;
                eState    := BS_RUNNING;
            END_IF
        BS_STOPPING:
            eState := BS_STOPPED;
        BS_ABORTING:
            eState := BS_ABORTED;
    END_CASE
END_IF

// ---- 5. Outputs derived from the state (single writer) ----
bValveOpen := (eState = BS_RUNNING) AND bPermissive;
bFailure   := (wFailCode <> 16#0000);
```

**Example**: a dose of 100 kg with a 2 kg in-flight allowance.

| Event | Command | State After | Valve | Report (kg) |
| --- | --- | --- | --- | --- |
| Parameters downloaded: target 100, in-flight 2 | None | `BS_IDLE` | Closed | 0 |
| Start received, permissive OK | `BC_START` | `BS_RUNNING` | Open | 0 |
| Mass reaches 98 | None | `BS_COMPLETE` | Closed | 98 |
| Reset received | `BC_RESET` | `BS_IDLE` | Closed | 98 (retained until next Start) |
| Alternate path: permissive lost at 40 kg | None | `BS_HOLDING`, then `BS_HELD` | Closed | 40 |
| Permissive restored, Restart received | `BC_RESTART` | `BS_RESTARTING`, then `BS_RUNNING` | Open | 40, continuing |

**Output**: the phase reports mass at valve closure, not the settled mass after in-flight material lands. A batch manager that needs the settled value can compare scale readings in the next phase. In the failure path the phase fails to Hold with `wFailCode = 16#0001` rather than aborting, so the batch manager or operator can decide whether to restart, stop, or abort.

**Phase design guidelines:**

- A phase is parameter-driven. It contains no product-specific constants.
- Every phase implements the same state set and command handling, so the batch manager treats all phases uniformly.
- Abnormal conditions are detected inside the phase, which responds by failing to Hold (recoverable) or Abort (serious), with a failure code reported upward.
- Hold, Stop, and Abort leave the equipment in a defined, safe output condition.
- Reports are written to a defined structure for the batch record, not left only in internal variables.

#### Exclusive-Use Arbitration

An equipment module requested by several units needs a single owner at a time. This arbiter grants the resource to one requester without pre-emption and uses the lowest index to break ties.

```iecst
FUNCTION_BLOCK FB_ExclusiveArbiter
VAR_INPUT
    abRequest : ARRAY[1..4] OF BOOL;     // level: requester i wants (or holds) the resource
END_VAR
VAR_OUTPUT
    iOwner    : INT;                      // 0 = free
    abGranted : ARRAY[1..4] OF BOOL;
END_VAR
VAR
    i         : INT;
END_VAR

// Owner keeps the resource while it keeps requesting (no pre-emption)
IF (iOwner > 0) AND (iOwner <= 4) THEN
    IF NOT abRequest[iOwner] THEN
        iOwner := 0;
    END_IF
END_IF

// Free resource goes to the lowest-index requester
IF iOwner = 0 THEN
    FOR i := 1 TO 4 DO
        IF abRequest[i] THEN
            iOwner := i;
            EXIT;
        END_IF
    END_FOR
END_IF

FOR i := 1 TO 4 DO
    abGranted[i] := (iOwner = i);
END_FOR
```

An equipment module accepts commands only from the granted owner. Array-typed `VAR_INPUT` support differs between runtimes, and some require `VAR_IN_OUT` instead. A fixed priority by index can starve high-index requesters, so production designs often add aging or queueing.

#### Batch Manager Interaction

```mermaid
sequenceDiagram
    participant BM as Batch Manager
    participant UN as Unit Coordination
    participant EP as Equipment Phase
    BM->>UN: Allocate unit of class MixTank
    UN-->>BM: Unit granted
    BM->>EP: Download phase parameters
    BM->>EP: Command Start
    EP-->>BM: State Running
    EP-->>BM: State Complete
    BM->>EP: Upload phase reports
    BM->>EP: Command Reset
    EP-->>BM: State Idle
    BM->>UN: Release unit
```

If the phase fails, it moves to Holding then Held and reports a failure code. The batch manager then raises an operator prompt and issues Restart, Stop, or Abort.

---

### Integration with MES, SCADA, and OPC UA

| Concern | Typical Approach |
| --- | --- |
| Orders and recipes from MES | ISA-95 style exchange of production orders, with recipes or product definitions mapped to control recipes (ISA-88) or PackML product and parameter data |
| Data exchange formats | XML-based formats derived from the standards, such as B2MML for ISA-95 information and BatchML for ISA-88 information |
| Machine data to MES | PackTags status and admin data (state, mode, counts, stop reason), exposed via OPC UA or a vendor protocol |
| OPC UA | An OPC UA companion specification for PackML exists, and OPC UA for Machinery provides related machine information models [Unverified: current versions and coverage; confirm against the OPC Foundation and OMAC publications] |
| Boundary data | Expose a curated interface structure (PackTags or phase command, parameter, and report structures) rather than raw internal variables |

Place protocol adapters behind an interface layer so that replacing the transport does not change state or phase logic. Define the behavior on loss of communication (hold, continue, or stop) as part of the design.

---

### Platform and Tool Mapping

| Concern | Typical Options |
| --- | --- |
| Batch execution systems (ISA-88 native) | Rockwell FactoryTalk Batch, Siemens SIMATIC BATCH, Emerson DeltaV Batch, Honeywell Experion Batch, AVEVA Batch Management |
| Equipment phase implementation on controllers | Logix PhaseManager in Studio 5000 [Unverified: availability of a PackML state model option depends on controller and software version], SFC-type or custom function-block phases in other platforms |
| PackML on controllers | Vendor templates and libraries, community libraries, or a custom state manager like the one above |
| Object-oriented state pattern | Available on CODESYS and TwinCAT 3; limited or unavailable in some other platforms |
| Testing | PLC unit-test frameworks such as TcUnit (TwinCAT) or the CODESYS Test Manager, plus simulation |

Library names, availability, and bundled features change between releases, so check current vendor documentation.

---

### Design Guidance

#### Equipment and Interfaces

- Define equipment classes and capabilities first, then write recipes against classes.
- Keep physical addresses in one hardware-abstraction layer, and let control modules and phases use typed signals.
- Standardize the phase interface (command, state, parameters, reports, failure code) across the whole library.
- Use control modules for basic device behavior, equipment modules for functional groups, and units for process-level coordination.

#### State Handling

- Own each state variable in exactly one place, and drive outputs from the state in one place.
- Give every acting state a clear completion condition and, where physical feedback is awaited, a timeout with a defined fault response.
- Choose a deliberate power-up state, such as Aborted or Stopped, and document it.
- Treat Execute as mode-dependent. Document what Execute means in each mode.
- Keep machine-state logic independent of recipe logic. Recipes supply parameters, and the state machine controls behavior.

#### Faults and Safety

- Classify faults by response: Hold or Suspend (recoverable), Stop (orderly), Abort (fast safe stop).
- Latch faults, record the first-out cause, and require an explicit Reset or Clear before restart.
- Require a Reset after Stop or Abort so a restart is a deliberate sequence and not an automatic resumption.
- Keep emergency stop and protective functions in a certified safety layer and feed the result to the PackML logic as read-only status.

#### Data and Records

- Use the PackTags state-time arrays and counts for OEE, and define loss classification rules once for the site.
- For regulated production, capture recipe version, parameters, reports, alarms, and operator actions in the batch record with consistent timestamps.
- Version recipes and library blocks, and record the versions used in each batch.

---

### Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| Recipe values hard-coded in phase logic | Phase cannot be reused across products | Parameter-driven phases |
| Recipes referencing specific tank numbers | Loses equipment independence | Reference equipment classes; allocate at run time |
| Phases without Hold, Stop, and Abort handling | Batch manager cannot recover or shut down safely | Implement the full state set in every phase |
| PackML state machine without timeouts in acting states | Machine stalls silently in Starting or Stopping | Timeout and fault path on each acting state |
| Skipping Reset after a fault | Unexpected motion on restart | Reset or Clear plus an explicit Start |
| Using Abort as an emergency stop | Not a safety function; not certified | Certified safety circuit; PackML observes it |
| Treating Hold and Suspend as the same | Misattributed downtime and wrong OEE | Separate internal causes (Hold) from external (Suspend) |
| Multiple writers of the state variable | Race conditions, undefined states | State manager is the only writer |
| Latching State Complete across states | Skipped states | Derive SC each scan from the current state only |
| Directly writing outputs from the HMI | Bypasses mode and interlock logic | Commands only, through the command interface |
| Different state or tag conventions per machine | Line integration cost and data inconsistency | Adopt one PackML profile for the whole line |

---

### Testing and Verification

#### Command-State Coverage

A PackML machine has 17 states and 10 command or event inputs (nine commands plus State Complete), giving $17 \times 10 = 170$ (state, command) combinations. A complete test matrix exercises each one and records whether the result is a transition, an acceptance, or a rejection. Valid combinations are tested for the expected next state. Invalid combinations are tested to confirm they are rejected without state change.

$$C_{pairs} = \frac{|P_{tested}|}{|S| \times |E|}$$

#### Test Categories

| Category | Examples |
| --- | --- |
| Nominal | Reset, Start, Execute, Completing, Complete, Reset |
| Hold and Suspend | Hold from Execute and Unhold; Suspend on starved input and Unsuspend |
| Stop and Abort | Stop from every valid state; Abort from every valid state |
| Fault handling | Abort condition active during Clear (must be rejected); abort during Starting |
| Invalid commands | Start in Stopped; Hold in Idle; Clear when not Aborted |
| Mode changes | Mode change accepted in Stopped, rejected in Execute |
| Phase behavior | Each ISA-88 state and command; failure to Hold; restart after failure |
| Arbitration | Two requesters for one resource; release and regrant |
| Data | State-time totals match elapsed time; counts consistent with OEE inputs |

#### Simulation and Virtual Commissioning

Because state managers and phases have no direct hardware access, they can be driven entirely by simulated inputs. Couple them to a plant or machine model to validate sequences and fault paths before physical commissioning. A conformance review against the adopted PackML guide (state set, command rules, tag names) catches interface mismatches early.

---

### Review Checklist

- Is the adopted PackML profile (modes, states, tag set, versions) written down and shared across machines?
- Does the state manager own the state, and are outputs derived from it in one place?
- Do all acting states have completion conditions, timeouts, and fault responses?
- Are Hold, Suspend, Stop, and Abort semantics consistent with the standard's definitions?
- Are Reset and Clear required before restart after Stop or Abort?
- Is safety logic separate from the PackML state logic and delivered as read-only status?
- Do recipes reference equipment classes, and are phases parameter-driven?
- Do all phases implement the same state set, commands, and failure reporting?
- Is arbitration defined for every shared resource, with an owner and a release rule?
- Are state times, counts, and stop reasons collected with consistent loss classification?
- Is there a test for each (state, command) pair, including rejections?
- Are recipe versions and library versions captured with each batch or production run?

---

**Key Points**

- ISA-88 organizes batch control around separations of recipes from equipment, and of procedural from basic control, using a physical model (Process Cell, Unit, Equipment Module, Control Module) and a procedural model (Procedure, Unit Procedure, Operation, Phase).
- Recipes progress from general to site to master to control recipes, and master recipes reference equipment classes so that the same recipe runs on any capable equipment.
- Equipment phases implement a standard state set with commands (Start, Hold, Restart, Stop, Abort, Reset), take parameters from the batch manager, and report results back.
- PackML standardizes machine modes, a 17-state model (6 waiting, 11 acting), a command set, and PackTags for consistent behavior and data across machines.
- Hold is machine-internal, Suspend is externally caused, Stop is orderly, and Abort is a fast process-level response. None of them replaces a certified emergency-stop safety function.
- PackML state-time and count data feed OEE as $OEE = A \times P \times Q$.
- A single state manager owning the state variable, one transition per scan, derived outputs, and rejection of invalid commands make both PackML machines and ISA-88 phases deterministic and testable.
- ISA-88 and PackML are complementary and can be combined, with ISA-95 style integration connecting enterprise systems, batch systems, and machines.
- Standard editions, mode numbering beyond the base modes, vendor libraries, and platform behavior vary, so verify them against current documentation.

**Conclusion**

ISA-88 and PackML give automation software two proven vocabularies. ISA-88 supplies the structure for recipe-driven process control, with equipment independence, reusable phases, allocation, and batch records. PackML supplies a uniform operating model for machines, with predictable states, commands, and data for operators, line controllers, and MES. Implemented with explicit state managers, parameter-driven phases, a clean interface layer, and a separate safety layer, both standards reduce integration effort, improve diagnostics and OEE visibility, and make control software easier to test, reuse, and validate across a plant.

**Related Topics**

- ISA-88 Part 1 Procedural Elements and Recipe Modeling in Depth
- ISA-95 (IEC 62264) Levels, Object Models, and MES Integration
- B2MML and BatchML Data Exchange
- PackML Implementation Guide and PackTags Reference
- OPC UA Companion Specifications for PackML and Machinery
- Equipment Classes, Capabilities, and Recipe Binding
- Batch Management Systems: Allocation, Arbitration, and Scheduling
- State Machine Design for Machine Control
- OEE Calculation, Downtime Classification, and Stop Reason Capture
- Alarm Management (ISA-18.2 / IEC 62682) for Batch and Machine Systems
- Electronic Batch Records, 21 CFR Part 11, and GAMP 5 Validation
- Functional Safety Integration with Machine State Models (IEC 61508, ISO 13849-1)