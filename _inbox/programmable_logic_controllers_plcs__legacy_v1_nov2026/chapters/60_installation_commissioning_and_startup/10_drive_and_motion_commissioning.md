## Drive and Motion Commissioning


### Overview and Scope

**Drive and motion commissioning** is the structured process of bringing variable frequency drives (VFDs), servo amplifiers, stepper drives, and the motion axes they control from "installed" to "verified, tuned, safe, and handed over". It covers three layers:

| Layer | What is commissioned | Typical tools |
| --- | --- | --- |
| Power and mechanics | Supply, motor, cabling, brake, gearbox, coupling, feedback device | Multimeter, megohmmeter, phase-rotation meter, torque wrench, dial indicator |
| Drive | Motor data, control mode, ramps, limits, I/O, feedback, safety functions, loop gains | Drive keypad, vendor engineering software (for example Startdrive, Studio 5000, TwinCAT, Drive Composer) |
| PLC and network | Fieldbus telegrams, axis objects, scaling, homing, motion sequences, fault handling | PLC engineering software, trace/scope tools, network analyzer |

**Key Points**

- A drive that "runs" is not commissioned. Commissioning is complete only when the drive and axis behave correctly under normal, abnormal, and fault conditions.
- The order of work matters. Verify the power and mechanical installation first, then the drive parameters (uncoupled), then the loop tuning (coupled), then the PLC integration, and finally the full-system validation.
- Parameters, menu names, and default behaviors differ between vendors, drive families, and firmware versions. Always confirm against the manufacturer's manual for the exact device.

#### Drive Types and Their Commissioning Focus

| Drive type | Motor | Feedback | Main commissioning focus |
| --- | --- | --- | --- |
| General-purpose VFD | AC induction (IM) | None (V/Hz or sensorless vector) | Motor data, motor identification, ramps, current limit, thermal protection, braking |
| Closed-loop vector drive | IM with encoder | Incremental encoder | Encoder polarity and pulse count, speed loop tuning |
| Servo drive | Permanent magnet synchronous (PMSM) | Absolute or incremental encoder, resolver | Feedback, commutation, inertia, loop tuning, homing |
| Stepper drive | Stepper motor | Open loop or encoder | Current setting, microstepping, resonance, stall detection |
| DC drive | Brushed DC | Tachometer or encoder | Armature/field settings, current loop tuning |

### System Architecture

```mermaid
flowchart LR
    ENG[Engineering Workstation] --- SW[Industrial Ethernet Switch]
    PLC[PLC CPU and Motion Task] --- SW
    HMI[HMI] --- SW
    SW --- DRV[Drive or Servo Amplifier]
    SAFE[Safety Relay or Safety PLC] ---|STO channels 1 and 2| DRV
    DRV ---|Power cable| MOT[Motor]
    MOT ---|Feedback cable| DRV
    MOT --- LOAD[Mechanics: Gearbox, Coupling, Load]
```

The PLC supplies setpoints and commands. The drive executes the torque, speed, and sometimes position loops. The safety circuit acts directly on the drive's Safe Torque Off (STO) inputs, independent of the fieldbus.

### Pre-Commissioning Verification

Complete these checks with the system de-energized and locked out unless a step explicitly requires power.

#### Safety and Documentation

- Apply lockout/tagout (LOTO) and verify zero energy, including the DC bus capacitor discharge time stated in the drive manual.
- Collect the electrical drawings, motor datasheets, drive manual, safety concept, I/O list, network addressing plan, and mechanical drawings.
- Confirm that the risk assessment and safety requirements (stop categories, safety functions, required Performance Level or SIL) are available.
- Confirm that qualified personnel are assigned and that an emergency stop is within reach for every first movement.

#### Electrical Checks

| Check | Method and criterion |
| --- | --- |
| Supply voltage and frequency | Compare with the drive nameplate and the allowed tolerance |
| Phase rotation | Confirm with a phase-rotation meter (matters for rectifier-fed regenerative units, fans, and some drives) |
| Protective earth | Verify low-resistance bonding of the drive, motor, and cabinet |
| Cable shielding | 360° shield termination at both ends of motor and feedback cables where specified |
| Cable separation | Power and motor cables routed apart from signal, encoder, and fieldbus cables |
| Motor winding insulation | Megohmmeter test with the motor **disconnected from the drive**. Use the test voltage and minimum resistance specified by the motor manufacturer (500 V DC is commonly used for low-voltage motors) |
| Motor connection | Star or delta wiring matches the supply voltage on the motor nameplate |
| Brake supply | Brake coil voltage, polarity, and supply capacity match the datasheet. Brake supply is separate from logic supply |
| Braking resistor | Resistance and power rating match the drive's requirements. Thermal contact wired if provided |
| Feedback wiring | Connector seated, correct pinout, shield terminated, supply voltage correct for the encoder |
| Long-stored drives | Some manufacturers require capacitor reforming after long storage. Check the manual |
| Cable length | Confirm it is within the drive limit. Long cables may need output reactors or dv/dt filters |

#### Mechanical Checks

- Motor alignment and coupling installation are within tolerance. Fasteners are torqued, and key and keyway are intact.
- The shaft turns freely by hand when uncoupled and the brake is released. Gearbox oil level is correct.
- Limit switches, reference switches, and hard stops are mounted. Travel limits are known.
- Guards are installed. Lifting or vertical loads are mechanically secured before the first run.

### Drive Fundamentals for Commissioning

#### Speed, Slip, and Torque

For an AC induction motor, the synchronous speed is:

$$n_s = \frac{120 f}{p}$$

where $n_s$ is in rpm, $f$ is the supply frequency in Hz, and $p$ is the number of poles. Slip is:

$$s = \frac{n_s - n_r}{n_s}$$

Shaft torque from power and speed:

$$T\,[\text{N·m}] = \frac{9550 \cdot P\,[\text{kW}]}{n\,[\text{rpm}]}$$

**Example**

A 4-pole, 50 Hz, 7.5 kW motor with a rated speed of 1450 rpm:

- $n_s = \frac{120 \cdot 50}{4} = 1500$ rpm
- $s = \frac{1500 - 1450}{1500} = 3.33\%$
- $T = \frac{9550 \cdot 7.5}{1450} \approx 49.4$ N·m
- At 35 Hz the synchronous speed is $\frac{120 \cdot 35}{4} = 1050$ rpm

#### Voltage-to-Frequency Relationship

