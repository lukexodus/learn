## Variable Frequency Drive Operating Principles


A variable frequency drive (VFD), also called an adjustable frequency drive (AFD), adjustable speed drive (ASD), or inverter, controls the speed and torque of an AC induction (or synchronous) motor by varying the frequency and voltage of the power supplied to it. In PLC-based automation, VFDs are the primary interface between a controller's digital or analog outputs (or fieldbus commands) and the mechanical motion of pumps, fans, conveyors, mixers, compressors, and hoists.

### Fundamental Motor Theory

#### Synchronous Speed

An AC induction motor's rotating magnetic field turns at the synchronous speed, determined by supply frequency and the number of stator poles:

$$N_s = \frac{120 \cdot f}{P}$$

Where:

- $N_s$ = synchronous speed (RPM)
- $f$ = supply frequency (Hz)
- $P$ = number of poles

**Example:** A 4-pole motor at 60 Hz has $N_s = \frac{120 \times 60}{4} = 1800$ RPM. At 30 Hz it has $N_s = 900$ RPM.

#### Slip

The rotor of an induction motor always turns slightly slower than the field. This difference is called slip:

$$s = \frac{N_s - N_r}{N_s}$$

Where $N_r$ is the actual rotor speed. Typical full-load slip is 2–6%. A 4-pole, 60 Hz motor with a nameplate speed of 1750 RPM has $s = \frac{1800 - 1750}{1800} \approx 2.8\%$.

#### Torque and Flux

Motor flux is proportional to the ratio of voltage to frequency:

$$\Phi \propto \frac{V}{f}$$

If frequency is lowered while voltage stays constant, flux rises, the iron core saturates, magnetizing current climbs, and the motor overheats. If voltage is held proportionally to frequency, flux (and therefore available torque) stays approximately constant. This is the basis of the **V/Hz (volts per hertz)** principle.

### Internal Architecture

A standard voltage-source VFD contains three power stages plus a control section.

```mermaid
flowchart LR
    A[AC Mains 3-phase or 1-phase, fixed V and f] --> B[Rectifier Converter AC to DC]
    B --> C[DC Bus Capacitors and optional choke]
    C --> D[Inverter IGBT bridge PWM]
    D --> E[AC Motor variable V and f]
    F[Control Board Microprocessor] --> D
    G[PLC Commands and Setpoints] --> F
    H[Feedback Current sensors Encoder] --> F
    C -.voltage monitor.-> F
    E -.current and speed.-> H
```

#### Stage 1: Rectifier (Converter)

The rectifier converts incoming fixed-frequency AC to DC.

- **Diode bridge (6-pulse):** Most common. Uncontrolled, low cost, non-regenerative. Generates characteristic harmonics at the 5th, 7th, 11th, and 13th orders.
- **12-pulse / 18-pulse:** Uses phase-shifting transformers to cancel low-order harmonics.
- **Active front end (AFE):** Uses IGBTs on the input side. Enables regeneration back to the grid and low harmonic distortion.

For a 480 V AC line-to-line supply, the unloaded DC bus voltage approximates:

$$V_{DC} \approx 1.35 \times V_{LL}$$

Result: $1.35 \times 480 \approx 648$ V DC (peak-related values near $\sqrt{2} \times 480 \approx 679$ V can be observed at light load).

#### Stage 2: DC Bus

The DC bus stores energy and smooths ripple.

- **Bulk capacitors** smooth the rectified voltage.
- **DC link choke** (optional) reduces input current harmonics and ripple.
- **Pre-charge circuit** limits inrush current into the empty capacitors at power-up.
- **Brake chopper/resistor** (optional) dissipates regenerative energy during deceleration (see the braking section).

#### Stage 3: Inverter

The inverter recreates a three-phase AC output from the DC bus using six switching devices (typically IGBTs, with anti-parallel freewheeling diodes) in a three-leg bridge. Each leg connects one motor phase to either the positive or negative DC rail.

The output is not a true sine wave. It is a train of high-frequency voltage pulses whose average value over time approximates a sine wave.

#### Control Section

A microprocessor or DSP handles:

- Speed/frequency reference processing
- PWM pattern generation
- Current and voltage measurement
- Protection logic (overcurrent, overvoltage, undervoltage, overtemperature, ground fault)
- Communication with the PLC (digital I/O, analog I/O, fieldbus)
- Parameter storage and keypad/display

