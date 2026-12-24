## Systematic Troubleshooting Methodology


### Overview and Scope

**Systematic troubleshooting** is a disciplined, evidence-driven process for locating and correcting the cause of abnormal behavior in a PLC-controlled system. It replaces guesswork ("swap parts until it works") with a repeatable sequence: understand the problem, gather facts, form hypotheses, test them in a controlled way, correct the **root cause**, verify the result, and record what was learned.

A PLC system is a chain of interacting layers. A symptom seen at one layer (a machine that will not start) can originate at another (a failed sensor, a lost network connection, a logic condition, a drive fault, a mechanical jam, or a power-quality problem).

| Layer | Examples of what can fail |
| --- | --- |
| Power and grounding | Supply sag, loose neutral, failed 24 V DC supply, ground loops, surge damage |
| Controller | Faulted CPU, memory or battery problem, watchdog trip, wrong mode (STOP/PROGRAM), firmware issue |
| I/O modules and wiring | Blown channel, open or shorted wire, loose terminal, wrong module configuration, sinking/sourcing mismatch |
| Field devices | Sensors, switches, solenoids, contactors, valves, transmitters |
| Communications | Cable and connector faults, duplicate IP addresses, switch problems, protocol timeouts, noise |
| Drives and motion | Drive faults, motor or encoder issues, parameter changes, brake faults |
| Program and data | Logic errors, changed setpoints, forced values, unhandled conditions, scaling mistakes |
| HMI and SCADA | Stale tags, wrong scaling, communication loss, alarm misconfiguration |
| Mechanical and process | Wear, jams, misalignment, product variation, leaks, fluid or air supply problems |
| Human and procedural | Incorrect operation, unauthorized changes, skipped maintenance, misunderstood sequence |
| Environment | Temperature, humidity, vibration, dust, electromagnetic interference |

**Key Points**

- Troubleshooting is a **thinking process first** and a tooling exercise second. The best tool is a clear understanding of how the system is supposed to work.
- **Safety comes before speed.** Never bypass safety devices, and never work on energized equipment without the proper authorization, training, and protective measures.
- **Evidence beats assumption.** Every hypothesis should be tested against an observation or measurement, and not accepted because it "usually" is the cause.
- Fix the **root cause**, not only the symptom. A reset that clears a fault without finding why it occurred leads to repeat failures.
- Procedures, tool behavior, and diagnostic data differ between vendors, models, and firmware versions. Confirm details in the manufacturer's documentation for the specific equipment.

### Foundational Principles

| Principle | Meaning in practice |
| --- | --- |
| Safety first | Assess hazards, apply lockout/tagout (LOTO), verify zero energy, and use proper PPE before touching equipment |
| Understand before acting | Know the normal sequence, signal flow, and expected values before looking for the abnormal |
| Preserve evidence | Record fault codes, screenshots, and states before resetting or power cycling, because a reset can erase the clues |
| One change at a time | Multiple simultaneous changes hide which one fixed (or worsened) the problem |
| Divide and conquer | Split the system into halves and test which half contains the fault |
| Simplest first | Check the most likely and easiest causes (power, connectors, fuses, air supply, mode switch) before complex ones |
| Reversibility | Prefer actions that can be undone. Record every change so it can be reverted |
| Verify the fix | Confirm the symptom is gone under the conditions that produced it, and that nothing else was affected |
| Document | Record symptoms, tests, findings, actions, and outcomes for future reference |
| Think in terms of change | Ask "what changed?" (new part, parameter edit, weather, product batch, maintenance work, software update) |

### The Systematic Troubleshooting Process

```mermaid
flowchart TD
    A[Report of problem] --> B[Make the situation safe]
    B --> C[Define the problem precisely]
    C --> D[Gather information and preserve evidence]
    D --> E[Analyze: what is normal vs. abnormal, what changed]
    E --> F[Form ranked hypotheses]
    F --> G[Plan and run the least risky, highest-value test]
    G --> H{Hypothesis confirmed?}
    H -- No --> I[Eliminate or revise hypotheses]
    I --> F
    H -- Yes --> J[Correct the root cause]
    J --> K[Verify the repair under real conditions]
    K --> L{Problem solved, no side effects?}
    L -- No --> E
    L -- Yes --> M[Restore normal operation]
    M --> N[Document and analyze for prevention]
```

#### Step 1: Make the Situation Safe

- Identify hazards: stored energy (pneumatic, hydraulic, spring, gravity, DC bus capacitors), moving parts, electrical hazards, chemical or thermal hazards.
- Decide whether the machine must be stopped and isolated, or whether safe observation is possible with the machine running.
- Apply LOTO for any work that involves contact with energized parts, moving machinery, or wiring changes. Verify the absence of energy with a suitable tester (test-before-touch, including testing the tester).
- Follow the site's electrical safety rules, permits, arc-flash requirements, and PPE standards.
- Do not defeat guards, interlocks, light curtains, or emergency stops to see the fault. If a safety circuit is the suspected cause, treat it as a safety-critical investigation and follow the site's safety procedures.

#### Step 2: Define the Problem Precisely

A clear problem statement narrows the search space dramatically. Ask structured questions:

| Question | Purpose |
| --- | --- |
| What exactly is the symptom? | Replace "it's broken" with an observable statement |
| What should happen instead? | Define the expected behavior |
| When did it start? | Links the onset to events or changes |
| Is it constant, intermittent, or load-dependent? | Distinguishes hard failures from marginal ones |
| Where does it occur (which machine, station, product, shift)? | Localizes the problem |
| Has it happened before? | Points to known issues |
| What changed recently? | Often the most productive question |
| What does the operator see (alarms, indicators, sounds, smells)? | Collects first-hand observations |

