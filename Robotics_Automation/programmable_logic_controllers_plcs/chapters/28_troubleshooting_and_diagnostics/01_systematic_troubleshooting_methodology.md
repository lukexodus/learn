## Systematic Troubleshooting Methodology


### Overview

**Troubleshooting** is the disciplined process of finding the cause of abnormal behavior in a PLC-controlled system and correcting it so that the system returns to safe, correct operation. A **systematic methodology** replaces guesswork ("swap parts until it works") with a repeatable sequence: gather evidence, form hypotheses, test them in a controlled order, fix the cause, verify, and document.

PLC faults rarely sit in one place. A symptom seen on the HMI (a pump "will not start") may originate in the process, the field device, the wiring, the I/O module, the controller program, the network, the power supply, or the operator's procedure. A method that narrows the search space step by step is faster and safer than random probing.

| Approach | Description | Typical outcome |
| --- | --- | --- |
| Random parts swapping | Replace components until symptoms disappear | Slow, costly, hides root cause, may introduce new faults |
| Experience-only ("gut feel") | Jump to the last similar fault | Fast when correct, misleading when the fault is new |
| Systematic method | Structured evidence, hypotheses, and tests | Repeatable, auditable, teachable |

**Key Points**

- Safety comes before speed. Establish a safe condition before any diagnostic activity.
- A symptom is not a cause. Repairing the symptom without finding the cause usually leads to recurrence.
- Change **one variable at a time** and record what was changed, so that results can be interpreted.
- Diagnostic features, fault codes, and online-monitoring behavior differ between vendors and firmware versions. Confirm details in the manufacturer's documentation for the specific platform.

### Core Principles

1. **Safety first.** Identify hazards, isolate energy where required, and follow lockout/tagout (LOTO) and permit-to-work rules before touching equipment.
2. **Understand normal before hunting abnormal.** Know how the system should behave: sequence, interlocks, setpoints, and expected signal states.
3. **Observe before acting.** Look at the actual state (alarms, indicators, online values) before changing anything. Changes made too early destroy evidence.
4. **Divide and conquer.** Split the system into sections and determine which half contains the fault.
5. **Use evidence, not assumption.** Each conclusion should be supported by a measurement or observation.
6. **Prefer non-invasive tests first.** Monitoring is lower risk than forcing, forcing is lower risk than modifying logic.
7. **Keep a record.** Notes, screenshots, and timestamps let others (and future you) follow the reasoning.
8. **Fix the cause, not just the symptom.** Ask "why did it fail?" until a corrective action prevents recurrence.

### The Troubleshooting Process

```mermaid
flowchart TD
    A["Fault reported"] --> B["Make area safe and stabilize the process"]
    B --> C["Define the problem (what, where, when, how often)"]
    C --> D["Gather evidence (alarms, diagnostics, history, people)"]
    D --> E["Review documentation and known changes"]
    E --> F["Form ranked hypotheses"]
    F --> G["Design a test (least risky, most informative first)"]
    G --> H["Execute test and record result"]
    H --> I{"Hypothesis confirmed?"}
    I -- "No" --> J["Eliminate hypothesis and refine list"]
    J --> F
    I -- "Yes" --> K["Plan and apply corrective action"]
    K --> L["Verify repair under normal operating conditions"]
    L --> M{"Fault cleared?"}
    M -- "No" --> F
    M -- "Yes" --> N["Restore normal state, remove forces and bypasses"]
    N --> O["Document findings, root cause, and prevention"]
```

### Step 1: Ensure Safety and Stabilize

Before diagnosing:

- Confirm whether the equipment is in a safe state, or can be brought to one. If the fault is causing a hazard, stop the process according to the site's emergency procedures.
- Apply **lockout/tagout** before working on de-energized parts. Verify zero energy with a rated meter (test-before-touch).
- Recognize **stored energy** (pneumatic, hydraulic, spring, gravity, capacitors) and hazards that remain when electrical power is off.
- Recognize hazards specific to **live troubleshooting**: exposed energized terminals, arc-flash risk, unexpected motion when a fault is cleared, and equipment that restarts automatically on power restoration.
- Inform operations and other affected teams about who is working on what.
- Do not disable or bypass **safety functions** to make troubleshooting easier. If a safety device seems faulty, treat the system as unsafe until the safety function is verified by qualified personnel.

