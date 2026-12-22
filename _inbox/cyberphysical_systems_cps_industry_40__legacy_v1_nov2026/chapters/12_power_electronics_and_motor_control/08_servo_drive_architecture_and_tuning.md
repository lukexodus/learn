## Servo Drive Architecture and Tuning


### Introduction and Scope

A **servo drive** is a power-electronic converter with an embedded real-time controller that regulates the torque, speed, and position of a motor, usually a permanent-magnet synchronous motor (PMSM), using feedback from position and current sensors. In a Cyber-Physical System (CPS) it is the actuation layer that turns the digital motion setpoints of a PLC, motion controller, or CNC into physical motion. In an Industry 4.0 plant it is also a high-rate data source (currents, following error, temperatures, DC-bus state) that feeds condition monitoring and digital-twin models.

This reference covers the hardware and software architecture of a servo drive, the motor and control theory behind it (field-oriented control and the cascaded loops), a systematic tuning methodology, network and safety integration, and Industry 4.0 aspects. Behavior, parameter names, default values, and limits vary by drive vendor, firmware version, motor, and mechanics, so treat numeric ranges as typical guidance rather than guarantees.

**Key Points**

- A servo drive is a **cascade of nested control loops** (current → velocity → position), each roughly 4–10× slower than the loop inside it.
- The **current loop** is designed from the motor's electrical model ($R$, $L$) and is close to a solved problem via pole-zero cancellation. Most tuning effort goes into the **velocity loop** and the mechanics it drives.
- **Mechanical resonance** (compliance between motor and load) is the dominant practical limit on achievable bandwidth. Notch filters, low-pass filters, and load-side feedback address it.
- **Feedforward** (velocity, acceleration, friction, gravity) removes the tracking burden from the feedback loops and reduces following error without reducing stability margins.
- Tuning is **model-first, measure-second**: identify inertia and friction, compute initial gains, then verify with step and frequency-response measurements.
- Networked drives (for example EtherCAT with the CiA 402 profile) split the loops between the master and the drive. Cycle time and jitter directly affect achievable position-loop performance.
- Functional safety (STO, SS1, SLS, and related functions from IEC 61800-5-2) is an integrated part of modern servo drive architecture.

### System Architecture

#### Functional Layers

| Layer | Function | Typical Elements |
| --- | --- | --- |
| Network / Application | Setpoints, state machine, diagnostics | EtherCAT (CoE, CiA 402), PROFINET (PROFIdrive), CANopen, Ethernet/IP, OPC UA, TSN |
| Motion / Trajectory | Profile generation, interpolation, gearing/camming | Jerk-limited S-curve profiles, electronic gearing, cam tables |
| Position loop | Closes loop on shaft or load position | P controller + velocity/acceleration feedforward |
| Velocity loop | Closes loop on speed | PI controller + filters (notch, low-pass), velocity observer |
| Current / Torque loop | Regulates $i_d$, $i_q$ | Dual PI with cross-coupling decoupling, FOC transforms |
| Modulation | Converts voltage commands to gate signals | SVPWM, dead-time compensation, DC-bus compensation |
| Power stage | Energy conversion | Rectifier, DC-link, brake chopper, IGBT/SiC/GaN inverter |
| Sensing | Feedback | Phase current sensors, DC-bus voltage, encoder/resolver, temperature |
| Safety & Protection | Hazard reduction | STO, SS1, SLS, overcurrent, thermal, encoder monitoring |

#### Cascaded Control Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" role="img" aria-label="Cascaded servo control structure (svg_diagram)">
<title>Cascaded Servo Control Structure (svg_diagram)</title>
<text x="450" y="16" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Cascaded Servo Control Structure (svg_diagram)</text>
<rect x="10" y="100" width="100" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="60" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Trajectory</text>
<text x="60" y="143" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Generator</text>
<rect x="180" y="100" width="90" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="225" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Position</text>
<text x="225" y="143" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">P gain</text>
<rect x="340" y="100" width="90" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="385" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Velocity PI</text>
<text x="385" y="143" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">+ filters</text>
<rect x="500" y="100" width="100" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="550" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Current PI</text>
<text x="550" y="143" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">(dq, FOC)</text>
<rect x="630" y="100" width="90" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="675" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">SVPWM +</text>
<text x="675" y="143" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Inverter</text>
<rect x="750" y="100" width="100" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="800" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">PMSM +</text>
<text x="800" y="143" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Load</text>
<circle cx="150" cy="130" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="310" cy="130" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="470" cy="130" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="110" y1="130" x2="138" y2="130" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="162" y1="130" x2="180" y2="130" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="270" y1="130" x2="298" y2="130" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="322" y1="130" x2="340" y2="130" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="430" y1="130" x2="458" y2="130" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="482" y1="130" x2="500" y2="130" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="130" x2="630" y2="130" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="720" y1="130" x2="750" y2="130" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="130" y="114" font-family="sans-serif" font-size="12" fill="currentColor">+</text>
<text x="290" y="114" font-family="sans-serif" font-size="12" fill="currentColor">+</text>
<text x="450" y="114" font-family="sans-serif" font-size="12" fill="currentColor">+</text>
<text x="156" y="158" font-family="sans-serif" font-size="14" fill="currentColor">−</text>
<text x="316" y="158" font-family="sans-serif" font-size="14" fill="currentColor">−</text>
<text x="476" y="158" font-family="sans-serif" font-size="14" fill="currentColor">−</text>
<polyline points="40,100 40,65 310,65 310,118" fill="none" stroke="currentColor" stroke-width="1.3" stroke-dasharray="5 4" marker-end="url(#arr)" />
<text x="120" y="59" font-family="sans-serif" font-size="11" fill="currentColor">velocity feedforward</text>
<polyline points="80,100 80,38 470,38 470,118" fill="none" stroke="currentColor" stroke-width="1.3" stroke-dasharray="5 4" marker-end="url(#arr)" />
<text x="330" y="33" font-family="sans-serif" font-size="11" fill="currentColor">acceleration / torque feedforward</text>
<polyline points="800,160 800,250 150,250" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="150" y1="250" x2="150" y2="142" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="310" y1="250" x2="310" y2="142" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="250" x2="470" y2="142" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="150" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">θ (encoder)</text>
<text x="310" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">ω (derived / observer)</text>
<text x="470" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">i_d, i_q (from phase currents)</text>
<text x="640" y="243" font-family="sans-serif" font-size="11" fill="currentColor">encoder + current sensing</text>
</svg>

