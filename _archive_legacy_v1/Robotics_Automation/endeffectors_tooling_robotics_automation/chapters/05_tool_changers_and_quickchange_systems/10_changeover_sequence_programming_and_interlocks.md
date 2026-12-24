## Changeover Sequence Programming and Interlocks


### Overview

A robotic **tool changer** (quick-change system) couples a **master plate** on the robot flange to a **tool plate** on the end-effector. A **changeover** is the complete automated procedure by which the robot deposits the tool it holds, retrieves a different one, and returns to production. The mechanical hardware makes this possible, but the **sequence program** and **interlocks** make it safe and reliable.

- **Changeover sequence**: the ordered set of motions, utility actions, sensor checks, and lock commands that exchange one tool for another.
- **Interlock**: a logic condition (hardware or software) that permits or blocks an action based on the state of the system. For example, "unlock is permitted only if the tool is seated in its stand and all utilities are safe."
- **Permissive**: a condition that must be true before a step begins.
- **Confirmation (feedback)**: a sensor-based condition that must be true after a step for the sequence to advance.

A well-designed changeover program is a **state machine** with explicit entry conditions, timeouts, fault states, and recovery paths, not a linear list of commands. Sensor types, signal names, and controller syntax differ by robot brand and changer vendor, so the code and values here are representative. Confirm details against the changer data sheet, the robot controller manual, and the project risk assessment.

**Key Points**

- Every step needs a permissive (before) and a confirmation (after); commands without feedback are unsafe.
- The unlock command is the most hazardous single action in the sequence and must be guarded by multiple independent conditions.
- Timeouts convert "waiting forever" into a detected fault.
- Safe defaults: after power loss, restart, or fault, the system must not command unlock.
- Safety-relevant interlocks belong in a safety-rated controller or circuit, not only in the standard robot program.

### Signals and Data Model

A changeover program relies on a defined set of inputs and outputs. Names below are illustrative.

**Inputs (from changer, stand, and process)**

| Signal | Source | Meaning |
| --- | --- | --- |
| `LOCKED` | Changer lock sensor | Coupling is fully locked |
| `UNLOCKED` | Changer unlock sensor | Coupling is fully unlocked |
| `TOOL_ON_MASTER` | Changer or plate-presence sensor | Tool plate is seated against master plate |
| `STAND_OCC[n]` | Stand slot sensor | Slot $n$ holds a tool |
| `STAND_SEATED[n]` | Stand seated sensor | Tool in slot $n$ is fully at rest position |
| `TOOL_ID` | ID reader (resistor code, RFID, bus) | Identity of the tool on the master plate |
| `AIR_OK` | Pressure switch or transducer | Lock supply pressure at or above minimum |
| `UTIL_SAFE` | Aggregated or individual checks | Power off, fluid stopped, vacuum released, air exhausted |
| `PART_PRESENT` | Gripper or vacuum sensor | Workpiece held by the tool |
| `STAND_GUARD_OK` | Cell safety system | Guarding and access state permit automatic operation |

**Outputs (from controller)**

| Signal | Meaning |
| --- | --- |
| `CMD_LOCK` | Drive changer to locked state |
| `CMD_UNLOCK` | Drive changer to unlocked state (guarded) |
| `EN_POWER`, `EN_AIR`, `EN_FLUID`, `EN_VAC` | Enable each utility |
| `BLOWOFF` | Air pulse to clean mating faces |
| `STAND_LATCH[n]` | Actuate stand retention latch (if fitted) |

**Program data**

- A **tool table**: tool number, expected `TOOL_ID`, mass, center of gravity, TCP, stand slot, required utilities, and approach poses.
- A **current tool** variable, updated only after a verified pickup or drop-off.
- **Pose data** per slot: `pre-approach`, `approach`, `seat` (rest), and `retreat` positions, taught on the installed stand.

### State Machine Architecture

Model the changeover as explicit states so every transition has defined conditions.

