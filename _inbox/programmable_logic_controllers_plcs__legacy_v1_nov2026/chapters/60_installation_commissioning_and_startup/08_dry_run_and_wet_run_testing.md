## Dry Run and Wet Run Testing


### Purpose and Scope

**Dry run testing** is the functional testing of a PLC-controlled system **without the actual process material or process energy** present. Equipment is operated with no product, no process fluid, no raw material, and often with hazardous loads uncoupled or de-energized, so that the control logic, sequences, interlocks, alarms, HMI behavior, and mechanical motion can be exercised safely. **Wet run testing** (also called water run, process-fluid trial, or commissioning with process medium) is the functional testing of the same system **with a real or representative process medium** flowing or present, typically water, a substitute fluid, inert material, or a non-hazardous test product, before the real product is introduced.

The two stages answer different questions:

| Aspect | Dry Run | Wet Run |
| --- | --- | --- |
| Process medium | None (empty tanks, empty pipes, empty conveyors) | Water, substitute fluid, inert material, or surrogate product |
| Primary question | Does the control logic, sequence, interlock, and mechanical motion behave as designed? | Does the system behave as designed under real hydraulic, thermal, and dynamic conditions? |
| Typical risk level | Lower, since no process hazard is present | Higher, since fluid, pressure, level, temperature, and flow are real |
| Signals | Mostly simulated, forced, or manually stimulated | Real process signals from real instruments |
| Typical findings | Logic errors, wrong interlock sense, motor rotation, limit switch positions, HMI errors | Instrument response, control loop tuning, leaks, valve behavior, cavitation, level dynamics, timing issues |
| Typical timing | After I/O verification and loop checks | After successful dry run, before introducing the real product |

Both stages sit within commissioning, after power-up, firmware and software loading, network verification, and I/O verification, and before process startup with real product and performance testing. They are normally performed as part of Site Acceptance Testing (SAT), the on-site verification that follows the Factory Acceptance Test (FAT) at the vendor's facility.

**Key Points**

- A dry run proves **logic and mechanical function**. A wet run proves **process behavior** under real conditions.
- Do **not** skip the dry run. Faults found with water in the system cost far more than faults found with an empty system.
- Use a **graduated approach**: increase energy, hazard, and automation level in steps, with a go/no-go decision at each hold point.
- Every test must have a **written procedure**, acceptance criteria, a safe-state definition, and a recorded result.
- Terminology varies by industry. "Dry run", "cold commissioning", "no-load test", "water run", "hot commissioning", and "process trial" overlap, so define the terms in the project test plan.
- Behavior of specific equipment varies by manufacturer, so confirm each step against vendor documentation and the project procedures.

---

### Terminology

| Term | Definition |
| --- | --- |
| Dry run (cold commissioning) | Functional testing with no process medium and, where applicable, no process energy. |
| Wet run (water run, hot commissioning) | Functional testing with a real or substitute process medium. The term "hot" may also refer to applying heat. |
| Surrogate / substitute medium | A safe stand-in for the real process material (for example water for a liquid product, or sand or inert pellets for a bulk solid). |
| Hold point | A defined stage in the test plan where work stops until a designated person approves proceeding. |
| Safe state | A defined condition of the equipment and process in which no hazard is present, to which the system returns on a fault or stop. |
| Sequence of operations | Ordered steps and conditions by which a machine or process runs (for example fill, heat, hold, drain). |
| Interlock | Logic condition that prevents or forces an action to protect people, equipment, or the process. |
| Permissive | Condition that must be true before an action is allowed. |
| Cause-and-effect matrix | Table relating each cause (such as a high-level switch) to its effects (such as a pump trip and alarm). |
| Manual / Auto / Semi-auto mode | Operating modes in which the operator commands devices directly, the sequence runs automatically, or a mix of both. |
| Simulation | Using test signals or program overrides to emulate field signals or process conditions. |
| Forcing | Overriding the value of an I/O point or data element from the programming tool. |
| Bump test | A very short start of a motor to check its direction of rotation. |
| No-load test | Operation of rotating equipment without its mechanical load. |
| Hydrotest (hydrostatic test) | Pressure test of piping or vessels with water to prove integrity. Normally a separate mechanical activity. |
| Flushing / blowing / passivation | Mechanical or chemical cleaning of piping before process fluid is introduced. Separate from control testing but often sequenced ahead of a wet run. |
| Loop tuning | Adjustment of PID parameters to give the desired closed-loop response. |
| Punch list | Record of outstanding defects with an owner and a retest requirement. |
| Permit-to-work | Formal authorization to perform a defined task under defined safety conditions. |
| LOTO | Lockout/Tagout: method of isolating and securing energy sources during work. |
| Fail-safe / fail state | The state an output or final element takes on a fault or loss of signal or power. |

---

### Position in the Commissioning Sequence

