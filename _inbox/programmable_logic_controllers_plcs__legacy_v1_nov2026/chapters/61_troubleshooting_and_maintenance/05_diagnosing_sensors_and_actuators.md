## Diagnosing Sensors and Actuators


### Overview

Sensors and actuators form the boundary between a PLC program and the physical process. **Sensors** (input devices) convert physical conditions such as position, level, pressure, temperature, flow, and speed into electrical signals. **Actuators** (output devices) convert electrical commands from the PLC into physical action such as motion, flow, heat, or sound. Because they live in harsh environments and have moving parts, wiring, and exposure to heat, vibration, moisture, and contamination, field devices are statistically a common source of machine downtime.

Diagnosing them is a disciplined process of **isolating the fault to one of four zones**: the process or mechanical condition, the field device, the wiring and power between the device and the PLC, or the PLC module and program.

**Key Points**

- A PLC only knows the electrical state at its terminals. A "sensor fault" in software can originate in the sensor, the wiring, the supply, the I/O module, the scaling, or the logic.
- Always compare **what the PLC reports** to **what is physically true** at the device and at the terminal.
- Safety circuits (e-stops, light curtains, safety relays, safety PLC functions) have separate rules. Do not bypass, jumper, or force safety devices to diagnose a fault. Follow the manufacturer's instructions and site safety procedures.
- Wiring, voltage levels, and specifications vary by manufacturer and model. Confirm against the datasheet of the specific device and I/O module.

### Safety and Preparation

1. **Apply LOTO** and verify zero energy for any work that involves touching conductors, replacing devices, or entering machine motion zones. Consider electrical, pneumatic, hydraulic, gravitational, thermal, and stored energy.
2. **Understand the machine state** before going online or measuring. Moving equipment, pressurized lines, and hot surfaces remain hazards even when the PLC is in a stopped or faulted state.
3. **Use a CAT-rated multimeter** with intact leads, and prove it on a known source before and after confirming a circuit is dead.
4. **Notify operations** before disturbing running loops, forcing outputs, or interrupting sensor signals that can trigger process actions.
5. **Document the starting condition**: fault messages, active alarms, forced I/O, and the position of manual selectors. Take photos of wiring before disturbing it.

### Systematic Diagnostic Method

```mermaid
flowchart TD
    A["Symptom reported"] --> B["Gather information: alarms, recent changes, history"]
    B --> C["Observe PLC status online: input or output state"]
    C --> D{"PLC state matches physical reality?"}
    D -- "No, input mismatch" --> E["Measure at module terminal"]
    D -- "No, output mismatch" --> F["Measure at module output terminal and at actuator"]
    D -- "Yes, but process wrong" --> G["Check mechanical, process, or program logic"]
    E --> H{"Signal present at terminal?"}
    H -- "No" --> I["Trace back: wiring, supply, device"]
    H -- "Yes" --> J["Check module channel, common, configuration, scaling"]
    F --> K{"Voltage at actuator?"}
    K -- "No" --> L["Check output module, fuse, wiring, interlocks"]
    K -- "Yes" --> M["Check actuator coil, mechanics, supply medium"]
    I --> N["Repair and verify"]
    J --> N
    L --> N
    M --> N
    G --> N
    N --> O["Restore normal state and document root cause"]
```

#### Step-by-Step

1. **Define the symptom precisely.** "Cylinder does not extend" differs from "cylinder extends slowly" or "extends but the PLC does not see the end-of-travel."
2. **Collect history.** Ask what changed: new parts, maintenance, program edits, weather, washdown, relocated cables, a different shift or product.
3. **Observe online.** Use the programming software's monitoring (power flow, watch tables) to see the logical state of the relevant input, output, interlocks, and timers.
4. **Check module and device indicators.** Compare the I/O module LED, the device's own LED, and the software state.
5. **Measure.** Use a meter at the module terminal, then at the field device terminals, to split the circuit in half.
6. **Apply half-split logic.** Each measurement should eliminate roughly half of the remaining possibilities.
7. **Fix and verify.** Confirm the repair under normal operating conditions, not only on the bench.
8. **Find the root cause.** Replacing a failed device without asking why it failed often leads to a repeat failure.

### Common Fault Zones

| Zone | Examples |
| --- | --- |
| Process or mechanical | Misalignment, wear, contamination, jam, low air pressure, worn target |
| Field device | Failed sensor electronics, burned coil, stuck valve spool, worn contacts |
| Wiring and connectors | Broken conductors, loose terminals, corroded connectors, pinched cables, moisture ingress |
| Power supply | Low or missing 24 VDC, blown fuse, tripped breaker, excessive ripple |
| I/O module | Failed channel, wrong module type, missing field power, blown module fuse |
| Configuration and program | Wrong address, wrong scaling, inverted logic, multiple-writer conflict, forced I/O |