To keep magnetic flux roughly constant, a drive in V/Hz mode keeps the ratio $V/f$ constant up to the base frequency. For a 400 V / 50 Hz motor the ratio is $\frac{400}{50} = 8$ V/Hz, so at 25 Hz the output is about 200 V. Above base frequency the voltage is capped and flux weakens (field-weakening region), so available torque falls roughly as $1/n$ while power stays approximately constant.

#### DC Bus Voltage

The DC bus of a diode-rectifier drive is approximately:

$$V_{DC} \approx \sqrt{2}\, V_{LL}$$

A 400 V line gives about 566 V, and a 480 V line about 679 V. During deceleration of high-inertia loads, regenerated energy raises the bus voltage. The drive responds with a braking chopper, a regenerative front end, or an overvoltage trip. Trip thresholds are drive-specific.

#### Ramp Time and Braking Energy

The minimum ramp time is limited by the available net accelerating torque:

$$t_{acc} = \frac{J\,\omega}{T_{net}}, \qquad \omega = \frac{2\pi n}{60}$$

**Example**

Total inertia $J = 0.05$ kg·m², final speed 1450 rpm, net accelerating torque $T_{net} = 20$ N·m:

- $\omega = \frac{2\pi \cdot 1450}{60} \approx 151.8$ rad/s
- $t_{acc} = \frac{0.05 \cdot 151.8}{20} \approx 0.38$ s (theoretical minimum, ignoring drive current limits)
- Kinetic energy to dissipate or return on stopping is $E = \tfrac{1}{2} J \omega^2 \approx 576$ J
- If the stop takes 2 s, the average braking power is about $\frac{576}{2} \approx 288$ W, ignoring friction and losses

Use this kind of estimate to check braking resistor sizing, then verify with the drive manufacturer's sizing tool.

#### Analog Reference Scaling

For a 4–20 mA reference mapped linearly to a frequency span:

$$f = \frac{I - 4}{16} \cdot (f_{max} - f_{min}) + f_{min}$$

At 12 mA with a 0–50 Hz span, $f = 25$ Hz. A current below about 3.6 mA indicates a broken wire (the "live zero" principle). Configure the drive's response to signal loss. PLC analog modules report raw counts whose range depends on the module (many Siemens modules use 0–27648 for the nominal range), so check the module documentation.

### Parameter Strategy

Drive parameters should be entered in a deliberate order. Changing control mode or motor data after tuning can invalidate earlier steps.

| Order | Parameter group | Typical content |
| --- | --- | --- |
| 1 | Reset and commissioning mode | Factory reset (when appropriate), enter commissioning/quick-setup mode |
| 2 | Application class and control mode | Constant torque or variable torque, V/Hz, sensorless vector, closed-loop vector, servo mode |
| 3 | Motor nameplate data | Voltage, current, frequency, speed, power, power factor, poles, cooling |
| 4 | Feedback device | Type, resolution, supply voltage, direction, absolute or incremental |
| 5 | Limits | Maximum and minimum speed, current limit, torque limit, overload |
| 6 | Ramps | Acceleration, deceleration, quick-stop, jerk/smoothing |
| 7 | Motor identification or autotune | Standstill or rotating identification |
| 8 | Command and reference sources | Fieldbus, terminals, local keypad |
| 9 | I/O and brake logic | Digital and analog I/O, brake control, relay outputs |
| 10 | Protection and fault handling | Thermal models, communication-loss actions, auto-restart |
| 11 | Save and back up | Write to non-volatile memory, then export the parameter set |

**Example**

Illustrative parameter names for a Siemens SINAMICS G120-class drive. Numbers and availability vary by model and firmware, so confirm in the list manual.

| Purpose | Parameter |
| --- | --- |
| Commissioning filter | p0010 |
| Rated motor voltage | p0304 |
| Rated motor current | p0305 |
| Rated motor power | p0307 |
| Rated power factor | p0308 |
| Rated motor frequency | p0310 |
| Rated motor speed | p0311 |
| Minimum / maximum speed | p1080 / p1082 |
| Ramp-up / ramp-down time | p1120 / p1121 |
| Motor data identification | p1900 |
| Save RAM to ROM | p0971 |

Other families follow similar logic with different names. ABB drives, for example, group motor data under group 99.

### VFD Commissioning Procedure

#### Step 1: Power-Up with Safe Conditions

1. Disconnect or uncouple the load. For fans and pumps, check that free rotation is safe.
2. Disable or hold the run command, then energize the control circuit and then the main supply.
3. Confirm that the drive starts without faults and that the ready state is shown. Confirm the supply voltage reading on the drive display.

#### Step 2: Enter Motor Data

Enter the nameplate values exactly. Pay attention to the following:

- Use the data for the actual wiring (star or delta). A motor rated 230/400 V wired for 400 V uses the 400 V current.
- Enter rated speed, not synchronous speed. Slip compensation and vector control rely on it.
- Match the cooling type. A self-ventilated (TEFC) motor loses cooling at low speed, so continuous low-speed torque must be derated according to the motor manufacturer's curve.
- For motors with PTC or KTY sensors, wire the sensor to the drive's thermistor input and enable the monitoring.

#### Step 3: Choose the Control Mode

| Mode | Use when | Considerations |
| --- | --- | --- |
| Linear V/Hz | Multi-motor drives, simple conveyors, motors with unknown data | Limited low-speed torque, no tight speed regulation |
| Square-law V/Hz | Centrifugal fans and pumps | Reduced voltage at low speed saves energy |
| Sensorless vector | Most single-motor industrial applications | Needs accurate motor identification. Performance near zero speed is limited |
| Closed-loop vector | Hoists, precise speed regulation, full torque at zero speed | Requires an encoder and correct polarity |
| PM or reluctance motor control | PMSM or synchronous reluctance motors | Needs motor-specific data and, for sensorless operation, an appropriate speed range |

#### Step 4: Motor Identification (Autotune)

Most drives offer a standstill identification (stator resistance and leakage inductance) and a rotating identification (magnetizing inductance, saturation, inertia estimation). Observe the following:

- Standstill identification energizes the motor without rotating it, but the shaft can still twitch. Keep people clear.
- Rotating identification normally requires the motor to be uncoupled from the load. Check the manual.
- If identification fails, check the motor wiring, the data entry, and whether a contactor or output filter is installed between the drive and motor.

#### Step 5: Limits and Ramps