Requirements depend on the site, employer, and jurisdiction, so follow the local safety procedures first.

### Step 2: Define the Problem

Clear problem definition prevents wasted effort. Ask:

| Question | Purpose |
| --- | --- |
| What exactly is wrong? | Distinguish symptom from assumption |
| What should happen instead? | Establish the expected behavior |
| When did it start? | Correlate with events (changes, weather, shifts, maintenance) |
| Is it constant, intermittent, or random? | Guides the type of tests |
| Is it repeatable? Under what conditions? | Enables controlled testing |
| What changed recently? | Software edits, replaced parts, settings, environment |
| Who or what is affected? | Scope: one device, one machine, one line, or the entire plant |
| Has it happened before? | Use history and known fixes |

**Example**

| Statement | Quality |
| --- | --- |
| "The conveyor is broken." | Vague |
| "Conveyor C2 does not start in Auto since the shift change. The Start command shows on the HMI, but the motor contactor does not energize. Manual mode from the local panel works." | Specific, with a useful clue (Manual works, Auto does not) |

Interview operators and maintainers. Ask what they observed, what they did just before the fault, and whether anything unusual occurred (noise, smell, vibration, power dip, weather change).

### Step 3: Gather Evidence

Collect information without altering the system.

**Sources of evidence**

| Source | What it reveals |
| --- | --- |
| HMI/SCADA alarm and event logs | Sequence and timing of events, first-out alarms |
| Controller diagnostic buffer or fault log | Hardware faults, program errors, mode changes, watchdog events |
| Module and device status LEDs | Power, communication, and channel status |
| Online monitoring of program logic | Live state of rungs, function blocks, and tags |
| Trends and historian data | Behavior before, during, and after the fault |
| Maintenance records and work orders | Prior repairs, component history |
| Change records and version differences | Recent program, parameter, or hardware modifications |
| Drawings and I/O lists | Expected wiring and signal paths |
| Physical inspection | Damage, heat, moisture, loose connections, contamination |
| Environmental and utility conditions | Power quality, temperature, compressed air, cooling |

**Preserve volatile evidence.** Alarm buffers, diagnostic logs, and trends can be overwritten. Export or photograph them before clearing faults or cycling power.

**First-out analysis.** In a cascading failure, one event triggers many alarms. Identify the **earliest** alarm by timestamp (or a configured first-out indicator), since later alarms are frequently consequences. Time synchronization between devices affects the reliability of this analysis.

### Step 4: Review Documentation and Change History

Compare the situation with the intended design.

- Check the **control narrative, cause-and-effect matrix, and sequence descriptions** for what the logic should do.
- Use the **I/O list and wiring diagrams** to map each signal from field device to PLC address.
- Check **change records** and compare the running program against the approved baseline. Undocumented differences are prime suspects.
- Review **known issues, vendor bulletins, and firmware notes**.

If documentation is missing or does not match the installation, record that fact and treat all documentation as unverified until confirmed by inspection.

### Step 5: Form Ranked Hypotheses

A **hypothesis** is a specific, testable statement about the cause. Rank hypotheses by:

- **Likelihood** (how well it explains all symptoms)
- **Ease of testing** (time, cost, and risk of the test)
- **Consequence** (impact if the hypothesis is true or if the test goes wrong)

One way to prioritize is a simple score:

$$P = \frac{L \times C}{E}$$

where $L$ is estimated likelihood, $C$ is the consequence-weighting for the fault being real, and $E$ is the effort or risk of testing. Higher $P$ suggests testing earlier. This is a thinking aid, not a formal standard, and the values are judgment-based [Inference].

**Example**

