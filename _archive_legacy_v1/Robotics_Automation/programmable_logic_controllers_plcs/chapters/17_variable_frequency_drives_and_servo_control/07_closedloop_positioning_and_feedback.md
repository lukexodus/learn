## Closed-Loop Positioning and Feedback


Closed-loop positioning is a control strategy in which a controller continuously compares a commanded position against a measured position and drives the actuator to reduce the difference (the error) toward zero. The measurement comes from a feedback device such as an incremental encoder, absolute encoder, resolver, linear scale, or potentiometer. In PLC-based automation, closed-loop positioning is implemented by servo drives, stepper drives with encoders, VFDs with positioning options, hydraulic and pneumatic servo valves, and dedicated motion or positioning modules. Compared with open-loop positioning (where the controller assumes the actuator followed the command), closed-loop positioning detects and corrects lost motion, load disturbances, and mechanical wear effects, and provides a basis for fault detection.

Parameter names, ratings, interface options, and behaviors vary by manufacturer, model, and firmware. The concepts below are vendor-neutral; confirm exact details in the specific controller, drive, and feedback device documentation.

### Open-Loop versus Closed-Loop Positioning

```mermaid
flowchart LR
    subgraph OpenLoop[Open-Loop]
        A1[Command] --> B1[Drive] --> C1[Motor] --> D1[Load]
    end
    subgraph ClosedLoop[Closed-Loop]
        A2[Command] --> S((Sum)) --> B2[Controller] --> C2[Drive] --> D2[Motor] --> E2[Load]
        E2 --> F2[Feedback Device]
        F2 -.measured position.-> S
    end
```

| Feature | Open-loop (for example, standard stepper) | Closed-loop |
| --- | --- | --- |
| Feedback | None | Encoder, resolver, linear scale |
| Lost-step / lost-motion detection | No | Yes |
| Disturbance rejection | None | Active correction |
| Position accuracy | Depends on load staying within torque margin | Determined by feedback resolution, mechanics, and tuning |
| Efficiency and heat | Full current often applied constantly | Current adjusts to load (drive dependent) |
| Cost and complexity | Lower | Higher |
| Typical use | Light loads, predictable duty | Precision, variable loads, high dynamics |

**Key Points**

- Closed-loop control can only correct what the feedback device can observe. Errors between the feedback device and the load (backlash, compliance, belt stretch) remain uncorrected unless feedback is taken at the load.
- The feedback device provides both position information for the outer loop and, in servo systems, commutation and velocity information for the inner loops.

### Closed-Loop Control Fundamentals

#### Basic Feedback Loop

The error is the difference between the reference and the measured value:

$$e(t) = r(t) - y(t)$$

Where $r(t)$ is the commanded (reference) position and $y(t)$ is the measured position. The controller output is computed from the error, commonly with proportional-integral-derivative (PID) action:

$$u(t) = K_p \, e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

#### Cascaded Loop Structure in Servo Positioning

Servo systems typically nest three loops. The inner loops respond faster than the outer loops.

```mermaid
flowchart LR
    A[Position Command] --> B((Sum))
    PF[Position Feedback] -.-> B
    B --> C[Position Controller Kpp plus Feed-forward]
    C --> D((Sum))
    VF[Velocity Feedback] -.-> D
    D --> E[Velocity Controller PI]
    E --> F((Sum))
    CF[Current Feedback] -.-> F
    F --> G[Current Controller PI]
    G --> H[PWM Inverter]
    H --> I[Motor]
    I --> J[Mechanical Load]
    J --> PF
    I --> VF
    I --> CF
```

| Loop | Regulated variable | Typical update rate | Relative bandwidth |
| --- | --- | --- | --- |
| Current (torque) | Motor current | Tens of microseconds | Highest |
| Velocity | Shaft speed | About 60–250 µs | Intermediate |
| Position | Shaft or load position | About 125 µs to a few ms | Lowest |

*Values are representative and vary by drive and controller.*

**Key Points**

- Tune from the inside out: current loop, then velocity loop, then position loop.
- [Inference] A bandwidth separation of roughly 3–10× between successive loops is commonly used as a rule of thumb.