**Example**

| Vague report | Precise problem statement |
| --- | --- |
| "The packer keeps stopping" | "Packer 2 stops with alarm A-114 'Conveyor jam' about 3 times per hour since the Tuesday night shift, only when running 500 g cartons, with no jam physically present" |
| "The drive is faulty" | "VFD-07 trips on overcurrent (F0001) within 2 s of start on the pump 3 line, only when the downstream valve is closed" |
| "Network is slow" | "HMI screen updates take 8 to 10 s on panel P2 since the new camera was installed, while panel P1 is normal" |

#### Step 3: Gather Information and Preserve Evidence

Collect data **before** altering the state of the system.

| Source | What to collect |
| --- | --- |
| Operators and maintenance staff | Observations, recent events, workarounds, patterns |
| HMI and alarm history | Alarm sequence, timestamps, first-out alarm, acknowledged states |
| PLC diagnostic buffer and fault logs | Module faults, task faults, watchdog events, power-up reasons, mode changes |
| Drive fault history | Fault codes, timestamps, drive status at the time of the fault (current, voltage, temperature) |
| Network diagnostics | Device status, error counters, topology, link state |
| Physical indicators | LED states on CPU, modules, drives, switches, and field devices |
| Online program state | Values of key signals, step or state of the sequence, timers, counters |
| Documentation | Schematics, I/O list, functional description, previous work orders |
| Environment | Temperature, humidity, vibration, recent work in the area |
| Change records | Recent software, parameter, hardware, or process changes |

**Evidence preservation checklist**

1. Photograph LED panels and displays.
2. Export or screenshot alarm and diagnostic logs.
3. Save a copy of the online project or parameters (or note the online/offline comparison result) before editing.
4. Note the state of every selector switch, mode, and manual override.
5. Record forced values, if any are active.
6. Only then reset faults or restart equipment.

#### Step 4: Analyze: Normal vs. Abnormal

Compare what is happening to what should be happening:

- Use the **functional description**, the sequence of operation, and the cause-and-effect matrix to determine the expected behavior.
- Identify the **last correct step** and the **first incorrect step** in the sequence. The fault usually lies between them.
- Compare with a **known-good** reference: a sister machine, a previous trend, a baseline measurement, or an archived program.
- Separate **symptoms** from **causes**. An alarm "motor overload" is a symptom, and the cause may be a jammed gearbox, a wrong setpoint, or a failing bearing.

#### Step 5: Form and Rank Hypotheses

List possible causes and rank them by:

- **Likelihood** based on the evidence and history
- **Ease and risk of testing** (check first what is quick and safe)
- **Consequence** (a cause that could be dangerous deserves earlier attention)

A useful framing is to rank by an approximate score:

$$\text{Priority} \propto \frac{\text{Likelihood} \times \text{Impact}}{\text{Cost and risk of test}}$$

This is a thinking aid and not a formal calculation. It encourages testing high-probability, low-cost possibilities first.

#### Step 6: Plan and Run Tests

For each hypothesis, define:

1. **What will confirm or reject it?** A test that cannot distinguish outcomes is wasted effort.
2. **What does a pass or a fail look like?** Define the expected reading in advance.
3. **Is the test safe and reversible?**
4. **What else could the result mean?** Consider alternative explanations.

Run one test at a time, record the result, and update the hypothesis list.

#### Step 7: Correct the Root Cause

- Make the **smallest effective change** under the site's change control.
- Prefer permanent corrections over temporary workarounds. If a temporary measure is used, label it, record it, and schedule the permanent fix.
- If a part is replaced, keep the failed part for analysis when practical, because inspection can reveal why it failed (overheating, contamination, vibration).

#### Step 8: Verify the Repair

- Reproduce the **original conditions** that caused the failure (same product, speed, load, sequence).
- Run enough cycles or time to demonstrate that an intermittent fault is gone. An intermittent fault that has not recurred in a short test has not necessarily been fixed [Inference: the required observation time depends on the failure frequency].
- Check related functions for side effects.
- Re-test any safety function affected by the work (see the safety function validation procedures for the system).
- Confirm with the operator that the symptom is resolved.

#### Step 9: Restore, Document, and Prevent Recurrence

- Remove temporary jumpers, forced values, bypass settings, and test equipment. Restore all guards and covers.
- Update drawings, program comments, parameter records, and backups if anything changed.
- Complete the work order: symptom, cause, action, parts, time, and follow-up.
- Perform **root cause analysis** for significant or repeated failures (see below).

### Troubleshooting Strategies

Different situations suit different search strategies. Experienced technicians combine them.

