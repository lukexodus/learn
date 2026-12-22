## Position, Speed, and Force Control Loops


### Overview

An electric end effector, such as a servo gripper, an electric finger, a force-controlled tool or a screwdriving head, is a mechatronic axis. A motor drives a transmission (lead screw, rack, gear train, cam or linkage), and the transmission drives a moving member (finger, jaw, spindle or tool carriage). The controller must make that axis go to a position, move at a speed, or push with a force, and in grasping it must switch between these goals when the member touches an object.

The standard solution is a **cascaded loop structure**:

- **Current (torque) loop:** innermost and fastest. It makes motor current, and therefore motor torque and mechanical force, follow a command.
- **Speed loop:** wraps the current loop. It makes axis velocity follow a command.
- **Position loop:** wraps the speed loop. It makes axis position follow a command.
- **Force loop:** an alternative outer loop that closes on a force measurement, or on a force estimate derived from current, once contact is made.

Each outer loop produces the reference for the next inner loop, and each inner loop is designed to be much faster than the loop around it.

**Key Points**

- Loop bandwidths are separated by roughly a factor of 3–10 from inner to outer, so each outer loop sees the inner loop as a simple lag or a unity gain.
- The current limit is the force limit. Whatever the outer loops request, the saturated inner loop bounds the maximum motor torque, and therefore the maximum gripping force.
- Force derived from motor current is uncertain because of friction, transmission efficiency and temperature-dependent torque constant. A force sensor removes most of this error.
- Force-loop gain scales with environment (object) stiffness, so a loop tuned on a soft part can oscillate on a rigid part.
- Velocity feedforward removes most following error during motion, and a controlled approach speed limits impact force at contact.
- Mode transitions (free motion to contact to hold) need anti-windup and bumpless integrator initialization.
- Sampling, quantization and delay set the achievable bandwidths and noise levels, and should be considered at design time.

### Cascaded Control Architecture

#### Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 430" width="920" height="430" role="img" aria-label="Cascaded position, speed, current and force loops (svg_diagram)">
<title>Cascaded Position, Speed, Current and Force Loops (svg_diagram)</title>
<rect width="920" height="430" fill="#ffffff" />
<text x="460" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Cascaded Position, Speed, Current and Force Loops (svg_diagram)</text>
<g stroke="#222222" stroke-width="2" fill="#ffffff">
<rect x="80" y="172" width="100" height="56" />
<rect x="260" y="172" width="100" height="56" />
<rect x="420" y="172" width="120" height="56" />
<rect x="570" y="172" width="90" height="56" />
<rect x="690" y="172" width="100" height="56" />
<rect x="820" y="172" width="80" height="56" />
<rect x="260" y="70" width="160" height="50" stroke-dasharray="6 4" />
<circle cx="60" cy="200" r="9" />
<circle cx="240" cy="200" r="9" />
<circle cx="400" cy="200" r="9" />
</g>
<g stroke="#222222" stroke-width="2" fill="none" marker-end="url(#ah)">
<line x1="30" y1="200" x2="51" y2="200" />
<line x1="69" y1="200" x2="80" y2="200" />
<line x1="180" y1="200" x2="231" y2="200" />
<line x1="249" y1="200" x2="260" y2="200" />
<line x1="360" y1="200" x2="391" y2="200" />
<line x1="409" y1="200" x2="420" y2="200" />
<line x1="540" y1="200" x2="570" y2="200" />
<line x1="660" y1="200" x2="690" y2="200" />
<line x1="790" y1="200" x2="820" y2="200" />
<polyline points="615,228 615,290 400,290 400,209" />
<polyline points="730,228 730,340 240,340 240,209" />
<polyline points="770,228 770,390 60,390 60,209" />
<line x1="340" y1="56" x2="340" y2="70" />
<polyline points="260,95 240,95 240,191" />
<polyline points="860,172 860,95 420,95" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="130" y="196">Position loop</text><text x="130" y="212">P + velocity FF</text>
<text x="310" y="196">Speed loop</text><text x="310" y="212">PI</text>
<text x="480" y="196">Current loop</text><text x="480" y="212">PI + back-EMF FF</text>
<text x="615" y="196">Inverter +</text><text x="615" y="212">motor</text>
<text x="740" y="196">Screw +</text><text x="740" y="212">finger</text>
<text x="860" y="196">Object</text><text x="860" y="212">(stiffness k_e)</text>
<text x="340" y="92">Force loop</text><text x="340" y="108">PI (optional outer loop)</text>
<text x="16" y="196">θ*</text>
<text x="340" y="52">F*</text>
<text x="206" y="192">ω*</text>
<text x="380" y="160">i* (limit I_lim)</text>
<text x="232" y="140" text-anchor="end">v* from force loop</text>
<text x="640" y="88">F (force sensor)</text>
<text x="508" y="282">i (current sense)</text>
<text x="485" y="332">ω (filtered encoder difference or observer)</text>
<text x="420" y="382">θ (encoder)</text>
<text x="66" y="226">−</text><text x="246" y="226">−</text><text x="406" y="226">−</text>
<text x="460" y="418">The saturated inner loop bounds motor torque, so the current limit sets the maximum gripping force.</text>
</g>
</svg>

#### Typical Loop Parameters