#### Position Loop Behavior

With a proportional position loop $K_{pp}$ (units of s⁻¹), the velocity command is:

$$\omega_{cmd} = K_{pp} \, e_p$$

If the velocity loop is much faster than the position loop, the position loop behaves approximately as a first-order system with time constant:

$$\tau_p = \frac{1}{K_{pp}}$$

The steady-state following error during constant velocity motion without feed-forward is:

$$e_{ss} = \frac{v}{K_{pp}}$$

**Example:** At $v = 200$ mm/s and $K_{pp} = 40$ s⁻¹, $e_{ss} = \frac{200}{40} = 5$ mm. With a 50 s⁻¹ gain and 100 rad/s velocity, the error is 2 rad.

#### Feed-Forward Control

Feed-forward adds terms based on the known profile so the feedback controller only handles residual error.

$$\omega_{cmd} = K_{pp} \, e_p + K_{vff} \, \dot{\theta}_{ref}$$



$$T_{cmd} = T_{fb} + K_{aff} \, \ddot{\theta}_{ref} + T_{friction,comp}$$

- **Velocity feed-forward ($K_{vff}$):** Reduces following error at constant velocity; a value near 100% (or 1.0) can nearly eliminate steady-state following error if velocity loop response is ideal.
- **Acceleration feed-forward ($K_{aff}$):** Approximates $J_{total}$ to supply the acceleration torque directly.
- **Friction compensation:** Adds torque to overcome Coulomb friction, improving low-speed and reversal accuracy.

**Key Points**

- Excessive feed-forward can cause overshoot and instability if the model is inaccurate.
- Feed-forward acts on the reference, so it does not change loop stability directly, but it affects the shape of the response.

### Feedback Device Types

#### Incremental Encoders

Output quadrature pulses on channels A and B (90° apart) and an optional index (Z) pulse once per revolution.

$$\text{Counts per rev} = 4 \times PPR \quad (\text{x4 quadrature decoding})$$



$$\text{Angular resolution} = \frac{360°}{4 \times PPR}$$

**Example:** A 2500 PPR encoder gives 10,000 counts/rev, so each count is $0.036°$.

Direction is determined by the phase relationship between A and B. Position is tracked by up/down counting from a known starting point, so homing is required after power-up unless absolute feedback or position retention is used.

Speed from pulse frequency $f_p$ (per channel):

$$N\ [\text{RPM}] = \frac{60 \, f_p}{PPR}$$

Or, if counting all quadrature edges at rate $f_{count}$:

$$N\ [\text{RPM}] = \frac{60 \, f_{count}}{4 \cdot PPR}$$

**Maximum frequency check:**

$$f_{p,max} = \frac{PPR \times N_{max}}{60}$$

**Example:** A 2500 PPR encoder at 3000 RPM produces $f_p = \frac{2500 \times 3000}{60} = 125{,}000$ Hz per channel, or 500 kHz quadrature edge rate. The receiving counter input must support this rate.

#### Absolute Encoders

Report the position at power-up without homing.

- **Single-turn:** Absolute position within one revolution.
- **Multi-turn:** Additionally tracks revolutions (battery-backed counter, gear train, or Wiegand-effect energy harvesting, depending on the design).
- **Interfaces:** Parallel, SSI, BiSS-C, EnDat, Hiperface, and vendor-specific serial protocols; some networked variants (CANopen, PROFINET, EtherNet/IP).

A single-turn absolute encoder with $n$ bits resolves $2^n$ positions per revolution:

$$\text{Resolution} = \frac{360°}{2^n}$$

**Example:** A 17-bit encoder resolves $2^{17} = 131{,}072$ positions per revolution, or about $0.00275°$ per step.

#### Sin/Cos (Analog) Encoders

Provide sinusoidal signals (commonly about 1 Vpp) per period. The drive interpolates within each signal period using an analog-to-digital conversion and arctangent computation:

$$\theta_{interp} = \arctan\left(\frac{V_{sin}}{V_{cos}}\right)$$