### Pulse Width Modulation (PWM)

PWM controls the effective output voltage and frequency by switching the inverter transistors on and off at a high carrier frequency (typically 2–16 kHz, drive-dependent).

#### Sinusoidal PWM

A low-frequency sinusoidal reference (at the desired output frequency) is compared against a high-frequency triangular carrier wave. When the reference exceeds the carrier, the upper switch in a leg turns on; otherwise the lower switch turns on.

- **Output frequency** = frequency of the reference sine wave
- **Output voltage (fundamental)** = proportional to the modulation index $m = \frac{V_{ref}}{V_{carrier}}$
- **Switching frequency** = carrier frequency

The motor's inductance filters the pulse train so the current approximates a sine wave.

#### Space Vector PWM (SVPM/SVPWM)

Widely used in modern drives, this method treats the three-phase voltages as a rotating vector and selects switching states to synthesize it. It yields approximately 15% higher DC bus utilization than sinusoidal PWM and lower harmonic distortion.

#### Carrier Frequency Trade-offs

| Higher carrier frequency | Lower carrier frequency |
| --- | --- |
| Quieter motor noise | Audible whine |
| Smoother current waveform | More current ripple |
| Higher switching losses in the drive | Lower drive heating |
| Reduced drive output current capability (derating) | Full current capability |
| Greater cable-reflection and EMI concerns | Reduced EMI |

**Key Points**

- Carrier frequency is typically adjustable through a drive parameter.
- Derating curves in the manufacturer's manual specify how much output current is permitted at each carrier frequency and ambient temperature.

### Control Methods

#### V/Hz (Scalar) Control

The simplest method: the drive maintains a fixed ratio between output voltage and frequency, defined by a V/Hz curve.

- **Linear V/Hz:** Constant torque loads (conveyors, positive displacement pumps).
- **Square-law (quadratic) V/Hz:** Variable torque loads (centrifugal fans and pumps), where load torque varies with the square of speed.
- **Custom multi-point curve:** User-defined points.
- **Torque boost (voltage boost):** Raises voltage at low frequencies to compensate for stator resistance drop, improving starting torque.

Scalar control is open-loop with respect to speed. It does not measure shaft speed, so speed regulation is approximately equal to the motor's slip (roughly 1–3% error), and it offers limited torque response at low speeds.

**Best for:** Fans, pumps, general conveyors, multi-motor operation from a single drive, and applications not needing tight speed regulation.

#### Sensorless Vector Control (Open-Loop Vector)

The drive uses a mathematical motor model and measured currents to estimate rotor flux and torque, then controls these separately.

- Decomposes stator current into a **flux-producing component ($I_d$)** and a **torque-producing component ($I_q$)** in a rotating reference frame (Park/Clarke transformations).
- Requires accurate motor parameters (stator resistance, leakage inductance, magnetizing inductance), usually obtained by an **autotune** procedure.
- Provides good torque at low speeds (commonly down to roughly 1–3 Hz, drive-dependent) and faster dynamic response than scalar control.

#### Closed-Loop Vector (Flux Vector) Control

An encoder or resolver supplies actual rotor speed and position to the drive.

- Full torque available down to zero speed
- Speed regulation typically within 0.01–0.1%
- Torque control mode possible
- Fast dynamic response

**Best for:** Hoists, cranes, winders/unwinders, extruders, and precision positioning.

#### Direct Torque Control (DTC)

Some manufacturers use DTC, which selects inverter switching states directly from hysteresis controllers on torque and flux error, without a PWM modulator. [Inference] It generally offers very fast torque response, though relative performance versus field-oriented control depends on the vendor implementation.

#### Comparison of Control Methods

| Feature | V/Hz | Sensorless Vector | Closed-Loop Vector |
| --- | --- | --- | --- |
| Feedback device | None | None | Encoder/resolver |
| Speed accuracy | ~1–3% | ~0.5–1% | ~0.01–0.1% |
| Low-speed torque | Limited | Good | Full at 0 RPM |
| Motor tuning needed | Minimal | Autotune | Autotune |
| Cost/complexity | Lowest | Moderate | Highest |