Symptom: Motor M1 does not start in Auto; Manual local start works.

| Hypothesis | Supported by | Test | Effort |
| --- | --- | --- | --- |
| Auto permissive not satisfied in logic | Manual bypasses the PLC, Auto uses it | Monitor the start rung and permissive bits online | Low |
| PLC output not energizing | Contactor does not pull in | Observe the output LED and tag state | Low |
| Output wiring or interposing relay fault | Output on but contactor idle | Measure voltage at output terminal and coil | Medium |
| Mode selector or HMI command not reaching PLC | Command visible on HMI only | Check the tag value in the PLC | Low |
| Overload or thermal trip in the control circuit | Manual path may bypass some elements | Inspect the overload contact state | Low |

The two-path clue (Manual works, Auto does not) suggests looking at the PLC-controlled part of the circuit first.

### Step 6: Test Hypotheses Using Structured Techniques

#### Divide and Conquer (Half-Split)

Choose a test point in the middle of the signal path. Determine whether the fault is upstream or downstream of it, then repeat on the affected half.

```mermaid
flowchart LR
    A["Field device"] --> B["Terminals / marshalling"]
    B --> C["I/O module channel"]
    C --> D["PLC program logic"]
    D --> E["Output module channel"]
    E --> F["Interposing relay / contactor"]
    F --> G["Actuator / motor"]
    T1["Test 1: Is signal present at the I/O module terminal?"] -.-> B
    T2["Test 2: Does the PLC tag follow the terminal?"] -.-> C
    T3["Test 3: Does the output tag command ON?"] -.-> D
    T4["Test 4: Is voltage present at the output terminal and coil?"] -.-> F
```

If the input terminal has the correct signal but the PLC tag does not follow, the fault is at or after the input module. If the tag follows but the output does not turn on, the fault lies in logic or the output path.

**Example: Number of tests needed**

For a signal path with $n$ candidate sections, the half-split method needs roughly:

$$k \approx \lceil \log_2 n \rceil$$

tests to isolate a single section, compared with up to $n$ tests when checking sections one by one. For $n = 16$, that is about 4 tests versus up to 16.

#### Signal Tracing

Follow the signal along its documented path from source to destination, checking presence and correctness at each stage. Most effective for suspected wiring, I/O, or logic issues.

#### Substitution ("Known-Good Swap")

Replace a suspect component with a known-good equivalent to confirm or rule out a fault.

- Use it after less invasive tests, since swapping can disturb the system.
- Confirm the replacement is identical in model, firmware, and configuration.
- Swap **one item at a time**, and note the result.
- Be aware that a shorted load can destroy the replacement. Check the load side before installing the substitute.

#### Comparison

Compare the faulty item with a working identical one (another channel, module, or machine). Differences in configuration, wiring, or parameters may reveal the cause.

#### Change Analysis

List everything that changed between "working" and "not working": software, parameters, hardware, environment, operator, materials, and time. Test the most likely changes first.

#### Intermittent Fault Strategy

Intermittent faults need data capture rather than single tests.

- Record the exact conditions each time (time, temperature, load, vibration, sequence step).
- Use **trends, event logs, and trigger-based data capture** to catch the fault as it occurs.
- Look for correlations: with machine motion, other equipment starting (electrical noise), temperature changes, or time of day.
- Physically stress suspect items (gentle wire flexing, connector movement) only when safe, and note the result.
- Consider power quality, loose terminals, marginal contacts, degrading components, and electromagnetic interference.

#### Software-Level Tools

- **Online monitoring:** View live logic status. Confirm that the displayed program matches the running program.
- **Cross-reference and search tools:** Find every place a tag is written, to detect double-coil or multiple-writer problems.
- **Watch tables and trend tools:** Observe values without changing them.
- **Forcing:** Use only with authorization, a reason, and a record. A forced value overrides normal logic and may mask the real fault or create a hazard. Remove all forces before returning the system to service.
- **Program compare:** Check the running program against the baseline for undocumented differences.