```mermaid
stateDiagram-v2
    [*] --> Idle_Tool_Mounted
    Idle_Tool_Mounted --> Validate_Request: new tool requested
    Validate_Request --> Fault: invalid tool or slot state
    Validate_Request --> Safe_Process_State: request valid
    Safe_Process_State --> Move_To_Drop: process stopped, part handled
    Move_To_Drop --> Seat_Tool: at stand pre-approach
    Seat_Tool --> Utilities_Off: seated sensor active
    Utilities_Off --> Unlock: UTIL_SAFE true
    Unlock --> Retract_Empty: UNLOCKED confirmed
    Retract_Empty --> Move_To_Pick: master plate clear
    Move_To_Pick --> Engage_New_Tool: at new stand pre-approach
    Engage_New_Tool --> Lock: plates mated, tool present
    Lock --> Verify_Lock: CMD_LOCK issued
    Verify_Lock --> Verify_ID: LOCKED and AIR_OK
    Verify_ID --> Extract: ID matches table
    Extract --> Enable_Utilities: tool clear of stand
    Enable_Utilities --> Update_Tool_Data: utilities confirmed
    Update_Tool_Data --> Idle_Tool_Mounted: TCP, payload, current tool updated
    Seat_Tool --> Fault: timeout or sensor mismatch
    Unlock --> Fault: timeout or sensor mismatch
    Lock --> Fault: timeout or sensor mismatch
    Verify_ID --> Fault: ID mismatch
    Fault --> Held_Safe: motion stopped, unlock inhibited
    Held_Safe --> Recovery: authorized operator action
    Recovery --> Idle_Tool_Mounted: state verified
```

### Drop-Off Sequence (Depositing a Tool)

| Step | Action | Permissive (before) | Confirmation (after) |
| --- | --- | --- | --- |
| 1 | Stop process, place or release workpiece as required | Process in safe state | `PART_PRESENT` as expected |
| 2 | Move to stand pre-approach pose | Path clear, guarding OK | Pose reached |
| 3 | Verify slot empty | `STAND_OCC[n]` false | Slot state confirmed |
| 4 | Approach along tool axis at reduced speed | Slot empty | Pose reached |
| 5 | Seat tool at rest position | Approach complete | `STAND_SEATED[n]` true |
| 6 | Engage stand latch (if fitted) | Seated | Latch feedback closed |
| 7 | Disable and vent utilities | Seated | `UTIL_SAFE` true |
| 8 | Command unlock | Seated, latch closed, `UTIL_SAFE`, robot stationary | `UNLOCKED` true, `LOCKED` false |
| 9 | Retract master plate along tool axis | `UNLOCKED` | Master clear of tool |
| 10 | Set current tool to none | Retracted | Data updated |

**Rule**: the unlock command is evaluated as a logical AND of several independent conditions:

$$U_{permit} = S_{seated} \wedge S_{occupied} \wedge U_{safe} \wedge R_{still} \wedge G_{ok} \wedge \neg F_{fault}$$

where $S_{seated}$ is the stand seated sensor, $S_{occupied}$ the slot-occupied sensor, $U_{safe}$ the utilities-safe state, $R_{still}$ robot at rest, $G_{ok}$ guarding state permitting operation, and $F_{fault}$ any active fault. If any term is false, unlock is blocked.

### Pick-Up Sequence (Acquiring a Tool)

| Step | Action | Permissive (before) | Confirmation (after) |
| --- | --- | --- | --- |
| 1 | Verify no tool on master | Current tool is none, `TOOL_ON_MASTER` false | State consistent |
| 2 | Verify master is unlocked and clean | `UNLOCKED` true | Optional blow-off complete |
| 3 | Move to stand pre-approach pose | Path clear | Pose reached |
| 4 | Verify slot occupied and seated | `STAND_OCC[n]` and `STAND_SEATED[n]` true | Confirmed |
| 5 | Approach along tool axis at reduced speed | Slot verified | Plates mated, `TOOL_ON_MASTER` true |
| 6 | Command lock | `TOOL_ON_MASTER`, robot stationary | `LOCKED` true, `UNLOCKED` false |
| 7 | Verify lock pressure | Lock commanded | `AIR_OK` true |
| 8 | Read and verify tool ID | `LOCKED` | ID matches tool table |
| 9 | Release stand latch (if fitted) | Locked and ID verified | Latch feedback open |
| 10 | Extract tool along tool axis | Latch open | Tool clear of stand |
| 11 | Load tool data: TCP, payload, CoG | ID verified | Controller data updated |
| 12 | Enable utilities in order | Locked, ID verified | Utility feedback OK |
| 13 | Set current tool | All checks passed | Data updated |

