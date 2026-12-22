## Field Oriented Control

### Overview

Field Oriented Control (FOC), also called vector control, regulates the torque and flux of an AC machine, typically a Permanent Magnet Synchronous Motor (PMSM) or Brushless DC (BLDC) motor driven with sinusoidal currents. It does this by transforming the three-phase stator currents into a rotating reference frame aligned with the rotor flux. In that frame the AC quantities become DC quantities, so ordinary PI controllers can regulate torque-producing and flux-producing current independently, much as a separately excited DC motor does.

In robotic joints, FOC is the inner "torque source" of the actuator. Higher-level position, velocity, impedance, or force controllers command torque, and FOC turns that command into accurate phase currents.

**Key Points**

- FOC converts the problem of controlling sinusoidal three-phase currents into controlling two DC-like currents: $i_d$ (flux axis) and $i_q$ (torque axis).
- Torque is proportional to $i_q$ for a surface-mounted PMSM, so a current command is a torque command.
- FOC gives smooth torque with low ripple, high bandwidth, and good efficiency across the speed range, unlike six-step (trapezoidal) commutation.
- It needs rotor angle information (encoder, resolver, Hall-based interpolation, or an estimator), phase current measurement, and a fast real-time loop, typically 10 to 40 kHz.

### Reference Frames and Transforms

FOC uses three coordinate systems:

| Frame | Axes | Nature of signals | Purpose |
| --- | --- | --- | --- |
| abc (stator, 3-phase) | $a, b, c$ at 120° spacing | Sinusoidal, time-varying | Physical winding quantities |
| αβ (stator, 2-axis) | Orthogonal, fixed to stator | Sinusoidal | Reduces three phases to two |
| dq (rotor, rotating) | $d$ aligned with rotor magnet flux, $q$ at 90° ahead | DC in steady state | Where control is performed |

#### Clarke Transform

The Clarke transform maps three-phase quantities to the stationary αβ frame. With balanced currents ($i_a+i_b+i_c=0$), only two phase measurements are needed. This is the amplitude-invariant form:

$$\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix} = \begin{bmatrix} 1 & 0 \\ \tfrac{1}{\sqrt{3}} & \tfrac{2}{\sqrt{3}} \end{bmatrix}\begin{bmatrix} i_a \\ i_b \end{bmatrix}$$

#### Park Transform

The Park transform rotates the αβ frame by the electrical rotor angle $\theta_e$ into the dq frame:

$$\begin{bmatrix} i_d \\ i_q \end{bmatrix} = \begin{bmatrix} \cos\theta_e & \sin\theta_e \\ -\sin\theta_e & \cos\theta_e \end{bmatrix}\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix}$$

The electrical angle is related to the mechanical angle by the pole-pair count $p$:

$$\theta_e = p\,\theta_m, \qquad \omega_e = p\,\omega_m$$

#### Inverse Transforms

The controller outputs voltage commands $v_d, v_q$, which are rotated back to the stationary frame:

$$v_\alpha = v_d\cos\theta_e - v_q\sin\theta_e, \qquad v_\beta = v_d\sin\theta_e + v_q\cos\theta_e$$

The inverse Clarke transform then produces the three phase references:

$$v_a = v_\alpha, \quad v_b = -\tfrac{1}{2}v_\alpha + \tfrac{\sqrt{3}}{2}v_\beta, \quad v_c = -\tfrac{1}{2}v_\alpha - \tfrac{\sqrt{3}}{2}v_\beta$$

**Key Points**

- The amplitude-invariant form keeps the dq current magnitude equal to the phase current peak. The power-invariant form uses $\sqrt{2/3}$ scaling instead. Mixing the two conventions between code, torque constants, and datasheets is a common source of a 1.22× or 1.5× error.
- The rotor angle must be the electrical angle, not the mechanical one, and its zero must be aligned with the rotor $d$-axis (see Calibration).

### PMSM Model in the dq Frame

In the rotor frame, the stator voltage equations are:

$$v_d = R\,i_d + L_d\frac{di_d}{dt} - \omega_e L_q\, i_q$$