| Strategy | How it works | Best used when |
| --- | --- | --- |
| **Divide and conquer (half-split)** | Test at the midpoint of a signal path to determine which half contains the fault, then repeat | A long chain: sensor to PLC to output to actuator |
| **Follow the signal** | Trace the signal from source to destination, checking at each point | Signal flow is clear (a sensor that does not register) |
| **Follow the energy** | Trace power from the source (breaker, supply) through each protective device and load | Dead circuits, blown fuses, voltage problems |
| **Sequence analysis** | Find the step in the sequence where the machine stalls and check the transition conditions | Sequential machines (state machines, step logic) |
| **Comparison (swap with known-good)** | Compare to or swap with an identical working unit | Identical channels, modules, or devices exist, and swapping is safe |
| **Substitution** | Replace a suspect component with a known-good one | Suspected component is cheap and replacement is quick (after confirming the cause is not external, such as an overload that would damage the replacement) |
| **Change analysis** | List what changed and test each change | Problem started after a specific event |
| **Symptom-based (fault tree)** | Start from the top-level symptom and work down branches of possible causes | Complex systems with documented failure modes |
| **Pattern recognition** | Compare to known past faults | Recurring or well-known issues, with a good fault history |
| **Monitoring and trending** | Capture data over time and review at the moment of failure | Intermittent and load-dependent faults |
| **Elimination** | Remove or disable parts of the system to isolate the problem | Interference, communication, or shared-resource faults |
| **Bracketing** | Find the working and failing conditions and narrow the difference between them | Faults that depend on speed, load, temperature, or product |

**Swap warning.** Before substituting a device, ask why it failed. A shorted solenoid coil can blow the replacement output channel. A mismatched voltage can destroy a new sensor. A jammed motor can trip or damage a replacement drive.

#### Half-Split Example

A cylinder does not extend on command. The signal chain is: PLC logic, output module, wiring, relay or solenoid, valve, air supply, cylinder.

```mermaid
flowchart LR
    A[PLC logic wants output ON] --> B[PLC output bit ON]
    B --> C[Output module LED ON]
    C --> D[Voltage at terminal]
    D --> E[Voltage at solenoid]
    E --> F[Solenoid energized, valve shifts]
    F --> G[Air at cylinder port]
    G --> H[Cylinder moves]
```

1. Test the middle point: is there 24 V at the solenoid when the output is commanded?
2. If **yes**, the fault is downstream (solenoid coil, valve, air supply, cylinder). Next test: does the valve shift when manually overridden, and is air pressure present?
3. If **no**, the fault is upstream (logic, output module, wiring, fuse, or supply). Next test: is the output module LED on, and is the output bit set online?
4. Continue halving until the fault boundary is found.

This approach finds a fault in a seven-step chain in about three tests instead of seven.

The number of tests needed to isolate a single fault among $n$ elements in a series chain, using half-splitting, is approximately:

$$N_{tests} \approx \lceil \log_2 n \rceil$$

For a chain of 16 elements, at most about 4 tests are needed, compared with up to 15 for checking each element one by one.

### Using the PLC as a Diagnostic Tool

The controller and its software provide rich information. Use them carefully and within site policy.

#### Controller Status and Diagnostics

| Item | What it tells you |
| --- | --- |
| CPU mode and status LEDs | RUN, STOP, fault, force, battery, memory card, or communication indications |
| Diagnostic or fault buffer | Chronological list of system events (module removed, I/O fault, task overrun, program error, power cycle) |
| Major and minor fault codes | Type and location of controller-level errors |
| Scan time and task monitor | Overruns, rising CPU load, watchdog margin |
| Module diagnostics | Wire-break, short-circuit, overload, supply loss, out-of-range, parameter error |
| Memory and retentive data status | Lost retentive memory or backup problems |
| Communication statistics | Connection status, timeouts, error counters, retransmissions |
| Online/offline compare | Whether the running program differs from the archive |

#### Online Monitoring Techniques

- **Watch tables or tag monitors** show live values of selected signals, so a technician can verify inputs, outputs, and internal states together.
- **Logic rung or network monitoring** (online view) shows which conditions are true or false and why an output is not energized. Start from the output and work backward through the conditions that are not satisfied.
- **Cross-reference** finds every place a tag is written or read, which is essential for tracing why an output turns off or a value changes.
- **Trace, scope, or data logging** captures fast or intermittent events with time resolution that a watch table cannot provide. Configure triggers on the fault event and capture pre-trigger data.
- **First-out logic and sequence-of-events recording** identify which of several simultaneous alarms occurred first, which is normally the initiating one.

**Example**

Tracing why a motor start output is not energized, working backward from the output:

| Condition (rung element) | Online state | Meaning |
| --- | --- | --- |
| Output coil `Motor1_Run` | OFF | Not commanded |
| `Start_Request` | ON | Operator request present |
| `Estop_OK` | ON | Safety circuit healthy |
| `Overload_OK` | **OFF** | Overload contact open |
| `Guard_Closed` | ON | Guard closed |

The first condition that is false is `Overload_OK`. The next question is whether the overload relay has actually tripped, the input wiring is faulty, or the input is mapped incorrectly, which a physical check at the device and at the input terminal will answer.

#### Forcing and Overrides: Use With Extreme Care

Forcing an input or output overrides the actual value and can start machinery unexpectedly.

- Use forcing only when allowed by site procedure, and only with a clear understanding of the consequences.
- Never force safety-related signals, and never force outputs that could cause motion without the area being clear and controlled.
- Record every force, and **remove all forces** before returning to production. Many controllers indicate active forces with an LED or system flag, so check it.
- Prefer **simulation or test modes** where available over forcing live signals.

#### Reading Faults Without Clearing Them

Capture the fault state first. A reset or power cycle can erase the evidence. Some faults latch until acknowledged, and others are lost on a restart. If the fault is intermittent, set up logging **before** clearing it so the next occurrence is captured.

### Diagnostic Tools and Measurements