| Loop | Controlled variable | Typical update rate | Typical bandwidth | Output |
| --- | --- | --- | --- | --- |
| Current (torque) | Motor current $i$ | 10–40 kHz (tied to PWM) | 0.5–3 kHz | Voltage command |
| Speed | Angular velocity $\omega$ | 1–10 kHz | 50–300 Hz | Current command $i^*$ |
| Position | Position $\theta$ or $x$ | 0.5–4 kHz | 5–50 Hz | Speed command $\omega^*$ |
| Force (sensor-based) | Contact force $F$ | 0.5–4 kHz | 5–50 Hz, limited by object stiffness | Speed command (or current command) |

Values are ranges seen in compact servo drives and depend on drive hardware, motor, mechanics and the application.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 300" width="960" height="300" role="img" aria-label="Loop bandwidth hierarchy (svg_diagram)">
<title>Loop Bandwidth Hierarchy on a Log Scale (svg_diagram)</title>
<rect width="960" height="300" fill="#ffffff" />
<text x="480" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Loop Bandwidth Hierarchy on a Log Scale (svg_diagram)</text>
<g stroke="#222222" stroke-width="2" fill="none">
<line x1="80" y1="250" x2="880" y2="250" />
</g>
<g stroke="#222222" stroke-width="1">
<line x1="80" y1="250" x2="80" y2="256" />
<line x1="280" y1="250" x2="280" y2="256" />
<line x1="480" y1="250" x2="480" y2="256" />
<line x1="680" y1="250" x2="680" y2="256" />
<line x1="880" y1="250" x2="880" y2="256" />
</g>
<rect x="80" y="60" width="180.6" height="26" fill="#34a853" />
<rect x="80" y="100" width="240.3" height="26" fill="#1a73e8" />
<rect x="80" y="140" width="400" height="26" fill="#f9ab00" />
<rect x="80" y="180" width="600" height="26" fill="#d93025" />
<line x1="619.8" y1="50" x2="619.8" y2="250" stroke="#555555" stroke-width="2" stroke-dasharray="6 4" />
<g font-family="Arial, sans-serif" font-size="13" fill="#222222">
<text x="268" y="78">Force loop, about 8 Hz (design for 5e4 N/m)</text>
<text x="328" y="118">Position loop, about 16 Hz</text>
<text x="488" y="158">Speed loop, about 100 Hz</text>
<text x="688" y="198">Current loop, about 1 kHz</text>
<text x="620" y="44" text-anchor="middle" font-size="12">500 Hz: Nyquist of 1 kHz loops and velocity filter corner</text>
<text x="80" y="270" text-anchor="middle">1</text>
<text x="280" y="270" text-anchor="middle">10</text>
<text x="480" y="270" text-anchor="middle">100</text>
<text x="680" y="270" text-anchor="middle">1 k</text>
<text x="880" y="270" text-anchor="middle">10 k</text>
<text x="480" y="292" text-anchor="middle">Loop bandwidth (Hz, log scale)</text>
</g>
</svg>

#### Design Rules for the Cascade

1. **Design from the inside out.** Tune and verify the current loop first, then speed, then position or force.
2. **Keep bandwidth separation.** Aim for each outer loop at 1/3–1/10 of the next inner loop's bandwidth.
3. **Limit every signal that is physically limited.** Clamp current to the motor, driver and thermal limit, speed to the mechanism limit, and position to the stroke.
4. **Make the force limit independent of the outer loops.** A hardware or firmware current limit bounds the force even if a position or speed command is wrong.
5. **Handle saturation explicitly** with anti-windup in every integrating loop.

### Plant Model of an Electric Gripper Axis

#### Electrical and Mechanical Equations

For a brushed DC motor, or the torque-producing (q-axis) current of a field-oriented brushless motor:

$$L\frac{di}{dt} = v - Ri - K_e\omega$$



$$J\frac{d\omega}{dt} = K_t i - B\omega - \tau_{fric} - \tau_{load}$$

Here $L$ is the winding inductance, $R$ the resistance, $K_e$ the back-EMF constant (voltage per unit angular speed), $K_t$ the torque constant, $J$ the total inertia reflected to the motor shaft, $B$ the viscous friction coefficient, $\tau_{fric}$ the Coulomb friction torque and $\tau_{load}$ the load torque. For a permanent-magnet synchronous machine with $p$ pole pairs and magnet flux linkage $\lambda_m$, $K_t = \tfrac{3}{2}p\lambda_m$ in the common peak-value dq convention.

#### Transmission and Force

For a lead screw with lead $l$ (travel per revolution), the linear position is $x = r\theta$ with:

$$r = \frac{l}{2\pi}$$

The static relation between motor current and axial force, with transmission efficiency $\eta$ and friction ignored, is:

$$F = \frac{\eta K_t}{r}\, i$$

so the force constant is $K_F = \eta K_t / r$ in N/A. The inertia seen at the finger is the equivalent mass:

$$m_{eq} = \frac{J}{r^2} + m_{finger}$$

A fine-lead screw therefore has large reflected inertia, which affects how force loops behave on stiff objects.

#### Contact Model

A simple contact model for an object surface at position $x_c$ is:

$$F_e = \begin{cases} k_e (x - x_c) + c_e \dot{x} & x > x_c \\ 0 & x \le x_c \end{cases}$$

where $k_e$ is the contact stiffness and $c_e$ the contact damping (force cannot be negative because the finger cannot pull the object). Stiffness spans orders of magnitude: soft pads and foam parts may be around $10^3$–$10^4$ N/m, while rigid parts with metal fingers can be $10^6$ N/m or more.

For the transfer function from motor force to contact force (without friction), the contact resonance is:

$$\omega_e = \sqrt{\frac{k_e}{m_{eq}}}$$

#### Linearized Transfer Functions

With the back-EMF compensated by feedforward, the loops see:

$$G_i(s) = \frac{1}{Ls + R}, \qquad G_\omega(s) = \frac{K_t}{Js + B}, \qquad G_\theta(s) = \frac{1}{s}$$

#### Reference Axis Used in This Reference

All numbers below are illustrative modeling values, not data for a specific product.

| Parameter | Value |
| --- | --- |
| Resistance $R$, inductance $L$ | 1.5 Ω, 0.8 mH (electrical time constant 0.53 ms) |
| $K_t = K_e$ | 0.05 N·m/A (V·s/rad) |
| Inertia $J$, viscous $B$ | $3.1\times10^{-6}$ kg·m², $2\times10^{-6}$ N·m·s/rad |
| Coulomb friction | 5 mN·m |
| Lead screw lead | 4 mm/rev, so $r = 0.6366$ mm/rad |
| Force constant (ideal screw) | $K_t/r = 78.5$ N/A |
| Reflected mass $J/r^2$ | 7.65 kg |
| Bus voltage limit | 24 V |
| Encoder | 16384 counts/rev (position resolution 0.244 µm of finger travel) |
| Contact (object) | $k_e = 5\times10^4$ N/m, $c_e = 20$ N·s/m, surface at 6 mm |
| Contact resonance | $\omega_e = 80.9$ rad/s (12.9 Hz), damping ratio about 0.02 |

### Current (Torque) Loop

#### PI Design by Pole-Zero Cancellation

A PI controller $C_i(s) = K_{pc} + K_{ic}/s$ cancels the electrical pole when:

$$K_{pc} = \alpha_c L, \qquad K_{ic} = \alpha_c R$$

where $\alpha_c$ is the desired closed-loop bandwidth in rad/s. The loop becomes $\alpha_c/s$, and the closed loop is a first-order lag:

$$\frac{i(s)}{i^*(s)} = \frac{\alpha_c}{s + \alpha_c}, \qquad t_{r,10-90\%} = \frac{\ln 9}{\alpha_c} \approx \frac{2.2}{\alpha_c}$$

Practical points:

- A common guideline is a bandwidth of about 1/10–1/20 of the PWM switching frequency, further limited by current-sensing delay and voltage headroom.
- Feed forward the back-EMF ($+K_e\omega$) to remove speed-dependent disturbance from the current loop.
- The command must satisfy $V_{bus} > Ri + K_e\omega + L\,di/dt$ with margin. When the voltage saturates the loop becomes non-linear and needs anti-windup.
- Current limit $I_{lim}$ is applied to $i^*$ and defines the maximum force. It should follow the thermally derated continuous rating when the actuator is hot.
- For three-phase motors, the same design applies to the q-axis (and the d-axis is held near zero for surface-magnet motors), with cross-coupling decoupling terms.

**Mapping current to force:** because $F \approx K_F i$ minus friction, a current command acts as a force command with an uncertain gain. The size of that uncertainty is the topic of the force-control section below.

### Speed Loop

#### PI Design

With the current loop treated as unity gain, the speed plant is $K_t/(Js+B)$. A PI controller $C_\omega(s) = K_{ps} + K_{is}/s$ gives the characteristic equation:

$$J s^2 + (B + K_t K_{ps})s + K_t K_{is} = 0$$

Choosing the natural frequency $\omega_s$ and damping ratio $\zeta$:

$$K_{ps} = \frac{2\zeta\omega_s J - B}{K_t} \approx \frac{2\zeta\omega_s J}{K_t}, \qquad K_{is} = \frac{\omega_s^2 J}{K_t}$$

Guidelines:

- Keep $\omega_s \le \alpha_c/5$ to $\alpha_c/10$ so the current loop lag is small.
- The PI zero causes overshoot on a reference step (about 13–15 % for $\zeta = 1$). Use setpoint weighting, a reference prefilter or a profile generator when overshoot matters.
- The integral term rejects constant load torque, including friction and the gripping reaction.
- Output saturation (the current limit) must be handled with anti-windup.

#### Velocity Measurement

Velocity from a position encoder is a difference of quantized samples. With $N_{enc}$ counts per revolution and sample period $T_s$, one count of error produces:

$$\Delta\omega = \frac{2\pi}{N_{enc} T_s}$$

For the reference axis, $N_{enc} = 16384$ and $T_s = 0.25$ ms give $\Delta\omega = 1.53$ rad/s (about 1 mm/s at the finger). Multiplying by $K_{ps} = 0.078$ A per rad/s gives about 0.12 A of noise current, so the velocity estimate is filtered (the example uses a 500 Hz first-order filter), or an observer, or a period-measuring (M/T) method at low speed is used.

### Position Loop and Motion Profiles

#### P Controller with Feedforward

A proportional position loop commands speed:

$$\omega^* = K_{pp}\,(\theta^* - \theta) + \omega_{ff}$$

With an ideal inner loop, $\theta/\theta^* = K_{pp}/(s + K_{pp})$. Keep $K_{pp} \le \omega_s/4$ to $\omega_s/10$. With a P-only position loop, constant-speed motion produces a steady following error:

$$e_{ss} = \frac{\omega^*}{K_{pp}}$$

Adding **velocity feedforward** ($\omega_{ff} = \dot\theta^*$) removes this error to first order. Adding **acceleration and friction feedforward** on the current command further reduces error during acceleration:

$$i_{ff} = \frac{1}{K_t}\left(J\dot\omega^* + B\omega^* + \tau_c\,\mathrm{sgn}(\omega^*)\right)$$

#### Profile Generation

| Profile | Characteristics | Use |
| --- | --- | --- |
| Trapezoidal velocity | Constant acceleration; simple; finite jerk steps | Most grippers |
| S-curve (jerk-limited) | Smooth acceleration; lower vibration | Delicate parts, flexible fingers |
| Velocity-limited approach | Slow, constant approach speed to a contact window | Grasping |

Never command the loop with a step in position. The profile keeps the speed and current commands within limits.

#### Practical Position Issues

- **Resolution:** $\Delta x = l/N_{enc}$. For a 4 mm lead and 16384 counts, this is 0.244 µm. Transmission compliance and backlash, not encoder resolution, usually limit accuracy.
- **Stick-slip hunting:** Coulomb friction with an integrating loop can create small limit cycles around the target. Remedies include a small dead band, integrator limits, friction feedforward and reduced integral gain at standstill.
- **Homing:** Many electric grippers find their reference by driving into a hard stop at low current limit and low speed, then marking that position. Use a limited current to avoid damaging the mechanism.
- **Soft limits:** Clamp position commands to the usable stroke.

### Force Control

#### Why Force Is Hard to Get from Current

The force at the finger is approximately $F \approx K_F i$, but several effects make this uncertain:

| Effect | Consequence |
| --- | --- |
| Coulomb friction | Force depends on approach direction, with a band of $\pm\tau_c/r$ at standstill |
| Transmission efficiency | Scales $K_F$; varies with load, speed, temperature and wear |
| Temperature | Magnet flux falls when hot (torque constant drops); resistance rises, so the same voltage gives less current |
| Stiction and stick-slip | Force changes in jumps |
| Compliance and backlash | Force is not collocated with the motor sensor |
| Current measurement offset and gain error | Static force error |

For the reference axis, a Coulomb friction torque of 5 mN·m corresponds to $\pm 7.85$ N, which is $\pm 15\%$ of a 51 N grip.

#### Force Control Strategies

| Strategy | Sensor | How it works | Typical limitations |
| --- | --- | --- | --- |
| A. Current-limited position or speed control | None (motor current) | Command a target position past the part and clamp current to $I_{lim}$ | Force is open-loop; friction band; ringing on stiff parts |
| B. Direct torque-mode force command | None (current) | Force reference converted to current by $K_F$ | Same uncertainty as A; no position safety |
| C. Closed-loop force with a force sensor | Strain gauge, load cell or similar | Outer PI force loop produces a speed (or current) command | Cost, drift, wiring; loop gain depends on object stiffness |
| D. Impedance or admittance control | Force sensor (and position) | Controller emulates a spring-damper: force error produces motion | Tuning; needs good force sensing |

#### Contact Dynamics and Loop Design

For a torque-mode force loop (strategy B or a force loop that outputs current directly), the plant from motor force $F_m = K_F i$ to contact force is:

$$\frac{F_e(s)}{F_m(s)} = \frac{k_e}{m_{eq}s^2 + c_e s + k_e}$$

This is a second-order system with a lightly damped resonance at $\omega_e$. For the reference axis, the reflected mass is large (7.65 kg), so $\omega_e = 80.9$ rad/s (12.9 Hz) with a damping ratio near 0.02. A lightly damped resonance amplifies disturbances and, together with lag from the current loop and sampling delay, limits the usable gain of a direct force loop. Designers either keep the loop gain low, or add damping through an inner velocity loop.

A common and robust architecture closes the force loop around the **speed loop**. When the speed loop is much faster than the force loop, the finger velocity follows $v^*$, and contact force is the integral of velocity times stiffness:

$$\dot{F}_e = k_e v \quad\Rightarrow\quad \frac{F_e}{v^*} \approx \frac{k_e}{s}$$

A proportional force-to-velocity gain $K_f$ (units of m/s per N) then gives a first-order closed loop:

$$\frac{F_e}{F^*} = \frac{\omega_F}{s + \omega_F}, \qquad \omega_F = K_f k_e$$

Adding an integral term $K_{if}$ removes the steady-state force error caused by friction and stiction. Design rules:

- Choose $K_f = \omega_F/k_{e,design}$.
- Keep the **worst-case** force bandwidth $K_f k_{e,max}$ below about $\omega_s/3$ (and below the Nyquist limit of the force-loop sampling rate). Because $\omega_F$ scales with $k_e$, a loop tuned on a soft part can become unstable on a rigid part.
- Remedies: schedule or adapt $K_f$ using an estimate of stiffness ($k_e \approx \Delta F/\Delta x$ measured during the ramp), clamp the velocity command, or design for the stiffest expected object.

#### Impact at Contact

If the finger touches the object at approach speed $v_a$, the undamped energy balance $\tfrac12 m_{eq} v_a^2 = F^2/(2k_e)$ gives an impact force estimate:

$$F_{impact} \approx v_a \sqrt{k_e\, m_{eq}}$$

For the reference axis ($k_e = 5\times10^4$ N/m, $m_{eq} = 7.65$ kg), this is 12.4 N at 20 mm/s and 37 N at 60 mm/s. Slow, controlled approach speed and a force ramp reduce overshoot, at the cost of cycle time.