### Diagnosing Discrete Sensors

#### Sensor Types and Typical Failure Modes

| Sensor Type | Operating Principle | Typical Failure Modes |
| --- | --- | --- |
| **Mechanical limit switch** | Physical actuation of contacts | Worn or bent lever, contaminated or pitted contacts, water in the housing, loose mounting |
| **Inductive proximity** | Detects metallic targets via oscillator damping | Target out of sensing range, wrong target material, damaged face, temperature damage, shorted output |
| **Capacitive proximity** | Detects change in capacitance (many materials) | Sensitivity drift due to buildup, moisture, wrong adjustment |
| **Photoelectric (through-beam, retroreflective, diffuse)** | Light emitter and receiver | Dirty lens, misalignment, ambient light, reflective-target degradation, dust |
| **Magnetic reed or Hall (cylinder sensors)** | Detects a magnet on a piston | Weak magnet, wrong position, broken lead, overloaded switching current |
| **Ultrasonic** | Echo time of flight | Foam, temperature gradients, air turbulence, blocked cone |
| **Pressure switch** | Mechanical or electronic pressure threshold | Setpoint drift, clogged port, diaphragm fatigue |
| **Encoder (incremental or absolute)** | Position or speed pulses or codes | Coupling slip, dirty disk, damaged cable, missing power, signal noise |

#### Output Types and Wiring Conventions

Discrete sensors are generally categorized by how their output transistor switches and how many wires they use.

| Type | Description | Notes |
| --- | --- | --- |
| **PNP (sourcing)** | Switches the positive supply to the output | Common in many regions; pairs with sinking PLC inputs |
| **NPN (sinking)** | Switches the output to 0 V | Pairs with sourcing PLC inputs |
| **NO / NC** | Output conducts (or is open) when a target is detected | Wire-break detection is easier with NC (open = fault) |
| **2-wire** | Series connection with the load, leakage current when OFF, voltage drop when ON | Prone to leakage problems with high-impedance inputs |
| **3-wire** | Supply, 0 V, and signal | The most common configuration |
| **4-wire** | Includes complementary outputs (NO and NC) | Useful for diagnostics |

Mismatched sensor output type and PLC input type is a classic commissioning and replacement error. Verify with the datasheets. Behavior and compatibility vary by model.

#### Diagnostic Procedure for a Discrete Input

1. **Observe the target and the sensor.** Is the target present? Does the sensor's LED show a state change?
2. **Compare with the PLC.** Check the input module LED and the software bit while manually triggering the sensor, for example by placing a metal object in front of an inductive sensor, or covering a photoeye.
3. **Measure supply at the sensor.** Verify the sensor's supply voltage with a meter, with the sensor connected and operating.
4. **Measure signal at the module terminal.** With the sensor activated, check for the expected voltage between the input terminal and the proper reference.
5. **Split the circuit.** If voltage is present at the sensor output but absent at the module, the fault lies in the wiring between them.
6. **Inspect the module.** If the correct voltage is at the terminal but the PLC bit stays off, check the module channel, the common, the field power, and any input filter configuration.

**Key Points**

- **Do not trust the sensor LED alone.** The LED indicates the internal switching stage, not that the output transistor can carry the load or that the signal reaches the PLC.
- **Test under load.** A damaged output stage can show a correct voltage with no load connected but collapse when the input is connected.
- **Inspect the target and mounting first.** Many "failed sensors" are caused by moved brackets, changed gaps, or worn targets.

#### Sensing Distance and Margin

Sensors are rated for a nominal sensing distance $S_n$ and a guaranteed operating distance $S_a$. A typical mounting target is to keep the working gap well within $S_a$ to leave margin for vibration and temperature drift. For inductive sensors, the actual switching distance depends on target material (steel versus brass or aluminum) through a reduction factor:

$$S_{r} = S_n \times k_{material}$$

where $k_{material}$ is a manufacturer-specified factor, typically below 1 for non-ferrous materials. For example, if $S_n = 8\ \text{mm}$ and the manufacturer lists $k = 0.4$ for aluminum, then:

$$S_r = 8 \times 0.4 = 3.2\ \text{mm}$$

This is a common reason why a sensor that worked on a steel part fails on an aluminum part. The actual factors are listed in the datasheet and vary by sensor model.

#### Leakage Current Problems (2-Wire Sensors)

Two-wire sensors draw a small residual (off-state) current to power their electronics, and this current flows through the PLC input, possibly holding it ON.

| Symptom | Cause |
| --- | --- |
| Input never turns OFF | Sensor off-state leakage exceeds the input's maximum off-state current |
| Input is ON with the sensor disconnected | Induced voltage on a long, unterminated cable (ghost voltage) |

