## VFD Parameters, Ramps, and Control Modes


### Purpose and Scope

A variable frequency drive (VFD) is configured through a set of **parameters** that describe the motor, define how the drive produces its output (the **control mode**), shape how it moves between speeds (the **ramps**), set operating limits, and define how it interacts with the outside world (references, commands, status, and faults). Correct parameterisation is the difference between a drive that runs smoothly and protects the motor and mechanics, and one that trips, hunts, overheats the motor, or starts unexpectedly.

A **VFD** converts fixed-frequency AC supply power into variable-voltage, variable-frequency output using a rectifier, a DC bus, and a PWM inverter. A **PLC** normally supplies the run command and speed reference, and reads back status and diagnostics, while the drive executes ramps, current limits, and motor control internally.

This reference covers parameter organisation, motor data and autotune, control modes (V/Hz, sensorless vector, closed-loop vector, torque and PID modes), acceleration and deceleration ramps (linear, S-curve, jerk, ramp-stop behaviour), speed limits and references, current and torque limits, braking and stopping methods, restart and fault behaviour, motor thermal protection, I/O and fieldbus configuration, parameter documentation, a PLC Structured Text parameter-verification function block, commissioning, and troubleshooting.

**Key Points**

- Enter **motor nameplate data exactly** and run **autotune**. Inaccurate motor data is the leading cause of unstable vector control, poor torque, and nuisance trips.
- Ramps are executed **inside the drive**. The PLC can step the reference, and the drive ramps to it, so any PLC-side timing must be longer than the configured drive ramp.
- Acceleration is limited by available **current and torque**. Deceleration is limited by how much **regenerated energy** the DC bus, braking resistor, or regenerative unit can absorb.
- The **control source** (Local or Remote) and **reference source** are separate selections. Many commissioning problems are caused by the drive listening to the wrong source.
- Parameter names, numbers, defaults, units, and behaviours differ between manufacturers and firmware versions. Always verify against the drive manual and the applicable electrical code edition.
- Safety stop functions (STO, SS1) come from certified drive safety features or external safety devices. A ramp-stop or coast-stop parameter is not a safety function.

---

### Parameter Organisation

Drive parameters are typically grouped. The group names vary, but the functional structure is consistent.

| Parameter group | Purpose | Typical examples |
| --- | --- | --- |
| Motor data | Describe the connected motor | Rated voltage, current, frequency, speed, power, power factor, poles |
| Control mode | Select how output is generated | V/Hz, sensorless vector, closed-loop vector, torque control |
| Reference and command sources | Select who controls the drive | Local/Remote, keypad, terminals, fieldbus, preset speeds |
| Frequency and speed limits | Bound the operating range | Minimum, maximum, base frequency, skip frequencies |
| Ramps | Shape acceleration and deceleration | Acceleration time, deceleration time, S-curve, ramp-stop mode |
| V/Hz shaping | Tune scalar behaviour | Boost, custom curve, slip compensation |
| Limits | Protect the drive and mechanics | Current limit, torque limit, power limit |
| Braking and stopping | Handle regeneration and stop modes | Stop mode, chopper enable, resistor data, DC injection |
| Protection | Detect abnormal conditions | Motor overload, PTC/RTD, phase loss, stall, undervoltage |
| Restart behaviour | Define recovery | Auto-reset, power-loss restart, flying start |
| I/O | Map terminals | Digital input functions, analog scaling, relay outputs |
| Communications | Fieldbus setup | Protocol, address, process data map, watchdog |
| Process control | Built-in controllers | PID setpoint, feedback, gains, sleep mode |
| Monitoring | Read-only values | Output frequency, current, torque, DC bus voltage, temperature, fault history |

**Parameter handling concepts**

- **Basic versus advanced (expert) access:** many drives hide parameters until an access level or password is set.
- **Parameter sets (drive data sets, motor data sets):** some drives store two or more sets, selected by a digital input or fieldbus bit. This allows one drive to serve different motors or modes.
- **Non-volatile storage:** parameter changes written to non-volatile memory survive power loss. Some products limit write cycles, so do not write parameters cyclically from a PLC. [Verify with the manufacturer.]
- **Read-only while running:** some parameters (motor data, control mode) can only be changed while the drive is stopped.
- **Units and scaling:** frequency may be in Hz or 0.01 Hz units, time in seconds or 0.1 s units, current in A or percent of drive rating. Confirm each parameter's unit before writing from a PLC.
- **Macros or application presets:** many drives offer factory macros (for example pump, fan, conveyor, hoist) that load a coordinated set of parameters. A macro overwrites earlier settings, so apply it first and tune afterwards.

---

### Motor Data Parameters and Autotune

#### Nameplate Parameters

| Parameter | Source | Why it matters |
| --- | --- | --- |
| Rated voltage | Nameplate (match connection, star or delta) | Sets the V/Hz ratio and the voltage at base frequency |
| Rated frequency (base frequency) | Nameplate | Sets the point where voltage stops rising |
| Rated current (FLA) | Nameplate | Reference for overload protection, current limit, and vector model |
| Rated speed | Nameplate | Allows slip calculation and slip compensation |
| Rated power | Nameplate | Reference for torque and power display |
| Power factor (cos phi) | Nameplate | Used by the motor model |
| Number of poles | Nameplate or computed | Converts frequency to speed |
| Service factor, insulation class | Nameplate | Informs thermal settings and derating |

Poles can be derived from speed and frequency. The synchronous speed is:

$$n_s = \frac{120\,f}{P}$$

with $n_s$ in rpm, $f$ in Hz, and $P$ the number of poles. Slip is:

$$s = \frac{n_s - n}{n_s}$$

**Example**

A 37 kW, 400 V, 50 Hz motor has a nameplate speed of 1480 rpm.

- Nearest synchronous speed above 1480 rpm at 50 Hz: 1500 rpm, which is a 4-pole motor ($120 \times 50 / 1500 = 4$).
- Rated slip: $(1500 - 1480)/1500 = 1.33\%$.
- Volts per hertz: $400 / 50 = 8.0$ V/Hz.

#### Connection and Voltage Matching

A motor that can be connected in star or delta has two nameplate voltage ratings (for example 400 V star or 230 V delta). The motor data entered in the drive must match the **actual connection**. Entering the wrong voltage produces the wrong V/Hz ratio, so the motor either saturates (too much flux, excess current) or is starved of flux (low torque).

#### Autotune (Motor Identification)

Autotune measures electrical parameters of the motor and stores them for the motor model.

| Autotune type | Motor condition | What it measures | Notes |
| --- | --- | --- | --- |
| Stationary (standstill) | Shaft may stay coupled to the load | Stator resistance, leakage inductance, sometimes magnetising inductance estimate | Safe when the load cannot be uncoupled. Less accurate for magnetising data. |
| Rotating | Motor normally uncoupled from load | Stator resistance, leakage inductance, magnetising inductance, saturation curve | More accurate. The motor spins, so confirm that rotation is safe. |
| Encoder or feedback test | Motor rotates | Encoder direction, pulse count, phase relationship | Required for closed-loop vector. |