#### Grasp Sequence

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Homing: enable
    Homing --> Ready: reference found
    Ready --> Approach: grasp command
    Approach --> ContactDetected: force or current threshold
    Approach --> NoPartFault: travel limit reached without contact
    ContactDetected --> ForceRamp: switch to force control
    ForceRamp --> Hold: target force reached
    Hold --> PartLostFault: force or position outside window
    Hold --> Release: release command
    Release --> Ready: open position reached
    Idle --> Fault: over-temperature or drive error
    Ready --> Fault: over-temperature or drive error
    Approach --> Fault: over-temperature or drive error
    Hold --> Fault: over-temperature or drive error
```

**Contact detection options**

| Method | Signal | Notes |
| --- | --- | --- |
| Force threshold | Force sensor | Most reliable; noise and offset set the threshold |
| Current rise | Current above free-motion level | No sensor; ignore the acceleration phase, which also draws current |
| Following-error or speed collapse | Position error or velocity drop | Sensitive to friction and compliance |
| Position window | Finger position at contact | Doubles as part-width check |

**Part verification.** The position at contact gives the part width. A width outside an expected window indicates a wrong, missing or misgripped part.

### Mode Switching and Anti-Windup

#### Windup

When an output saturates (current limit, voltage limit or velocity clamp), an integrator keeps accumulating error. After the constraint ends, the stored integral causes overshoot. This is the common failure when a position loop pushes against an object.

Two common remedies:

1. **Conditional integration (clamping):** stop integrating when the output is saturated and the error would drive it further into saturation.
2. **Back-calculation:** feed back the saturation difference:

$$\dot{I} = K_i e + K_{aw}\,(u_{sat} - u), \qquad K_{aw} \approx \frac{1}{T_t}$$

where $T_t$ is the tracking time constant, often chosen near the integral time $K_p/K_i$.

#### Bumpless Transfer

When switching from position control to force control, initialize the new controller's integrator so its output equals the current command at the switch instant. Otherwise the current (and force) jumps. Ramp the force reference from the measured contact force toward the target instead of stepping it.

### Discretization, Sampling and Delay

Digital implementation adds delay: computation delay, the zero-order hold of the PWM update and sensing delay. A common model is a total delay of about $1.5\,T_s$. The phase lag at a crossover frequency $\omega_c$ is approximately:

$$\Delta\phi \approx -\omega_c \cdot 1.5\,T_s \ \text{(rad)}$$

For the reference axis, the current loop ($\omega_c = 6283$ rad/s at $T_s = 25$ µs) and the speed loop ($\omega_c \approx 628$ rad/s at $T_s = 0.25$ ms) each lose about 13.5° of phase, which is acceptable but not negligible. Discretize controllers with the Tustin (bilinear) transform or forward/backward Euler with small sample periods.

| Issue | Effect | Mitigation |
| --- | --- | --- |
| Delay | Reduces phase margin | Lower bandwidth, compensate with prediction |
| Encoder quantization | Velocity noise ($\Delta\omega$ above) | Filter, observer, higher resolution |
| Aliasing of noise | Noise folds into the loop band | Analog filter before ADC; oversampling |
| Current sensor offset and gain | Force bias | Calibrate offset at power-up; verify gain |

### Nonlinearities and Disturbances

| Nonlinearity | Effect on loops | Treatment |
| --- | --- | --- |
| Coulomb and Stribeck friction | Following error, stick-slip, force error | Friction feedforward, small integral gain, dither |
| Backlash | Dead zone, limit cycles | Preload; use load-side sensor; reduce position gain near reversal |
| Transmission compliance and resonance | Oscillation near the resonance | Notch filter, lower bandwidth, load-side feedback |
| Cogging torque | Torque ripple at low speed | Feedforward map or smoother current control |
| Saturation (voltage, current, velocity) | Windup, nonlinear response | Anti-windup, limits, profile generator |
| Temperature | $R$ rises, $K_t$ drops | Update thermal model, compensate or use force sensor |
| Sensor noise | Jitter, heating | Filtering, observer, bandwidth limits |

A **disturbance observer (DOB)** estimates lumped load torque from the commanded current and measured speed and subtracts it, improving disturbance rejection. A **state observer** reconstructs velocity from position with less noise than a raw difference.

### Tuning Procedure

1. **Identify the plant.** Measure $R$ and $L$ (locked rotor, small current), $K_t$ and $K_e$ (no-load speed versus voltage), friction (slow constant-speed runs) and inertia from an acceleration test: $J \approx K_t(i_{acc} - i_{fric})/\dot\omega$.
2. **Verify scaling and limits.** Check current-sense gain and offset, encoder direction and count, and temperature and current limits.
3. **Tune the current loop** by pole-zero cancellation to the target $\alpha_c$ and verify a step response with no overshoot.
4. **Tune the speed loop** with $\omega_s$ at 1/5–1/10 of $\alpha_c$ and $\zeta \approx 1$. Verify the step response and disturbance rejection.
5. **Tune the position loop** with $K_{pp} \approx \omega_s/4$–$\omega_s/10$. Add velocity feedforward, then acceleration and friction feedforward.
6. **Add filters and anti-windup,** and verify behavior at saturation.
7. **Tune force control.** Select the strategy, identify contact stiffness range, design $K_f$ for the stiffest object, add the integral term and a force ramp, then verify on soft and rigid test objects.
8. **Validate across conditions,** including hot and cold temperature, supply-voltage extremes and part variation.

Frequency-response measurements (injecting a small signal and measuring gain and phase) give the most reliable picture of margins. Relay or other auto-tuning functions in drives can give starting values, and their results should be verified.

### Worked Example

#### Controller Design for the Reference Axis

| Item | Design value |
| --- | --- |
| Current loop | $\alpha_c = 2\pi\cdot1000 = 6283$ rad/s; $K_{pc} = \alpha_c L = 5.03$ V/A; $K_{ic} = \alpha_c R = 9425$ V/(A·s); 40 kHz, back-EMF feedforward |
| Speed loop | $\omega_s = 2\pi\cdot100 = 628$ rad/s, $\zeta = 1$; $K_{ps} = 0.0779$ A/(rad/s); $K_{is} = 24.5$ A/rad; 4 kHz |
| Speed estimate | Difference of encoder counts, first-order filter at 500 Hz |
| Position loop | $K_{pp} = 100$ s⁻¹ (about 16 Hz), velocity feedforward optional; 1 kHz |
| Force loop (sensor) | Force to velocity: $K_f = \omega_F/k_{e,design}$ with $\omega_F = 2\pi\cdot8$ rad/s, $k_{e,design} = 5\times10^4$ N/m, and an integral zero at $\omega_F/5$; 1 kHz |
| Limits | Speed command clamped to the approach speed; current limit as specified per test |

#### Simulation Code

The following Python model implements the plant (with Coulomb friction and stiction, contact model, PWM delay of one step), the cascaded loops, a trapezoidal profile and the force-loop grasp. It is a compact illustration, not production firmware.

```python
import math, random