### Systematic Fault Location Across the Control Chain

A useful mental model divides the system into layers. Test from the point of symptom toward the likely source, or half-split as above.

| Layer | Typical faults | Typical checks |
| --- | --- | --- |
| Process / mechanical | Jam, leak, blocked line, worn part | Physical inspection, process values, mechanical checks |
| Actuator / final element | Motor, valve, cylinder failure | Power, control signal, feedback, mechanical operation |
| Field wiring and terminals | Loose, corroded, broken, or shorted conductors | Continuity, voltage drop, visual inspection, terminal tightness |
| Field instruments and sensors | Drift, damage, misalignment, wrong range | Compare with reference, simulate signal, verify power |
| I/O modules | Failed channel, blown output fuse, wrong module type | Status LEDs, diagnostics, channel swap to a spare channel |
| Power supply | Low or noisy voltage, overload, ground fault | Measure at the load under operating conditions |
| Network / communication | Cable fault, address conflict, switch issue, noise | Link LEDs, network diagnostics, device status |
| Controller hardware | CPU fault, memory failure, battery issue | Diagnostic buffer, status indicators |
| Program logic | Logic error, wrong scaling, interlock, timer issue | Online monitoring, cross-reference, program compare |
| HMI / SCADA | Wrong tag mapping, stale data, script error | Compare HMI value with PLC tag |
| Human / procedure | Wrong sequence, missed step, incorrect setting | Operator interview, procedure review |

### Common Symptom Patterns and First Checks

| Symptom | Common causes | First checks |
| --- | --- | --- |
| PLC will not power up | No supply, blown fuse, tripped breaker, failed power supply | Measure supply voltage at the terminals, check fuses and breakers |
| CPU in fault or stop mode | Hardware config mismatch, program error, watchdog timeout, missing module | Diagnostic buffer, fault code, module status |
| Input not responding | Field device fault, wiring open, wrong sink/source type, no field power | Measure at terminal, check LED, verify sensor supply |
| Input stuck ON | Sensor leakage current, short, wrong polarity | Disconnect the field wire and check the LED and PLC state |
| Output LED on but device idle | Open wiring, blown external fuse, failed load, missing common | Measure voltage at the output terminal and at the load |
| Output not turning on | Logic not commanding, interlock false, output disabled, module fault | Monitor output tag and rung logic, check permissives |
| Analog value erratic or noisy | Poor shielding, ground loop, loose terminal, failing sensor | Inspect shield termination, check cable routing near drives |
| Analog value wrong (offset or scale) | Range mismatch, scaling error, calibration drift | Compare mA or volts against expected, check scaling parameters |
| Analog value at fault limit | Wire break, loop unpowered, wrong input configuration | Measure loop current, confirm module range setting |
| Intermittent communication loss | Duplicate address, poor cable, missing termination, EMI, switch fault | Link and traffic diagnostics, cable test, review addressing |
| Sequence stuck in a step | Missing feedback, timer not elapsed, interlock false, wrong transition condition | Online view of the transition conditions |
| Nuisance trips | Tight setpoint, noisy signal, failing sensor, real process problem | Trend the signal, check alarm delays and deadbands |
| Unexpected restarts | Power dips, watchdog, auto-restart configuration | Power quality check, controller and drive restart behavior |
| Value resets after power cycle | Non-retentive data, battery or memory fault | Check retentive settings and battery status |
| Slow response or long scan | Heavy communication load, inefficient logic, interrupts | Check scan time and communication load diagnostics |

Cause lists here are typical, not exhaustive. Confirm using the vendor's diagnostic documentation.

### Worked Example: Motor Does Not Start in Auto

**Scenario:** Motor M1 fails to start in Auto mode after a shift change. Manual start at the local station works.