The three summing junctions correspond to the position, velocity, and current loops from the outermost to the innermost. The dashed lines are feedforward paths that inject the trajectory's derivatives directly into the inner loops.

### Power Stage

#### Rectifier, DC-Link, and Regeneration

- **Rectifier**: A diode bridge (single-phase or three-phase) converts mains AC to DC. Many drives share a common DC bus across axes, and some use an active front end (AFE) for regeneration to the grid.
- **DC-link**: Electrolytic or film capacitors smooth the bus and supply the instantaneous power the inverter draws. Nominal bus voltage is approximately $1.35\,V_{LL}$ for a three-phase supply (about 540 V for 400 V mains) and about $\sqrt{2}\,V_{ac}$ for single-phase (about 325 V for 230 V).
- **Pre-charge**: A resistor or NTC limits capacitor inrush at power-up and is bypassed by a relay or thyristor once the bus is charged.
- **Brake chopper and resistor**: During deceleration or vertical-axis lowering, the motor regenerates energy into the DC-link and raises the bus voltage. A chopper switches a resistor across the bus above a threshold to dissipate this energy. Undersized braking capacity is a common cause of DC-bus overvoltage faults.

#### Inverter and Voltage Limits

A three-phase two-level voltage-source inverter with six switches (IGBTs at mains voltage, MOSFETs or GaN at low voltage, SiC at high efficiency or high frequency) synthesizes phase voltages by PWM. With space-vector PWM (SVPWM) the maximum linear-range phase-voltage amplitude and line-to-line RMS voltage are:

$$V_{ph,max} = \frac{V_{dc}}{\sqrt{3}}, \qquad V_{LL,rms,max} = \frac{V_{dc}}{\sqrt{2}}$$

The controller's voltage commands must satisfy the circular constraint $v_d^2 + v_q^2 \le V_{max}^2$, where $V_{max}$ is a margin (commonly 90–95%) of $V_{ph,max}$. This constraint determines the base speed above which the drive runs out of voltage and field weakening or torque derating is required.

**Key design considerations:**

- **Switching frequency $f_{sw}$**: Typically 4–16 kHz for IGBT drives, higher for SiC/GaN or low-inductance motors. Higher $f_{sw}$ reduces current ripple and allows faster loops but increases switching loss.
- **Dead time**: A blanking interval (hundreds of ns to a few µs) prevents shoot-through in each half-bridge. It causes voltage distortion that depends on current polarity, so drives apply dead-time compensation to reduce torque ripple at low speed.
- **Gate drivers**: Isolated drivers with desaturation (DESAT) detection, Miller clamp, and under-voltage lockout protect the switches.
- **Current sensing**: Phase shunts with amplifiers or isolated delta-sigma modulators, or Hall/fluxgate sensors. Sampling is synchronized to the PWM midpoint, where the switching ripple averages out and the sample approximates the mean current over the period.

### Feedback Devices

Position feedback quality bounds achievable performance. Noise and quantization in the position signal are amplified by differentiation into velocity and by the velocity-loop gain into torque command noise.

| Device | Signal / Interface | Notes |
| --- | --- | --- |
| Incremental optical encoder | A/B/Z quadrature (TTL/RS-422) | Needs commutation initialization (Hall sensors or startup alignment); counts = 4 × lines per revolution |
| Sin/cos encoder | 1 V peak-to-peak analog | Interpolation gives very high effective resolution; amplitude monitoring ($\sin^2+\cos^2$) supports diagnostics |
| Absolute serial encoder | EnDat 2.2, BiSS-C, HIPERFACE DSL, vendor protocols | Absolute position at power-up, digital transmission, often one-cable motor connection; single-turn resolution commonly in the range of 17–26 bits (device-dependent) |
| Resolver | Analog sine/cosine excitation, resolver-to-digital converter | Robust to heat and vibration; moderate resolution and accuracy |
| Hall sensors | 3 digital signals | Only 6 states per electrical revolution; used for coarse commutation |
| Magnetic encoder ICs | SPI, ABI, analog | Compact and low cost; accuracy varies with mounting |

**Velocity estimation.** Velocity is derived from position. With a simple difference over the sampling period $T_v$ and $N$ counts per revolution, the speed quantization step is:

$$\Delta\omega = \frac{2\pi}{N\,T_v}$$

**Example**

For $N = 2^{20} = 1{,}048{,}576$ counts/rev and $T_v = 125\ \mu s$ (8 kHz velocity loop): $\Delta\omega = 2\pi / (1{,}048{,}576 \times 125\times10^{-6}) \approx 0.048$ rad/s ($\approx 0.46$ rpm). With $N = 2^{17}$, the step is 8× larger ($\approx 3.7$ rpm). This quantization is why low-resolution encoders limit velocity-loop gain and low-speed smoothness.

Common mitigations are M/T (measure-period) methods, a Luenberger or PLL-type tracking observer, and low-pass filtering. A basic observer using the torque command is:

$$\dot{\hat\theta} = \hat\omega + l_1(\theta - \hat\theta), \qquad \dot{\hat\omega} = \frac{K_t i_q - \hat T_d}{J_n} + l_2(\theta - \hat\theta)$$

where $J_n$ is the nominal inertia. Observer gains $l_1, l_2$ set its bandwidth, which trades noise rejection against lag, and lag inside the velocity loop reduces phase margin.

### Motor Model and Field-Oriented Control

#### PMSM Model in the Rotating Frame

The drive controls the motor in the rotor-synchronous $d$–$q$ frame, where $d$ is aligned with the rotor magnet flux and $q$ is 90° ahead. Stator currents become DC quantities in steady state, so ordinary PI controllers can regulate them with zero steady-state error. The electrical angle is $\theta_e = p\,\theta_m$, with $p$ the pole-pair count.

The Clarke transform maps three-phase currents to the stationary $\alpha\beta$ frame (amplitude-invariant form), and the Park transform rotates into $dq$:

$$i_\alpha = i_a, \qquad i_\beta = \frac{1}{\sqrt{3}}\left(i_a + 2 i_b\right)$$



$$i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e, \qquad i_q = -i_\alpha\sin\theta_e + i_\beta\cos\theta_e$$

The voltage equations are:

$$v_d = R\,i_d + L_d\frac{di_d}{dt} - \omega_e L_q i_q$$



$$v_q = R\,i_q + L_q\frac{di_q}{dt} + \omega_e\left(L_d i_d + \lambda_m\right)$$

with electrical speed $\omega_e = p\,\omega_m$ and permanent-magnet flux linkage $\lambda_m$. The electromagnetic torque (amplitude-invariant convention) is:

$$T_e = \frac{3}{2}\,p\left[\lambda_m i_q + (L_d - L_q)\,i_d i_q\right]$$

For a surface-mounted PMSM ($L_d \approx L_q$), torque is proportional to $i_q$ alone: $T_e = K_t i_q$ with $K_t = \tfrac{3}{2}p\lambda_m$. The torque constant is stated on datasheets per RMS or peak current depending on the vendor, so check the convention. For interior PMSMs, a nonzero $i_d$ adds reluctance torque, and **maximum torque per ampere (MTPA)** control picks the $(i_d, i_q)$ pair that minimizes current for a given torque. Above base speed, **field weakening** injects negative $i_d$ to reduce back-EMF within the voltage and current limits.

The mechanical equation used for velocity-loop design is:

$$J\frac{d\omega_m}{dt} = T_e - B\,\omega_m - T_c\,\mathrm{sgn}(\omega_m) - T_L$$

where $J$ is total inertia, $B$ is viscous friction, $T_c$ is Coulomb friction, and $T_L$ is load or disturbance torque.

#### FOC Execution Sequence (per PWM period)

1. Trigger ADC at the PWM midpoint; read $i_a$, $i_b$ (and $i_c$ if measured) and $V_{dc}$.
2. Read the rotor angle and predict it forward to compensate computation and PWM delay: $\theta_e' = \theta_e + \omega_e T_{delay}$.
3. Apply Clarke and Park transforms to obtain $i_d, i_q$.
4. Run the $d$ and $q$ PI controllers with decoupling feedforward terms.
5. Apply the voltage-vector limit (commonly with $d$-axis priority) and anti-windup.
6. Apply the inverse Park transform, SVPWM, and dead-time compensation; write the compare registers for the next PWM period.

### Cascaded Control Loops

#### Loop Hierarchy

| Loop | Typical update rate | Typical bandwidth | Typical controller |
| --- | --- | --- | --- |
| Current (torque) | Equal to PWM rate, 8–20 kHz | 0.5–3 kHz (higher for SiC/GaN and low-inductance motors) | PI + decoupling |
| Velocity | 2–10 kHz | 50–500 Hz | PI + notch/low-pass filters |
| Position | 1–4 kHz | 10–100 Hz | P + velocity and acceleration feedforward |

These are typical ranges, not universal limits. The **separation rule** is that each outer loop should have a bandwidth about 4–10× lower than the loop it commands, so the outer loop can treat the inner loop as approximately unity gain.

#### Current Loop Design

For one axis, the electrical plant is first-order: $G_i(s) = \dfrac{1}{Ls + R}$. With a PI controller $C_i(s) = K_{p,i} + K_{i,i}/s$, choosing

$$K_{p,i} = \omega_{ci}\,L, \qquad K_{i,i} = \omega_{ci}\,R$$

cancels the plant pole with the controller zero ($K_{i,i}/K_{p,i} = R/L$), leaving an open loop $\omega_{ci}/s$ and a closed loop $\dfrac{\omega_{ci}}{s + \omega_{ci}}$ with bandwidth $\omega_{ci}$ (rad/s). Cross-coupling terms are cancelled by feedforward:

$$v_d^{*} = v_d^{PI} - \omega_e L_q i_q, \qquad v_q^{*} = v_q^{PI} + \omega_e\left(L_d i_d + \lambda_m\right)$$

**Practical limits on $\omega_{ci}$:**

- **Delay**: Sampling, computation, and PWM update introduce a delay of roughly $T_d \approx 1.5\,T_s$. This adds phase lag $\omega T_d$ at the crossover, so the phase margin is approximately $90^\circ - \omega_{ci}T_d\cdot(180/\pi)$. For $f_{ci} = 1$ kHz and $f_{sw} = 16$ kHz ($T_s = 62.5\ \mu s$, $T_d \approx 94\ \mu s$), the lag is about 34°, leaving roughly 56° of margin. A common guideline is $f_{ci} \lesssim f_{sw}/10$.
- **Parameter error**: Resistance changes with temperature and inductance with saturation, so the cancellation is imperfect. Adequate margin keeps the loop robust to this.
- **Voltage saturation**: Current-step response is limited by available bus voltage, so large-signal response is slower than the linear model predicts.

#### Velocity Loop Design

With the current loop approximated as unity (or as a first-order lag $1/(\tau_c s+1)$, $\tau_c = 1/\omega_{ci}$), the plant from $i_q^{*}$ to speed is $\dfrac{K_t}{Js + B}$. Neglecting $B$ and using a PI controller $C_\omega(s) = K_{p,\omega} + K_{i,\omega}/s$:

$$L_\omega(s) \approx \frac{K_t\left(K_{p,\omega}s + K_{i,\omega}\right)}{J s^2}$$

Choosing the crossover $\omega_{c\omega}$ and placing the integral corner $\omega_i = K_{i,\omega}/K_{p,\omega}$ below it gives:

$$K_{p,\omega} = \frac{J\,\omega_{c\omega}}{K_t}, \qquad K_{i,\omega} = K_{p,\omega}\,\omega_i, \qquad \omega_i = \frac{\omega_{c\omega}}{n}\ \ (n \approx 4\text{–}10)$$

The phase margin of this idealized loop is $\phi_m \approx \arctan(\omega_{c\omega}/\omega_i)$, before subtracting lag from the current loop, velocity filter, and delays. With $n = 4$, this is about 76° before those lags. Larger $n$ improves phase margin and reduces overshoot but leaves more low-frequency disturbance error, since $K_{i,\omega}$ sets how quickly a load-torque step is rejected.

A PI velocity loop with a step reference overshoots because the PI zero appears in the closed-loop numerator. Setpoint weighting (a **two-degree-of-freedom** structure) reduces this without changing disturbance rejection:

$$i_q^{*} = K_{p,\omega}\left(b\,\omega^{*} - \omega\right) + K_{i,\omega}\int\left(\omega^{*} - \omega\right)dt, \qquad 0 < b \le 1$$

#### Position Loop Design

With the velocity loop approximated as unity, the position plant is an integrator ($\dot\theta = \omega$). A proportional controller $\omega^{*} = K_{pp}(\theta^{*} - \theta)$ gives the closed loop $\dfrac{K_{pp}}{s + K_{pp}}$ with bandwidth $K_{pp}$ (rad/s), which should be set roughly 4–10× below the velocity-loop crossover.

Without feedforward, following a constant-velocity command $v$ produces a steady following error:

$$e_{ss} = \frac{v}{K_{pp}}$$