**Autotune procedure (generic)**

1. Enter the motor nameplate data completely and correctly.
2. Select the control mode that will be used in operation.
3. Make sure the motor is cold or at ambient temperature, because the measured stator resistance depends on temperature.
4. For a rotating test, uncouple the load, confirm the area is clear, and check the safety circuit.
5. Start the autotune and keep the run command or enable active if the drive requires it.
6. Wait for completion. Check for an autotune fault code.
7. Verify the identified values are plausible (for example the stator resistance is in the expected range for the motor size).
8. Store the parameters and record them.

Autotune fails or gives poor results when the motor data is wrong, the motor is much smaller or larger than the drive, there is an output contactor that is open, a sine filter or long cable is installed, or the motor is still rotating from a previous run. [Inference: specific failure causes depend on the drive model.]

---

### Control Modes

#### Overview and Selection

| Mode | Principle | Typical speed range [vendor-specific] | Torque at low speed | Feedback | Typical uses |
| --- | --- | --- | --- | --- | --- |
| **Scalar V/Hz** | Voltage proportional to frequency, no torque loop | About 10:1, droop set by slip unless compensated | Moderate, relies on boost | None | Fans, pumps, conveyors, multiple motors on one drive |
| **Sensorless (open-loop) vector** | Motor model estimates flux and torque current from measured current and voltage | About 50:1 to 200:1 | Good down to a few hertz | None | General machinery, mixers, extruders |
| **Closed-loop (flux) vector** | Field-oriented control with encoder or resolver | 1000:1 or more | Full torque at zero speed | Encoder or resolver | Hoists, winders, precision speed or torque |
| **Direct torque control (DTC)** | Switching states selected from torque and flux errors | Wide, fast torque response | Good | Optional | High-dynamic applications |
| **Torque control mode** | The reference is torque, not speed | Depends on the underlying mode | Depends | Usually sensorless or encoder | Tension, load sharing, winders |
| **PID (process) control** | Drive closes a process loop (pressure, flow, level) and generates its own speed reference | Depends | Depends | Process transmitter | Pumps, fans, HVAC |

```mermaid
flowchart TD
    A["Select VFD control mode"] --> B{"Need high torque near zero speed or precise speed?"}
    B -- "Yes" --> C{"Is an encoder practical?"}
    C -- "Yes" --> D["Closed-loop vector control"]
    C -- "No" --> E["Sensorless vector with accurate autotune"]
    B -- "No" --> F{"Several motors on one drive, or motor data unknown?"}
    F -- "Yes" --> G["Scalar V/Hz control"]
    F -- "No" --> H{"Centrifugal fan or pump?"}
    H -- "Yes" --> I["V/Hz square-law curve, or vector with energy optimisation"]
    H -- "No" --> J["V/Hz with slip compensation, or sensorless vector"]
```

#### Scalar V/Hz Control

The drive commands output voltage as a function of frequency using a V/Hz profile. It does not directly regulate motor current or torque, so it is tolerant of motor data errors and can drive several motors in parallel, but dynamic performance is limited.

| Setting | Behaviour | Typical use |
| --- | --- | --- |
| **Linear V/Hz** | $V$ proportional to $f$ | Constant torque loads (conveyors, positive displacement pumps) |
| **Square-law (quadratic) V/Hz** | $V$ proportional to $f^2$, reducing flux and losses at low speed | Centrifugal fans and pumps, where torque falls as speed squared |
| **Custom multi-point curve** | User-defined voltage at set frequencies | Special motors, resonance correction |
| **Voltage boost** | Adds voltage at low frequency to overcome stator resistance drop | Improves low-speed torque |
| **Automatic (load-dependent) boost** | Boost adapts to measured current | Variable loads, but can be unstable on light or varying loads |
| **Slip compensation** | Raises output frequency as load current rises | Reduces speed droop under load |
| **Skip frequencies** | Bands passed through quickly | Avoid mechanical resonance |
| **IR compensation** | Corrects for the stator resistance voltage drop | Similar goal to boost |

**V/Hz relationship**

The motor voltage is approximately:

$$V \approx 4.44\, f\, N\, \Phi$$

so keeping $V/f$ constant keeps flux $\Phi$ constant. A V/Hz profile has two key points: the **base frequency** (where voltage reaches the rated value) and the **voltage boost** at low frequency.

**Worked example (boost)**

A 400 V, 50 Hz motor with a linear profile gives 8 V/Hz. At 5 Hz the ideal voltage is 40 V. The stator resistance drop at rated current can be a significant fraction of 40 V, so the actual air-gap voltage (and flux) is lower than intended. A boost of about 3% to 8% of rated voltage at 0 Hz [typical range, motor-dependent] restores flux. Setting boost too high drives the motor into saturation at low speed, which causes high current, heating, and noise. Increase boost in small steps while monitoring current.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="11">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">V/Hz Profile Shapes (svg_diagram)</text>
<g stroke="currentColor" stroke-opacity="0.2" stroke-width="1">
<line x1="70" y1="60" x2="620" y2="60" />
<line x1="70" y1="180" x2="620" y2="180" />
<line x1="253.3" y1="60" x2="253.3" y2="300" />
<line x1="436.7" y1="60" x2="436.7" y2="300" />
<line x1="620" y1="60" x2="620" y2="300" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="70" y1="300" x2="620" y2="300" />
<line x1="70" y1="300" x2="70" y2="60" />
</g>
<polyline fill="none" stroke="#1565c0" stroke-width="2.5" points="70,300 436.7,60 620,60" />
<polyline fill="none" stroke="#2e7d32" stroke-width="2.5" points="70,300 108.6,298 156.1,293 214.6,282 253.3,273 316.1,246 369.2,176 436.7,60 620,60" />
<polyline fill="none" stroke="#c62828" stroke-width="2.5" points="70,276 161.7,240 436.7,60 620,60" />
<g fill="currentColor" text-anchor="middle">
<text x="70" y="318">0</text>
<text x="253.3" y="318">25</text>
<text x="436.7" y="318">50 (base)</text>
<text x="620" y="318">75</text>
<text x="345" y="345">Output frequency (Hz)</text>
</g>
<g fill="currentColor" text-anchor="end">
<text x="62" y="304">0</text>
<text x="62" y="184">50%</text>
<text x="62" y="64">100%</text>
</g>
<text x="16" y="180" text-anchor="middle" fill="currentColor" transform="rotate(-90 16 180)">Output voltage (% of rated)</text>
<line x1="90" y1="100" x2="120" y2="100" stroke="#1565c0" stroke-width="2.5" />
<text x="126" y="104" fill="currentColor">Linear (constant torque)</text>
<line x1="90" y1="122" x2="120" y2="122" stroke="#2e7d32" stroke-width="2.5" />
<text x="126" y="126" fill="currentColor">Square-law (fan and pump)</text>
<line x1="90" y1="144" x2="120" y2="144" stroke="#c62828" stroke-width="2.5" />
<text x="126" y="148" fill="currentColor">Linear with low-speed boost</text>
</svg>