A **bleeder (shunt) resistor** across the input can divert leakage current. A first-pass sizing approach is to ensure the voltage developed by the leakage across the resistor stays below the input's OFF threshold:

$$R_{bleed} \le \frac{V_{OFF,max}}{I_{leak}}$$

**Example**

A sensor with $I_{leak} = 1.5\ \text{mA}$ is connected to an input whose guaranteed OFF voltage is $5\ \text{V}$:

$$R_{bleed} \le \frac{5}{0.0015} \approx 3.3\ \text{k}\Omega$$

A practical choice would be a lower standard value such as $2.2\ \text{k}\Omega$, subject to checking the power dissipation $P = V^2 / R$ and the effect on the ON-state current. The resistor also reduces the voltage available when the sensor turns ON, so confirm that the input's ON threshold is still met. Use the device and module datasheets, because the correct values depend on the specific parts.

#### Discrete Sensor Troubleshooting Table

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Input never turns ON | No sensor power, target out of range, damaged sensor, open wire, wrong sensor type | Sensor LED, supply voltage, gap, signal at terminal |
| Input stuck ON | Shorted output, wire shorted to supply, leakage current, forced input, wrong NO/NC | Disconnect sensor and measure; check forces and logic |
| Intermittent signal | Loose terminal, damaged cable, vibration, borderline sensing distance, EMI | Wiggle test, min/max capture, inspect connectors |
| Chatter or bounce | Target at the switching edge, mechanical vibration, noisy supply | Adjust gap, add filtering or debounce, check supply ripple |
| Works on bench, fails in machine | Voltage drop, environmental effects, different target material, EMI | Measure under load, test with the actual target |
| LED on, PLC off | Wrong polarity type (PNP vs. NPN), broken signal wire, disabled channel | Compare the datasheets, measure at the terminal |
| PLC on, LED off | Foreign voltage, ghost voltage, wiring crossover | Disconnect and measure, trace the wiring |

### Diagnosing Analog Sensors

#### Common Analog Signal Types

| Signal | Description |
| --- | --- |
| **4-20 mA** | Current loop with live zero, widely used for long runs |
| **0-10 V / 1-5 V** | Voltage signals, more sensitive to wire resistance and noise |
| **Thermocouple (mV)** | Low-level voltage dependent on a junction temperature difference |
| **RTD (resistance)** | Resistance proportional to temperature |
| **Digital communication** (IO-Link, HART, fieldbus) | Process values and diagnostics carried digitally |

#### Scaling Verification

The conversion from a 4-20 mA signal to engineering units is linear:

$$PV = PV_{min} + \frac{I - 4}{16} \times (PV_{max} - PV_{min})$$

If the PLC reads incorrectly while the measured current is correct, suspect the scaling parameters or the module's raw-to-engineering conversion. In the PLC, scaling from a raw count is commonly:

$$PV = PV_{min} + \frac{(N - N_{min})}{(N_{max} - N_{min})} \times (PV_{max} - PV_{min})$$

where $N$ is the raw input count and $N_{min}$, $N_{max}$ are the module's counts at 0% and 100% of the signal range. Count ranges vary by module and configuration.

**Example**

A pressure transmitter ranged 0-250 kPa is measured at $14.4\ \text{mA}$ with a multimeter:

$$PV = 0 + \frac{14.4 - 4}{16} \times 250 = 0.65 \times 250 = 162.5\ \text{kPa}$$

If the PLC displays a value far from $162.5\ \text{kPa}$, the loop current is not the problem, and the module configuration, scaling block, or units conversion should be examined.

#### Diagnostic Procedure for a 4-20 mA Input

1. **Read the PLC raw value and engineering value** online.
2. **Measure loop current** at a convenient point, either in series or by measuring the voltage across a known sense resistor.
3. **Compare** the measured current with the expected value from the process condition.
4. **Branch the diagnosis:**
   - Current agrees with the process but the PLC disagrees: module, configuration, or scaling.
   - Current disagrees with the process: transmitter, impulse line, sensor element, or calibration.
   - No current: open loop, loss of power, blown fuse, or reversed polarity.
5. **Isolate the transmitter** and simulate the signal with a loop calibrator to test the rest of the loop independently.

#### Analog Reading Interpretation

| Measured Loop Current | Interpretation |
| --- | --- |
| 0 mA | Open circuit, no loop power, blown fuse |
| Below 4 mA | Under-range or downscale fault condition (NAMUR NE43 convention often uses about 3.6-3.8 mA; verify the device configuration) |
| 4-20 mA | Normal operating range |
| Above 20 mA | Over-range or upscale fault condition (NAMUR NE43 convention often uses about 20.5-23 mA; verify the device configuration) |