For example, $K_{pp} = 131\ \text{s}^{-1}$ at $v = 314$ rad/s (3000 rpm) gives about 2.4 rad (0.38 rev) of error. With **velocity feedforward**, $\omega^{*} = K_{pp}e + \omega_{ff}$, the error at constant velocity drops to nearly zero.

#### Feedforward

Feedforward uses the known trajectory to supply what feedback would otherwise have to generate:

$$i_{q,ff} = \frac{J_n\,\dot\omega^{*} + B_n\,\omega^{*} + T_{c,n}\,\mathrm{sgn}(\omega^{*}) + T_{g}}{K_t}$$

where $T_g$ is a gravity or constant load term for vertical axes. Velocity feedforward (percent of $\dot\theta^*$) enters at the velocity-loop summing point, and acceleration feedforward enters at the current command. Model accuracy sets the benefit, and 90–100% of the identified inertia is a common feedforward setting. Overestimated feedforward causes overshoot at the end of moves.

#### Discrete Implementation Notes

- **Discretization**: Forward Euler is adequate for slow integrators, and Tustin (bilinear) is preferred for filters and when the loop bandwidth is a significant fraction of the sample rate.
- **Anti-windup**: When the output saturates (current limit, voltage limit), the integrator must not keep accumulating. Back-calculation or conditional integration are standard.
- **Saturation ordering**: The velocity-loop output feeds a dynamic current limit that accounts for the drive rating, motor thermal model, and bus voltage.
- **Timing determinism**: The current-loop ISR must complete well within the PWM period. Jitter in sampling instants adds effective noise.

### Mechanical Load Dynamics and Resonance

#### Two-Mass Model

Couplings, belts, gearboxes, and structures are compliant. The simplest useful model has a motor inertia $J_M$ and load inertia $J_L$ connected by a spring $k$ and damper $c$:

$$J_M\dot\omega_M = T_M - k(\theta_M - \theta_L) - c(\omega_M - \omega_L)$$



$$J_L\dot\omega_L = k(\theta_M - \theta_L) + c(\omega_M - \omega_L) - T_L$$

Neglecting damping, the transfer function from motor torque to motor speed is:

$$\frac{\omega_M(s)}{T_M(s)} = \frac{1}{(J_M+J_L)\,s}\cdot\frac{\dfrac{s^2}{\omega_{ar}^2}+1}{\dfrac{s^2}{\omega_{r}^2}+1}$$

with anti-resonance and resonance frequencies:

$$\omega_{ar} = \sqrt{\frac{k}{J_L}}, \qquad \omega_r = \sqrt{\frac{k\,(J_M+J_L)}{J_M J_L}} = \omega_{ar}\sqrt{1 + \frac{J_L}{J_M}}$$

The larger the load-to-motor inertia ratio, the further the resonance sits above the anti-resonance and the more pronounced the resonant peak. If the velocity-loop crossover approaches $\omega_r$, the loop goes unstable at the resonance.

**Guideline (varies by application and vendor):** Load-to-motor inertia ratios of about 1:1 to 3:1 are easy to tune, ratios up to about 10:1 are workable with stiff couplings and filters, and higher ratios usually require load-side feedback, active damping, or a redesign of the mechanics.

#### Filtering Resonance

A **notch filter** removes the resonant frequency from the torque command:

$$N(s) = \frac{s^2 + 2\zeta_z\omega_n s + \omega_n^2}{s^2 + 2\zeta_p\omega_n s + \omega_n^2}$$

The center frequency is $\omega_n$, the depth is $\zeta_z/\zeta_p$ (at $\omega_n$, $|N| = \zeta_z/\zeta_p$), and the width is set by $\zeta_p$. A notch adds phase lag below $\omega_n$ and phase lead above it, so placing it too close to the crossover erodes phase margin. Other tools are:

- **Low-pass filters** (first- or second-order) on the velocity feedback or torque command to attenuate high-frequency noise and resonances, at the cost of phase lag.
- **Adaptive notch** filters that track a resonance found by FFT of the torque or velocity signal. Behavior depends on vendor implementation.
- **Active damping / dual-loop control**: using load-side position feedback in addition to the motor encoder, or feeding back an estimated shaft-twist signal, to add damping to the resonance.
- **Input shaping and jerk-limited trajectories**: lowering the excitation the reference puts into the mechanics.

### Tuning Methodology

#### Preconditions

1. **Verify the basics**: motor wiring order, encoder polarity and direction, pole-pair count, encoder resolution, commutation offset (electrical angle alignment), and motor and drive current limits.
2. **Set protective limits**: current, torque, velocity, and position limits and following-error window, so a bad gain cannot destroy hardware.
3. **Check the mechanical setup**: coupling condition, backlash, belt tension, and friction should be in their final state, because tuning to the wrong mechanics wastes effort.
4. **Confirm the DC-bus and brake system** can handle the intended decelerations.

#### Tuning Sequence

```mermaid
flowchart TD
    A[Verify wiring, motor data, feedback polarity, limits] --> B[Commutation offset / phase alignment]
    B --> C[Identify R and L, tune current loop]
    C --> D[Identify inertia and friction]
    D --> E[Tune velocity loop: Kp, then Ki]
    E --> F{Resonance visible in Bode or torque signal?}
    F -- Yes --> G[Add notch or low-pass filter]
    G --> E
    F -- No --> H[Tune position loop Kpp and add feedforward]
    H --> I[Validate: step response, following error, Bode, thermal]
    I --> J{Specification met?}
    J -- No --> E
    J -- Yes --> K[Freeze parameters, archive, version-control]
```

**Step details:**

1. **Current loop**: Most drives identify $R$ and $L$ automatically (by injecting test voltages) and set $K_{p,i}$, $K_{i,i}$ from the pole-zero cancellation formulas. Manual adjustment is rarely needed. Check the current step response for a rise time consistent with the target bandwidth and negligible overshoot.
2. **Inertia and friction identification**: Run a torque-step or sinusoidal motion test and estimate $J$ from $J \approx K_t\,i_q / \dot\omega$. Estimate $T_c$ and $B$ from steady-state torque at several constant speeds.
3. **Velocity loop**: Start with $K_{p,\omega} = J\omega_{c\omega}/K_t$ for a conservative $\omega_{c\omega}$, with the integral corner at $\omega_{c\omega}/8$ or lower. Increase $K_{p,\omega}$ gradually while observing step response and torque-command noise. At the point of audible noise or sustained ringing, reduce by 30–50% to leave margin. Then increase $K_{i,\omega}$ until disturbance rejection is acceptable without excessive overshoot.
4. **Filters**: Inspect the torque-command spectrum or a measured Bode plot for resonant peaks. Place notches on the peaks and re-verify phase margin.
5. **Position loop**: Set $K_{pp}$ to roughly 1/4 to 1/10 of the velocity-loop crossover (rad/s). Enable velocity feedforward, then acceleration feedforward, checking that following error decreases without overshoot at move ends.
6. **Validation**: Test the actual motion profiles at full speed and load, and check settling time, following error, torque and current peaks, and temperature rise.