$$v_q = R\,i_q + L_q\frac{di_q}{dt} + \omega_e L_d\, i_d + \omega_e\lambda_{pm}$$

where $R$ is the phase resistance, $L_d, L_q$ are the dq inductances, and $\lambda_{pm}$ is the permanent magnet flux linkage. The terms $-\omega_e L_q i_q$ and $\omega_e(L_d i_d+\lambda_{pm})$ are cross-coupling (speed-dependent) terms that couple the two axes. The term $\omega_e\lambda_{pm}$ is the back-EMF.

The electromagnetic torque (amplitude-invariant, $p$ pole pairs) is:

$$T_e = \tfrac{3}{2}\,p\left[\lambda_{pm}\, i_q + (L_d - L_q)\, i_d\, i_q\right]$$

The first term is the magnet (alignment) torque. The second is reluctance torque, which is non-zero only for interior-magnet machines (IPM) where $L_q \neq L_d$. The mechanical dynamics are:

$$J\frac{d\omega_m}{dt} = T_e - T_L - B\,\omega_m$$

For a surface PM machine ($L_d \approx L_q = L$), torque reduces to $T_e = K_t\, i_q$ with $K_t = \tfrac{3}{2}p\lambda_{pm}$.

### Control Architecture

FOC is normally embedded in a cascaded loop structure. The innermost loop is the fastest and the outermost is the slowest.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" font-family="sans-serif" font-size="12">
<title>FOC Block Diagram (svg_diagram)</title>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<rect x="10" y="50" width="110" height="60" rx="6" />
<rect x="150" y="50" width="180" height="60" rx="6" />
<rect x="370" y="50" width="110" height="60" rx="6" />
<rect x="510" y="50" width="100" height="60" rx="6" />
<rect x="640" y="50" width="100" height="60" rx="6" />
<rect x="780" y="50" width="100" height="60" rx="6" />
<rect x="620" y="220" width="110" height="60" rx="6" />
<rect x="370" y="220" width="110" height="60" rx="6" />
<rect x="780" y="220" width="100" height="60" rx="6" />
<line x1="120" y1="80" x2="150" y2="80" marker-end="url(#arr)" />
<line x1="330" y1="80" x2="370" y2="80" marker-end="url(#arr)" />
<line x1="480" y1="80" x2="510" y2="80" marker-end="url(#arr)" />
<line x1="610" y1="80" x2="640" y2="80" marker-end="url(#arr)" />
<line x1="740" y1="80" x2="780" y2="80" marker-end="url(#arr)" />
<line x1="690" y1="110" x2="690" y2="220" marker-end="url(#arr)" />
<line x1="620" y1="250" x2="480" y2="250" marker-end="url(#arr)" />
<polyline points="370,250 240,250 240,110" marker-end="url(#arr)" />
<line x1="830" y1="110" x2="830" y2="220" stroke-dasharray="5,4" marker-end="url(#arr)" />
<polyline points="830,280 830,320 425,320 425,280" stroke-dasharray="5,4" marker-end="url(#arr)" />
<polyline points="830,50 830,20 425,20 425,50" stroke-dasharray="5,4" marker-end="url(#arr)" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="65" y="77">Setpoints</text>
<text x="65" y="95">id*, iq*</text>
<text x="240" y="77">PI (d and q)</text>
<text x="240" y="95">+ Decoupling</text>
<text x="425" y="77">Inverse</text>
<text x="425" y="95">Park</text>
<text x="560" y="85">SVPWM</text>
<text x="690" y="77">3-Phase</text>
<text x="690" y="95">Inverter</text>
<text x="830" y="85">PMSM</text>
<text x="675" y="255">Clarke</text>
<text x="425" y="255">Park</text>
<text x="830" y="245">Encoder</text>
<text x="350" y="68" font-size="10">vd, vq</text>
<text x="495" y="68" font-size="10">vα, vβ</text>
<text x="625" y="68" font-size="10">duty</text>
<text x="705" y="170" font-size="10" text-anchor="start">ia, ib</text>
<text x="550" y="243" font-size="10">iα, iβ</text>
<text x="305" y="243" font-size="10">id, iq</text>
<text x="620" y="314" font-size="10">θe</text>
<text x="620" y="14" font-size="10">θe (from encoder)</text>
<text x="450" y="348" font-size="13">Figure: Field Oriented Control Block Diagram (svg_diagram)</text>
</g>
</svg>