| Tool | Typical use | Cautions |
| --- | --- | --- |
| Digital multimeter (DMM) | Voltage, continuity, resistance, current | Use the correct CAT rating, check leads and range, and verify the meter on a known source before and after |
| Clamp meter | Load current without breaking the circuit | Note that AC/DC capability and accuracy vary |
| Oscilloscope | Waveforms, noise, ripple, signal timing, PWM, and fieldbus signal quality | Use isolated or differential probes for mains-connected circuits |
| Insulation resistance tester (megohmmeter) | Motor and cable insulation | De-energize and isolate electronics first. Follow the manufacturer's test voltage limits |
| Loop calibrator and mA source | Simulating and measuring 4 to 20 mA loops | Observe loop power and polarity |
| Thermal camera | Hot terminals, overloaded conductors, overheated components | Safe working distance and operating conditions |
| Cable tester or certifier | Ethernet and fieldbus cable faults | Test the cable out of service |
| Network analyzer and packet capture | Protocol errors, duplicate addresses, traffic overload | Use a mirrored port or a tap, and respect network security policy |
| Phase rotation meter | Supply phase sequence | Verify before and after work |
| Power quality analyzer | Sags, harmonics, transients, imbalance | Requires proper connection and safety rating |
| Vibration and ultrasound tools | Bearings, gearboxes, leaks, arcing | Needs trained interpretation |
| Pressure gauge and flow meter | Pneumatic and hydraulic checks | De-pressurize before connecting |
| Laptop with engineering software | Online diagnostics, comparisons, backups | Maintain the correct software version and protect against accidental downloads |

**Measurement discipline**

- Measure **under load** where the symptom appears. A supply that reads 24 V unloaded can collapse to 18 V when the load connects.
- A voltage reading across an **open circuit** can show a full voltage even through a high-resistance fault, because a meter draws almost no current. Use a load-bearing test (or a low-impedance mode, where the meter allows it) to find a corroded or loose connection.
- Measure **voltage drop across suspect connections** (a good connection drops close to 0 V, and a bad one drops a measurable fraction of the supply).
- Use **ground references** consistently. A floating or unreferenced measurement can mislead.

**Example**

A 24 V DC sensor circuit powers a load of 100 mA through 30 m of cable and two terminal connections. The expected drop across a good terminal is below about 0.05 V. A measured drop of 1.2 V across one terminal at 100 mA indicates a contact resistance of:

$$R = \frac{V}{I} = \frac{1.2}{0.1} = 12\ \Omega$$

That is far above what a sound connection should show (milliohms), so the terminal is loose, corroded, or damaged, even though the voltage at the supply looked correct.

### Common Fault Classes and Diagnostic Approaches

#### Power Supply Problems

| Symptom | Checks |
| --- | --- |
| CPU or modules lose power intermittently | Measure supply voltage under load, check the supply LED and the rating margin, inspect terminals and fuses, check upstream breakers |
| Random resets or brownouts | Log supply voltage with a recorder, review sag events and shared loads (large motors starting) |
| Supply overheating or tripping | Verify load current, ventilation, derating, and the condition of the fan or filters |
| Noise-related issues | Inspect for shared grounds with drives, check shielding, review the grounding scheme |

DC supply voltage tolerance is typically ±10 % or tighter for PLC and I/O, so a nominal 24 V supply is expected to stay within roughly 21.6 V to 26.4 V, though the exact range depends on the device specification, so consult the datasheet.

#### Discrete Input Problems

| Symptom | Likely causes | Tests |
| --- | --- | --- |
| Input never turns ON | Broken wire, failed sensor, no supply, wrong wiring type (sinking vs. sourcing), blown input channel | Check the module LED, measure voltage at the terminal with the device actuated, check the sensor LED and polarity |
| Input stuck ON | Shorted wire, leakage current, failed sensor output, wrong logic type | Disconnect the field wire and observe the LED, measure the leakage current, check the NPN or PNP type |
| Input flickers | Loose connection, electrical noise, vibration, marginal sensor alignment, worn contact | Use a trace, check the filter time, inspect the sensor mounting, check shielding and cable routing |
| Wrong input reacts | Wiring or address mix-up, mapping error | Check the I/O list and the terminal numbering, test each channel |

**Leakage current.** Two-wire proximity sensors and solid-state outputs leak a small current even when "off". If that leakage exceeds the input's off-state current limit, the input can appear permanently ON. A bleeder (shunt) resistor across the input can resolve this, per the device datasheets. [Inference: appropriate resistor values depend on the specific sensor and input module.]

#### Discrete Output Problems

| Symptom | Likely causes | Tests |
| --- | --- | --- |
| Output bit ON, LED off | Blown channel or fuse, module fault, missing field supply | Check module diagnostics, the fuse, and the field-side supply |
| LED on, no voltage at the device | Wiring fault, open circuit, blown channel with a stuck LED indicator | Measure at the terminal and at the load |
| Voltage present, device does not operate | Failed coil or solenoid, mechanical fault, air or hydraulic supply problem | Measure the coil resistance, manual override, check the supply |
| Output stays ON when commanded OFF | Shorted output transistor, welded relay contact, residual leakage | Disconnect the load and measure, check the output type and leakage |
| Repeated output failure | Inductive load without suppression, overload, short circuits, wrong voltage | Add or check the surge suppression (flyback diode or RC), check the load current against the channel rating |

#### Analog Signal Problems