#### Performance Metrics

| Metric | Meaning | Typical Target |
| --- | --- | --- |
| Bandwidth | Frequency where closed-loop gain falls to -3 dB | Application-driven |
| Phase margin | Distance of open-loop phase from -180° at gain crossover | 45–60° or more |
| Gain margin | Gain increase before instability | 6 dB or more, preferably 10 dB |
| Peak sensitivity $M_s$ | $\max\lvert 1/(1+L(j\omega))\rvert$ | Below about 1.5–2 (3.5–6 dB) |
| Overshoot | Peak above final value in a step | Application-driven, often below 5–10% |
| Settling time | Time to stay within ±2% of target | Application-driven |
| Following error | Reference minus actual position | Below process tolerance during motion |
| In-position time | Time from end of move to within window | Application-driven |

#### Measuring Frequency Response

Most drive commissioning tools inject a swept sine (or chirp / PRBS) signal into the torque or velocity command and measure the response, from which they compute:

- **Plant Bode plot** ($i_q^{*}$ or torque command → velocity), showing inertia slope, resonance and anti-resonance, and delay.
- **Open-loop Bode plot** $L(j\omega) = C(j\omega)G(j\omega)$, giving gain and phase margins.
- **Sensitivity function** $S = 1/(1+L)$, whose peak shows robustness and disturbance amplification.

#### Autotuning Approaches

| Approach | How It Works | Limitations |
| --- | --- | --- |
| Model-based (inertia ID + formula) | Identify $J$, then compute gains for a chosen bandwidth | Assumes rigid load; may excite resonance |
| Relay feedback | Induces a limit cycle to find the critical gain and frequency | Sensitive to friction and backlash |
| Frequency-response based | Measures the plant with chirp / PRBS, fits controller and filters | Needs safe excitation range; longer test |
| Adaptive / online | Adjusts gains or notches while running | Behavior is vendor-specific and must be validated |
| Data-driven / ML-assisted | Optimizes gains using logged trajectories [Inference] | Requires good data and safe exploration; validation is essential |

Classical Ziegler–Nichols rules are generally a poor fit for servo loops because they target a quarter-decay response that is too oscillatory for motion control.

#### Symptom-to-Cause Guide

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| High-pitched buzzing at standstill or in motion | Velocity gain too high; encoder quantization noise; resonance | Lower $K_{p,\omega}$; add low-pass filter; notch at resonance; improve velocity estimation |
| Low-frequency oscillation or hunting | Integral too strong; low phase margin | Reduce $K_{i,\omega}$ (raise $T_i$); reduce gain |
| Overshoot on position moves | Position gain too high; integral windup; excessive feedforward | Lower $K_{pp}$; reduce feedforward; apply setpoint weighting; use jerk-limited profile |
| Large following error during acceleration | Missing or low acceleration feedforward | Increase acceleration feedforward toward identified inertia |
| Limit cycle at standstill | Stiction with integral action; backlash | Lower $K_{i,\omega}$; friction compensation; dither; reduce backlash |
| Fixed-frequency whine or vibration | Mechanical resonance | Notch filter; stiffer coupling; load-side damping |
| Torque ripple at low speed | Cogging; current-sensor offset or gain error; dead-time distortion | Offset calibration; dead-time compensation; cogging compensation table |
| DC-bus overvoltage on deceleration | Regenerated energy exceeds absorption | Larger or additional braking resistor; longer decel ramp; regenerative front end |
| Instability when load changes | Inertia variation | Gain scheduling; adaptive tuning; conservative gains for worst case |
| Overtemperature or I²t trip | Duty cycle exceeds continuous rating | Re-size motor or drive; reduce peak acceleration; improve cooling |

### Trajectory Generation

The reference profile determines how hard the mechanics are excited. Common profiles:

- **Trapezoidal velocity** (constant acceleration): simple, but the acceleration step gives infinite jerk, which excites resonance.
- **S-curve (jerk-limited)**: limits the rate of change of acceleration, reducing vibration and mechanical stress at the cost of longer move time.
- **Polynomial / spline**: smooth trajectories for multi-axis interpolation, for example fifth-order polynomials with continuous position, velocity, and acceleration.

In cyclic synchronous modes the master computes the profile and sends setpoints every network cycle; in profile modes the drive generates it internally.

### Worked Example: Sizing and Gain Computation

#### Torque Sizing

Consider a direct-drive axis with motor inertia $J_M = 1.5\times10^{-4}\ \text{kg·m}^2$ and load inertia $J_L = 5.0\times10^{-4}\ \text{kg·m}^2$ (load-to-motor ratio about 3.3:1), a constant friction/load torque of 0.5 N·m during motion, and this cycle: accelerate to 3000 rpm ($314.16$ rad/s) in 50 ms, cruise for 100 ms, decelerate in 50 ms, dwell for 300 ms (period 0.5 s).

Angular acceleration: $\alpha = 314.16/0.05 \approx 6283\ \text{rad/s}^2$. Inertial torque: $(J_M+J_L)\alpha = 6.5\times10^{-4}\times 6283 \approx 4.08$ N·m.

| Phase | Duration | Torque |
| --- | --- | --- |
| Acceleration | 50 ms | $4.08 + 0.5 = 4.58$ N·m |
| Cruise | 100 ms | $0.5$ N·m |
| Deceleration | 50 ms | $-4.08 + 0.5 = -3.58$ N·m |
| Dwell | 300 ms | $0$ N·m (assumed) |

$$T_{rms} = \sqrt{\frac{4.58^2(0.05) + 0.5^2(0.10) + 3.58^2(0.05)}{0.5}} \approx 1.85\ \text{N·m}$$

The peak torque is 4.58 N·m. For $K_t = 0.8$ N·m/A (per peak $i_q$), the peak $q$-axis current is about 5.7 A. The motor's continuous torque rating must exceed $T_{rms}$ (with margin, and derated for ambient temperature), and the drive and motor peak ratings must exceed the peak values. The bus voltage must also support the peak speed plus the voltage drop $L\,di/dt$ during acceleration.

