## SFC for Batch and Sequential Processes


### Overview

A **Sequential Function Chart (SFC)** is the IEC 61131-3 language that organizes a PLC program as steps, transitions, and actions. A **step** is a state that is either active or inactive. A **transition** is a Boolean condition that passes control from its preceding steps to its following steps. An **action** is the logic or output attached to a step through a qualifier such as `N` (non-stored), `S` (set), or `P1` (pulse on activation). Each step also exposes an implicit flag `StepName.X` (active) and an elapsed-time variable `StepName.T`.

SFC fits **batch** and **sequential** processes because those processes are defined as ordered stages with waits, branches, and timeouts. A batch process makes a finite quantity of product by running a recipe through a fixed order of stages on shared equipment. A sequential process, such as a clean-in-place cycle, a filling line, or an autoclave cycle, follows the same pattern without necessarily producing named batches.

The dominant batch standard is **ISA-88** (ANSI/ISA-88, with the international equivalent **IEC 61512**). It defines models and terminology for recipes, equipment, and control. This reference covers how those models map onto SFC and PLC code: the layers of control, the phase state model, recipe parameters, the unit procedure chart, the phase handshake, hold and abort handling, equipment arbitration, batch data, timing calculations, vendor positioning, and common errors.

Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Standard editions and clause details change over time, so verify the content below against the current published editions of ISA-88 / IEC 61512 and IEC 61131-3.

**Batch control logic is not a safety function.** Protection of people, product, and the environment must be implemented with a safety-rated architecture, for example a safety instrumented system designed to IEC 61511 for process industries, or machinery safety circuits. Such a system must act independently of the batch sequence.

---

### Batch, Continuous, and Discrete Processes

| Aspect | Batch | Continuous | Discrete |
| --- | --- | --- | --- |
| Product flow | Finite quantity per run | Uninterrupted stream | Individual items |
| Control emphasis | Sequencing, recipes, state handling | Regulatory control (PID), steady state | Motion, counting, timing |
| Typical programs | Phases and procedures | Control loops and interlocks | Machine cycles |
| Fit for SFC | Very high | Moderate, mostly for start-up, shutdown, and grade changes | High for machine sequences |
| Traceability need | High (batch ID, genealogy) | Moderate (lot or time-based) | High (serial or lot) |
| Typical industries | Pharma, food, specialty chemicals, brewing | Refining, power, bulk chemicals | Assembly, packaging, material handling |

Typical sequential applications where SFC is a natural fit:

| Application | Sequence |
| --- | --- |
| Clean-in-place (CIP) | Pre-rinse, caustic wash, intermediate rinse, acid wash, final rinse, verify conductivity |
| Sequencing batch reactor (water treatment) | Fill, react, settle, decant, idle |
| Autoclave or sterilizer | Pre-vacuum, heat-up, hold at temperature, exhaust, dry |
| Filling and packaging line | Index, fill, cap, inspect, reject or pass |
| Furnace or oven profile | Ramp, soak, ramp, cool |
| Tank farm transfer | Route, verify, pump, drain, clear route |

---

### The ISA-88 Models

ISA-88 separates **what is made and how** (the recipe) from **what makes it** (the equipment). Two models matter for PLC programming.

#### Physical Model

| Level | Meaning | PLC relevance |
| --- | --- | --- |
| Enterprise, Site, Area | Business and plant grouping | Mostly outside the PLC |
| **Process cell** | Group of units that make one or more batches | Often one PLC or one project |
| **Unit** | Equipment that carries out major processing, such as a reactor or mixer, and handles one batch at a time | Natural boundary for a unit procedure and a unit-level state supervisor |
| **Equipment module** | Functional group performing a finite task, such as a charge manifold or a heating loop | Hosts phase logic |
| **Control module** | Lowest level, such as a valve, pump, or PID loop | Function blocks and basic control code |

#### Procedural Model

| Level | Meaning | Typical implementation |
| --- | --- | --- |
| **Procedure** | Strategy for making a batch on a process cell | Recipe in a batch server, or a top-level SFC |
| **Unit procedure** | Ordered operations carried out in one unit | SFC chart per unit |
| **Operation** | Independent processing activity, such as "react" | Group of phases in an SFC |
| **Phase** | Smallest procedural element that accomplishes a process-oriented task, such as "heat to temperature" | Phase logic: a state-machine block or SFC |

#### Recipe Types

| Recipe type | Contents | Where it lives |
| --- | --- | --- |
| **General recipe** | Enterprise-level product intent, independent of site | Business systems |
| **Site recipe** | Adapted to a site | Business or MES systems |
| **Master recipe** | Equipment-class-level, ready to run on a process cell | Batch server or PLC recipe store |
| **Control recipe** | A copy of a master recipe for one specific batch, with batch ID and parameter values | Active batch in the PLC or batch server |