#### Cascaded Loop Hierarchy

| Loop | Typical rate (inner to outer) | Output | Notes |
| --- | --- | --- | --- |
| Current (FOC) | 10 to 40 kHz, synchronous with PWM | $v_d, v_q$ | Highest bandwidth, typically 0.5 to 3 kHz |
| Velocity | 2 to 10 kHz | $i_q^*$ | Bandwidth about 1/5 to 1/10 of the current loop |
| Position | 0.5 to 4 kHz | Velocity or torque reference | Often tied to the fieldbus cycle time |
| Impedance or force (robot) | 1 to 4 kHz | Torque reference | Uses $i_q$ as the torque source |

These rates are typical, not mandatory, and vary by drive hardware, MCU, and application.

**Key Points**

- Each outer loop should have bandwidth well below the loop it commands, so the inner loop can be treated as a unity-gain (or first-order) element.
- On drives following the CiA 402 profile (EtherCAT, CANopen), the operating modes Cyclic Synchronous Position (CSP), Velocity (CSV), and Torque (CST) correspond to injecting commands at the position, velocity, or current (torque) loop respectively.

### Current Loop Design

#### Decoupling and Feedforward

Because the dq equations contain cross-coupling and back-EMF terms, PI outputs are augmented with feedforward terms so the controller sees only the first-order $R$-$L$ plant:

$$v_d^* = \text{PI}_d(i_d^*-i_d) - \omega_e L_q\, i_q$$



$$v_q^* = \text{PI}_q(i_q^*-i_q) + \omega_e\left(L_d\, i_d + \lambda_{pm}\right)$$

With perfect decoupling, each axis plant is:

$$G(s) = \frac{1}{Ls + R}$$

#### Pole-Zero Cancellation Tuning

Choose the desired closed-loop current bandwidth $\alpha$ (rad/s) and set:

$$K_p = \alpha L, \qquad K_i = \alpha R$$

The PI zero cancels the plant pole, and the closed-loop transfer function becomes a first-order low-pass:

$$\frac{i(s)}{i^*(s)} = \frac{\alpha}{s+\alpha}$$

Practical upper limit for $\alpha/2\pi$: roughly $f_{sw}/10$ to $f_{sw}/20$, since computation delay, ADC sampling, and PWM update delay erode phase margin. Exact limits depend on implementation.

**Example**

Motor parameters: $R = 0.5\ \Omega$, $L = 0.8\ \text{mH}$, $\lambda_{pm} = 0.01\ \text{Wb}$, $p = 7$, $V_{dc} = 48\ \text{V}$, $f_{sw} = 20\ \text{kHz}$. Target current bandwidth is 1 kHz.

Calculations:

- $\alpha = 2\pi \times 1000 \approx 6283\ \text{rad/s}$
- $K_p = \alpha L = 6283 \times 0.0008 \approx 5.03\ \text{V/A}$
- $K_i = \alpha R = 6283 \times 0.5 \approx 3142\ \text{V/(A·s)}$ (discrete: multiply by $T_s = 50\ \mu\text{s}$ per step)
- Torque constant: $K_t = \tfrac{3}{2}\times 7 \times 0.01 = 0.105\ \text{N·m/A}$
- Torque at $i_q = 20\ \text{A}$: $0.105 \times 20 = 2.1\ \text{N·m}$
- Maximum linear voltage (SVPWM): $V_{max} = V_{dc}/\sqrt{3} = 48/1.732 \approx 27.7\ \text{V}$
- Back-EMF at 3000 rpm: $\omega_m = 314.2\ \text{rad/s}$, $\omega_e = 2199\ \text{rad/s}$, $\omega_e\lambda_{pm}\approx 22.0\ \text{V}$

**Output**