| Symptom | Likely causes | Tests |
| --- | --- | --- |
| Reading at 0 or at full scale | Open loop, short, unpowered transmitter, wrong range configuration | Measure the loop current, check the loop supply, check the module range settings |
| Reading off by a constant amount | Calibration drift, offset, zero shift, wrong scaling | Compare against a reference with a calibrator, review the scaling parameters |
| Noisy or unstable reading | Poor shielding, ground loops, long unshielded cable, an adjacent VFD cable, no filtering | Check the shield termination and grounding at one end only (as the design requires), separate the cables, adjust the filter |
| Reading jumps at specific events | Interference from switching loads, intermittent wiring fault | Log the signal and correlate it with the events |
| Slow response | Over-filtering, module conversion time, process lag | Review the filter settings and the update time |

For a 4 to 20 mA loop, a current below roughly 3.6 mA usually indicates a wire-break or sensor failure, which many modules report as an underrange or fault. The expected loop current for a given process value $PV$ over the span $[PV_{min}, PV_{max}]$ is:

$$I = 4 + 16 \times \frac{PV - PV_{min}}{PV_{max} - PV_{min}}$$

**Example**

A level transmitter ranged 0 to 5 m reads 3.2 m on the HMI but the tank is half full (2.5 m). The expected current for 2.5 m is $4 + 16 \times 0.5 = 12$ mA. Measuring 12.0 mA at the transmitter output indicates that the transmitter is correct and the PLC scaling, module configuration, or HMI scaling is the problem. The expected reading for 3.2 m would be $4 + 16 \times 0.64 = 14.24$ mA, so the PLC would have to be seeing about 14.2 mA, which suggests a wiring offset or a module problem if the meter reads 12.0 mA at the transmitter but a different value at the module terminal.

#### Communication and Network Problems

| Symptom | Likely causes | Tests |
| --- | --- | --- |
| Device offline | Cable or connector fault, power loss, wrong address or device name, switch port problem | Check link LEDs, ping, check the address assignment and the topology, swap the cable |
| Intermittent timeouts | Bad cable, EMI, overloaded network, ring reconvergence, aggressive update rates | Check error counters (CRC, drops), cable test, review the update-rate settings |
| Duplicate IP address | Two devices with the same address | Review the address plan, scan the network, check the switch MAC table |
| Controller loses connection to many devices | Switch failure, broadcast storm, loop in the topology, power problem | Check the switch status and counters, look for loops, review the recent network changes |
| Serial (RS-485) errors | Wrong baud or parity, missing termination, reversed A/B, ground reference problem, too many devices | Check the settings, termination, polarity, and cable routing, use a bus analyzer |
| Works at first then fails after a while | Network congestion, memory leaks in a device, DHCP lease expiry | Review the logs and counters over time, use fixed addresses where the design requires |

Network fault isolation follows the OSI-style layered approach: physical (cable, connector, link), data link (switch, MAC, VLAN), network (IP, routing), transport and application (ports, protocol settings, timeouts). Start at the lowest layer: check the link LED and cable before examining protocol settings.

#### Drive and Motor Problems

| Fault pattern | Possible causes | Actions |
| --- | --- | --- |
| Overcurrent on start | Short circuit, jammed load, ramp too short, wrong motor data | Check the insulation and the mechanics, review the parameters and the ramp |
| Overvoltage on deceleration | Regenerative energy and no braking path, ramp too short | Lengthen the ramp, check the braking resistor or regenerative unit |
| Undervoltage | Supply sag, loose connection, input protection tripped | Measure the line voltage, check the input devices |
| Overtemperature | Blocked cooling, ambient temperature, overload, high carrier frequency | Clean the filters, check the fans, check the load and the sizing |
| Ground fault | Motor or cable insulation failure | Disconnect and test the motor and cable |
| Motor runs but speed is wrong | Wrong reference scaling, encoder fault, parameter error | Check the reference source and the scaling, verify the feedback |
| Fault on communication loss | Network issue, PLC stopped, watchdog parameter | Check the network, the PLC state, and the loss-action setting |

Always read the drive fault history and the drive status values at the time of the trip (current, bus voltage, temperature, frequency) because these point to the cause. Check the drive manual for the specific fault code, since codes vary by manufacturer and model.

#### Program and Data Problems

| Symptom | Possible causes | Approach |
| --- | --- | --- |
| Behavior changed with no hardware change | Program edit, parameter change, recipe or setpoint change, forced value | Run the online/offline compare, check the change log, check the forces, review the setpoints against the baseline |
| Sequence stalls at a step | A transition condition is never satisfied | Identify the step, then examine each condition in the transition |
| Output toggles or conflicts | Multiple writes to the same output (double coil), logic race, task conflicts | Use the cross-reference to find all writers |
| Timer or counter misbehaves | Reset logic error, retentive behavior, preset changed | Monitor the preset, accumulated value, and enable conditions |
| Scaling or units wrong | Incorrect parameters, wrong range, mismatched HMI scaling | Compare the raw value, the scaled value, and the displayed value stage by stage |
| Works in manual but not in automatic | Missing permissive or interlock, mode logic error | Compare the conditions for each mode |
| Fault after restart or download | Initialization logic, retained data, startup conditions | Review the startup behavior and the retentive memory |
| Intermittent logic error | Race conditions between tasks, unsynchronized data, scan-order dependence | Use a trace with trigger, review the task structure |

**Example**

A counter increments twice per part. Examining the logic online shows the count instruction is driven by a sensor input directly in a rung inside a **function called twice per scan** from two different routines. The fix is to ensure the counting logic runs once per scan, or to use a one-shot (edge) on the sensor signal in a single location.

