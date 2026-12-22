## Field Oriented Control


### Overview and Role in CPS and Industry 4.0

**Field Oriented Control (FOC)**, also called **vector control**, is a control method for AC machines (induction motors, permanent magnet synchronous motors, synchronous reluctance motors, and others). It transforms the three-phase stator currents into a coordinate frame that rotates with the rotor flux (or rotor position), so that **flux-producing** and **torque-producing** current components can be controlled independently, in the same way as the field and armature currents of a separately excited DC machine.

In Cyber-Physical Systems (CPS) and Industry 4.0 plants, FOC is the core real-time algorithm inside servo drives, variable frequency drives, robot joints, CNC spindles, electric vehicle traction inverters, and collaborative-robot actuators. It converts high-level digital commands (torque, speed, position) into precisely regulated electromagnetic torque, which makes coordinated multi-axis motion, energy-efficient operation, and fast dynamic response possible.

**Key Points**

- FOC decouples flux and torque control, giving a fast, linear torque response regardless of operating speed.
- It relies on accurate knowledge of the rotor flux or rotor position angle, obtained from an encoder, resolver, or an estimator (sensorless).
- The control loop is nested: an inner current loop (fastest, tens to hundreds of microseconds), a middle speed loop, and an optional outer position loop.
- Performance depends on motor parameter accuracy, current measurement quality, PWM and computation delay, and DC-link voltage headroom.

```mermaid
flowchart LR
    POSREF["Position reference"] --> PC["Position controller"]
    PC --> SREF["Speed reference"]
    SREF --> SC["Speed PI"]
    SC --> IQREF["i_q* (torque current)"]
    FLUX["Flux / MTPA / field-weakening logic"] --> IDREF["i_d* (flux current)"]
    IQREF --> CCQ["q-axis current PI"]
    IDREF --> CCD["d-axis current PI"]
    CCQ --> DEC["Cross-coupling decoupling + back-EMF feed-forward"]
    CCD --> DEC
    DEC --> IPARK["Inverse Park (dq to alpha-beta)"]
    IPARK --> MOD["SVPWM modulator"]
    MOD --> INV["Three-phase inverter"]
    INV --> MOT["AC motor"]
    MOT --> SENS["Phase current sensors"]
    SENS --> CLARKE["Clarke (abc to alpha-beta)"]
    CLARKE --> PARK["Park (alpha-beta to dq)"]
    PARK --> CCD
    PARK --> CCQ
    MOT --> ANG["Encoder / resolver / observer"]
    ANG --> THETA["Electrical angle and speed"]
    THETA --> PARK
    THETA --> IPARK
    THETA --> SC
    THETA --> PC
```

### Motivation: From DC Machine Analogy to Vector Control

In a separately excited DC machine, the field flux $\Phi$ and armature current $I_a$ are independently controllable and the torque is $T_e = k\,\Phi\,I_a$. The commutator keeps the armature MMF orthogonal to the field flux, so torque responds instantly to $I_a$.

In an AC machine, the three stator currents produce a rotating MMF whose relationship to the rotor flux changes with speed and load. Under scalar (V/f) control, torque and flux are coupled, and the dynamic response is sluggish and can oscillate. FOC restores the DC-machine behavior by using coordinate transformations so that:

- $i_d$ (aligned with the flux axis) controls the **flux**.
- $i_q$ (orthogonal to the flux axis) controls the **torque**.

The transformations are mathematical, performed in the controller, and the electronic commutation is performed by the inverter.

### Mathematical Foundation

#### Space Vectors and Reference Frames

Three-phase quantities $x_a, x_b, x_c$ (with $x_a + x_b + x_c = 0$ in a three-wire system) are represented by a complex space vector using $a = e^{j2\pi/3}$:

$$\vec{x}_{s} = \frac{2}{3}\left(x_a + a\,x_b + a^{2}x_c\right)$$

Three frames are used:

| Frame | Symbol | Rotation | Nature of quantities in steady state |
| --- | --- | --- | --- |
| Stationary three-phase | $abc$ | Fixed | Sinusoidal at electrical frequency |
| Stationary orthogonal | $\alpha\beta$ | Fixed | Sinusoidal, 90° apart |
| Rotating synchronous | $dq$ | Synchronous with rotor flux or rotor position | **DC** values |

The essential benefit of the $dq$ frame is that steady-state sinusoids become constants, so simple PI controllers can achieve zero steady-state error.

#### Clarke Transform (abc to alphabeta)

Amplitude-invariant form:

$$\begin{bmatrix} x_\alpha \\ x_\beta \end{bmatrix} = \frac{2}{3}\begin{bmatrix} 1 & -\tfrac{1}{2} & -\tfrac{1}{2} \\ 0 & \tfrac{\sqrt{3}}{2} & -\tfrac{\sqrt{3}}{2} \end{bmatrix}\begin{bmatrix} x_a \\ x_b \\ x_c \end{bmatrix}$$

When only two phase currents are measured (with $i_a + i_b + i_c = 0$):

$$i_\alpha = i_a, \qquad i_\beta = \frac{i_a + 2\,i_b}{\sqrt{3}}$$

The inverse transform is:

$$x_a = x_\alpha,\quad x_b = -\tfrac{1}{2}x_\alpha + \tfrac{\sqrt{3}}{2}x_\beta,\quad x_c = -\tfrac{1}{2}x_\alpha - \tfrac{\sqrt{3}}{2}x_\beta$$

**Scaling conventions.** The amplitude-invariant form above (factor $2/3$) preserves the peak value of the phase quantity, but it does not preserve power. The power-invariant form uses a factor $\sqrt{2/3}$. The torque and power formulas below assume the amplitude-invariant convention. Different texts and vendor libraries differ, so the convention must be checked before reusing constants.

#### Park Transform (alphabeta to dq)

With $\theta_e$ the angle of the $d$ axis relative to the $\alpha$ axis:

$$\begin{bmatrix} x_d \\ x_q \end{bmatrix} = \begin{bmatrix} \cos\theta_e & \sin\theta_e \\ -\sin\theta_e & \cos\theta_e \end{bmatrix}\begin{bmatrix} x_\alpha \\ x_\beta \end{bmatrix}$$

The inverse Park transform is:

$$\begin{bmatrix} x_\alpha \\ x_\beta \end{bmatrix} = \begin{bmatrix} \cos\theta_e & -\sin\theta_e \\ \sin\theta_e & \cos\theta_e \end{bmatrix}\begin{bmatrix} x_d \\ x_q \end{bmatrix}$$

