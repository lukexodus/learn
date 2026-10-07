## VFD Parameter Configuration


Variable frequency drive (VFD) parameter configuration is the process of programming a drive's internal settings so that it matches the connected motor, the mechanical load, the control interface (hardwired I/O or fieldbus), and the plant's safety and protection requirements. A VFD is a microprocessor-based power converter that rectifies fixed-frequency AC to a DC bus and synthesizes variable-frequency, variable-voltage AC using a pulse width modulated (PWM) inverter. Its behavior is defined almost entirely by parameters, so correct configuration determines performance, efficiency, safety, and equipment life.

Parameter names, numbers, groups, and default values differ across manufacturers (Allen-Bradley PowerFlex, Siemens SINAMICS, ABB ACS, Danfoss VLT, Yaskawa, Schneider Altivar, Mitsubishi FR, and others). The concepts below are vendor-neutral. Always confirm exact parameter numbers and behavior in the specific drive's manual, since behavior can vary by model and firmware version.

### Configuration Workflow Overview

```mermaid
flowchart TD
    A[Gather data: motor nameplate, load type, process requirements] --> B[Verify wiring, grounding, and safety circuits]
    B --> C[Restore or confirm factory defaults]
    C --> D[Enter motor nameplate parameters]
    D --> E[Select control mode: V/Hz, sensorless vector, closed-loop vector]
    E --> F[Run autotune: static or rotating]
    F --> G[Set limits, ramps, and protection]
    G --> H[Configure command and reference sources: terminals or fieldbus]
    H --> I[Configure I/O and communication mapping]
    I --> J[Bump test: direction, encoder polarity, and speed feedback check]
    J --> K[Loaded test and fine tuning]
    K --> L[Document, back up parameters, and lock access]
```

**Key Points**

- Configure in a structured order: motor data first, then control mode, then tuning, then I/O and communications.
- Never skip verification of wiring and safety circuits before the first power-up or run command.
- Record every changed parameter for commissioning documentation and future replacement.

### Pre-Configuration Preparation

#### Information to Collect

| Item | Why it matters |
| --- | --- |
| Motor nameplate (voltage, FLA, frequency, RPM, kW/HP, poles, power factor, service factor, insulation class) | Drive motor model and thermal protection depend on it |
| Motor type (induction, permanent magnet, synchronous reluctance) | Determines control algorithm and parameter set |
| Load type (variable torque, constant torque, constant power) | Determines V/Hz shape, overload rating, and ramps |
| Load inertia and gear ratio | Ramp times, braking, and tuning |
| Speed range and accuracy required | Selects control mode and feedback |
| Supply voltage, frequency, and phase | Drive voltage class and undervoltage limits |
| Cable length and type | Carrier frequency, output filters, and reflected-wave concerns |
| Control architecture (PLC, fieldbus, terminals) | I/O and communication setup |
| Safety requirements (STO, E-stop category) | Safety-function parameters and wiring |
| Environment (ambient temperature, altitude, enclosure) | Derating and carrier frequency |

#### Physical Checks Before Programming

- Confirm the drive's rated output current exceeds the motor's full-load current at the required duty.
- Verify motor lead connections (star or delta) match the nameplate voltage for the drive's output voltage.
- Confirm input and output wiring, shield terminations, and grounding.
- Verify safe torque off (STO) or enable circuits are wired and functional.
- If the drive was used previously, reset to factory defaults so residual settings do not interfere. Note that a factory reset erases all custom settings, so back up first.

### Parameter Structure and Access

#### Parameter Groups

Drives organize parameters into groups. Typical groups include:

- **Monitoring / display:** Read-only values (output frequency, current, DC bus voltage, torque, temperature)
- **Basic / quick start:** The minimum set for a first run
- **Motor data:** Nameplate and motor model parameters
- **Control mode / tuning:** V/Hz curve, vector gains, autotune
- **Speed reference and ramps:** Limits, accel/decel, preset speeds, jog
- **Start/stop and braking:** Stop modes, DC braking, brake chopper
- **Digital I/O and analog I/O:** Terminal functions and scaling
- **Communications:** Protocol, address, baud rate, control/reference mapping
- **Protection and faults:** Overload, current limit, thresholds, fault behavior
- **Application functions:** PID, sleep mode, skip frequencies, flying start, auto restart