1. **Safety and stabilization:** Confirm the area around the motor is clear and that the process is in a state where starting is acceptable.
2. **Define the problem:** Auto start command is issued from the HMI. The motor contactor does not energize. No new alarms are displayed.
3. **Gather evidence:** The event log shows the Start command at 06:02:11 and no fault. The controller is in Run with no diagnostic entries.
4. **Review changes:** The change log shows a modification to the M1 sequence during the previous night.
5. **Hypotheses (ranked):** (a) a permissive in the modified logic is false, (b) output is not being commanded, (c) wiring or contactor issue.
6. **Test:** Monitor the M1 start rung online. The permissive `Guard_Closed` is false, though the guard is physically closed.
7. **Trace further:** The input `DI_Guard_ZS` is off at the module LED. Measurement at the terminal shows 0 V, so the fault is upstream of the PLC.
8. **Isolate:** Voltage is present at the sensor supply terminal, but the sensor output is absent. The sensor alignment bracket has shifted.
9. **Fix:** Re-align the sensor. The input turns on.
10. **Verify:** Run the motor in Auto through a full start and stop cycle.
11. **Document:** Root cause is a misaligned safety-gate sensor. Contributing factor: no alarm text identifies which permissive blocks starting.

**Example: Permissive diagnostics in Structured Text**

Well-designed programs expose why an action is blocked. This function block reports the first missing permissive, which shortens troubleshooting:

```st
FUNCTION_BLOCK FB_StartPermissives
VAR_INPUT
    GuardClosed      : BOOL;
    OverloadOK       : BOOL;
    NoEStop          : BOOL;
    DownstreamRun    : BOOL;
    LubePressureOK   : BOOL;
END_VAR
VAR_OUTPUT
    PermissiveOK     : BOOL;
    BlockedReason    : INT;   // 0 = none
END_VAR

BlockedReason := 0;

IF NOT NoEStop THEN
    BlockedReason := 1;
ELSIF NOT GuardClosed THEN
    BlockedReason := 2;
ELSIF NOT OverloadOK THEN
    BlockedReason := 3;
ELSIF NOT LubePressureOK THEN
    BlockedReason := 4;
ELSIF NOT DownstreamRun THEN
    BlockedReason := 5;
END_IF;

PermissiveOK := (BlockedReason = 0);
END_FUNCTION_BLOCK
```

**Output**

| Condition | PermissiveOK | BlockedReason | HMI text example |
| --- | --- | --- | --- |
| All conditions true | TRUE | 0 | Ready |
| Guard open | FALSE | 2 | Blocked: Guard not closed |
| Overload tripped | FALSE | 3 | Blocked: Overload trip |

The reason codes are mapped to HMI text, so operators and technicians see the cause without opening the program. The priority order is a design decision, and only the first failing condition is reported.

### Electrical Measurement Techniques

Measurements support hypotheses, but the wrong technique can mislead or cause injury.

- Use a **meter with the correct category rating** for the environment, with intact leads and probes. Verify the meter on a known live source before and after testing a circuit presumed dead.
- **Voltage measurement:** Measure between the correct reference points. A voltage reading with no load can be misleading, because a high-impedance meter may show a voltage through a corroded connection that collapses under load. Where safe, measure under operating load, or use voltage-drop testing.
- **Voltage drop test:** Measure across a suspect connection while current flows. A significant drop across a terminal or contact indicates resistance.
- **Continuity and resistance:** Only on **de-energized, isolated** circuits. Disconnect at least one end, since parallel paths give false readings.
- **Current measurement:** Use a clamp meter where possible to avoid breaking the circuit. For 4–20 mA loops, measure loop current with a meter in series or a suitable clamp probe, or a loop calibrator.
- **Insulation resistance:** Only on isolated circuits, with electronics disconnected, following manufacturer guidance and the applicable procedure.
- **Oscilloscope or logger:** For noise, glitches, and intermittent signals, and for verifying signal quality (ripple on supplies, pulse shape on encoders).
- **Loop calibrator:** Simulate or source 4–20 mA to test an input channel independent of the field device, or measure a loop transmitter output.

**Example: Interpreting a 4–20 mA loop measurement**

The expected current for a process value is:

$$I_{mA} = 4 + 16 \times \frac{PV - PV_{min}}{PV_{max} - PV_{min}}$$

A level transmitter ranged 0 to 5 m reads 2 m on the HMI. Expected current is $4 + 16 \times 0.4 = 10.4$ mA. A loop meter reads 10.4 mA, so the field device and wiring deliver the correct signal, which points to scaling or display configuration if the HMI is wrong. If the meter read 12.0 mA, the transmitter would be showing 2.5 m, which would point to the field device or its calibration.

### Network and Communication Troubleshooting

1. **Physical layer first:** Link lights, cable condition, connector seating, port speed and duplex, RS-485 termination and polarity, power to devices.
2. **Addressing:** Duplicate IPs, wrong subnet mask, wrong gateway, duplicate node numbers or device names.
3. **Configuration:** Compare device configuration to the network plan. Check baud rate, parity, and protocol settings on serial links.
4. **Traffic and load:** Check for excessive broadcast traffic, switch loops, or overloaded segments. Managed switch statistics help.
5. **Timing:** Update rate and timeout settings, and whether the network can meet them.
6. **Noise and grounding:** Cable routing near power cables and drives, shield terminations, bonding.
7. **Isolation test:** Remove or connect one device at a time to identify the one that disrupts the network.

Tools include the controller's network diagnostic pages, managed switch diagnostics, cable testers, and protocol analyzers. Network scanning and packet capture on live control networks can affect sensitive devices, so use only approved tools and procedures.

### Program (Logic) Troubleshooting

- **Verify what is running.** Compare the online program with the offline baseline.
- **Follow the output back:** Start at the output that is not behaving, then trace which conditions must be true, checking each.
- **Cross-reference:** Search for every location where the tag is written. Multiple writers (or repeated coils in ladder logic) are a classic cause of odd behavior.
- **Check data types and scaling:** Overflows, integer division, wrong units, and signed/unsigned issues cause subtle errors.
- **Check scan-order effects:** Logic executes in an order, and a value written after it is read may appear delayed by one scan. Behavior depends on the platform's execution model.
- **Check timers, counters, and retentive data:** Presets, reset conditions, and the effect of mode changes.
- **Check state machines and sequences:** Which step is active, which transition condition is false, and whether timeouts are set appropriately.
- **Look for stale forces, simulation flags, and bypasses.**
- **Review recent changes** using version control differences.

**Example: Detecting a stuck sequence step with a timeout alarm**

```st
FUNCTION_BLOCK FB_StepWatchdog
VAR_INPUT
    StepNumber  : INT;
    Timeout     : TIME := T#30S;
END_VAR
VAR_OUTPUT
    StepTimeout : BOOL;
    StuckStep   : INT;
END_VAR
VAR
    LastStep : INT;
    Tmr      : TON;
END_VAR

IF StepNumber <> LastStep THEN
    LastStep := StepNumber;
    Tmr(IN := FALSE, PT := Timeout);   // Restart the timer on step change
END_IF;

Tmr(IN := (StepNumber <> 0), PT := Timeout);
StepTimeout := Tmr.Q;

IF StepTimeout THEN
    StuckStep := StepNumber;           // Records which step timed out
END_IF;
END_FUNCTION_BLOCK
```

Building diagnostics like this into the program turns a vague "machine stopped" report into a specific "step 7 timed out" message. Timeout values must reflect real process durations, or the function will raise false alarms.

### Root Cause Analysis

Restoring operation is not the end of troubleshooting. Root cause analysis (RCA) prevents recurrence.

#### The 5 Whys

Ask "why" repeatedly until a process or system cause is found.

**Example**

| Level | Question | Answer |
| --- | --- | --- |
| 1 | Why did the motor not start? | The guard-closed permissive was false. |
| 2 | Why was it false? | The gate sensor output was off. |
| 3 | Why was the sensor off? | The sensor was misaligned. |
| 4 | Why was it misaligned? | The bracket bolts had loosened from vibration. |
| 5 | Why were they loose? | No locking hardware and no periodic inspection. |