#### Analog Sensor Failure Modes

| Symptom | Possible Causes |
| --- | --- |
| Reading stuck at one value | Failed sensor, transmitter in fixed-output or test mode, plugged process connection, frozen signal in program |
| Reading drifts slowly | Sensor aging, temperature effects, contaminated element, zero or span shift |
| Reading noisy | EMI, poor shielding, ground loops, loose terminal, process turbulence |
| Reading offset by a constant amount | Zero shift, incorrect scaling, wiring leakage to ground |
| Flattens near top of range | Loop supply too low (insufficient compliance), saturating input, range clipping |
| Disagrees with a local gauge | Calibration error, impulse line fault, installation effect, different measurement point |

#### Loop Compliance Check

A loop-powered transmitter requires adequate terminal voltage at the maximum loop current:

$$V_{supply} \ge V_{tx,min} + I_{max}\left(R_{receiver} + R_{wire} + R_{other}\right)$$

**Example**

A 24 V supply, a transmitter with $V_{tx,min} = 10.5\ \text{V}$, a $250\ \Omega$ receiver, and $40\ \Omega$ of wire at $I_{max} = 22\ \text{mA}$:

$$V_{required} = 10.5 + 0.022 \times (250 + 40) = 10.5 + 6.38 = 16.88\ \text{V}$$

The 24 V supply provides margin. Verify actual voltage at the supply terminals under load, because the nominal rating alone is not proof.

#### Temperature Sensors

**Thermocouples**

| Fault | Typical Evidence |
| --- | --- |
| Open circuit | Reading goes to a high or low limit (depends on module burnout setting), infinite resistance |
| Wrong type configured | Consistently wrong temperature, scaled incorrectly |
| Wrong extension wire or polarity | Reading moves in the wrong direction or is offset |
| Ground loop or grounded junction interference | Noisy or offset readings |
| Degradation at high temperature | Drift, reduced accuracy |

Checks: confirm the configured thermocouple type matches the actual one, verify polarity and extension wire, measure loop resistance with the circuit de-energized, and compare the PLC reading with a reference thermometer or calibrator simulation.

**RTDs**

For a Pt100 (alpha = 0.00385), the nominal resistance is $100\ \Omega$ at $0\ ^\circ\text{C}$, and a quick approximation near that region is:

$$R_T \approx R_0(1 + \alpha T)$$

This approximation is rough; use the IEC 60751 table or the Callendar-Van Dusen equation for accurate verification.

| Fault | Typical Evidence |
| --- | --- |
| Open element or lead | Overrange reading, infinite resistance |
| Shorted element | Very low resistance, underrange reading |
| Lead resistance error (2-wire) | Constant positive temperature offset |
| 3-wire lead imbalance | Offset, drift |
| Moisture ingress | Unstable or low insulation resistance |

For a 3-wire RTD, measure between the three terminals; two leads should show matching low resistance to the third lead pair by design, and a significant mismatch suggests a faulty lead or connection.

#### Digital Smart Sensors (IO-Link, HART, Fieldbus Devices)

Many modern sensors expose **diagnostic data** in addition to the process value. Depending on the protocol and device, this can include:

- Device status and error codes
- Signal strength or "stability" margin (for example, a photoelectric sensor warning of contamination)
- Internal temperature and operating hours
- Short-circuit or wire-break detection
- Parameter mismatch after device replacement

**Key Points**

- Use the PLC or master diagnostics: IO-Link port status, HART status bytes, or fieldbus device status.
- A device replaced in the field may need **parameter download** from the master or a configuration tool. Support depends on the protocol, master, and device [model-dependent].
- Communication LEDs and cabling (connector pinout, cable length, shielding) are common sources of faults.

### Diagnosing Actuators

#### Actuator Types and Typical Failure Modes

| Actuator | Function | Typical Failure Modes |
| --- | --- | --- |
| **Relay or contactor** | Switches loads (motors, heaters) | Welded or pitted contacts, coil failure, mechanical wear, chatter from low coil voltage |
| **Solenoid valve** | Controls fluid or air flow | Burned coil, sticking spool, contamination, low supply pressure, overvoltage spikes |
| **Pneumatic cylinder** | Linear motion from compressed air | Worn seals, low pressure, restricted flow, misadjusted flow control, side loading |
| **Hydraulic cylinder or valve** | High-force motion | Contaminated oil, pressure loss, leaking seals, valve spool issues |
| **Electric motor (across the line)** | Rotational power | Overload trips, winding faults, bearing wear, phase loss |
| **Motor with VFD or soft starter** | Controlled speed or start | Drive faults, parameter errors, overheating, motor cable problems |
| **Servo or stepper** | Precise motion | Encoder fault, tuning error, overload, regeneration or bus voltage faults |
| **Control valve with positioner** | Modulates flow | Stiction, air supply problems, calibration error, failed I/P converter |
| **Heater element** | Heat | Open element, SSR failure, thermal cutout |
| **Indicator or horn** | Signaling | Burned-out lamp, wiring fault |