The effective resolution can reach thousands of steps per line, giving smooth velocity feedback at low speeds.

#### Resolvers

A resolver is an electromagnetic rotary transformer excited by an AC reference. Its two output windings carry amplitude-modulated sine and cosine envelopes from which a resolver-to-digital converter derives absolute angle within one electrical revolution (single-turn absolute for a single-pole-pair resolver). Resolvers are very robust against temperature, shock, and contamination, with moderate resolution.

#### Linear Scales and Optical Encoders

Measure linear displacement directly, for example glass scales with fine grating pitch, or magnetic tape scales. Output formats include incremental quadrature (TTL or 1 Vpp) and absolute serial protocols. Direct linear measurement removes leadscrew and coupling errors from the feedback path.

#### Hall Effect Sensors

Three digital sensors provide six commutation sectors per electrical revolution and are used for BLDC commutation or as a coarse backup for encoder commutation.

#### Potentiometers, LVDTs, and Magnetostrictive Sensors

- **Potentiometers:** Simple and low-cost analog position measurement; limited life and resolution.
- **LVDT/RVDT:** Non-contact inductive sensors with high accuracy and long life.
- **Magnetostrictive transducers:** Measure absolute position via ultrasonic strain pulse timing; widely used in hydraulic cylinders.

#### Comparison of Feedback Devices

| Device | Resolution | Absolute? | Robustness | Typical use |
| --- | --- | --- | --- | --- |
| Incremental encoder | Medium to high | No | Moderate | General servo and positioning |
| Sin/Cos encoder | Very high with interpolation | No (or absolute serial variants) | Moderate | Precision axes, smooth low-speed motion |
| Absolute serial encoder | High | Yes | Moderate | Multi-axis machines, no homing needed |
| Resolver | Moderate | Single-turn | Very high | Harsh environments, high temperature |
| Linear scale | Very high | Incremental or absolute | Moderate | Direct load position measurement |
| Potentiometer | Low to moderate | Yes | Low | Simple position indication |
| LVDT / magnetostrictive | High | Yes | High | Hydraulics, industrial machinery |

### Resolution, Accuracy, and Repeatability

These terms are distinct and are often confused:

| Term | Definition |
| --- | --- |
| Resolution | Smallest increment the feedback can report |
| Accuracy | Deviation between reported and true position |
| Repeatability | Ability to return to the same position under identical conditions |
| Precision (system) | Combined effect of resolution, accuracy, mechanics, and control |

#### Feedback Resolution in Engineering Units

For a leadscrew of pitch $p$ (mm/rev) and encoder counts per motor revolution $C$ with gear ratio $N$ (motor turns per screw turn):

$$\text{Resolution} = \frac{p}{N \cdot C}$$

**Example:** A 10 mm pitch screw, direct drive ($N = 1$), 10,000 counts/rev: resolution $= \frac{10}{10000} = 0.001$ mm per count.

#### Required Resolution

A common design guideline is to select feedback resolution several times finer than the required positioning tolerance, so quantization does not limit accuracy or velocity smoothness. [Inference] Ratios of 4–10× are often used, but requirements depend on application and drive interpolation.

**Example:** For a tolerance of ±0.01 mm on a 10 mm pitch screw, required counts per revolution are at least $\frac{10}{0.01} = 1000$, and a 10× margin suggests about 10,000 counts per revolution.

### Position Quantization and Velocity Estimation

Velocity computed from encoder counts has quantization noise. Two common methods:

| Method | Principle | Best at |
| --- | --- | --- |
| Frequency (M method) | Count pulses over a fixed time window | High speeds |
| Period (T method) | Measure time between pulses | Low speeds |
| Combined (M/T method) | Counts pulses over a window aligned to pulse edges with precise timing | Wide speed range |

The velocity resolution for the M method with sample time $T_s$:

$$\Delta \omega = \frac{2\pi}{C \cdot T_s}$$

Where $C$ is counts per revolution.