- Set minimum and maximum speed to match the mechanical and process limits.
- Set the current or torque limit to protect mechanics and the drive. Start with a conservative value and raise it during load tests.
- Set the acceleration and deceleration times using the calculation shown earlier in this topic, then increase them if the DC bus overvoltage fault appears or the machine shakes. Add S-curve smoothing where mechanical shock matters.
- Define a separate quick-stop ramp for emergency or controlled stops.

#### Step 6: Command Sources and I/O

- Choose the source for start/stop and speed reference: fieldbus, terminals, or keypad.
- Verify that the digital input logic (sourcing or sinking), the analog input type (voltage or current), and the relay output assignments match the wiring.
- During commissioning it is common to keep a local control path. Remove it or lock it out at handover according to the machine's operating concept.

#### Step 7: Direction and Uncoupled Run

1. Issue a low-speed run command (for example 5–10 % of rated speed) and verify the rotation direction.
2. If the direction is wrong, swap two motor phases with the power off, or use the drive's direction-reversal parameter. For encoder-based modes, verify that the encoder direction matches the motor direction.
3. Increase the speed in steps. Listen for abnormal noise, check vibration, and read motor current and temperature.
4. Confirm that the displayed speed matches a handheld tachometer for at least one speed point.

#### Step 8: Coupled Load Tests

- Couple the load, then run at low speed and light load, then at rated speed, then at rated load.
- Record motor current, DC bus voltage, drive temperature, and speed deviation at each point.
- Test start under load and stop under load (including the quick-stop path).
- Tune the speed controller where applicable (see the servo tuning section for the method).

#### Holding Brake Control

For vertical or externally loaded axes, the brake and the drive must be coordinated:

1. Drive enables and builds torque (magnetizes the motor, or establishes holding torque in servo mode).
2. Brake release is commanded after the drive confirms current flow. A brake release delay allows the mechanical brake to open fully.
3. Motion begins after the release time.
4. On stop, the drive decelerates to zero speed, holds, closes the brake, and removes torque only after the brake closing time elapses.

A brake that closes while the drive still commands motion causes wear and shock. A brake that opens before torque is established allows the load to drop. Parameter names for the release and closing delays differ between vendors.

### Fieldbus Integration of Drives

#### Common Drive Communication Profiles

| Profile or protocol | Network | Notes |
| --- | --- | --- |
| PROFIdrive | PROFIBUS, PROFINET | Standard telegrams define the control word, status word, and setpoint/actual value layouts |
| CIP drive profiles and vendor assemblies | EtherNet/IP | Drive object class with speed-control assemblies. Many vendors use native tags through add-on profiles |
| CiA 402 (IEC 61800-7-201 family) | CANopen, EtherCAT (CoE), others | Standard device profile for drives and motion control with defined state machine and operating modes |
| Modbus RTU/TCP | Serial, Ethernet | Register-based. Control word and speed reference registers are vendor-defined |
| SERCOS, SSCNET, CIP Motion | Dedicated motion networks | Cyclic synchronous motion with distributed clocks or time sync |

**Key Points**

- The PLC must send control words and setpoints cyclically. The drive must define what happens when this cyclic data stops (communication-loss action: stop, hold last speed, or fault). Test it.
- The cyclic data update time and the PLC task time must be compatible with the application. For synchronized multi-axis motion, use a network with clock synchronization (for example EtherCAT distributed clocks or PROFINET IRT). Cycle times of 1–4 ms are common for servo axes [Inference: actual achievable cycle times depend on the controller, drive, and axis count].

#### PROFIdrive-Style Control and Status Words

The following describes the commonly used bit meaning of the PROFIdrive control word STW1 and status word ZSW1 for speed-controlled drives. Verify against the specific drive manual.

| STW1 bit | Meaning |
| --- | --- |
| 0 | ON / OFF1 (1 = run, 0 = ramp stop) |
| 1 | OFF2 (1 = no coast stop) |
| 2 | OFF3 (1 = no quick stop) |
| 3 | Enable operation |
| 4 | Enable ramp generator |
| 5 | Continue ramp generator (unfreeze) |
| 6 | Enable setpoint |
| 7 | Acknowledge fault (rising edge) |
| 10 | Control by PLC |

| ZSW1 bit | Meaning |
| --- | --- |
| 0 | Ready to switch on |
| 1 | Ready to operate |
| 2 | Operation enabled |
| 3 | Fault present |
| 4 | OFF2 inactive |
| 5 | OFF3 inactive |
| 6 | Switch-on inhibited |
| 7 | Warning present |
| 8 | Speed within tolerance |
| 9 | Control requested |

Typical value sequence for starting a speed-controlled drive: `16#047E` (stopped, bit 10 set) followed by `16#047F` (run). A fault acknowledge is a rising edge on bit 7 (`16#04FE`). The speed setpoint (NSOLL_A) is a signed 16-bit value normalized so that `16#4000` (16384) corresponds to 100 % of the reference speed parameter in the drive.

#### CiA 402 State Machine

| Command | Control word | Resulting state |
| --- | --- | --- |
| Shutdown | `16#0006` | Ready to switch on |
| Switch on | `16#0007` | Switched on |
| Enable operation | `16#000F` | Operation enabled |
| Disable voltage | `16#0000` | Switch on disabled |
| Quick stop | `16#0002` | Quick stop active |
| Fault reset | `16#0080` (rising edge) | Switch on disabled (if cleared) |

The status word is decoded with a mask because manufacturers may use additional bits:

| Mask | Value | State |
| --- | --- | --- |
| `16#004F` | `16#0000` | Not ready to switch on |
| `16#004F` | `16#0040` | Switch on disabled |
| `16#006F` | `16#0021` | Ready to switch on |
| `16#006F` | `16#0023` | Switched on |
| `16#006F` | `16#0027` | Operation enabled |
| `16#006F` | `16#0007` | Quick stop active |
| `16#004F` | `16#000F` | Fault reaction active |
| `16#004F` | `16#0008` | Fault |

Operating modes are selected through object `0x6060`: 1 = Profile Position, 3 = Profile Velocity, 4 = Profile Torque, 6 = Homing, 7 = Interpolated Position, 8 = Cyclic Synchronous Position, 9 = Cyclic Synchronous Velocity, 10 = Cyclic Synchronous Torque.

#### PLC Function Block for a Speed-Controlled Drive

**Example**

This Structured Text function block implements a PROFIdrive-style start/stop/reset handshake with scaling and a start timeout. Adapt the data types, the bit meanings, and the I/O mapping to the specific drive. Behavior varies by drive family and firmware.