#### Output Module Types

| Type | Characteristics | Diagnostic Considerations |
| --- | --- | --- |
| **Relay output** | Mechanical contact, AC or DC loads, isolated | Contact wear, arcing with inductive loads, slow response, limited switching cycles |
| **Transistor output (sourcing or sinking)** | Solid state, fast, DC | Current limits, leakage in the OFF state, short-circuit protection can trip |
| **Triac or AC solid state** | AC loads, solid state | Leakage current, minimum load requirement, surge limits |
| **Analog output (4-20 mA, 0-10 V)** | Modulating control | Load resistance limits, wiring faults, scaling |

Always compare actual load current and inrush against the module's per-point and per-group ratings. Overloading a point is a very common cause of repeat failures.

#### Diagnostic Procedure for a Discrete Output

1. **Check the command.** In online monitoring, confirm the logic is commanding the output ON and that no interlock or permissive is blocking it.
2. **Check the module output LED.** If the LED is off, the problem is in the program or the controller. If the LED is on, continue to the hardware.
3. **Measure at the module output terminal** against the correct return or common. The expected voltage depends on module type and wiring. Always measure with the load connected, because OFF-state leakage and an open load can produce misleading readings.
4. **Measure at the actuator terminals.**
5. **Compare the two measurements.** A drop between the module and the actuator points to wiring, connectors, or a fuse. Equal voltage at both locations means the electrical command is reaching the device.
6. **Test the actuator itself.** If the voltage is good, check coil resistance (de-energized), mechanical operation, and the supply medium (air, oil, power).
7. **Check protective devices.** Output fuses, overload relays, circuit breakers, and thermal protection.

| Observation | Likely Direction |
| --- | --- |
| Module LED off while logic says ON | Logic, forced state, mode, or output disable (check program and force status) |
| LED on, no voltage at the terminal | Failed output driver, blown module fuse, missing field power |
| LED on, voltage at the terminal, low voltage at the actuator | High resistance in wiring or terminals, voltage drop |
| Voltage at the actuator, actuator not operating | Failed coil, mechanical failure, missing air or oil supply |
| Actuator energized with the output off | Leakage, stuck driver, bypassed contact, foreign voltage |
| Actuator works intermittently | Loose connection, thermal failure, contamination, marginal voltage |

#### Coil Checks

1. De-energize and verify zero energy.
2. Measure the coil resistance and compare with the datasheet. **Open** indicates a failed coil. **Much lower than specified** suggests shorted turns.
3. Check insulation to ground using the appropriate instrument and procedure.
4. Measure the coil voltage under load. A coil that receives significantly less than its rated voltage can chatter, run hot, or fail to pull in.

The steady-state coil current for a DC coil is:

$$I = \frac{V}{R}$$

**Example**

A 24 VDC solenoid coil measures $48\ \Omega$:

$$I = \frac{24}{48} = 0.5\ \text{A}$$

If the module's per-point rating is $0.5\ \text{A}$ with no margin, this is a poor match (inrush and temperature can exceed the rating), so an interposing relay is a safer design choice [design judgement; verify against the module datasheet].

#### Suppression of Inductive Loads

Coils store energy and produce voltage spikes when de-energized. Without suppression, spikes damage output drivers and contacts and generate noise.

| Load | Suppression Method |
| --- | --- |
| DC coil | Flyback (freewheeling) diode across the coil, cathode to the positive side |
| DC coil requiring faster dropout | Diode plus Zener, or a varistor [trade-offs apply] |
| AC coil | RC snubber or MOV (varistor) across the coil |

Test a flyback diode with the meter's diode function: it should conduct in one direction and block in the other. Remember that a flyback diode slows the release time of a solenoid or relay, and that polarity must match.

#### Pneumatic Actuator Diagnosis

Pneumatic cylinders are a frequent source of "sensor and actuator" faults because electrical and mechanical issues intermix.

```mermaid
flowchart TD
    A["Cylinder does not extend"] --> B{"Valve coil energized?"}
    B -- "No" --> C["Check PLC output, wiring, fuse, interlocks"]
    B -- "Yes" --> D{"Valve shifts? (audible click, manual override works?)"}
    D -- "No" --> E["Check coil, valve contamination, pilot pressure"]
    D -- "Yes" --> F{"Air pressure at valve inlet adequate?"}
    F -- "No" --> G["Check supply, regulator, filter, leaks"]
    F -- "Yes" --> H{"Flow to cylinder port?"}
    H -- "No" --> I["Check tubing, fittings, flow controls, silencers"]
    H -- "Yes" --> J["Check mechanical load, seals, binding, side load"]
```