(svg_diagram) The following drawing shows how the procedural model maps onto the physical model.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 390" width="700" height="390" role="img" aria-labelledby="s88Title">
<title id="s88Title">ISA-88 Procedural and Physical Models (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">ISA-88 Procedural and Physical Models (svg_diagram)</text>
<text x="50" y="52" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Procedural model (recipe)</text>
<text x="420" y="52" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Physical model (equipment)</text>

<rect x="50" y="64" width="200" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="91" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Procedure</text>
<line x1="150" y1="108" x2="150" y2="134" stroke="currentColor" stroke-width="2" marker-end="url(#s88arr)" />
<rect x="50" y="134" width="200" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="161" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Unit procedure</text>
<line x1="150" y1="178" x2="150" y2="204" stroke="currentColor" stroke-width="2" marker-end="url(#s88arr)" />
<rect x="50" y="204" width="200" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="231" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Operation</text>
<line x1="150" y1="248" x2="150" y2="274" stroke="currentColor" stroke-width="2" marker-end="url(#s88arr)" />
<rect x="50" y="274" width="200" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="301" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Phase</text>

<rect x="420" y="64" width="200" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="520" y="91" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Process cell</text>
<line x1="520" y1="108" x2="520" y2="134" stroke="currentColor" stroke-width="2" marker-end="url(#s88arr)" />
<rect x="420" y="134" width="200" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="520" y="161" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Unit</text>
<line x1="520" y1="178" x2="520" y2="204" stroke="currentColor" stroke-width="2" marker-end="url(#s88arr)" />
<rect x="420" y="204" width="200" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="520" y="231" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Equipment module</text>
<line x1="520" y1="248" x2="520" y2="274" stroke="currentColor" stroke-width="2" marker-end="url(#s88arr)" />
<rect x="420" y="274" width="200" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="520" y="301" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Control module</text>

<line x1="250" y1="156" x2="418" y2="156" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#s88arr)" />
<text x="274" y="148" font-family="sans-serif" font-size="11" fill="currentColor">runs on</text>
<line x1="250" y1="296" x2="418" y2="232" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#s88arr)" />
<text x="290" y="282" font-family="sans-serif" font-size="11" fill="currentColor">commands</text>
<text x="20" y="354" font-family="sans-serif" font-size="11" fill="currentColor">Recipe elements are bound to equipment at run time. Phases command equipment modules,</text>
<text x="20" y="370" font-family="sans-serif" font-size="11" fill="currentColor">and equipment modules drive control modules such as valves, pumps, and PID loops.</text>
</svg>

---

### Where SFC Fits in the Control Layers

SFC is not the right tool at every layer. Match the language to the layer.

| Layer | Typical content | Recommended implementation |
| --- | --- | --- |
| **Procedure and unit procedure** | Ordering of operations and phases, branches, parallel steps, waits | **SFC**, or a recipe editor in a batch server |
| **Operation** | Group of phases | **SFC** sub-sequence |
| **Phase** | Process task with a standard state model | **State-machine function block** (structured text `CASE`) or SFC per state routine |
| **Equipment module** | Coordinated devices, arbitration, interlocks | Function blocks in ST, FBD, or LD |
| **Control module** | Valve, pump, PID | Function blocks in FBD or ST |
| **Safety** | Protection functions | Safety-rated system, not the batch chart |

Practical rule: **use SFC where the logic is a sequence that humans describe as "then".** Use state-machine blocks where the logic is a set of states reacting to commands, and use ordinary function blocks for device control.

---

### Phase State Model

A phase is more than a sequence. It must respond to commands from operators, the unit supervisor, and the batch manager at any time. ISA-88 therefore defines a **standard phase state model** with commands and states, which lets every phase behave the same way regardless of its process content.

#### Phase States

| State | Type | Meaning |
| --- | --- | --- |
| **Idle** | Wait | Ready to start |
| **Running** | Acting | Executing normal logic |
| **Complete** | Wait | Normal logic finished, awaiting reset |
| **Pausing** | Acting | Moving to a paused condition (optional state) |
| **Paused** | Wait | Phase paused itself, waiting on a condition (optional state) |
| **Holding** | Acting | Moving to a safe, restartable condition |
| **Held** | Wait | Safely held, awaiting restart |
| **Restarting** | Acting | Preparing to resume from the held condition |
| **Stopping** | Acting | Ending logic in an orderly manner |
| **Stopped** | Wait | Stopped, awaiting reset |
| **Aborting** | Acting | Ending logic as fast as safely possible |
| **Aborted** | Wait | Aborted, awaiting reset |

*Acting* states run logic and end by themselves. *Wait* states hold until a command or condition arrives. [Inference] The pausing and paused states are less commonly implemented than the others, and the exact state set varies by platform and by edition of the standard.

#### Phase Commands

| Command | Valid from | Effect |
| --- | --- | --- |
| **Start** | Idle | Go to Running |
| **Hold** | Running (and some acting states) | Go to Holding, then Held |
| **Restart** | Held | Go to Restarting, then Running |
| **Stop** | Running, Held, and other active states | Go to Stopping, then Stopped |
| **Abort** | Any active state | Go to Aborting, then Aborted |
| **Reset** | Complete, Stopped, Aborted | Go to Idle |

PackML, a related state model used in packaging machinery, has similar ideas with different state names and an extra *Suspended* branch. Do not mix the two models inside one project without defining the mapping.

(Mermaid) The following diagram shows the main flow of the phase state model.

```mermaid
flowchart TD
    IDLE[["Idle"]]
    RUN["Running"]
    COMP["Complete"]
    HOLDING["Holding"]
    HELD["Held"]
    RESTART["Restarting"]
    STOPPING["Stopping"]
    STOPPED["Stopped"]
    ABORTING["Aborting"]
    ABORTED["Aborted"]

    IDLE -->|"Start"| RUN
    RUN -->|"Logic finished"| COMP
    COMP -->|"Reset"| IDLE
    RUN -->|"Hold"| HOLDING
    HOLDING -->|"Safe condition reached"| HELD
    HELD -->|"Restart"| RESTART
    RESTART -->|"Ready"| RUN
    RUN -->|"Stop"| STOPPING
    HELD -->|"Stop"| STOPPING
    STOPPING -->|"Ended"| STOPPED
    STOPPED -->|"Reset"| IDLE
    RUN -->|"Abort"| ABORTING
    HOLDING -->|"Abort"| ABORTING
    HELD -->|"Abort"| ABORTING
    STOPPING -->|"Abort"| ABORTING
    ABORTING -->|"Ended"| ABORTED
    ABORTED -->|"Reset"| IDLE
```

---

### Recipe Parameters and Formula Handling

A phase must not contain product-specific numbers. The recipe supplies them.

| Term | Meaning | Example |
| --- | --- | --- |
| **Formula** | Process inputs, process parameters, and outputs for a product | Product P-100 formula |
| **Process input** | Material and quantity | 200 kg of ingredient A |
| **Process parameter** | Information such as setpoint, time, or rate | Heat setpoint 85 °C, hold time 30 min |
| **Process output** | Expected result | Final batch mass |
| **Report parameter** | Value that must be recorded | Peak temperature |

#### Recipe Data Structure

A user-defined structure keeps recipe values together and makes validation and download uniform. The syntax and structure features vary by tool.

```iecst
TYPE T_Recipe :
STRUCT
    BatchID        : STRING[20];
    ProductCode    : STRING[12];
    ChargeA_Qty    : REAL;     // kg
    ChargeB_Qty    : REAL;     // kg
    Heat_SP        : REAL;     // degC
    Heat_Tol       : REAL;     // degC
    Heat_Timeout   : TIME;     // phase timeout
    React_Time     : TIME;     // process time at temperature
    Cool_SP        : REAL;     // degC
    Cool_Timeout   : TIME;
END_STRUCT
END_TYPE
```

#### Download and Verification Handshake

A recipe must be consistent when the sequence starts. A robust sequence is:

1. The batch manager or operator writes values into a **staging** copy.
2. The PLC validates ranges and consistency, for example `Heat_SP` within equipment limits.
3. The PLC copies the staging copy into the **active control recipe** only when the unit is idle and sets a `Recipe_Loaded` flag.
4. The active copy stays **locked** for the duration of the batch, so a mid-batch download cannot change the running values.

```iecst
Recipe_Valid :=
        (Stage.ChargeA_Qty > 0.0) AND (Stage.ChargeA_Qty <= Max_ChargeA)
    AND (Stage.Heat_SP >= Min_Temp) AND (Stage.Heat_SP <= Max_Temp)
    AND (Stage.Heat_Timeout > T#0s);
```

---

### Phase Logic Pattern

The following pattern implements the state model in a function block. It is shown for a heating phase, and the same template applies to charging, reacting, cooling, and discharging.

```iecst
TYPE E_PhaseState : (PS_IDLE, PS_RUNNING, PS_COMPLETE, PS_PAUSING, PS_PAUSED,
                     PS_HOLDING, PS_HELD, PS_RESTARTING,
                     PS_STOPPING, PS_STOPPED, PS_ABORTING, PS_ABORTED); END_TYPE

TYPE E_PhaseCmd   : (CMD_NONE, CMD_START, CMD_HOLD, CMD_RESTART,
                     CMD_STOP, CMD_ABORT, CMD_RESET); END_TYPE

FUNCTION_BLOCK FB_Phase_Heat
  VAR_INPUT
    Cmd        : E_PhaseCmd;
    Temp_PV    : REAL;
    Param_SP   : REAL;
    Param_Tol  : REAL;
    Param_TMO  : TIME;
  END_VAR
  VAR_OUTPUT
    State      : E_PhaseState := PS_IDLE;
    Heat_Req   : BOOL;
    Deviation  : BOOL;       // raised on timeout
  END_VAR
  VAR
    RunTimer   : TON;
  END_VAR

  // Timer runs only while Running, so a hold restarts the timeout window
  RunTimer(IN := (State = PS_RUNNING), PT := Param_TMO);

  // Abort is accepted from every active state
  IF (Cmd = CMD_ABORT) AND (State <> PS_ABORTING) AND (State <> PS_ABORTED)
     AND (State <> PS_IDLE) THEN
      State := PS_ABORTING;
  END_IF;

  CASE State OF
    PS_IDLE:
        Heat_Req := FALSE;
        IF Cmd = CMD_START THEN
            Deviation := FALSE;
            State := PS_RUNNING;
        END_IF;

    PS_RUNNING:
        Heat_Req := TRUE;
        IF Cmd = CMD_HOLD THEN
            State := PS_HOLDING;
        ELSIF Cmd = CMD_STOP THEN
            State := PS_STOPPING;
        ELSIF Temp_PV >= (Param_SP - Param_Tol) THEN
            State := PS_COMPLETE;
        ELSIF RunTimer.Q THEN
            Deviation := TRUE;            // hold on deviation, operator decides
            State := PS_HOLDING;
        END_IF;

    PS_HOLDING:
        Heat_Req := FALSE;                // safe, restartable condition
        State := PS_HELD;

    PS_HELD:
        IF Cmd = CMD_RESTART THEN
            State := PS_RESTARTING;
        ELSIF Cmd = CMD_STOP THEN
            State := PS_STOPPING;
        END_IF;

    PS_RESTARTING:
        State := PS_RUNNING;

    PS_STOPPING:
        Heat_Req := FALSE;
        State := PS_STOPPED;

    PS_ABORTING:
        Heat_Req := FALSE;
        State := PS_ABORTED;

    PS_COMPLETE, PS_STOPPED, PS_ABORTED:
        Heat_Req := FALSE;
        IF Cmd = CMD_RESET THEN
            State := PS_IDLE;
        END_IF;
  END_CASE;
END_FUNCTION_BLOCK
```

Design notes:

- **Holding and Held are separate** so the phase can run safe-state logic (for example, ramp the heater down) before it reports Held.
- The timeout path uses **hold on deviation**. The phase does not fail the batch by itself. It holds, and the operator or the batch manager chooses Restart, Stop, or Abort.
- A hold restarts the timeout window in this template. If the process requires the elapsed time to be preserved across a hold, use an accumulating timer instead, and document the choice.
- Because the state machine is a function block, every phase instance has the same interface, so the unit procedure can treat all phases uniformly.

---

### Unit Procedure SFC and the Phase Handshake

The unit procedure chart sequences phases. Two issues must be handled correctly: how a step **starts a phase and waits for it**, and how **commands from the unit supervisor** reach every active phase.

#### Phase Client Pattern

Using a Boolean action variable that is `TRUE` while a step is active, the step expresses *intent* ("this phase should run now"). A small function block turns that level request into the correct command pulses and a trustworthy `Done` signal.

```iecst
FUNCTION_BLOCK FB_PhaseClient
  VAR_INPUT
    Req       : BOOL;             // TRUE while the SFC step is active
    State     : E_PhaseState;     // state reported by the phase
    UnitCmd   : E_PhaseCmd;       // broadcast hold, restart, stop, abort
  END_VAR
  VAR_OUTPUT
    Cmd       : E_PhaseCmd;
    Done      : BOOL;
    Faulted   : BOOL;
  END_VAR
  VAR
    Started   : BOOL;             // phase was seen Running during this request
  END_VAR

  // Remember that this request actually started the phase
  IF Req AND (State = PS_RUNNING) THEN
      Started := TRUE;
  ELSIF NOT Req THEN
      Started := FALSE;
  END_IF;

  // A stale Complete from an earlier run must never count as Done
  Done    := Req AND Started AND (State = PS_COMPLETE);
  Faulted := Req AND ((State = PS_ABORTED) OR (State = PS_STOPPED));

  Cmd := CMD_NONE;
  IF (UnitCmd <> CMD_NONE) AND (State <> PS_IDLE) AND (State <> PS_COMPLETE)
     AND (State <> PS_STOPPED) AND (State <> PS_ABORTED) THEN
      Cmd := UnitCmd;                              // supervisor command wins
  ELSIF Req AND (State = PS_IDLE) THEN
      Cmd := CMD_START;
  ELSIF (NOT Req) AND ((State = PS_COMPLETE) OR (State = PS_STOPPED)
                       OR (State = PS_ABORTED)) THEN
      Cmd := CMD_RESET;                            // clear the phase after use
  END_IF;
END_FUNCTION_BLOCK
```

The `Started` latch matters. If a recipe loops back to a phase that is still in Complete because it has not been reset yet, a plain `State = PS_COMPLETE` test would make the transition fire immediately without any work being done.

#### Unit Supervisor Command Priority

```iecst
// One command at a time, in priority order
IF      Abort_Req   THEN Unit_Cmd := CMD_ABORT;
ELSIF   Stop_Req    THEN Unit_Cmd := CMD_STOP;
ELSIF   Hold_Req    THEN Unit_Cmd := CMD_HOLD;
ELSIF   Restart_Req THEN Unit_Cmd := CMD_RESTART;
ELSE                     Unit_Cmd := CMD_NONE;
END_IF;
```

Abort has the highest priority, then Stop, then Hold, then Restart. The same command is broadcast to every phase client in the unit, which is what makes hold and abort work correctly when **parallel branches** have several phases active at once.

#### Unit Procedure Chart

The chart below runs a reactor batch: prepare, charge two materials in parallel, heat, react at temperature, cool, and discharge. The textual SFC syntax shown here varies by tool, and many tools offer only the graphical editor. Treat it as a structural illustration.

```iecst
PROGRAM Reactor_UnitProcedure
  VAR
    Rcp          : T_Recipe;          // active control recipe
    Start_Edge   : R_TRIG;
    Req_ChargeA, Req_ChargeB, Req_Heat,
    Req_React, Req_Cool, Req_Discharge : BOOL;   // Boolean action variables
    Cl_ChargeA, Cl_ChargeB, Cl_Heat,
    Cl_React, Cl_Cool, Cl_Discharge    : FB_PhaseClient;
  END_VAR

  INITIAL_STEP Idle:           END_STEP
  STEP Prep:                   Load_Recipe(P1); END_STEP           // copy staging to active, once
  STEP Charge_A:               Req_ChargeA(N);  END_STEP
  STEP Charge_B:               Req_ChargeB(N);  END_STEP
  STEP Charge_A_Done:          END_STEP                            // waiting step, no actions
  STEP Charge_B_Done:          END_STEP                            // waiting step, no actions
  STEP Heat:                   Req_Heat(N);     END_STEP
  STEP React:                  Req_React(N);    END_STEP
  STEP Cool:                   Req_Cool(N);     END_STEP
  STEP Discharge:              Req_Discharge(N);END_STEP
  STEP Batch_Complete:         Log_Batch_End(P1); END_STEP

  TRANSITION T1  FROM Idle TO Prep :=
      Start_Edge.Q AND Recipe_Valid AND Unit_Free AND NOT Unit_Fault; END_TRANSITION

  // Parallel divergence: both charge phases start together
  TRANSITION T2  FROM Prep TO (Charge_A, Charge_B) := Recipe_Loaded; END_TRANSITION

  TRANSITION T3A FROM Charge_A TO Charge_A_Done := Cl_ChargeA.Done; END_TRANSITION
  TRANSITION T3B FROM Charge_B TO Charge_B_Done := Cl_ChargeB.Done; END_TRANSITION

  // Parallel convergence: needs both branches
  TRANSITION T4  FROM (Charge_A_Done, Charge_B_Done) TO Heat := TRUE; END_TRANSITION

  TRANSITION T5  FROM Heat      TO React          := Cl_Heat.Done;      END_TRANSITION
  TRANSITION T6  FROM React     TO Cool           := Cl_React.Done;     END_TRANSITION
  TRANSITION T7  FROM Cool      TO Discharge      := Cl_Cool.Done;      END_TRANSITION
  TRANSITION T8  FROM Discharge TO Batch_Complete := Cl_Discharge.Done; END_TRANSITION
  TRANSITION T9  FROM Batch_Complete TO Idle      := Operator_Ack;      END_TRANSITION
END_PROGRAM
```

Code outside the chart wires the clients to the phases and handles abort:

```iecst
// Client calls, one per phase
Cl_Heat(Req := Req_Heat, State := Ph_Heat.State, UnitCmd := Unit_Cmd);
Ph_Heat(Cmd := Cl_Heat.Cmd, Temp_PV := Reactor_Temp,
        Param_SP := Rcp.Heat_SP, Param_Tol := Rcp.Heat_Tol,
        Param_TMO := Rcp.Heat_Timeout);

// After an abort, return the chart to its initial step once every phase has settled
Abort_Latched := (Abort_Latched OR (Unit_Cmd = CMD_ABORT)) AND NOT Reset_Cmd;
SFCInit       := Abort_Latched AND All_Phases_Settled;
```

`SFCInit` follows CODESYS-style naming, where such a flag forces the chart to its initial step. Siemens S7-GRAPH offers a similar `INIT_SQ` parameter. Verify exact semantics for the target version. When the chart returns to `Idle`, every `Req_*` variable goes `FALSE`, so each client sends `CMD_RESET` to its phase, which returns it to `Idle`.

Design notes:

- The chart **never writes physical outputs**. Phases drive the equipment modules, and equipment modules drive devices, so a forced chart reset cannot leave a valve open.
- Charge A and Charge B each finish in their own time, and each waits in a waiting step with no actions until the other arrives.
- Each wait is bounded by the phase, not by the chart, because the phase raises a deviation and holds on its own timeout.
- Every phase instance uses the same client and the same state model, so adding a phase means adding a step, a client, and a phase block.

---

### Hold, Restart, and Abort in Batch Context

| Command | Typical trigger | Expected result for the batch |
| --- | --- | --- |
| **Hold** | Operator request, deviation, upstream shortage, utility loss | Equipment goes to a safe, restartable condition. The batch stays alive and can resume |
| **Restart** | Operator, after the cause is resolved | Resume from the held condition |
| **Stop** | Operator, end of an orderly shutdown | Orderly ending, batch may be completed or discarded afterwards |
| **Abort** | Equipment failure, emergency procedure | Fastest safe ending. Batch is normally not resumable |

Rules specific to batch:

1. **Define what "safe, restartable" means for each phase.** Holding a reaction at temperature is different from holding a charge that has half the material in the vessel.
2. **Define restart points.** A phase may resume where it stopped, restart from its beginning, or skip forward. The recipe or phase documentation should say which.
3. **Preserve process time deliberately.** A step timer in many runtimes keeps counting during a hold, so a "react for 30 minutes" phase would finish early. Use a phase-level timer that runs only in the Running state, or an accumulator that is stopped in Held.
4. **Hold the whole unit consistently.** Broadcast the command to all active phases, including those in parallel branches, so no branch continues alone.
5. **Never let a hold hide a hazard.** Hazardous conditions go to the safety system and the interlocks, which act in every state.

---

### Equipment Arbitration and Resource Management

Several units may need the same shared resource, for example a transfer line, a utility header, or a charging pump. Without control, two batches can claim it at once.

| Pattern | Description | Notes |
| --- | --- | --- |
| **Exclusive allocation** | One owner at a time, identified by a batch or unit ID | Most common for transfer lines |
| **Request queue** | Requests are queued and granted in order | Needs queue handling and timeouts |
| **Shared with limit** | A counter limits the number of simultaneous users | Used for utilities with finite capacity |
| **Reservation before start** | A unit procedure reserves all needed resources before starting | Avoids deadlock in the middle of a batch |

```iecst
// Exclusive allocation, executed in one program so there is a single writer
IF Resource_Request AND (Resource_Owner = 0) THEN
    Resource_Owner := Requester_ID;       // grant
ELSIF Resource_Release AND (Resource_Owner = Requester_ID) THEN
    Resource_Owner := 0;                  // free
END_IF;
Resource_Granted := (Resource_Owner = Requester_ID);
```

Cautions:

- **Release on every exit path**, including abort and power restart. An owner that is never cleared blocks the resource until someone intervenes.
- **Acquire in a fixed order** to avoid a deadlock where two batches each hold one resource and wait for the other.
- Put a timeout on every wait for a resource, and raise a deviation when it expires.

---

### Batch Data and Traceability

Batch products often require a record of what happened.

| Record | Content | Capture point |
| --- | --- | --- |
| **Batch header** | Batch ID, product code, recipe version, unit, start time | Step `Prep`, once |
| **Material record** | Material lot, quantity actually charged, source | End of each charge phase |
| **Parameter record** | Setpoints actually used, report parameters | Start and end of each phase |
| **Event log** | Holds, restarts, aborts, deviations, operator actions, mode changes | At each event, with timestamp |
| **Process values** | Key trends, such as temperature and pressure | Continuous, tied to the batch ID |
| **Batch summary** | Start and end times, final quantities, outcome | Step `Batch_Complete` |

Practical rules:

- Tag every record with the **batch ID and phase name**, so records can be joined later.
- Capture values **at the state change** (using `P1` actions or phase state transitions) rather than in a continuously running action, so records are written once.
- Record the **recipe version and parameter values actually used**, not only the product code.
- Keep audit-relevant data in storage that survives a restart. Regulated industries may add requirements for electronic records, such as access control and tamper evidence, so check the applicable regulations for the product.
- Process-level integration with higher-level systems commonly follows ISA-95. [Inference] How a batch server exchanges recipes and reports with an MES varies by product.

---

### Timing and Throughput Calculations

#### Cycle Time

For phases that run one after another, the unit's cycle time is the sum of the phase times. For parallel segments, the segment time is the longest branch.

$$T_{\text{cycle}} = T_{\text{prep}} + \max(T_{\text{chargeA}}, T_{\text{chargeB}}) + T_{\text{heat}} + T_{\text{react}} + T_{\text{cool}} + T_{\text{discharge}}$$

#### Throughput

With a batch size $m_{\text{batch}}$ and a batch interval $T_{\text{interval}}$:

$$\dot{m} = \frac{m_{\text{batch}}}{T_{\text{interval}}}$$

For a line of units that each process one batch at a time, in steady state with no blocking, the batch interval is set by the slowest unit, and each unit's utilization is its own cycle time divided by that interval:

$$T_{\text{interval}} = \max_i T_i \qquad U_i = \frac{T_i}{T_{\text{interval}}}$$

Example: a premix unit (40 min), a reactor (90 min), and a packaging unit (60 min). The interval is 90 min, set by the reactor. Utilization is $40/90 \approx 44\%$ for the premix unit, $90/90 = 100\%$ for the reactor, and $60/90 \approx 67\%$ for packaging.

#### Estimating a Heating Phase Timeout

For a vessel of mass $m$ with specific heat $c_p$, heated through a temperature rise $\Delta T$ by an effective power $P_{\text{eff}}$ (ignoring losses):

$$t_{\text{heat}} = \frac{m\,c_p\,\Delta T}{P_{\text{eff}}}$$

For 1000 kg of water-like product ($c_p \approx 4.18$ kJ/(kg·K)), a 50 K rise, and 150 kW effective power:

$$t_{\text{heat}} = \frac{1000 \cdot 4.18 \cdot 50}{150} \approx 1393\ \text{s} \approx 23.2\ \text{min}$$

A timeout is the nominal time plus a margin $k$ chosen from measured variation:

$$t_{\text{limit}} = t_{\text{nominal}}(1+k)$$

With $k = 0.5$, the limit is about 34.8 min, which could be rounded to 35 minutes in the recipe. [Inference] This is an idealized estimate. Real vessels have heat losses, jacket dynamics, and product properties that differ from water, so the nominal time should be confirmed by commissioning data.

---

### Example: Reactor Batch Run

The unit procedure above runs with a 30-minute react time, a 20-minute cool, and a 10-minute discharge. Heating has a nominal time of 23 min 13 s. The operator places a hold during heating.

**Output**

Timeline of a batch with one hold. Times are elapsed batch time in mm:ss, and process behavior is idealized.

| Elapsed | Event | Active chart steps | Phase states | Comment |
| --- | --- | --- | --- | --- |
| 00:00 | Start command (rising edge), recipe valid, unit free | `Prep` | all Idle | T1 cleared, recipe copied to the active copy |
| 00:02 | `Recipe_Loaded` | `Charge_A`, `Charge_B` | ChargeA Running, ChargeB Running | T2 cleared, parallel divergence |
| 04:10 | Charge A quantity reached | `Charge_A_Done`, `Charge_B` | ChargeA Complete, ChargeB Running | Branch A waits |
| 06:30 | Charge B quantity reached | `Heat` | ChargeA and ChargeB Complete, then reset to Idle | T4 cleared (needs both), clients send Reset |
| 06:30 | Heat starts | `Heat` | Heat Running | Heater requested, timeout window starts |
| 14:00 | Operator hold | `Heat` | Heat Holding, then Held | Heater off, chart frozen, 7:30 of heating done |
| 17:00 | Operator restart | `Heat` | Heat Restarting, then Running | Hold lasted 3:00, timeout window restarts |
| 32:43 | Temperature reached | `React` | Heat Complete, then Idle. React Running | 15:43 remaining heating after restart |
| 62:43 | React time elapsed | `Cool` | React Complete, then Idle. Cool Running | 30:00 at temperature |
| 82:43 | Cool setpoint reached | `Discharge` | Cool Complete, then Idle. Discharge Running | 20:00 cooling |
| 92:43 | Discharge complete | `Batch_Complete` | Discharge Complete | Batch end logged |
| 93:00 | Operator acknowledgment | `Idle` | all Idle | T9 cleared, ready for the next batch |

Total elapsed time to completion is 92:43, of which 3:00 is hold time, so the process time is 89:43. Because the heat phase's timeout window restarts after a hold, the 3-minute hold did not consume any of the heating timeout.

Abort path: if `Abort_Req` becomes `TRUE` at any time, `Unit_Cmd` becomes `CMD_ABORT`. Every active phase client forwards it, each active phase goes to Aborting and then Aborted, and each phase's equipment output goes to its safe state. Once all phases have settled, `SFCInit` returns the chart to `Idle`, the requests drop, and the phases are reset to Idle after the operator's reset.

---

### Vendor and Tool Positioning

Names and behavior are version-dependent, so confirm them in the vendor documentation.

| Platform | Batch-related facilities | Notes |
| --- | --- | --- |
| IEC 61131-3 (standard) | SFC language only | The standard does not define the ISA-88 state model, so phases are built by convention |
| Rockwell Studio 5000 (Logix) with PhaseManager | Phase objects with a built-in state model and commands, plus FactoryTalk Batch as a batch server | Phase logic is written in state routines. [Unverified] Exact state names and routine layout vary by version |
| Siemens S7-GRAPH and PCS 7 with SIMATIC BATCH | S7-GRAPH sequencers for phase logic, SIMATIC BATCH for recipes and batch management | S7-GRAPH provides operating modes, supervision, and interlock per step. Verify parameter names in the manual |
| Emerson DeltaV | Phase, operation, and procedure configuration using an SFC-style language, with batch executive | [Unverified] Details differ from IEC 61131-3 SFC |
| CODESYS and TwinCAT 3 | IEC SFC with control flags, plus libraries or hand-built state-machine blocks | The ISA-88 layer is normally built by the programmer or added through a library |
| Other DCS and batch suites | Batch servers from several vendors, many following ISA-88 terminology | Capabilities and recipe formats differ |

[Inference] In large plants, recipes and the unit procedure typically live in a batch server, while the PLC or DCS controller runs phases and equipment modules. In small plants, the whole structure is often built directly in SFC in a single PLC.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Phase reports Done immediately on re-entry | Stale Complete from an earlier run | Use a `Started` latch and reset phases when the request drops |
| Recipe values change during a batch | Parameters read from the staging copy | Copy to an active control recipe and lock it |
| Product-specific numbers inside phase code | Phase not parameterized | Move all setpoints, times, and quantities into recipe parameters |
| Reaction time too short after a hold | Step timer kept counting during hold | Use a phase timer that runs only in Running, or an accumulator |
| Hold only stops some equipment | Command not broadcast to all phases | Broadcast one unit command to every active phase client |
| Parallel convergence never fires | One branch aborted, held, or timed out | Give each branch a deviation path, and abort the whole unit as one |
| Shared resource stuck as allocated | Owner not released on abort or power restart | Release on every exit path and clear ownership on restart |
| Two batches deadlock on resources | Resources acquired in different order | Acquire in a fixed order or reserve all up front |
| Outputs on after abort | Chart writes outputs, or stored actions never reset | Drive outputs from phases and equipment modules, and reset stored actions |
| Chart restarts mid-batch after power loss | Retentive marking with no resynchronization | Treat restart as a hold or abort condition and require operator action |
| Batch records incomplete | Data captured in continuously executing actions or only at the end | Capture at state changes, with batch ID and phase name |
| Phase commands ignored | Command arrives in a state where it is not valid | Define valid commands per state and report rejections |
| Behavior differs on a different PLC | Different scan, retention, or state-model semantics | Use portable constructs and document runtime assumptions |

---

### Best Practices

1. Separate **recipe** (what and how much) from **equipment** (how it is done), and keep product-specific values out of phase code.
2. Use **SFC for sequencing** at the unit procedure and operation layers, and **state-machine function blocks** for phases.
3. Give every phase the **same interface and state model**, so the unit procedure can treat all phases uniformly.
4. Use a **phase client** that converts a level request into correct command pulses and a trustworthy Done signal.
5. **Broadcast hold, stop, and abort** to every active phase, with a fixed priority order.
6. Define the **safe, restartable condition** and the **restart point** for every phase.
7. Raise a **deviation and hold** on a phase timeout, and let the operator or batch manager decide.
8. Keep **process time** separate from elapsed time, so holds do not corrupt timed phases.
9. Write physical outputs **only from equipment modules and control modules**, never from the unit procedure chart.
10. **Lock the active recipe** for the duration of a batch, and validate every download.
11. Manage shared resources with **exclusive allocation**, a fixed acquisition order, and release on every exit path.
12. Capture **batch records at state changes**, with the batch ID, phase name, and recipe version.
13. Treat a **power restart as an abort or hold condition** unless the process explicitly allows automatic resumption.
14. Do not use batch or SFC logic as a **safety function**. Implement protective functions in a safety-rated system, and review the design against applicable standards such as IEC 61511 for process industries.
15. **Test every phase** in every state, including commands in unexpected states, a hold during each phase, an abort during parallel charging, and a power cycle mid-batch.
16. Document the target runtime's behavior for scan model, retention, control flags, and timers, and confirm details against the current editions of ISA-88 / IEC 61512 and IEC 61131-3.

---

**Key Points**

- **Batch processes** make a finite quantity of product by running a recipe through ordered stages on shared equipment, and SFC is a natural fit for the sequencing.
- **ISA-88 / IEC 61512** separates the procedural model (procedure, unit procedure, operation, phase) from the physical model (process cell, unit, equipment module, control module).
- Use **SFC** for unit procedures and operations, **state-machine blocks** for phases, and ordinary function blocks for equipment and control modules.
- The **phase state model** (Idle, Running, Complete, Holding, Held, Restarting, Stopping, Stopped, Aborting, Aborted, and optionally Pausing and Paused) gives every phase a uniform response to Start, Hold, Restart, Stop, Abort, and Reset.
- A **phase client** with a `Started` latch avoids stale Complete signals and turns step requests into correct commands.
- **Recipe parameters** belong in a locked, validated control recipe. Phases should contain no product-specific numbers.
- Broadcast **hold and abort** to every active phase, including parallel branches, and define a safe and restartable condition for each phase.
- Step timers may keep counting during a hold, so timed phases need **hold-aware timing**.
- **Arbitration**, **traceability**, and **restart behavior** need explicit design, and many details are implementation-dependent.
- Batch and SFC logic is **not a safety function**. Protection of people and the environment belongs in a safety-rated system.

**Conclusion**

SFC suits batch and sequential processes because those processes are naturally described as ordered stages with waits, branches, and exceptions. Good designs combine that strength with the structure of ISA-88: recipes carry the product knowledge, unit procedures sequence phases, phases follow a standard state model, and equipment modules own the physical outputs. Details such as the handshake between a step and a phase, hold-aware timing, locked recipes, resource release on every exit path, and restart behavior after power loss are where batch systems succeed or fail. Many of these are implementation-dependent, so they should be tested and documented for the target controller. This control logic complements a properly engineered safety system and never replaces it.

**Related Topics**

- Initial Step and Execution Rules
- Alternative and Parallel Branches
- Jumps and Loops
- Step Timers and Step Flags
- Manual Override in SFC
- Error and Abort Handling in SFC
- GRAFCET Relationship
- ISA-88 / IEC 61512 Batch Control Standards
- Phase State Models and PackML
- Recipe Management and Formula Handling
- Equipment Arbitration and Resource Allocation
- Batch Reporting, Traceability, and Electronic Records
- ISA-95 and MES Integration
- Process Safety Systems and IEC 61511