# ---- illustrative gripper axis
R, L, Kt, Ke = 1.5, 0.8e-3, 0.05, 0.05
J, B, TAU_C = 3.1e-6, 2e-6, 0.005
LEAD = 0.004; r = LEAD / (2 * math.pi)       # m per rad
V_MAX, XC, CE_ENV = 24.0, 0.006, 20.0
DT, N_ENC = 25e-6, 16384                      # 40 kHz base step

def sgn(x): return (x > 0) - (x < 0)
def clamp(x, lo, hi): return max(lo, min(hi, x))
def quant(th):
    q = 2 * math.pi / N_ENC
    return round(th / q) * q

class Axis:
    def __init__(self, contact=False, lock=False, tau_c=TAU_C, ke=5e4):
        self.i = self.th = self.w = self.v_prev = self.Fe = 0.0
        self.contact, self.lock, self.tau_c, self.ke = contact, lock, tau_c, ke
    def step(self, v_cmd):
        v = clamp(self.v_prev, -V_MAX, V_MAX); self.v_prev = v_cmd  # one-step delay
        self.i += DT * (v - R * self.i - Ke * self.w) / L
        x = self.th * r
        Fe = 0.0
        if self.contact and x > XC:
            Fe = max(0.0, self.ke * (x - XC) + CE_ENV * self.w * r)
        self.Fe = Fe
        if self.lock:
            self.w = 0.0; return
        net = Kt * self.i - Fe * r - B * self.w
        if abs(self.w) < 1e-9:                          # stiction
            wn = 0.0 if abs(net) <= self.tau_c else DT * (net - self.tau_c * sgn(net)) / J
        else:
            wn = self.w + DT * (net - self.tau_c * sgn(self.w)) / J
            if self.w * wn < 0: wn = 0.0
        self.w = wn; self.th += wn * DT

# ---- controller gains
AC = 2 * math.pi * 1000;  KPC, KIC = AC * L, AC * R
WS = 2 * math.pi * 100;   KPS, KIS = 2 * WS * J / Kt, WS**2 * J / Kt
KPP = 100.0
N_S, N_P = 10, 40                                      # 4 kHz speed, 1 kHz position/force
TS_S, TS_P = N_S * DT, N_P * DT

class Ctrl:
    def __init__(self, i_lim=4.0):
        self.vi = self.si = self.i_ref = self.w_ref = 0.0
        self.th_prev = self.w_f = 0.0
        self.i_lim = i_lim
        self.a = 1 - math.exp(-2 * math.pi * 500 * TS_S)   # 500 Hz velocity filter
    def current(self, ax):
        e = self.i_ref - ax.i
        vi_new = self.vi + KIC * e * DT
        v = KPC * e + vi_new + Ke * ax.w                   # back-EMF feedforward
        if not (abs(v) > V_MAX and sgn(e) == sgn(v)):      # clamping anti-windup
            self.vi = vi_new
        return clamp(KPC * e + self.vi + Ke * ax.w, -V_MAX, V_MAX)
    def speed(self, th_meas):
        w_raw = (th_meas - self.th_prev) / TS_S; self.th_prev = th_meas
        self.w_f += self.a * (w_raw - self.w_f)
        e = self.w_ref - self.w_f
        si_new = self.si + KIS * e * TS_S
        u = KPS * e + si_new
        if not (abs(u) > self.i_lim and sgn(e) == sgn(u)):
            self.si = si_new
        self.i_ref = clamp(KPS * e + self.si, -self.i_lim, self.i_lim)

def trap(t, dist, vmax, amax):
    ta = vmax / amax
    if dist < vmax * ta: ta = math.sqrt(dist / amax); vmax = amax * ta
    tc = (dist - vmax * ta) / vmax; T = 2 * ta + tc
    if t <= 0: return 0, 0
    if t < ta: return 0.5 * amax * t * t, amax * t
    if t < ta + tc: return 0.5 * amax * ta * ta + vmax * (t - ta), vmax
    if t < T:
        td = T - t; return dist - 0.5 * amax * td * td, amax * td
    return dist, 0