**Practical checks**

- **Manual override:** Many valves have a manual override that lets you shift the valve without electrical power. If the cylinder moves on override but not on command, the problem is electrical. If it does not move on override, the problem is pneumatic or mechanical. Use only when it is safe to move the machine.
- **Flow controls and silencers:** Clogged silencers (exhaust mufflers) and misadjusted flow controls are common causes of slow motion.
- **Position sensors on cylinders:** Magnetic sensors can fail or move. A cylinder may be in position but unseen by the PLC.
- **Cycle time monitoring:** Increases in extend or retract time are an early indicator of wear, leakage, or restriction.

#### Motor and Drive Diagnosis

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Motor does not start | No control voltage, tripped overload, open contactor coil, drive fault, interlock not satisfied | Control circuit voltage, overload state, drive display, PLC command and permissives |
| Contactor chatters | Low coil voltage, loose connections, poor power supply, dirty armature | Coil voltage under load, supply sag, mechanical condition |
| Motor trips on overload | Mechanical jam, overload, phase imbalance, incorrect overload setting | Current measurement, mechanical rotation, supply balance |
| Drive faults | Overcurrent, overvoltage, undervoltage, overtemperature, ground fault, communication loss | Drive fault code and manual, parameters, cooling, motor cable |
| Motor runs but at wrong speed | Incorrect reference, scaling, parameters, mechanical slip | Analog reference measurement, drive parameters |
| Motor hot | Overload, poor ventilation, VFD carrier heating, bearing wear | Current, airflow, temperature measurement |

**Key Points**

- Many drives report detailed **fault codes and fault history**. Record these before resetting.
- A drive's digital command (run/stop) and analog or network speed reference are separate signals to verify independently.
- Drive and motor high-voltage work requires qualified personnel, proper PPE, and discharge-time compliance. Capacitors in drives can hold dangerous energy after power is removed. Follow the manufacturer's wait time and verification instructions.

#### Analog Output and Valve Positioner Diagnosis

1. Command a known value (for example, 0%, 50%, and 100%) from the PLC in a safe, manual mode.
2. Measure the actual loop current: $I_{out} = 4 + 16 \times \frac{\%\ \text{command}}{100}$.
3. If the current is correct but the valve does not move correctly, examine the positioner, air supply, tubing, and mechanical linkages.
4. If the current is wrong, check the output module configuration, load resistance, wiring, and compliance voltage.
5. Compare **commanded position**, **feedback position**, and **actual stem position**. Disagreement suggests stiction, calibration error, or feedback failure.

A **proof-of-action** check works well for actuators: after commanding an action, the program expects confirmation (a feedback sensor, motor auxiliary contact, or flow switch) within a time limit. A fault that triggers when feedback does not arrive in time pinpoints the failing device or mechanism.

### Using PLC Diagnostics to Support Field Diagnosis

| PLC Tool | Use |
| --- | --- |
| **Online monitoring** | Observe input and output states and logic power flow in real time |
| **Watch tables** | Group related signals (device, feedback, permissive, alarm) in one view |
| **Force tables** | Last-resort technique to separate field problems from logic; use with caution and document |
| **Module and diagnostic buffer** | Wire-break, short-circuit, overload, and missing-supply messages from diagnostic-capable modules |
| **Trends and traces** | Capture intermittent behavior and analog drift |
| **Cross reference** | Find every use of an input or output tag, including multiple writers |

**Forcing guidance:**

- A forced output can start real equipment. Confirm machine and personnel safety first.
- A forced input hides the real sensor state. Document and remove every force.
- Forcing does not substitute for fixing the fault.

Diagnostic capabilities and terminology depend on the platform and module series.

### Timing-Based Diagnostics

Many field faults appear first as timing changes. Capturing actual action times and comparing them to a known-good baseline supports **predictive maintenance**.

$$\Delta t = t_{feedback} - t_{command}$$

A PLC can measure $\Delta t$ for each actuator (for example, command-to-end-of-travel for a cylinder), compare it to a baseline, and alarm when it drifts.

**Example**

```pascal
// Structured Text: measure cylinder extend time and flag degradation
// Assumes: Extend_Cmd (BOOL), Extend_PE (BOOL, end-of-travel sensor),
//          Timer_Extend (TON), baseline stored in Baseline_Ext_ms (TIME)

Timer_Extend(IN := Extend_Cmd AND NOT Extend_PE, PT := T#10s);

IF Extend_Cmd AND Extend_PE AND NOT Prev_PE THEN
    Last_Ext_ms := Timer_Extend.ET;          // time taken to reach the sensor
    IF Last_Ext_ms > Baseline_Ext_ms * 1.3 THEN   // 30% slower than baseline
        Warn_Slow_Extend := TRUE;
    END_IF;
END_IF;

// Hard fault if feedback never arrives
Fault_Extend_Timeout := Timer_Extend.Q;
Prev_PE := Extend_PE;
```