Corrective action: fit locking hardware, add the sensor to the preventive maintenance inspection list, and add a clear alarm message for the blocked permissive.

Stopping at "the sensor was misaligned" would fix the symptom only. The number of whys is not fixed at five. Continue until you reach a cause you can control.

#### Fishbone (Ishikawa) Categories

Group potential causes to avoid tunnel vision.

```mermaid
flowchart LR
    P["Problem: Line stops intermittently"]
    A1["Machine / equipment"] --> P
    A2["Method / procedure"] --> P
    A3["Materials / product"] --> P
    A4["Manpower / people"] --> P
    A5["Measurement / instruments"] --> P
    A6["Environment / power / network"] --> P
    A1 --- B1["Worn contactor, loose terminal"]
    A2 --- B2["Changed start-up sequence"]
    A3 --- B3["Product jam from new material"]
    A4 --- B4["Manual override left active"]
    A5 --- B5["Sensor drift, noisy signal"]
    A6 --- B6["Voltage dips, EMI, network fault"]
```

#### Other Structured Tools

- **Fault tree analysis:** Work backward from the top event through logical combinations (AND/OR) of contributing causes.
- **FMEA (Failure Mode and Effects Analysis):** Used proactively to anticipate faults and prioritize prevention. A risk priority number is often computed as $RPN = S \times O \times D$ (severity, occurrence, detection), with scales defined by the organization.
- **Timeline reconstruction:** Order events by timestamp to separate cause from effect.

Choose the tool that suits the complexity of the fault. Simple faults often need only a 5 Whys.

### Documentation of the Troubleshooting Record

Write a fault report that a colleague can follow later.

| Field | Content |
| --- | --- |
| Date, time, technician | When and by whom |
| Equipment / tag | Identification of affected asset |
| Symptom | Observed behavior and reported impact |
| Conditions | Mode, product, sequence step, environment |
| Evidence collected | Alarms, diagnostic codes, screenshots, measurements |
| Hypotheses tested | Tests and results, including those ruled out |
| Root cause | Confirmed cause (or "not determined" with suspected causes) |
| Corrective action | Repair and any change records |
| Verification | How the fix was confirmed |
| Preventive action | Recommended follow-up |
| Downtime and cost | For trend analysis |
| Attachments | Backup files, photos, logs |

Where the repair involved a change to program, parameters, or hardware, raise a **change record** and update documents, baselines, and backups.

### Human Factors and Cognitive Traps

| Trap | Description | Countermeasure |
| --- | --- | --- |
| Confirmation bias | Seeking evidence that supports the first idea | Actively try to disprove the leading hypothesis |
| Anchoring | Fixating on the first cause suggested | List several hypotheses before testing |
| Assuming the last fix is unrelated | Ignoring recent changes | Always review recent changes |
| "It worked before" | Trusting past behavior without checking what changed | Compare current state to the baseline |
| Skipping basics | Chasing complex causes while power, fuses, or air supply are wrong | Start with simple, common causes |
| Fatigue and time pressure | Mistakes rise under stress | Take breaks, involve a second person, follow the checklist |
| Fixing multiple things at once | Cannot tell what solved it | Change one variable at a time |
| Blaming the operator or the program by default | Skips evidence | Treat all causes as open until tested |

A second person, even one unfamiliar with the system, often spots assumptions that the primary troubleshooter has stopped questioning.

### Verification and Restoration

After the repair:

1. Verify the fix under **normal operating conditions**, not only in a test state.
2. Test related functions (regression) that might be affected by the repair.
3. **Remove all forces, bypasses, jumpers, and temporary changes.** Confirm through the online view and the site's override register.
4. Confirm alarms, interlocks, and safety functions work.
5. Restore protective covers, guards, and locks. Remove LOTO according to the procedure.
6. Return the equipment to operations, with a clear handover of what was found and done.
7. Monitor for a defined period to catch recurrence.
8. Back up the controller if any program or configuration was modified, and update the baseline.