**Slip compensation**

A motor under load turns slower than synchronous speed. Slip compensation adds frequency in proportion to load current (or estimated torque), so the shaft speed stays closer to the reference. A typical setting is expressed as a percentage of rated slip. Too much compensation can cause oscillation, particularly at light load. [Inference: tuning depends on motor and drive.]

$$f_{comp} \approx f_{ref} + s_{rated}\,f_{rated}\,\frac{I_{torque}}{I_{rated}}$$

where $s_{rated}$ is the rated slip fraction and $I_{torque}$ is the torque-producing current. This expression is a simplified illustration and not the exact algorithm of any particular drive.

#### Vector Control (Field-Oriented Control)

Vector control resolves the stator current into two components in a rotating reference frame:

- **Flux-producing component** ($i_d$): sets the magnetic flux.
- **Torque-producing component** ($i_q$): sets the torque.

The torque is approximately proportional to the product of flux and the torque-producing current. By controlling the two components independently, the drive can produce torque with a fast response, similar to a separately excited DC motor.

| Aspect | Sensorless vector | Closed-loop vector |
| --- | --- | --- |
| Speed information | Estimated from the motor model | Measured by encoder or resolver |
| Zero-speed torque | Limited, depends on estimation | Full rated torque possible |
| Speed accuracy | Typically about 0.5% or better | Under 0.1% typical |
| Dependence on motor data | High | High, plus feedback quality |
| Cost and wiring | Lower | Higher, requires encoder and shielded feedback cable |

**Key vector control parameters (generic)**

| Parameter | Role | Tuning guidance |
| --- | --- | --- |
| Speed loop proportional gain | Responsiveness of the speed controller | Raise until slightly oscillatory, then reduce. Too high causes noise and instability. |
| Speed loop integral time | Removes steady-state error | Shorten for faster recovery, lengthen if overshoot appears. |
| Torque limits (motoring, regenerating) | Maximum torque in each direction | Set below mechanical limits. |
| Flux reference or magnetising level | Sets flux, and may reduce at light load for energy saving | Leave at default unless advised. |
| Total inertia (or acceleration compensation) | Feed-forward for faster response | Enter or auto-measure where the drive supports it. |
| Encoder pulses per revolution | Feedback scaling | Must match the encoder exactly. |
| Encoder direction and fault detection | Checks feedback integrity | A reversed encoder causes runaway or fault. |

**Speed loop and bandwidth**

The speed loop uses a PI controller. A simplified relationship for the speed-loop bandwidth is:

$$\omega_{bw} \approx \frac{K_p\,K_t}{J}$$

where $K_p$ is the proportional gain, $K_t$ is the torque constant of the motor model, and $J$ is the total inertia. A larger load inertia lowers bandwidth for a given gain, which is why the load inertia setting matters. [Inference: this is a first-order approximation. Actual structure is vendor-specific.]

#### Torque Control Mode

In torque mode, the reference is a torque (or current) value, not a speed. The drive adjusts speed to whatever the load permits, up to a speed limit.

- Used for tension control, load sharing between motors, and winders.
- A **speed limit** is essential: with no load the motor will accelerate to the limit. Set it to a safe value.
- Sensorless torque control is less accurate at low speed. Closed-loop gives better torque accuracy.
- In master-follower systems, one drive runs in speed mode and the follower in torque mode, with the torque reference passed from the master.

#### Built-In PID Control

Many drives include a PID controller that closes a process loop internally.

| Parameter | Description |
| --- | --- |
| Setpoint source | Keypad, analog input, fieldbus, preset |
| Feedback source and scaling | Analog input from the transmitter, with engineering units |
| Proportional gain, integral time, derivative time | Controller tuning |
| Output limits | Minimum and maximum frequency produced by the PID |
| Inversion (direct or reverse acting) | Defines whether an increase in feedback raises or lowers speed |
| Sleep and wake-up | Stops the drive at low demand, then restarts when the feedback drops |
| Feedback loss action | Reaction if the transmitter signal fails (for example 4 to 20 mA below 3.5 mA) |

**Direct versus reverse acting.** A pressure-boost pump needs to speed up when pressure falls, so the PID is reverse acting. A cooling fan that must speed up when temperature rises is direct acting. Selecting the wrong direction makes the drive run away to the minimum or maximum limit.

---

### Frequency and Speed Limits

| Parameter | Description | Guidance |
| --- | --- | --- |
| Minimum frequency | Lowest output frequency while running | Set to keep adequate motor cooling and lubrication, and to maintain process minimums (for example pump head). Not a substitute for a stop command. |
| Maximum frequency | Highest output frequency | Match the motor and mechanical limits. Above base frequency the motor is in field weakening, where torque falls. |
| Base frequency | Frequency at which voltage reaches its rated value | Usually the motor rated frequency. |
| Skip frequencies and bandwidth | Avoid mechanical resonance | Find the resonance by sweeping slowly. Set the band slightly wider than the resonance. |
| Preset (fixed) speeds | Selected by digital inputs | Binary-coded combinations of inputs choose among stored speeds. |
| Jog frequency | Speed used for jogging | Low value for positioning. |
| Reference limits and scaling | Maps analog or fieldbus reference to frequency | Match the PLC output range. |

**Above-base-speed operation**

Above base frequency the drive output voltage is limited, so flux weakens and available torque falls roughly as $1/\text{speed}$ (constant power). Breakdown torque falls roughly as $1/f^2$. Standard motors are often limited to about 1.5 to 2 times base speed, and the motor manufacturer sets the true limit, including mechanical speed limits of bearings and rotor. [Inference: confirm with the motor manufacturer.]

**Low-speed cooling**

A shaft-mounted fan loses airflow at low speed. A minimum frequency alone does not protect the motor. For continuous low-speed operation at high torque, use an oversized motor, a separate constant-speed blower, or direct temperature sensing (PTC or Pt100).

---

### Ramps

#### Acceleration and Deceleration Times

The drive limits how fast its output frequency changes. Ramp time is normally defined as the time to change between zero and a **reference frequency for the ramp** (often maximum frequency or base frequency, depending on the drive), not the time between two arbitrary speeds. Confirm which definition applies.

The ramp rate is:

$$\text{rate} = \frac{f_{ramp\,ref}}{t_{ramp}}\ \ \text{(Hz per second)}$$

**Example**

A drive has a ramp reference of 50 Hz and an acceleration time of 10 s. The rate is 5 Hz/s. Accelerating from 0 to 30 Hz takes $30/5 = 6$ s. A reference step from 20 Hz to 40 Hz takes $20/5 = 4$ s.

If the ramp reference is instead the maximum frequency of 60 Hz with the same 10 s time, the rate is 6 Hz/s, and the same step takes 3.3 s. Always confirm the definition of ramp time.