| Quantity | Value |
| --- | --- |
| $K_p$ | 5.03 V/A |
| $K_i$ | 3142 V/(A·s) |
| $K_t$ | 0.105 N·m/A |
| $T_e$ at 20 A | 2.1 N·m |
| $V_{max}$ | 27.7 V |
| Back-EMF at 3000 rpm | 22.0 V |
| Approx. no-load speed where back-EMF reaches $V_{max}$ | $\approx 3780$ rpm (resistive and inductive drops neglected) |

At 3000 rpm the back-EMF is 22.0 V against 27.7 V available, leaving about 5.7 V of headroom for $R\,i_q$ and $\omega_e L\, i_q$ drops at load, so the loop will saturate under heavy load near this speed.

#### Anti-Windup and Voltage Limiting

Output voltage is bounded by the inverter: $v_d^2 + v_q^2 \le V_{max}^2$. A common strategy is $d$-axis priority:

1. Clamp $v_d$ to $\pm V_{max}$.
2. Clamp $v_q$ to $\pm\sqrt{V_{max}^2 - v_d^2}$.
3. Apply clamping (conditional integration) or back-calculation anti-windup to both integrators.

Current limiting is applied to the references: $\sqrt{i_d^{*2}+i_q^{*2}} \le I_{max}$.

### Space Vector Modulation

The inverter synthesizes the commanded voltage vector using PWM. Two common approaches are:

- **Sinusoidal PWM (SPWM):** each phase is compared to a carrier independently. The linear range is limited to $V_{dc}/2$ phase amplitude.
- **Space Vector PWM (SVPWM):** adds a zero-sequence offset to the phase references, extending the linear range to $V_{dc}/\sqrt{3}$, which is $2/\sqrt{3}\approx 1.155$ times (about 15.5% more) than SPWM.

A simple equivalent implementation is min-max (common-mode) injection:

$$v_0 = -\tfrac{1}{2}\left(\max(v_a,v_b,v_c) + \min(v_a,v_b,v_c)\right)$$



$$d_x = \tfrac{1}{2} + \frac{v_x + v_0}{V_{dc}}, \qquad x\in\{a,b,c\}$$

The zero-sequence offset cancels in line-to-line voltages, so the motor sees the intended vector while the DC bus is better utilized.

**Key Points**

- Dead-time insertion (preventing shoot-through) distorts the voltage, especially at low current. Compensation based on the sign of phase current is common.
- Center-aligned PWM allows current sampling at the carrier peak or valley, where switching noise is minimal.
- Overmodulation (beyond $V_{dc}/\sqrt{3}$) is possible but introduces harmonics and nonlinear gain. Behavior is implementation-specific.

### Torque Optimization Strategies

#### Zero d-Axis Current ($i_d = 0$)

For surface PM machines, there is no reluctance torque, so setting $i_d^*=0$ gives maximum torque per ampere. This is the default in most robotic joint drives.

#### Maximum Torque Per Ampere (MTPA)

For interior PM machines ($L_q > L_d$), a negative $i_d$ adds reluctance torque. For a given torque, the MTPA current trajectory satisfies:

$$i_d = \frac{\lambda_{pm} - \sqrt{\lambda_{pm}^2 + 4(L_q-L_d)^2\, i_q^2}}{2(L_q-L_d)}$$

This is typically implemented as a lookup table or a polynomial approximation indexed by torque or current magnitude. Saturation of inductances at high current means that real motors deviate from this analytic form, so look-up tables from measured data are often preferred.

#### Field Weakening

At high speed the back-EMF approaches the available voltage. Injecting negative $i_d$ opposes the magnet flux and reduces the effective $d$-axis flux $(L_d i_d + \lambda_{pm})$, extending the speed range at the cost of extra current (heat) and reduced torque capability.

Field weakening is constrained by the current limit circle and the voltage limit ellipse in the $(i_d, i_q)$ plane:

$$i_d^2 + i_q^2 \le I_{max}^2$$



$$(L_q i_q)^2 + (L_d i_d + \lambda_{pm})^2 \le \left(\frac{V_{max}}{\omega_e}\right)^2 \quad (\text{resistance neglected})$$