def grasp_current_limited(i_lim, tau_c, v_app=0.02, x_tgt=0.008, T=1.2):
    ax = Axis(contact=True, tau_c=tau_c); c = Ctrl(i_lim=i_lim)
    dist, vmax, amax = x_tgt / r, v_app / r, 1.0 / r
    peak, win = 0.0, []
    for k in range(int(T / DT)):
        t = k * DT
        if k % N_P == 0:
            thr, wr = trap(t, dist, vmax, amax)
            c.w_ref = clamp(KPP * (thr - quant(ax.th)) + wr, -vmax, vmax)
        if k % N_S == 0: c.speed(quant(ax.th))
        ax.step(c.current(ax))
        peak = max(peak, ax.Fe)
        if t > T - 0.2: win.append(ax.Fe)
    return peak, min(win), max(win), sum(win) / len(win)

def grasp_force_loop(F_ref=50.0, kf_bw=2 * math.pi * 8, ke_design=5e4, ke_true=5e4,
                     T=1.5, ramp=400.0, noise=0.1, seed=1):
    rnd = random.Random(seed)
    ax = Axis(contact=True, ke=ke_true); c = Ctrl(i_lim=2.0)
    Kf = kf_bw / ke_design; Kif = Kf * kf_bw / 5.0       # (m/s)/N and (m/s)/(N*s)
    dist, vapp, amax = 0.010 / r, 0.02 / r, 1.0 / r
    mode, Ii, t_c, peak, win = 'approach', 0.0, None, 0.0, []
    for k in range(int(T / DT)):
        t = k * DT
        if k % N_P == 0:
            Fm = ax.Fe + rnd.gauss(0, noise)               # noisy force sensor
            if mode == 'approach':
                thr, wr = trap(t, dist, vapp, amax)
                c.w_ref = clamp(KPP * (thr - quant(ax.th)) + wr, -vapp, vapp)
                if Fm > 1.0: mode, t_c, Fr0 = 'force', t, Fm    # contact detected
            if mode == 'force':
                Fr = min(F_ref, Fr0 + ramp * (t - t_c))         # force ramp
                e = Fr - Fm; Ii += e * TS_P
                c.w_ref = clamp((Kf * e + Kif * Ii) / r, -vapp, vapp)
        if k % N_S == 0: c.speed(quant(ax.th))
        ax.step(c.current(ax))
        peak = max(peak, ax.Fe)
        if t > T - 0.2: win.append(ax.Fe)
    return peak, min(win), max(win)