**Output**

| Event | Result |
| --- | --- |
| Extend completes within baseline | No warning |
| Extend takes more than 130% of baseline | `Warn_Slow_Extend` set (early indication of wear or restriction) |
| No end-of-travel within 10 s | `Fault_Extend_Timeout` set (hard fault) |

The 30% threshold and 10 s timeout are example values; set them from observed machine behavior. Syntax details vary between IEC 61131-3 implementations.

### Environmental and Installation Factors

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Moisture and washdown | Corroded connectors, insulation failure | Correct IP rating, sealed connectors, drip loops |
| Temperature | Sensor drift, coil heating, reduced component life | Respect ratings, ventilation, heat shielding |
| Vibration | Loose terminals, fatigue of cables and solder joints | Strain relief, locking connectors, anti-vibration mounts |
| Electrical noise (EMI) | Phantom signals, noisy analog readings | Shielded twisted-pair cables, separation of power and signal wiring, proper grounding |
| Dust and contamination | Dirty lenses, sensor buildup, valve sticking | Cleaning schedule, air purge, filters |
| Cable flexing | Broken conductors inside intact insulation | Use flex-rated cable, appropriate bend radius, drag-chain cabling |
| Welding spatter and magnetic fields | Sensor damage, false triggers | Shielding, weld-immune sensors |
| Chemicals and oils | Housing or seal degradation | Compatible materials, protective covers |

Intermittent faults often trace to cables. A **wiggle test** (carefully flexing cables and connectors while monitoring the signal online) can locate broken conductors, but it is only safe when moving parts, energized conductors, and hot surfaces are not hazards.

### Intermittent Fault Strategy

Intermittent faults are among the most time-consuming. A structured approach:

1. **Capture the context.** When does it happen: temperature, product, shift, cycle step, nearby equipment starting?
2. **Increase visibility.** Add a latching fault bit, a timestamped event log, or a first-out indication to the PLC program.
3. **Use triggered trace or data logging.** Capture values before and after the event. Capturing fast transients may require controller-resident trace rather than software polling, because polling has limited, non-deterministic timing.
4. **Use a meter's Min/Max function** or a power quality logger for supply dips.
5. **Isolate by substitution.** Swap a suspect sensor, cable, or module channel with a known good one, changing one variable at a time.
6. **Inspect connections.** Re-terminate, check torque, check for corrosion and strain.

For a pulse to be reliably seen by the PLC, its width $t_p$ must be longer than the scan time plus the input filter time:

$$t_p > T_{scan} + t_{filter}$$

If a sensor generates pulses shorter than this, use a high-speed input, an interrupt input, or a hardware counter. Capabilities depend on the controller.

### Replacement and Commissioning Checks

After replacing a sensor or actuator:

| Check | Purpose |
| --- | --- |
| Part number, output type, voltage rating | Avoid PNP/NPN mismatch or wrong voltage |
| Wiring and polarity | Prevent damage and incorrect signals |
| Mounting position, gap, alignment | Reliable switching distance and margin |
| Parameters or settings | Restore configuration (sensitivity, range, outputs) |
| Function test against the PLC | Confirm the PLC sees the expected state changes |
| Full-cycle test | Verify behavior under actual operating conditions |
| Record the change | Update documentation, spare parts, and maintenance history |
| Remove temporary jumpers, forces, and test equipment | Return to a controlled condition |

### Preventive and Predictive Maintenance

| Practice | Benefit |
| --- | --- |
| Regular cleaning of photoeyes, lenses, and reflectors | Prevents nuisance faults |
| Periodic inspection of cables, glands, and connectors | Catches damage before failure |
| Terminal torque checks | Prevents loose connections |
| Verify air quality (filtration, drainage, lubrication per component requirements) | Extends valve and cylinder life |
| Periodic calibration of critical analog instruments | Maintains accuracy and traceability |
| Stock critical spares | Reduces downtime |
| Trend cycle times, motor currents, and loop values | Early degradation detection |
| Use diagnostic data from smart devices | Shift from reactive to predictive maintenance |
| Keep wiring diagrams and I/O lists current | Faster troubleshooting |

### Quick Reference: Symptom to Probable Cause