*Figures are representative; consult manufacturer datasheets since actual performance varies by drive and motor.*

### Operating Regions

```mermaid
flowchart LR
    A[0 Hz to Base Frequency: Constant Torque Region V rises with f, flux constant] --> B[Base Frequency 60 Hz: Voltage reaches maximum]
    B --> C[Above Base Frequency: Constant Power Region V fixed, flux weakens, torque falls as 1/f]
```

#### Constant Torque Region (Below Base Speed)

From 0 Hz up to the base (nameplate) frequency, voltage increases in proportion to frequency, so flux and available torque are approximately constant. Power increases linearly with speed:

$$P = \frac{T \cdot N}{9550}$$

Where $P$ is in kW, $T$ in N·m, and $N$ in RPM.

#### Constant Power Region (Field Weakening)

Above base frequency, output voltage saturates at the maximum the DC bus can supply. Flux falls as $\frac{1}{f}$, so available torque falls roughly as $\frac{1}{f}$ while power remains approximately constant. The motor's mechanical speed limit and breakdown torque limit the usable range.

#### Low-Speed Cooling Concern

A standard TEFC (totally enclosed fan-cooled) motor's shaft-mounted fan slows with the motor, reducing cooling at low speed. For continuous constant-torque operation at low speeds, options include derating, a separately powered blower (forced ventilation), or an inverter-duty motor.

### Load Types and Energy Savings

#### Variable Torque Loads (Centrifugal Pumps and Fans)

The affinity laws relate speed to flow, head/pressure, and power:

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1}, \quad \frac{H_2}{H_1} = \left(\frac{N_2}{N_1}\right)^2, \quad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^3$$

**Example:** Reducing fan speed to 80% of full speed cuts flow to 80%, but power to $0.8^3 = 0.512$, roughly 51% of full-speed power. This cubic relationship is why VFDs are widely used for energy savings on HVAC and water systems, compared with throttling or damper control.

#### Constant Torque Loads

Conveyors, extruders, and positive displacement pumps require roughly the same torque at all speeds. Power scales linearly with speed, so energy savings are proportionally smaller.

#### Constant Power Loads

Machine tool spindles and winders require torque that decreases as speed increases.

### Acceleration, Deceleration, and Stopping

#### Ramp Profiles

- **Acceleration time:** Time to go from 0 Hz to maximum frequency (or base frequency, depending on drive convention).
- **Deceleration time:** Time to ramp down.
- **S-curve ramps:** Rounded start and end of the ramp reduces mechanical jerk on fragile loads or belt conveyors.

If acceleration is too fast, the drive can hit its current limit or trip on overcurrent. If deceleration is too fast on a high-inertia load, the motor becomes a generator and the DC bus voltage rises, potentially causing an overvoltage trip.

#### Stop Methods

| Method | Behavior |
| --- | --- |
| Ramp to stop | Controlled deceleration using the decel ramp |
| Coast to stop | Output disabled; the motor freewheels |
| DC injection braking | DC current injected in stator windings to create a holding/braking torque |
| Flux braking | Increased motor flux dissipates energy in motor losses |

#### Regenerative Energy and Braking

When a load overhauls the motor (decelerating high inertia, lowering a hoist), energy flows back into the DC bus.

- **Dynamic braking:** A brake chopper (an IGBT) switches a braking resistor across the DC bus when voltage exceeds a threshold. Energy is dissipated as heat.
- **Regenerative (four-quadrant) drive:** An active front end returns energy to the AC supply.
- **DC bus sharing:** Multiple drives share a common DC bus so one drive's regeneration feeds another's motoring.
- **Overvoltage controller/ramp extension:** The drive automatically extends decel time to avoid an overvoltage trip.

### Four-Quadrant Operation

| Quadrant | Speed direction | Torque direction | Mode |
| --- | --- | --- | --- |
| I | Forward | Forward | Forward motoring |
| II | Forward | Reverse | Forward braking (regenerating) |
| III | Reverse | Reverse | Reverse motoring |
| IV | Reverse | Forward | Reverse braking (regenerating) |

A standard diode-front-end VFD operates in quadrants I and III (motoring) and dissipates braking energy in a resistor for II and IV, unless equipped with regeneration hardware.