```

**Output**

Results obtained by running this model (rounded; behavior depends on the illustrative parameters and the simple Euler integration, and real devices will differ):

| Test | Result |
| --- | --- |
| Current loop, 1 A step (locked rotor) | 10–90 % rise 0.25 ms, no overshoot, settles within 2 % in 0.47 ms |
| Speed loop, 100 rad/s step | Rise 1.30 ms, overshoot 14.6 %, settles within 2 % in 5.5 ms |
| 5 mm move at 60 mm/s and 2 m/s², no velocity feedforward | Cruise following error 0.598 mm (matches $e_{ss} = \omega^*/K_{pp}$); 143 ms to stay within 10 µm |
| Same move with velocity feedforward | Cruise following error 0.002 mm; error never exceeds 10 µm |
| Current-limited grasp, $I_{lim} = 0.65$ A (ideal 51.1 N), no friction | Peak 62.7 N; force rings between 47.1 and 55.3 N (mean 51.1 N) in the last 0.2 s |
| Same grasp with 5 mN·m Coulomb friction | Peak 54.9 N; settles stuck at 54.9 N (inside the friction band of 43.2–58.9 N) |
| Same grasp, approach at 60 mm/s | Peak 70.8 N |
| Sensor-based force loop, 50 N target, 8 Hz design for 5e4 N/m | Peak 54.4 N, final 50.0 N |
| Same gains, stiffness 1e4 / 2e5 / 1e6 N/m | Peak 72.0 / 51.3 / 50.8 N; final force 49.5–50.6 N, 49.9–50.1 N and 49.9–50.1 N in the last 0.2 s |
| Aggressive gains (30 Hz design for 5e4 N/m), stiffness 5e4 / 2e5 / 1e6 N/m | Stable, stable, and a limit cycle swinging 19.8–86.2 N at 1e6 N/m |

Interpretation:

- The cascade behaves as designed from inside out: a fast, overshoot-free current loop, a speed loop with a modest PI-zero overshoot, and a position loop whose cruise error matches the formula.
- Velocity feedforward reduces the cruise following error by two orders of magnitude.
- Without a force sensor, the current-limited grasp produces a force that depends on friction and approach: ringing with low friction, or sticking at a value offset from the ideal. Impact adds to the peak at higher approach speed.
- The sensor-based loop holds the target force to within noise and removes the friction offset. Its overshoot at the soft end (1e4 N/m) comes from the integrator accumulating during the force ramp when the loop is slow.
- With aggressive gains, the loop bandwidth at the stiffest object ($\omega_F = K_f k_e \approx 3770$ rad/s) exceeds both the speed-loop bandwidth (628 rad/s) and the Nyquist limit of the 1 kHz force loop (3142 rad/s), and the loop oscillates. The velocity clamp keeps the oscillation bounded but does not remove it.

### Drive Interfaces and Operating Modes

Industrial drives expose the loop structure as selectable operating modes. In CiA 402 (CANopen drive profile, also used over EtherCAT), the "modes of operation" object selects, among others:

| Mode | Command | Typical gripper use |
| --- | --- | --- |
| Profile Position (PP) | Target position with profile | Point-to-point opening and closing |
| Profile Velocity (PV) | Target velocity | Speed-controlled approach |
| Cyclic Synchronous Position (CSP) | Position setpoint every cycle | Externally generated trajectories |
| Cyclic Synchronous Velocity (CSV) | Velocity setpoint every cycle | External force or admittance loop outputting velocity |
| Cyclic Synchronous Torque (CST) | Torque (current) setpoint every cycle | Force by current; external force loop |
| Homing (HM) | Homing method | Reference at a hard stop |

Packaged electric grippers usually hide the loops behind a higher-level interface with parameters such as target position or width, speed, force (often as a percentage) and part detection. The exact semantics, loop structure and force accuracy are vendor-specific and should be taken from the product documentation.

### Verification Metrics

| Quantity | How to measure | Typical acceptance target (application dependent) |
| --- | --- | --- |
| Current loop rise time and overshoot | Step response at locked rotor | Rise within the design $2.2/\alpha_c$; no significant overshoot |
| Speed overshoot and settling | Speed step, with and without load | Overshoot below about 10–15 %; settling consistent with $\omega_s$ |
| Position following error | Profile at maximum speed and acceleration | Within allowed error; small with feedforward |
| Positioning repeatability | Repeated moves, measured externally | Below tolerance of the process |
| Force overshoot | Grasp on soft and rigid references | Below limit for the part; typically a few percent to 20 % |
| Steady-state force error | Force sensor reference, hot and cold | Open-loop: friction and temperature band; closed-loop: small |
| Force ripple or limit cycle | Hold at constant force | No sustained oscillation |
| Response to disturbance | Load step or part slip | Controlled recovery, no windup overshoot |

### Interaction with Thermal and Safety Limits

- **Thermal derating** (reducing the permitted current as winding or ambient temperature rises) must be reflected in the current limit $I_{lim}$. As the limit falls, the available holding force falls, so the grasp logic should monitor force and report derating to the cell controller.
- **Force limits for collaborative operation** are set by the application risk assessment (for example, guidance such as ISO/TS 15066 relates permissible contact forces to body regions). The limit must be enforced independently of the outer loops, for example by a monitored current limit, and the gripping force and speed must be verified in the installed system.
- **Fault handling:** define the behavior on encoder fault, force-sensor fault, over-current, over-temperature and loss of communication (hold, release or safe stop, chosen for the process). A part-loss check during hold (force or position leaving a window) is a basic protection.

### Common Pitfalls

- Tuning outer loops before the current loop is verified, so the inner loop has unknown bandwidth or overshoot.
- Violating bandwidth separation, which causes the loops to interact and oscillate.
- Treating the current-derived force as accurate, ignoring friction, efficiency and temperature.
- Letting integrators wind up during contact or at limits.
- Stepping the position or force reference rather than ramping it.
- Approaching the object at high speed, giving a large impact force.
- Tuning the force loop on a soft part and then using it on a rigid part.
- Using raw encoder differences for velocity without filtering or an observer, causing noise and heating.
- Ignoring transmission compliance, backlash or resonance, which limits stable bandwidth.
- Forgetting that the force limit depends on the thermally derated current limit.

### Design Checklist

1. Define requirements: stroke, speed, positioning accuracy, force range and accuracy, cycle time, and part stiffness range.
2. Choose the force method: current-based (with an accepted error band), or sensor-based where accuracy or part safety requires it.
3. Identify plant parameters ($R$, $L$, $K_t$, $J$, $B$, friction, transmission ratio and efficiency, contact stiffness range).
4. Select sample rates and sensors, and check resolution and quantization noise.
5. Design and verify the current loop, then the speed loop, then the position or force loop with the bandwidth separation.
6. Add feedforward, filters, anti-windup and bumpless mode transfers.
7. Define the grasp sequence: approach speed, contact detection, force ramp, hold monitoring and release.
8. Set current limits (including thermal derating), speed limits and position limits independently of the outer loops.
9. Validate on soft and rigid parts, across temperature and supply voltage, with fault injection.
10. Document gains, limits and the operating envelope.

**Conclusion**

Electric end-effector motion and force are controlled by a cascade of nested loops: a fast current loop that turns voltage into torque and force, a speed loop that shapes motion, and an outer position or force loop that meets the task. Good designs respect bandwidth separation, handle saturation with anti-windup, use feedforward and profile generation to reduce following error, and treat the current limit as the fundamental force limit. Force from current alone is uncertain because of friction, efficiency and temperature, while a sensor-based force loop gives accurate force but its gain scales with object stiffness and must be designed for the stiffest part. Controlled approach speed, force ramps, contact detection and independent limits turn these loops into a reliable, safe grasp. The simulation results here use illustrative parameters, and real hardware should be identified and validated experimentally.

**Related Topics**

- Field-oriented control and current sensing for brushless gripper motors
- Motor and transmission sizing for force and speed requirements
- Thermal management and derating of electric actuators
- Force and tactile sensing for grippers (strain gauge, load cell, tactile arrays)
- Impedance and admittance control for compliant grasping
- Observers and estimation (disturbance observer, Kalman filter) for velocity and force
- Friction modeling and compensation
- Series elastic and variable-stiffness actuation
- Fieldbus and drive profile integration (CiA 402, EtherCAT, IO-Link)
- Safety functions and force limiting in collaborative end effectors