The electrical angle relates to the mechanical angle by $\theta_e = p\,\theta_m$, with $p$ the number of pole pairs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 440" width="520" height="440" role="img" aria-label="Reference Frames for Field Oriented Control (svg_diagram)">
<title>Reference Frames for Field Oriented Control (svg_diagram)</title>
<rect width="520" height="440" fill="#ffffff" />
<text x="260" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Reference Frames for Field Oriented Control (svg_diagram)</text>
<line x1="60" y1="260" x2="470" y2="260" stroke="#111111" stroke-width="1.5" marker-end="url(#aBlk)" />
<line x1="150" y1="400" x2="150" y2="60" stroke="#111111" stroke-width="1.5" marker-end="url(#aBlk)" />
<text x="474" y="264" font-family="sans-serif" font-size="13" fill="#111111">alpha</text>
<text x="156" y="68" font-family="sans-serif" font-size="13" fill="#111111">beta</text>
<line x1="150" y1="260" x2="370" y2="140" stroke="#1f4e79" stroke-width="2.5" marker-end="url(#aBlu)" />
<line x1="150" y1="260" x2="250" y2="80" stroke="#1f4e79" stroke-width="2.5" marker-end="url(#aBlu)" />
<text x="374" y="138" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f4e79">d (flux axis)</text>
<text x="254" y="76" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f4e79">q (torque axis)</text>
<path d="M230,260 A80,80 0 0,0 219,220" fill="none" stroke="#111111" stroke-width="1.5" />
<text x="238" y="240" font-family="sans-serif" font-size="13" fill="#111111">theta_e</text>
<line x1="150" y1="260" x2="330" y2="190" stroke="#c0392b" stroke-width="2.5" marker-end="url(#aRed)" />
<text x="334" y="196" font-family="sans-serif" font-size="13" font-weight="bold" fill="#c0392b">i_s (current vector)</text>
<line x1="330" y1="190" x2="330" y2="260" stroke="#c0392b" stroke-width="1" stroke-dasharray="4,3" />
<text x="240" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">The d-q frame rotates at the electrical speed omega_e.</text>
<text x="240" y="370" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">In steady state i_d and i_q are constants; i_s is fixed in the rotating frame.</text>
</svg>

#### Stator Voltage Equations in the dq Frame

**PMSM (rotor-aligned frame, $d$ axis on the permanent magnet flux):**

$$v_d = R_s i_d + L_d\frac{di_d}{dt} - \omega_e L_q i_q$$



$$v_q = R_s i_q + L_q\frac{di_q}{dt} + \omega_e L_d i_d + \omega_e \psi_{PM}$$

Flux linkages: $\psi_d = L_d i_d + \psi_{PM}$, $\psi_q = L_q i_q$.

**Electromagnetic torque (amplitude-invariant convention):**

$$T_e = \frac{3}{2}\,p\left[\psi_{PM}\,i_q + (L_d - L_q)\,i_d\,i_q\right]$$

The first term is the **magnet torque**, and the second is the **reluctance torque**, which exists only in salient machines ($L_q > L_d$ for interior PM machines).

**Mechanical equation:**

$$J\frac{d\omega_m}{dt} = T_e - T_L - B\,\omega_m, \qquad \omega_e = p\,\omega_m$$

**Induction motor (rotor-flux-aligned frame).** With rotor flux $\psi_r$ aligned on the $d$ axis ($\psi_{rq} = 0$), and using the $\Gamma$-model or the standard T-model parameters:

$$T_e = \frac{3}{2}\,p\,\frac{L_m}{L_r}\,\psi_r\,i_{sq}$$



$$\tau_r\frac{d\psi_r}{dt} + \psi_r = L_m\,i_{sd}, \qquad \tau_r = \frac{L_r}{R_r}$$



$$\omega_{sl} = \omega_e - \omega_r = \frac{L_m}{\tau_r\,\psi_r}\,i_{sq}$$

In steady state, $\psi_r = L_m i_{sd}$, so $i_{sd}$ sets the flux and $i_{sq}$ sets the torque. The stator voltage equations in the rotor-flux frame include the leakage-inductance coefficient $\sigma = 1 - \dfrac{L_m^2}{L_s L_r}$:

$$v_{sd} = R_s i_{sd} + \sigma L_s\frac{di_{sd}}{dt} - \omega_e\,\sigma L_s\,i_{sq} + \frac{L_m}{L_r}\frac{d\psi_r}{dt}$$



$$v_{sq} = R_s i_{sq} + \sigma L_s\frac{di_{sq}}{dt} + \omega_e\,\sigma L_s\,i_{sd} + \omega_e\frac{L_m}{L_r}\psi_r$$

The exact form depends on the chosen model and reference frame [Inference: several equivalent formulations with different effective resistance and inductance parameters exist in the literature].

**Key Points**

- The terms $-\omega_e L_q i_q$ and $+\omega_e L_d i_d$ are **cross-coupling** terms between the axes. The term $\omega_e\psi_{PM}$ is the **back-EMF**. Both grow with speed, and a decoupling and feed-forward stage removes their influence on the current controllers.
- For surface-mounted PMSM, $L_d \approx L_q$, so the reluctance torque is negligible, and $i_d = 0$ control is the usual choice below base speed.

### Types of FOC

| Type | How the flux angle is obtained | Typical use | Advantages | Limitations |
| --- | --- | --- | --- | --- |
| Direct FOC (DFOC) | Measured or estimated flux (Hall sensors, search coils, or a flux observer) | Induction motors, high performance | No direct dependence on $\tau_r$ in the angle | Flux sensors are costly or fragile. Estimation is inaccurate at low speed |
| Indirect FOC (IFOC) | Rotor speed or position plus computed slip frequency | Induction motor drives (industrial standard) | Robust, simple, works to zero speed with an encoder | Sensitive to $\tau_r$ variation (temperature) |
| PMSM FOC (rotor-position-aligned) | Rotor position directly (the magnets define the $d$ axis) | Servo, traction, robotics | Simplest, angle is the measured rotor angle | Requires accurate position and encoder offset |
| Sensorless FOC | Estimated position or flux from currents and voltages | Cost-sensitive, harsh environments | No encoder, higher reliability of the hardware | Reduced low-speed and standstill performance |

### Cascaded Control Structure

| Loop | Typical bandwidth | Sampling | Controlled variable | Output |
| --- | --- | --- | --- | --- |
| Current (inner) | 500 Hz to a few kHz, limited by $f_{sw}$ and delay | Every PWM period (or twice per period) | $i_d, i_q$ | $v_d^*, v_q^*$ |
| Speed | 20 to 200 Hz (limited by inertia and current loop) | 0.5 to 2 ms | $\omega_m$ | $i_q^*$ (torque command) |
| Position | 5 to 50 Hz | 1 to 2 ms | $\theta_m$ | $\omega_m^*$ |