**Rule**: robot motion away from the stand is permitted only if:

$$M_{permit} = L_{locked} \wedge \neg L_{unlocked} \wedge P_{ok} \wedge I_{match} \wedge \neg F_{fault}$$

with $L_{locked}$ and $L_{unlocked}$ the two independent lock sensors, $P_{ok}$ the lock pressure condition, and $I_{match}$ the tool identity check.

### Utility Sequencing Within the Changeover

Utilities must be enabled and disabled in a safe order relative to the lock state. Requirements vary with the utility modules and vendor.

**Enable order (after lock and ID verified)**

1. Signal and communications (bus, sensors)
2. Power (24 V, motor power)
3. Pneumatic and vacuum
4. Fluid

**Disable order (before unlock)**

1. Stop process actions and release any workpiece per the process
2. Fluid stopped and depressurized
3. Vacuum released, air exhausted or held by valved ports
4. Power off
5. Signal last, if needed for the ID and status

Disabling power before unlock avoids arcing at electrical contacts, and stopping fluid before decoupling avoids pressure surges. Fail-safe gripper behavior on air loss must be considered so a workpiece is not dropped unintentionally.

### Programming Patterns

**Pattern 1: Guarded command with confirmation and timeout**

Illustrative structured-text-style pseudocode (syntax differs by controller):

```plaintext
FUNCTION LockTool() : BOOL
    IF NOT (TOOL_ON_MASTER AND ROBOT_STATIONARY AND NOT FAULT) THEN
        RAISE_FAULT("LOCK_PERMISSIVE_FAIL")
        RETURN FALSE
    END_IF

    CMD_UNLOCK := FALSE
    CMD_LOCK   := TRUE
    START_TIMER(T_LOCK, 2.0s)

    WHILE NOT (LOCKED AND NOT UNLOCKED) DO
        IF TIMER_EXPIRED(T_LOCK) THEN
            RAISE_FAULT("LOCK_TIMEOUT")
            RETURN FALSE
        END_IF
    END_WHILE

    IF NOT AIR_OK THEN
        RAISE_FAULT("LOCK_PRESSURE_LOW")
        RETURN FALSE
    END_IF
    RETURN TRUE
END_FUNCTION
```

**Pattern 2: Guarded unlock**

```plaintext
FUNCTION UnlockTool(slot) : BOOL
    IF NOT (STAND_OCC[slot] AND STAND_SEATED[slot] AND UTIL_SAFE
            AND ROBOT_STATIONARY AND GUARD_OK AND NOT FAULT) THEN
        RAISE_FAULT("UNLOCK_INHIBITED")
        RETURN FALSE
    END_IF

    CMD_LOCK   := FALSE
    CMD_UNLOCK := TRUE
    START_TIMER(T_UNLOCK, 2.0s)

    WHILE NOT (UNLOCKED AND NOT LOCKED) DO
        IF TIMER_EXPIRED(T_UNLOCK) THEN
            CMD_UNLOCK := FALSE
            RAISE_FAULT("UNLOCK_TIMEOUT")
            RETURN FALSE
        END_IF
    END_WHILE
    RETURN TRUE
END_FUNCTION
```

**Pattern 3: Tool table driven changeover**

Data-driven design avoids hard-coded sequences for each tool pair.

