## Drive Tuning, Homing and Commissioning


### Overview

Commissioning is the structured process of taking a mechanically installed and electrically wired servo or motion axis from first power-up to verified, production-ready performance. It combines **electrical and parameter setup**, **feedback verification**, **control-loop tuning**, **homing (reference) establishment**, **safety function validation**, and **documentation**. **Drive tuning** is the subset concerned with adjusting control-loop gains and filters so the axis tracks commands with acceptable accuracy, speed, stiffness, and stability. **Homing** establishes the relationship between the feedback device's measurement and the machine's physical coordinate frame.

**Key Points**

- A servo drive typically implements a **cascaded control structure**: an inner current (torque) loop, a middle velocity loop, and an outer position loop. Tuning proceeds from the innermost loop outward, because each outer loop assumes the inner loop is fast and well-behaved.
- Tuning quality is bounded by mechanics: resonances, backlash, compliance, friction, and inertia mismatch limit achievable bandwidth regardless of controller sophistication.
- Homing is required whenever feedback is **incremental** or when an absolute encoder's multiturn state is not trusted; the result must be repeatable and verified.
- Commissioning should proceed in a defined order with safe, low-energy first moves (reduced torque, reduced speed, accessible emergency stop) before full-performance operation.
- Automatic tuning routines are useful starting points but should be verified with measured step, frequency, and disturbance responses. Behavior varies by drive vendor and firmware, so consult the specific drive manual.

### Commissioning Workflow

```mermaid
flowchart TD
    A[Pre-power Mechanical and Electrical Inspection] --> B[Power-up and Drive Identification]
    B --> C[Motor and Feedback Parameter Setup]
    C --> D[Feedback Verification: Direction, Resolution, Commutation]
    D --> E[Safety Function Checks: STO, E-stop, Limits]
    E --> F[Current Loop Setup and Tuning]
    F --> G[Velocity Loop Tuning]
    G --> H[Position Loop Tuning]
    H --> I[Feedforward and Filter Refinement]
    I --> J[Homing Configuration and Verification]
    J --> K[Application Motion Validation Under Load]
    K --> L[Thermal, Endurance, and Fault Testing]
    L --> M[Backup Parameters and Documentation]
```

#### Phase 1: Pre-Power Inspection

- Verify mechanical installation: coupling alignment, fastener torque, belt tension, brake wiring, and that the axis can move freely by hand with the drive off (where practical).
- Verify wiring against drawings: power phases (U, V, W), protective earth, shielded motor cable terminations, encoder cable, brake supply polarity, STO inputs, limit switches, and fieldbus connections.
- Measure insulation and continuity as the commissioning plan requires.
- Check supply voltage level, phase balance, fusing, and DC-bus pre-charge circuits.
- Confirm that the emergency stop circuit and guarding are functional before enabling any power stage.

#### Phase 2: Power-Up and Identification

- Apply control power first (where separate) and confirm communications with the drive's configuration software or panel.
- Record firmware version, hardware revision, and serial numbers.
- Clear stale faults, and confirm no active alarms.
- Load a known baseline parameter set if the vendor provides defaults for the motor family.

#### Phase 3: Motor and Feedback Parameters

Enter or select the motor's electrical and mechanical data:

- Rated voltage, current, peak current, rated speed, pole pairs, torque constant $K_t$, back-EMF constant $K_e$, winding resistance $R$, inductance $L$, rotor inertia $J_m$, thermal protection (PTC/KTY/Pt1000) type and limits.
- Feedback type and resolution (incremental encoder lines per revolution, sine/cosine periods, resolver pole pairs, absolute single-turn and multiturn bits, serial protocols such as EnDat, BiSS, HIPERFACE, or Nikon/Tamagawa serial).
- Many servo systems with "electronic nameplates" in the encoder load the motor data automatically.

Current limits must respect the lesser of the motor's rating and the drive's capability, and over-temperature protections must be configured before any high-current test.

#### Phase 4: Feedback Verification

- **Direction check**: command a small positive motion and confirm positive feedback counts in the intended direction. Reverse via a polarity parameter, not by swapping phases, unless the vendor specifies otherwise.
- **Resolution check**: move a known distance by hand or command, and compare counts to the expected value.
- **Commutation alignment (electrical angle offset)**: brushless motors require the rotor's electrical angle relative to the feedback origin. Methods include factory-stored offset, auto-phasing by applying a DC current vector and locking the rotor, or saliency-based and signal-injection methods for incremental encoders without Hall sensors.
- **Noise and signal quality**: inspect encoder signals (for analog types, Lissajous amplitude and offset), check for grounding or shielding problems, and verify no spurious counts when stationary.