The values are typical orders of magnitude and vary by hardware and application [Inference]. A common design rule places each outer loop's bandwidth about a factor of 5 to 10 below the loop nested inside it, so the inner loop can be treated as a fast, near-unity gain.

### Current Loop Design

#### Plant Model

For a surface PMSM with $L_d = L_q = L$, after decoupling the plant for each axis is a first-order lag:

$$G_p(s) = \frac{I(s)}{V(s)} = \frac{1}{L s + R}$$

The digital implementation introduces a delay of about $1.5\,T_s$ (one sample of computation delay plus half a sample of PWM zero-order-hold), modeled as $e^{-1.5T_s s}$.

#### PI Tuning by Pole-Zero Cancellation (Internal Model Control)

The PI controller is $C(s) = K_p + K_i/s$. Selecting the zero to cancel the plant pole and setting the desired closed-loop bandwidth $\alpha_c$ (rad/s):

$$K_p = \alpha_c\,L, \qquad K_i = \alpha_c\,R$$

The closed-loop transfer function becomes approximately a first-order lag:

$$\frac{I(s)}{I^*(s)} \approx \frac{\alpha_c}{s + \alpha_c}$$

with a rise time of about $2.2/\alpha_c$ (10 to 90%).

**Bandwidth selection.** The delay limits $\alpha_c$. A commonly used conservative bound is:

$$\alpha_c \lesssim \frac{2\pi f_{sw}}{20} \quad \text{to} \quad \frac{2\pi f_{s}}{10}$$

where $f_s$ is the current sampling frequency [Inference: rule of thumb, the achievable value depends on phase margin requirements and delay compensation].

**Example: Current-Loop Gains**

A PMSM has $R = 0.5\ \Omega$ and $L = 2\ \text{mH}$. The inverter switches at $f_{sw} = 10$ kHz with single-update sampling. Choose $\alpha_c = 2\pi \times 800\ \text{Hz} \approx 5027$ rad/s.

$$K_p = 5027 \times 0.002 \approx 10.05\ \text{V/A}, \qquad K_i = 5027 \times 0.5 \approx 2513\ \text{V/(A·s)}$$

The 800 Hz bandwidth is $f_{sw}/12.5$, which is reasonable with delay compensation. Verify the phase margin and step response in simulation.

#### Discrete-Time Implementation

With sampling period $T_s$, the PI controller with a forward-Euler integrator and anti-windup by back-calculation is:

$$e_k = i^*_k - i_k$$



$$u^{unsat}_k = K_p\,e_k + I_{k-1}$$



$$u_k = \mathrm{sat}(u^{unsat}_k)$$



$$I_k = I_{k-1} + K_i T_s\,e_k + K_{aw}\left(u_k - u^{unsat}_k\right)$$

The back-calculation gain $K_{aw}$ is often chosen near $1/T_s \cdot$ a fraction, or in a simpler form as a conditional integration (freeze the integrator while saturated and the error drives it further into saturation).

#### Decoupling and Feed-Forward

To cancel the coupling terms for the PMSM, add to the PI outputs:

$$v_d^{*} = v_d^{PI} - \omega_e\,\hat{L}_q\,i_q$$



$$v_q^{*} = v_q^{PI} + \omega_e\left(\hat{L}_d\,i_d + \hat{\psi}_{PM}\right)$$

(where hats denote parameter estimates). This makes each axis behave as an independent first-order system. Accurate decoupling matters most at high speed, where the coupling terms are large. Errors in $\hat{L}$ and $\hat{\psi}_{PM}$ degrade performance at high speed.

**Complex-vector (synchronous-frame) formulation.** With $\underline{i} = i_d + j\,i_q$, the decoupled plant has a cross-coupling pole at $\pm j\omega_e$, and a complex-vector PI with an added coupling term ($j\omega_e L$) provides better robustness at low switching-to-fundamental ratios [Inference: benefits are mainly for high-speed, low-$f_{sw}$ drives].

#### Voltage Limit and Saturation

The inverter cannot produce arbitrary voltage vectors. For SVPWM the linear region requires:

$$\sqrt{v_d^{*2} + v_q^{*2}} \le V_{max} = \frac{V_{dc}}{\sqrt{3}}$$

If the demand exceeds $V_{max}$, the controller must **prioritize** one axis (typically $d$-axis or torque, depending on the strategy) and scale the vector:

```c
/* Circular voltage limiter with d-axis priority (illustrative) */
float vmax2 = vmax * vmax;
float vd_lim = fmaxf(-vmax, fminf(vmax, vd_cmd));       /* d has priority   */
float vq_room = sqrtf(fmaxf(0.0f, vmax2 - vd_lim * vd_lim));
float vq_lim = fmaxf(-vq_room, fminf(vq_room, vq_cmd)); /* q gets remainder */
```

The integrator anti-windup must use the *limited* outputs.

### Speed Loop Design

For a rigid mechanical system with total inertia $J$ and viscous friction $B$, and with a fast current loop ($i_q \approx i_q^*$), the plant from $i_q^*$ to speed is:

$$G_\omega(s) = \frac{\omega_m(s)}{i_q^*(s)} = \frac{K_t}{J s + B}, \qquad K_t = \tfrac{3}{2}\,p\,\psi_{PM}$$

A PI speed controller with desired bandwidth $\omega_{bw}$ (rad/s) has:

$$K_{p,\omega} = \frac{\omega_{bw}\,J}{K_t}, \qquad K_{i,\omega} = \frac{\omega_{bw}\,B}{K_t}$$

The friction $B$ is often small, so the integral gain is sometimes selected with a zero placed a factor of about 3 to 5 below $\omega_{bw}$:

$$K_{i,\omega} = \frac{K_{p,\omega}\,\omega_{bw}}{4}$$

**Example**

A servo has $J = 1.2\times10^{-4}\ \text{kg·m}^2$, $p = 4$, $\psi_{PM} = 0.02$ Wb (amplitude-invariant). Then $K_t = 1.5 \times 4 \times 0.02 = 0.12$ N·m/A. For $\omega_{bw} = 2\pi\times 100 \approx 628$ rad/s:

$$K_{p,\omega} = \frac{628 \times 1.2\times10^{-4}}{0.12} \approx 0.628\ \text{A·s/rad}$$

For a system with a compliant coupling or load resonance, the speed loop bandwidth must be reduced or a notch filter added at the resonant frequency [Inference: resonance frequencies are system-specific and must be identified experimentally].

**Practical considerations for the speed loop.**

- Speed feedback from a quantized position signal is noisy. Use a state observer (Luenberger or Kalman), a tracking loop (PLL-style), or a filtered derivative.
- Use a **feed-forward** of torque (from the acceleration reference and load model) to reduce tracking error in motion profiles.
- Use **two-degree-of-freedom** structures (set-point weighting or a reference prefilter) to reduce overshoot from step commands without slowing disturbance rejection.
- **Anti-windup** is needed when the torque limit ($i_{q,max}$) is active.