#### Gain Computation and Simulation

**Example**

The script below computes current, velocity, and position gains from the formulas above, evaluates the speed loop's margins, simulates the closed-loop step responses, and designs a discrete notch filter. The speed loop model includes the current loop as a first-order lag. Motor and drive parameters are illustrative assumed values.

```python
import numpy as np
from scipy import signal

# Illustrative parameters (assumed)
R, L   = 0.50, 2.0e-3          # ohm, H
Kt     = 0.80                  # N*m/A (per peak i_q)
J      = 1.5e-4 + 5.0e-4       # kg*m^2 (motor + load)
f_ci   = 1000.0                # Hz, current-loop bandwidth
ratio  = 8.0                   # current / speed bandwidth ratio
zeta   = 4.0                   # speed crossover / integral corner

w_ci = 2*np.pi*f_ci
w_cw = w_ci/ratio
Kp_i, Ki_i = w_ci*L, w_ci*R            # current PI
Kp_w = J*w_cw/Kt                        # speed PI
Ki_w = Kp_w*w_cw/zeta
Kp_p = w_cw/6.0                         # position P
tau_c = 1.0/w_ci                        # current loop approximated as 1/(tau*s+1)

print(f"Current loop : Kp={Kp_i:.3f} V/A, Ki={Ki_i:.1f} V/(A*s)")
print(f"Speed loop   : wc={w_cw:.1f} rad/s ({w_cw/2/np.pi:.1f} Hz), "
      f"Kp={Kp_w:.4f} A/(rad/s), Ki={Ki_w:.3f} A/rad")
print(f"Position loop: Kpp={Kp_p:.1f} 1/s ({Kp_p/2/np.pi:.1f} Hz)")

# Speed open loop: Kt*(Kp s + Ki) / (J s^2 (tau s + 1))
num_L = Kt*np.array([Kp_w, Ki_w])
den_L = np.array([J*tau_c, J, 0.0, 0.0])
w = np.logspace(0, 5, 20000)
_, H = signal.freqs(num_L, den_L, w)
mag, phase = np.abs(H), np.unwrap(np.angle(H))
i = np.where(np.diff(np.sign(mag - 1.0)))[0][0]
pm = 180.0 + np.degrees(phase[i])
j = np.where(np.diff(np.sign(phase + np.pi)))[0]
gm = -20*np.log10(mag[j[0]]) if len(j) else float("inf")
print(f"Speed loop crossover = {w[i]/2/np.pi:.1f} Hz, PM = {pm:.1f} deg, GM = {gm:.1f} dB")

# Closed-loop speed and position step responses
num_T, den_T = num_L, den_L + np.concatenate([[0, 0], num_L])

def metrics(t, y):
    os_ = (y.max() - 1.0)*100
    tr  = t[np.argmax(y >= 0.9)] - t[np.argmax(y >= 0.1)]
    out = np.where(np.abs(y - 1.0) > 0.02)[0]
    ts  = t[out[-1] + 1] if len(out) else 0.0
    return os_, tr*1e3, ts*1e3

t = np.linspace(0, 0.05, 20001)
_, y = signal.step((num_T, den_T), T=t)
print("Speed step: overshoot=%.1f %%, rise=%.2f ms, settle=%.2f ms" % metrics(t, y))

num_P = Kp_p*num_T
den_P = np.polymul(den_T, [1.0, 0.0])
den_PC = den_P.copy(); den_PC[-len(num_P):] += num_P
t2 = np.linspace(0, 0.2, 40001)
_, yp = signal.step((num_P, den_PC), T=t2)
print("Position step: overshoot=%.2f %%, rise=%.2f ms, settle=%.2f ms" % metrics(t2, yp))

# Discrete notch (bilinear with prewarping so the notch lands on fn)
fs, fn, zz, zp = 8000.0, 800.0, 0.05, 0.5      # depth = zz/zp = 0.1 (-20 dB)
wa = 2*fs*np.tan(np.pi*fn/fs)
b, a = signal.bilinear([1, 2*zz*wa, wa**2], [1, 2*zp*wa, wa**2], fs=fs)
print("Notch b =", np.round(b, 6)); print("Notch a =", np.round(a, 6))
for f in [100.0, 400.0, 800.0, 1600.0]:
    _, h = signal.freqz(b, a, worN=[2*np.pi*f/fs])
    print(f"  {f:6.0f} Hz: gain={20*np.log10(abs(h[0])):6.2f} dB, "
          f"phase={np.degrees(np.angle(h[0])):7.2f} deg")
```

**Output**

```text
Current loop : Kp=12.566 V/A, Ki=3141.6 V/(A*s)
Speed loop   : wc=785.4 rad/s (125.0 Hz), Kp=0.6381 A/(rad/s), Ki=125.298 A/rad
Position loop: Kpp=130.9 1/s (20.8 Hz)
Speed loop crossover = 127.6 Hz, PM = 69.0 deg, GM = inf dB
Speed step: overshoot=14.9 %, rise=1.64 ms, settle=13.39 ms
Position step: overshoot=-0.00 %, rise=15.25 ms, settle=31.62 ms
Notch b = [ 0.795575 -1.250516  0.750148]
Notch a = [ 1.       -1.250516  0.545723]
     100 Hz: gain =  -0.06 dB, phase =   -6.29 deg
     400 Hz: gain =  -1.47 dB, phase =  -28.94 deg
     800 Hz: gain = -20.00 dB, phase =   -0.00 deg
   1600 Hz: gain =  -1.17 dB, phase =   26.01 deg
```

**Interpretation:**

- The computed crossover (127.6 Hz) is slightly above the 125 Hz design target because the PI zero adds gain near crossover, and the phase margin of about 69° is consistent with the $\arctan(\omega_c/\omega_i) \approx 76^\circ$ estimate minus lag from the current loop.
- The infinite gain margin is an artifact of this idealized model, which has no sampling delay, velocity filter, or resonance. A real loop has additional lag and shows a finite gain margin.
- The ~15% speed-step overshoot comes from the PI zero in the closed loop, and setpoint weighting ($b<1$) or a reference filter reduces it. The position response is well damped because the P-only outer loop sees a much faster inner loop.
- The notch attenuates 800 Hz by exactly 20 dB but adds about 29° of phase lag at 400 Hz, which illustrates why notch placement close to the crossover costs phase margin.

### Firmware Skeleton

**Example**

A PI regulator with back-calculation anti-windup and the current-loop interrupt structure for an FOC drive in C (illustrative, not vendor code):

