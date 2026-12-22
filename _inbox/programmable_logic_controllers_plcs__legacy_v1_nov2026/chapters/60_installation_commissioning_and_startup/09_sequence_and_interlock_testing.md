## Sequence and Interlock Testing


### Purpose and Scope

**Sequence testing** is the structured verification that a PLC program executes the ordered steps of an automatic process (fill, heat, hold, drain, start-up, shutdown, changeover) correctly, with the right transition conditions, timing, actions, modes, and recovery behavior. **Interlock testing** is the structured verification that the protective and permissive logic of the system prevents unsafe or damaging actions and forces a defined safe response when abnormal conditions occur. The two are tested together because most interlocks act on sequences (by inhibiting a start, holding a step, or aborting a run), and most sequences depend on interlocks to protect equipment while they run.

Both activities answer a layered set of questions:

| Layer | Question Answered | Typical Evidence |
| --- | --- | --- |
| Specification | Is there an unambiguous, approved description of the expected behavior? | Functional design specification (FDS), control narrative, state diagrams, cause-and-effect matrix |
| Device level | Does each device respond to its commands and report feedback correctly under protection? | Manual mode test records |
| Interlock level | Does each cause produce exactly the specified effects, with the specified delay, alarm, latching, and reset behavior? | Cause-and-effect test records |
| Sequence level | Does every step, transition, timer, and mode change behave as specified? | Sequence test records, transition coverage |
| Abnormal level | Does the system reach and hold a safe state on faults, power loss, communication loss, and operator error? | Fault scenario records |
| Restart and recovery | Does the system recover safely, without unintended motion, after a stop or trip? | Restart test records |
| Documentation | Are results, deviations, bypasses, and changes recorded and reconciled with the controlled documents? | Signed test sheets, punch list, as-built updates |

Sequence and interlock testing take place during commissioning, after power-up, firmware and software loading, network verification, I/O verification, and loop checks, and normally span the dry run and wet run stages. They are performed as part of Site Acceptance Testing (SAT), the on-site verification that follows the Factory Acceptance Test (FAT) at the vendor's facility. They are repeated, in whole or in part, after program changes, device replacement, or modification of setpoints.

**Key Points**

- Test against a **written specification**, not against the program. A program tested only against itself proves nothing about whether it does the right thing.
- Exercise **every** cause in the cause-and-effect matrix and **every** transition in each sequence, including abort, hold, fault, and restart paths.
- Test interlocks with the **most realistic stimulus available**. A forced input proves logic, not wiring or sensors.
- Verify **both** the action (what happens) and the **non-action** (what must not happen), including that equipment does not restart unexpectedly after a reset.
- Safety Instrumented Functions (SIFs) and safety-rated logic follow the safety lifecycle (for example IEC 61511 for the process industry, or ISO 13849 and IEC 62061 for machinery) and their own validation rules. Standard-logic test practice does not replace them.
- Behavior of specific controllers, safety relays, and platforms varies by manufacturer and firmware version, so confirm each step against vendor documentation and project procedures.

---

### Terminology

| Term | Definition |
| --- | --- |
| Sequence | Ordered set of steps with defined actions and transition conditions that automates a process or machine cycle. |
| Step / state | A distinct stage of a sequence in which defined actions are active (for example "Filling"). |
| Transition | Condition that causes movement from one step to another. |
| Permissive | Condition that must be true before an action is allowed (for example "discharge valve open" before a pump may start). |
| Interlock | Logic that prevents an action or forces a protective action to protect people, equipment, or the process. |
| Trip | Interlock action that stops equipment or the process, usually latching until reset. |
| Latching / non-latching | A latching trip remains active after the cause clears until reset. A non-latching one clears when the cause clears. |
| Reset | Deliberate operator or system action that clears a latched condition. |
| Bypass / override | Intentional, authorized disabling of an interlock, normally time-limited and logged. |
| Cause-and-effect (C&E) matrix | Table relating each cause (such as a high-level switch) to its effects (such as a pump stop and an alarm). |
| Safety Instrumented Function (SIF) | A safety function implemented by a sensor, logic solver, and final element to achieve a defined risk reduction. |
| SIL | Safety Integrity Level: discrete level of risk reduction defined in IEC 61508 and IEC 61511. |
| Safe state | A defined condition of equipment and process in which no hazard is present, to which the system goes on a fault or stop. |
| Hold | Temporary suspension of a sequence at a step, with the ability to resume. |
| Abort | Termination of a sequence, normally driving equipment to a defined state. |
| Step timeout | Maximum time allowed in a step before a fault is declared. |
| Debounce / delay | Time a condition must persist before it is accepted, to prevent false actions. |
| Deadband / hysteresis | Difference between the activation and release values of a condition, to prevent chatter. |
| Bumpless transfer | Mode change that causes no abrupt output change. |
| Fail state / fault action | The state an output or final element takes on a fault, stop, or loss of signal or power. |
| Dry run / wet run | Functional testing without and with process medium, respectively. |
| Forcing | Overriding the value of an I/O point or data element from the programming tool. |
| Punch list | Record of outstanding defects with an owner and a retest requirement. |
| Proof test | Periodic test of a safety function to reveal undetected failures. |
| Transition coverage | Fraction of defined sequence transitions exercised in testing. |

---

### Architecture of Interlocks and Sequences