#### Access Levels

Many drives expose only basic parameters until an advanced (expert) access level is enabled, and some support a password or lock to prevent unauthorized changes. Some parameters are read-only while the drive is running and can only be changed when stopped.

#### Configuration Interfaces

- **Keypad / integrated display:** Suited to a small number of changes.
- **PC software tools:** Vendor commissioning software connected via USB, serial, or Ethernet, allowing bulk edits, upload/download, trend capture, and comparison.
- **Smartphone or Bluetooth tools:** Available on some drives.
- **Fieldbus parameter access:** Acyclic services (for example Modbus register writes, CIP Generic Messaging, PROFIdrive parameter channel) allow the PLC to read and write parameters.
- **Memory modules / parameter cloning devices:** Copy a full parameter set between identical drives.

### Motor Nameplate Parameters

Entering accurate nameplate data is the foundation for every control mode.

| Parameter | Description | Notes |
| --- | --- | --- |
| Motor rated voltage | Nameplate voltage for the wiring configuration used | Must match the star/delta connection |
| Motor rated current (FLA) | Full-load amperes | Basis for overload protection and current-limit scaling |
| Motor rated frequency | Base frequency (commonly 50 or 60 Hz) | Sets the V/Hz corner point |
| Motor rated speed | Nameplate RPM | Used to calculate slip |
| Motor rated power | kW or HP | Used for torque and power calculations |
| Number of poles | Often derived from rated speed and frequency | Required for correct speed display in RPM |
| Power factor / cos φ | Nameplate value | Used by some vector models |
| Service factor | Nameplate value | Affects thermal model in some drives |

The synchronous speed and rated slip used by the drive follow from:

$$N_s = \frac{120 \cdot f}{P}$$



$$s = \frac{N_s - N_r}{N_s}$$

Where $N_s$ is synchronous speed (RPM), $f$ is supply frequency (Hz), $P$ is the number of poles, and $N_r$ is rated rotor speed (RPM).

**Example:** A motor rated 1750 RPM at 60 Hz has $P = 4$ poles, $N_s = \frac{120 \times 60}{4} = 1800$ RPM, and rated slip $s = \frac{1800 - 1750}{1800} \approx 2.8\%$.

**Key Points**

- Enter the nameplate values exactly as printed. Do not enter approximations or values from a different motor.
- If the motor is rewound or nameplate data is unreadable, obtain data from the manufacturer or use conservative estimates and rely on autotune.
- Dual-voltage motors require the nameplate values for the connected voltage.

### Control Mode Selection

The control mode defines how the drive regulates flux and torque.

| Mode | Feedback | Typical use | Configuration effort |
| --- | --- | --- | --- |
| V/Hz (scalar) | None | Fans, pumps, multi-motor loads, general conveyors | Low |
| Sensorless vector (open-loop vector) | None | Higher starting torque, better speed regulation | Moderate, autotune required |
| Closed-loop vector | Encoder or resolver | Hoists, winders, precise speed or torque | High, encoder setup and tuning |
| Permanent magnet motor control | None or encoder | PM/synchronous reluctance efficiency applications | Requires PM-specific data |
| Direct torque control (DTC) | None or encoder | Vendor-specific fast torque response | Vendor-specific |

#### V/Hz Curve Parameters

- **Base frequency and base voltage:** Corner of the V/Hz curve.
- **Curve shape:** Linear (constant torque loads), square-law/quadratic (variable torque centrifugal loads), or custom multi-point.
- **Torque boost:** Extra voltage at low frequency to overcome stator resistance drop. Excessive boost causes overcurrent, motor overheating, and noise at low speed.
- **Slip compensation:** Adjusts output frequency with load to reduce speed droop. [Inference] It is often disabled by default and improves regulation at the cost of possible instability if set too aggressively.

The linear V/Hz relationship maintains approximately constant flux:

$$\frac{V}{f} = \text{constant}$$

For a 460 V, 60 Hz motor, the ratio is $\frac{460}{60} \approx 7.67$ V/Hz. At 30 Hz, the drive outputs about 230 V.