```c
typedef struct {
    float kp, ki, kb;       /* gains; kb: back-calculation gain, often ~ ki/kp */
    float ts;               /* sample period [s] */
    float integ;            /* integrator state */
    float out_min, out_max; /* output limits */
} pi_t;

static inline float pi_step(pi_t *c, float err, float ff)
{
    float u_unsat = c->kp * err + c->integ + ff;
    float u = fminf(fmaxf(u_unsat, c->out_min), c->out_max);
    /* integrate error; bleed integrator when output is saturated */
    c->integ += c->ts * (c->ki * err + c->kb * (u - u_unsat));
    return u;
}

/* Triggered at PWM midpoint, e.g. 16 kHz */
void current_loop_isr(void)
{
    float ia, ib, ialpha, ibeta, id, iq, vd, vq, valpha, vbeta;

    adc_read_currents(&ia, &ib);                     /* sampled at PWM midpoint */
    float theta_e = enc_electrical_angle()
                  + omega_e * (1.5f * TS_PWM);       /* delay compensation */

    clarke(ia, ib, &ialpha, &ibeta);
    park(ialpha, ibeta, theta_e, &id, &iq);

    pi_d.out_max = vmax;  pi_d.out_min = -vmax;
    vd = pi_step(&pi_d, id_ref - id, -omega_e * Lq * iq);          /* decoupling */

    float vq_lim = sqrtf(fmaxf(vmax*vmax - vd*vd, 0.0f));          /* d-axis priority */
    pi_q.out_max = vq_lim;  pi_q.out_min = -vq_lim;
    vq = pi_step(&pi_q, iq_ref - iq, omega_e * (Ld * id + lambda_m));

    inv_park(vd, vq, theta_e, &valpha, &vbeta);
    svpwm_update(valpha, vbeta, vdc);                /* writes compare registers */
}
```

Here `vmax` is a fraction (typically 90–95%) of $V_{dc}/\sqrt{3}$. A production implementation adds dead-time compensation, current-offset calibration, fault interlocks, and fixed-point or hardware-accelerated math where required.

### Advanced Control Techniques

- **Disturbance observer (DOB)**: Estimates the lumped disturbance torque from the inertia model and injects its negative into the current command: $\hat T_d = Q(s)\left(K_t i_q - J_n s\,\omega\right)$, $i_{comp} = \hat T_d / K_t$. The low-pass filter $Q(s)$ limits noise amplification and sets the disturbance-rejection bandwidth. It improves rejection of load torque and unmodeled friction at the cost of sensitivity to model error.
- **Iterative learning control (ILC) and repetitive control**: For repetitive motions, use the error from the previous cycle to refine the feedforward: $u_{k+1}(t) = Q\left(u_k(t) + L\,e_k(t)\right)$. It can reduce repeatable following error substantially but does not help with non-repeatable disturbances.
- **Gain scheduling and adaptive control**: Adjust gains with inertia, position, or load (for example, robot joints where reflected inertia varies with arm configuration).
- **Cross-coupled and synchronized multi-axis control**: Cross-coupled control reduces contour error in multi-axis machining, and master-slave or synchronization control keeps gantry axes aligned. Both add coupling to the tuning.
- **Cogging and torque-ripple compensation**: Position-indexed lookup tables or harmonic current injection to cancel periodic torque disturbances.
- **Sensorless / low-resolution feedback techniques**: Back-EMF observers and high-frequency injection are used where sensors are impractical, with lower performance at low speed and standstill than encoder-based servo control.

### Network Integration (EtherCAT and CiA 402)

Networked servo drives commonly follow the **CiA 402** drive profile (IEC 61800-7-201/301 aligns with it), which defines a state machine, operating modes, and standard object dictionary entries. With EtherCAT, objects are accessed through CANopen over EtherCAT (CoE), and real-time data moves in cyclic **process data objects (PDOs)**. Distributed clocks (DC) synchronize drives to a common time base, and cycle times from about 62.5 µs to a few ms are used depending on the axis count and controller.

#### Operating Modes

| Mode (0x6060) | Value | Loops Closed in Drive | Typical Use |
| --- | --- | --- | --- |
| Profile Position (PP) | 1 | Profile + position, velocity, current | Point-to-point moves with drive-side profile |
| Profile Velocity (PV) | 3 | Profile + velocity, current | Speed control |
| Homing | 6 | Drive-side homing sequence | Reference return |
| Cyclic Synchronous Position (CSP) | 8 | Position (or interpolated), velocity, current | Coordinated multi-axis motion, CNC, robotics |
| Cyclic Synchronous Velocity (CSV) | 9 | Velocity, current | Master closes position loop |
| Cyclic Synchronous Torque (CST) | 10 | Current (torque) | Force control, master-side control |

The choice of mode determines **where the position loop runs**. In CSP, the drive closes the position loop and the master supplies a new target every cycle. In CSV and CST, the master closes outer loops, so network latency and jitter enter the loop directly.

#### Common Objects

| Index | Object | Purpose |
| --- | --- | --- |
| 0x6040 | Controlword | Commands the state machine |
| 0x6041 | Statusword | Reports drive state, warnings, target reached |
| 0x6060 / 0x6061 | Modes of operation / display | Select and confirm mode |
| 0x607A | Target position | CSP/PP setpoint |
| 0x60FF | Target velocity | CSV/PV setpoint |
| 0x6071 | Target torque | CST setpoint |
| 0x60B0 / 0x60B1 / 0x60B2 | Position / velocity / torque offset | Feedforward injection |
| 0x6064 / 0x606C / 0x6077 | Actual position / velocity / torque | Feedback |
| 0x60F4 / 0x6065 | Following error actual / window | Following-error monitoring |
| 0x60F6 / 0x60F9 / 0x60FB | Torque / velocity / position control parameter sets | Loop gains (vendor mapping varies) |

**Typical cyclic PDO mapping:** RxPDO (master → drive) carries controlword, mode of operation, target position, and torque offset. TxPDO (drive → master) carries statusword, actual position, actual torque, and following error.

#### State Machine

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled : automatic
    SwitchOnDisabled --> ReadyToSwitchOn : Shutdown (0x06)
    ReadyToSwitchOn --> SwitchedOn : Switch on (0x07)
    SwitchedOn --> OperationEnabled : Enable operation (0x0F)
    OperationEnabled --> SwitchedOn : Disable operation (0x07)
    OperationEnabled --> QuickStopActive : Quick stop (0x02)
    QuickStopActive --> SwitchOnDisabled : stopped, then disable voltage
    OperationEnabled --> FaultReaction : fault detected
    FaultReaction --> Fault : reaction complete
    Fault --> SwitchOnDisabled : Fault reset (bit 7 rising edge)