### Operating Regions and Reference Generation

#### Torque Limits

The maximum phase current $I_{max}$ (peak, set by the inverter and motor thermal limits) constrains the current vector:

$$i_d^2 + i_q^2 \le I_{max}^2$$

The voltage limit constrains it further at high speed. Neglecting resistance in steady state:

$$\left(L_q i_q\right)^2 + \left(L_d i_d + \psi_{PM}\right)^2 \le \left(\frac{V_{max}}{\omega_e}\right)^2$$

This is an ellipse in the $i_d$–$i_q$ plane whose size shrinks as $1/\omega_e$.

#### Surface PMSM ($L_d = L_q$)

- **Below base speed:** $i_d^* = 0$, and $i_q^* = T_e^*\,/\,(\tfrac{3}{2} p\,\psi_{PM})$. This is the maximum torque per ampere (MTPA) solution for this machine.
- **Above base speed (field weakening):** a negative $i_d$ is injected to reduce the net flux. The required $i_d$ is approximately (steady-state, resistance neglected):

$$i_d^{FW} \approx -\frac{\psi_{PM}}{L_d} + \frac{1}{L_d}\sqrt{\left(\frac{V_{max}}{\omega_e}\right)^2 - \left(L_q i_q\right)^2}$$

The available $i_q$ is reduced to $\sqrt{I_{max}^2 - i_d^2}$. Full field weakening to very high speed requires a **characteristic current** $I_{ch} = \psi_{PM}/L_d$ close to or below $I_{max}$. Otherwise, the speed range is limited.

#### Interior PMSM ($L_d < L_q$): MTPA

To maximize torque per ampere, differentiate $T_e$ with respect to the current angle $\beta$ (with $i_d = -I_s\sin\beta$, $i_q = I_s\cos\beta$). The MTPA condition gives the relation:

$$i_d = \frac{-\psi_{PM} + \sqrt{\psi_{PM}^2 + 4\,(L_q - L_d)^2\,i_q^2}}{2\,(L_q - L_d)}$$

The exact form depends on sign conventions [Inference: verify sign convention against the $T_e$ expression used]. In practice, MTPA is implemented as a **lookup table** ($i_d^*, i_q^*$ versus $T_e^*$), often measured or computed with finite-element data to include magnetic saturation.

#### Field-Weakening Controllers

| Method | Principle | Comments |
| --- | --- | --- |
| Analytical (feed-forward) | Compute $i_d^{FW}$ from the formula above | Sensitive to parameter errors |
| Voltage-feedback (closed loop) | A PI regulates the voltage magnitude $\sqrt{v_d^2 + v_q^2}$ to a limit $\approx 0.95\,V_{max}$, adjusting $i_d^*$ | Robust to parameter error and DC-link variation. Widely used |
| Lookup-table | Precomputed $i_d^*(T_e^*, \omega, V_{dc})$ | Handles saturation. Needs commissioning data |

The closed-loop voltage-feedback method is:

$$i_d^{*} = -K_{fw}\left(\int \left(\sqrt{v_d^{*2} + v_q^{*2}} - V_{lim}\right) dt\right)^{+}$$

with the $(\cdot)^+$ operator restricting the integrator to be non-negative (so $i_d^*$ is only negative or zero) and clamping it at the maximum allowed magnitude.

#### Induction Motor Flux Reference

- **Below base speed:** constant rated rotor flux, $\psi_r^* = \psi_{r,rated}$.
- **Above base speed:** flux is reduced as $\psi_r^* = \psi_{r,rated}\,\omega_{base}/\omega$, keeping the voltage at its limit (constant-power region).
- **Efficiency optimization at light load:** reducing flux lowers iron loss and magnetizing current, while the dynamic torque capability is reduced. A flux increase must precede a torque step, and the flux dynamics are governed by $\tau_r$ (often 100 ms or more).
- **Magnetic saturation:** $L_m$ depends on $i_{sd}$. Include a saturation curve to obtain correct flux and slip relationships [Inference: the effect is machine-specific].

### Indirect Field Oriented Control for the Induction Motor

In IFOC, the rotor speed $\omega_r$ (electrical) is measured. The slip frequency is computed and integrated to produce the flux angle:

$$\omega_{sl} = \frac{i_{sq}^*}{\tau_r\,i_{sd}^*}, \qquad \theta_e = \int\left(\omega_r + \omega_{sl}\right)dt$$

**Slip-gain error.** If the controller uses $\hat{\tau}_r \ne \tau_r$, the field orientation is lost. The result is reduced torque per ampere, incorrect flux, and torque oscillation (an effect known as detuning). Since $R_r$ rises with temperature, $\tau_r$ decreases with heating, and this must be handled by online adaptation (MRAS or thermal model) for high-accuracy applications.

```mermaid
flowchart LR
    ID["i_sd* (flux current)"] --> SLIP["Slip calculator: i_sq* / (tau_r * i_sd*)"]
    IQ["i_sq* (torque current)"] --> SLIP
    SLIP --> ADD["Sum"]
    WR["Measured rotor electrical speed"] --> ADD
    ADD --> INT["Integrator"]
    INT --> TH["Flux angle theta_e"]
    TH --> PARK["Park / inverse Park"]
```

### Rotor Position and Speed Sensing

| Sensor | Signal | Typical resolution or accuracy | Notes |
| --- | --- | --- | --- |
| Incremental encoder (A/B/Z) | Quadrature pulses | Hundreds to tens of thousands of counts per revolution | Needs an index alignment. Low-speed resolution limited |
| Absolute encoder (EnDat, BiSS-C, Hiperface) | Digital serial | 17 to 26 bit | Position known at power-up, common in servos |
| Resolver | Analog sin/cos with excitation | Typically 10 to 16 bits via resolver-to-digital conversion | Very robust to heat, shock, and contamination. Common in traction |
| Hall sensors (digital) | 3 signals, 60° sectors | Coarse | Low cost. Used for startup or backup |
| Sin/cos (analog) encoders | Analog sin/cos, interpolated | High resolution after interpolation | Sensitive to amplitude and offset errors |
| Magnetic angle sensors (AMR/GMR/Hall arrays) | Analog or digital | 10 to 14 bit typical | Compact, cost-effective |

Accuracy values are typical and depend on the product [Inference].

**Angle compensation.**