```iecst
FUNCTION_BLOCK FB_DriveSpeedCtrl
VAR_INPUT
    bEnable         : BOOL;            // Run request
    bFaultReset     : BOOL;            // Rising edge acknowledges drive fault
    rSpeedSetpoint  : REAL;            // Setpoint in rpm
    rRefSpeed       : REAL := 1500.0;  // Drive reference speed (100 %), rpm
    wStatusWord     : WORD;            // ZSW1 (cyclic input)
    iActualSpeedRaw : INT;             // NIST_A (cyclic input)
END_VAR
VAR_OUTPUT
    wControlWord    : WORD;            // STW1 (cyclic output)
    iSetpointRaw    : INT;             // NSOLL_A (cyclic output)
    rActualSpeed    : REAL;            // Actual speed, rpm
    bReady          : BOOL;
    bRunning        : BOOL;
    bFault          : BOOL;
    bStartTimeout   : BOOL;
END_VAR
VAR
    fbResetTrig     : R_TRIG;
    tonStart        : TON;
    rRaw            : REAL;
END_VAR

// Decode status
bReady   := (wStatusWord AND 16#0001) <> 0;
bRunning := (wStatusWord AND 16#0004) <> 0;
bFault   := (wStatusWord AND 16#0008) <> 0;

// Control word: 047E = stop (OFF1 = 0), 047F = run
IF bEnable AND NOT bFault THEN
    wControlWord := 16#047F;
ELSE
    wControlWord := 16#047E;
END_IF;

// Fault acknowledge on rising edge (bit 7)
fbResetTrig(CLK := bFaultReset);
IF fbResetTrig.Q THEN
    wControlWord := wControlWord OR 16#0080;
END_IF;

// Setpoint scaling: 16#4000 (16384) = 100 % of reference speed
IF bEnable AND NOT bFault THEN
    rRaw := (rSpeedSetpoint / rRefSpeed) * 16384.0;
ELSE
    rRaw := 0.0;
END_IF;
iSetpointRaw := REAL_TO_INT(LIMIT(-32768.0, rRaw, 32767.0));

// Actual speed scaling
rActualSpeed := INT_TO_REAL(iActualSpeedRaw) / 16384.0 * rRefSpeed;

// Start supervision
tonStart(IN := bEnable AND NOT bRunning AND NOT bFault, PT := T#5s);
bStartTimeout := tonStart.Q;
END_FUNCTION_BLOCK
```

**Output**

With `rRefSpeed = 1500.0` and `rSpeedSetpoint = 750.0`, the block writes `iSetpointRaw = 8192` (50 %). With `iActualSpeedRaw = 8100`, it reports `rActualSpeed ≈ 741.5` rpm.

### Servo Commissioning

#### Cascaded Control Structure

A servo axis normally uses three nested loops. The innermost loop is the fastest, and each outer loop must be slower than the loop it commands.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 270" width="920" height="270" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">Cascaded Servo Control Loops (svg_diagram)</title>
<rect x="0" y="0" width="920" height="270" fill="#ffffff" />
<text x="10" y="24" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Cascaded Servo Control Loops (svg_diagram)</text>
<text x="150" y="72" font-family="sans-serif" font-size="12" fill="#111111">Outer loop (slowest)</text>
<text x="520" y="72" font-family="sans-serif" font-size="12" fill="#111111">Inner loop (fastest)</text>
<text x="10" y="124" font-family="sans-serif" font-size="12" fill="#111111">Pos. cmd</text>
<line x1="62" y1="120" x2="103" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<circle cx="115" cy="120" r="12" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="96" y="110" font-family="sans-serif" font-size="12" fill="#111111">+</text>
<text x="121" y="148" font-family="sans-serif" font-size="12" fill="#111111">-</text>
<line x1="127" y1="120" x2="150" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="150" y="90" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="202" y="116" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Position</text>
<text x="202" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Controller (P)</text>
<line x1="255" y1="120" x2="288" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<circle cx="300" cy="120" r="12" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="281" y="110" font-family="sans-serif" font-size="12" fill="#111111">+</text>
<text x="306" y="148" font-family="sans-serif" font-size="12" fill="#111111">-</text>
<line x1="312" y1="120" x2="335" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="335" y="90" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="387" y="116" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Velocity</text>
<text x="387" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Controller (PI)</text>
<line x1="440" y1="120" x2="473" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<circle cx="485" cy="120" r="12" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="466" y="110" font-family="sans-serif" font-size="12" fill="#111111">+</text>
<text x="491" y="148" font-family="sans-serif" font-size="12" fill="#111111">-</text>
<line x1="497" y1="120" x2="520" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="520" y="90" width="105" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="572" y="116" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Current</text>
<text x="572" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Controller (PI)</text>
<line x1="625" y1="120" x2="655" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="655" y="90" width="105" height="60" rx="6" fill="#fff4e5" stroke="#333333" stroke-width="2" />
<text x="707" y="116" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Power Stage</text>
<text x="707" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">(Inverter)</text>
<line x1="760" y1="120" x2="790" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="790" y="90" width="105" height="60" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="842" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Motor + Load</text>
<line x1="842" y1="150" x2="842" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="790" y="200" width="105" height="40" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="842" y="225" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Encoder</text>
<polyline points="790,220 115,220 115,132" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="300" y1="220" x2="300" y2="132" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<polyline points="707,150 707,190 485,190 485,132" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="130" y="240" font-family="sans-serif" font-size="12" fill="#111111">Position feedback</text>
<text x="310" y="240" font-family="sans-serif" font-size="12" fill="#111111">Velocity feedback (derived from position)</text>
<text x="500" y="184" font-family="sans-serif" font-size="12" fill="#111111">Current feedback</text>
</svg>

Functional roles:

- **Current (torque) loop:** Controls motor current, and therefore torque, according to $T = K_t \cdot I$ where $K_t$ is the motor torque constant. Drive manufacturers usually preset this loop from the motor's electronic datasheet.
- **Velocity loop:** Controls speed with a PI controller. It is the main loop to tune for load inertia and compliance.
- **Position loop:** Normally a proportional controller whose gain $K_v$ (in 1/s) relates following error to velocity.

#### Servo Hookup and Verification Tests

Before tuning, verify each element with the axis uncoupled or the travel clear:

| Test | Purpose | Pass criterion |
| --- | --- | --- |
| Motor and feedback identification | Confirm the drive recognizes the motor and encoder (electronic nameplate or manual entry) | Correct motor model and resolution displayed |
| Feedback polarity | Move the shaft by hand or with a low-speed jog. Position counts should increase in the intended positive direction | Count direction matches motion direction |
| Commutation or phasing test | Verify motor phase wiring and electrical angle alignment (relevant for PMSMs and for encoders without a stored offset) | Smooth rotation, no run-away, no commutation fault |
| Marker (index) test | Check the encoder index pulse if used for homing | Marker detected once per revolution |
| Brake test | Verify brake release and engagement, release/closing times | Audible release, correct delay settings, holding torque confirmed |
| Overtravel and limit input test | Verify limit switch polarity and the resulting stop behavior | Axis stops in the configured manner when a limit is triggered |
| Safe Torque Off test | Verify that STO removes torque (see the functional safety section) | Drive reports STO, no torque produced |

If the polarity or commutation test shows a runaway or a motor that vibrates strongly, stop immediately and re-check the encoder wiring and the motor phase order.

#### Inertia and Mechanical Considerations

The ratio of reflected load inertia to motor inertia strongly affects loop stability:

$$\text{Inertia ratio} = \frac{J_L / i^2}{J_m}$$

where $J_L$ is the load inertia, $i$ is the gear ratio (motor revolutions per load revolution), and $J_m$ is the motor inertia. Lower ratios are generally easier to tune and are less sensitive to backlash and compliance. Maximum recommended ratios differ by vendor, motor type, and application, so consult the servo system documentation.

For a linear mass driven by a ballscrew of pitch $p$ (meters per revolution):

$$J = m \left(\frac{p}{2\pi}\right)^2$$

**Example**

A 50 kg carriage on a 10 mm pitch ballscrew behind a 5:1 gearbox, with the motor at 3000 rpm maximum:

- $J_{mass} = 50 \cdot \left(\frac{0.01}{2\pi}\right)^2 \approx 1.27 \times 10^{-4}$ kg·m²
- Add 3.0 × 10⁻⁴ kg·m² for the screw and coupling (load side): total $J_L \approx 4.27 \times 10^{-4}$ kg·m²
- Reflected inertia at the motor: $\frac{4.27 \times 10^{-4}}{5^2} \approx 1.71 \times 10^{-5}$ kg·m²
- With a motor inertia $J_m = 2.0 \times 10^{-5}$ kg·m², the ratio is about 0.85:1
- Maximum linear speed: $\frac{3000}{5} \cdot 10 = 6000$ mm/min = 100 mm/s
- Accelerating to 100 mm/s in 0.1 s: $\alpha_m = \frac{314.2}{0.1} \approx 3142$ rad/s², so $T_{acc} = (2.0 \times 10^{-5} + 1.71 \times 10^{-5}) \cdot 3142 \approx 0.117$ N·m, before friction and gravity are added

#### Tuning Procedure

Use the drive's autotune function as the starting point, then refine manually with a trace tool.

1. **Preparation.** Verify limits, set conservative torque and speed limits, and confirm the emergency stop is accessible.
2. **Current loop.** Normally leave at the manufacturer's default for the motor. Change it only if the drive vendor instructs.
3. **Inertia estimation.** Run the autotune or inertia test, or enter the calculated inertia ratio.
4. **Velocity loop.** Increase the proportional gain with step speed commands until oscillation or audible noise appears, then reduce it to a stable value with margin. Add integral action to remove steady-state error without producing overshoot. [Inference: the practice of backing off to roughly half the oscillation gain is a common starting heuristic and is not universal.]
5. **Position loop.** Increase the position gain $K_v$ until the response shows slight overshoot or the following error meets the specification, then back off. A commonly used guideline keeps the position loop bandwidth well below the velocity loop bandwidth (often a factor of 4 or more), but the right margin depends on the system.
6. **Feedforward.** Add velocity feedforward to reduce following error during constant-velocity motion and acceleration feedforward to reduce error during acceleration.
7. **Filters.** If mechanical resonance causes noise or instability, add a notch filter at the resonant frequency (found from a frequency sweep or from the trace) and, if needed, a low-pass filter on the torque command.
8. **Validation.** Run representative move profiles under real load and capture position, following error, velocity, and torque.

The steady-state following error at constant velocity $v$ with a proportional position loop is:

$$E_f = \frac{v}{K_v}$$

For $v = 100$ mm/s and $K_v = 50$ s⁻¹, $E_f = 2$ mm. At $K_v = 100$ s⁻¹ it is 1 mm. Ideal 100 % velocity feedforward reduces this error toward zero at constant velocity. Some vendors express $K_v$ in different units (for example mm/s per mm, which is equivalent to s⁻¹), so confirm the units.

Typical tuning metrics to record:

| Metric | What it indicates |
| --- | --- |
| Overshoot on a step move | Damping and loop stability |
| Settling time into the in-position window | Responsiveness |
| Maximum and constant-velocity following error | Position loop and feedforward quality |
| Torque ripple at constant speed | Resonance, noise, or feedback quality |
| Audible noise and vibration | Excessive gain or an unfiltered resonance |

#### Thermal Verification with RMS Torque

Verify that the duty cycle fits within the motor and drive continuous ratings:

$$T_{rms} = \sqrt{\frac{\sum_{i} T_i^{2}\, t_i}{\sum_{i} t_i}}$$

where $T_i$ is the torque during segment $i$ and $t_i$ its duration. The RMS torque must be below the motor's continuous stall torque (and below the derated value at the actual speed and ambient temperature). The peak torque must not exceed the motor and drive peak ratings.

### Mechanical Scaling and Units

The PLC axis must translate drive or encoder counts into engineering units (millimeters, degrees, and so on). Define the following for each axis:

- Encoder resolution per motor revolution
- Gear ratio between motor and load
- Feed constant (screw pitch, pulley circumference, or rotary table ratio)
- Direction convention

For a linear axis:

$$\text{counts per unit} = \frac{N_{enc} \cdot i}{p}$$

where $N_{enc}$ is the encoder counts per motor revolution, $i$ is the gear ratio (motor revolutions per load revolution), and $p$ is the feed per load revolution.

**Example**

A 20-bit absolute encoder ($N_{enc} = 1\,048\,576$ counts/rev) behind a 5:1 gearbox driving a 10 mm pitch screw:

- $\frac{1\,048\,576 \cdot 5}{10} = 524\,288$ counts/mm
- Resolution: $\frac{1}{524\,288}$ mm ≈ 1.9 nm per count (a theoretical limit that is much finer than the accuracy of the mechanics)