For quadratic curves, voltage varies approximately with the square of frequency:

$$V = V_{base} \cdot \left(\frac{f}{f_{base}}\right)^2$$

At half speed, a square-law curve outputs about 25% of base voltage (before any minimum voltage or boost), reducing motor losses for variable torque loads.

### Autotune (Motor Identification)

Autotune measures motor electrical parameters so vector control models are accurate.

#### Typical Measured or Calculated Values

- Stator resistance ($R_s$)
- Leakage inductance ($L_{\sigma}$)
- Magnetizing inductance ($L_m$) and magnetizing current
- Rotor time constant (rotating tune)
- Encoder direction and pulse count verification (closed-loop)

#### Types of Autotune

| Type | Motor shaft | What it provides |
| --- | --- | --- |
| Static (standstill) tune | Stationary, may hold small current | Resistance and leakage values; suitable when the motor is coupled to a load that cannot rotate |
| Rotating tune | Motor spins, ideally uncoupled | More accurate magnetizing and flux data |
| Inertia tune | Accelerates the load | Measures system inertia for speed-loop tuning |

#### Autotune Procedure (Generic)

1. Enter all nameplate data.
2. Set the control mode to vector.
3. Ensure the motor is safe to run and, for rotating tune, preferably decoupled from the load.
4. Select the tune type and issue the tune command (often by a run command with a tune-enable parameter set).
5. Wait for completion. The drive typically reports success or a tune fault.
6. Review the identified values for reasonableness and save them.

**Key Points**

- Rotating autotune of a load that must not move (such as a suspended hoist load) is hazardous. Use static tune or decouple the load.
- Autotune failures often result from incorrect nameplate data, a mismatched drive size, long cables, or motor leads not connected correctly.
- Repeat autotune if the motor or cable changes.

### Frequency Limits and Reference Configuration

| Parameter | Function | Considerations |
| --- | --- | --- |
| Minimum frequency | Lowest allowed output | Consider motor cooling at low speed and process minimum flow |
| Maximum frequency | Highest allowed output | Must not exceed motor or mechanical speed limits; above base frequency the motor enters field weakening |
| Skip (jump) frequencies and bandwidth | Avoid mechanical resonance | Program center point and width for each resonance |
| Preset speeds | Fixed speeds selected by digital inputs | Multiple presets are commonly selected with binary combinations |
| Jog speed | Manual inching speed | Often has separate ramp |
| Reference source | Where the speed command comes from | Keypad, analog input, network, or PID output |

#### Analog Reference Scaling

Analog inputs must be configured for signal type (0–10 V, 0–5 V, 4–20 mA, 0–20 mA), input range, offset, gain, filtering, and loss-of-signal behavior.

For a 4–20 mA reference mapped to 0–60 Hz:

$$f = f_{min} + \left(f_{max} - f_{min}\right) \cdot \frac{I - 4}{16}$$

With $f_{min} = 0$ Hz and $f_{max} = 60$ Hz at $I = 12$ mA, $f = 60 \times \frac{8}{16} = 30$ Hz.

**Key Points**

- Set a loss-of-signal action for 4–20 mA references (for example stop, fault, or hold last speed). A broken wire below 4 mA should not cause uncontrolled behavior.
- Hardware jumpers or DIP switches on some drives must match the software input type selection.
- Apply an analog input filter if noise causes speed jitter, understanding that filtering adds response delay.

### Acceleration, Deceleration, and Stopping

#### Ramp Parameters