- **Encoder offset (alignment).** For PMSM, the electrical zero must coincide with the $d$-axis. Determine it by injecting a DC current along a chosen electrical angle (forcing the rotor to align), then recording the sensor reading.
- **Delay compensation.** The angle measured at time $t_k$ is used to generate PWM applied over $[t_{k+1},\, t_{k+2}]$. Advancing the angle by $\omega_e\,\Delta t$ ($\Delta t \approx 1.5\,T_s$) compensates the rotation during the delay:

$$\theta_{comp} = \theta_e + \omega_e\,\Delta t$$

Without it, the voltage vector is misaligned, which is significant at high $\omega_e$.

### Sensorless FOC

Sensorless methods estimate rotor position and speed from measured currents and reconstructed or commanded voltages.

| Method | Speed range | Principle | Limitations |
| --- | --- | --- | --- |
| Back-EMF observers (EMF-based, SMO, Luenberger, EKF) | Medium to high | Estimate back-EMF, derive angle and speed | Back-EMF is proportional to speed, so signal-to-noise degrades near zero speed |
| MRAS | Medium to high | Compare a reference and an adaptive model, adapt speed | Parameter-sensitive at low speed |
| Extended Kalman filter (EKF) | Medium to high | Stochastic state estimation | Higher computational cost, tuning of noise covariances |
| High-frequency signal injection (rotating or pulsating) | Zero and low speed | Exploit rotor saliency ($L_d \ne L_q$) | Requires saliency. Adds audible noise and losses |
| Open-loop startup (I-f control, then hand-over) | Startup | Force current at a ramped frequency, then switch | Torque not controlled during ramp, hand-over transient |

**PMSM back-EMF observer (stationary frame).** The stator equations in $\alpha\beta$ (for a surface PMSM) are:

$$\frac{d i_{\alpha\beta}}{dt} = \frac{1}{L}\left(v_{\alpha\beta} - R\,i_{\alpha\beta} - e_{\alpha\beta}\right), \qquad e_\alpha = -\omega_e\psi_{PM}\sin\theta_e,\quad e_\beta = \omega_e\psi_{PM}\cos\theta_e$$

An observer reconstructs $\hat{e}_{\alpha\beta}$, and the angle follows from:

$$\hat{\theta}_e = \mathrm{atan2}\left(-\hat{e}_\alpha,\ \hat{e}_\beta\right)$$

A **PLL (tracking observer)** is often used to get a smooth angle and speed:

$$\varepsilon = -\hat{e}_\alpha\cos\hat{\theta}_e - \hat{e}_\beta\sin\hat{\theta}_e \;\propto\; \sin\!\left(\theta_e - \hat{\theta}_e\right), \qquad \hat{\omega}_e = K_{p}\,\varepsilon + K_i\!\int\varepsilon\,dt,\quad \hat{\theta}_e = \int \hat{\omega}_e\,dt$$

Sign conventions vary among published observers. Verify in simulation against the chosen back-EMF model.

**Key Points**

- Sensorless FOC generally cannot provide full torque at zero speed unless saliency-based injection is used.
- A safe handover strategy and fault detection for estimator divergence are needed (for example, plausibility checks of estimated speed and back-EMF against expected values).
- Safety-rated functions requiring verified speed or position (for example, safely limited speed) normally require certified sensors rather than an unqualified estimator.

### PWM and Modulation for FOC

The voltage command $(v_\alpha^*, v_\beta^*)$ from the inverse Park transform is turned into gate signals by Space Vector PWM (SVPWM) or an equivalent carrier-based scheme with min-max zero-sequence injection. The linear range extends to $|v^*| \le V_{dc}/\sqrt{3}$.

**Synchronized sampling.** With a center-aligned (up-down) PWM counter, phase currents are sampled at the counter valley or peak, when the average current equals the instantaneous current, minimizing switching noise. A sampling instant that captures the ripple at the wrong point causes an error that produces harmonics and a DC offset.

**Dead-time effects.** The voltage error from the dead time $t_d$ is approximately $-\mathrm{sgn}(i_x)\,(t_d/T_s)\,V_{dc}$ per phase. It appears as a 6th-harmonic disturbance in the $dq$ frame, producing torque ripple, and it dominates the low-speed error. Compensation uses current-polarity-based feed-forward or an adaptive disturbance observer.

**Current sensing.**

| Method | Advantages | Limitations |
| --- | --- | --- |
| Inline (phase) sensors (Hall, fluxgate) | Continuous measurement, isolation | Cost, bandwidth, offset drift |
| Low-side shunt resistors | Low cost, high bandwidth | Measurement window depends on duty cycle. Needs minimum-pulse handling and phase shifting of PWM |
| DC-link single shunt | One sensor | Complicated reconstruction. Limited at low modulation and near sector boundaries |
| Sigma-delta isolated modulators | Digital, isolated | Filter latency and configuration |

Two-phase measurement with the third phase computed from $i_a + i_b + i_c = 0$ is common. Measuring all three phases adds redundancy and lets the controller detect a current-sensor fault (where the sum departs from zero). Offsets are calibrated at start-up with zero current commanded, and gain errors are handled by calibration or by using ratiometric ADC references.

### Complete Reference Implementation

#### Discrete-Time FOC Loop in C (PMSM)

The following code illustrates a single-update FOC interrupt service routine for a surface PMSM. It shows structure and numerical handling, not a production-ready or safety-certified implementation.

**Example**