A belt conveyor with a 0.2 m diameter drive pulley and a 10:1 gearbox moves $\frac{\pi \cdot 0.2}{10} \approx 62.8$ mm per motor revolution.

For continuous rotary axes (turntables, indexing drums, endless conveyors), configure a **modulo** range (for example 0–360°) so the position wraps correctly and the axis can choose the shortest direction.

### Motion Axis Configuration in the PLC

#### Axis Parameter Set

| Parameter | Description | Commissioning note |
| --- | --- | --- |
| Axis type | Linear, rotary, modulo, velocity-only, synchronous | Choose to match the mechanics |
| Units and scaling | Engineering unit, feed constant, gear ratio, encoder data | Verify with a known physical travel distance |
| Direction | Positive direction definition | Must match the machine convention and limit switch placement |
| Maximum velocity | Upper limit for commanded speed | Not above the motor or mechanical limit |
| Acceleration, deceleration | Default limits | Start conservative, raise after load tests |
| Jerk | Rate of change of acceleration | Reduces shock and excites fewer resonances. Support depends on the controller |
| Emergency stop deceleration | Maximum deceleration for stops | Verify against drive current limit and mechanical strength |
| Software limits | Minimum and maximum position | Valid only when the axis position is referenced |
| Hardware limit switches | Positive and negative end switches | Wire normally closed (fail-safe) where possible. Verify the stop behavior |
| Following error window | Allowed difference between commanded and actual position | Tight enough to catch faults, wide enough to avoid nuisance trips |
| In-position window and time | Tolerance and settling time for "target reached" | Set based on process accuracy |
| Homing parameters | Method, speeds, offset, direction | See the homing section |

#### PLCopen Motion Control Function Blocks

Most modern controllers offer function blocks based on the PLCopen Motion Control specification.

| Function block | Purpose |
| --- | --- |
| `MC_Power` | Enables or disables the power stage |
| `MC_Reset` | Resets axis errors |
| `MC_Home` | Starts the homing procedure |
| `MC_MoveAbsolute` | Moves to an absolute position |
| `MC_MoveRelative` | Moves by a distance from the current position |
| `MC_MoveVelocity` | Moves at a constant velocity |
| `MC_Halt` | Stops the axis in a controlled way, allows further motion commands afterward |
| `MC_Stop` | Stops the axis and holds it in the Stopping state while Execute is active |
| `MC_ReadStatus`, `MC_ReadAxisError` | Reads the axis state and error ID |
| `MC_GearIn`, `MC_CamIn` | Electronic gearing and camming for synchronized motion |

The axis follows a defined state machine:

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill: MC_Power enabled
    Standstill --> Disabled: MC_Power disabled
    Standstill --> Homing: MC_Home
    Homing --> Standstill: Done
    Standstill --> DiscreteMotion: MC_MoveAbsolute or MC_MoveRelative
    DiscreteMotion --> Standstill: Done
    Standstill --> ContinuousMotion: MC_MoveVelocity
    ContinuousMotion --> Standstill: MC_Halt done
    Standstill --> SynchronizedMotion: MC_GearIn or MC_CamIn
    SynchronizedMotion --> Standstill: MC_GearOut or MC_Halt done
    DiscreteMotion --> Stopping: MC_Stop
    ContinuousMotion --> Stopping: MC_Stop
    SynchronizedMotion --> Stopping: MC_Stop
    Stopping --> Standstill: Done and Execute FALSE
    Standstill --> ErrorStop: Axis error
    DiscreteMotion --> ErrorStop: Axis error
    ContinuousMotion --> ErrorStop: Axis error
    ErrorStop --> Standstill: MC_Reset with error cleared
```

#### Vendor Environments

| Platform | Typical elements |
| --- | --- |
| Siemens (TIA Portal, S7-1500) | Technology objects (for example positioning or synchronous axis), `MC_Power`, `MC_Home`, `MC_MoveAbsolute`, Startdrive for drives |
| Rockwell Automation (Studio 5000) | `AXIS_CIP_DRIVE`, motion instructions such as MSO, MAH, MAM, MAJ, motion direct commands, hookup and autotune tests for Kinetix drives |
| Beckhoff (TwinCAT 3) | NC PTP axes, `TcMC2` library, EtherCAT distributed clocks, axis scaling and position-lag monitoring in the System Manager |
| Omron (Sysmac Studio) | PLCopen-based motion over EtherCAT |
| CODESYS-based controllers | SoftMotion libraries with PLCopen blocks |
| Mitsubishi, B&R, Schneider | Vendor motion libraries over SSCNET, POWERLINK, EtherCAT, or similar networks |

Block parameters and axis data types differ between vendors. Treat the PLCopen names as the common concept and check each library's documentation.

#### Motion Sequence for First Moves

**Example**

This Structured Text program enables an axis, homes it, performs two moves, and handles errors. The axis units are assumed to be millimeters. Adapt names, data types, and parameters to the target platform.

```iecst
PROGRAM PRG_AxisCommissioning
VAR
    Axis1       : AXIS_REF;        // Vendor-specific axis reference
    fbPower     : MC_Power;
    fbReset     : MC_Reset;
    fbHome      : MC_Home;
    fbMoveA     : MC_MoveAbsolute;
    fbMoveB     : MC_MoveAbsolute;

    bStart      : BOOL;
    bResetCmd   : BOOL;
    bEnableAxis : BOOL;
    bHomeExec   : BOOL;
    bMoveAExec  : BOOL;
    bMoveBExec  : BOOL;
    iStep       : INT := 0;
END_VAR

CASE iStep OF
    0:  // Idle
        IF bStart THEN
            iStep := 10;
        END_IF;

    10: // Enable power stage
        bEnableAxis := TRUE;
        IF fbPower.Status THEN
            iStep := 20;
        END_IF;

    20: // Home axis
        bHomeExec := TRUE;
        IF fbHome.Done THEN
            bHomeExec := FALSE;
            iStep := 30;
        END_IF;

    30: // Move to 100 mm
        bMoveAExec := TRUE;
        IF fbMoveA.Done THEN
            bMoveAExec := FALSE;
            iStep := 40;
        END_IF;

    40: // Move back to 0 mm
        bMoveBExec := TRUE;
        IF fbMoveB.Done THEN
            bMoveBExec := FALSE;
            bEnableAxis := FALSE;
            bStart := FALSE;
            iStep := 0;
        END_IF;

    90: // Error handling
        bHomeExec := FALSE;
        bMoveAExec := FALSE;
        bMoveBExec := FALSE;
        IF bResetCmd THEN
            iStep := 0;
        END_IF;