### Motor Current, Power, and Sizing Relationships

- Size the drive by **rated output current** (amperes), not only by horsepower or kW, because motor full-load current varies with design and voltage.
- Drive rating must cover the motor's full-load current at the required duty (normal duty vs. heavy duty ratings differ in overload capacity, commonly 110% for 60 s vs. 150% for 60 s; [Inference] exact ratings vary by manufacturer).
- Altitude above roughly 1000 m and high ambient temperature require derating.

Three-phase electrical power for the motor:

$$P = \sqrt{3} \cdot V_{LL} \cdot I_L \cdot \cos\phi \cdot \eta$$

(for mechanical output power, where $\eta$ is efficiency and $\cos\phi$ is power factor).

### Motor Nameplate Parameters Required by the Drive

The drive must be programmed with:

- Rated voltage
- Rated current (FLA)
- Rated frequency (base frequency)
- Rated speed (RPM), used to compute slip
- Rated power (kW or HP)
- Power factor (some drives)
- Number of poles (computed or entered)

Incorrect nameplate data is a common cause of poor torque performance and nuisance trips.

### Protection Functions

- **Overcurrent / short-circuit:** Instantaneous and time-based
- **Overload (electronic thermal, I²t):** Emulates a thermal overload relay
- **DC bus overvoltage:** Typically regeneration-related
- **DC bus undervoltage / phase loss**
- **Ground fault**
- **Drive heatsink overtemperature**
- **Motor thermistor / PTC input**
- **Stall prevention:** Limits current during acceleration or load surges
- **Output phase loss**

Each fault typically latches until reset (via keypad, digital input, or fieldbus command) and is stored in a fault history log.

### Power Quality and Installation Effects

#### Input Harmonics

The non-linear rectifier draws current in pulses, causing current harmonics. Mitigation options:

- AC line reactor (commonly 3–5% impedance)
- DC link choke
- Passive or active harmonic filters
- 12/18-pulse or AFE drives

#### Output-Side Effects

PWM switching produces fast voltage edges (high $\frac{dv}{dt}$) that can lead to:

- **Reflected wave (voltage doubling)** on long motor cables, stressing motor insulation
- **Bearing currents** from common-mode voltage
- **Electromagnetic interference (EMI)**

Mitigation: output reactors, dv/dt filters, sine filters, inverter-duty (NEMA MG1 Part 31 or IEC 60034-25) motors, shaft grounding rings, shielded VFD-rated cable, and proper 360° shield termination.

**Key Points**

- Cable length limits vary by drive and cable type; consult the manufacturer's guidance.
- Keep motor cabling physically separated from control and signal wiring.
- Bond the drive, motor, and cable shields to a common low-impedance ground.

### PLC-to-VFD Interface Principles

The PLC does not power the motor; it commands the VFD. Common interface methods:

#### Hardwired I/O

- **Digital outputs (PLC → VFD):** Run/stop, forward/reverse, fault reset, preset speed selects
- **Analog output (PLC → VFD):** 0–10 V or 4–20 mA speed reference
- **Digital inputs (VFD → PLC):** Running, fault, at-speed, ready
- **Analog input (VFD → PLC):** Output frequency, current, or torque feedback (4–20 mA/0–10 V)

#### Fieldbus / Industrial Ethernet

Modbus RTU/TCP, EtherNet/IP, PROFINET, PROFIBUS, DeviceNet, CANopen, or EtherCAT (protocol availability depends on the drive and optional communication cards). A typical cyclic exchange includes:

- **Control word** (start, stop, direction, reset, mode bits) and **speed reference** from PLC to drive
- **Status word** and **actual speed/current** from drive to PLC
- Acyclic access to parameters for configuration and diagnostics

#### Example: Speed Scaling for an Analog Reference

Given a 4–20 mA reference mapped to 0–60 Hz, the frequency is:

$$f = 60 \times \frac{I - 4}{16}$$

At $I = 12$ mA: $f = 60 \times \frac{8}{16} = 30$ Hz.

#### Example: Structured Text Control Logic

