## Brushless Motor Control (FOC, Commutation)


### Overview

Brushless DC (BLDC) motors eliminate mechanical commutation (brushes and commutator) in favor of electronic commutation, requiring a controller to actively sequence current through motor phases based on rotor position. This section covers commutation fundamentals, trapezoidal control, and Field-Oriented Control (FOC), progressing from simplest to most sophisticated control strategies.

### Motor Construction Basics

A typical BLDC/PMSM (Permanent Magnet Synchronous Motor) has:

- A rotor with permanent magnets
- A stator with three phase windings (commonly labeled A, B, C), typically in a Y (wye) or Δ (delta) configuration
- Rotor position must be known (via sensors or estimation) to energize the correct phases at the correct time

**Key distinction:**

- **BLDC motors**: Trapezoidal back-EMF waveform, typically driven with six-step (trapezoidal) commutation
- **PMSM motors**: Sinusoidal back-EMF waveform, typically driven with FOC for smooth torque

[Unverified] This distinction is a design convention rather than a strict physical law; some manufacturers use the terms loosely, and a given motor's suitability for FOC vs. trapezoidal control depends on its actual back-EMF waveform shape.

### Six-Step (Trapezoidal) Commutation

The simplest brushless control scheme energizes two of three phases at a time, cycling through six distinct states per electrical revolution.

```mermaid
stateDiagram-v2
    [*] --> Step1
    Step1 --> Step2: 60° rotation
    Step2 --> Step3: 60° rotation
    Step3 --> Step4: 60° rotation
    Step4 --> Step5: 60° rotation
    Step5 --> Step6: 60° rotation
    Step6 --> Step1: 60° rotation
    Step1: A+ B- (C floating)
    Step2: A+ C- (B floating)
    Step3: B+ C- (A floating)
    Step4: B+ A- (C floating)
    Step5: C+ A- (B floating)
    Step6: C+ B- (A floating)
```

At each step, one phase is high, one is low, and one is left floating (high-impedance). The floating phase is used for back-EMF sensing in sensorless implementations.

**Key Points:**

- Simple to implement in hardware and software (lookup table driven)
- Produces torque ripple due to the stepped current waveform, especially noticeable at low speed
- Commutation timing must advance by 60 electrical degrees at precisely the right rotor position

### Rotor Position Sensing

**Hall Effect Sensors**

- Three Hall sensors placed 120° apart (electrically) detect magnet polarity transitions
- Provide six discrete position states per electrical revolution — sufficient for six-step commutation
- Output is inherently quantized to 60° resolution, insufficient for smooth FOC without interpolation or additional processing

**Sensorless Back-EMF Zero-Crossing Detection**

- Used with trapezoidal control: monitors the floating phase's voltage relative to a virtual neutral point
- Zero-crossing events indicate commutation timing
- [Unverified] Cannot detect position at zero or very low speed since back-EMF magnitude is proportional to speed ($V_{emf} = K_e\omega$), so most sensorless BLDC systems require an open-loop startup ramp before switching to closed-loop sensorless operation; specific startup algorithms vary by implementation.

**Encoders / Resolvers**

- Provide continuous, high-resolution position feedback
- Required for smooth FOC operation, particularly at low speed
- Resolvers are more robust in high-temperature/high-vibration environments than optical encoders

### Field-Oriented Control (FOC)

FOC controls a three-phase AC motor as if it were a separately excited DC motor, by transforming stator currents into a rotating reference frame aligned with the rotor's magnetic field. This decouples torque-producing and flux-producing current components, enabling smooth, ripple-free torque control.

**The Clarke Transform** (3-phase → 2-phase stationary frame, αβ)

Converts three-phase currents ($i_a, i_b, i_c$) into a two-axis stationary orthogonal frame:

$$i_\alpha = i_a$$



$$i_\beta = \frac{1}{\sqrt{3}}(i_a + 2i_b)$$

(Assuming balanced three-phase currents where $i_a + i_b + i_c = 0$.)

**The Park Transform** (stationary αβ → rotating dq frame)

Converts the stationary frame into a rotating reference frame synchronized with rotor position $\theta$:

$$i_d = i_\alpha\cos\theta + i_\beta\sin\theta$$



$$i_q = -i_\alpha\sin\theta + i_\beta\cos\theta$$

In this rotating frame:

- $i_d$ (direct axis current) relates to magnetic flux
- $i_q$ (quadrature axis current) relates directly to torque production

For a surface-mount PMSM, torque is given by:

$$\tau = \frac{3}{2}p \cdot K_t \cdot i_q$$

Where $p$ is the number of pole pairs. This is why FOC typically regulates $i_d = 0$ (for surface PMSM, to avoid wasting current on non-torque-producing flux) while controlling $i_q$ directly for torque, analogous to armature current control in a brushed DC motor.