The characteristic current $I_{ch}=\lambda_{pm}/L_d$ determines whether the machine can theoretically reach unbounded speed. If $I_{ch} \le I_{max}$, the voltage ellipse center lies within the current circle and very wide speed ranges are possible. Many robot joint motors are not designed for field weakening, since joints rarely need operation above base speed.

### Sensing and Timing

#### Phase Current Measurement

| Method | Advantages | Drawbacks |
| --- | --- | --- |
| Inline shunt (low-side or phase) | Accurate, good dynamic response | Needs amplifier with high common-mode rejection for phase placement |
| Low-side shunt (PWM-synchronized) | Cheap, simple | Measurable only when low-side switch is on, so narrow windows at high duty |
| Hall or magnetic current sensors | Isolation | Cost, bandwidth, offset drift |

ADC sampling is triggered by the PWM timer, usually at the center of the low-side on-time. Zero-current offset is calibrated at startup with the inverter disabled.

#### Rotor Angle Sensing

- **Incremental/absolute encoders (optical or magnetic):** standard in robotic joints. Absolute encoders eliminate homing.
- **Resolvers:** robust to temperature, vibration, and contamination, and require a resolver-to-digital converter.
- **Hall sensors:** coarse (60° electrical resolution). Often fused with interpolation for startup.

#### Delay Compensation

Between angle sampling and the voltage actually being applied there is computation delay plus the PWM update delay, commonly modeled as about $1.5\,T_s$. At high electrical speed this causes noticeable angle error:

$$\theta_{comp} = \theta_e + \omega_e \cdot 1.5\,T_s$$

At $\omega_e = 2199\ \text{rad/s}$ and $T_s = 50\ \mu\text{s}$, the correction is $2199 \times 75\times10^{-6} \approx 0.165\ \text{rad}$, about 9.5°. Without it, the effective $d$/$q$ axes are misaligned, reducing torque and coupling the axes. The exact delay factor depends on how the PWM compare registers update (single-update versus double-update mode) and ISR timing.

### Sensorless Estimation

Sensorless FOC removes the encoder by estimating $\theta_e$ and $\omega_e$ from electrical measurements.

- **Back-EMF observers (sliding mode, Luenberger, extended Kalman):** estimate $\hat e_\alpha, \hat e_\beta$ and recover the angle with $\hat\theta_e=\text{atan2}(-\hat e_\alpha,\ \hat e_\beta)$, often followed by a PLL for smoothing.
- **High-frequency injection (HFI):** injects a high-frequency signal and exploits saliency ($L_d\ne L_q$) for standstill and low-speed estimation. Requires a salient machine.

Back-EMF amplitude is proportional to speed, so observers degrade near zero speed. For robot joints that must hold position or move slowly under load, encoder feedback is normally used. Sensorless methods more often serve as a redundant or fallback channel.

### Calibration and Commissioning

A repeatable bring-up sequence for a FOC drive:

1. **Current offset calibration:** with PWM off, average ADC readings to find zero-current offset for each channel.
2. **Phase and polarity check:** apply small open-loop voltage vectors and confirm measured current direction and phase order.
3. **Resistance measurement:** inject a DC $d$-axis voltage and compute $R=\Delta v/\Delta i$ at steady state.
4. **Inductance measurement:** apply a voltage step or high-frequency injection and fit the current response. Measure $L_d$ and $L_q$ separately for salient motors.
5. **Pole pair and direction check:** rotate the shaft by one mechanical revolution and count electrical cycles.
6. **Encoder offset alignment:** inject a $d$-axis current at a fixed electrical angle so the rotor aligns, then record the encoder reading as the electrical zero.
7. **Loop tuning:** tune current PI first (see pole-zero cancellation), then velocity, then position.
8. **Flux linkage / Kt verification:** compare back-EMF at known speed or torque with a reference torque sensor.

### Implementation

#### Real-Time Execution Flow