END_CASE;

fbPower(Axis := Axis1, Enable := bEnableAxis,
        Enable_Positive := TRUE, Enable_Negative := TRUE);
fbReset(Axis := Axis1, Execute := bResetCmd);
fbHome(Axis := Axis1, Execute := bHomeExec, Position := 0.0);
fbMoveA(Axis := Axis1, Execute := bMoveAExec, Position := 100.0,
        Velocity := 50.0, Acceleration := 200.0,
        Deceleration := 200.0, Jerk := 1000.0);
fbMoveB(Axis := Axis1, Execute := bMoveBExec, Position := 0.0,
        Velocity := 50.0, Acceleration := 200.0,
        Deceleration := 200.0, Jerk := 1000.0);

// Route any block error to the error step
IF fbPower.Error OR fbHome.Error OR fbMoveA.Error OR fbMoveB.Error THEN
    iStep := 90;
END_IF;
```

**Key Points**

- Use low velocity, acceleration, and a small test distance for the very first motion.
- Keep a manual stop (`MC_Stop` or a hardware stop) available at all times.
- Clear the error before restarting. Check `ErrorID` for each block to find the cause.

### Homing

Homing establishes the relationship between the encoder position and the machine coordinate system.

| Method | Description | Considerations |
| --- | --- | --- |
| Reference switch and index (marker) | Search for a switch, then the encoder index for repeatability | Best repeatability. Approach direction and speeds must be consistent |
| Reference switch only | Uses the switch edge | Repeatability limited by switch accuracy and approach speed |
| Limit switch homing | Uses an end-of-travel switch | Ensure limit homing does not trigger the limit-fault behavior |
| Hard-stop homing | Drives into a mechanical stop with limited torque, detects stall | Verify the stop is robust and the torque limit is safe |
| Absolute encoder set-position | Sets the position value once and stores the offset | No homing move after power-up if the encoder retains multi-turn data |
| Set position at current location | Defines the present position as a known value | Only for axes with a defined manual positioning procedure |

Commissioning notes:

- Use a slower speed for the final approach to the reference switch and a larger speed for the search.
- Apply a home offset if the reference mark is not at the machine zero.
- For absolute multi-turn encoders, check the battery or backup mechanism and what the drive does on a low-battery warning. Some devices lose the multi-turn count on a power loss.
- Software limits are meaningful only after homing. Define the behavior of the machine before homing completes.
- After mechanical work, re-home and re-verify the position against a known physical reference.

### Limits, Monitoring, and Protection

| Protection | Purpose | Verification |
| --- | --- | --- |
| Hardware limit switches | Last-resort overtravel protection | Trigger each switch manually and observe the stop behavior |
| Software limits | Prevent commanded moves beyond travel | Command a move beyond the limit and confirm it is rejected or stopped |
| Following error monitoring | Detect jam, loss of feedback, or tuning problems | Block the axis (safely) or simulate and confirm the fault |
| Velocity and torque limits | Protect mechanics | Verify under load |
| Motor thermal monitoring | Protect the motor from overheating | Check the sensor signal and the trip configuration |
| Communication loss action | Defines the drive reaction if the PLC stops sending data | Unplug the network cable (safely) and observe |
| Watchdog and heartbeat | Detect a stopped PLC program | Stop the program and observe the drive stop behavior |

Define the stop type for each fault class (coast stop, ramp stop, quick stop, or controlled stop with brake). The choice affects safety, mechanical stress, and DC bus overvoltage.

### Functional Safety Commissioning

Drive-integrated safety functions reduce the need for external contactors and enable more flexible machine operation. Common functions defined in IEC 61800-5-2 include:

| Function | Description |
| --- | --- |
| STO (Safe Torque Off) | Removes torque-generating energy from the motor. It does not provide electrical isolation and does not stop a load that is driven by gravity or external forces |
| SS1, SS2 | Safe Stop 1 and 2: controlled deceleration followed by STO (SS1) or safe operating stop (SS2) |
| SOS | Safe Operating Stop: monitors that the motor stays at standstill with torque still available |
| SLS | Safely-Limited Speed |
| SDI | Safe Direction |
| SBC | Safe Brake Control |
| SLP, SLI | Safely-Limited Position, Safely-Limited Increment |

Relevant standards include ISO 13849-1 (Performance Level), IEC 62061 and IEC 61508 (SIL), and IEC 61800-5-2 (drive safety functions).

**Commissioning steps for safety functions**

1. Confirm that the safety concept and required stop categories are documented.
2. Wire the STO inputs dual-channel as specified, using the required cable type and protection against short-circuits.
3. Verify that each channel independently triggers the safe state and that a single-channel fault is detected. Confirm the discrepancy time behavior.
4. Measure or verify the response time of the safety function against the safety distance calculation.
5. For vertical or externally loaded axes, verify the mechanical brake and the SBC function holds the load.
6. For drives with configurable safety (for example SS1, SLS), set the parameters, perform the acceptance test, and record the safety checksum or signature where the system provides one.
7. Protect the safety configuration with the required access control. Do not bypass safety signals during commissioning.
8. Document the validation results and have them signed by the responsible person.

### Overall Commissioning Workflow

```mermaid
flowchart TD
    A[Documentation and parameter review] --> B[Mechanical and electrical inspection]
    B --> C[Insulation, grounding, and shield checks]
    C --> D[Power up drive with motor uncoupled]
    D --> E[Enter motor and feedback data]
    E --> F[Verify safety functions such as STO]
    F --> G[Motor identification or autotune]
    G --> H[Direction and feedback polarity test]
    H --> I[Low-speed jog uncoupled]
    I --> J[Couple load and tune loops]
    J --> K[Network integration with PLC]
    K --> L[Axis configuration in PLC]
    L --> M[Homing, limits, and fault tests]
    M --> N[Full-speed and full-load validation]
    N --> O[Backup, documentation, and sign-off]