The raw SVG below shows the graduated nature of the test stages and the increasing process involvement at each step.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img">
<title>Graduated Commissioning Stages and Hold Points (svg_diagram)</title>
<rect x="0" y="0" width="900" height="380" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Graduated Commissioning Stages and Hold Points (svg_diagram)</text>
<rect x="20" y="60" width="150" height="90" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="95" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Power-up, I/O,</text>
<text x="95" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Loop Checks</text>
<text x="95" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Static checks</text>
<rect x="200" y="60" width="150" height="90" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="275" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Dry Run</text>
<text x="275" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">No medium, simulated</text>
<text x="275" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">or manual signals</text>
<rect x="380" y="60" width="150" height="90" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="455" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Wet Run</text>
<text x="455" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Water or surrogate,</text>
<text x="455" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">real instruments</text>
<rect x="560" y="60" width="150" height="90" rx="6" fill="#fde8e8" stroke="#a02020" />
<text x="635" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Process Startup</text>
<text x="635" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Real product,</text>
<text x="635" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">real hazards</text>
<rect x="740" y="60" width="140" height="90" rx="6" fill="#f0e8fe" stroke="#5a2a9a" />
<text x="810" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Performance Test</text>
<text x="810" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Capacity, quality,</text>
<text x="810" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">acceptance</text>
<line x1="170" y1="105" x2="200" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#dw1)" />
<line x1="350" y1="105" x2="380" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#dw1)" />
<line x1="530" y1="105" x2="560" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#dw1)" />
<line x1="710" y1="105" x2="740" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#dw1)" />
<circle cx="185" cy="185" r="12" fill="#c62828" />
<text x="185" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">H1</text>
<circle cx="365" cy="185" r="12" fill="#c62828" />
<text x="365" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">H2</text>
<circle cx="545" cy="185" r="12" fill="#c62828" />
<text x="545" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">H3</text>
<circle cx="725" cy="185" r="12" fill="#c62828" />
<text x="725" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">H4</text>
<text x="185" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ready for dry run</text>
<text x="365" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ready for wet run</text>
<text x="545" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ready for product</text>
<text x="725" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ready for performance</text>
<rect x="20" y="260" width="860" height="95" rx="6" fill="#f5f5f5" stroke="#666666" />
<text x="450" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Graduated Approach Principle (svg_diagram)</text>
<text x="450" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Each stage adds energy, hazard, and automation. A hold point (H1 to H4) requires closed punch items,</text>
<text x="450" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">signed records, and a go/no-go decision before the next stage begins.</text>
<text x="450" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Defects found early are cheaper and safer to correct.</text>
</svg>

---

### Test Workflow Overview

```mermaid
flowchart TD
    A["Prerequisites complete: power-up, firmware, network, I/O, loop checks"] --> B["Hold point H1: readiness review for dry run"]
    B --> C["Dry run: manual mode device tests"]
    C --> D["Dry run: interlocks, permissives, alarms, trips"]
    D --> E["Dry run: automatic sequences with simulation"]
    E --> F["Dry run: abnormal and fault scenarios"]
    F --> G{"Dry run acceptance met?"}
    G -->|"No"| H["Correct, log on punch list, retest"]
    H --> C
    G -->|"Yes"| I["Hold point H2: readiness review for wet run"]
    I --> J["Prepare medium, flushing, leak checks, safe limits"]
    J --> K["Wet run: manual operation with medium"]
    K --> L["Wet run: control loops, tuning, verification of instruments"]
    L --> M["Wet run: automatic sequences with medium"]
    M --> N["Wet run: abnormal scenarios, trips, restart after faults"]
    N --> O{"Wet run acceptance met?"}
    O -->|"No"| P["Drain to safe state, correct, retest"]
    P --> K
    O -->|"Yes"| Q["Remove forces and simulations, final backup, hold point H3"]
    Q --> R["Handover to process startup with real product"]
```

---

### Prerequisites

#### Documentation

- **Functional design specification (FDS)** or control narrative describing sequences, modes, and alarms.
- **Cause-and-effect matrix** and interlock list with setpoints, delays, and priorities.
- **P&IDs, loop diagrams, I/O list, and electrical schematics** at the as-built revision.
- **Approved test procedure** with step-by-step instructions, expected results, acceptance criteria, and sign-off blocks.
- **Risk assessment and permits**, including hazard identification for each test stage (for example HAZOP findings applied to the test plan).
- **Software baseline record** (PLC, HMI, drive parameters) and a backup taken before testing.
- **Operating and maintenance manuals** for pumps, valves, motors, drives, and packaged equipment.

#### Readiness Conditions

- Mechanical completion and installation inspection are certified for the equipment under test.
- Power-up, firmware and software loading, network verification, I/O verification, and loop checks are complete, and critical punch items are closed.
- Emergency stops and safety circuits have been verified independently.
- Motor rotation, coupling, lubrication, and guarding have been checked.
- Test equipment, tools, and temporary supplies are available and calibrated where results form acceptance evidence.
- Personnel are trained and briefed, roles are assigned (test director, operator, field observer, safety officer), and communication methods are established.
- The affected plant areas are clear, barricaded where required, and operations has authorized the testing.

---

### Dry Run Testing

#### Objectives