| Symptom | First Check | Probable Causes |
| --- | --- | --- |
| Input not seen by the PLC | Voltage at the module terminal during activation | Wiring, supply, wrong sensor type, failed channel |
| Input always ON | Disconnect and measure | Short, leakage, forced bit, inverted logic |
| Output LED on, device idle | Voltage at the device | Open wire, blown fuse, failed coil, missing medium |
| Output energized when it should be off | Output terminal voltage with the load disconnected | Leakage, stuck driver, logic or force issue |
| Analog reading at zero | Loop current | Open loop, no loop power, wrong range or configuration |
| Analog reading noisy | Shield and grounding, loop current with Min/Max | EMI, loose connection, ground loop |
| Actuator slow | Supply pressure or voltage, flow controls | Worn seals, restriction, low supply, low voltage |
| Actuator works manually but not automatically | Output voltage and logic | Interlock, wiring, output channel |
| Random machine stops | Supply voltage Min/Max, device event logs | Voltage dips, intermittent connection, thermal trips |
| Repeated component failure | Root cause: load, suppression, environment | Overload, missing flyback diode, contamination, overheating |

### Best Practices

1. **Start with the simplest causes:** power, fuses, connections, mechanical alignment, and clean sensing surfaces.
2. **Split the circuit** with measurements instead of swapping parts at random.
3. **Compare three views** of every signal: the software state, the terminal measurement, and the physical condition.
4. **Use proper instruments:** multimeter, loop calibrator, clamp meter, and oscilloscope for fast or noisy signals.
5. **Change one variable at a time**, and record each change.
6. **Do not defeat safety devices.** If a safety input or output appears faulty, follow the safety-system maintenance procedure.
7. **Find the root cause,** not only the failed part, and update documentation.
8. **Build diagnostics into the program:** timeouts, proof-of-action checks, wire-break detection, first-out alarms, and cycle-time monitoring.
9. **Respect device ratings:** voltage, current, inrush, and temperature.
10. **Keep a troubleshooting log** to identify patterns across shifts and over time.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Replacing parts without measuring | Wasted time, repeated downtime | Measure first and split the circuit |
| Trusting the sensor LED alone | Misdiagnosis | Verify the signal at the PLC terminal |
| PNP/NPN or NO/NC mismatch after replacement | No signal or inverted logic | Verify datasheets and compare with the original |
| Forgetting forces | Hidden faults and unexpected motion later | Track and remove all forces |
| Ignoring OFF-state leakage | Inputs stuck ON, outputs "glowing" | Check leakage specs, use bleeder resistors where appropriate |
| Overloading output points | Repeated module failures | Use interposing relays, respect ratings |
| No suppression on inductive loads | Noise, damaged contacts, failed drivers | Install diodes, RC snubbers, or MOVs |
| Poor cable practice | Intermittent faults, noise | Shielding, separation, strain relief |
| Bypassing safety interlocks to "test quickly" | Serious injury risk | Follow safety procedures; never defeat safeguards |
| Resetting drive faults without recording them | Lost diagnostic information | Record fault codes and history before reset |

**Key Points**

- Fault isolation is a process of narrowing from the PLC to the field: command, module, wiring, device, and process.
- Specifications, diagnostic features, and wiring practices differ by manufacturer and model; verify using the official documentation for the equipment in use.
- This reference is general guidance and does not replace site procedures, manufacturer instructions, or applicable electrical and machine safety codes.

### Next Steps and Practice

1. Build a test panel with a PNP proximity sensor, an NPN sensor, and a 2-wire sensor, and observe how each behaves with different PLC input types.
2. Measure OFF-state leakage on a 2-wire sensor and calculate a bleeder resistor.
3. Use a loop calibrator to simulate a 4-20 mA transmitter and verify PLC scaling at 0%, 25%, 50%, 75%, and 100%.
4. Write a PLC routine that measures actuator travel time and raises a warning when it drifts beyond a baseline.
5. Practice the half-split method on a deliberately faulted training rig (disconnected terminal, wrong sensor type, blown output fuse).
6. Use manual override and online monitoring together to separate electrical faults from pneumatic faults on a valve and cylinder.
7. Create a standing watch table for a machine station that groups each actuator's command, feedback, and fault bits.

**Related Topics**

- Online Monitoring and Cross Reference Tools
- Using Multimeters and Loop Calibrators
- Discrete I/O Wiring: Sinking and Sourcing
- Analog I/O Scaling and Engineering Units
- IO-Link and Smart Sensor Diagnostics
- Pneumatic and Hydraulic Actuator Fundamentals
- Variable Frequency Drive Troubleshooting
- Servo and Motion Axis Diagnostics
- Grounding, Shielding, and Noise Mitigation
- Inductive Load Suppression
- Predictive Maintenance with PLC Data
- Lockout/Tagout and Machine Safety
- Intermittent Fault Troubleshooting Techniques