```mermaid
flowchart TD
    A["PWM timer event triggers ADC at carrier center"] --> B["Read ia and ib, subtract offsets, apply scaling"]
    B --> C["Read rotor angle and compute electrical angle"]
    C --> D["Apply delay compensation to angle"]
    D --> E["Clarke transform to alpha-beta"]
    E --> F["Park transform to d-q"]
    F --> G["Run d and q current PI with decoupling feedforward"]
    G --> H["Limit voltage vector with d-axis priority"]
    H --> I["Inverse Park to alpha-beta voltages"]
    I --> J["SVPWM or min-max injection to duty cycles"]
    J --> K["Write compare registers for next PWM period"]
    K --> L["Check fault flags and update telemetry"]
```

#### Reference Implementation in C

This is a simplified floating-point sketch. Production code must add fixed-point or FPU-specific optimizations, saturation checks, timing guards, and hardware-specific peripherals.

```c
#include <math.h>
#include <stdint.h>

#define SQRT3_INV   0.57735027f
#define SQRT3_BY_2  0.86602540f
#define POLE_PAIRS  7.0f
#define TS          50e-6f      /* 20 kHz current loop */

typedef struct {
    float kp, ki;
    float integ;
} pi_t;

typedef struct {
    float R, Ld, Lq, lambda_pm;
    float vdc, imax;
    pi_t  pid, piq;
    float id_ref, iq_ref;
} foc_t;

/* PI with feedforward and conditional-integration anti-windup */
static float pi_run(pi_t *c, float err, float ff, float ts, float lim)
{
    float i_try = c->integ + c->ki * err * ts;
    float u     = c->kp * err + i_try + ff;
    float u_sat = fmaxf(-lim, fminf(lim, u));

    if (u == u_sat || (u > lim && err < 0.0f) || (u < -lim && err > 0.0f))
        c->integ = i_try;

    return u_sat;
}

void foc_step(foc_t *m, float ia, float ib,
              float theta_m, float omega_m,
              float duty[3])
{
    /* Electrical angle with delay compensation */
    float omega_e = POLE_PAIRS * omega_m;
    float th_e    = POLE_PAIRS * theta_m + omega_e * 1.5f * TS;
    float s = sinf(th_e), c = cosf(th_e);

    /* Clarke */
    float i_alpha = ia;
    float i_beta  = (ia + 2.0f * ib) * SQRT3_INV;

    /* Park */
    float id =  i_alpha * c + i_beta * s;
    float iq = -i_alpha * s + i_beta * c;

    /* Current limit on references */
    float imag = sqrtf(m->id_ref * m->id_ref + m->iq_ref * m->iq_ref);
    float scale = (imag > m->imax) ? (m->imax / imag) : 1.0f;
    float id_ref = m->id_ref * scale;
    float iq_ref = m->iq_ref * scale;

    /* Voltage limit (SVPWM linear range) */
    float vmax = m->vdc * SQRT3_INV;

    /* Decoupling feedforward */
    float ff_d = -omega_e * m->Lq * iq;
    float ff_q =  omega_e * (m->Ld * id + m->lambda_pm);

    /* d-axis priority */
    float vd = pi_run(&m->pid, id_ref - id, ff_d, TS, vmax);
    float vq_lim = sqrtf(fmaxf(vmax * vmax - vd * vd, 0.0f));
    float vq = pi_run(&m->piq, iq_ref - iq, ff_q, TS, vq_lim);

    /* Inverse Park */
    float v_alpha = vd * c - vq * s;
    float v_beta  = vd * s + vq * c;

    /* Inverse Clarke */
    float va = v_alpha;
    float vb = -0.5f * v_alpha + SQRT3_BY_2 * v_beta;
    float vc = -0.5f * v_alpha - SQRT3_BY_2 * v_beta;

    /* Min-max zero-sequence injection (SVPWM equivalent) */
    float vhi = fmaxf(va, fmaxf(vb, vc));
    float vlo = fminf(va, fminf(vb, vc));
    float v0  = -0.5f * (vhi + vlo);

    duty[0] = 0.5f + (va + v0) / m->vdc;
    duty[1] = 0.5f + (vb + v0) / m->vdc;
    duty[2] = 0.5f + (vc + v0) / m->vdc;
}
```

### Integration in Robotic and Automated Systems