```mermaid
flowchart TD
    A[3-Phase Currents ia, ib, ic] --> B[Clarke Transform]
    B --> C[Stationary alpha-beta frame]
    C --> D[Park Transform using rotor angle theta]
    D --> E[Rotating d-q frame: Id, Iq]
    E --> F[PI Controller on Id - target 0]
    E --> G[PI Controller on Iq - target from torque command]
    F --> H[Inverse Park Transform]
    G --> H
    H --> I[Inverse Clarke Transform / SVPWM]
    I --> J[3-Phase PWM to Inverter]
    J --> K[Motor]
    K --> L[Position Sensor / Observer]
    L --> D
```

**FOC Control Loop Structure (Cascaded)**

```mermaid
flowchart LR
    A[Position/Speed Loop - outer] --> B[Torque/Current Loop - inner: Id, Iq PI controllers]
    B --> C[Voltage Commands Vd, Vq]
    C --> D[Inverse Park/Clarke + SVPWM]
    D --> E[Inverter Switching]
```

**Key Points:**

- The current loop (innermost) typically runs at the highest update rate (often 10–20 kHz), since it must track the electrical dynamics of the motor
- The speed loop runs slower, and an optional outer position loop runs slower still — a classic cascaded control architecture
- Requires accurate, continuous rotor angle $\theta$, making sensorless FOC significantly more complex than sensorless trapezoidal control (typically relying on an observer, such as a sliding-mode observer or extended Kalman filter, to estimate rotor flux angle from voltage/current measurements)

### Space Vector PWM (SVPWM)

Rather than generating each phase's PWM independently (sinusoidal PWM), SVPWM synthesizes the desired voltage vector by switching between adjacent active voltage vectors and zero vectors within each PWM period.

**Key Points:**

- Achieves approximately 15% higher maximum output voltage utilization compared to standard sinusoidal PWM (DC bus utilization improvement), since it more efficiently uses the available DC bus voltage
- More computationally involved than sinusoidal PWM, requiring sector identification and duty-cycle calculation per sector

### FOC vs. Trapezoidal Comparison

| Aspect | Trapezoidal (Six-Step) | FOC |
| --- | --- | --- |
| Torque ripple | Higher, especially at low speed | Low, smooth torque |
| Computational load | Low | Higher (transforms, PI loops at high rate) |
| Position resolution needed | Coarse (60° via Hall sensors sufficient) | Fine, continuous angle required |
| Efficiency | Lower at partial load | Generally higher |
| Implementation complexity | Simple, lookup-table based | Requires transforms, tuning of multiple PI loops |
| Typical use case | Low-cost fans, pumps, simple actuators | Robotics, EVs, servo drives, precision applications |

### Practical Example: FOC Current Loop Pseudocode

**Example:**

```c
// Simplified FOC current control iteration
float theta = get_rotor_angle();          // from encoder/resolver/observer
float ia, ib, ic = read_phase_currents();

// Clarke transform
float i_alpha = ia;
float i_beta = (ia + 2.0f * ib) / sqrtf(3.0f);

// Park transform
float i_d = i_alpha * cosf(theta) + i_beta * sinf(theta);
float i_q = -i_alpha * sinf(theta) + i_beta * cosf(theta);

// Current PI controllers
float v_d = pi_controller_d(id_target - i_d);
float v_q = pi_controller_q(iq_target - i_q);

// Inverse Park transform
float v_alpha = v_d * cosf(theta) - v_q * sinf(theta);
float v_beta  = v_d * sinf(theta) + v_q * cosf(theta);

// SVPWM generates duty cycles from v_alpha, v_beta
apply_svpwm(v_alpha, v_beta);
```

[Unverified] This pseudocode illustrates the standard FOC transform pipeline structure; production implementations require additional considerations such as PI controller decoupling (cross-coupling compensation terms between d and q axes), current sensor calibration, and PWM deadtime compensation, which vary by specific motor and hardware platform.

### Common Pitfalls

- **Incorrect commutation timing**: Misaligned Hall sensor timing or angle offset in FOC causes reduced torque, increased current draw, or motor stalling
- **Neglecting $i_d$ regulation**: Leaving $i_d$ uncontrolled wastes current and generates unwanted flux, reducing efficiency
- **Undersized current loop bandwidth**: If the current loop cannot track dq current commands fast enough relative to electrical frequency (especially at high RPM/high pole-count motors), torque control degrades
- **Sensorless startup at zero speed**: Many sensorless algorithms require special startup handling since back-EMF-based position estimation is unavailable at standstill

### Related Topics

- Space Vector PWM (SVPWM) implementation details and sector calculation
- Sensorless FOC observer design (sliding-mode observers, extended Kalman filters)
- PI controller tuning and cross-coupling decoupling in dq current loops
- Motor pole-pair count and its effect on electrical vs. mechanical angle
- Field weakening control for extending speed range beyond base speed
- Inverter/MOSFET selection and deadtime compensation for three-phase drives