```

### Verification Tests and Acceptance Criteria

| Test | Method | Expected result |
| --- | --- | --- |
| Rotation direction | Low-speed jog | Matches the machine convention |
| Speed accuracy | Compare drive speed with a handheld tachometer or the process encoder | Within the specified tolerance |
| Acceleration and deceleration | Run the full ramp with load | No overcurrent, no DC bus overvoltage, smooth motion |
| Position accuracy and repeatability | Repeated moves to a target, measured with a dial indicator or an independent measurement | Within the specified tolerance |
| Step response | Command a step move and record a trace | Overshoot and settling time meet the specification |
| Following error | Run the machine profile | Below the monitoring window with margin |
| Emergency stop | Trigger the E-stop at several speeds and loads | Stop within the required time or distance |
| Limit switches and software limits | Trigger each limit | Correct stop behavior and fault message |
| Communication loss | Disconnect the network or stop the PLC | Drive enters the defined safe state |
| Power loss and restart | Remove and restore power during motion | Axis state and homing behavior as designed |
| Brake function | Stop, hold, and restart under load | No load drop, no brake wear from drive overpowering |
| Thermal run | Run a representative duty cycle until temperatures stabilize | Drive and motor temperatures within limits |

**Example**

An illustrative acceptance record for a tuned axis. The values are examples and not targets.

| Item | Measured | Limit | Result |
| --- | --- | --- | --- |
| Step overshoot (10 mm move) | 3 % | ≤ 5 % | Pass |
| Settling time to ±0.01 mm | 85 ms | ≤ 150 ms | Pass |
| Max following error at 100 mm/s | 0.15 mm | ≤ 0.5 mm | Pass |
| RMS torque over duty cycle | 38 % of rated | ≤ 80 % | Pass |
| Drive heatsink temperature at steady state | 58 °C | ≤ 75 °C | Pass |

### Troubleshooting

| Symptom | Probable causes | Actions |
| --- | --- | --- |
| Overcurrent trip on start | Ramp too short, wrong motor data, short circuit, mechanical jam | Check motor data, lengthen the ramp, check insulation and the mechanics, run motor identification |
| Overvoltage trip on deceleration | Regeneration with no braking path, ramp too short | Extend the deceleration, install or enlarge a braking resistor or regenerative unit |
| Undervoltage trip | Supply sag, loose connection, pre-charge fault | Check the supply and the input protection, verify the pre-charge circuit |
| Overtemperature | Blocked ventilation, ambient too hot, overload, fan failure | Clean filters, check fans, reduce load or carrier frequency, check the sizing |
| Ground fault | Motor or cable insulation fault, moisture, long cable capacitance | Disconnect the motor and megger test, inspect the cable |
| Motor hunting or oscillation (VFD) | Wrong motor data, light load, unstable V/Hz setting | Redo motor identification, adjust the slip compensation or the damping parameter |
| Motor runs in the wrong direction | Phase order or encoder polarity wrong | Swap two phases or change the direction parameter. Recheck encoder direction |
| Encoder fault or position jump | Cable damage, EMC interference, bad shield, loose connector | Check the shield termination and the connector, route the cable away from power cables |
| Servo vibration or buzzing | Gain too high, resonance, loose coupling, backlash | Reduce the velocity gain, add a notch filter, check the mechanical coupling |
| Following error fault | Gain too low, jammed mechanics, acceleration too high | Check the mechanical resistance, raise feedforward, reduce acceleration |
| Commutation error | Wrong encoder offset, noisy feedback | Repeat the commutation test, check the feedback wiring |
| Communication loss fault | Cable or switch problem, wrong address, PLC stop | Verify the device name or IP, check the network diagnostics, review the watchdog time |
| Axis will not enable | STO open, enable input missing, active fault, wrong control word sequence | Check safety inputs, the drive state, the PLC output sequence |
| Nuisance trips and erratic behavior | EMC interference, poor grounding | Improve the grounding, use shielded cables with proper termination, add filters or ferrites per manufacturer guidance |
| Bearing damage on VFD motors | Common-mode currents through bearings | Use insulated bearings or shaft grounding rings as recommended, verify grounding practices |

### Documentation, Backup, and Handover

- **Parameter backup.** Export the complete parameter set of every drive and store it with the PLC project under version control. Record firmware versions.
- **As-built records.** Document the final motor data, loop gains, axis scaling, limits, I/O assignments, network addresses, and safety configuration.
- **Test records.** Keep the results of the verification tests, the trace captures, and the safety validation.
- **Device replacement.** Confirm how a replacement drive receives its configuration automatically (for example topology-based device replacement on PROFINET or automatic device configuration on EtherNet/IP) and test it where feasible.
- **Cybersecurity.** Change default passwords, disable unused services, and restrict the engineering access to drives and PLCs.
- **Training and handover.** Provide operators and maintenance staff with the fault list, the reset procedure, and the manual recovery steps.
- **Change management.** Record every post-commissioning parameter change, including who made it and why.

### Common Pitfalls and Best Practices

**Key Points**

- Enter the motor data exactly as on the nameplate and for the actual wiring. Wrong data is the most frequent cause of poor performance in vector and servo modes.
- Do not tune with a faulty mechanical system. Backlash, loose couplings, and worn bearings cannot be tuned away.
- Never disable or bypass a safety function to make commissioning easier.
- Always perform the first movement at low speed and with limited torque, with a clear zone and an accessible emergency stop.
- Verify the behavior on communication loss, power loss, and emergency stop, not only normal operation.
- Save to non-volatile memory and verify that the parameters survive a power cycle.
- Document baseline trace captures so that later degradation can be compared with the commissioned state.
- EMC practices matter: use shielded cables with 360° termination, keep power and signal cables apart, and follow the manufacturer's grounding instructions.
- Behavior and parameter names vary by manufacturer, model, and firmware. Treat examples as patterns and confirm them in the manual.

**Conclusion**

Drive and motion commissioning is a systematic sequence that begins with a verified electrical and mechanical installation, continues with correct motor and feedback data, safety verification, and loop tuning, and ends with the PLC integration, fault testing, documentation, and sign-off. Following the sequence and recording the results reduces startup time, prevents equipment damage, and leaves a baseline for future maintenance.

**Related Topics**

- Variable frequency drive parameter tuning for specific applications (pumps, fans, conveyors, hoists)
- Servo loop tuning with frequency-response analysis and notch filter design
- PLCopen Motion Control function blocks and motion libraries
- Electronic gearing, camming, and multi-axis synchronization
- PROFINET, EtherNet/IP, and EtherCAT configuration for drives
- CiA 402 and PROFIdrive profile details
- Functional safety validation for drive-integrated safety functions
- Braking resistors, regenerative drives, and DC bus sizing
- EMC installation practices for drives and motors
- Predictive maintenance using drive diagnostics and trace data
- Factory and site acceptance test procedures for motion systems