```iecst
// Reliable edge-triggered counting: one place, one edge
VAR
    fbSensorEdge : R_TRIG;
    fbPartCounter : CTU;
    bSensor : BOOL;        // Filtered sensor input
    bResetCount : BOOL;
END_VAR

fbSensorEdge(CLK := bSensor);
fbPartCounter(CU := fbSensorEdge.Q, RESET := bResetCount, PV := 10000);
// fbPartCounter.CV holds the count, and the instance is called once per scan
```

#### Mechanical and Process Problems

PLC symptoms are often caused by the machine rather than the control system. Typical examples:

- A sensor that works correctly but is **mounted loosely**, misaligned, or contaminated.
- A motor that trips because the **gearbox or conveyor is jammed**.
- A valve that does not move because of **stiction**, a low air supply, or a worn actuator.
- A temperature loop that oscillates due to a **sticking control valve** and not poor tuning.
- A cycle time that degrades because of **mechanical wear** and slower movement.

**Test the mechanics by hand or with the energy source isolated** (for example moving a valve with a manual override, turning a shaft by hand with the machine locked out, or checking the air pressure at the actuator) to separate mechanical from electrical causes.

#### Environmental and EMC Problems

Intermittent, hard-to-reproduce faults often correlate with environmental factors:

- Faults that appear when a **large motor, welder, or VFD starts** suggest electrical noise or supply disturbance.
- Faults that appear **in hot weather or at certain times of day** suggest thermal problems, such as a blocked enclosure filter or a failing fan.
- Faults that appear **with humidity or condensation** suggest moisture ingress or leakage paths.
- Faults that appear with **vibration** suggest loose connections, cracked solder joints, or a damaged cable.

Check cable segregation (power vs. signal), shield termination, grounding quality, enclosure cooling, and ingress protection. Log temperature and supply voltage alongside the fault events to find the correlation.

### Intermittent Faults

Intermittent faults are the most time-consuming. They require data and patience.

| Technique | Description |
| --- | --- |
| Capture, do not chase | Set up logging, a trace, or a data recorder with a trigger on the fault and let the system run until it occurs |
| Add temporary diagnostics | Add counters, latches, and timestamps (under change control) to catch the state when the fault occurs |
| Correlate | Compare the fault times with shift changes, product types, ambient temperature, other equipment starting, and maintenance actions |
| Stress test | Gently exercise suspect components (wiggle test on connectors and cables, with safe, authorized procedures only), thermal cycling, and vibration to reproduce the fault |
| Bracket | Find the conditions that always trigger the fault and those that never do |
| Look for marginal conditions | Supply voltage near its limit, sensor at its detection edge, timing near a threshold, a network at its capacity |
| Isolate by elimination | Disable or replace one suspect element at a time and observe over a long enough time |

**Example**

A temporary latch to capture which of several interlock conditions dropped first:

```iecst
PROGRAM PRG_FirstOutCapture
VAR
    bCondA, bCondB, bCondC : BOOL;   // Interlock conditions (TRUE = healthy)
    bRunning               : BOOL;   // Machine in production
    bAnyLost               : BOOL;
    bLatchA, bLatchB, bLatchC : BOOL;
    bCaptured              : BOOL;
    bResetCapture          : BOOL;
    sFirstOut              : STRING[16];
END_VAR

bAnyLost := NOT (bCondA AND bCondB AND bCondC);

IF bResetCapture THEN
    bCaptured := FALSE;
    bLatchA := FALSE; bLatchB := FALSE; bLatchC := FALSE;
    sFirstOut := '';
END_IF;

IF bRunning AND bAnyLost AND NOT bCaptured THEN
    // Capture all conditions in the same scan to identify which were lost
    bLatchA := NOT bCondA;
    bLatchB := NOT bCondB;
    bLatchC := NOT bCondC;
    bCaptured := TRUE;
    IF NOT bCondA THEN sFirstOut := 'CondA';
    ELSIF NOT bCondB THEN sFirstOut := 'CondB';
    ELSE sFirstOut := 'CondC';
    END_IF;
END_IF;
END_PROGRAM
```

**Output**

When the machine stops, the latches show which condition or conditions were false in the first scan in which a loss was seen. Within a single scan, the program cannot order simultaneous events, so a faster task or hardware-time-stamped inputs are needed when the order of near-simultaneous events matters. Remove or document temporary diagnostics after use.

### Root Cause Analysis (RCA)

A repair that restores operation is not the end of the work for significant or recurring failures. RCA looks for why the failure happened and how to prevent it.

#### The 5 Whys

Ask "why?" repeatedly until a controllable cause is reached. The number five is a guide and not a rule.

**Example**

| Level | Question | Answer |
| --- | --- | --- |
| 1 | Why did the line stop? | The drive tripped on overtemperature |
| 2 | Why did it overheat? | The cabinet temperature reached 55 °C |
| 3 | Why was the cabinet so hot? | The cabinet fan filter was clogged |
| 4 | Why was the filter clogged? | It was not on the preventive maintenance schedule |
| 5 | Why was it missing from the schedule? | The cabinet was added during a retrofit, and the maintenance plan was not updated |

The corrective action is not only to replace the filter, but to update the preventive maintenance schedule, and to review whether other retrofitted equipment was missed.

#### Fishbone (Ishikawa) Categories

A cause-and-effect diagram helps organize possible causes. Typical categories for control systems: **Machine** (hardware, mechanics), **Method** (procedures, program logic), **Material** (product, consumables), **Manpower** (skills, actions), **Measurement** (sensors, calibration), and **Environment** (temperature, EMC, contamination).