- **Acceleration time:** Time to reach a reference frequency (some drives reference 0 to maximum frequency, others 0 to base frequency; confirm the drive's convention).
- **Deceleration time:** Time to ramp down.
- **S-curve (jerk) settings:** Smooth the start and end of ramps to reduce mechanical shock on belts, gearboxes, and fragile loads.
- **Multiple ramp sets:** Selectable by digital input or by speed range.

The minimum acceleration time is limited by available motor torque and load inertia:

$$t_{acc} \approx \frac{J_{total} \cdot \Delta\omega}{T_{accel}}$$

Where $J_{total}$ is total inertia referred to the motor shaft (kg·m²), $\Delta\omega$ is the speed change (rad/s), and $T_{accel}$ is the average accelerating torque (N·m), equal to motor torque minus load torque.

**Example:** A system with $J_{total} = 0.5$ kg·m² accelerating from 0 to 1800 RPM ($\Delta\omega \approx 188.5$ rad/s) with 20 N·m net accelerating torque needs $t_{acc} \approx \frac{0.5 \times 188.5}{20} \approx 4.7$ s.

#### Stop Modes

| Stop mode | Description | Typical application |
| --- | --- | --- |
| Ramp stop | Decelerates per decel time | General purpose |
| Coast stop | Output disabled, load freewheels | Low-inertia loads, loads that stop quickly by themselves |
| DC injection braking | DC current applied in stator | Stopping to standstill or holding |
| Flux braking | Increases motor flux to burn energy in the motor | Moderate braking without a resistor |
| Dynamic braking | Brake chopper and resistor dissipate regenerative energy | High inertia, frequent stops |

#### Brake Chopper and Resistor Settings

- **Brake chopper enable and threshold:** DC bus voltage level at which the braking transistor turns on.
- **Resistor value, power rating, and duty cycle:** Must match the resistor's specifications to avoid overheating.
- **Overvoltage regulator / decel extension:** If enabled with a braking resistor, it can conflict with the chopper. Disable or coordinate per the manual.

**Key Points**

- An overvoltage fault during deceleration typically indicates the ramp is too short for the inertia, or that braking capability is insufficient.
- An overcurrent fault during acceleration typically indicates a ramp that is too short, excessive torque boost, or a mechanical problem.

### Current Limit, Overload, and Thermal Protection

| Parameter | Purpose |
| --- | --- |
| Current limit (motoring/regenerating) | Caps output current, reducing frequency or torque to stay within limit |
| Motor overload (electronic thermal, I²t) | Emulates a thermal overload relay; set from motor FLA and service factor |
| Overload class or curve | Trip time versus current multiple |
| Motor thermistor or PTC input | Direct temperature-based protection |
| Drive overload rating (normal duty vs. heavy duty) | Sets available overload current and duration |
| Stall prevention | Reduces speed or holds ramp during current surges |
| Undervoltage and overvoltage thresholds | Bus voltage protection levels |
| Input and output phase loss detection | Detects missing phases |
| Ground fault detection | Detects leakage to ground |

#### Thermal Model Consideration for Low-Speed Operation

A standard totally enclosed fan-cooled (TEFC) motor has a shaft-mounted fan that provides less airflow at low speed. Many drives derate the electronic overload at low frequency, or allow selection of a motor type (self-cooled versus forced-ventilated / inverter-duty) that changes the thermal curve.

**Key Points**

- Do not disable electronic overload protection unless the motor has separate protection (such as thermistors wired to a relay or drive input).
- Set overload parameters from the nameplate FLA, not the drive's rated current.

### Carrier (Switching) Frequency

Carrier frequency affects acoustic noise, drive heating, and output waveform quality.

| Higher carrier frequency | Lower carrier frequency |
| --- | --- |
| Quieter motor | More audible whine |
| Smoother current | More current ripple |
| More drive heating and derating | Less derating |
| Greater EMI and reflected-wave stress on long cables | Reduced EMI |

**Key Points**

- Consult the manufacturer's derating curve, which relates output current capability to carrier frequency, ambient temperature, and altitude.
- Some drives include automatic carrier reduction under thermal stress.
- Long motor cables generally favor lower carrier frequencies and output filters.

### Start-Up Behavior

| Parameter | Description |
| --- | --- |
| Flying start (speed search) | Catches a spinning motor without tripping; used for fans that windmill |
| Auto restart / auto reset | Automatic restart attempts after selected faults; number of attempts and delay are configurable |
| Start delay | Hold-off time before starting |
| Pre-magnetization / DC hold | Builds flux before the ramp begins; improves start torque |
| Power-loss ride-through | Uses regenerative energy to keep running during brief power dips |
| Run-permissive / enable input | Hardware enable required to run |

**Key Points**

- Enable auto restart only after a risk assessment. Unexpected restarts can injure personnel and damage equipment.
- Follow local safety standards regarding automatic restart and re-start after power loss.

### Digital and Analog I/O Configuration

#### Digital Inputs

Each terminal can be assigned a function, such as:

- Run forward / run reverse
- Start / stop (2-wire or 3-wire control)
- Fault reset
- Preset speed select
- External fault
- Jog
- Ramp select
- Enable / STO-related (safety inputs are typically hardwired and not reassignable)

**2-wire versus 3-wire control:**

- **2-wire:** A maintained contact runs the drive (closed = run, open = stop). Simple, but drive may auto-start when power returns if the contact is closed.
- **3-wire:** Momentary start and stop pushbuttons with a latching function in the drive. Provides inherent protection against automatic restart on power restoration.

Also configure input logic type: sinking or sourcing (PNP/NPN), which must match the PLC output type.

#### Digital and Relay Outputs

Typical assignments include drive running, drive ready, fault, at speed, frequency above threshold, current above threshold, and brake release (for mechanical brake control).

#### Analog Outputs

Assignable to output frequency, motor current, torque, power, or DC bus voltage, with scaling and signal type (0–10 V, 4–20 mA) for PLC monitoring.

### Communication Configuration

When the PLC controls the drive over a network, both the physical layer and the data mapping must be configured.

#### Common Protocols

Modbus RTU, Modbus TCP, EtherNet/IP, PROFINET, PROFIBUS DP, DeviceNet, CANopen, EtherCAT, and POWERLINK. Availability depends on the drive model and installed communication option card.

#### Typical Configuration Steps

1. Install and identify the communication module, if required.
2. Set node address, IP address, subnet mask, and gateway (Ethernet-based), or address and baud rate (serial-based).
3. Select the control source and reference source (for example, Network instead of Terminals).
4. Configure the cyclic data map (which parameters are exchanged).
5. Set communication loss behavior and timeout.
6. Import the device description file (GSD, GSDML, EDS, or an add-on profile) in the PLC engineering software.
7. Verify the control word, status word, reference, and feedback exchange.

#### Typical Cyclic Data

| Direction | Content |
| --- | --- |
| PLC → Drive | Control word (start, stop, reverse, reset), speed or torque reference |
| Drive → PLC | Status word (ready, running, fault, at speed), actual speed, actual current, fault code |

#### Example: Control Word Bit Layout (Illustrative)

| Bit | Function |
| --- | --- |
| 0 | Run / Stop |
| 1 | Direction (0 = forward, 1 = reverse) |
| 2 | Fault reset |
| 3 | Jog |
| 4 | Ramp select |

*Bit definitions are drive- and profile-specific. Standard profiles such as PROFIdrive or CiA 402 define their own control words.*

#### Communication Loss Behavior

Configure the drive's response if the network connection or PLC heartbeat is lost:

- Stop (coast or ramp)
- Fault
- Hold last speed
- Run at a predefined safe speed

**Key Points**

- Choose the loss response based on process safety, not convenience.
- Match the PLC's fault and idle behavior (for example, PLC in Stop or Program mode) to what the drive does when cyclic data stops.
- Use scaling consistently. Many drives use 16-bit references where 0–16384 (or another value) corresponds to 100% speed; confirm in the manual.

#### Example: Speed Reference Scaling in Structured Text

```iecst
// Scale engineering-unit setpoint (Hz) to a drive network reference
// Assumption: 16384 counts = 100% of maximum frequency (drive-specific)
VAR
    Setpoint_Hz     : REAL;
    Max_Freq_Hz     : REAL := 60.0;
    Ref_Counts      : INT;
END_VAR

// Clamp
IF Setpoint_Hz > Max_Freq_Hz THEN
    Setpoint_Hz := Max_Freq_Hz;
ELSIF Setpoint_Hz < 0.0 THEN
    Setpoint_Hz := 0.0;
END_IF;

Ref_Counts := REAL_TO_INT((Setpoint_Hz / Max_Freq_Hz) * 16384.0);
```

**Output:** A setpoint of 30 Hz yields 8192 counts, corresponding to 50% of the maximum frequency.

### PID and Application Functions

Many drives include a built-in process PID controller, which allows the drive to regulate pressure, flow, level, or temperature without involving the PLC in the fast loop.

| Parameter | Function |
| --- | --- |
| PID enable and source | Activates PID and selects setpoint source |
| Feedback source and scaling | Analog input from transmitter with engineering-unit scaling |
| Proportional gain $K_p$ | Immediate response |
| Integral time $T_i$ | Removes steady-state error |
| Derivative time $T_d$ | Predictive action (often unused in noisy loops) |
| Output limits | Min/max frequency from PID |
| Sleep / wake thresholds | Pump systems: stop at low demand and restart when needed |

The PID output in continuous form:

$$u(t) = K_p \, e(t) + \frac{K_p}{T_i}\int_0^t e(\tau)\,d\tau + K_p T_d \frac{de(t)}{dt}$$

**Key Points**

- Tune conservatively for pumps and fans to avoid hunting.
- Configure feedback loss detection so a failed transmitter does not drive the pump to full speed.
- When the PLC also runs a PID loop, only one controller should drive the reference, otherwise the loops conflict.

### Closed-Loop Feedback (Encoder) Configuration

For closed-loop vector control, configure:

- **Encoder type:** Incremental (quadrature A/B, optionally Z), sin/cos, resolver, or absolute (SSI, EnDat, BiSS, Hiperface, depending on option card).
- **Pulses per revolution (PPR).**
- **Supply voltage and signal type:** Differential (line driver) versus single-ended.
- **Direction/polarity:** Swap channels or invert a direction parameter if feedback sign is reversed.
- **Loss-of-encoder detection.**

The speed computed from an incremental encoder with $N$ pulses per revolution and a count rate of $f_p$ pulses per second (using quadrature x4 decoding) is:

$$n\ [\text{RPM}] = \frac{60 \cdot f_p}{4N}$$

**Example:** A 1024 PPR encoder producing 61,440 counts per second in x4 decoding gives $n = \frac{60 \times 61440}{4 \times 1024} = 900$ RPM.

#### Speed Loop Tuning

- **Speed loop proportional gain and integral time:** Increase gain until oscillation begins, then reduce (approximately 50%). Adjust integral time to remove steady-state error without overshoot.
- **Speed feedback filter:** Reduces noise but adds phase lag.
- **Torque/current loop:** Usually auto-set from the autotune.
- **Inertia value:** Used by some drives for automatic gain scaling.

**Key Points**

- Verify encoder direction with a bump test at low speed before closing the loop. A reversed encoder often causes an immediate overspeed or runaway fault.
- Keep encoder cables shielded and separated from motor power cables.

### Mechanical Brake Control

For hoists and vertical loads, the drive sequences a holding brake using an output relay:

```mermaid
sequenceDiagram
    participant PLC
    participant VFD
    participant Brake
    PLC->>VFD: Run command
    VFD->>VFD: Pre-magnetize motor and build torque
    VFD->>Brake: Brake release output ON after torque threshold reached
    Brake-->>VFD: Brake lifts, load supported by motor
    PLC->>VFD: Stop command
    VFD->>VFD: Ramp to brake-close speed
    VFD->>Brake: Brake release output OFF
    Brake-->>VFD: Brake sets, then torque removed after brake-close delay
```

Configure brake release frequency, brake release torque/current threshold, release delay, close frequency, and close delay. Incorrect settings can cause load rollback or dropped loads. Application-specific safety standards for lifting equipment apply.

### Parameter Backup, Restore, and Documentation

#### Backup Methods

- Upload parameters to the commissioning PC tool and save the file.
- Store parameter sets on a keypad or memory card (if supported).
- Export parameters in the PLC project through drive add-on profiles or device configuration.
- Maintain a written parameter sheet listing changed parameters and their justification.

#### Best Practices

1. **Baseline and compare:** Save the initial state, then compare against the final commissioning set to identify all changes.
2. **Version control:** Name files with drive tag, date, firmware version, and revision.
3. **Firmware compatibility:** Parameter sets can be incompatible across firmware versions. Record firmware and hardware revision.
4. **Automatic replacement support:** Some PLC and drive platforms can automatically download parameters to a replacement drive; verify this behavior and the drive's identity-matching rules.
5. **Access control:** Apply passwords or lock parameters after commissioning.

### Commissioning Checklist

| Step | Check |
| --- | --- |
| 1 | Wiring, grounding, and shielding verified; motor connections match nameplate |
| 2 | STO and E-stop functions tested |
| 3 | Factory defaults restored (if appropriate) |
| 4 | Nameplate data entered and cross-checked |
| 5 | Control mode selected; autotune completed successfully |
| 6 | Motor rotation direction verified at low speed (uncoupled if possible) |
| 7 | Min/max frequency, ramps, and limits set |
| 8 | Protection functions (overload, thermal, phase loss) enabled |
| 9 | Command and reference sources set (terminals vs. network) |
| 10 | Analog scaling, digital I/O, and communications tested end to end |
| 11 | Loss-of-signal and loss-of-communication responses tested |
| 12 | Loaded test performed; current, temperature, and vibration observed |
| 13 | Parameters backed up and documented |
| 14 | Operators trained; parameter access secured |

### Common Configuration Mistakes and Troubleshooting

| Symptom | Likely configuration cause | Corrective action |
| --- | --- | --- |
| Overcurrent trip at start | Excessive torque boost, short accel time, wrong motor data | Reduce boost, lengthen ramp, verify nameplate and autotune |
| Overvoltage trip when stopping | Decel time too short, no braking resistor | Lengthen decel, add dynamic braking, enable decel extension |
| Motor runs backward | Phase order or direction parameter | Swap two motor leads or invert direction parameter (with power isolated) |
| Drive will not start, no fault | Command source set to network but no network command, enable input open, STO open | Check command/reference source, enable and STO circuits |
| Speed reference ignored | Reference source parameter incorrect | Set the correct reference source |
| Speed unstable with encoder | Encoder direction reversed, PPR wrong, poor gains | Verify encoder settings, retune speed loop |
| Motor overheats at low speed | Continuous low-speed operation without extra cooling; boost too high | Add forced ventilation, use inverter-duty motor, reduce boost |
| Nuisance overload trips | Overload setting derived from drive current instead of motor FLA | Reset to motor nameplate FLA |
| Erratic analog speed | Wrong input type, missing shield, ground loop | Match jumper and parameter, improve wiring, add filter |
| Drive faults at communication timeout | Timeout too short or PLC in program mode | Adjust timeout and loss action, align with PLC behavior |
| Audible whine or noise | Low carrier frequency | Increase carrier frequency within derating limits |
| Drive derates or overheats | High carrier frequency, high ambient | Lower carrier frequency, improve cooling |

### Safety Considerations During Configuration

- Follow lockout/tagout procedures and wait for DC bus capacitors to discharge before touching power terminals. Discharge time varies by drive; follow the manufacturer's label.
- Never bypass hardware safety functions such as STO with parameters.
- Ensure the machine is in a safe state before running autotune or bump tests, since the motor may rotate unexpectedly.
- Set conservative limits (low max frequency and slow ramps) for initial trial runs.
- Changes to fault behavior, auto restart, and communication loss actions should be validated through a documented risk assessment.

### Conclusion

VFD parameter configuration is a structured process: collect accurate motor and load data, enter nameplate parameters, select the appropriate control mode, run autotune, set limits and ramps, enable protection, map command and reference sources to the PLC or terminals, verify with staged testing, and document and back up the final parameter set. Most field problems trace back to incorrect nameplate data, mismatched command or reference sources, inappropriate ramp or braking settings, or unverified communication loss behavior. Because parameter numbering, defaults, and features differ between manufacturers and firmware versions, the drive's manual is the authoritative reference for exact settings.

**Related Topics**

- VFD operating principles and PWM fundamentals
- Motor selection and inverter-duty motor considerations
- PLC-to-VFD fieldbus integration (Modbus, EtherNet/IP, PROFINET)
- Analog signal scaling and wiring practices
- Braking resistors and regenerative drives
- Harmonic mitigation and EMC-compliant installation
- Safe Torque Off and drive safety functions
- Vector control tuning and speed-loop optimization
- Servo drive parameter configuration and motion profiles
- VFD fault diagnostics and preventive maintenance