```plaintext
TOOL_TABLE[t] = { id_code, slot, mass, cog, tcp, utilities, poses }

PROCEDURE ChangeTool(target)
    IF current_tool = target THEN RETURN
    IF current_tool <> NONE THEN DropOff(current_tool)
    PickUp(target)
    ASSERT current_tool = target
END_PROCEDURE
```

**Pattern 4: Exclusive slot ownership**

For multi-robot cells sharing a rack, use a **mutex or slot reservation** so two robots cannot target the same slot or occupy the same approach path.

**Design principles for the program**

- **Timeouts on every wait**, with distinct fault codes per step for diagnosis.
- **Idempotent, recoverable steps**: a step should be safe to retry after a fault when state is re-verified.
- **State-derived, not assumed**: after restart or fault, read sensors to determine actual state rather than trusting stored variables.
- **Reduced speed and force** near stands, using the controller's speed limits for the approach zone.
- **Single writer** for lock outputs: only the changeover routine drives `CMD_LOCK` and `CMD_UNLOCK`, so other tasks cannot conflict.
- **No unlock by default**: outputs initialize to the locked or hold state on power-up.

### Interlock Layers

Interlocks operate at several levels, from mechanical to supervisory.

| Layer | Implementation | Examples |
| --- | --- | --- |
| Mechanical | Physical design of stand and changer | Stand latch retention, self-locking coupling, hard stops |
| Pneumatic | Valve arrangement and circuit | Redundant valves in unlock path, spring-return to locked, check valve on lock line |
| Hardwired electrical | Relays or safety modules | Unlock enable requires seated-sensor contacts in series |
| Safety controller | Safety PLC or safety-rated robot function | Dual-channel monitoring, discrepancy checks, safe stop |
| Robot program | Standard controller logic | Permissive checks, sequence state, timeouts |
| Supervisory (cell PLC / MES) | Cell-level coordination | Slot reservation, tool inventory, production scheduling |

**Layering principle**: the program checks are the first line but must not be the only line. For hazards such as dropping a heavy tool, the final unlock authority should be enforced independently of the standard program, for example by a safety-rated circuit that cuts the unlock output when the seated sensor is not active.

**Common interlock set**

- **Unlock inhibit**: blocked unless the tool is seated in its stand and utilities are safe.
- **Motion inhibit**: robot cannot depart with a tool unless lock is confirmed and pressure is adequate.
- **Slot conflict**: drop-off blocked into an occupied slot, pickup blocked from an empty slot.
- **Wrong-tool inhibit**: process enable blocked if ID does not match the program.
- **Utility inhibit**: no utility enabled unless lock, ID, and tool presence are verified.
- **Lock-loss response**: loss of `LOCKED` or `AIR_OK` while a tool is mounted triggers a controlled stop and disables utilities.
- **Guard and access interlock**: automatic changeover blocked when the stand area is accessed, for example during manual reload.
- **Collision inhibit**: changeover motions monitored by the robot's collision or overload protection.

### Sensor Redundancy and Discrepancy Checking

- Use **two independent lock sensors** (locked and unlocked). Valid states are exactly one active. Both active or both inactive beyond a short window indicates a fault or an intermediate state.
- **Discrepancy time**: allow a brief window for mechanical travel, then declare a fault if the state does not settle. A representative value is on the order of a second or less, but the correct value depends on changer stroke time and should come from the data sheet. [Inference]
- Where the risk assessment demands it, use **dual-channel, safety-rated inputs** with cross-monitoring and a test procedure.
- **Sensor validity**: check that a sensor is not stuck by requiring it to change state during the sequence at least once (for example, the seated sensor must go inactive when the tool is removed).

| Sensor state | Interpretation | Response |
| --- | --- | --- |
| `LOCKED`=1, `UNLOCKED`=0 | Locked | Normal |
| `LOCKED`=0, `UNLOCKED`=1 | Unlocked | Normal |
| `LOCKED`=0, `UNLOCKED`=0 | In transit or fault | Wait within timeout, then fault |
| `LOCKED`=1, `UNLOCKED`=1 | Sensor or mechanical fault | Immediate fault, inhibit unlock and motion |