**Example:** With $C = 10{,}000$ and $T_s = 1$ ms, $\Delta \omega = \frac{2\pi}{10000 \times 0.001} \approx 0.628$ rad/s (about 6 RPM). Low-resolution feedback therefore produces noisy velocity and requires filtering or observers, which add delay.

**Key Points**

- Low encoder resolution can limit the achievable velocity loop gain and low-speed smoothness.
- Sin/cos interpolation and high-resolution serial encoders greatly reduce quantization effects.

### Feedback Placement: Motor-Side versus Load-Side

#### Single-Loop (Semi-Closed) Control

Feedback mounted on the motor shaft. The loop closes around the motor, and transmission errors are outside the loop.

- Simpler and more stable.
- Cannot correct backlash, torsional windup, screw pitch error, or thermal growth.

#### Dual-Loop (Fully Closed) Control

Uses motor-mounted feedback for velocity and commutation and a second load-side device (for example, a linear scale) for position.

```mermaid
flowchart LR
    A[Position Command] --> B((Sum))
    LF[Load-side Feedback: Linear Scale] -.-> B
    B --> C[Position Controller]
    C --> D[Velocity Controller]
    MF[Motor-side Encoder] -.velocity and commutation.-> D
    D --> E[Current Controller and Inverter]
    E --> F[Motor]
    F --> G[Transmission: Screw, Belt, Gearbox]
    G --> H[Load]
    H --> LF
    F --> MF
```

- Improves accuracy because the position loop measures the true load position.
- Compliance and backlash in the transmission lie inside the position loop and can cause instability or limit cycling if the gains are too high.
- Some drives blend motor and load feedback (for example, a low-frequency load-position component and high-frequency motor-velocity component) to improve damping.

| Aspect | Semi-closed | Fully closed (dual-loop) |
| --- | --- | --- |
| Accuracy at load | Limited by mechanics | High |
| Stability | Easier | More demanding |
| Cost | Lower | Higher (extra sensor, cabling, interface) |
| Typical use | General machinery | Machine tools, precision stages |

### Commutation Feedback and Initialization

For permanent magnet synchronous motors, the drive must know the rotor electrical angle.

- **Absolute encoder or resolver:** Provides rotor position directly; a commutation offset (electrical angle between encoder zero and magnet axis) is set at commissioning.
- **Incremental encoder with Hall sensors:** Hall states provide coarse initial angle, refined by the encoder after index detection.
- **Incremental encoder without Hall sensors:** Requires an automatic phasing (commutation search) routine at each power-up or first enable, which can cause small motion.

The electrical angle relates to mechanical angle by:

$$\theta_e = p \cdot \theta_m$$

Where $p$ is the number of pole pairs.

**Key Points**

- Incorrect commutation offset reduces torque per amp and can cause runaway if the sign is wrong.
- Motors driven with phasing routines need free space to move slightly during initialization; vertical axes require brake or safety consideration.

### Absolute Position Retention and Homing

#### Homing with Incremental Feedback

Common homing methods:

- Limit switch
- Home (reference) sensor
- Sensor plus index (Z) pulse for improved repeatability
- Hard stop (torque or current detection)
- Set-position (assign a coordinate at the current location)

```mermaid
flowchart TD
    A[Start Homing] --> B[Move toward home sensor at search speed]
    B --> C{Sensor triggered?}
    C -- No --> B
    C -- Yes --> D[Reverse slowly off the sensor]
    D --> E[Detect encoder index pulse]
    E --> F[Latch position and set origin]
    F --> G[Apply home offset]
    G --> H[Homing complete]
```

Approach the sensor at low speed to reduce latching-delay error. The position error from sensor detection delay $t_d$ at speed $v$ is:

$$\Delta x = v \cdot t_d$$

**Example:** With $v = 10$ mm/s and $t_d = 1$ ms, $\Delta x = 0.01$ mm. Using an index pulse (latched by hardware) removes most of this uncertainty.

#### Absolute Encoders and Battery Backup

Multi-turn absolute encoders retain position through power loss (battery or mechanical/Wiegand methods), avoiding routine homing. Requirements:

- Verify battery condition and set alarms for low battery.
- Confirm behavior if the motor moves while power is off (a brake, gearbox, or mechanical design may prevent this).
- Record the encoder-to-machine offset after mechanical changes.
- Re-reference (recalibrate) after encoder or motor replacement, or after mechanical adjustment.

### Position Capture (Touch Probe and Registration)

Hardware latching of position on an external trigger avoids scan-time uncertainty.

| Feature | Description |
| --- | --- |
| Touch probe / position latch | Position is captured on the edge of a digital input or the encoder index |
| Application | Registration mark correction, product detection, measurement, homing |
| Timing | Latch timing is set by drive or module hardware, typically microsecond-class (hardware dependent) |

The position error from a delayed (software-sampled) event is:

$$\Delta x = v \cdot t_{delay}$$

Using hardware capture makes $t_{delay}$ small and repeatable rather than dependent on the PLC scan time.

### PLC Interfacing to Feedback and Positioning

#### Integration Architectures

| Architecture | Feedback connected to | PLC role |
| --- | --- | --- |
| Drive-based servo | Servo drive | Sends targets or profiles over network, drive closes loops |
| Controller-based servo | Servo drive (via network), position loop in controller | Controller closes position loop, drive runs velocity or torque mode |
| PLC high-speed counter | PLC counter module | PLC reads encoder counts directly, commands a VFD or valve |
| Positioning module | Dedicated module | Module runs closed-loop positioning, PLC issues commands |
| VFD with encoder card | VFD option card | Drive runs speed or simple position control with encoder |

#### High-Speed Counter Configuration

When the PLC reads an encoder directly, configure:

- **Counting mode:** x1, x2, or x4 quadrature; up/down; pulse/direction
- **Input filter:** Balance noise immunity against maximum frequency
- **Preset and reset:** Using index or an external input
- **Comparison outputs:** Trigger outputs at set counts
- **Overflow handling:** 32-bit counters wrap at $2^{32}$ counts

The maximum measurable rate is limited by the module; the required rate must satisfy:

$$f_{required} = \frac{4 \cdot PPR \cdot N_{max}}{60} \leq f_{counter,max}$$

**Example:** A 1024 PPR encoder at 1800 RPM in x4 mode requires $\frac{4 \times 1024 \times 1800}{60} = 122{,}880$ counts per second.

#### Scaling Counts to Engineering Units

$$\text{Position}_{mm} = \frac{\text{Counts}}{\text{Counts per mm}}$$

```iecst
VAR
    Raw_Counts      : DINT;      // From high-speed counter
    Counts_Per_MM   : REAL := 1000.0;
    Position_MM     : REAL;
    Target_MM       : REAL := 250.0;
    Error_MM        : REAL;
    In_Position     : BOOL;
    Tolerance_MM    : REAL := 0.05;
END_VAR

Position_MM := DINT_TO_REAL(Raw_Counts) / Counts_Per_MM;
Error_MM    := Target_MM - Position_MM;
In_Position := ABS(Error_MM) <= Tolerance_MM;
```

**Output:** When the position is within 0.05 mm of the target, `In_Position` becomes TRUE.

#### In-Position and Settling Logic

Motion completion is typically defined by an in-position window and a settling time, not just by the profile ending.

```iecst
VAR
    InPos_Timer : TON;
    Settled     : BOOL;
END_VAR

InPos_Timer(IN := In_Position, PT := T#50ms);
Settled := InPos_Timer.Q;
```

A short settle-time requirement avoids declaring the move complete during momentary passes through the window.

#### Structured Text Example: Simple PLC-Closed Position Loop with a VFD Speed Reference

This pattern (PLC closing a position loop by commanding a drive speed) suits low-performance positioning only; it is limited by scan time and drive response.