#### Acceleration Torque and Ramp Limits

The torque needed to accelerate a rotating system is:

$$T_{acc} = J\,\frac{d\omega}{dt}$$

with $J$ the total inertia referred to the motor shaft and $\omega$ the angular speed. The motor must supply this torque in addition to the load torque. For a linear ramp to speed $n$ in time $t_a$:

$$T_{acc} = J\,\frac{2\pi n}{60\,t_a}$$

**Example**

A system has total inertia $J = 2.0$ kg·m² (motor plus load referred to the motor shaft). It must accelerate from 0 to 1480 rpm in 8 s.

- $\omega = 2\pi \times 1480/60 \approx 155$ rad/s.
- $T_{acc} = 2.0 \times 155 / 8 \approx 38.8$ N·m.
- If the load torque at speed is 120 N·m, the total motor torque is about 159 N·m, which is below the 238.8 N·m rated torque of a 37 kW, 1480 rpm motor ($9550 \times 37/1480$). The drive current limit and available torque are sufficient with margin.

If the ramp is made too short, the required torque exceeds the current limit, and the drive either extends the ramp automatically (if current limit control is active) or trips on overcurrent.

**Acceleration time checklist**

- Compute the torque needed from inertia and load torque.
- Confirm the drive and motor can deliver it (current limit, overload capacity).
- Add margin, since inertia and friction estimates are often inaccurate.
- Verify by measuring current during the ramp.

#### Deceleration and Regeneration

During deceleration, the motor frequency drops faster than the rotor speed falls, so the motor operates above synchronous speed and acts as a generator. A diode-rectifier front end cannot return that energy to the supply, so the DC bus voltage rises.

The kinetic energy released is:

$$E = \tfrac{1}{2}\,J\,\omega^2$$

Some energy is lost in the motor, drive, and mechanics, but the remainder raises the bus voltage unless it is absorbed.

| Method | Description | Notes |
| --- | --- | --- |
| Lengthen deceleration time | Slows the rate of energy return | Simplest, longer stop |
| Overvoltage controller (bus regulation) | Drive extends deceleration or raises frequency to keep the DC bus below its limit | Common, name varies by manufacturer. Can cause unexpected stop times. |
| Flux braking (overexcitation) | Increases flux to raise motor losses | Heats the motor, limited braking torque |
| DC injection braking | Applies DC to the stator for a standing field | Works at low speed, concentrates heat in the motor |
| Braking chopper and resistor | Dissipates energy as heat in a resistor across the bus | Common for cyclic and high-inertia loads |
| Common DC bus | Shares regenerated energy between drives | Needs fusing and precharge design |
| Regenerative or active front end | Returns energy to the supply | Higher cost, best for continuous regeneration |

**Braking resistor sizing (summary)**

$$R \approx \frac{V_{brk}^2}{P_{peak}}$$

where $V_{brk}$ is the chopper turn-on voltage and $P_{peak}$ is the peak braking power. The resistor value must be above the drive's minimum allowed resistance, and the resistor's energy rating must cover the braking duty. Fit a thermal protection contact on the resistor. [Verify chopper threshold and minimum resistance in the drive manual.]

**Example**

A 15 kW motor system with $J = 0.5$ kg·m² decelerates from 1480 rpm to a stop in 5 s.

- $E = 0.5 \times 0.5 \times 155^2 \approx 6.0$ kJ.
- Average braking power over the ramp is about $6000/5 = 1.2$ kW, and the peak at the start of a linear deceleration is roughly twice that, 2.4 kW.
- With $V_{brk} \approx 780$ V (typical of some 400 V class drives [drive-specific]), $R \approx 780^2/2400 \approx 253\ \Omega$.
- If the stop occurs once per minute, the average resistor power is about $6000/60 = 100$ W.

#### S-Curve (Jerk-Limited) Ramps

A linear ramp has a constant acceleration, so acceleration changes instantly at the start and end of the ramp. That produces a step in torque (a jerk) that excites mechanical resonance, spills liquid, or stresses couplings. An **S-curve** ramp rounds the start and end, so acceleration builds smoothly.

| Parameter | Effect |
| --- | --- |
| S-curve time (or percent) at start of ramp | Smooths the initial acceleration |
| S-curve time (or percent) at end of ramp | Smooths the approach to the target speed |
| Total ramp time | Increases with the amount of rounding (in many drives) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" font-family="sans-serif" font-size="11">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Linear and S-Curve Ramp Profiles (svg_diagram)</text>
<g stroke="currentColor" stroke-opacity="0.2" stroke-width="1">
<line x1="70" y1="60" x2="620" y2="60" />
<line x1="70" y1="180" x2="620" y2="180" />
<line x1="253.3" y1="60" x2="253.3" y2="300" />
<line x1="436.7" y1="60" x2="436.7" y2="300" />
<line x1="620" y1="60" x2="620" y2="300" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="70" y1="300" x2="620" y2="300" />
<line x1="70" y1="300" x2="70" y2="60" />
</g>
<polyline fill="none" stroke="#1565c0" stroke-width="2.5" points="70,300 436.7,60 620,60" />
<polyline fill="none" stroke="#c62828" stroke-width="2.5" points="70,300 95,296 130,282 175,254 253.3,210 330,166 380,112 415,76 436.7,64 470,60 620,60" />
<g fill="currentColor" text-anchor="middle">
<text x="70" y="318">0</text>
<text x="253.3" y="318">Ramp time / 2</text>
<text x="436.7" y="318">Ramp time</text>
<text x="620" y="318">Time</text>
<text x="345" y="345">Time (arbitrary units)</text>
</g>
<g fill="currentColor" text-anchor="end">
<text x="62" y="304">0</text>
<text x="62" y="184">50%</text>
<text x="62" y="64">100%</text>
</g>
<text x="16" y="180" text-anchor="middle" fill="currentColor" transform="rotate(-90 16 180)">Output frequency (% of reference)</text>
<line x1="470" y1="240" x2="500" y2="240" stroke="#1565c0" stroke-width="2.5" />
<text x="506" y="244" fill="currentColor">Linear ramp</text>
<line x1="470" y1="262" x2="500" y2="262" stroke="#c62828" stroke-width="2.5" />
<text x="506" y="266" fill="currentColor">S-curve ramp</text>
</svg>

The peak acceleration of an S-curve is higher than that of a linear ramp with the same total time (because the middle section is steeper), so the torque demand at mid-ramp is higher. If the motor or drive is torque-limited, the achievable total time lengthens.

#### Ramp Behaviours and Interactions