Wrong commutation alignment causes poor torque per amp, runaway, or unexpected motion. Initial enabling should be done with low current limits.

#### Phase 5: Safety Function Checks

- Verify Safe Torque Off (STO) removes drive output and that restart behavior matches the safety design.
- Verify hardware limit switches, software travel limits, and emergency stop behaviors.
- Verify brake release and engage sequencing and brake holding on vertical axes.
- Verify safety functions to the applicable standards (for example IEC 61800-5-2 and ISO 13849) and document the validation [Unverified: required validation scope depends on the machine's risk assessment and jurisdiction].

### Control Architecture Fundamentals

#### Cascaded Loop Structure

```mermaid
flowchart LR
    R[Position Command] --> S1((+/-))
    S1 --> PC[Position Controller P]
    PC --> S2((+/-))
    VFF[Velocity Feedforward] --> S2
    S2 --> VC[Velocity Controller PI]
    AFF[Accel / Torque Feedforward] --> S3((+))
    VC --> S3
    S3 --> NF[Notch / Low-pass Filters]
    NF --> CC[Current Controller PI + Commutation]
    CC --> PS[Power Stage]
    PS --> M[Motor + Load]
    M --> ENC[Encoder]
    ENC --> S1
    ENC -->|velocity estimate| S2
    PS -. phase current .-> CC
```

- **Current loop**: regulates motor phase currents, typically in the rotating dq reference frame with field-oriented control (FOC). The $q$-axis current produces torque, and the $d$-axis current is held near zero for surface-mounted permanent-magnet motors (except during field weakening). Bandwidths are typically from hundreds of Hz to several kHz, with update rates of tens of kHz.
- **Velocity loop**: usually a PI controller (sometimes PI with acceleration feedback or additional filters). Bandwidth is typically a fraction of the current-loop bandwidth.
- **Position loop**: commonly a proportional (P) controller, with velocity feedforward (and often acceleration feedforward) supplying the bulk of the command during motion.

A common rule of thumb is a separation of roughly 3 to 10 times between successive loop bandwidths, so that the inner loop looks nearly ideal to the outer loop [Unverified: the appropriate ratio depends on the system and the drive's implementation].

#### Plant Model

For a rigid single-mass motor-load system, the torque-to-velocity plant is:

$$\frac{\Omega(s)}{T(s)} = \frac{1}{J_{tot}\,s + B}$$

where $J_{tot}$ is total inertia reflected to the motor shaft and $B$ is viscous friction. Torque is produced from current by:

$$T = K_t\, i_q$$

Total reflected inertia with a gear ratio $N$ (motor speed over load speed):

$$J_{tot} = J_m + J_{gear} + \frac{J_{load}}{N^2}$$

Velocity to position adds an integrator:

$$\frac{\Theta(s)}{\Omega(s)} = \frac{1}{s}$$

#### Current Loop

The electrical subsystem of one axis of the dq model is:

$$\frac{I(s)}{V(s)} = \frac{1}{L s + R}$$

A PI current controller with proportional gain $K_{p,i}$ and integral gain $K_{i,i}$ is commonly tuned by **pole-zero cancellation**: set the controller zero to cancel the electrical pole, giving a first-order closed loop with desired bandwidth $\omega_{c,i}$:

$$K_{p,i} = \omega_{c,i}\,L, \qquad K_{i,i} = \omega_{c,i}\,R$$

The resulting closed-loop transfer function is approximately:

$$\frac{I(s)}{I^*(s)} \approx \frac{\omega_{c,i}}{s + \omega_{c,i}}$$

Practical limits on $\omega_{c,i}$ come from the switching frequency, PWM and sampling delay, computation delay, DC-bus voltage headroom, and current sensor noise. Typically the current loop is tuned by the vendor's automatic procedure from measured $R$ and $L$ and rarely needs manual adjustment.

Because dq-axis voltage equations include cross-coupling terms $\omega_e L i_d$ and $\omega_e L i_q$ and back-EMF, drives implement decoupling and feedforward, and mismatch in motor parameters degrades high-speed current regulation.

#### Velocity Loop

With a PI velocity controller $C_v(s) = K_{pv} + K_{iv}/s$ acting on the plant above (assuming ideal current loop and neglecting $B$), the closed-loop characteristic polynomial is:

$$J_{tot}\,s^2 + K_t K_{pv}\,s + K_t K_{iv} = 0$$

Define the target velocity-loop bandwidth $\omega_v$ (rad/s) and damping ratio $\zeta$. A standard design yields:

$$K_{pv} = \frac{2\zeta\,\omega_v\,J_{tot}}{K_t}, \qquad K_{iv} = \frac{\omega_v^2\,J_{tot}}{K_t}$$

where $\omega_v$ is the natural frequency of the closed-loop poles. Some drives define gains in different units (per-unit of rated torque, rpm, or counts), so vendor conversions must be applied.

An alternative parameterization writes the PI as $K_{pv}(1 + 1/(T_i s))$ with integral time $T_i$. A common starting choice is $T_i$ in the range of a few times $1/\omega_v$, adjusted by observed overshoot [Unverified: a heuristic, not a rule].

#### Position Loop

With a P position controller $K_{pp}$ around an ideal velocity loop, the closed-loop position response is first order:

$$\frac{\Theta(s)}{\Theta^*(s)} \approx \frac{K_{pp}}{s + K_{pp}}$$

so $K_{pp}$ (units 1/s) equals the position-loop bandwidth in rad/s. To avoid interaction with the velocity loop, $K_{pp}$ is typically set to a fraction of the velocity-loop bandwidth, for example:

$$K_{pp} \lesssim \frac{\omega_v}{4}\ \text{to}\ \frac{\omega_v}{3}$$

as a conservative starting range [Unverified: heuristic; vendor guidance differs].

**Following error** under constant velocity $v$ with only proportional position control is:

$$e_{ss} = \frac{v}{K_{pp}}$$

This steady following error (sometimes called the **velocity constant relation** or $K_v$ factor) is reduced by velocity feedforward.

#### Feedforward

Feedforward injects the expected control effort derived from the trajectory so that the feedback loops only correct residual errors.

- **Velocity feedforward** (gain near 1.0, expressed as a fraction of the command velocity): removes velocity-proportional following error.
- **Acceleration (torque) feedforward**: supplies $J_{tot}\cdot a_{cmd}/K_t$ as current feedforward:

$$i_{ff} = \frac{J_{tot}\,a_{cmd} + B\,v_{cmd} + T_{friction}(v_{cmd}) + T_{gravity}}{K_t}$$

- **Friction and gravity compensation**: Coulomb friction (sign of velocity) and static gravity load can be added where the drive supports it.
- **Jerk feedforward**: used in some high-performance systems.

Feedforward requires smooth, differentiable commands. Excess feedforward on noisy or discontinuous profiles causes overshoot and vibration. Full velocity feedforward on a position loop with limited bandwidth effectively makes the system track the command with near-zero following error, provided the plant model is accurate and the command is achievable within torque limits.

### Tuning Procedure

#### Prerequisites

- Mechanics fully assembled, with the real load coupled when possible.
- Safe travel range available and software limits set.
- Current limits and torque limits set conservatively.
- Fault monitoring (following error window, overspeed, overcurrent, overtemperature) configured.
- A data capture tool (oscilloscope function, trace in the drive software) available.

#### Step 1: Inertia Identification

Estimate $J_{tot}$ by a controlled acceleration test or by the drive's auto-tune. A simple manual method: apply a known torque (current) step with limited speed and measure acceleration:

$$J_{tot} \approx \frac{K_t\,i_q - T_{friction}}{\alpha}$$

where $\alpha$ is the measured angular acceleration. Friction should be estimated first or averaged by running in both directions.

**Inertia ratio**

$$\text{Inertia ratio} = \frac{J_{load,reflected}}{J_m}$$

Low ratios (near 1 to a few) are easier to tune. High ratios (tens or more) reduce achievable bandwidth, increase sensitivity to compliance, and risk instability, particularly with belt, coupling, or gearbox compliance. Acceptable ratios depend on mechanical stiffness, feedback resolution, and application, and recommendations from vendors vary widely [Unverified: guideline-dependent].

#### Step 2: Current Loop

- Confirm automated current-loop tuning from measured $R$ and $L$ (many drives do this during a motor identification step).
- Verify with a current step: observe rise time and overshoot at low amplitude with the rotor locked or unloaded.
- Do not run strong current tests with the brake engaged unless the test explicitly requires it, and avoid heating the motor beyond limits.

#### Step 3: Velocity Loop

1. Set the velocity integral action very low (or off), and the proportional gain low.
2. Command a small square-wave velocity profile (amplitude a small fraction of rated speed, frequency low enough to see the full step response).
3. Raise $K_{pv}$ until the response becomes brisk. Stop when oscillation, ringing, or audible noise appears, then reduce to roughly 50 to 70 percent of that limit as a typical margin [Unverified: heuristic].
4. Increase the integral gain until steady-state error and disturbance rejection are acceptable, backing off if overshoot grows.
5. Apply velocity feedback filters (low-pass) only as required to suppress noise, because filters add phase lag that reduces stability margin.
6. Repeat at different speeds and, where mechanics permit, with the actual load.

Evaluate step response metrics: rise time, overshoot, settling time. A typical target is a well-damped response with overshoot below roughly 10 to 20 percent, depending on the application.

#### Step 4: Position Loop

1. Set feedforward gains to zero initially.
2. Increase $K_{pp}$ gradually while commanding a point-to-point move or a small position step.
3. Stop increasing at the onset of overshoot or oscillation, then reduce for margin.
4. Add velocity feedforward and observe the following error during constant-velocity segments. It should fall close to zero.
5. Add acceleration feedforward and tune it to reduce error during acceleration and deceleration segments.
6. Evaluate at full payload, representative motion profiles, and worst-case configurations (for example, arm fully extended for a robot joint, where inertia is maximal).

#### Step 5: Filters and Resonance Suppression

Mechanical resonances (from compliant couplings, shafts, belts, structure, or gearbox windup) appear as peaks in the frequency response and limit the gain at which the loop stays stable.

- **Notch filter**: attenuates a narrow band at the resonant frequency $f_n$. A second-order notch is:

$$N(s) = \frac{s^2 + 2\zeta_z\omega_n s + \omega_n^2}{s^2 + 2\zeta_p\omega_n s + \omega_n^2}$$

with $\zeta_p > \zeta_z$ setting depth and width.

- **Low-pass filter** on torque command: reduces high-frequency noise and excitation of high-frequency modes but adds phase lag.
- **Adaptive notch / auto-resonance suppression**: some drives identify resonance by FFT and set notch parameters automatically.
- **Anti-resonance and vibration suppression** (command shaping, input shaping): modifies the command to avoid exciting a known mode.
- **Load-side feedback (dual-loop control)**: use a secondary encoder at the load for position, and the motor encoder for velocity, to compensate compliance and backlash while preserving damping.

#### Step 6: Disturbance and Robustness Verification

- Apply load steps or an external disturbance and observe settling.
- Test with payload extremes, temperature extremes, and across the entire travel range.
- Test with gain reduction and increase of roughly 20 to 50 percent to confirm that the tuned system has adequate margin [Unverified: heuristic margin].
- Verify there is no limit-cycle behavior at standstill (hunting), which is often caused by backlash, stiction, or encoder quantization combined with high integral gain.

### Frequency-Domain Tuning and Stability Margins

Using a frequency response analyzer (built into many drives), measure the open-loop or closed-loop response.

- **Bode plot**: gain and phase versus frequency.
- **Gain margin** and **phase margin**: phase margin of around 45 to 60 degrees and gain margin above about 6 dB are commonly targeted [Unverified: typical design targets].
- **Crossover frequency** $\omega_c$: where open-loop gain equals unity. Usable bandwidth is roughly the crossover frequency.

For a loop transfer function $L(s) = C(s)P(s)$:

$$\text{PM} = 180^\circ + \angle L(j\omega_c)$$



$$\text{GM} = -20\log_{10}\left|L(j\omega_{180})\right|\ \text{dB}$$

where $\omega_{180}$ is the frequency at which the phase is $-180^\circ$.

**Sources of phase lag** that erode margin include sampling and PWM delay, current-loop lag, velocity estimation filters, encoder latency, communication delay (especially in networked control with cyclic update periods), and mechanical compliance.

An approximate rule for the effect of a pure delay $T_d$ on phase at crossover is:

$$\Delta\phi \approx -\omega_c T_d \cdot \frac{180^\circ}{\pi}$$

This quantifies why reducing delay (faster loops, higher resolution feedback, shorter filter time constants) allows higher bandwidth.

#### Compliance and Two-Mass Systems

A motor and load connected by a compliant element of stiffness $k$ form a two-mass system with an **anti-resonance** and a **resonance**:

$$\omega_{ar} = \sqrt{\frac{k}{J_L}}, \qquad \omega_{r} = \sqrt{k\,\frac{J_m + J_L}{J_m J_L}}$$

The ratio of resonance to anti-resonance frequencies is $\sqrt{(J_m+J_L)/J_m}$, so a larger load-to-motor inertia ratio places the two frequencies further apart. The achievable closed-loop bandwidth is generally limited to a fraction of the resonance frequency unless notch filters, load-side feedback, or active damping are used [Unverified: the factor depends on the design].

### Automatic Tuning and Advanced Methods

- **One-button auto-tune**: runs a test motion, estimates inertia and friction, and sets gains from a bandwidth or stiffness parameter. It is a rapid starting point, but may be conservative or fail with backlash, high friction, or large compliance.
- **Relay feedback and step-response identification**: estimates ultimate gain and period (Ziegler-Nichols style) or fits a low-order model.
- **Model-based tuning**: identify the plant frequency response, then compute gains by loop shaping or pole placement.
- **Gain scheduling**: change gains by position, speed, or payload (for example, robot arms with configuration-dependent inertia).
- **Adaptive and learning control**: online inertia estimation, disturbance observers, and iterative learning control for repetitive tasks.
- **Disturbance observer (DOB)**: estimates and cancels lumped torque disturbance, improving stiffness without very high integral gain.
- **Cross-coupled and synchronization control**: for multi-axis systems (gantries, robot joints), coordinating axes to minimize contour error rather than individual axis error.
- **Model-based robot dynamics (computed torque)**: for multi-joint arms, feedforward from the rigid-body dynamics $\tau = M(q)\ddot q + C(q,\dot q)\dot q + g(q)$ supplements joint-level servo loops.

### Homing and Referencing

#### Why Homing Is Required

Incremental encoders report only changes in position from power-up, so the controller does not know the absolute location. Even for absolute encoders, a **machine zero** consistent with the mechanical design (tool offsets, workspace limits, kinematic calibration) must be defined, and multiturn absolute encoders can lose their count if their backup battery or energy-harvesting mechanism fails.

#### Reference Signals

- **Limit switch / home switch**: a sensor at a known mechanical position.
- **Index (marker, Z) pulse**: a once-per-revolution signal from the encoder. Combining a home switch with the next index pulse gives a repeatable position, because the switch's own repeatability is lower than the index's.
- **Hard stop (torque or current limit homing)**: drive the axis into a mechanical stop and detect it through following error or current limit. Requires mechanical design that tolerates impact, and is generally less accurate and repeatable.
- **Absolute encoder single-turn or multiturn position**: store the offset once during calibration.
- **Distance-coded reference marks** on linear scales: homing needs only a short travel past two marks.
- **Proximity sensors, optical sensors, and magnetic sensors** (Hall) as home switches.

#### Typical Home Sequence (Switch Plus Index)

```mermaid
flowchart TD
    A[Start Homing] --> B{Home switch active?}
    B -->|Yes| C[Back off from switch at slow speed]
    B -->|No| D[Search toward switch at search speed]
    C --> E[Reverse and approach switch edge at creep speed]
    D --> E
    E --> F[Detect switch edge]
    F --> G[Continue to next encoder index pulse]
    G --> H[Latch position at index]
    H --> I[Move to home offset]
    I --> J[Set position = home value]
    J --> K[Homing Complete]
    D -->|Limit hit or timeout| X[Fault or reverse direction]
```

Key parameters:

- **Search speed** (fast): to find the switch.
- **Creep (final approach) speed** (slow): to improve latching accuracy, because capture latency and sensor response introduce error proportional to speed.
- **Direction** and **switch polarity**.
- **Home offset**: distance from the detected reference to the desired machine zero.
- **Backoff distance** and acceleration.
- **Timeout and travel limits**: protect against sensor failure.

**Latching error**: position uncertainty from sensor latency $t_{lat}$ at approach speed $v$:

$$\Delta x \approx v \cdot t_{lat}$$

Slow final approach and hardware position capture (touch-probe or latch inputs in the drive) reduce this error. Fieldbus-based latching in the drive is preferred over polling in a PLC scan.

#### Homing Methods in Standards

The CiA 402 drive profile (used with CANopen and EtherCAT CoE) defines a numbered set of homing methods (for example, using a negative or positive limit switch, a home switch, and an index pulse, plus methods that home on the current position or on torque/stop). Method numbers and behavior are standardized across compliant drives, but supported methods depend on the drive. The same profile also defines homing speed, acceleration, and offset objects, and a homing-attained status bit [Unverified: confirm method availability in the specific drive documentation].

Similar functions exist in PLCopen Motion Control function blocks (such as `MC_Home`), in CNC controllers, and in robot controllers, with vendor-specific behavior.

#### Absolute Encoder Setup and Calibration

- **Single-turn absolute**: position is known within one revolution. Mechanical zero is set by parameter offset.
- **Multiturn absolute**: also counts revolutions using mechanical gear stages, magnetic Wiegand-effect, or battery-backed counters. Must be set once ("absolute position set" or "mastering") with the axis at a known reference, then offsets are stored.
- **Battery-backed encoders**: low-battery conditions can cause lost position, requiring re-referencing. Maintenance schedules should include battery replacement.
- **Gearbox ratio and rollover**: for rotary axes with a gearbox, the multiturn range must cover the whole output travel, and rollover behavior (modulo) is configured for endless axes.

Robot manufacturers use **mastering** or **zero calibration**: each joint is moved to a mechanical reference (marks, pins, gauges, or a calibration fixture), and the controller records encoder offsets. Mastering must be repeated after motor, gearbox, or encoder replacement, or after collisions that could shift references.

#### Homing for Different Axis Types

- **Linear axes (ball screw, belt, linear motor)**: home switch plus index or reference mark, with software limits set inside the hard limits.
- **Rotary axes**: index pulse or a home flag. Endless rotary tables need a reference mark once per revolution.
- **Vertical axes with brakes**: homing speed and torque must account for gravity, and brake sequencing must be maintained.
- **Gantry (dual-drive) axes**: both drives must be homed so the gantry stays square. A common approach homes each side independently to its reference and then computes a skew correction, taking care not to twist the gantry. Skew limits are set in the controller.
- **Robot joints**: mastering positions, or per-joint homing for incremental encoders in mobile or low-cost arms.
- **Stepper systems with no feedback**: homing against a switch is the only position reference, so lost steps are undetected after homing.

#### Homing Verification

- Repeat homing many times and record the final position at a precision measurement device (dial indicator, laser, or the encoder itself relative to an external gauge). Repeatability should be well within the application tolerance.
- Check approach from both directions where applicable.
- Confirm that home position does not drift with temperature or speed.
- Verify that software limits and workspace boundaries are referenced correctly after homing.

### Calibration Beyond Single-Axis Homing

- **Backlash compensation**: measure reversal error and optionally compensate. Compensation methods work only when the backlash is stable.
- **Leadscrew error mapping / pitch error compensation**: measure the position error along travel against a reference (laser interferometer) and load a correction table.
- **Thermal compensation**: apply a correction based on measured temperatures.
- **Kinematic calibration**: for multi-joint robots, identify geometric parameters (link lengths, offsets, joint zero offsets) to improve absolute accuracy of the tool center point. Repeatability of a robot is typically much better than its absolute accuracy without calibration [Unverified: depends on robot model].
- **Tool and workpiece frames**: tool center point (TCP) and user frame calibration in the robot controller.
- **Payload identification**: set the payload mass, center of gravity, and inertia in the robot controller so model-based compensation, collision detection, and collaborative-safety limits are correct.

### Configuration Details for Common Drive Functions

#### Limits and Protections

- **Following error window**: faults when the difference between commanded and actual position exceeds a threshold. Set to catch real faults while avoiding nuisance trips during acceleration.
- **Position, velocity, acceleration, and torque limits** consistent with mechanics.
- **Overload (I²t) protection** and motor temperature monitoring.
- **DC-bus overvoltage and undervoltage** handling, including braking resistor configuration where regenerative energy is dissipated.
- **Software end limits** set slightly inside hard limit switches.

#### Operating Modes

- **Cyclic synchronous position (CSP), velocity (CSV), and torque (CST)** modes in CiA 402: the controller closes the outer loops and the drive handles inner ones, or the drive closes position under profile modes. The choice determines which loops need tuning in the drive and which in the controller.
- **Profile position and profile velocity**: the drive generates trajectories.
- **Interpolated position mode** and **cyclic update periods** (for example, 125 µs to several ms): determine command resolution and timing. Jitter in cyclic communication degrades smoothness, so distributed clocks or sync mechanisms are used on EtherCAT, and similar time-synchronization on other fieldbuses.

Where the controller closes the position loop over a fieldbus, the network cycle time and latency add to the phase lag in the outer loop and must be accounted for in tuning.

#### Brake and Enable Sequencing

Configure delays so that the drive holds torque before the brake releases, and the brake is applied before torque is removed (see brake sequencing for gravity-loaded axes). Verify with a trace of the commanded current and the encoder position through enable and disable transitions to confirm there is no sag or jump.

### Worked Example: Velocity Loop Gain Calculation

A servo axis has $K_t = 0.5\ \text{N·m/A}$, total reflected inertia $J_{tot} = 2.0 \times 10^{-4}\ \text{kg·m}^2$, and a target velocity-loop bandwidth of $f_v = 100\ \text{Hz}$ with damping $\zeta = 0.8$.

- $\omega_v = 2\pi \cdot 100 \approx 628.3\ \text{rad/s}$
- $K_{pv} = \dfrac{2\zeta\,\omega_v\,J_{tot}}{K_t} = \dfrac{2(0.8)(628.3)(2.0 \times 10^{-4})}{0.5} \approx 0.402\ \text{A/(rad/s)}$
- $K_{iv} = \dfrac{\omega_v^2\,J_{tot}}{K_t} = \dfrac{(628.3)^2(2.0 \times 10^{-4})}{0.5} \approx 157.9\ \text{A/rad}$

Then a conservative position-loop gain:

- $K_{pp} \approx \omega_v/4 \approx 157\ \text{s}^{-1}$

With a command velocity of $v = 100\ \text{rad/s}$ and no feedforward, the steady following error is:

$$e_{ss} = \frac{100}{157} \approx 0.64\ \text{rad}$$

With velocity feedforward at 100 percent, the steady following error ideally approaches zero, and the residual is dominated by plant model mismatch, friction, and acceleration-phase error. Real drives use their own scaling, so values must be converted to the vendor's units and verified experimentally, and the achievable bandwidth must be confirmed against the measured mechanical resonances.

### Worked Example: Homing Latency Error

An axis approaches the home switch at creep speed $v = 5\ \text{mm/s}$ with a sensor and input latency of $t_{lat} = 1\ \text{ms}$.

$$\Delta x \approx v\,t_{lat} = 5 \times 10^{-3}\ \text{m/s} \cdot 1 \times 10^{-3}\ \text{s} = 5 \times 10^{-6}\ \text{m} = 5\ \mu\text{m}$$

If the same latency existed at a search speed of 100 mm/s, the error would be $100\ \mu\text{m}$, which is why precision homing uses a slow final approach and hardware latching.

### Validation and Acceptance Testing

- **Step and trajectory response** at representative speeds, accelerations, and payloads, recording overshoot, settling time, and following error.
- **Positioning accuracy and repeatability** per applicable standards (for example, ISO 230-2 for machine tools or ISO 9283 for industrial robots) [Unverified: applicable standard depends on equipment type].
- **Disturbance rejection** under load changes and process forces.
- **Thermal run**: run the duty cycle until temperatures stabilize and verify motor, drive, and brake temperatures against limits, and that tuning remains acceptable across temperature.
- **Endurance run** and fault-injection tests: communication loss, sensor loss, power loss, emergency stop, and limit-switch triggering, confirming the axis reaches a safe state.
- **Noise and vibration** assessment: audible whine or hunting may indicate marginal stability or resonance.
- **Energy and regeneration check**: DC-bus voltage during decelerations stays within limits.
- **Safety function validation** and record of results.

### Documentation and Handover

- Final parameter backup files with version and date, stored with the project.
- Tuning records: gains, filters, feedforward values, identified inertia, and the measured responses supporting them.
- Homing parameters and verified repeatability data.
- Wiring and I/O lists, as-built drawings, and firmware versions.
- Safety validation reports and signed-off test results.
- Recovery procedure for a replaced drive or motor: how to restore parameters, re-establish commutation, and re-reference or re-master.
- Maintenance schedule: encoder battery replacement, brake tests, lubrication, and periodic re-verification of homing and safety functions.

### Troubleshooting

- **Motor runs away or moves unexpectedly on enable**: wrong feedback direction, incorrect commutation offset, swapped phases, or wrong pole count. Reduce current limits and recheck.
- **Oscillation or buzzing at standstill**: gains too high, resonance excited, insufficient filtering, or encoder noise. Reduce gains, apply a notch, or check grounding and shielding.
- **Low-frequency hunting around the target**: integral gain too high combined with backlash or stiction. Reduce integral action, or add dead-band or friction compensation.
- **Excessive overshoot on moves**: insufficient damping, excessive feedforward, or velocity loop too aggressive relative to the position loop.
- **Large following error during acceleration**: acceleration feedforward missing or inertia misestimated, or the torque limit is saturated by the profile.
- **Following-error fault trips**: window too tight, profile exceeds capability, mechanical binding, or a lost-count encoder issue.
- **Drift in position after homing**: loose coupling or encoder mount, slipping clamp, or noise causing lost counts.
- **Inconsistent home position**: switch used without index, switch bounce, too-fast final approach, low-resolution latching, or mechanical looseness at the switch.
- **Homing fails to complete**: wrong direction or polarity, missing sensor, timeout too short, or the limit switch encountered first.
- **Noise or temperature increase in motor**: gains too high amplifying quantization noise, resonance excitation, or continuous high holding current.
- **Gantry racking or binding**: unequal homing offsets, mismatched tuning between paired axes, or mechanical misalignment.
- **Brake-related sag at enable or disable**: sequencing delays incorrect.

Behavior varies by drive, firmware, and mechanical system. Consult vendor manuals, and verify changes by measurement rather than by assumption.

### Safety Practices During Commissioning

- Begin with reduced torque and speed limits and increase progressively.
- Keep an emergency stop and an accessible means to cut power within reach, and ensure personnel are clear of moving parts and pinch points.
- Never defeat safety functions to simplify tuning, and use controlled, documented test modes where reduced safeguarding is unavoidable under a risk assessment.
- Protect against vertical-axis drops with blocking, counterbalance, or supports during tests when the brake or control is unproven.
- Treat stored energy (DC-bus capacitors, springs, gravity, pressurized systems) as hazards, and observe discharge times before touching power terminals.
- Observe lockout/tagout procedures when changing wiring or mechanics.

### Emerging Trends

- **Cloud and edge-based drive analytics**: monitoring tuning health, resonance drift, and wear using drive-internal data such as current and following error.
- **AI-assisted and self-optimizing tuning**: automatic detection of resonance and online adaptation, including reinforcement learning and Bayesian optimization of gains [Unverified: maturity varies by vendor and application].
- **Digital twins** for virtual commissioning: simulate mechanics, drive loops, and controls before hardware is available, reducing on-site time.
- **Integrated safety and motion**: drives with embedded safety-rated monitoring (safe speed, safe position, safe brake test) that reduce external hardware.
- **Time-sensitive networking (TSN) and deterministic fieldbuses**: tighter synchronization and lower jitter for multi-axis tuning.
- **Condition-based maintenance**: periodic automated re-identification of inertia, friction, and resonances to detect mechanical degradation.

### Conclusion

Drive tuning, homing, and commissioning transform installed hardware into a verified, repeatable, and safe motion system. Success depends on a disciplined sequence: confirm electrical and feedback integrity, tune cascaded loops from the inside out with feedforward and resonance filtering, establish a reliable and repeatable reference through homing or absolute-encoder mastering, and validate performance, thermal behavior, and safety functions under realistic conditions. Equally important is capturing results in documentation so the system can be maintained, restored after component replacement, and re-verified over its service life.

**Related Topics**

- Field-oriented control and current-loop design for PMSM drives
- Frequency-response identification and notch filter design
- Two-mass systems, backlash, and dual-loop (load-side) feedback
- CiA 402 drive profile and EtherCAT CoE motion modes
- PLCopen Motion Control function blocks
- Robot mastering, kinematic calibration, and accuracy versus repeatability
- Disturbance observers and model-based feedforward
- Gantry synchronization and cross-coupled control
- Virtual commissioning and digital twins for motion systems
- Safety-rated motion monitoring (SLS, SS1, SBC) and safe brake test