- Prove that every device responds to commands in the correct direction, with the correct feedback.
- Prove that interlocks, permissives, trips, and alarms operate with the intended logic, setpoints, delays, and priorities.
- Prove that sequences step through all states and transitions correctly, including holds, aborts, and restarts.
- Prove that the HMI and SCADA present correct states, commands, alarms, and trends.
- Prove that the system reaches and holds a safe state on faults.
- Find logic and configuration errors before real process conditions can make them dangerous.

#### Preparation for the Dry Run

1. Confirm that process connections are isolated or that the equipment is empty.
2. Disconnect or de-energize loads that could be damaged by dry operation. Pumps, for example, can be damaged by running without liquid, and mechanical seals depend on a liquid film.
3. Uncouple motors from driven equipment for rotation checks where practical, and re-couple after the direction is confirmed.
4. Define how process signals will be simulated (see the simulation methods below) and record each simulation.
5. Place the program in a known initial state, with forces and simulations documented.
6. Brief the team on the sequence of tests, communication, and the stop procedure.

#### Simulation Methods

The value of a test depends on how close the simulated signal is to the real condition. Prefer the method closest to the real signal.

| Method | How It Works | What It Proves | Limitation |
| --- | --- | --- | --- |
| Real stimulus | Actuate the actual device (move a float switch, apply pressure with a hand pump) | The complete signal path and the logic | Not always practical or safe |
| Field-level simulation | Jumper a contact, inject mA with a calibrator at the transmitter | Wiring, module, and logic | Does not test the sensor itself |
| Program simulation mode | A designed commissioning mode that substitutes a signal value | Logic and HMI | Does not test wiring or field devices |
| Forcing | Override an I/O point from the programming software | Logic and output channels | Removes protection, can mask faults, must be logged |
| Process simulator or digital twin | Software model that reproduces process response | Sequences and control logic under dynamic conditions | Fidelity depends on the model |

For simulated process dynamics, a simple first-order model of a tank level can be used to drive the program during a dry run. The level $h$ in a tank with cross-sectional area $A$, inflow $Q_{in}$, and outflow $Q_{out}$ follows:

$$A\,\frac{dh}{dt} = Q_{in} - Q_{out}$$

A program-based simulation can integrate this relationship each scan:

$$h_{k+1} = h_k + \frac{Q_{in} - Q_{out}}{A}\,\Delta t$$

where $\Delta t$ is the scan or simulation interval.

**Example**

A tank of area 2.0 m² receives 0.010 m³/s (10 L/s) while an outlet valve is closed ($Q_{out} = 0$). The level rise per second is:

$$\Delta h = \frac{0.010}{2.0} \times 1 = 0.005\ \text{m per second}$$

A level rise from 0.5 m to 1.5 m would take $\frac{1.0}{0.005} = 200$ seconds. A simulation that scales this rate lets the team exercise fill, high-level alarm, and overflow protection logic without water.

A Structured Text sketch of a simulated tank follows. Syntax and data types differ across platforms.