| Parameter or behaviour | Description | Typical use or caution |
| --- | --- | --- |
| Separate ramp sets (ramp 1, ramp 2) | Two acceleration/deceleration pairs, selected by input or frequency threshold | Fast ramp for jog, slow ramp for normal operation |
| Ramp switch-over frequency | Automatically changes ramp above a frequency | Different ramp at low and high speed |
| Quick-stop (emergency) ramp | Dedicated fast deceleration time | Not a safety function unless implemented as certified SS1 |
| Ramp hold | Freezes output frequency | Used in some positioning |
| Ramp bypass or zero ramp | Reference followed instantly | Dangerous for high-inertia loads, may cause overcurrent |
| Ramp following with process PID | PID output passes through ramps | Slow ramps reduce PID response, so tune accordingly |
| Current limit during ramp | Drive extends ramp to stay inside current limit | Convenient, but ramps become unpredictable |
| Automatic ramp extension (overvoltage controller) | Lengthens deceleration to hold bus voltage | Stop times vary with load |

**Ramp and PLC timing**

The PLC changes the reference, and the drive then ramps. A PLC supervision timer (for example "speed reached" timeout) must be longer than the **longest configured ramp** (and any automatic ramp extension). Otherwise the PLC raises a false fault.

---

### Starting, Stopping, and Restart Behaviour

#### Start Modes

| Start mode | Description | Notes |
| --- | --- | --- |
| Normal start | Output begins at the minimum frequency (or at zero) and ramps up | Standard |
| DC injection or pre-magnetisation before start | Builds flux (and may hold the shaft) before ramping | Improves breakaway torque in vector modes |
| Flying start (speed search or catch-on-the-fly) | The drive detects the spinning motor speed and starts from there | Used for fans that windmill, or after a brief power loss. Without it, starting into a spinning motor can cause overcurrent. |
| Mechanical brake release sequencing | Drive controls brake output and starts torque before release | Needed for hoists. Use certified functions for safety-related brakes. |

#### Stop Modes

| Stop mode | Behaviour | Notes |
| --- | --- | --- |
| Ramp stop | Decelerates to zero using the deceleration ramp | Default. Subject to regeneration limits. |
| Coast stop | Output is disabled, and the motor coasts to rest | Stop time depends on inertia and friction. Appropriate where a controlled stop is not needed. |
| DC brake stop | Ramp down, then DC injection to stop quickly | High motor heating if used often |
| Quick stop | Fast ramp, then stop | Only a safety function if implemented as SS1 with certified hardware |
| Stop with holding (zero-speed hold) | Holds shaft at zero speed with torque | Time-limited by motor heating |

A reduced or zero-speed hold is not a mechanical brake, so mechanical brakes are required for suspended loads.

#### Restart and Fault Recovery

| Parameter | Description | Caution |
| --- | --- | --- |
| Restart after power loss | Automatically restarts when power returns if the run command is still present | A hazard if people could be exposed to unexpected motion. Standards for machinery restrict automatic restart. |
| Automatic fault reset (auto-reset) | The drive attempts to reset and restart after selected faults, with a delay and a maximum number of attempts | Use only for faults where repeated restart cannot cause damage or hazards. Do not use for short circuit or ground fault faults. |
| Restart delay | Minimum time before the drive accepts a new start | Protects the motor and mechanics, allows flux to decay |
| Ride-through (kinetic buffering) | Uses load inertia to keep the DC bus up during short supply dips | Output frequency is reduced to draw energy from the load |
| Minimum power-off time | Required interval between power cycles | The precharge circuit can wear with repeated cycling |

**Two-wire versus three-wire control**

- **Two-wire:** a maintained signal holds run. The drive can restart automatically when a fault is cleared or power returns, if the signal is still present.
- **Three-wire:** a momentary start with a stop in series and a seal-in (latch). A new start action is needed after an interruption.

Restart behaviour is governed by machine safety standards (for example NFPA 79 and IEC 60204-1). [Verify applicable clauses and editions.]

---

### Current, Torque, and Power Limits

| Parameter | Description | Guidance |
| --- | --- | --- |
| Output current limit | Maximum motor current, as percent of motor or drive rating | Set below the drive overload rating and above the load demand. Too low limits acceleration and can stall the motor. |
| Torque limit (motoring and generating) | Maximum torque in each direction (vector modes) | Protects mechanics. Set the generating limit according to braking capacity. |
| Power limit | Maximum shaft power | Protects supply or generator |
| Overload class or duty | Normal duty (light) or heavy duty (high overload) | Select to match the load. The same hardware typically has a higher kW rating in normal duty. |
| Stall prevention | Reduces frequency or extends the ramp when current limit is reached | Avoids overcurrent trips, but can slow the process |
| Switching (carrier) frequency | PWM frequency | Higher values reduce noise but add heat, derating, and EMI |

**Duty ratings**

Many drives define **normal duty** (light overload, for example 110% for 60 s, for fans and pumps) and **heavy duty** (for example 150% for 60 s, for conveyors, compressors, and extruders). [Typical values only. Verify the drive datasheet and IEC 61800-2.]

**Carrier frequency trade-off**

| Carrier frequency | Effect |
| --- | --- |
| Lower (for example 2 to 4 kHz) | Less heat and EMI, audible noise, higher current ripple |
| Higher (for example 8 to 16 kHz) | Quieter, smoother current, more heat and derating, higher EMI |

---

### Motor Protection Parameters

The drive has an electronic motor thermal model based on measured current, often with speed-dependent derating.

| Parameter | Description |
| --- | --- |
| Motor rated current | Reference current for the thermal model |
| Thermal time constant or overload class | Defines the trip curve |
| Low-speed derating | Reduces allowed current at low speed for self-cooled motors |
| Motor temperature sensor type | PTC, KTY, or Pt100 |
| Sensor alarm and trip thresholds | Temperature levels |
| Stall and locked-rotor protection | Trips when current is high with no speed |
| Output phase loss detection | Detects an open motor lead |
| Ground fault protection | Detects current to earth |
| Underload detection | Detects low current (broken coupling, dry pump) |

The thermal model only sees current. It cannot detect blocked ventilation or high ambient temperature, so use direct temperature sensors on critical motors. NEC 430.126 addresses motor overtemperature protection for adjustable-speed-drive systems. [Verify the code edition.]

---

### References, Command Sources, and Scaling

#### Control Source and Reference Source

Most drives allow the run command source and the speed reference source to be selected independently.

| Selection | Options |
| --- | --- |
| Command source (start, stop, reset, direction) | Keypad (Local), terminals, fieldbus, PLC via process data |
| Reference source (speed or frequency) | Keypad, analog input 1 or 2, preset speeds, fieldbus, motor potentiometer, PID output |
| Local/Remote switching | Keypad key, digital input, or fieldbus bit |

A frequent commissioning problem is that the drive is in Local or has the wrong source selected, so it ignores the PLC.

#### Analog Input Scaling

For a 4 to 20 mA or 0 to 10 V input, the drive converts the signal to a frequency using a minimum and maximum mapping:

$$f_{ref} = f_{min,map} + \frac{x - x_{min}}{x_{max} - x_{min}}\left(f_{max,map} - f_{min,map}\right)$$

where $x$ is the input signal.

**Example**