Interlocks and sequences are layered. Protective layers sit **below** the sequence so that protection works even when the sequence is wrong, stalled, or in manual operation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img">
<title>Layers of Sequence Control and Interlock Protection (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Layers of Sequence Control and Interlock Protection (svg_diagram)</text>
<rect x="40" y="55" width="520" height="55" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="300" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 5: Recipe and Batch / Supervisory Control</text>
<text x="300" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Phase requests, parameters, scheduling</text>
<rect x="40" y="120" width="520" height="55" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="300" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 4: Sequence Logic</text>
<text x="300" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Steps, transitions, timers, holds, aborts</text>
<rect x="40" y="185" width="520" height="55" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="300" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 3: Equipment Control Modules</text>
<text x="300" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Motor, valve, drive blocks with permissives and equipment interlocks</text>
<rect x="40" y="250" width="520" height="55" rx="6" fill="#fde8e8" stroke="#a02020" />
<text x="300" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 2: Process Protection Interlocks</text>
<text x="300" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">High-level, low-suction, over-temperature trips</text>
<rect x="40" y="315" width="520" height="55" rx="6" fill="#f0e8fe" stroke="#5a2a9a" />
<text x="300" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Layer 1: Safety Functions</text>
<text x="300" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">E-stop, safety relays, SIFs, hardwired protection</text>
<line x1="600" y1="85" x2="600" y2="340" stroke="#333333" stroke-width="2" marker-end="url(#si1)" />
<text x="620" y="130" font-family="Arial, sans-serif" font-size="12" fill="#111111">Authority increases</text>
<text x="620" y="148" font-family="Arial, sans-serif" font-size="12" fill="#111111">toward the bottom:</text>
<text x="620" y="166" font-family="Arial, sans-serif" font-size="12" fill="#111111">a lower layer can</text>
<text x="620" y="184" font-family="Arial, sans-serif" font-size="12" fill="#111111">always override a</text>
<text x="620" y="202" font-family="Arial, sans-serif" font-size="12" fill="#111111">higher layer, and a</text>
<text x="620" y="220" font-family="Arial, sans-serif" font-size="12" fill="#111111">higher layer cannot</text>
<text x="620" y="238" font-family="Arial, sans-serif" font-size="12" fill="#111111">override a lower one.</text>
<text x="450" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Test from the bottom up: protection first, then equipment, then sequences (svg_diagram)</text>
</svg>

The consequence for testing is **bottom-up order**: prove protective layers first, then equipment-level permissives, and only then the automatic sequences that rely on them. Testing a sequence before its interlocks are proven risks exercising real hazards with unproven protection.

---

### Test Workflow Overview

```mermaid
flowchart TD
    A["Collect approved FDS, C&E matrix, state diagrams, alarm and trip list"] --> B["Review specification for ambiguity and gaps"]
    B --> C["Prepare test procedure, test cases, and acceptance criteria"]
    C --> D["Prerequisites check: I/O verified, loops checked, E-stops verified"]
    D --> E["Hold point: authorization, permits, safety briefing"]
    E --> F["Test safety functions and hardwired protection per safety validation plan"]
    F --> G["Test equipment-level permissives and interlocks in manual mode"]
    G --> H["Test process protection interlocks: C&E matrix cause by cause"]
    H --> I["Test sequences: normal path, step by step"]
    I --> J["Test holds, aborts, resumes, mode changes, step timeouts"]
    J --> K["Test abnormal scenarios and restart behavior"]
    K --> L{"All acceptance criteria met?"}
    L -->|"No"| M["Correct, log on punch list, regression test"]
    M --> G
    L -->|"Yes"| N["Remove forces, simulations, and bypasses; final backup"]
    N --> O["Sign off, update as-builts, hand over to startup"]
```

---

### Phase 1: Specification Review and Test Design

#### Source Documents

- **Functional design specification (FDS) or control narrative** describing sequences, modes, alarms, setpoints, and fault responses.
- **Cause-and-effect matrix** listing each initiating cause, its setpoint, its delay, and each resulting effect.
- **Sequence descriptions**: state diagrams, sequential function charts (SFC), flowcharts, or step tables.
- **Alarm and trip list** with setpoints, priorities, delays, deadbands, and latching behavior.
- **P&IDs, loop diagrams, and electrical schematics** at the as-built revision.
- **Safety requirements specification (SRS)** and safety validation plan for safety functions.
- **Hazard and risk study outputs** (for example HAZOP and LOPA recommendations) that identify required protections.
- **Approved test procedure** with step-by-step instructions, expected results, and sign-off blocks.
- **Software baseline record** and a program backup taken before testing begins.

#### Reviewing the Specification

Before writing tests, review the specification for problems that testing cannot resolve:

| Problem | Example | Action |
| --- | --- | --- |
| Ambiguity | "Stop the pump on high level" without a setpoint or reset rule | Obtain a written clarification from the design authority |
| Missing behavior | No defined response to loss of a feedback signal | Raise a change request and add the requirement |
| Conflicting requirements | Sequence restarts automatically, but the C&E says reset is manual | Resolve with the design authority before testing |
| Untestable requirement | "Operate reliably" | Convert to a measurable criterion |
| Missing safe state | No defined state for a valve on air loss | Define and document |

Tests written from an ambiguous specification produce results that cannot be accepted or rejected objectively.

#### Test Case Structure

Each test case should specify:

| Field | Content |
| --- | --- |
| Test ID | Unique identifier traceable to a requirement (for example a C&E row or sequence step) |
| Objective | The behavior being verified |
| Preconditions | Mode, equipment state, simulations and forces permitted, process conditions |
| Stimulus | How the cause is created (real, field simulation, program simulation, or force) |
| Expected result | Actions, alarms, timing, latching, and non-actions |
| Acceptance criterion | Pass/fail rule with tolerance |
| Safety precautions | Hazards and controls |
| Recorded result and sign-off | Observed values, tester, witness, date |

#### Traceability

A **traceability matrix** links each requirement to one or more test cases and results, which proves that nothing in the specification was left untested.

$$\text{Requirement coverage} = \frac{N_{requirements\ tested}}{N_{requirements\ total}} \times 100\%$$

A short script can check that every C&E row has a test result:

```python
import csv

# ce_matrix.csv columns: cause_id,description
# results.csv    columns: cause_id,result   (PASS / FAIL)

def load(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f))

ce = load("ce_matrix.csv")
res = load("results.csv")

required = {r["cause_id"] for r in ce}
status = {r["cause_id"]: r["result"].strip().upper() for r in res}

untested = sorted(required - set(status))
failed = sorted(c for c, s in status.items() if s == "FAIL")
extra = sorted(set(status) - required)
passed = sum(1 for c in required if status.get(c) == "PASS")

print(f"C&E rows     : {len(required)}")
print(f"Passed       : {passed}")
print(f"Failed       : {len(failed)} {failed}")
print(f"Untested     : {len(untested)} {untested}")
print(f"Not in matrix: {len(extra)} {extra}")
print(f"Coverage     : {100.0 * passed / len(required):.1f} %")
```

**Output**

```text
C&E rows     : 6
Passed       : 4
Failed       : 1 ['LSHH-201']
Untested     : 1 ['PSLL-310']
Not in matrix: 0 []
Coverage     : 66.7 %
```

Values are illustrative.

---

### Phase 2: Prerequisites and Preparation

#### Readiness Conditions

- Power-up, firmware and software loading, network verification, I/O verification, and loop checks are complete, and critical punch items are closed.
- Instruments feeding interlocks are calibrated or verified, and their ranges, units, and scaling are confirmed.
- Emergency stop circuits and hardwired safety functions have been verified independently of the PLC where required.
- Motor rotation, valve travel direction, and fail positions are verified.
- Protective devices (relief valves, rupture discs, overload relays) are installed and set where they form part of the protection concept.
- The latest approved program is loaded and matches the offline master, and a backup exists.
- Forces, simulations, and bypasses are recorded, and a removal plan exists.
- Personnel are trained and briefed, with roles assigned (test director, PLC operator, field observer, safety officer), and communication is established.
- Permits are issued, isolation or lockout/tagout is applied where needed, and operations has authorized the testing.

#### Selecting the Stimulus

The evidential value of a test depends on how close the stimulus is to the real condition. Prefer the highest level that is safe and practical.

| Level | Method | What It Proves | Limitation |
| --- | --- | --- | --- |
| 1 | Real process condition (actual high level, real pressure) | Sensor, wiring, logic, final element | Hazardous or impractical for many trips |
| 2 | Real stimulus applied to the sensor (hand pump, test cup, calibrator on a temperature sensor, manual float lift) | Sensor, wiring, logic, final element | Needs access and a safe method |
| 3 | Electrical simulation at the field terminal (mA injection, jumper) | Wiring, module, logic, final element | Does not test the sensor |
| 4 | Program simulation mode (designed commissioning override) | Logic and HMI | Does not test wiring or field devices |
| 5 | Forcing of an input or data point | Logic only | Masks faults and removes protection; must be logged |

For safety-critical and high-integrity trips, project procedures commonly require that the complete function (sensor to final element) is tested at levels 1 to 3 at least once, and that level 4 or 5 is used only to supplement. Requirements are project- and standard-specific.

#### Forcing and Bypass Control

Forcing and bypassing are the most common ways in which interlock testing introduces latent hazards. Controls include:

- Obtain authorization for each force or bypass, recording the reason, the authorizer, and the times.
- Force one point at a time wherever possible and observe the physical result.
- Never defeat a safety function to make a test easier.
- Review the force table and bypass log at each hold point and at the end of every test session.
- Verify removal by checking the force table and the bypass flags, and re-testing the affected function with the stimulus removed.
- Do not force safety-rated I/O or safety logic unless the safety manual and the safety lifecycle procedure allow it.

---

### Phase 3: Equipment-Level Permissive and Interlock Testing

Equipment control modules (motor, valve, drive, damper) usually hold permissives and interlocks that protect the individual device. They are tested first, in manual mode, because sequence logic depends on them.

#### Typical Equipment Conditions

| Device | Permissives (needed to start or open) | Interlocks and Trips (force stop or close) |
| --- | --- | --- |
| Pump | Suction valve open, discharge path available, no trip active, ready status from drive or starter | Low suction level, low suction pressure, high discharge pressure, motor overload, bearing temperature, feedback failure |
| Valve | Air or hydraulic supply healthy, no conflicting command | Process trip requiring a position, feedback failure, travel timeout |
| Agitator or mixer | Level above the minimum | Low level, high current, gearbox fault |
| Heater | Flow established, level above the heating element | Over-temperature, low flow, low level, safety limit |
| Conveyor | Downstream running, guards closed | Downstream stopped, pull-cord, overload, belt misalignment |
| Compressor | Lubrication pressure OK, cooling OK | High discharge temperature, low oil pressure, surge |

#### Procedure

For each equipment module:

1. Confirm that the device is in manual mode and in a safe state to operate.
2. With a permissive **not** satisfied, attempt a start or open. The command must be rejected, and the HMI should indicate the reason where the design provides it.
3. Satisfy the permissive, and repeat. The command should be accepted.
4. With the device running, remove each permissive or create each interlock cause one at a time. Verify that the device stops, closes, or trips as specified, and that the alarm and message are correct.
5. Verify latching: after the cause clears, the device must remain tripped if specified as latching, and must not restart without a reset and a new start command.
6. Verify the reset: the reset must not be accepted while the cause is still present.
7. Verify **feedback supervision**: remove or inhibit the feedback signal, and confirm that the feedback-failure alarm and the specified action occur after the configured timeout.
8. Verify **override behavior**: confirm that manual commands and automatic commands cannot defeat equipment interlocks.

**Example: Pump Interlock Test Record**

| Test | Condition | Expected | Observed | Result |
| --- | --- | --- | --- | --- |
| P-101 start, suction valve closed | Permissive absent | Start rejected, message "Suction valve not open" | Start rejected, message shown | Pass |
| P-101 start, suction valve open | Permissive present | Starts, running feedback in 2 s | Starts, feedback in 1.4 s | Pass |
| P-101 low suction level | LSLL-101 ON | Stop immediately, alarm LALL-101 | Stopped, alarm raised | Pass |
| P-101 level restored | LSLL-101 OFF | Remains tripped (latched) | Restarted automatically | Fail (latch missing) |
| P-101 running feedback removed | Feedback inhibited | Fault alarm after 5 s, stop | Alarm after 5 s, stopped | Pass |

Values are illustrative.

#### Timing Verification

Interlock timing includes sensor response, scan time, logic delays, output module delay, and final element response. The total time from cause to effect must be shorter than the time available before harm occurs. A simple budget is:

$$t_{response} = t_{sensor} + t_{input} + t_{scan} + t_{logic\ delay} + t_{output} + t_{final\ element}$$

Where the process safety time (the time within which the process can reach a hazard) is $t_{PST}$, the response must satisfy:

$$t_{response} < t_{PST}$$

with a margin set by the design. For safety functions, the safety response time requirement comes from the safety requirements specification.

**Example**

A high-level trip has the following budget: sensor 0.5 s, input module 0.02 s, worst-case scan 0.05 s, configured delay 1.0 s (debounce), output module 0.01 s, and valve closure 8.0 s:

$$t_{response} = 0.5 + 0.02 + 0.05 + 1.0 + 0.01 + 8.0 = 9.58\ \text{s}$$

If the process safety time (the time for the tank to overflow after the trip level) is 30 s, the margin is $30 - 9.58 = 20.42$ s. If it were 8 s, the design would not meet the requirement, and the delay, the valve closing time, or the trip setpoint would need revision. Measure the actual cause-to-effect time during testing and compare it with the budget.

---

### Phase 4: Process Protection Interlock Testing (Cause-and-Effect)

The cause-and-effect matrix is the primary test basis for process protection. Each cause (a column or row) is tested for **every** specified effect, and **every unspecified effect** is checked for absence.

#### Example Cause-and-Effect Matrix

| Cause | Setpoint | Delay | P-101 | XV-101 | H-201 | Alarm | Latched |
| --- | --- | --- | --- | --- | --- | --- | --- |
| LSHH-201 high-high level | ON | 1 s | Stop | Close | None | LAHH-201, priority 1 | Yes |
| PSLL-310 low-low pressure | 3 bar | 5 s | Stop | None | None | PALL-310, priority 1 | Yes |
| TSHH-402 high-high temperature | 95 °C | 0 s | None | None | Off | TAHH-402, priority 1 | Yes |
| ES-001 emergency stop | Pressed | 0 s | Stop | Close | Off | ESD, priority 1 | Yes (hardwired) |
| FSLL-110 low-low flow | 5 m³/h | 10 s | None | None | Off | FALL-110, priority 2 | No |

Values are illustrative.

#### Test Procedure Per Cause

1. Establish preconditions: equipment running so that effects are observable, sequence state as defined.
2. Create the cause using the highest practical stimulus level.
3. Observe and record, with timing where specified:
   - Each **specified effect** (equipment action, valve position, output state).
   - The **alarm** text, priority, timestamp, and acknowledgment behavior.
   - The **HMI indication** of the interlock status and first-out information where provided.
4. Verify that **no unspecified effect** occurred (for example the heater turning off when only the pump should stop).
5. Verify delay timing, with the debounce and deadband behavior, by applying the cause briefly (shorter than the delay) and confirming that no action occurs, then applying it for longer than the delay.
6. Remove the cause, and verify latching or automatic clearing as specified.
7. Verify the reset: the reset must fail while the cause persists, and succeed when it has cleared.
8. Verify that the equipment does not restart on reset alone, unless the design explicitly requires it.

**Delay verification.** For a trip with a delay $T_d$, test the following cases:

| Case | Cause Duration | Expected |
| --- | --- | --- |
| Brief | $< T_d$ | No trip |
| Marginal | $\approx T_d$ | Trip after $T_d$ (within the timing tolerance) |
| Sustained | $> T_d$ | Trip after $T_d$ |
| Intermittent | Repeated pulses each $< T_d$ | Behavior as specified (timer resets, or accumulates, per design) |

Timer implementations differ (on-delay timers reset when the input falls, retentive timers accumulate), so the test confirms the **specified** behavior.

**Deadband verification.** For a condition with trip value $V_{trip}$ and deadband $\Delta$, test that the condition clears only when the signal passes the release value:

$$V_{release} = V_{trip} - \Delta \quad (\text{for a high trip})$$

**Example**

A high-level alarm trips at 80 percent with a 2 percent deadband, so it clears at 78 percent. Test that the alarm remains active at 79 percent when the level falls from above the setpoint, and clears at 77.9 percent. Chatter at the trip value indicates a missing or insufficient deadband.

#### Combination and Voting Logic

Where interlocks use redundancy or voting (for example 2 out of 3 level transmitters), test:

- Each single-channel failure: the function must not trip spuriously (where the design is fault-tolerant), and a diagnostic alarm must indicate the failed channel.
- Each pair of channels: the function must trip.
- The behavior with a channel in maintenance bypass: the voting must degrade as designed (for example 2oo3 becomes 1oo2), and the bypass must be indicated and time-limited.
- The discrepancy alarm when channels disagree by more than the allowed difference.

**Example: 2oo3 Test Matrix**

| LT-A | LT-B | LT-C | Expected Trip | Expected Diagnostic |
| --- | --- | --- | --- | --- |
| Normal | Normal | Normal | No | None |
| High | Normal | Normal | No | Discrepancy alarm |
| High | High | Normal | Yes | Discrepancy alarm on C |
| Normal | High | High | Yes | Discrepancy alarm on A |
| High | High | High | Yes | None |
| Bad quality | Normal | Normal | No | Channel A fault alarm |
| Bad quality | High | Normal | Depends on the design for degraded voting | Channel A fault alarm |

The expected behavior for degraded cases follows the safety requirements specification and the voting design.

#### Safety Instrumented Functions

SIF testing is part of the safety lifecycle and is governed by the project's safety requirements specification and applicable standards (for example IEC 61511 for the process industry, or ISO 13849 and IEC 62061 for machinery). Practices typically include:

- Testing the **complete function**, from sensor through logic solver to final element, with the real stimulus or the field-level simulation, as the validation plan requires.
- Measuring the **safety response time** and comparing it with the requirement.
- Testing that **bypass** and **override** facilities work as designed, are alarmed, and are time-limited.
- Verifying that the **safety program signature** or checksum matches the validated reference, and that any change triggers the safety change management procedure.
- Independent verification and witnessing by competent persons who are not the designers of the function.
- Recording the results as part of the safety validation report.

Later in the plant's life, the same functions are re-tested at the proof-test interval defined by the safety lifecycle. Commissioning test records form the baseline for the proof-test procedure.

---

### Phase 5: Sequence Testing

#### Preparing the Sequence Test

1. Obtain the sequence specification in a testable form (state diagram, SFC, step table).
2. List **all steps, transitions, and actions**, and assign each an identifier.
3. Define how each transition condition will be created (real signal, simulation, or force) and how timers will be handled (real time, shortened for testing with authorization, or simulation time scaling).
4. Decide on the order of tests: normal path first, then holds and aborts, then fault paths.
5. Identify the **observable outputs** for each step so the tester can confirm the expected actions.

**Example: Sequence State Diagram for a Batch Process**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Filling: Start command and permissives OK
    Filling --> Heating: Level at fill setpoint
    Filling --> Held: Hold request
    Heating --> Soaking: Temperature at setpoint
    Heating --> Held: Hold request
    Soaking --> Draining: Soak timer complete
    Soaking --> Held: Hold request
    Draining --> Idle: Level low and valve closed
    Held --> Filling: Resume at fill step
    Held --> Heating: Resume at heat step
    Held --> Soaking: Resume at soak step
    Filling --> Aborting: Abort or trip
    Heating --> Aborting: Abort or trip
    Soaking --> Aborting: Abort or trip
    Draining --> Aborting: Abort or trip
    Held --> Aborting: Abort
    Aborting --> Aborted: Equipment in safe state
    Aborted --> Idle: Reset and safe state confirmed
```

#### Transition Coverage

Track the fraction of transitions exercised:

$$\text{Transition coverage} = \frac{N_{tested}}{N_{total}} \times 100\%$$

**Example**

The diagram above defines 18 transitions. If 15 have been exercised and passed:

$$\text{Coverage} = \frac{15}{18} \times 100\% \approx 83.3\%$$

The remaining transitions are usually abort, hold-resume, and fault paths, which are the most likely to conceal defects. Acceptance criteria typically require all transitions to be exercised, or a documented justification for any waiver. Coverage of transitions is a minimum, and the combination of states with different modes and conditions can reveal further defects.

#### Normal Path Testing

For each step in the normal path:

1. Verify the **entry actions**: outputs, setpoints, and timers started on entering the step.
2. Verify that the sequence **remains** in the step while the transition condition is false.
3. Create the transition condition, and verify that the sequence moves to the correct next step, and only then.
4. Verify the **exit actions** and the **cleanup** of the previous step (for example the inlet valve closing when leaving the fill step).
5. Verify **timers** against the specified durations, with a stated tolerance.
6. Verify that the **HMI** displays the correct step, status text, and elapsed time.
7. Verify the **data records** (batch records, event logs, counters, totalizers) for the step.

**Example: Sequence Step Test Record**

| Step | Description | Entry Actions | Transition | Expected Next | Observed | Result |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Idle | All outputs off | Start and permissives | Filling | Filling | Pass |
| 2 | Filling | Open XV-101, start P-101 | Level at 80 percent | Heating | Heating | Pass |
| 3 | Heating | Close XV-101, enable H-201 | Temperature at 60 °C | Soaking | Stayed in Heating | Fail (transition tag mapped to the wrong temperature) |
| 4 | Soaking | Maintain 60 °C, start timer 600 s | Timer done | Draining | Draining after 612 s | Pass (within 5 percent) |
| 5 | Draining | Open XV-102 | Level low and valve closed | Idle | Idle | Pass |

Values are illustrative.

#### Permissives for Starting the Sequence

- With each start permissive absent in turn, attempt to start. The sequence must not start, and the HMI should explain why.
- With all permissives present, the sequence must start.
- If a permissive is lost **while** the sequence is running, verify the specified action (hold, abort, alarm only).

#### Holds, Aborts, and Resumes

| Test | Action | Expected |
| --- | --- | --- |
| Hold at each major step | Issue the hold command | Equipment goes to the specified hold state, timers pause or continue as specified, and the HMI shows Held |
| Resume from hold | Issue the resume command | The sequence continues from the correct step, and timers behave as specified |
| Abort at each major step | Issue the abort command | Equipment goes to the abort state, with the correct cleanup, and the sequence cannot continue |
| Reset after abort | Issue the reset | The sequence returns to the idle state only when the safe state is confirmed |
| Hold during a transition | Issue the hold exactly as a transition condition becomes true | The behavior matches the specification (no skipped or duplicated actions) |
| Trip during hold | Create a trip cause while in hold | The trip takes precedence, and the sequence aborts as specified |

#### Step Timeouts and Feedback Faults

Each step with a defined maximum time should be tested:

1. Prevent the transition condition from becoming true (for example by holding a simulated level below the setpoint).
2. Verify that the step timeout fault occurs at the specified time, with the correct alarm and action.
3. Verify the operator options (retry, skip, abort) and that each behaves as specified.
4. For each device command inside a step, withhold the feedback and verify the **feedback timeout** alarm and the response.

#### Mode Changes

| Test | Expected |
| --- | --- |
| Auto to Manual during a sequence | Outputs hold or go to the specified state without a surprising change, and the sequence goes to the specified state |
| Manual to Auto | The system does not start unexpectedly, and the sequence begins only on a command, or resumes only as the design defines |
| Local to Remote | Control authority changes cleanly, with a visible indication and no unexpected output change |
| Maintenance or bypass mode | Interlocks that remain active in this mode are verified, and the mode indication is unambiguous |

Test **bumpless transfer** by comparing output values immediately before and after the mode change. A discontinuity beyond the allowed value indicates a defect.

#### Concurrent and Shared-Resource Sequences

Where several sequences share equipment (a common pump, a shared header, a common utility), test:

- **Resource arbitration**: a second sequence requesting an occupied resource must wait or be rejected as specified.
- **Release**: the resource must be released at the end of the sequence and on abort.
- **Deadlock avoidance**: two sequences must not wait on each other indefinitely.
- **Priority**: a higher-priority request must preempt or queue as specified.

---

### Phase 6: Abnormal Scenarios and Recovery

Normal path testing proves that the system works when everything works. Abnormal testing proves that it fails safely.

| Scenario | Action | Expected Behavior |
| --- | --- | --- |
| Controller Stop and restart during a sequence | Stop the CPU and start it again | Outputs go to the configured fail state, and the sequence does not resume unsafely |
| Power loss and recovery | Remove and restore control power in a safe condition | The restart follows the design: operator reset required, or a defined auto-resume strategy |
| Loss of field power or air supply | Remove the supply | Final elements go to their fail positions, an alarm is raised, and the sequence aborts or holds as specified |
| Communication loss to remote I/O or a drive | Disconnect the network | A diagnostic and alarm appear, device outputs follow the configured fault action, and the sequence holds or aborts as specified |
| Instrument failure | Simulate a wire break or a bad-quality value | A bad-quality flag, the specified fallback or trip, and an alarm |
| Feedback failure | Withhold a valve or motor feedback | A feedback timeout alarm and the safe action |
| Operator error | Issue conflicting or out-of-sequence commands from the HMI | The interlocks reject the unsafe command |
| HMI or SCADA failure | Disconnect the HMI | The controller continues safely, and operator access recovers on reconnection |
| Redundant controller or network switchover | Force a switchover per the vendor procedure | Bumpless transfer, with no unwanted output change and with a diagnostic |
| Emergency stop during a sequence | Press the E-stop | The safe state is reached, and restart requires a deliberate reset and a new start |
| Simultaneous faults | Create two faults together | The higher-priority protection acts, and the alarm display remains usable |

#### Restart and Recovery Testing

The restart behavior is a frequent source of hazard, because equipment can start without a deliberate command after a reset. Test:

- **Reset does not start**: after a trip and reset, no equipment starts without a new start command (unless the design requires auto-restart).
- **Power restoration**: after power returns, outputs remain off until commanded, and retentive data behaves as designed.
- **Sequence restart**: after an abort, the sequence returns to idle, and the next start begins from the first step with clean state (no leftover flags, timers, or counters).
- **Partial recovery**: if the design allows resumption from a mid-sequence state after a stop, verify that the resume point is correct and that the actual equipment state agrees with the sequence state.
- **Stale commands**: commands issued before a stop (for example an HMI command left in the "start" state) must not be re-applied after recovery.

---

### Phase 7: Regression Testing and Change Control

Any change to logic, setpoints, timers, or configuration during commissioning can break behavior that has already been tested.

- Classify each change by its impact on safety, the process, and other functions.
- Perform an **impact analysis** that lists the interlocks, sequences, and devices touched by the change.
- Re-test the changed function and the functions that depend on it, in proportion to the impact. Changes to safety functions follow the safety change management procedure and may require full revalidation.
- Use **version control** and a **compare** function to confirm that only the intended changes were made.
- Record each change with its reason, approver, date, and the retest result.

A simple measure of regression effort is the fraction of the test suite repeated:

$$\text{Regression ratio} = \frac{N_{retested}}{N_{total}} \times 100\%$$

The appropriate ratio depends on the change. Tools that identify dependencies (cross-reference lists, call trees) help determine the affected area.

---

### Test Automation and Simulation Support

Manual testing of large systems is slow, and automated aids can improve coverage and repeatability.

| Approach | Description | Considerations |
| --- | --- | --- |
| Program simulation mode | A designed commissioning mode that substitutes signal values and models simple process response | Must be restricted to a commissioning authorization, annunciated, and removed before production |
| Software PLC and virtual commissioning | Running the program against a process model or digital twin | Fidelity depends on the model, and it does not test wiring or hardware |
| Test scripts using the vendor interface or OPC UA | Scripts that write test stimuli and read the results | The interface must be authorized, secured, and used on a controlled network |
| Automated test sequencers | Test steps defined in a table, run, and logged automatically | Needs a careful safety review, since automated writes can act on real equipment |

**Example: Table-driven interlock test (illustrative Python pseudo-interface)**

```python
import time

# 'plc' stands for an authorized, vendor-specific or OPC UA client wrapper.
# It must only be used against a simulated or isolated system, or under a
# controlled test procedure, since it writes to controller data.

test_cases = [
    # id,        cause_tag,   cause_val, effect_tag,   effect_val, timeout_s
    ("IL-001", "LSHH_201",    True,      "P101_Run",   False,      2.0),
    ("IL-002", "LSHH_201",    True,      "XV101_Open", False,      10.0),
    ("IL-003", "PSLL_310",    True,      "P102_Run",   False,      7.0),
]

def run_case(plc, tc):
    tid, cause, cval, effect, eval_, timeout = tc
    plc.write(cause, cval)
    t0 = time.time()
    while time.time() - t0 < timeout:
        if plc.read(effect) == eval_:
            return tid, "PASS", round(time.time() - t0, 2)
        time.sleep(0.05)
    return tid, "FAIL", timeout

def run_all(plc):
    results = []
    for tc in test_cases:
        results.append(run_case(plc, tc))
        plc.write(tc[1], not tc[2])   # remove cause
        plc.write("Reset_Cmd", True)  # apply reset per the procedure
        time.sleep(0.5)
        plc.write("Reset_Cmd", False)
    return results
```

This sketch illustrates the concept only. A real implementation requires error handling, the plant's interface library, interlocked safety conditions, and authorization. Automated writes to a controller connected to real equipment are hazardous and should follow the same permit, authorization, and hold point controls as manual testing.

**Output**

```text
IL-001  PASS  0.31 s
IL-002  PASS  8.12 s
IL-003  FAIL  7.00 s
```

Values are illustrative.

---

### Records and Documentation

#### Test Record Content

For each test, record:

| Field | Entry |
| --- | --- |
| Test ID and requirement reference | Traceable to the C&E row or the sequence step |
| Software baseline | Program name, revision, and checksum under test |
| Preconditions and stimulus level | Mode, simulations, forces, and the stimulus method used |
| Expected and actual results | Values, timings, alarms, and non-actions |
| Pass / Fail | With reference to the acceptance criterion |
| Deviation and punch reference | If failed, waived, or modified |
| Tester, witness, and date | Names and signatures |

#### Bypass and Force Log

| No. | Item | Type | Reason | Authorized By | Applied | Removed | Verified Clear |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | LSHH-201 input | Force ON | Logic test, device not yet accessible | Commissioning lead and safety officer | 10:12 | 10:20 | Yes |
| 2 | PSLL-310 trip | Bypass | Allow pump run during suction setup | Commissioning lead and operations | 11:00 | 11:40 | Yes |

#### Punch List Management

| Category | Meaning | Typical Rule |
| --- | --- | --- |
| A | Prevents safe operation or the next test stage | Must close before proceeding |
| B | Does not prevent the next stage but must close before startup | Closed before the hold point for startup |
| C | Minor or cosmetic | Closed before final handover or accepted with a plan |

Categories and rules differ by project.

#### Completion Package

- Signed test records for every interlock and sequence, with traceability to the requirements.
- The C&E matrix with each cell marked as tested and signed.
- Transition coverage records for each sequence.
- The force and bypass log with removal confirmation.
- The software baseline and a post-test backup with its checksum.
- Updated as-built documents: C&E matrix, sequence descriptions, alarm and trip list, setpoints, and timers changed during testing.
- The punch list with status and owners.
- For safety functions, the safety validation report and the proof-test baseline data.
- Stage completion certificate signed by the designated authorities.

---

### Common Faults and Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| Interlock does not trip | Wrong setpoint, cause tag mapped to the wrong input, input forced, bypass active, delay too long | Compare the C&E and the program online, check the force table and the bypass flags, and verify the tag mapping |
| Interlock trips at the wrong value | Scaling error, wrong engineering units, setpoint entered as a raw count, wrong deadband direction | Verify the scaling and units, and review the setpoint and deadband definitions |
| Trip does not latch | Latch logic missing, reset input wired with a permanent signal, reset logic too permissive | Review the latch and reset logic, and check the reset input |
| Trip cannot be reset | The cause still present, reset conditions too strict, reset logic never true, a second interlock still active | Check all active interlocks and the reset conditions, and use the first-out display |
| Equipment restarts after reset without a start command | Start command held from the HMI or the sequence, auto-restart logic, no edge detection on the start | Require a rising edge on the start, clear stale commands on reset, and review the restart logic |
| Unspecified effect occurs | Shared interlock logic, copy-paste error, wrong equipment module instance | Review cross-references, and compare the program with the C&E |
| Sequence stalls at a step | Transition tag wrong, condition never satisfied, simulation not active, step timeout too long | Monitor the step conditions online and check the tag mapping |
| Sequence skips a step | Transition condition already true from a previous step, missing step exit clear, a scan-order issue | Review the transition conditions, and clear the transition bits on step entry |
| Sequence executes a step twice | Non-edge-triggered transition, stale step bit | Use edge-triggered transitions and reset step data on exit |
| Timer value differs from the specification | Wrong units, scan-based accumulation, timer retained from the previous run | Verify the units and the timer type, and reset timers at the step start |
| Step timeout not triggering | Timeout timer not started, started by a condition that never becomes true | Review the timer logic and the start condition |
| Hold or abort leaves equipment running | Abort action missing for a device, device owned by another sequence | Check the abort action list for each device and the resource ownership |
| Mode change causes an output jump | No bumpless logic, a setpoint tracking error, a manual output not initialized | Add the tracking and the initialization on mode change |
| Alarm flood during the test | Cascading trips, sequence not suppressing consequential alarms, simulation values out of range | Review the alarm hierarchy and the suppression design, and use first-out |
| Voting logic trips on a single channel | Wrong vote configuration, a bad-quality input treated as a trip | Review the voting and the diagnostic design |
| Behavior differs after a download | Initial values reapplied, retentive data not preserved, forces cleared or retained | Review the download options and the retentive configuration, and re-test the affected functions |
| Results differ between dry run and wet run | Simulation too simple, real process lags, instrument error | Update timers and conditions from the real data, and re-test the affected cases |
| Safety program signature changed unexpectedly | Safety logic or configuration modified | Follow the safety change procedure and revalidate as required |

---

### Safety and Best Practices

- Test **bottom-up**: safety functions and equipment protection first, then process interlocks, then sequences.
- Use a **written, reviewed procedure** with a safe-state definition, acceptance criteria, and hold points. Do not improvise during testing.
- Appoint a **single test director**, and use a standard call-and-response protocol between the engineering station and the field.
- Use the **most realistic stimulus** that is safe and practical, and record the stimulus level for each test.
- Force, simulate, and bypass **sparingly**, one item at a time, with authorization, and remove each after use, with a documented check.
- Never bypass or defeat a safety function to make a test easier. Where a temporary bypass is unavoidable, use a formal authorization with an expiry and a removal check.
- Test **non-actions** as well as actions, since unexpected effects are common defects.
- Test **delays, deadbands, and reset behavior**, not only the trip itself.
- Test **abnormal and recovery paths** (aborts, holds, power loss, communication loss, restart), since they are the paths most likely to be untested and most likely to matter.
- Verify that **resetting a trip never restarts equipment** without a deliberate command, unless the design explicitly requires it.
- Measure **actual response times**, and compare them with the process safety time and the design budget.
- Verify that interlocks remain **active in every mode**, including manual and maintenance, except where the design explicitly allows otherwise.
- Keep the **specification, program, and records under revision control**, and confirm that the tested program equals the baseline program by comparison and checksum.
- Perform **regression testing** in proportion to the impact after every change, and follow the safety change procedure for safety functions.
- Back up the program before testing, after every change, and at the end of each stage.
- Update the as-built documents (C&E matrix, sequence descriptions, alarm list) **during** testing, not afterward.
- Hazards during testing include unexpected motion, stored energy, and process release. Apply permits, isolation, and clear communication throughout.
- Behavior of specific controllers, safety relays, and platforms varies by manufacturer and firmware version, so confirm each step against vendor documentation, project procedures, and applicable safety standards.

**Conclusion**

Sequence and interlock testing demonstrates that the automatic behavior and the protection of a PLC-controlled process match the approved specification. By reviewing the specification first, testing from the protective layers upward, exercising every cause, every transition, and every abnormal and recovery path, using realistic stimuli, measuring timing against the process safety time, and keeping disciplined records of forces, bypasses, and changes, commissioning teams find logic and configuration errors while they are cheapest and safest to correct. The signed results form the baseline for process startup, for proof testing of safety functions, and for all later modifications of the control system.

**Related Topics**

- Dry run and wet run testing
- I/O verification and forcing
- Loop checks and instrument calibration
- Emergency stop and safety circuit verification
- Safety Instrumented Functions and proof testing under IEC 61511
- Alarm management and rationalization (ISA-18.2, IEC 62682)
- State machine and sequential function chart (SFC) design
- Batch control and ISA-88 phase and procedure models
- Virtual commissioning and process simulation
- Management of change and software version control
- Process startup and performance testing
- Punch list management and system handover