### Fault Handling and Recovery

Faults during changeover leave the system in an uncertain physical state, so recovery must be deliberate.

| Fault | Typical cause | Immediate response | Recovery |
| --- | --- | --- | --- |
| Lock timeout | Misalignment, low pressure, debris | Stop, hold state, alert | Verify seating and pressure, retry once, then manual check |
| Unlock timeout | Pressure loss, binding, sensor fault | Stop, keep utilities off, inhibit motion | Inspect mechanically, verify sensors, retry |
| Tool ID mismatch | Wrong tool in slot, ID reader fault | Return tool or stop, block process | Correct slot contents, re-read |
| Slot occupied on drop | Tool left in slot, sensor fault | Abort drop-off | Clear slot, confirm sensor |
| Slot empty on pickup | Tool missing, sensor fault | Abort pickup | Restock tool, verify sensor |
| Seated sensor not active | Tool not fully at rest, misaligned stand | Do not unlock | Reseat, check stand alignment |
| Lock pressure low | Supply failure, leak | Controlled stop, inhibit unlock | Restore pressure, verify lock |
| Lock lost while moving | Mechanical failure, pressure loss | Controlled stop, guard area | Inspect tool and changer before restart |
| Part present unexpectedly | Workpiece left on tool | Abort changeover | Clear workpiece per procedure |

**Recovery principles**

- **Never auto-unlock on recovery.** Recovery routines must re-verify state from sensors and require operator authorization for any step that could release a tool.
- **Reconstruct state**: read lock, presence, ID, and stand sensors to decide whether the robot has a tool, whether the tool is in a slot, or whether it is in an undefined position.
- **Manual intervention paths** must be safe: if a tool must be removed by hand, the procedure must control stored energy, lock out the robot, and support the tool.
- **Limit automatic retries**: one or two retries with re-verification are typical, followed by a held fault so a persistent mechanical problem does not cause repeated crashes.
- **Log faults** with the step, sensor states, and timestamp for diagnosis.

### Timing and Cycle Time

Changeover time is non-productive, so it should be minimized without sacrificing safety.

$$T_{change} = T_{move,drop} + T_{seat} + T_{unlock} + T_{move,pick} + T_{engage} + T_{lock} + T_{verify} + T_{util}$$

Approaches to reduce it:

- **Optimize path planning** between process area and stands, placing frequently used tools closest.
- **Overlap non-conflicting steps**, for example begin moving toward the next stand as soon as the master plate has cleared the parked tool, and load tool data during retraction.
- **Use fast, reliable feedback sensors** so waits end as soon as state is confirmed rather than at fixed delays.
- **Avoid fixed delays** in favor of sensor-based transitions with timeouts.
- **Pre-stage tools** in the order needed and organize slots by usage frequency.
- **Reduce approach zone speed only as far as needed** for safe, low-wear engagement.

**Example**

A changeover has these representative durations (hypothetical): move to drop 1.8 s, seat 0.6 s, utilities off 0.3 s, unlock 0.5 s, retract and move to pick 1.6 s, engage 0.6 s, lock 0.5 s, verify pressure and ID 0.4 s, extract and enable utilities 0.8 s.

$$T_{change} = 1.8 + 0.6 + 0.3 + 0.5 + 1.6 + 0.6 + 0.5 + 0.4 + 0.8 = 7.1\ \text{s}$$

If the cell performs 40 changeovers per shift, the non-productive time is $40 \times 7.1 = 284\ \text{s}$, about 4.7 minutes per shift. Overlapping the tool-data load and the move away from the stand might save roughly 0.5 s per change, or about 20 s per shift, but any overlap must not begin until the lock and ID interlocks are satisfied.

**Output**

| Quantity | Value |
| --- | --- |
| Changeover time | 7.1 s |
| Changeovers per shift | 40 |
| Non-productive time per shift | 284 s (approx. 4.7 min) |

### Payload and Tool Data Handling

After each pickup, the controller must use the correct dynamic model for the tool actually mounted.