```iecst
// Simple VFD command logic with fault interlock
VFD_Run_Cmd   := Start_PB AND NOT Stop_PB AND NOT VFD_Fault AND E_Stop_OK;
VFD_Fwd_Cmd   := Direction_Fwd;
VFD_Rev_Cmd   := NOT Direction_Fwd;

// Scale operator setpoint (0-100 %) to raw analog output (0-27648 for a typical Siemens-style module)
Speed_Raw := REAL_TO_INT(Speed_Setpoint_Pct * 276.48);

// Limit range
IF Speed_Raw > 27648 THEN Speed_Raw := 27648; END_IF;
IF Speed_Raw < 0 THEN Speed_Raw := 0; END_IF;

VFD_Speed_Ref_AO := Speed_Raw;

// Fault latch with manual reset
IF VFD_Fault_DI THEN
    VFD_Fault := TRUE;
END_IF;
IF Reset_PB AND NOT VFD_Fault_DI THEN
    VFD_Fault := FALSE;
END_IF;
```

*Raw analog range (e.g., 27648, 32767, or 0–65535) depends on the PLC platform and module configuration.*

**Output:** The drive runs at the commanded percentage of its configured maximum frequency while permissives are satisfied, and it stops when a fault or stop condition is present.

### Key Drive Parameters (Typical Names)

| Parameter | Purpose |
| --- | --- |
| Minimum / maximum frequency | Limits output range |
| Acceleration / deceleration time | Ramp control |
| Control mode | V/Hz, sensorless vector, closed-loop vector |
| Base frequency and voltage | Define V/Hz curve breakpoint |
| Torque boost | Low-speed voltage compensation |
| Carrier (switching) frequency | Noise vs. heating |
| Current limit | Max output current |
| Motor overload setting | Thermal protection |
| Skip (jump) frequencies | Avoid mechanical resonance bands |
| Start/stop mode | Ramp, coast, DC brake |
| Command source | Terminal, keypad, or fieldbus |
| Reference source | Analog input, preset, or network |
| Autotune | Measure motor parameters |

Parameter names and numbering differ across manufacturers.

### Common Faults and Troubleshooting

| Symptom / Fault | Likely Causes |
| --- | --- |
| Overcurrent on acceleration | Ramp too short, motor undersized, wrong V/Hz boost, mechanical binding |
| Overvoltage on deceleration | Ramp too short for load inertia, missing brake resistor |
| Undervoltage | Supply sag, phase loss, blown input fuse |
| Overtemperature | Blocked cooling, excessive carrier frequency, high ambient |
| Motor overload | Overloaded motor, low-speed operation without adequate cooling, incorrect nameplate entry |
| Ground fault | Damaged motor or cable insulation, moisture |
| Erratic speed reference | Poor analog wiring, missing shield, ground loop, incorrect scaling |
| Motor won't start with no fault | Enable/permissive input open, command source wrong, safe-torque-off (STO) circuit open |

### Safety Considerations

- **Safe Torque Off (STO):** A hardware-based safety function that removes the drive's ability to produce torque. Certified to standards such as IEC 61800-5-2 (SIL/PL ratings vary by product).
- Wait for the DC bus capacitors to discharge (per manufacturer's label, often several minutes) before servicing.
- Do not use the drive's output contactors for routine switching while running, since opening under load may damage the inverter (behavior varies; follow manufacturer guidance).
- Follow lockout/tagout (LOTO) procedures and local electrical codes.

### Conclusion

A VFD operates by rectifying fixed-frequency AC into DC, storing it on a DC bus, and using a PWM-controlled IGBT inverter to synthesize variable-frequency, variable-voltage AC. By varying frequency, it sets synchronous speed, and by maintaining an appropriate voltage-to-frequency relationship (V/Hz, vector, or DTC), it preserves motor flux and torque. Understanding constant-torque and constant-power regions, regeneration, harmonics, and the PLC command interface allows correct drive selection, tuning, and integration.

**Related Topics**

- VFD parameter configuration and commissioning
- V/Hz vs. vector vs. servo control comparison
- Motor selection and inverter-duty motors
- PLC-to-VFD fieldbus integration (Modbus, EtherNet/IP, PROFINET)
- Analog signal scaling and wiring practices
- Braking resistors and regenerative drives
- Harmonic mitigation and EMC installation
- Safe Torque Off and drive safety functions
- Servo drives and motion control principles
- VFD fault diagnostics and preventive maintenance