```pascal
// Commissioning simulation of tank level (illustrative)
FUNCTION_BLOCK FB_TankSim
VAR_INPUT
    SimEnable   : BOOL;    // Commissioning simulation enable
    CommissionOK: BOOL;    // Authorization (key switch or permission)
    InValveOpen : BOOL;    // Inlet valve open feedback
    OutValveOpen: BOOL;    // Outlet valve open feedback
    AreaM2      : REAL := 2.0;
    QInM3s      : REAL := 0.010;  // Inflow when valve open
    QOutM3s     : REAL := 0.008;  // Outflow when valve open
    DtS         : REAL := 0.1;    // Execution interval in seconds
    TimeScale   : REAL := 5.0;    // Run the simulation faster than real time
END_VAR
VAR_OUTPUT
    LevelM      : REAL;    // Simulated level (feeds the scaling block)
    SimActive   : BOOL;    // For HMI annunciation
END_VAR
VAR
    Qin, Qout   : REAL;
END_VAR

SimActive := SimEnable AND CommissionOK;

IF SimActive THEN
    Qin  := SEL(InValveOpen,  0.0, QInM3s);
    Qout := SEL(OutValveOpen, 0.0, QOutM3s);
    LevelM := LevelM + ((Qin - Qout) / AreaM2) * DtS * TimeScale;
    IF LevelM < 0.0 THEN LevelM := 0.0; END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Simulation code is a test aid. Restrict it to a commissioning authorization, annunciate its status on the HMI, and remove or disable it before production, following the project's change control.

#### Dry Run Test Stages

**Stage D1: Manual device tests**

1. For each motor, perform a bump test to confirm the direction of rotation, with the driven equipment uncoupled where required.
2. For each valve, command open and closed and verify travel direction, limit feedback, and stroke time against the specification.
3. For each drive, verify the start, stop, and speed reference, and the feedback signals (running, fault, speed).
4. For each solenoid, damper, heater contactor (without power to the heater element), and other actuator, verify command and feedback.
5. Verify that **manual mode interlocks** protect equipment even when operated by hand (for example no start when the discharge valve is closed).
6. Verify indicator lamps, horns, beacons, and the HMI faceplates.

**Example: Valve Stroke Check**

| Valve | Command | Expected Travel Time | Measured | Feedback | Result |
| --- | --- | --- | --- | --- | --- |
| XV-101 | Open | 8 s | 7.6 s | Open LS on, Closed LS off | Pass |
| XV-101 | Close | 8 s | 8.2 s | Closed LS on, Open LS off | Pass |
| XV-102 | Open | 8 s | No movement | No feedback change | Fail (air supply isolated) |

Values are illustrative.

**Stage D2: Interlocks, permissives, and alarms**

Using the cause-and-effect matrix, exercise each cause and verify each effect.

1. Create the cause by real stimulus or the preferred simulation method.
2. Observe the alarm text, priority, timestamp, and acknowledgment behavior.
3. Observe the interlock action (trip, inhibit, or permissive removal) and its time response.
4. Verify reset behavior: whether the interlock latches, what is required to reset, and whether the equipment restarts automatically or waits for an operator action.
5. Verify delays, deadbands, and setpoints against the alarm and trip list.

**Example: Cause-and-Effect Test Record**

| Cause | Setpoint | Expected Effect | Observed Effect | Alarm | Result |
| --- | --- | --- | --- | --- | --- |
| LSHH-201 high-high level | ON | Close XV-101, stop P-101 | XV-101 closed, P-101 stopped | LAHH-201 priority 1 | Pass |
| PSLL-310 low-low pressure | ON | Stop P-102 after 5 s | P-102 stopped after 2 s | PALL-310 priority 1 | Fail (delay set to 2 s, specified 5 s) |
| ES-001 E-stop | Pressed | All outputs to safe state | As expected | ESD alarm | Pass |

**Stage D3: Automatic sequences with simulated conditions**

1. Run each sequence from start to completion with simulated signals providing the step transition conditions.
2. Verify every state, transition, timer, and condition against the sequence description (for example a state diagram or sequential function chart).
3. Test **holds**, **aborts**, and **resumes** from each significant step.
4. Verify that the sequence cannot start when its permissives are not met, and that it stops safely when a condition is lost mid-sequence.
5. Verify the sequence's **step timeouts** and the alarms they generate.
6. Verify mode transitions (Manual to Auto, Auto to Manual) and that they do not cause unexpected output changes (bumpless behavior).

The following state-flow test pattern can be used to track coverage of a sequence:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Filling: Start and permissives OK
    Filling --> Heating: Level at fill setpoint
    Filling --> Hold: Hold request
    Heating --> Soaking: Temperature at setpoint
    Soaking --> Draining: Soak timer complete
    Draining --> Idle: Level low and valve closed
    Hold --> Filling: Resume
    Filling --> Aborted: Abort or trip
    Heating --> Aborted: Abort or trip
    Soaking --> Aborted: Abort or trip
    Aborted --> Idle: Reset and safe state confirmed
```

Test coverage can be tracked as the fraction of defined transitions exercised:

$$\text{Transition coverage} = \frac{N_{tested}}{N_{total}} \times 100\%$$

**Example**

If a sequence has 24 defined transitions and 21 have been exercised and passed:

$$\text{Coverage} = \frac{21}{24} \times 100\% = 87.5\%$$

The remaining transitions (often abort and fault paths) are the ones most likely to hide defects, so acceptance criteria typically require all transitions to be exercised or a documented justification.

**Stage D4: Abnormal and fault scenarios**

| Scenario | Action | Expected Behavior |
| --- | --- | --- |
| Controller Stop and restart | Stop the CPU and start it again during a sequence | Outputs go to the configured fail state, and the sequence does not restart unsafely |
| Power loss and recovery | Remove and restore control power (in a safe condition) | Restart strategy per the design (operator reset or defined auto-resume) |
| Communication loss to remote I/O or drive | Disconnect the network | Diagnostic, alarm, and defined device fault action |
| Instrument failure | Simulate wire break or bad-quality signal | Bad-quality flag, alarm, and the programmed fallback or trip |
| Feedback failure | Prevent a valve or motor feedback from arriving | Feedback-failure alarm after the timeout, and a safe action |
| HMI or SCADA failure | Disconnect the HMI | Controller continues in a safe condition, operator access restored on reconnect |
| Operator error | Command conflicting actions from the HMI | Interlocks prevent the unsafe action |
| Emergency stop | Press the E-stop during a sequence | System goes to the safe state, and a deliberate reset is required to restart |

#### Dry Run Acceptance Criteria

The dry run is generally accepted when:

- All manual device tests pass, with deviations corrected and retested.
- All cause-and-effect entries have been exercised, and all interlocks and alarms behave per the specification.
- All sequences have been executed through every normal path, and every abort, hold, and fault path has been exercised or formally waived.
- Abnormal scenarios produce the designed safe response.
- The HMI and SCADA display correct data and accept commands correctly.
- Forces and simulations are recorded, and a plan exists to remove them.
- Open punch items are categorized (the typical categories are those that must be closed before the wet run, and those that can be closed afterward), and the critical ones are closed.

---

### Transition from Dry Run to Wet Run

Before introducing any medium, hold a formal readiness review (hold point). A typical checklist:

| Item | Verification |
| --- | --- |
| Dry run records | Signed, with punch items categorized and critical items closed |
| Mechanical readiness | Piping hydrotested and certified, flushed and cleaned where required, supports and gaskets complete |
| Safety systems | Relief valves installed and set, emergency showers and containment ready where hazardous media are involved, safety interlocks verified |
| Medium | Type, quantity, quality, temperature, and supply confirmed, with disposal and drainage routes available |
| Instruments | Process connections complete, impulse lines filled and vented, instrument isolation valves in the correct position |
| Simulations and forces | Cleared or formally authorized, with the log updated |
| Leak and spill control | Drip trays, bunds, and spill kits in place, and a response plan understood |
| Personnel | Briefed, roles assigned, and authorized, with emergency contacts available |
| Weather and utilities | Power, air, water, steam, and drains available and stable |
| Rollback plan | Defined procedure to drain, depressurize, and return to a safe state |

The decision to proceed belongs to the designated authority, normally the commissioning manager with operations and the safety officer.

---

### Wet Run Testing

#### Objectives

- Verify that real instruments respond correctly to real process changes, and that scaling, units, and direction are right in practice.
- Verify hydraulic, pneumatic, and thermal behavior of the equipment (pump flow and pressure, valve response, heating and cooling rates).
- Tune control loops and verify their stability and response.
- Verify that sequences run correctly with real process timing, including fill times, settling, and response lags that simulation did not capture.
- Detect leaks, vibration, noise, cavitation, water hammer, and other mechanical or process problems.
- Verify that trips, alarms, and the safe-state response work under real conditions.
- Build confidence and operator familiarity before the real product is introduced.

#### Choice of Medium

| Medium | Typical Use | Considerations |
| --- | --- | --- |
| Clean water | Liquid process systems, utilities, cooling loops | Density and viscosity differ from many products, so pump and flow behavior will differ. Corrosion and contamination limits may apply (for example drying requirements after testing). |
| Water with additive or inert substitute | Systems requiring a specific density or viscosity | Substitute must be safe and compatible with materials. |
| Inert gas or compressed air | Pneumatic systems, gas lines | Stored energy is hazardous, so pressure limits and relief protection are critical. |
| Inert solid or surrogate material | Conveyors, feeders, hoppers, packaging lines | Flow behavior may differ from the real product. |
| Low-hazard surrogate chemical | When water is unsuitable | Requires its own hazard assessment and disposal plan. |
| Real product at reduced scale | Final stage of graduated testing | Treated as part of startup, with its own hazard controls. |

Water is not always acceptable. Some systems (for example certain cryogenic, high-purity, or hydrocarbon systems) can be damaged or contaminated by water, and some designs cannot support its weight. Verify the design limits, including the **density effect on loads and instruments**. For a vessel, the hydrostatic pressure at the bottom is:

$$P = \rho\,g\,h$$

**Example**

A tank filled to 4 m with water ($\rho \approx 1000\ \text{kg/m}^3$) produces:

$$P = 1000 \times 9.81 \times 4 = 39{,}240\ \text{Pa} \approx 39.2\ \text{kPa}$$

If the design fluid is lighter (for example a hydrocarbon at $\rho \approx 800\ \text{kg/m}^3$), the same level would indicate a different hydrostatic pressure, so a differential-pressure level transmitter ranged for the design fluid will read a different value on water. The correct approach is to **temporarily adjust the range or apply a density correction in the program**, then restore the design setting and record the change. The level reading on water is:

$$h = \frac{\Delta P}{\rho_{water}\,g}$$

and the level the transmitter would read on the design fluid is corrected by the ratio of specific gravities. Track every temporary change in the force and change log.

#### Wet Run Test Stages

**Stage W1: Initial filling and leak checks**

1. Fill slowly, in steps, while personnel observe flanges, valves, instrument connections, and seals for leaks.
2. Vent trapped air from lines, pumps, and instrument impulse lines. Air pockets cause erratic flow and level readings.
3. Verify that level, pressure, and flow instruments respond in the correct direction and scale.
4. Compare instrument readings with independent references (sight glasses, local gauges, dip sticks, or portable meters).
5. Stop and correct any leak before proceeding.

**Stage W2: Manual operation with medium**

1. Start pumps and other equipment one at a time, in manual mode, after confirming the suction condition and a minimum flow path.
2. Verify pump operating points against the pump curve: flow, differential pressure, current, vibration, noise, and temperature.
3. Verify valve behavior under flow, including response time, travel, and seating.
4. Verify that interlocks continue to protect equipment with real signals (for example low-suction-pressure trips).
5. Verify the instruments against independent references at several points of the operating range.

A pump's hydraulic power and the electrical load can be sanity-checked:

$$P_{hyd} = \rho\,g\,Q\,H$$

where $Q$ is the flow in m³/s and $H$ is the head in meters.

**Example**

A water pump delivers 0.020 m³/s (20 L/s) at 30 m head:

$$P_{hyd} = 1000 \times 9.81 \times 0.020 \times 30 = 5{,}886\ \text{W} \approx 5.9\ \text{kW}$$