```mermaid
flowchart LR
    M1[Machine: worn bearing, failed sensor] --> E[Effect: line stops]
    M2[Method: logic gap, no fault recovery] --> E
    M3[Material: product variation] --> E
    M4[Manpower: wrong parameter change] --> E
    M5[Measurement: calibration drift] --> E
    M6[Environment: heat, EMI, dust] --> E
```

#### Fault Tree and Failure Mode Thinking

For complex problems, a **fault tree** works from the top event down to combinations of basic causes using AND/OR relationships. Failure Mode and Effects Analysis (FMEA) works from components to effects and is used in advance to prepare troubleshooting guides.

#### Corrective vs. Preventive Actions

| Type | Purpose | Example |
| --- | --- | --- |
| Containment | Limit immediate damage | Isolate the faulty unit, apply a temporary workaround |
| Correction | Fix the fault | Replace the failed sensor |
| Corrective action | Remove the root cause | Redesign the mounting, add a protective cover |
| Preventive action | Prevent similar failures elsewhere | Check similar installations, update the maintenance plan |
| Verification | Confirm effectiveness | Monitor failure data after the change |

### Failure Statistics and Prioritization

Use data to decide where to invest troubleshooting and improvement effort.

**Pareto analysis.** Often a small number of fault types cause most of the downtime. Rank fault causes by total downtime or by frequency, and focus on the top ones.

**Example**

| Fault cause | Events | Downtime (min) | Share of downtime | Cumulative |
| --- | --- | --- | --- | --- |
| Photo-eye PE-104B misdetection | 42 | 380 | 38 % | 38 % |
| Labeler web break | 18 | 240 | 24 % | 62 % |
| VFD-07 communication loss | 9 | 170 | 17 % | 79 % |
| Air pressure low | 15 | 110 | 11 % | 90 % |
| Other | 21 | 100 | 10 % | 100 % |

The top three causes account for roughly 79 % of the downtime, so the improvement effort should start there.

**Key reliability metrics**

$$MTBF = \frac{\text{Total operating time}}{\text{Number of failures}}, \qquad MTTR = \frac{\text{Total repair time}}{\text{Number of repairs}}$$



$$A = \frac{MTBF}{MTBF + MTTR}$$

where $A$ is the availability. Reducing MTTR comes from good diagnostics, documentation, spares, and training. Raising MTBF comes from root cause elimination and preventive maintenance.

**Example**

Over 720 operating hours, a line has 6 failures with a total repair time of 9 hours:

- $MTBF = \frac{720}{6} = 120$ h
- $MTTR = \frac{9}{6} = 1.5$ h
- $A = \frac{120}{120 + 1.5} \approx 0.9877$, or 98.8 %

Cutting MTTR to 1.0 h raises the availability to about $\frac{120}{121} \approx 99.2$ %.

### Designing for Troubleshootability

Good design and documentation shorten the troubleshooting time. During the design, commissioning, and maintenance stages, build in the following:

| Feature | Benefit |
| --- | --- |
| Clear, current **drawings and I/O lists** | Rapid tracing of signals |
| Consistent **naming conventions** and labels | Fewer errors, faster orientation |
| **Meaningful alarm text** with cause and action | Operators and technicians start with the right information |
| **First-out alarm** and sequence-of-events logging | Identify the initiating fault |
| **Step and state indicators** on the HMI | Shows where a sequence is waiting and why |
| **Permissive and interlock displays** | Shows which condition blocks an action |
| **Device and network diagnostics** surfaced on the HMI | Reduces the dependence on laptops |
| **Test points** and accessible terminals | Quick, safe measurements |
| Easily accessible **manual overrides** for valves and actuators | Separates mechanical from electrical problems |
| **Backups** and a **known-good baseline** | A reference for comparison and recovery |
| **Spare parts** of critical items | Short repair times |
| **Fault and troubleshooting guides** | Captures knowledge for others |

**Example**

An HMI interlock display listing each permissive for a conveyor start, with the blocking condition highlighted, shortens a typical "will not start" diagnosis from a trace through the logic to a glance at the screen. The following program fragment builds a status word for such a display:

```iecst
VAR
    bPermEstop, bPermGuard, bPermOverload, bPermAirOK, bPermNoFault : BOOL;
    wPermStatus : WORD;     // Bit n = TRUE when permissive n is healthy
    bCanStart   : BOOL;
END_VAR

wPermStatus := 0;
IF bPermEstop    THEN wPermStatus := wPermStatus OR 16#0001; END_IF;
IF bPermGuard    THEN wPermStatus := wPermStatus OR 16#0002; END_IF;
IF bPermOverload THEN wPermStatus := wPermStatus OR 16#0004; END_IF;
IF bPermAirOK    THEN wPermStatus := wPermStatus OR 16#0008; END_IF;
IF bPermNoFault  THEN wPermStatus := wPermStatus OR 16#0010; END_IF;

bCanStart := (wPermStatus = 16#001F);   // All five permissives healthy
// The HMI shows each bit with a label, so the missing permissive is visible
```

### Documentation of Troubleshooting Activities

Records turn individual fixes into organizational knowledge.

| Field | Content |
| --- | --- |
| Date, time, and equipment | Identification |
| Reported symptom | As observed |
| Conditions | Mode, product, speed, environment |
| Evidence collected | Alarms, fault codes, readings, screenshots |
| Hypotheses tested and results | Including the ones rejected |
| Root cause | The confirmed cause |
| Corrective action | What was done, parts used, program or parameter changes |
| Verification | How the fix was confirmed |
| Follow-up | Preventive tasks, design changes, documentation updates |
| Technician and time spent | For analysis of the MTTR |