### Preventive and Predictive Practices That Reduce Troubleshooting Effort

- Add **diagnostic outputs** to the program (blocked reasons, step timeouts, device fault codes) and present them on the HMI.
- Provide **clear, specific alarm messages** with cause and suggested action.
- Maintain **accurate documentation**, version-controlled programs, and current backups.
- Implement **condition monitoring** (motor current, vibration, temperature trends) to detect degradation early.
- Use **preventive maintenance** for known wear items: terminals, contactors, filters, fans, batteries.
- Build a **fault knowledge base** from past reports, searchable by symptom.
- Keep **critical spares** and known-good test equipment available.
- Train personnel with realistic fault scenarios on a simulator or test rig.

### Troubleshooting Checklist

- Area made safe, and LOTO applied where required
- Problem defined: symptom, expected behavior, timing, scope
- Recent changes reviewed (software, hardware, settings, environment)
- Evidence preserved (alarms, logs, trends, screenshots) before clearing faults
- Documents and I/O list consulted for the expected signal path
- Hypotheses listed and ranked
- Tests planned from least risky to most invasive
- One variable changed at a time, with results recorded
- Confirmed cause identified, not just a symptom removed
- Repair verified under normal operating conditions
- Forces, bypasses, and temporary changes removed
- Backups and documentation updated where changes were made
- Root cause and preventive action recorded

### Common Mistakes and Best Practices

| Common mistake | Consequence | Best practice |
| --- | --- | --- |
| Clearing faults before recording them | Lost evidence | Capture logs and screenshots first |
| Changing several things at once | Cannot identify the effective fix | One change at a time |
| Trusting drawings without checking | Testing wrong terminals | Verify against the physical installation |
| Forcing I/O and forgetting it | Latent hazard, masked faults | Authorize, track, and remove forces |
| Measuring a live circuit with the wrong method | Injury or equipment damage | Follow safe test procedures, use rated instruments |
| Continuity tests on energized or connected circuits | False readings, damaged meter | Isolate and disconnect first |
| Replacing parts without checking the load | New part fails immediately | Check for shorts and overloads before substitution |
| Ignoring intermittent faults | Recurrence and eventual failure | Capture data and correlate with conditions |
| Skipping the RCA | Repeated failures | Ask why until a controllable cause is found |
| No record of the repair | Knowledge lost | Write a concise fault report |
| Bypassing safety devices to keep production going | Serious hazard | Repair or replace the device, follow formal procedures |

### Conclusion

A systematic troubleshooting methodology turns a stressful, uncertain situation into a manageable investigation. Make the area safe, define the problem precisely, gather and preserve evidence, compare against documentation and recent changes, form ranked hypotheses, and test them with the least invasive techniques, using half-split and signal tracing to narrow the search efficiently. Confirm the cause before repairing, verify the fix under normal conditions, remove every temporary override, and record what was learned. Programs that expose their own diagnostics, plants that maintain accurate documentation and backups, and teams that practice root cause analysis all find and fix faults faster, and see fewer of them.

**Next Steps**

- Create a one-page troubleshooting checklist and fault report template for your site
- Practice half-split isolation on a simulator or training rig with seeded faults
- Add blocked-reason and step-timeout diagnostics to a sample PLC program
- Review recent faults on your plant and perform a 5 Whys analysis on each

**Related Topics**

- PLC diagnostic buffers, fault codes, and status indicators
- Online monitoring, watch tables, and forcing practices
- Electrical test instruments and safe measurement techniques
- Analog loop troubleshooting and calibration
- Industrial network diagnostics (Ethernet, PROFINET, EtherNet/IP, Modbus)
- Grounding, shielding, and electrical noise problems
- Intermittent fault capture and data logging
- Root cause analysis methods (5 Whys, fishbone, fault tree)
- Alarm management and alarm message design
- Condition monitoring and predictive maintenance
- Lockout/tagout and safe work practices
- Building a fault knowledge base