The shaft power is higher by the factor $1/\eta_{pump}$, and the motor electrical input higher again by the motor and drive efficiency. A measured motor current far outside the expected value suggests a problem such as wrong rotation, blocked flow, or a worn pump. Compare against the manufacturer's performance curve rather than relying on this calculation alone.

**Stage W3: Control loop verification and tuning**

1. Place each control loop in manual and verify that the controller output moves the final element and that the process variable responds in the correct direction (the loop's **action**).
2. Perform step tests (a small change in the output with the loop in manual), and record the response to identify process gain, time constant, and dead time.
3. Select initial tuning from the response, and enter it in the controller.
4. Switch to automatic at a stable operating point, and observe the response to setpoint changes and disturbances.
5. Refine the tuning for the required stability and speed, and check behavior at several operating points and at the extremes of the range.
6. Verify anti-windup, output limits, rate limits, and the bumpless transfer between modes.

For a first-order-plus-dead-time process model, the process gain is estimated from a step test as:

$$K_p = \frac{\Delta PV}{\Delta OP}$$

where $\Delta PV$ is the change in the process variable (in percent of range) and $\Delta OP$ is the change in the controller output (in percent). With a dead time $\theta$ and time constant $\tau$ from the response curve, classical tuning rules can provide starting values. For example, one commonly cited set of Ziegler–Nichols open-loop PI settings is:

$$K_c = \frac{0.9\,\tau}{K_p\,\theta}, \qquad T_i = 3.33\,\theta$$

**Example**

A temperature loop steps the output by 10 percent and the process variable rises by 15 percent of range. The response indicates $\theta = 20$ s and $\tau = 120$ s:

$$K_p = \frac{15}{10} = 1.5$$



$$K_c = \frac{0.9 \times 120}{1.5 \times 20} = 3.6, \qquad T_i = 3.33 \times 20 \approx 66.6\ \text{s}$$

[Inference] Starting values from open-loop rules are often aggressive for processes with a large dead time, and they commonly need detuning to obtain acceptable overshoot. The final tuning should be verified on the real process, and many projects use other methods (lambda tuning, internal model control, or vendor autotuners) instead.

**Stage W4: Automatic sequences with medium**

1. Run each sequence in automatic mode with real signals, from start to completion.
2. Compare real step durations (fill, heat, hold, drain) with the design values and the simulation timing, and adjust timers and transition conditions that the real process invalidated.
3. Verify the correct handling of real disturbances, such as foaming, level ripple, noise on signals, and settling time.
4. Verify that the sequence handles real **stopping and restarting** (for example hold mid-fill, then resume).
5. Verify product or batch records, recipe handling, and report generation where applicable.
6. Record cycle times, flow rates, temperatures, and other performance figures for later comparison.

**Stage W5: Abnormal scenarios with medium**

| Scenario | Action | Expected Behavior |
| --- | --- | --- |
| High-high level | Raise the level to the trip point (carefully, with overflow protection ready) | Inlet closes, pumps stop, alarm raised, and no spill |
| Low suction or dry-run protection | Reduce the suction level or close the suction valve briefly | Pump trips before damage, with alarm |
| Loss of a pump (duty/standby) | Trip the duty pump | Standby starts per the design, with the alarm raised |
| Valve fails to move | Isolate the actuator air briefly or inhibit the feedback | Feedback timeout alarm, and the safe action |
| Power or air loss | Remove control power or the air supply (in a safe condition) | Fail-safe positions achieved, and recovery per the design |
| Instrument signal failure | Disconnect a transmitter | Bad-quality alarm, fallback, or trip as designed |
| Emergency stop | Press the E-stop with flow established | The safe state is reached without damage, and restart requires deliberate resets |

Abnormal tests with real medium carry real hazards (overflow, water hammer, overpressure), so they require the strict controls listed under Safety, and many are performed with limiting measures such as reduced flow, reduced setpoints, or temporary additional protection.

**Stage W6: Operator and system integration**

- Verify the operator workflows on the HMI with real data: start, stop, setpoint change, alarm response, shift handover.
- Verify trends, historian logging, event records, and reports against actual process behavior.
- Verify the integration with other systems (SCADA, MES, utilities, packaging lines) under real data conditions.
- Provide operator familiarization, which is often combined with the wet run.

#### Wet Run Acceptance Criteria

The wet run is generally accepted when:

- No leaks, mechanical problems, or abnormal vibration or noise remain unresolved.
- Instruments agree with independent references within the specified tolerance.
- Control loops are tuned to meet the specified stability, response, and disturbance rejection.
- All sequences complete correctly in automatic mode with real process timing, and the cycle times meet the design.
- All abnormal scenarios produce the designed safe response.
- Temporary changes (adjusted ranges, density corrections, reduced limits, forces, simulations) are removed or formally accepted, and the design values are restored.
- The system is drained, dried, and cleaned as required by the next stage.
- Records are complete and signed, and open punch items are categorized and assigned.

---

### Safety Management During Tests

The following controls apply to both stages, with the level of control increasing for the wet run.

| Hazard | Control |
| --- | --- |
| Unexpected equipment motion | Permit-to-work, LOTO where needed, personnel clear of rotating and moving parts, guarded equipment, and clear communication before each command |
| Electrical hazards | Qualified personnel only, proper PPE, and authorized energized-work practices (for example those required by NFPA 70E or an equivalent) |
| Stored energy (pressure, spring, gravity) | Depressurize and verify zero energy before opening, relief valves set and verified, and pressure limits for tests defined |
| Overflow and spills | Level limits and high-level protection verified before filling, bunds and drains ready, and a spill response plan |
| Water hammer and surge | Slow valve operation, correct sequence of pump starts and valve openings, and verification of stroke times |
| Hot surfaces, steam, and cryogenics | Insulation, barriers, PPE, and defined exclusion zones |
| Hazardous media | Avoid them in testing where possible, and where unavoidable use a specific hazard assessment, containment, and emergency response |
| Slips, trips, and falls | Housekeeping, temporary hose management, and drainage |
| Confined spaces | Confined-space entry permits for tanks and vessels |
| Overridden protections | Every force, bypass, or simulation logged, authorized, time-limited, and removed |
| Fatigue and communication errors | Defined shifts, a single test director, and a standard call-and-response command protocol |

**Stop-work authority.** Anyone involved in a test should be able to call a stop when something looks wrong. The restart requires the test director's authorization, and a review of the cause.

**Forces, bypasses, and simulations.** Record each in a log with the reason, the authorizer, the times, and the removal confirmation. Review the log at every hold point. Safety-rated I/O and safety functions should not be forced or simulated unless the safety manual and the safety lifecycle procedure allow it.

---

### Records and Documentation

#### Test Record Structure

For each test step, record:

| Field | Entry |
| --- | --- |
| Test ID and description | Per the procedure |
| Preconditions | Mode, equipment state, simulations active |
| Action | What was done |
| Expected result | From the specification |
| Actual result | Measured or observed values |
| Pass / Fail | With reference to the acceptance criterion |
| Deviation or punch item reference | If failed or modified |
| Tester, witness, and date | Names and signatures |

**Example: Sequence Test Record**

| Step | Description | Expected | Actual | Result |
| --- | --- | --- | --- | --- |
| 4 | Fill to 80 percent | 150 s at 10 L/s, inlet closes at 80 percent | 162 s, inlet closes at 80 percent | Pass (within the 10 percent timing tolerance) |
| 5 | Heat to 60 °C | Reach setpoint within 20 min | 27 min | Fail (heater capacity or tuning, open punch item) |
| 6 | Hold for 10 min | Temperature within ±1 °C | ±0.6 °C | Pass |

Values are illustrative.

#### Punch List Management

| Category | Meaning | Typical Rule |
| --- | --- | --- |
| A | Prevents safe operation or the next test stage | Must close before proceeding |
| B | Does not prevent the next stage but must close before startup | Closed before the hold point for product |
| C | Minor or cosmetic | Closed before final handover, or accepted with a plan |

Categories and rules differ by project.

A short script can summarize punch items from a spreadsheet export and identify blockers for the next hold point:

```python
import csv
from collections import Counter

# punch.csv columns: id,category,status,description  (category A/B/C, status OPEN/CLOSED)
with open("punch.csv", newline="") as f:
    rows = list(csv.DictReader(f))

open_items = [r for r in rows if r["status"].strip().upper() == "OPEN"]
counts = Counter(r["category"].strip().upper() for r in open_items)

print("Open items by category:", dict(counts))

blockers = [r for r in open_items if r["category"].strip().upper() == "A"]
if blockers:
    print("HOLD POINT BLOCKED. Category A items open:")
    for r in blockers:
        print(f"  {r['id']}: {r['description']}")
else:
    print("No category A items open. Hold point may proceed, subject to review.")
```

**Output**

```text
Open items by category: {'A': 1, 'B': 3, 'C': 5}
HOLD POINT BLOCKED. Category A items open:
  P-017: XV-102 air supply isolated, valve does not stroke
```

Values are illustrative.

#### Completion Package

At the end of each stage, the package typically contains: signed test records, the punch list with status, the force and simulation log with removal confirmation, the software baseline and a post-test backup, redlined drawings and updated as-built documents, instrument adjustment records, tuning parameter records, and a stage completion certificate signed by the designated authorities.

---

### Common Faults and Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| Motor runs in the wrong direction | Phase sequence wrong, drive parameter, wiring | Swap two phases or correct the drive direction setting, and recheck the bump test |
| Valve opens on a close command | Reversed positioner action, inverted logic, wrong actuator type (air-to-open vs air-to-close) | Verify the actuator action, the positioner configuration, and the logic sense |
| Sequence stalls at a step | Transition condition not met, wrong feedback tag, simulation not active, timeout too short | Review the step conditions online, check the feedback and simulation status |
| Interlock does not trip in the dry run | Wrong setpoint, delay too long, the cause tag not mapped, input forced | Compare with the cause-and-effect matrix, check the tag mapping and the force table |
| Equipment restarts unexpectedly after reset | Latching missing, auto-restart logic, interlock cleared while the start command was still present | Review the reset and start logic, and require a new start command after a reset |
| Level reading wrong with water | Transmitter ranged for a different density, wet or dry leg error, air in impulse lines | Apply a temporary range or density correction, vent and fill the impulse lines, and restore the design values afterward |
| Flow reading erratic | Air in the line, partially filled pipe, instrument installed with insufficient straight run, wrong square-root setting | Vent, check the installation, and confirm where the square-root extraction occurs |
| Pump trips on low suction or low flow in the wet run | Air entrainment, valve sequence, suction strainer blocked, low-flow protection setpoint too tight | Vent, verify the valve sequence, clean the strainer, and review the protection settings |
| Cavitation noise or vibration | Insufficient net positive suction head, throttled suction, high flow beyond the curve | Correct the suction conditions and operate within the pump curve |
| Control loop oscillates | Gain too high, dead time underestimated, valve stiction, wrong action, noisy signal | Reduce the gain, check the valve for stiction and hysteresis, verify the loop action, and filter the signal |
| Control loop sluggish | Gain too low, integral time too long, output limits restricting, valve undersized | Increase the gain, reduce the integral time, review the limits and the valve sizing |
| Water hammer on valve closure | Fast valve stroke, long pipeline, pump stop without a controlled ramp | Increase the stroke time, ramp the pump, and review the surge protection |
| Alarm flood during the test | Setpoints not suited to the test conditions, simulation values out of range, unfiltered noisy signals | Review alarm settings, apply filtering and deadbands, and temporarily suppress with authorization and a log |
| Results differ between dry and wet run | Simulation was too simplistic, process lags not modeled, instrument errors | Update the timers and the conditions from the real data, and retest affected dry-run cases |
| Forces or simulation still active at the wet run | Not cleared after the dry run | Review the force table and the simulation flags, clear them, and recheck the affected tests |
| Leak at an instrument connection | Fitting not tightened, wrong gasket, damaged thread | Depressurize and isolate, correct the connection, and retest |
| Temperature overshoot in the heating step | Aggressive tuning, heater too large, sensor lag | Detune, add rate limiting or a ramp, and check the sensor position |
| Data mismatch between HMI and local indicator | Scaling error, wrong tag mapping, unit mismatch | Compare the raw value, the scaling, and the units, and correct the configuration |

---

### Safety and Best Practices

- Use a **written, reviewed procedure** for every test, with a safe-state definition, acceptance criteria, and hold points. Do not improvise during testing.
- Complete the dry run before the wet run, and the wet run before real product. Do not skip stages to recover schedule.
- Appoint a **single test director** who authorizes each step, and use a standard call-and-response protocol between the engineering station and the field.
- Simulate at the lowest practical level, and use forcing sparingly, one point at a time, with every force logged and removed.
- Restrict commissioning simulation modes to an authorized key or permission, annunciate them on the HMI, and remove them before production.
- Test **abnormal and fault cases**, not only normal operation, since they are the cases where protection matters most.
- Verify safety devices, relief valves, and emergency stops **before** introducing energy or medium, and never bypass them to make a test easier.
- Introduce the medium **gradually**, with observers at the points of highest risk, and with a defined drain and depressurize procedure.
- Check the compatibility of the test medium with the materials and with the design loads, including the weight and the density effect, and plan for drying or cleaning where residue is unacceptable.
- Compare instruments against **independent references** during the wet run, since agreement with the PLC alone does not prove accuracy.
- Record **real timings and values** from the wet run, and use them to update timers, setpoints, and the baseline.
- Restore every temporary change (ranges, limits, bypasses, adjusted setpoints) to the design values, and confirm by a documented review and a final backup.
- Keep a current backup of the PLC, HMI, and drive configuration before testing, after every change, and at the end of each stage.
- Update the as-built drawings, I/O lists, and software documentation during the tests, not afterward.
- Re-test the affected functions after any logic or configuration change, in proportion to the change impact.
- Behavior of specific equipment, controllers, and media varies by manufacturer and by process, so confirm each step against the vendor documentation, the project procedures, and the applicable safety requirements.

**Conclusion**

Dry run and wet run testing form a graduated proof of a PLC-controlled system. The dry run uses simulation and an empty process to prove that logic, interlocks, sequences, alarms, and the operator interface behave as designed, so that errors are found when they are cheapest and safest to fix. The wet run introduces a real or surrogate medium to prove instrument response, hydraulic and thermal behavior, loop tuning, real process timing, and fail-safe behavior under realistic conditions. With written procedures, hold points, controlled use of forcing and simulation, thorough records, and restoration of all temporary changes, the project reaches process startup with a verified, documented, and recoverable control system.

**Related Topics**

- I/O verification and forcing
- Loop checks and instrument calibration
- Interlock and cause-and-effect verification
- Emergency stop and safety circuit verification
- Control loop tuning and PID commissioning
- Sequence of operations and state machine testing
- Process simulation and digital twins for commissioning
- Hydrotesting, flushing, and cleaning of piping systems
- Site Acceptance Testing and Factory Acceptance Testing
- Process startup and performance testing
- Punch list management and system handover
- Commissioning safety management and permits to work