Update the **change log**, the **drawings**, and the **backups** when anything is modified. Share lessons learned with the team and add recurring faults to the troubleshooting guide.

### Communication and Teamwork

- **Talk to the operator.** The person who saw the failure often has the most important clue.
- **Use a shared vocabulary.** Agree on terms (tag names, equipment names, step numbers) to avoid confusion.
- **Hand over clearly.** When shifting responsibility, state the symptom, the tests done, the current state of the equipment, any forces or bypasses, and the next planned step.
- **Escalate appropriately.** Involve vendors, specialists, or safety personnel when the problem exceeds the skills, authority, or safety limits. Provide them with the collected evidence, which speeds up the support.
- **Maintain a calm, methodical approach** under production pressure. Rushed changes are a major source of secondary faults.

### Cognitive Pitfalls and Common Mistakes

**Key Points**

- **Confirmation bias.** Looking only for evidence that supports a favorite theory. Actively try to disprove it.
- **Anchoring.** Fixating on the first explanation or a recent similar fault.
- **Assuming instead of measuring.** "The sensor must be OK, it was replaced last week."
- **Skipping the simple checks.** Power, fuses, connectors, air supply, mode switches, E-stop state.
- **Changing several things at once.** Losing the ability to know what worked.
- **Replacing parts without testing.** The cause may still be present and may damage the new part.
- **Clearing the fault before recording it.** Losing the evidence.
- **Trusting the documentation blindly.** Drawings and comments can be outdated. Verify at the equipment.
- **Treating the symptom.** Increasing a timeout, widening a limit, or bypassing a sensor without understanding why.
- **Leaving forces, jumpers, or bypasses in place.** They can hide problems or create hazards later.
- **Ignoring the human and process factors.** Operating practices, material changes, and settings changes.
- **Working beyond one's competence or authority**, especially on safety-related functions.
- **Failing to verify and document.** A repair without verification may not be a repair.
- **Neglecting to ask "what changed?"** The most productive single question.

### Quick-Reference Troubleshooting Checklists

#### First Five Minutes

1. Is it safe? Are hazards controlled?
2. What is the exact symptom, and what is the machine state?
3. Read and record the alarms, fault codes, and indicator LEDs.
4. Check the basics: power, breakers and fuses, E-stop and safety circuit state, mode selector, air and fluid supply.
5. Ask what changed.

#### "Machine Will Not Start" Checklist

| Check | Question |
| --- | --- |
| Power | Is the control and the main power present and in tolerance? |
| Controller | Is the PLC in RUN with no faults? |
| Safety | Are the E-stops released and reset, guards closed, and light curtains clear? |
| Permissives | Which start permissive is false? |
| Mode | Is the correct mode selected (auto, manual)? |
| Faults | Are there any active faults that need acknowledgement? |
| Devices | Are the drives ready and the motors' overloads reset? |
| Network | Are all devices online? |
| Process | Are the air, hydraulic, and material supplies adequate? |

#### "Output Not Working" Checklist

| Check | Question |
| --- | --- |
| Logic | Is the output commanded in the program (online monitor)? |
| Module | Is the output LED on, and are there module faults? |
| Supply | Is the field supply and fuse for the output group healthy? |
| Wiring | Is there voltage at the terminal and at the device? |
| Device | Does the device operate when powered directly, or on manual override? |
| Mechanical | Is anything blocking it, and is air or fluid pressure present? |

#### "Sensor Not Detecting" Checklist

| Check | Question |
| --- | --- |
| Device | Is the sensor powered, and does its indicator change when the target is present? |
| Alignment | Is it mounted securely, aligned, clean, and at the correct distance? |
| Wiring | Is the signal reaching the input terminal (voltage or LED)? |
| Type | Is the sensor type (NPN/PNP, NO/NC) correct for the input module? |
| PLC | Does the input bit change online, and is the address correct? |
| Filter | Is the input filter time compatible with the pulse duration? |

### Conclusion

Systematic troubleshooting combines a safe working practice, a clear problem definition, evidence gathering, structured hypothesis testing, root cause correction, and verified, documented results. Strategies such as divide and conquer, follow the signal, change analysis, and trend capture reduce the time to isolate a fault, and the PLC's own diagnostics and online tools provide visibility that is unavailable in hard-wired systems. The discipline of recording the evidence, changing one thing at a time, resisting cognitive bias, and asking why a failure occurred turns individual repairs into lasting reliability gains. Equipment behavior, diagnostic features, and fault codes vary between manufacturers, models, and firmware versions, so always rely on the vendor documentation and the site's safety and change-control procedures for the specific system.

**Related Topics**

- Reading and interpreting PLC fault codes and diagnostic buffers
- Online monitoring, trace, and data logging techniques
- Troubleshooting discrete and analog I/O circuits
- Industrial network troubleshooting (Ethernet, PROFINET, EtherNet/IP, serial)
- Drive and motion fault diagnosis
- Electrical measurement techniques and test equipment safety
- Root cause analysis methods (5 Whys, fishbone, fault tree)
- Preventive and predictive maintenance planning
- Spare parts strategy and critical spares analysis
- Backup, restore, and change management for control systems
- Alarm management and first-out analysis
- Lockout/tagout and electrical safety practices