```iecst
VAR
    Position_MM   : REAL;
    Target_MM     : REAL;
    Kp            : REAL := 2.0;      // (mm/s) per mm
    V_Max         : REAL := 100.0;    // mm/s
    V_Min_Creep   : REAL := 2.0;      // mm/s
    Deadband_MM   : REAL := 0.1;
    Error_MM      : REAL;
    V_Cmd         : REAL;
    Run_Enable    : BOOL;
END_VAR

Error_MM := Target_MM - Position_MM;

IF Run_Enable AND ABS(Error_MM) > Deadband_MM THEN
    V_Cmd := Kp * Error_MM;

    // Saturate
    IF V_Cmd > V_Max THEN V_Cmd := V_Max; END_IF;
    IF V_Cmd < -V_Max THEN V_Cmd := -V_Max; END_IF;

    // Minimum creep speed so the drive actually moves near the target
    IF ABS(V_Cmd) < V_Min_Creep THEN
        IF V_Cmd >= 0.0 THEN V_Cmd := V_Min_Creep; ELSE V_Cmd := -V_Min_Creep; END_IF;
    END_IF;
ELSE
    V_Cmd := 0.0;
END_IF;
```

**Output:** The commanded speed is proportional to distance from the target, saturates at `V_Max`, and drops to zero inside the deadband. The result is a simple approach curve; performance depends on the PLC scan, drive ramp settings, and mechanical backlash.

### Tuning and Stability

#### Tuning Procedure

1. Verify feedback polarity, scaling, and direction with the motor uncoupled or at very low speed.
2. Set current and torque limits conservatively.
3. Confirm the current loop (usually factory-tuned or set by motor data).
4. Increase velocity loop proportional gain until oscillation or audible noise begins, then reduce it (commonly by about half).
5. Add integral action to remove steady-state velocity error without overshoot.
6. Increase position loop proportional gain for a fast, well-damped response.
7. Add velocity and acceleration feed-forward to reduce following error.
8. Apply notch or low-pass filters at identified mechanical resonances.
9. Verify performance under all load and temperature conditions, and record step responses.

#### Effects of Gain and Filter Choices

| Change | Effect |
| --- | --- |
| Higher position gain | Lower following error, more overshoot risk |
| Higher velocity gain | Stiffer response, more noise sensitivity |
| Higher integral gain | Better disturbance rejection, higher overshoot and windup risk |
| Feedback filtering | Less noise, more phase lag |
| Notch filter | Suppresses resonance, minor phase effect |
| Feed-forward | Lower tracking error without direct stability effect |

#### Integrator Windup and Anti-Windup

When the actuator saturates (for example, current limit), the integrator can continue accumulating error and cause large overshoot when the actuator recovers. Drives and controllers commonly include anti-windup measures such as integrator clamping or back-calculation.

#### Stability Metrics

- **Phase margin:** Commonly 45°–60° is targeted for well-damped behavior. [Inference] Practical targets depend on the application.
- **Gain margin:** Indicates how much gain can increase before instability.
- **Bandwidth:** The frequency at which the closed-loop response falls to −3 dB, limited by delay, resonance, and sampling.

**Key Points**

- Delay in the feedback path (filtering, network latency, sampling) reduces phase margin and limits achievable bandwidth.
- A mechanical resonance within the loop bandwidth must be attenuated or the gains lowered.

### Following Error, Tracking, and Settling

Following error is the instantaneous difference between commanded and actual position:

$$e_f(t) = \theta_{cmd}(t) - \theta_{act}(t)$$

| Quantity | Description |
| --- | --- |
| Following (tracking) error | Error during motion |
| Position error at standstill | Residual error after move |
| Settling time | Time after the profile ends until error remains within the in-position window |
| Overshoot | Peak excursion beyond target |
| Steady-state error | Error after transients decay (theoretically zero with integral action, apart from friction or quantization) |

#### Following Error Supervision

- Set a **maximum following error** window that faults the axis if exceeded, detecting jams, feedback loss, or profiles beyond motor capability.
- Use tighter limits at standstill if supported.
- Some drives allow a warning threshold below the fault threshold.

### Sources of Positioning Error