A 4 to 20 mA input maps 0 to 50 Hz. A signal of 12 mA gives $(12 - 4)/(20 - 4) = 0.5$, so a reference of 25 Hz.

| Analog setting | Description |
| --- | --- |
| Signal type and range | Voltage or current, 0 to 10 V, 2 to 10 V, 0 to 20 mA, 4 to 20 mA |
| Filter time | Smooths noise. Too long slows response. |
| Loss-of-signal action | Behaviour if a 4 to 20 mA signal drops below about 3.5 mA (stop, hold, or go to a preset speed) |
| Deadband and offset | Removes small noise near zero |
| Inversion | Reverses the mapping |

Use the loss-of-signal setting with 4 to 20 mA references, since a broken wire otherwise produces a zero reference that may or may not be the safe state for the process.

#### Fieldbus Reference Scaling

Fieldbus process data usually uses a **control word** and a **status word**, plus a reference and an actual value. Scaling is profile-specific. For example, in PROFIdrive the standard speed setpoint is normalised so that hexadecimal 4000 (decimal 16384) corresponds to 100% of the reference speed. Other product families use different scalings (for example a value in 0.01 Hz units). [Verify the scaling and bit layout in the drive manual or profile document.]

**Example**

A drive reference of 100% corresponds to 50 Hz, and the raw reference scale is 16384 for 100%. A target of 35 Hz gives $35/50 \times 16384 = 11469$.

#### Digital Input Functions

| Function | Description |
| --- | --- |
| Run forward, run reverse | Direction and run |
| Stop | Stops the drive (in three-wire control) |
| Enable (run enable) | Permits operation. Opening it stops or disables the drive per the drive setting. |
| Reset | Clears faults |
| Preset speed select | Binary-coded selection of stored speeds |
| Jog | Runs at the jog frequency |
| Ramp set select | Chooses among ramp sets |
| External fault | Allows an external device to trip the drive |
| Motor potentiometer up and down | Raises or lowers the reference |
| Parameter set select | Chooses a motor or drive data set |
| Local/Remote select | Switches control source |

**Preset speed example**

Three digital inputs select among up to 7 stored speeds (plus zero):

| DI3 | DI2 | DI1 | Selected speed |
| --- | --- | --- | --- |
| 0 | 0 | 0 | Reference from the normal source |
| 0 | 0 | 1 | Preset 1 |
| 0 | 1 | 0 | Preset 2 |
| 0 | 1 | 1 | Preset 3 |
| 1 | 0 | 0 | Preset 4 |
| 1 | 0 | 1 | Preset 5 |
| 1 | 1 | 0 | Preset 6 |
| 1 | 1 | 1 | Preset 7 |

The mapping is an illustration of binary coding. Specific drives differ in how input combinations map to presets.

#### Output Signals

| Output | Typical use |
| --- | --- |
| Relay or transistor: ready, running, fault, warning, at speed | PLC feedback |
| Analog output: frequency, current, torque, power, process value | Metering |
| Brake control | Mechanical brake sequencing |
| Motor temperature warning | Early alarm |

---

### Fieldbus Configuration Parameters

| Parameter | Description |
| --- | --- |
| Protocol selection | PROFINET, EtherNet/IP, Modbus TCP or RTU, PROFIBUS DP, CANopen, EtherCAT, BACnet |
| Address or IP settings | Node address, IP address, subnet mask, device name |
| Process data (cyclic) mapping | Which parameters are placed in the cyclic input and output data |
| Communication loss time and action | How long without valid data before the drive reacts, and what it does (stop, hold last reference, preset speed, fault) |
| Control word and status word profile | Selects the standard profile or a vendor-specific profile |
| Acyclic parameter access | Reading and writing parameters during operation or commissioning |
| Local override | Keypad control takes precedence over the network in an emergency |

**Watchdog behaviour**

The drive must respond safely if the PLC stops, the cable is broken, or the network fails. Set the communication loss time slightly longer than the longest normal gap in cyclic data, and choose an action that is safe for the process. Keep a hardwired path for emergency stop, since network control does not provide a safety function.

**Parameter write cautions**

- Writing parameters through acyclic services during operation can wear non-volatile memory if done repeatedly. Use cyclic reference data for values that change often.
- Writing a parameter that requires the drive to be stopped may be rejected.
- Mixing acyclic writes with a control word that changes mode (for example switching Local/Remote) can produce unexpected behaviour. Sequence them.

---

### Parameter Documentation and Verification

A recommended practice is to keep a **parameter record** (a controlled document or exported file) for every drive, and to verify the live parameters against it after commissioning, after any drive replacement, and after firmware updates.

| Record item | Description |
| --- | --- |
| Drive identity | Model, serial number, firmware version, option modules |
| Motor identity | Nameplate data and photographs |
| Parameter list | Every changed parameter with number, name, value, and unit |
| Autotune results | Measured values and the date |
| Tuning notes | Reason for changes, for example ramp lengthened to avoid bus overvoltage |
| Backup file | Exported parameter file and its checksum or date |
| Test results | Measured current, ramp times, temperatures |

#### Structured Text Function Block: Parameter Verification

The following IEC 61131-3 function block compares a set of parameter values read from a drive (through acyclic fieldbus access, handled elsewhere in the PLC program) against the expected values, with a per-item tolerance. It reports a mismatch count and the index of the first mismatch. It is a supervisory aid. The mechanism for reading parameters from the drive is platform- and vendor-specific, and it is not shown here.

```iecst
FUNCTION_BLOCK FB_VfdParamVerify
VAR_INPUT
    i_xExecute      : BOOL;                      // Start a verification pass (rising edge)
    i_iCount        : INT := 8;                  // Number of items in use (1 to 16)
    i_arrExpected   : ARRAY[1..16] OF REAL;      // Expected values in engineering units
    i_arrActual     : ARRAY[1..16] OF REAL;      // Values read from the drive, same units
    i_arrTolerance  : ARRAY[1..16] OF REAL;      // Allowed absolute deviation per item
    i_arrValid      : ARRAY[1..16] OF BOOL;      // TRUE when the read value is valid
    i_tReadTimeout  : TIME := T#5S;              // Time allowed for all values to become valid
END_VAR

VAR_OUTPUT
    o_xBusy         : BOOL;
    o_xDone         : BOOL;
    o_xMatch        : BOOL;                      // TRUE when all items match
    o_xTimeout      : BOOL;                      // Values did not become valid in time
    o_iMismatchCnt  : INT;                       // Number of mismatching items
    o_iFirstMismatch: INT;                       // Index of the first mismatch, 0 if none
END_VAR

VAR
    fbExec          : R_TRIG;
    tonRead         : TON;
    xRunning        : BOOL;
    iIdx            : INT;
    iCnt            : INT;
    iCount          : INT;
    xAllValid       : BOOL;
END_VAR

fbExec(CLK := i_xExecute);

// Limit the item count to the array size
iCount := LIMIT(1, i_iCount, 16);

// Start a new pass
IF fbExec.Q THEN
    xRunning         := TRUE;
    o_xDone          := FALSE;
    o_xMatch         := FALSE;
    o_xTimeout       := FALSE;
    o_iMismatchCnt   := 0;
    o_iFirstMismatch := 0;
END_IF;

// All values valid?
xAllValid := TRUE;
FOR iIdx := 1 TO iCount DO
    IF NOT i_arrValid[iIdx] THEN
        xAllValid := FALSE;
    END_IF;
END_FOR;

// Timeout supervision while a pass is running and values are not yet valid
tonRead(IN := xRunning AND NOT xAllValid, PT := i_tReadTimeout);

IF xRunning THEN
    IF xAllValid THEN
        iCnt := 0;
        FOR iIdx := 1 TO iCount DO
            IF ABS(i_arrActual[iIdx] - i_arrExpected[iIdx]) > i_arrTolerance[iIdx] THEN
                iCnt := iCnt + 1;
                IF o_iFirstMismatch = 0 THEN
                    o_iFirstMismatch := iIdx;
                END_IF;
            END_IF;
        END_FOR;
        o_iMismatchCnt := iCnt;
        o_xMatch       := (iCnt = 0);
        o_xDone        := TRUE;
        xRunning       := FALSE;
    ELSIF tonRead.Q THEN
        o_xTimeout := TRUE;
        o_xDone    := TRUE;
        xRunning   := FALSE;
    END_IF;
END_IF;

o_xBusy := xRunning;
END_FUNCTION_BLOCK
```