```c
#include <math.h>
#include <stdint.h>
#include <stdbool.h>

#define SQRT3        1.7320508f
#define INV_SQRT3    0.5773503f
#define SQRT3_2      0.8660254f
#define TWO_PI       6.2831853f

typedef struct {
    float kp, ki;        /* gains                       */
    float integ;         /* integrator state            */
    float out_min, out_max;
} pi_t;

/* PI with clamped output and conditional-integration anti-windup */
static float pi_step(pi_t *c, float err, float Ts, float out_min, float out_max)
{
    float u_unsat = c->kp * err + c->integ;
    float u = fminf(out_max, fmaxf(out_min, u_unsat));
    bool  sat_pushing = (u != u_unsat) && ((u_unsat * err) > 0.0f);
    if (!sat_pushing) {
        c->integ += c->ki * Ts * err;
    }
    return u;
}

typedef struct {
    /* parameters (estimates) */
    float Rs, Ld, Lq, psi_pm;
    float Ts;                 /* current-loop period [s]              */
    float pole_pairs;
    /* controllers */
    pi_t  pi_d, pi_q;
    /* limits */
    float i_max;              /* peak phase current limit [A]         */
    /* offsets calibrated at start-up */
    float ia_off, ib_off;
    /* state */
    float theta_e, omega_e;   /* electrical angle [rad], speed [rad/s]*/
    float id_ref, iq_ref;
} foc_t;

/* Called once per PWM period, synchronized with the ADC trigger.
   ia_raw, ib_raw: measured phase currents [A] (before offset removal)
   vdc:            measured DC-link voltage [V]
   duty[3]:        outputs, normalized 0..1 for the upper switch        */
void foc_isr(foc_t *f, float ia_raw, float ib_raw, float vdc, float duty[3])
{
    /* 1. Measurement conditioning */
    float ia = ia_raw - f->ia_off;
    float ib = ib_raw - f->ib_off;

    /* 2. Clarke (amplitude-invariant, ic = -ia - ib) */
    float i_alpha = ia;
    float i_beta  = (ia + 2.0f * ib) * INV_SQRT3;

    /* 3. Angle with delay compensation (about 1.5 Ts) */
    float th = f->theta_e + f->omega_e * 1.5f * f->Ts;
    float s = sinf(th), c = cosf(th);          /* use table or CORDIC in production */

    /* 4. Park */
    float id =  c * i_alpha + s * i_beta;
    float iq = -s * i_alpha + c * i_beta;

    /* 5. Reference limiting (circle) */
    float mag = sqrtf(f->id_ref * f->id_ref + f->iq_ref * f->iq_ref);
    float id_r = f->id_ref, iq_r = f->iq_ref;
    if (mag > f->i_max) {
        float k = f->i_max / mag;
        id_r *= k;  iq_r *= k;
    }

    /* 6. Voltage limit (linear SVPWM range) */
    float vmax = vdc * INV_SQRT3 * 0.95f;      /* small safety margin */

    /* 7. Current PI controllers */
    float vd_pi = pi_step(&f->pi_d, id_r - id, f->Ts, -vmax, vmax);
    float vq_pi = pi_step(&f->pi_q, iq_r - iq, f->Ts, -vmax, vmax);

    /* 8. Decoupling and back-EMF feed-forward */
    float vd = vd_pi - f->omega_e * f->Lq * iq;
    float vq = vq_pi + f->omega_e * (f->Ld * id + f->psi_pm);

    /* 9. Circular limiter with d-axis priority */
    float vd_l = fmaxf(-vmax, fminf(vmax, vd));
    float vq_room = sqrtf(fmaxf(0.0f, vmax * vmax - vd_l * vd_l));
    float vq_l = fmaxf(-vq_room, fminf(vq_room, vq));

    /* 10. Inverse Park */
    float v_alpha = c * vd_l - s * vq_l;
    float v_beta  = s * vd_l + c * vq_l;

    /* 11. Inverse Clarke and min-max (centered SVPWM) injection */
    float va = v_alpha;
    float vb = -0.5f * v_alpha + SQRT3_2 * v_beta;
    float vc = -0.5f * v_alpha - SQRT3_2 * v_beta;
    float vmx = fmaxf(va, fmaxf(vb, vc));
    float vmn = fminf(va, fminf(vb, vc));
    float v0  = -0.5f * (vmx + vmn);
    float k   = 1.0f / vdc;
    duty[0] = fminf(1.0f, fmaxf(0.0f, 0.5f + (va + v0) * k));
    duty[1] = fminf(1.0f, fmaxf(0.0f, 0.5f + (vb + v0) * k));
    duty[2] = fminf(1.0f, fmaxf(0.0f, 0.5f + (vc + v0) * k));
}
```

Notes:

- The anti-windup shown freezes the integrator when the output is saturated in the direction of the error. Anti-windup must reflect the *final* limited voltage if a circular limiter alters it afterwards. A common improvement is back-calculation using the difference between the requested and applied voltage.
- Replace `sinf`/`cosf` with lookup tables, CORDIC, or hardware trigonometric accelerators for speed. Use fixed-point (Q15/Q31) arithmetic on MCUs without an FPU.
- Never divide by `vdc` without a guard against zero or very low values. Add an undervoltage lockout before enabling the modulator.
- A production system adds: dead-time compensation, current-sensor fault detection, overcurrent protection through hardware trips, torque and speed limiting, watchdog supervision, and a startup or alignment state machine.

#### Startup and State Machine

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> OffsetCalibration: Power stage disabled
    OffsetCalibration --> Ready: Current offsets stored
    Ready --> Alignment: Enable command
    Alignment --> Run: Rotor aligned, encoder offset known
    Run --> Ready: Disable command
    Run --> Fault: Overcurrent / overvoltage / overtemperature / sensor fault
    Ready --> Fault: Hardware fault
    Fault --> Ready: Fault reset (conditions cleared)
```

#### Python Simulation of a PMSM Under FOC

**Example**

```python
import numpy as np

# Motor parameters (surface PMSM)
Rs, Ld, Lq, psi, p = 0.5, 2e-3, 2e-3, 0.02, 4
J, B = 1.2e-4, 1e-5
Vdc = 48.0
Ts = 1 / 20_000                      # current-loop period
dt = Ts / 10                         # plant integration step

# Controller gains (IMC tuning)
alpha_c = 2 * np.pi * 800
kp_i, ki_i = alpha_c * Ld, alpha_c * Rs
kp_w, ki_w = 0.628, 0.628 * 2 * np.pi * 100 / 4
Kt = 1.5 * p * psi
vmax = Vdc / np.sqrt(3) * 0.95

# State
id_, iq_, wm, th = 0.0, 0.0, 0.0, 0.0
ei_d = ei_q = ei_w = 0.0
vd = vq = 0.0
w_ref, TL = 100.0, 0.0              # rad/s, load torque

log = []
for k in range(int(0.4 / Ts)):
    if k * Ts > 0.2:
        TL = 0.15                    # load step at t = 0.2 s

    we = p * wm

    # Speed loop (runs at the same rate here for simplicity)
    e_w = w_ref - wm
    iq_ref = np.clip(kp_w * e_w + ei_w, -10, 10)
    if abs(iq_ref) < 10:
        ei_w += ki_w * Ts * e_w
    id_ref = 0.0

    # Current loops with decoupling
    e_d, e_q = id_ref - id_, iq_ref - iq_
    vd_pi = kp_i * e_d + ei_d
    vq_pi = kp_i * e_q + ei_q
    vd_c = np.clip(vd_pi, -vmax, vmax)
    vq_c = np.clip(vq_pi, -vmax, vmax)
    if vd_c == vd_pi: ei_d += ki_i * Ts * e_d
    if vq_c == vq_pi: ei_q += ki_i * Ts * e_q
    vd_cmd = vd_c - we * Lq * iq_
    vq_cmd = vq_c + we * (Ld * id_ + psi)

    # One-sample delay of the applied voltage (computation delay)
    vd_app, vq_app = vd, vq
    vd, vq = vd_cmd, vq_cmd

    # Plant integration over one control period
    for _ in range(10):
        did = (vd_app - Rs * id_ + we * Lq * iq_) / Ld
        diq = (vq_app - Rs * iq_ - we * Ld * id_ - we * psi) / Lq
        Te = 1.5 * p * (psi * iq_ + (Ld - Lq) * id_ * iq_)
        dw = (Te - TL - B * wm) / J
        id_ += did * dt; iq_ += diq * dt; wm += dw * dt
        th += p * wm * dt

    log.append((k * Ts, wm, id_, iq_, Te))