- **Load tool data on verified ID**: TCP, mass, center of gravity, and inertia for the identified tool are activated only after ID verification.
- **Do not run at full speed with wrong payload data**: an incorrect mass or CoG can cause overload alarms, tracking error, or unsafe speed limits. Before payload data is updated, restrict speed.
- **Workpiece payload**: when a workpiece is gripped, update the payload again, and revert after release.
- **Clear tool data on drop-off**, so the controller does not carry a stale TCP into the next motion.
- **Verify TCP if the process requires it**: for high-precision tasks, follow the pick-up with a TCP check or per-mount recalibration.

### Safety Standards and Validation

Relevant frameworks (applicability depends on the machine, region, and application):

- **ISO 10218-1/-2**: safety requirements for industrial robots and robot systems.
- **ISO 12100**: general principles of machinery risk assessment and risk reduction.
- **ISO 13849-1** and **IEC 62061**: design and performance levels of safety-related control functions, relevant to unlock and motion interlocks.
- **ISO/TS 15066**: collaborative operation, relevant when tools or changeovers occur near people.
- **IEC 61131-3**: programming languages for PLCs, relevant when the sequence runs on a PLC.

**Validation activities**

- **Sequence walk-through** with each tool at reduced speed and, for the first run, with utilities disabled.
- **Fault injection**: disconnect a seated sensor, force pressure loss, present the wrong tool, occupy a slot, and confirm the correct fault and safe state.
- **Unlock inhibit test**: attempt unlock at the wrong pose or with the tool not seated and confirm it is blocked at every layer.
- **Power-cycle test**: cycle controller and valve power at each state and confirm no unintended unlock.
- **Timing test**: verify timeouts are longer than worst-case normal travel and shorter than a hazardous delay.
- **Endurance test**: run a large number of changeovers and monitor for drift, sensor misses, or wear.
- **Documentation**: record the signal list, sequence, interlock matrix, fault codes, and test results.

### Common Mistakes

- Issuing lock or unlock commands without waiting for sensor confirmation.
- Using fixed delays in place of feedback, so slow mechanical response leads to premature motion.
- Allowing unlock based on program position alone, without a physical seated sensor.
- Relying on a stored "current tool" variable after restart instead of reading sensors.
- Leaving outputs in an unlock-capable state at power-up or after a fault.
- Omitting timeouts, so a stuck sensor hangs the cell silently.
- Enabling utilities before verifying lock and tool ID.
- Failing to update payload and TCP data after a change, causing overload faults or inaccurate motion.
- Implementing safety-critical unlock interlocks only in the standard robot program.
- Automatically retrying repeatedly after a mechanical fault, causing damage.
- Not handling the case where a workpiece is still held at drop-off.
- Letting multiple tasks or robots write to the lock outputs or use the same slot.

**Key Points**

- Structure the changeover as a state machine with permissives, confirmations, timeouts, and fault states.
- Guard unlock with independent conditions (seated, occupied, utilities safe, robot stationary, guarding OK, no fault), and guard departure with lock, pressure, and ID checks.
- Use redundant lock sensors with discrepancy checking, and derive state from sensors rather than assumptions.
- Layer interlocks from mechanical through safety-rated hardware to program logic, so no single failure releases a tool.
- Sequence utilities relative to lock state, and update tool and payload data only after ID verification.
- Recovery must never auto-unlock, must reconstruct actual state, and must limit retries.
- Validate with fault injection, power-cycle, and endurance tests, and confirm all details against vendor and standards documentation.

### Related Topics

- Fail-safe locking and loss-of-pressure behavior
- Utility modules (pneumatic, electrical, signal, fluid, vacuum) and their sequencing
- Tool stands, storage racks, and docking stations
- Tool identification methods (RFID, resistor codes, bus-based ID)
- Safety-rated control architectures (ISO 13849-1, IEC 62061) and safe stop categories
- Payload identification and dynamic model configuration in robot controllers
- Multi-robot coordination and shared resource management
- Diagnostics, logging, and predictive maintenance for tool changers