**Example**

Verify that the commissioned acceleration time (index 1, expected 12.0 s, tolerance 0.05 s), deceleration time (index 2, expected 20.0 s, tolerance 0.05 s), maximum frequency (index 3, expected 50.0 Hz, tolerance 0.01 Hz), and motor rated current (index 4, expected 69.0 A, tolerance 0.1 A) match the drive:

```iecst
VAR
    fbVerify    : FB_VfdParamVerify;
    xCheckBtn   : BOOL;
END_VAR

// One-time initialisation (for example on first scan)
fbVerify.i_arrExpected[1] := 12.0;  fbVerify.i_arrTolerance[1] := 0.05;
fbVerify.i_arrExpected[2] := 20.0;  fbVerify.i_arrTolerance[2] := 0.05;
fbVerify.i_arrExpected[3] := 50.0;  fbVerify.i_arrTolerance[3] := 0.01;
fbVerify.i_arrExpected[4] := 69.0;  fbVerify.i_arrTolerance[4] := 0.1;

// Values written by the acyclic read routine (vendor-specific)
// fbVerify.i_arrActual[n] and fbVerify.i_arrValid[n] are updated elsewhere

fbVerify(i_xExecute := xCheckBtn, i_iCount := 4);
// Use fbVerify.o_xMatch, o_iMismatchCnt, o_iFirstMismatch on the HMI
```

**Design notes**

- Assigning to `FB_*` input arrays from outside the block (as shown) is supported on many IEC 61131-3 runtimes, but some platforms require arrays to be passed through `VAR_IN_OUT` or as structures. [Platform-dependent.]
- Convert all values to common engineering units before comparison. A raw register scaled in 0.01 Hz units must be divided by 100 first.
- Verification detects drift or an unauthorised change, but it does not undo it. The restore action should be a deliberate step.

---

### Ramp and Mode Interaction in PLC Control

The PLC supplies a reference and a run command. The drive performs the ramps. The following sequence shows how the main elements interact.

```mermaid
sequenceDiagram
    participant PLC
    participant Drive
    participant Motor
    PLC->>Drive: Reference = 40 Hz, Run = 1
    Drive->>Drive: Check ready, enable, STO healthy, no fault
    Drive->>Drive: Pre-magnetise (vector modes)
    Drive->>Motor: Output ramps up at acceleration rate
    Drive-->>PLC: Status: Running, Accelerating
    Note over Drive: Current limit may extend the ramp
    Drive-->>PLC: Status: At setpoint
    PLC->>Drive: Reference = 20 Hz
    Drive->>Motor: Output ramps down at deceleration rate
    Note over Drive: DC bus rises, overvoltage controller or chopper acts
    PLC->>Drive: Run = 0
    Drive->>Motor: Ramp stop to zero, or coast, per stop mode
    Drive-->>PLC: Status: Stopped, Ready
```

#### Typical Starting Values for Common Loads

These are illustrative starting points, not recommended settings. Final values must come from measurements during commissioning. [Inference: typical values vary by manufacturer, motor, and application.]

| Load | Control mode | Accel ramp | Decel ramp | Other points |
| --- | --- | --- | --- | --- |
| Centrifugal fan (low inertia) | V/Hz square-law or linear | 10 to 30 s | 10 to 30 s | Flying start if the fan windmills. Skip resonant frequencies. |
| High-inertia fan | V/Hz or sensorless vector | 30 to 120 s | 60 to 180 s | Check braking, current limit, and thermal duty. |
| Centrifugal pump | V/Hz square-law, or PID | 5 to 15 s | 5 to 15 s | Match decel to check-valve closure. Avoid water hammer. |
| Conveyor | V/Hz with slip comp, or sensorless vector | 3 to 10 s | 3 to 10 s | Use S-curve to avoid product shifting. Constant torque. |
| Mixer | Sensorless vector | 5 to 20 s | 5 to 20 s | Torque limit to protect the shaft. |
| Compressor (screw) | V/Hz or vector | Per manufacturer | Per manufacturer | Follow the compressor maker's minimum speed. |
| Hoist or crane | Closed-loop vector | 2 to 10 s | 2 to 10 s | Brake sequencing and certified safety required. |
| Centrifuge | Vector, with braking | Long | Long | Regeneration is significant. Use resistor or regenerative unit. |

---

### Commissioning Workflow

1. **Inspect the installation:** supply voltage, earthing, motor cable shield terminations, terminal torque, safety circuit and STO wiring.
2. **Load a baseline:** reset to factory defaults or load the suitable application macro, and record the firmware version.
3. **Enter motor data** from the nameplate, matching the actual connection. Select the control mode.
4. **Run autotune** per the procedure above, and store the results.
5. **Check rotation direction** with a short, low-speed jog. Swap two motor leads or change the phase sequence parameter if reversed.
6. **Set limits:** minimum and maximum frequency, current limit, torque limit, and carrier frequency.
7. **Set ramps:** start from conservative values computed from inertia and load. Test and tune. Add S-curve if needed.
8. **Configure braking:** overvoltage controller, chopper and resistor data, or regenerative setting.
9. **Configure protection:** motor thermal model, PTC/RTD, phase loss, stall, and underload.
10. **Configure references and I/O:** command and reference sources, analog scaling, digital input functions, outputs, and fieldbus mapping with the watchdog action.
11. **Test under load:** record current during acceleration and at speed, DC bus voltage during deceleration, drive and motor temperatures, and any noise or resonance. Add skip frequencies where needed.
12. **Test failure modes:** loss of reference, loss of communications, emergency stop, STO, and restart after power loss.
13. **Record and back up** the full parameter set, and issue the parameter record.