| Source | Description | Mitigation |
| --- | --- | --- |
| Quantization | Finite feedback resolution | Higher resolution or interpolation |
| Backlash | Play in gearbox or coupling | Zero-backlash components, preload, load-side feedback |
| Compliance / windup | Elastic deformation under load | Stiffer couplings, load-side feedback, filtering |
| Screw pitch error | Manufacturing tolerance | Load-side scale, error mapping (pitch compensation) |
| Thermal growth | Expansion of screw, frame | Compensation using temperature sensing, direct scale |
| Friction and stiction | Nonlinear low-speed behavior | Friction compensation, dither, tuning |
| Sensor errors | Encoder eccentricity, signal offset | Quality encoder, calibration, interpolation correction |
| Control latency | Delay between measurement and correction | Faster loops, synchronized cycles |
| Cogging torque | Magnet-stator interaction | Skewed motor design, compensation tables |
| Noise | Electrical interference | Shielding, differential signaling, grounding |

### Feedback Signal Integrity and Wiring

- Use manufacturer-specified feedback cables with shielded twisted pairs.
- Terminate shields properly (360° at connectors or as specified) and avoid random grounding.
- Route feedback cables away from motor power and switching lines; cross at right angles where unavoidable.
- Prefer **differential (RS-422/line driver)** signaling for encoders over single-ended outputs, especially on long runs.
- Observe maximum cable length for the encoder type, frequency, and supply voltage. Supply voltage drop across long cables can degrade signals, and some encoders support sense lines or a wide supply range.
- Provide correct termination for high-speed differential signals where required.
- Avoid splices and unshielded connections.

**Key Points**

- Noise-induced false counts accumulate in incremental systems and appear as gradual position drift, unlike a sudden loss.
- Feedback supervision (for example, quadrature error detection, sin²+cos² amplitude monitoring, serial CRC checks) helps detect degraded signals.

### Feedback Faults and Diagnostics

| Fault | Typical cause | Response |
| --- | --- | --- |
| Encoder cable break / loss | Damaged cable, connector issue | Drive trips; check continuity and connectors |
| Signal amplitude out of range (sin/cos) | Contaminated disc, damaged encoder, poor cabling | Replace or clean encoder, check wiring |
| Quadrature (A/B) error | Simultaneous edge changes from noise or over-speed | Improve shielding, check maximum frequency |
| Serial communication error | Noise, CRC failure, incorrect settings | Verify protocol and clock settings, improve wiring |
| Multi-turn data lost | Battery depleted or disconnected | Replace battery, re-reference position |
| Overspeed | Reversed feedback, tuning instability | Verify polarity and tuning |
| Following error | Mechanical jam, insufficient torque, feedback issue | Inspect mechanics, retune, check limits |
| Commutation error | Incorrect offset, phase order, encoder slip | Repeat commutation setup, check encoder mounting |

### Safety Considerations for Feedback and Positioning

- Feedback devices used for safety functions (for example, Safely Limited Speed, Safe Operating Stop) must be suitably rated and evaluated, often requiring dual-channel or safety-certified encoders. Standard feedback used only for control should not be assumed to meet safety integrity requirements.
- Safety functions defined under IEC 61800-5-2 include STO, SS1, SS2, SOS, SLS, SBC, and SDI. The achievable safety level (SIL or Performance Level) depends on the entire safety chain.
- Vertical axes need holding brakes and load-drop risk evaluation, especially if feedback failure results in loss of torque.
- Runaway detection (comparing motor torque command, speed, and feedback) can be added to detect feedback polarity errors.
- Set hardware and software travel limits independent of the feedback used for control.

### Commissioning Checklist