log = np.array(log)
print("Final speed [rad/s]:", log[-1, 1])
print("Speed dip at load step [rad/s]:", w_ref - log[int(0.2/Ts):, 1].min())
print("Steady-state iq [A]:", log[-1, 3], " (expected TL/Kt =", 0.15 / Kt, ")")
```

Notes:

- The plant uses the same cross-coupling model as the controller, and the inverter is treated as an ideal voltage source with one sample of delay.
- The expected steady-state $i_q$ is $T_L/K_t$. The simulation does not model saturation, dead time, or sensor quantization.
- Numerical results depend on the integration step, parameters, and tuning. Run the script to obtain values.

### Parameter Identification and Commissioning

| Parameter | Method | Comments |
| --- | --- | --- |
| Stator resistance $R_s$ | Apply DC voltage (d-axis), measure current in steady state: $R_s = V/I$ | Temperature-dependent (about $+0.39\%/^\circ$C for copper). Must include inverter voltage drop and dead-time compensation |
| Inductances $L_d$, $L_q$ | High-frequency voltage injection, or step and fit the current rise: $\tau = L/R$ | Depend on saturation ($i_d$, $i_q$) |
| Flux linkage $\psi_{PM}$ | Spin the motor open-loop (or externally driven) and measure back-EMF: $\psi_{PM} = E/\omega_e$ (peak) | Temperature dependent (magnet flux drops as the magnets heat) |
| Rotor time constant $\tau_r$ (induction) | No-load and locked-rotor tests, or dynamic identification | Varies with temperature |
| Encoder offset | Align the rotor with a DC current at a known angle | Repeat after any encoder replacement |
| Inertia $J$ | Torque step response, or acceleration test | Needed for speed loop tuning. Load may vary |
| Pole pairs $p$ | Nameplate or electrical-to-mechanical revolution count | Wrong $p$ makes the angle wrong |

**Commissioning checklist:**

1. Verify wiring, phase order, and encoder direction (positive mechanical rotation should give an increasing electrical angle consistent with the phase sequence).
2. Calibrate current-sensor offsets and check gains.
3. Enter nameplate data and identify or confirm the parameters.
4. Determine the encoder offset.
5. Tune the current loop and validate a step response with the rotor blocked or unloaded, at low current.
6. Tune the speed loop.
7. Verify limits (current, voltage, speed, temperature) and protection responses.
8. Verify field weakening and MTPA, if used, across the speed range.
9. Record and back up all parameters.

Warning: Never test at high currents or speeds without limits and an emergency-stop path. A wrong angle offset or reversed phase order can cause the rotor to accelerate uncontrollably, because the torque produced can be positive feedback.

### Practical Issues and Non-Idealities

| Issue | Effect | Mitigation |
| --- | --- | --- |
| Computation and PWM delay ($\approx 1.5\,T_s$) | Limits bandwidth, phase error at high $\omega_e$ | Angle compensation, delay-aware tuning, double-update PWM, model-based (Smith-like) prediction |
| Dead time and device drops | Voltage error, 6th-harmonic torque ripple, current distortion | Feed-forward compensation, adaptive observers, faster devices |
| Current sensor offset and gain errors | Torque ripple at fundamental (offset) and 2× fundamental (gain mismatch) in the $dq$ frame | Startup calibration, online estimation, redundancy |
| Encoder errors (offset, harmonics, interpolation) | Torque ripple, speed ripple | Calibration, harmonic compensation, higher-resolution sensors |
| Parameter variation (thermal, saturation) | Detuning, reduced torque accuracy, instability in extreme cases | Online estimation (RLS, observers), lookup tables, robust control |
| DC-link voltage variation | Voltage-limit errors and gain changes | Measure $V_{dc}$ and normalize the modulator by it |
| Cogging and flux harmonics | Torque ripple | Harmonic current injection, resonant controllers |
| Mechanical resonance | Speed-loop instability | Notch filters, reduced bandwidth, acceleration feedback |
| Quantization (ADC, encoder, PWM resolution) | Noise, limit cycles at low speed | Oversampling, observer filtering, higher resolution |
| Common-mode voltage and EMI | Noise on measurements | Layout, filtering, synchronized sampling |

**Torque ripple sources and their frequencies in the $dq$ frame:**

| Cause | Ripple frequency in $dq$ (times electrical frequency) |
| --- | --- |
| Current offset error | 1× |
| Current gain mismatch | 2× |
| Dead time, back-EMF 5th and 7th harmonics | 6× |
| Encoder harmonic errors | Depends on the encoder (commonly integer multiples of the mechanical frequency) |

A **proportional-resonant** or repetitive controller in the $dq$ frame, tuned to these frequencies, can suppress periodic torque ripple, at the cost of complexity [Inference: effectiveness depends on parameter accuracy and speed range].

### Comparison with Other Control Methods

| Feature | Scalar V/f | FOC | Direct Torque Control (DTC) | Model Predictive Control (FCS-MPC) |
| --- | --- | --- | --- | --- |
| Feedback | None or minimal | Currents, position or estimator | Currents, DC-link, flux estimator | Currents, model |
| Torque response | Slow | Fast (limited by current loop) | Very fast | Very fast |
| Switching frequency | Fixed | Fixed (modulator) | Variable | Variable (unless a modulator is used) |
| Torque ripple | Uncontrolled | Low | Higher unless modulated | Depends on cost function and sampling |
| Parameter sensitivity | Low | Medium to high | Low to medium | High (model-based) |
| Computational load | Very low | Medium | Medium | High |
| Typical use | Fans, pumps | Servo, traction, general drives | Heavy-duty, traction | Research, constraint-heavy applications |

### Advanced Topics

- **Maximum torque per volt (MTPV) and deep field weakening.** At very high speed, the operating point moves along the voltage-limit ellipse to the MTPV trajectory. The controller must switch between MTPA, field weakening, and MTPV. The details depend on the characteristic current relative to $I_{max}$.
- **Multiphase machines** (five-phase, six-phase, dual-three-phase). Additional subspaces (such as $xy$) need control to handle harmonics and provide fault tolerance.
- **Open-winding and multilevel FOC.** Additional degrees of freedom for zero-sequence control.
- **Model Predictive Current Control (MPCC)** and **deadbeat current control.** These replace the PI current controller with a model-based one, and they achieve faster responses but are more model-sensitive.
- **Adaptive and robust FOC.** Online parameter estimation (RLS, EKF), disturbance observers, and sliding-mode controllers reduce sensitivity to parameter changes.
- **Loss-minimization control.** Selecting $i_d$ and $i_q$ (or the flux) to minimize copper plus iron loss instead of copper loss alone.
- **Self-commissioning and auto-tuning.** Automated identification and gain calculation reduce commissioning time and are a differentiator in modern drives.
- **Torque and speed control with flexible loads.** Two-mass systems require additional state feedback or notch filters.

### Integration in Industry 4.0 Systems

- **Motion networks.** FOC servo drives are commanded over EtherCAT (with the CiA 402 profile in cyclic synchronous torque, velocity, or position modes), PROFINET (PROFIdrive), or Ethernet/IP (CIP Motion). The drive closes the current and speed loops locally, and the position loop is closed either in the drive or in the central motion controller. Distributed clocks synchronize multiple axes.
- **Diagnostics and condition monitoring.** The drive exposes $i_d$, $i_q$, estimated torque, speed, DC-link voltage, temperature, and tracking errors. These signals feed analytics for detecting bearing wear, mechanical backlash, load anomalies, and thermal issues. Motor current signature analysis can be run at the edge.
- **Digital twin.** The FOC-driven machine can be modeled (electrical, mechanical, thermal) and synchronized with measured data for virtual commissioning, tuning, and fault diagnosis. Hardware-in-the-loop (HIL) simulation tests firmware against simulated motors under fault conditions.
- **Auto-tuning and self-optimization.** Cloud or edge services can analyze frequency-response data and propose gains, subject to safety validation.
- **Functional safety.** Safe Torque Off (STO) and monitored-speed functions per IEC 61800-5-2 operate independently of the FOC software. A software estimator on its own is generally not accepted as a safety function without certified verification.
- **Cybersecurity.** Access control, signed firmware, and audit logs for parameter changes follow IEC 62443 principles.

### Common Pitfalls and Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| Motor runs away or accelerates uncontrollably at enable | Wrong encoder offset or direction, reversed phase sequence, wrong pole pairs | Verify encoder direction and offset with low current. Test open-loop rotation first |
| Low torque and high current | Angle misalignment (offset or detuning) | Recalibrate offset. For induction motors, verify $\tau_r$ and slip gain |
| Audible noise or current oscillation at high speed | Insufficient delay compensation, incorrect decoupling parameters, low $f_{sw}/f_e$ | Enable angle compensation, correct $L$ and $\psi_{PM}$, use complex-vector control or increase $f_{sw}$ |
| Current-loop instability | Bandwidth too high for the delay, wrong plant parameters, ADC noise | Reduce $\alpha_c$, verify $R$ and $L$, improve filtering and sample timing |
| Torque ripple at 1× or 2× electrical frequency | Current sensor offset or gain error | Recalibrate offsets, check gains, add online compensation |
| Torque ripple at 6× electrical frequency | Dead time, flux harmonics | Enable dead-time compensation, use harmonic injection if needed |
| Speed overshoot on step command | Integrator windup, high $K_i$ | Add anti-windup, use set-point weighting or a prefilter |
| Loss of control at high speed | Voltage saturation, missing field weakening | Enable field weakening, verify $V_{dc}$ measurement and limits |
| Drive trips on overcurrent at start | Wrong motor data, current-limit misconfiguration, sensor fault | Check parameters, verify sensor calibration, use ramped start |
| Sensorless drive fails at low speed | Insufficient back-EMF, wrong initial angle | Use open-loop startup with hand-over, or high-frequency injection |
| Rotor position estimator diverges | Parameter mismatch, high load transient | Add plausibility monitoring and a fall-back stop |
| Behavior differs after motor warms up | $R_s$, $\tau_r$, $\psi_{PM}$ thermal drift | Add thermal compensation or online parameter estimation |

### Verification, Testing, and Metrics

- **Step response of the current loop:** verify rise time (about $2.2/\alpha_c$), overshoot, and absence of coupling between axes.
- **Frequency response:** injecting a small perturbation and measuring the closed-loop response verifies bandwidth and phase margin.
- **Torque accuracy:** compare commanded torque with dynamometer measurement across speed and temperature.
- **Speed regulation:** measure speed dip and recovery for a load step and the steady-state speed error.
- **Ripple metrics:** torque ripple ($\%$ of rated), current THD, speed ripple.
- **Efficiency maps:** measure losses over the torque–speed plane, compare MTPA and loss-minimization strategies.
- **Fault-injection tests:** sensor failures, phase loss, DC-link sag, and communication loss should yield defined, safe reactions.
- **Real-time budget:** measure worst-case execution time of the ISR as a fraction of the period ($\le$ about 50 to 70% is a common margin target) [Inference: design margin, project-specific].

**Conclusion**

Field Oriented Control makes an AC machine behave like a controllable torque source by transforming its currents into a rotating frame where flux and torque are independent, DC-valued quantities. A cascaded structure of fast $dq$-axis current PI controllers (tuned by pole-zero cancellation, with decoupling, back-EMF feed-forward, and delay compensation) and slower speed and position loops delivers high dynamic performance. Field weakening and MTPA strategies extend the operating envelope, and encoders, resolvers, or observers provide the rotor angle. Achieving the theoretical performance depends on practical details: parameter identification, current-sensor calibration, dead-time compensation, synchronized sampling, voltage saturation handling, and anti-windup. In Industry 4.0 systems, FOC drives are networked, diagnostic-rich actuators that work with motion controllers, safety functions, and analytics platforms. Actual gains, limits, and behavior vary with the motor, inverter, and application, so verify them by simulation and hardware testing.

**Related Topics**

- Space Vector PWM and dead-time compensation
- Clarke and Park transformations, and power-invariant versus amplitude-invariant conventions
- Permanent magnet synchronous motor and induction motor dynamic modeling
- Direct Torque Control and Model Predictive Control of AC drives
- Sensorless observers: sliding-mode, EKF, MRAS, high-frequency injection
- Field weakening and MTPA/MTPV strategies for interior PMSM
- Position sensor interfaces: resolver-to-digital, EnDat, BiSS, sin/cos interpolation
- Motor parameter identification and auto-tuning
- Torque ripple minimization (proportional-resonant, repetitive control)
- Multiphase and fault-tolerant machine control
- Servo drive integration: EtherCAT, CiA 402, PROFIdrive
- Two-mass systems, resonance suppression, and notch filtering
- Functional safety for drives (IEC 61800-5-2, STO, SLS)
- Embedded implementation: fixed-point arithmetic, CORDIC, FPGA-based FOC
- Hardware-in-the-loop testing and digital twins of electric drives