Perform live testing only under the site's electrical safety procedures. After removing power, wait for the DC bus capacitors to discharge (time on the drive label) and confirm that voltage is absent before working inside the drive or on motor cables.

---

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Overcurrent during acceleration | Ramp too short, boost too high, wrong motor data, jammed load, short circuit | Lengthen the ramp, reduce boost, verify motor data and autotune, uncouple and test, test the insulation |
| Overcurrent at constant speed | Load change, mechanical jam, ground fault, winding fault, damaged power module | Measure current, inspect mechanics, insulation tests, test the drive with the motor disconnected |
| DC bus overvoltage on deceleration | Deceleration too short, high inertia, overhauling load, no resistor, high supply voltage | Lengthen the deceleration, enable the overvoltage controller, fit or resize the resistor, check the chopper |
| DC bus undervoltage | Supply sag, phase loss, loose connection, precharge fault | Measure the supply under load, check fuses and terminals, review ride-through |
| Drive overtemperature | High ambient, blocked heatsink, fan failure, high carrier frequency, overload | Clean, check airflow, lower the carrier frequency, derate, replace fans |
| Motor overload trip | Wrong rated current parameter, real overload, low-speed overheating, unbalance | Verify the parameter against the nameplate, measure current, check cooling and sensors |
| Motor hunts or oscillates | V/Hz instability at light load, wrong motor data, excessive slip compensation or gain, resonance | Run autotune, reduce slip compensation or boost, adjust speed-loop gains, add skip frequency |
| Speed does not match the reference | Scaling mismatch, analog offset, min/max limits, wrong source, no slip compensation | Check Local/Remote, scaling, analog measurement, limits |
| Drive ready but will not run | Run source wrong, enable open, STO active, interlock, reference zero, start inhibited by restart delay | Check status word bits, command sources, safety circuit, terminal states |
| Poor low-speed torque | Boost too low, wrong motor data, V/Hz mode, current limit too low | Increase boost slightly, run autotune, use vector mode, raise the current limit |
| Motor stalls at start | Load torque exceeds available torque, current limit too low, ramp too short | Compute torque demand, raise the limit, lengthen the ramp, use vector control |
| Overshoot or jerk at ramp end | No S-curve, speed loop tuning | Add S-curve end time, adjust the speed loop |
| Drive stops during deceleration | Overvoltage controller holding, bus fault, current limit | Check the status, extend the ramp, add a braking resistor |
| Communications loss fault | Cable fault, termination, address conflict, PLC stopped | Check the network LEDs, termination, configuration, watchdog setting |
| Parameter change not accepted | Drive running, parameter locked, wrong access level, out-of-range value | Stop the drive, check access level and range, check the units |
| Parameters reset after power cycle | Change not saved to non-volatile memory, or a macro or default load occurred | Save explicitly, confirm the stored values |

---

### Best Practices and Common Mistakes

**Key Points**

- Enter nameplate data accurately (including the actual star or delta connection) and run autotune before tuning.
- Compute ramp times from inertia and available torque, then verify against measured current and DC bus voltage.
- Plan for regeneration early. Choose among longer ramps, an overvoltage controller, a braking resistor, and a regenerative unit.
- Use S-curve ramps where jerk matters, and recognise that they increase peak acceleration torque for a given total time.
- Select **direct** or **reverse** acting correctly when using the built-in PID controller.
- Do not rely on minimum frequency as a stop. Use the run command or enable input.
- Keep PLC supervision timers longer than the longest drive ramp and any automatic ramp extension.
- Choose the **loss-of-signal** and **communication-loss** actions deliberately. The default may not be safe for the process.
- Avoid automatic restart where it creates a hazard, and restrict auto-reset to faults where repeated restart is safe.
- Do not use the input contactor for routine start and stop, because the precharge circuit has limited cycle life. Use the drive's run command.
- Do not open an output contactor while the drive is running unless the drive supports it.
- Keep emergency stop and safety functions hardwired through certified safety devices, and use STO or SS1 where required.
- Do not write parameters cyclically to non-volatile memory.
- Record every change, keep an exported backup, and verify settings after firmware updates or replacement.

---

### Standards and Reference Documents

- IEC 61800-2: adjustable speed electrical power drive systems, general requirements and rating specifications for low-voltage AC drives.
- IEC 61800-3: EMC requirements and specific test methods.
- IEC 61800-5-1: safety requirements, electrical, thermal, and energy.
- IEC 61800-5-2: functional safety requirements (STO, SS1, SS2, SLS, and related functions).
- IEC 61800-7: generic interface and use of profiles for power drive systems (for example PROFIdrive and CiA 402 mappings).
- IEC 60034-25: guidance on AC motors specifically designed for converter supply.
- NEMA MG 1 Parts 30 and 31: motors on adjustable-frequency controls, and definite-purpose inverter-fed motors.
- NFPA 70 (NEC) Article 430, including the part on adjustable-speed drive systems.
- NFPA 79 and IEC 60204-1: electrical equipment of industrial machinery, including restart and stop requirements.
- ISO 13849-1 and IEC 62061: safety-related control system design.
- IEC 61131-3: PLC programming languages, referenced for the function block above.

Editions, local amendments, and the authority having jurisdiction determine binding requirements for a given installation.

---

**Conclusion**

VFD performance and safety depend on parameters that describe the motor, select the control mode, shape the ramps, and define limits, protections, and the interface to the PLC. Accurate motor data and autotune underpin every mode, and the choice between V/Hz, sensorless vector, closed-loop vector, torque, and PID control follows from the speed range, torque demand, and accuracy required. Ramps are bounded by available acceleration torque and by how much regenerated energy the DC bus, braking resistor, or regenerative unit can absorb, so they are best computed from inertia and verified by measurement. Source selection, scaling, watchdog, restart, and stop-mode parameters determine how the drive behaves when the PLC, the network, or the supply misbehaves, and these should be chosen deliberately. Documenting and verifying the parameter set keeps the drive reproducible across replacement and firmware changes, while the drive's internal protections and the hardwired safety functions remain primary.

**Related Topics**

- Variable Frequency Drive Principles
- Motor Protection and Thermal Overloads
- Soft Starters
- Vector Control and Field-Oriented Control Theory
- Braking Resistors, Regenerative Drives, and Common DC Bus Systems
- Fieldbus Drive Profiles (PROFIdrive, CiA 402, EtherNet/IP Drive Profile)
- Safe Torque Off and Safety Functions for Drives
- PID Process Control Using Drive-Embedded Controllers
- Harmonics Mitigation and IEEE 519 Compliance
- Motor Insulation, dv/dt Filters, and Reflected-Wave Phenomena
- Servo Drives and Motion Control
- VFD Energy Efficiency and Fan/Pump System Optimisation