| Step | Check |
| --- | --- |
| 1 | Verify wiring, shielding, grounding, and safety circuits |
| 2 | Configure feedback type, resolution, and supply voltage in the drive |
| 3 | Confirm feedback direction and counting by moving the shaft manually or jogging at low speed |
| 4 | Verify scaling with a known displacement measured independently |
| 5 | Perform commutation setup or motor identification as required |
| 6 | Set current limits, speed limits, and following error window |
| 7 | Run autotune, then verify stability with step moves |
| 8 | Configure homing, reference offset, and software limits |
| 9 | Test in-position windows and settling times at operating conditions |
| 10 | Test feedback fault behavior (for example, controlled disconnect in a safe condition) |
| 11 | Capture traces of position, velocity, torque, and following error |
| 12 | Back up drive and PLC parameters; record encoder and firmware information |

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| Runaway or overspeed at enable | Reversed feedback polarity, wrong phase order, incorrect commutation offset | Correct polarity, verify wiring order, repeat commutation setup |
| Position drift over time | Noise-induced counts, slipping coupling, incorrect scaling | Improve shielding, tighten coupling, verify scaling |
| Oscillation at standstill (hunting) | Excessive integral gain, backlash, stiction | Reduce integral gain, add deadband or friction compensation |
| High-frequency buzz | Loop gain too high, noisy or low-resolution feedback | Reduce gain, add filters, use higher resolution feedback |
| Low-frequency oscillation | Position loop too aggressive relative to velocity loop | Lower position gain or increase velocity loop bandwidth |
| Large following error in motion | Weak gains, absent feed-forward, insufficient torque | Increase gain, add feed-forward, check torque capacity |
| Poor repeatability | Backlash, insufficient resolution, thermal growth, homing sensor inconsistency | Improve mechanics, use higher resolution or index-based homing |
| Position lost after power cycle | Incremental feedback without homing, multi-turn battery failure | Home at power-up or use absolute feedback with valid backup |
| Move ends but position off target | In-position window too wide, settling not confirmed, scaling error | Tighten window, add settle time, verify scaling |
| Feedback fault trips randomly | Cable damage, EMI, connector contamination | Inspect and replace cable, improve shielding and routing |
| Dual-loop instability | Compliance between motor and load feedback | Reduce load-loop gain, blend feedback, add filtering |
| Unexpected position jumps | Noise on encoder lines, incorrect encoder configuration | Check shielding, PPR settings, and signal quality |

### Best Practices

1. **Choose feedback to match the requirement.** Consider resolution, accuracy, absolute versus incremental, and environmental robustness.
2. **Place feedback where the accuracy is needed.** Use load-side feedback when transmission errors matter.
3. **Keep the loop delay small.** Minimize filtering, network latency, and sample time in the feedback path.
4. **Tune from the inside out,** then validate under real load and temperature.
5. **Use feed-forward** instead of relying only on high loop gains.
6. **Filter resonances specifically** rather than reducing bandwidth globally.
7. **Supervise the loop.** Monitor following error, feedback quality, and position limits.
8. **Protect signal integrity.** Use differential signaling, shielded cables, and separated routing.
9. **Define in-position criteria clearly,** including window and settling time.
10. **Back up and document** scaling, offsets, encoder data, and tuning results.
11. **Treat safety separately.** Use certified components and functions for safety-related feedback.

### Conclusion

Closed-loop positioning uses feedback to continuously measure actual position, compare it with the command, and correct error through cascaded current, velocity, and position loops with optional feed-forward. Performance depends on feedback type and resolution, the location of the sensor (motor-side versus load-side), loop tuning and filtering, mechanical characteristics such as backlash and compliance, and the integrity of the feedback signal. Incremental encoders require homing, absolute encoders retain position with proper backup, resolvers provide ruggedness, and linear scales provide direct load measurement. A well-executed design defines resolution and accuracy needs, verifies scaling and polarity, supervises following error and feedback health, and validates settling and repeatability under real operating conditions. Since parameter names, interfaces, and behaviors differ between manufacturers and firmware versions, the controller, drive, and feedback device documentation are the authoritative sources for exact settings.

**Related Topics**

- Servo motor and drive fundamentals
- Motion control instructions and motion profiles
- Encoder interfaces, protocols, and signal conditioning
- Servo tuning, feed-forward, and notch filters
- Homing methods and absolute encoder referencing
- Dual-loop control and load-side feedback
- High-speed counters and position capture in PLCs
- Stepper motors with closed-loop feedback
- Hydraulic and pneumatic servo positioning
- Safety-rated feedback and safe motion functions
- Backlash, compliance, and resonance in mechanical transmissions
- Positioning diagnostics and preventive maintenance