```

The drive applies torque only in **Operation Enabled**. Startup sequencing (0x06 → 0x07 → 0x0F) and fault handling logic in the master must follow the statusword, not assume the command was accepted.

**Network timing effects on tuning.** In cyclic modes, the effective delay of the position loop includes network cycle time, PDO processing, and interpolation in the drive. Jitter in setpoint arrival adds noise to the reference and is visible as following-error ripple. Drives typically interpolate between network setpoints to match their internal loop rates, and interpolation quality affects smoothness at slower cycle times.

### Safety and Protection

**Functional safety** (IEC 61800-5-2, with performance levels per ISO 13849-1 and SIL per IEC 62061 / IEC 61508) defines drive-integrated safety functions:

| Function | Description |
| --- | --- |
| STO (Safe Torque Off) | Removes the energy that can produce torque; a hardware-level function typically implemented by disabling gate-drive power or signals |
| SS1 / SS2 (Safe Stop 1 / 2) | Controlled deceleration followed by STO (SS1) or by safe operating stop (SS2) |
| SOS (Safe Operating Stop) | Holds position within a monitored window while torque is available |
| SLS (Safely Limited Speed) | Monitors speed against a limit |
| SDI (Safe Direction) | Prevents motion in a specified direction |
| SBC (Safe Brake Control) | Safe control of a holding brake |
| SLP (Safely Limited Position) | Monitors position against a limit |

Safe communication with a safety controller uses safety protocols on the fieldbus, such as FSoE (Fail Safe over EtherCAT), PROFIsafe, or CIP Safety. Safety functions that monitor speed or position need safety-rated feedback (often dual-channel encoders or certified single-encoder architectures).

**Drive protection functions** (not the same as certified safety functions):

- Instantaneous overcurrent and DESAT (short-circuit) detection in hardware.
- DC-bus overvoltage and undervoltage.
- $I^2t$ or thermal-model-based overload protection for the drive and motor, plus motor temperature sensors (PTC, KTY, Pt1000).
- Following-error window, velocity and position limits, and software limit switches.
- Encoder diagnostics: communication CRC errors, signal-amplitude monitoring, and position-plausibility checks.
- Phase-loss, ground-fault, and brake-circuit monitoring.

### Industry 4.0 Integration

- **Condition monitoring and predictive maintenance**: Drives sample current, torque, following error, velocity ripple, temperature, and bus state at loop rates. Trends such as rising friction torque, increasing following error, growth of backlash-related limit cycling, or shifts in resonance frequency can indicate wear in bearings, belts, or couplings. Repeating a standard Bode measurement periodically and comparing to a baseline makes such shifts visible.
- **Motor current signature analysis (MCSA)**: Spectral analysis of phase currents can reveal mechanical faults without extra sensors, though effectiveness depends on the fault type and operating condition.
- **Digital twin and virtual commissioning**: A model of the motor, drive, and mechanics allows gains, filters, and trajectories to be validated before hardware is available and allows what-if analysis after the machine is deployed.
- **Data access**: OPC UA and fieldbus diagnostic channels expose drive parameters and status to MES, SCADA, and analytics; OPC UA over TSN is an emerging path for converged real-time and information-model traffic (support varies by vendor).
- **Parameter management**: Treat tuning parameters like software configuration by storing them in version control, tagging them to firmware and mechanical revision, and using parameter-set backup for drive replacement.
- **Cybersecurity**: Networked drives are attack surfaces. Relevant practices include network segmentation, disabling unused services, authenticated firmware updates, and alignment with IEC 62443. Available features depend on the vendor.
- **Cloud or edge-assisted tuning**: Fleet data can be used to compare axis behavior and suggest gain updates [Inference]. Any automatic change to control parameters should be validated against safety limits and approved before download to the drive.

### Common Pitfalls

1. **Tuning before verifying feedback and commutation**: Wrong encoder direction or commutation offset causes runaway or weak torque. Verify with low limits first.
2. **Ignoring inertia identification**: Gains computed with the wrong inertia scale the loop bandwidth by the same error factor.
3. **Raising bandwidth to fix a resonance problem**: A resonance needs filtering or mechanical change, and more gain typically excites it further.
4. **Excessive integral gain**: Causes overshoot, low-frequency oscillation, and windup during saturation.
5. **Feedforward tuned by trial without a model**: Over-compensated acceleration feedforward produces overshoot at the end of every move.
6. **Testing only small steps**: Nonlinearities (friction, saturation, backlash) appear only in full-amplitude motion.
7. **Neglecting thermal state**: Motor resistance and flux linkage change with temperature, so tune (and verify) at operating temperature.
8. **Leaving auto-notch or adaptive features unchecked**: They may track noise rather than a real resonance; verify on a measured Bode plot.
9. **Undersizing the brake resistor**: Causes bus overvoltage trips that look like tuning problems on fast decelerations.
10. **Ignoring network jitter**: In CSV and CST modes, master-side jitter degrades performance regardless of drive tuning.

**Conclusion**

A servo drive combines a power stage, real-time current control based on the PMSM's electrical model, and cascaded velocity and position loops that command it. The current loop can be designed almost directly from motor parameters, while the velocity and position loops depend on identified inertia, friction, and the resonance behavior of the mechanics. Effective tuning follows a repeatable sequence (verify, identify, compute, filter, feedforward, validate) that uses measured step and frequency responses to confirm stability margins. Integrating the drive with fieldbus profiles, functional safety, and analytics turns it from a standalone actuator into a monitored, maintainable component of an Industry 4.0 CPS.

**Related Topics**

- Space-vector PWM, over-modulation, and dead-time compensation techniques
- Sensorless PMSM control (back-EMF observers, high-frequency injection)
- Load-side feedback, dual-loop control, and active vibration suppression
- Input shaping and jerk-limited trajectory generation
- Disturbance observers and iterative learning control in motion systems
- Multi-axis coordination: electronic gearing, camming, and cross-coupled contouring control
- EtherCAT distributed clocks, CiA 402 details, and TSN for motion control
- Functional safety implementation (IEC 61800-5-2, ISO 13849) for drive systems
- Wide-bandgap (SiC, GaN) inverters and high-frequency current-loop design
- Predictive maintenance and digital twins for motion systems
- Cybersecurity for industrial drives (IEC 62443)