#### Joint Torque Production

For a geared joint with ratio $N$ and efficiency $\eta$, the joint torque is approximately:

$$\tau_{joint} = N\,\eta\,K_t\, i_q$$

The rotor inertia reflected to the joint is $N^2 J_{rotor}$, which is why low gear ratios (quasi-direct-drive) improve backdrivability and force-control fidelity. Higher ratios increase torque density but reduce transparency.

#### Torque and Impedance Control

When higher-level controllers (impedance, admittance, computed torque) command joint torque, the current loop acts as the torque actuator. Its bandwidth should be at least several times higher than the outer control bandwidth so that torque delay stays negligible.

Real-world effects that degrade the $K_t$ assumption include:

- Magnet temperature (NdFeB remanence decreases with temperature, on the order of −0.1% per °C depending on grade).
- Magnetic saturation at high current (reduced effective $K_t$).
- Cogging torque and torque ripple from non-ideal back-EMF waveforms.
- Friction and transmission compliance between the motor and joint output.

#### Safety and Protection

Drive firmware typically implements:

- Overcurrent, overvoltage, undervoltage, and overtemperature trips (hardware comparators plus firmware).
- Encoder fault and angle-jump detection.
- Safe Torque Off (STO) that removes gate-drive power independent of firmware.
- Current derating based on a thermal model of winding and driver temperature.
- Regenerative energy handling on the DC bus (brake chopper or bus capacitance sizing).

### Common Pitfalls

| Symptom | Likely cause |
| --- | --- |
| Motor vibrates or runs rough at start | Wrong encoder offset or direction, wrong pole-pair count |
| Torque lower than expected | Mismatched Clarke/Park scaling convention, angle misalignment, wrong $K_t$ |
| Current loop oscillates at high speed | Missing delay compensation, bandwidth too high for sampling rate |
| Noisy current or erratic behavior | ADC sampled during switching edges, poor PWM-ADC synchronization |
| Current distortion near zero crossing | Uncompensated dead time |
| Loses control at high speed | Voltage saturation, missing anti-windup, no field weakening |
| Drifting current at zero command | Uncalibrated offset |
| Saturation oscillation after a large step | Integrator windup without anti-windup |

### Verification and Testing

- **Open-loop checks:** apply fixed $v_d$ and verify rotor alignment and current waveform symmetry.
- **Step response:** command a step in $i_d^*$ or $i_q^*$ with the rotor locked (for $i_q$, blocked shaft or $d$-axis only) and compare the rise time against $\approx 2.2/\alpha$ for a first-order response.
- **Bode or chirp test:** inject a swept sinusoid into the current reference and measure closed-loop magnitude and phase.
- **Torque verification:** use a load cell or torque sensor to validate $K_t$ across current and temperature.
- **Hardware-in-the-loop or simulation:** validate current limits, anti-windup, and fault handling before running on real hardware.

All numerical values here are illustrative. Actual behavior varies with motor, inverter, sensing hardware, firmware timing, and operating conditions.

**Conclusion**

Field Oriented Control reduces a three-phase AC machine to a pair of decoupled, DC-like current loops in the rotor frame, giving precise, fast, and efficient torque control. Its performance depends on accurate parameters, correct angle alignment, synchronized current sampling, delay and dead-time compensation, and proper voltage and current limiting. In robotic systems it is the foundation of torque-controlled actuators, with position, velocity, and impedance controllers layered on top.

**Related Topics**

- Space Vector PWM and overmodulation strategies
- Dead-time compensation and inverter nonlinearity modeling
- Sensorless observers: sliding mode, extended Kalman filter, PLL
- High-frequency signal injection for zero-speed estimation
- Field weakening and MTPA/MTPV control for interior PM machines
- Direct Torque Control and Model Predictive Control as alternatives
- Encoder selection, interpolation, and angle error compensation
- Cogging torque and torque ripple compensation
- Series elastic actuators and torque sensing in joint modules
- CiA 402 drive profile, EtherCAT servo drive integration
- Thermal modeling and current derating
- Functional safety (STO, SS1, SIL/PL) for servo drives