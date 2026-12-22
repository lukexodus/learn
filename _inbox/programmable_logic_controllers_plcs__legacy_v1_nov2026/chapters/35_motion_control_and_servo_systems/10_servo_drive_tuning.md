## Servo Drive Tuning


### Overview

Servo drive tuning is the process of adjusting a servo drive's control parameters (loop gains, filters, feedforward terms, and limits) so that a motor and its mechanical load follow commanded torque, velocity, and position profiles with the required speed, accuracy, stiffness, and stability.

In a PLC-based automation system, the PLC or motion controller usually generates trajectories (via PLCopen Motion Control function blocks or a vendor motion API), while the servo drive closes the fast inner loops that actually move the axis. Poorly tuned drives show up as audible noise, vibration, overshoot, long settling times, excessive following error, or faults such as overcurrent, overspeed, and excess position error.

Tuning is not a single adjustment. It is a disciplined sequence of steps, each of which depends on the one before it:

- Verify the hardware (motor data, feedback, wiring, safety).
- Determine or identify the mechanical plant (inertia, friction, compliance, resonances).
- Tune the loops from the innermost outward (current, then velocity, then position).
- Add feedforward and filters.
- Validate against real motion profiles and worst-case conditions.

**Key Points**

- Servo drives use a cascaded loop structure. Each outer loop must be slower than the loop inside it.
- Tune from the inside out: current loop, then velocity loop, then position loop, then feedforward.
- The velocity loop is the most important loop for stability and disturbance rejection, and is where most tuning time is spent.
- Total inertia ratio, mechanical resonance, backlash, and friction set the practical limits on achievable bandwidth.
- Auto-tuning gives a safe starting point. Application-specific validation and fine-tuning are still required.
- Parameter units differ between vendors (Hz, rad/s, %, 1/s, ms). Always confirm the units and scaling in the drive manual.

---

### Cascaded Control Architecture

A typical servo drive implements three nested feedback loops. The innermost is the fastest, and each outer loop treats the closed inner loop as an approximately ideal actuator.

(svg_diagram) Cascaded servo control structure:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 270" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>Cascaded Servo Control Structure (svg_diagram)</title>
<text x="490" y="18" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Cascaded Servo Control Structure (svg_diagram)</text>

<text x="8" y="116" fill="currentColor">θ_ref</text>

<line x1="42" y1="120" x2="66" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<circle cx="45" cy="120" r="2.5" fill="currentColor" />

<path d="M45 120 L45 54 L270 54" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<circle cx="80" cy="120" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="62" y="108" fill="currentColor">+</text>
<text x="86" y="154" fill="currentColor">−</text>
<line x1="94" y1="120" x2="120" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="120" y="95" width="90" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="165" y="116" text-anchor="middle" fill="currentColor">Position P</text>
<text x="165" y="134" text-anchor="middle" fill="currentColor">Kpp</text>
<line x1="210" y1="120" x2="236" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="250" cy="120" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="264" y1="120" x2="285" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="285" y="95" width="100" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="335" y="116" text-anchor="middle" fill="currentColor">Velocity PI</text>
<text x="335" y="134" text-anchor="middle" fill="currentColor">Kvp, Ti</text>
<line x1="385" y1="120" x2="411" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="425" cy="120" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="439" y1="120" x2="460" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="460" y="95" width="100" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="510" y="116" text-anchor="middle" fill="currentColor">Current PI</text>
<text x="510" y="134" text-anchor="middle" fill="currentColor">Kcp, Kci</text>
<line x1="560" y1="120" x2="595" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="595" y="95" width="110" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="650" y="116" text-anchor="middle" fill="currentColor">Inverter + Motor</text>
<text x="650" y="134" text-anchor="middle" fill="currentColor">torque const. Kt</text>
<line x1="705" y1="120" x2="740" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="740" y="95" width="90" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="785" y="116" text-anchor="middle" fill="currentColor">Mech. Load</text>
<text x="785" y="134" text-anchor="middle" fill="currentColor">J, B, k</text>
<line x1="830" y1="120" x2="900" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="906" y="124" fill="currentColor">θ</text>
<rect x="270" y="36" width="200" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="370" y="59" text-anchor="middle" fill="currentColor">Feedforward (vel, acc, friction)</text>
<path d="M290 72 L290 90 L250 90 L250 106" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="170" y="84" fill="currentColor">velocity FF</text>
<path d="M450 72 L450 90 L425 90 L425 106" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="458" y="88" fill="currentColor">torque FF</text>
<rect x="540" y="210" width="170" height="44" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="625" y="229" text-anchor="middle" fill="currentColor">Feedback</text>
<text x="625" y="245" text-anchor="middle" fill="currentColor">encoder + current sensors</text>
<circle cx="860" cy="120" r="2.5" fill="currentColor" />
<path d="M860 120 L860 232 L710 232" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M540 232 L80 232 L80 134" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="250" cy="232" r="2.5" fill="currentColor" />
<path d="M250 232 L250 134" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="425" cy="232" r="2.5" fill="currentColor" />
<path d="M425 232 L425 134" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="90" y="222" fill="currentColor">θ_fb</text>
<text x="258" y="222" fill="currentColor">ω_fb</text>
<text x="433" y="222" fill="currentColor">i_fb</text>
</svg>

**Loop roles**

| Loop | Controls | Typical Controller | Typical Update Rate | Typical Bandwidth |
| --- | --- | --- | --- | --- |
| Current (torque) | Motor current / torque | PI (often dq-axis field-oriented control) | 8 to 32 kHz | 500 Hz to several kHz |
| Velocity | Motor/load speed | PI (sometimes with filters/observer) | 2 to 16 kHz | 50 to 500 Hz |
| Position | Shaft/load position | P (sometimes PI/PID) | 1 to 8 kHz in the drive; 0.25 to 4 ms if closed in the PLC/controller | 10 to 100 Hz |

> **Note:** The ranges above are typical industry values. Actual rates and achievable bandwidths depend on the drive hardware, firmware, motor, feedback device, and mechanics.

**Where the position loop lives**

The position loop can be closed in different places. This is a major architectural decision because it determines which parameters you tune and where.

- **Drive-closed position loop**: The PLC sends target positions (for example, CiA 402 Profile Position or Cyclic Synchronous Position with drive-side interpolation). The drive runs all three loops.
- **Controller-closed position loop**: The PLC or motion controller closes the position loop and sends velocity or torque commands (Cyclic Synchronous Velocity or Cyclic Synchronous Torque modes, or an analog ±10 V command). The drive runs only the velocity and current loops. The controller's position gain and its communication latency become part of the stability picture.

---

### Mechanical Fundamentals Affecting Tuning

#### Rigid-Body Plant

For a rigidly coupled load, motor torque produces acceleration according to:

$$T_m = J_{tot}\,\dot{\omega} + B\,\omega + T_c\,\mathrm{sgn}(\omega) + T_{ext}$$

where:

- $T_m$ is motor electromagnetic torque (N·m)
- $J_{tot} = J_m + J_L$ is total inertia reflected to the motor shaft (kg·m²)
- $B$ is viscous friction (N·m·s/rad)
- $T_c$ is Coulomb friction (N·m)
- $T_{ext}$ is external or gravity load torque

Electromagnetic torque is approximately proportional to the torque-producing current:

$$T_m = K_t \, i_q$$

The ideal velocity-loop plant is therefore an integrator, with transfer function from current to velocity:

$$\frac{\omega(s)}{i_q(s)} \approx \frac{K_t}{J_{tot}\,s + B}$$

#### Inertia Ratio

The inertia ratio is the load inertia reflected to the motor shaft divided by the motor rotor inertia:

$$R_J = \frac{J_L}{J_m}$$

A transmission with ratio $N$ (motor turns per load turn) reflects load inertia as $J_{L,refl} = J_{L,load}/N^2$.

| Inertia Ratio | Typical Implication (guideline, application-dependent) |
| --- | --- |
| 1:1 to 3:1 | Easy to tune; high bandwidth; best for high-dynamic applications |
| 3:1 to 10:1 | Common; usually tunable with care and filtering |
| 10:1 to 30:1 | Reduced bandwidth, more sensitivity to resonance and load changes |
| Above 30:1 | Difficult; often requires gearing, load-side feedback, or observer-based control |

Because the velocity-loop crossover scales roughly as $K_t K_{vp}/J_{tot}$, any change in $J_{tot}$ (a payload change or a transfer arm extending) changes loop bandwidth and stability margin directly.

#### Two-Mass Compliance and Resonance

Real couplings, belts, shafts, and ball screws have finite stiffness $k_s$. A two-mass model (motor inertia $J_m$ connected through a spring to load inertia $J_L$) introduces an anti-resonance and a resonance:

$$\omega_{ar} = \sqrt{\frac{k_s}{J_L}}, \qquad \omega_r = \sqrt{\frac{k_s\,(J_m + J_L)}{J_m J_L}} = \omega_{ar}\sqrt{1 + \frac{J_L}{J_m}}$$

The velocity-loop bandwidth must generally remain well below $\omega_{ar}$, or the resonance must be attenuated with a notch or low-pass filter. Otherwise the loop oscillates at or near $\omega_r$.

**Example**

For $J_m = 1\times10^{-4}$ kg·m², $J_L = 4\times10^{-4}$ kg·m², and $k_s = 400$ N·m/rad:

$$\omega_{ar} = \sqrt{\frac{400}{4\times10^{-4}}} = 1000\ \text{rad/s} \approx 159\ \text{Hz}$$



$$\omega_r = 1000\sqrt{1 + 4} \approx 2236\ \text{rad/s} \approx 356\ \text{Hz}$$

A velocity loop with a 200 Hz target bandwidth would sit above the anti-resonance and excite the 356 Hz resonance. Limiting bandwidth to roughly 60 to 80 Hz, or applying a notch near 356 Hz, would be reasonable steps.

#### Friction, Backlash, and Gravity

- **Friction (Coulomb and stiction)** causes stick-slip, hunting at standstill, and velocity reversal errors. The integral term and friction feedforward compensate for it.
- **Backlash** introduces dead-zone nonlinearity that can create limit cycles when integral action is strong. Lower gains, load-side feedback, or anti-backlash preload help.
- **Gravity (vertical axes)** adds a constant torque that must be supported at standstill. Brake sequencing and torque offset or feedforward prevent drop on enable.

---

### Control Loops and Their Parameters

#### Current (Torque) Loop

The current loop regulates the motor's phase currents (usually after dq transformation in a permanent-magnet synchronous motor). It is nearly always pre-configured by the drive manufacturer using the motor's electrical parameters (via an electronic data plate or motor database), so manual changes are rarely needed.

For an R-L electrical model, a PI controller with pole-zero cancellation gives:

$$K_{cp} = L\,\omega_{cc}, \qquad K_{ci} = R\,\omega_{cc}, \qquad T_{i,c} = \frac{K_{cp}}{K_{ci}} = \frac{L}{R}$$

where $\omega_{cc}$ is the desired current-loop bandwidth in rad/s and $L, R$ are the dq-axis inductance and phase resistance (use $L_d$ and $L_q$ for the respective axes).

A common guideline sets the current-loop bandwidth to roughly one-tenth of the PWM switching frequency, further limited by sampling and computation delay.

**Key Points**

- Do not retune the current loop unless the manufacturer instructs you to (non-standard motor, long cable, sine filter, or custom motor).
- A sine filter or very long motor cable changes the effective inductance and can destabilize the current loop.
- An incorrect commutation (phase) offset or encoder alignment reduces torque per amp and causes unstable behavior regardless of velocity or position tuning.

#### Velocity Loop

The velocity controller is usually a PI controller:

$$C_v(s) = K_{vp}\left(1 + \frac{1}{T_i\,s}\right)$$

With the closed current loop approximated as unity gain, the open-loop transfer function is:

$$L_v(s) = K_{vp}\left(1 + \frac{1}{T_i s}\right)\frac{K_t}{J_{tot}\,s}$$

Away from the integrator zero, the crossover frequency is approximately:

$$\omega_{cv} \approx \frac{K_{vp}\,K_t}{J_{tot}}$$

Solving for the proportional gain required for a desired velocity bandwidth:

$$K_{vp} = \frac{J_{tot}\,\omega_{cv}}{K_t}$$

The integral time constant is commonly placed a factor of about 3 to 5 below crossover for adequate phase margin:

$$T_i \approx \frac{4}{\omega_{cv}} \quad\Rightarrow\quad K_{vi} = \frac{K_{vp}}{T_i}$$

With the integrator zero at $\omega_{cv}/4$, the PI contributes about $-14^\circ$ of phase at crossover. The ideal integrator plant contributes $-90^\circ$, so the idealized phase margin is about $76^\circ$ before delays and filters are accounted for. Current-loop lag, filters, feedback quantization, and transport delay reduce this in practice.

**Effects of parameter changes**

| Parameter | Increase Too Much | Decrease Too Much |
| --- | --- | --- |
| $K_{vp}$ | High-frequency noise, audible whine, resonance excitation, instability | Sluggish response, poor stiffness, large speed droop under load |
| $T_i$ (longer integral time, less integral action) | Slow recovery from disturbances, steady-state error persists | Overshoot, low-frequency oscillation, integrator windup |
| Velocity filter time constant | Added phase lag, reduced stability margin | More noise passes through, torque ripple |

**Units caution:** Drives express velocity gain as bandwidth in Hz, rad/s, 1/s, a percentage of rated torque per rpm, or an abstract integer. Some drives normalize gain by the identified total inertia, so a "Hz" setting stays meaningful when the inertia estimate is correct and becomes wrong when it is not.

#### Position Loop

The position controller is usually proportional only:

$$\omega_{cmd} = K_{pp}\,(\theta_{ref} - \theta_{fb})$$

$K_{pp}$ has units of 1/s (velocity command per unit position error). If the closed velocity loop is approximated as a first-order lag with bandwidth $\omega_v$, the closed position loop becomes a second-order system:

$$\frac{\theta}{\theta_{ref}} = \frac{K_{pp}\,\omega_v}{s^2 + \omega_v\,s + K_{pp}\,\omega_v}$$

with natural frequency and damping ratio:

$$\omega_n = \sqrt{K_{pp}\,\omega_v}, \qquad \zeta = \frac{1}{2}\sqrt{\frac{\omega_v}{K_{pp}}}$$

Setting $\zeta = 1$ (critical damping) gives $K_{pp} = \omega_v/4$. Setting $\zeta = 0.707$ gives $K_{pp} = \omega_v/2$. Because a real velocity loop has additional lag beyond first order, the practical guideline is:

$$K_{pp} \lesssim \frac{\omega_v}{4} \text{ to } \frac{\omega_v}{5}$$

The steady-state following error during constant-velocity motion without feedforward is:

$$e_{ss} = \frac{v}{K_{pp}}$$

**Example**

At $v = 100$ mm/s with $K_{pp} = 50\ \text{s}^{-1}$, the following error is $e_{ss} = 100/50 = 2$ mm. Raising $K_{pp}$ reduces following error but reduces damping, so feedforward is the preferred method for reducing following error.

#### Feedforward

Feedforward injects the expected control effort derived from the commanded trajectory, so the feedback loops only need to correct the residual error.

**Velocity feedforward** adds the trajectory velocity to the position-loop output:

$$\omega_{cmd} = K_{vff}\,\dot{\theta}_{ref} + K_{pp}\,(\theta_{ref} - \theta_{fb})$$

With $K_{vff} \approx 100\%$ the constant-velocity following error is largely eliminated.

**Acceleration (torque) feedforward** adds the torque needed to accelerate the inertia:

$$T_{ff} = J_{tot}\,\dot{\omega}_{ref} + B\,\omega_{ref} + T_c\,\mathrm{sgn}(\omega_{ref}) + T_g$$

where $T_g$ is the gravity compensation torque. In current terms, the acceleration feedforward gain is $K_{aff} = J_{tot}/K_t$.

**Key Points**

- Feedforward accuracy depends on knowing $J_{tot}$ and friction. If $J_{tot}$ is overestimated, the axis overshoots on acceleration.
- Feedforward does not affect loop stability (it acts outside the feedback loop), but it can excite resonances and cause overshoot if overdriven.
- Cap feedforward at 100% of the physically derived value, then reduce slightly if overshoot appears at the end of moves.
- Trajectory smoothness matters. Step-like or jerky references produce large acceleration feedforward spikes. Use S-curve (jerk-limited) profiles when possible.

#### Filters

Filters shape the loop in the frequency domain to attenuate resonance and noise.

**Low-pass filter (first order):**

$$F_{lp}(s) = \frac{1}{\tau\,s + 1}, \qquad f_c = \frac{1}{2\pi\tau}$$

**Notch filter (second order):**

$$N(s) = \frac{s^2 + 2\zeta_z\,\omega_n\,s + \omega_n^2}{s^2 + 2\zeta_p\,\omega_n\,s + \omega_n^2}$$

The notch center is $\omega_n$, the width is controlled mainly by $\zeta_p$, and the depth by the ratio $\zeta_z/\zeta_p$. A very deep, wide notch adds significant phase lag below the notch frequency.

| Filter | Used For | Cost |
| --- | --- | --- |
| Torque-command low-pass | Attenuating high-frequency noise, audible whine | Phase lag at crossover |
| Notch (fixed) | Known mechanical resonance | Phase lag below notch center |
| Adaptive notch | Resonance that moves with load/position | Convergence time, possible mis-tracking |
| Velocity-feedback filter | Noisy or quantized velocity estimate | Lag in the feedback path |
| Position/reference filter | Smoothing the command, reducing overshoot | Adds latency to the command |

#### Velocity Estimation and Feedback Quantization

Most drives derive velocity by differencing encoder position. The velocity quantization step is:

$$\Delta\omega = \frac{2\pi}{N_{cnt}\,T_s}$$

where $N_{cnt}$ is the number of counts per revolution and $T_s$ is the velocity-loop sample time.

**Example**

For a 20-bit encoder ($N_{cnt} = 1{,}048{,}576$) and $T_s = 125\ \mu s$:

$$\Delta\omega = \frac{6.283}{1{,}048{,}576 \times 125\times10^{-6}} \approx 0.048\ \text{rad/s} \approx 0.46\ \text{rpm}$$

For a 2500 ppr incremental encoder (10,000 counts/rev after 4x quadrature) at the same sample time:

$$\Delta\omega = \frac{6.283}{10{,}000 \times 125\times10^{-6}} \approx 5.0\ \text{rad/s} \approx 48\ \text{rpm}$$

This large quantization step forces heavier filtering or an observer, which limits the achievable velocity bandwidth. Feedback resolution is therefore a first-order limit on tuning performance.

---

### Pre-Tuning Checklist

Complete these checks before touching any gain.

1. **Safety**
   - Confirm E-stop, STO (Safe Torque Off), hardware travel limits, and guarding are functional.
   - Set conservative torque, speed, and travel limits for tuning.
   - Make sure personnel are clear of the machine.
2. **Motor and drive data**
   - Enter or auto-load motor parameters (rated current, torque constant, pole pairs, $R$, $L$, rotor inertia).
   - Confirm that drive current rating, bus voltage, and motor rating are compatible.
3. **Feedback**
   - Verify encoder type, resolution, protocol, and direction.
   - Confirm commutation alignment (phase offset or "motor phasing" routine).
   - Verify the encoder reads correctly when the shaft is turned by hand (or by jog).
4. **Mechanics**
   - Check coupling tightness, belt tension, and mechanical backlash.
   - For vertical axes, verify brake function and release timing.
   - Record the load inertia (calculation, CAD, or identification).
5. **Units and scaling**
   - Configure position units, gear ratios, feed constants, and direction of positive motion consistently between drive and PLC.
6. **Limits and protections**
   - Set following error window, overspeed limit, current limit, and overload protection to realistic values.
7. **Baseline**
   - Save the drive's existing parameters so you can roll back.

---

### Tuning Workflow

```mermaid
flowchart TD
    A["Verify wiring, motor data, feedback, safety"] --> B["Set units, scaling, limits"]
    B --> C["Commutation / phase check"]
    C --> D["Current loop from motor data"]
    D --> E["Inertia estimation"]
    E --> F["Auto-tune initial gains"]
    F --> G["Frequency response / resonance check"]
    G --> H{"Resonance present?"}
    H -- Yes --> I["Apply notch / low-pass filter"]
    I --> G
    H -- No --> J["Tune velocity loop"]
    J --> K["Tune position loop"]
    K --> L["Add feedforward"]
    L --> M["Validate with real motion profile"]
    M --> N{"Meets spec?"}
    N -- No --> J
    N -- Yes --> O["Margin test and parameter backup"]
```

---

### Auto-Tuning vs Manual Tuning

| Approach | How It Works | Strengths | Limitations |
| --- | --- | --- | --- |
| Inertia identification | The drive applies a torque profile and estimates $J_{tot}$ from acceleration | Fast; provides the basis for gain scaling | Needs free travel; accuracy affected by friction and compliance |
| One-button / stiffness-level tuning | Drive picks gains from a rigidity or response setting using the identified inertia | Simple; safe starting point | Conservative; may not handle resonance or special mechanics |
| Offline (motion-based) auto-tune | The drive runs test moves (steps, sweeps) and computes gains/filters | Handles notch detection and margin optimization | Requires safe travel; results vary with load |
| Online/adaptive tuning | Gains/filters adapt during normal operation | Handles changing inertia | Can drift or hunt; harder to validate and certify |
| Frequency-response tuning | Injects a sine or noise signal and measures Bode plots | Objective; reveals margins and resonances | Needs a drive or tool with FFT/Bode capability |
| Manual tuning | Engineer iterates gains while watching response | Full control; handles unusual mechanics | Time-consuming; needs experience |

> **Note:** Vendor tools and names differ, and their features change with firmware and software versions (for example, one-button tuning, advanced autotuning, real-time auto-gain tuning, motion analyzers, and scope/trace tools). Consult the documentation for your specific drive and software version.

Auto-tuning cannot replace validation. Always check that the tuned result works across the full range of loads, speeds, temperatures, and motion profiles.

---

### Manual Tuning Procedure

The following procedure is a generic, vendor-neutral process. Exact parameter names vary.

#### Step 1: Prepare a Measurement Setup

Use the drive's built-in oscilloscope or trace function, or an external scope, to record at minimum:

- Position command and actual position
- Following error
- Velocity command and actual velocity
- Torque (current) command

Drive-side traces sample at the control-loop rate. PLC scan-based logging (typically 1 to 10 ms) is too slow to see loop-level behavior and must not be the primary tuning tool.

#### Step 2: Set Initial Conservative Gains

- Set velocity $K_{vp}$ low (for example from inertia identification, or about 20 to 30% of the auto-tuned value).
- Set the velocity integral action weak (long $T_i$) or disabled.
- Set position $K_{pp}$ low.
- Disable feedforward.
- Apply filters only if resonance is evident.

#### Step 3: Tune the Velocity Loop

1. Command a small velocity square wave (for example 10% of rated speed, 1 to 2 Hz) with the position loop open or disabled (velocity mode).
2. Increase $K_{vp}$ in steps until the velocity step response is fast with only slight overshoot.
3. Stop increasing when any of the following appear: high-frequency buzz, ringing after a step, or audible noise. Back off to about 50 to 70% of that value for margin.
4. Enable or shorten the integral time ($T_i$) until steady-state velocity error is eliminated without causing overshoot.
5. If resonance limits $K_{vp}$, identify the frequency (from audible tone, FFT of torque command, or Bode plot) and apply a notch. Then try raising $K_{vp}$ again.

#### Step 4: Tune the Position Loop

1. Command a small point-to-point move with a moderate profile.
2. Increase $K_{pp}$ until position response is fast without overshoot.
3. Confirm the guideline $K_{pp} \lesssim \omega_v/4$.
4. Check settling at the target and verify there is no hunting.

#### Step 5: Add Feedforward

1. Increase velocity feedforward toward 100% while observing following error during constant-velocity segments.
2. Add acceleration (torque) feedforward using the identified inertia. Adjust until following error during acceleration and deceleration is minimized without end-of-move overshoot.
3. Add friction compensation if low-speed or reversal errors persist.

#### Step 6: Validate Under Real Conditions

- Run the actual machine motion profile at full speed and acceleration.
- Test worst-case load (maximum payload, extreme reach), cold and warm conditions, and all operating speeds.
- Test with disturbances (tool engagement, product loading) if possible.
- Perform a margin test: raise $K_{vp}$ and $K_{pp}$ by about 20 to 30% and confirm the system does not become unstable. If it does, the original gains are too close to the stability limit.

#### Step 7: Document and Back Up

- Record final gains, filter settings, limits, and the date.
- Save the drive parameter file and store it with the PLC project.
- Document the load conditions under which tuning was performed.

---

### Worked Example

**Given**

| Quantity | Value |
| --- | --- |
| Motor rotor inertia $J_m$ | $0.8\times10^{-4}$ kg·m² |
| Reflected load inertia $J_L$ | $2.4\times10^{-4}$ kg·m² |
| Torque constant $K_t$ | 0.45 N·m/A |
| Phase resistance $R$ | 1.2 Ω |
| Phase inductance $L$ | 2.5 mH |
| PWM switching frequency | 16 kHz |
| Encoder | 20-bit (1,048,576 counts/rev) |
| Target velocity bandwidth | 200 Hz |

**Step 1: Inertia ratio**

$$J_{tot} = 0.8\times10^{-4} + 2.4\times10^{-4} = 3.2\times10^{-4}\ \text{kg·m}^2, \qquad R_J = \frac{2.4}{0.8} = 3:1$$

**Step 2: Current loop (about $f_{sw}/10$ = 1.6 kHz; choose 1.5 kHz)**

$$\omega_{cc} = 2\pi \times 1500 \approx 9425\ \text{rad/s}$$



$$K_{cp} = L\,\omega_{cc} = 2.5\times10^{-3} \times 9425 \approx 23.6\ \text{V/A}$$



$$K_{ci} = R\,\omega_{cc} = 1.2 \times 9425 \approx 11{,}310\ \text{V/(A·s)}, \qquad T_{i,c} = \frac{L}{R} \approx 2.08\ \text{ms}$$

**Step 3: Velocity loop (200 Hz)**

$$\omega_{cv} = 2\pi \times 200 \approx 1257\ \text{rad/s}$$



$$K_{vp} = \frac{J_{tot}\,\omega_{cv}}{K_t} = \frac{3.2\times10^{-4} \times 1257}{0.45} \approx 0.894\ \text{A/(rad/s)}$$



$$T_i = \frac{4}{\omega_{cv}} = \frac{4}{1257} \approx 3.18\ \text{ms}, \qquad K_{vi} = \frac{K_{vp}}{T_i} \approx 281\ \text{A/rad}$$

**Step 4: Position loop**

$$K_{pp} = \frac{\omega_{cv}}{5} \approx 251\ \text{s}^{-1}$$

**Step 5: Following error without feedforward at 3000 rpm ($\omega = 314.2$ rad/s)**

$$e_{ss} = \frac{314.2}{251} \approx 1.25\ \text{rad} \approx 0.199\ \text{rev} \approx 208{,}600\ \text{counts}$$

This is a large error, which is why velocity feedforward (near 100%) is standard for profile-following axes.

**Step 6: Acceleration feedforward**

$$K_{aff} = \frac{J_{tot}}{K_t} = \frac{3.2\times10^{-4}}{0.45} \approx 7.1\times10^{-4}\ \text{A per rad/s}^2$$

At a commanded acceleration of 5000 rad/s², the feedforward current is about 3.6 A.

**Conclusion of the example:** These values are theoretical starting points under idealized assumptions (rigid coupling, no delay, accurate parameters). Real tuning must account for filter lag, sampling delay, resonance, and friction, and typically ends with somewhat lower gains than the idealized calculation.

---

### Frequency-Domain Tuning

Frequency-response measurement is the most objective way to tune and verify a servo.

**Procedure**

1. Inject a sine sweep or pseudo-random binary sequence (PRBS) into the torque (current) command or velocity command, with amplitude small enough to remain in the linear region and avoid saturation.
2. Record the response and compute the frequency response function (magnitude and phase).
3. Evaluate:
   - **Plant response** (torque to velocity): the slope, the anti-resonance and resonance peaks, and a measure of the effective inertia.
   - **Open-loop response**: gain crossover frequency, phase margin, and gain margin.
   - **Closed-loop response**: $-3$ dB bandwidth and peaking.

**Target margins (common guidance, application-dependent)**

| Metric | Typical Target |
| --- | --- |
| Phase margin | 45° to 60° (more for varying loads) |
| Gain margin | 6 dB or more (often 10 dB for robustness) |
| Closed-loop peaking | Under about 3 dB |

The low-frequency asymptote of the plant magnitude gives an estimate of the inertia:

$$\left|\frac{\omega}{T}(j\omega)\right| \approx \frac{1}{J_{tot}\,\omega} \quad \text{(for } \omega \text{ well below resonances and above friction effects)}$$

A flat plant magnitude at very low frequency indicates viscous friction dominating. A sharp peak/notch pair indicates a mechanical resonance and anti-resonance whose frequency you can read directly for notch placement.

---

### Performance Metrics and Targets

| Metric | Definition | Typical Use |
| --- | --- | --- |
| Rise time | Time from 10% to 90% of a step | Responsiveness |
| Overshoot | Peak above final value as % of step | Stability/damping quality |
| Settling time | Time to stay within a band (for example ±2% or an in-position window) | Cycle time |
| Following (tracking) error | Commanded minus actual position during motion | Contouring accuracy |
| In-position window / time | Allowed error band and required stable duration | Handshake to PLC (InPosition/InTarget) |
| Bandwidth | Frequency at which closed-loop gain falls by 3 dB | Disturbance rejection |
| Dynamic stiffness | Position deflection per unit disturbance torque vs frequency | Machining, load-engagement applications |
| Torque ripple / noise | Variation or noise in torque command at steady speed | Smoothness, heating, audible noise |

---

### Application-Specific Considerations

**Vertical axes**

- Apply a torque offset or gravity feedforward so that enable does not cause the load to sag.
- Sequence brake release after torque is established, and engage the brake before torque removal (follow the drive manufacturer's timing recommendations).
- Be cautious with integral action at standstill to avoid windup against the brake.

**Belt and long-shaft drives**

- Compliance lowers the resonance frequency. Use lower bandwidth, notch filters, or load-side (dual-loop) feedback.
- Belt resonance can shift with tension and carriage position.

**Ball screw axes**

- Resonance varies with carriage position and with axial stiffness. Verify tuning at the extremes of the stroke.

**High inertia ratio**

- Expect reduced bandwidth. Consider a gearbox (reducing reflected inertia by $N^2$), a larger-inertia motor, or observer-based control (disturbance or load observers).

**Backlash gearboxes**

- Reduce $K_{pp}$ and integral action, or use dual-loop control and anti-backlash (torque-biased) schemes for gantry or master-slave configurations.

**Low-speed smoothness**

- Ensure high encoder resolution, adequate velocity filtering, and friction feedforward. Cogging-torque or ripple compensation may be available on some drives.

**Synchronized multi-axis (gantry, cam, coordinated motion)**

- Axes that must follow the same profile need matched tuning (equal bandwidth and feedforward timing), because mismatched dynamics create tracking differences that appear as racking or contour error.

---

### Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| High-pitched whine at standstill or low speed | $K_{vp}$ too high, resonance, noisy feedback | Lower $K_{vp}$, add notch/low-pass, increase velocity filter |
| Low-frequency oscillation or hunting | Integral too strong, backlash, position gain too high | Lengthen $T_i$, reduce $K_{pp}$, check mechanics |
| Overshoot on moves | $K_{pp}$ too high relative to velocity loop, excessive feedforward, windup | Reduce $K_{pp}$, reduce acceleration feedforward, add anti-windup, use smoother profile |
| Large following error during motion | Low $K_{pp}$, no feedforward, torque/current limit reached | Add velocity/acceleration feedforward, check limits, verify torque capability |
| Position error fault on start | Incorrect scaling, direction, limit, or enable timing | Verify units, direction, and following error window |
| Motor runs away at enable | Wrong encoder direction or commutation offset | Correct feedback polarity and phasing |
| Axis "kicks" or drops on enable (vertical) | No gravity compensation, brake timing | Add torque offset, fix brake sequence |
| Good tuning cold, unstable warm | Friction or inertia change, parameter drift | Retune at operating temperature, increase margins |
| Settling slow with small residual error | Static friction, weak integral | Increase integral action, add friction compensation, tighten in-position logic |
| Resonance returns at some positions | Position-dependent compliance | Use adaptive notch or reduce bandwidth |
| Torque command noisy at constant speed | Encoder quantization, electrical noise, grounding | Increase filtering, improve shielding/grounding, check feedback cable |

---

### PLC Integration

#### Division of Responsibility

The drive executes the fast loops. The PLC or motion controller typically provides the following:

- Trajectory generation and coordination
- Mode selection and enable/fault handling
- Parameter download and monitoring
- Diagnostics (following error, torque, temperature, status words)

#### Commonly Used Interface Objects (CiA 402 / CANopen over EtherCAT)

Drives that implement the CiA 402 drive profile (common on EtherCAT and CANopen) expose standardized objects. Support for specific objects and sub-indexes varies by vendor, so verify against the drive's object dictionary.

| Object | Purpose |
| --- | --- |
| 0x6040 / 0x6041 | Controlword / Statusword |
| 0x6060 / 0x6061 | Modes of operation / display |
| 0x607A | Target position |
| 0x60FF | Target velocity |
| 0x6071 | Target torque |
| 0x6064 | Position actual value |
| 0x606C | Velocity actual value |
| 0x6077 | Torque actual value |
| 0x60F4 | Following error actual value |
| 0x6065 / 0x6066 | Following error window / timeout |
| 0x60B1 / 0x60B2 | Velocity offset / Torque offset (commonly used as feedforward inputs) |
| 0x60F6 / 0x60F9 / 0x60FB | Torque / Velocity / Position control parameter sets (implementation varies; many vendors use manufacturer-specific objects instead) |

> **Note:** Many drives place the actual gain parameters in manufacturer-specific object ranges (0x2000 and above), and these differ by vendor and drive family.

#### Cyclic Synchronous Modes

| Mode | Command from PLC | Position Loop Closed In |
| --- | --- | --- |
| Cyclic Synchronous Position (CSP) | Target position each cycle | Drive (often with its own interpolation) |
| Cyclic Synchronous Velocity (CSV) | Target velocity each cycle | PLC/motion controller |
| Cyclic Synchronous Torque (CST) | Target torque each cycle | PLC/motion controller |

In CSP mode, the PLC cycle time and its jitter affect smoothness. Coarse update intervals (for example 4 ms) without drive-side interpolation can create stair-stepped velocity and audible noise, even when the loops themselves are well tuned. Synchronizing the PLC cycle with the fieldbus distributed clock reduces this effect.

#### Example: PLC Step-Response Test Routine (Structured Text)

This routine commands alternating step moves using PLCopen blocks and records peak following error and settling behavior. It is a coarse, PLC-scan-based check, not a substitute for the drive's high-rate trace. Function block names, `AXIS_REF` handling, and units depend on the PLC platform.

```st
PROGRAM Servo_StepTest
VAR_INPUT
    bStart        : BOOL;                 // Start test (edge-triggered)
END_VAR
VAR_OUTPUT
    dPeakFE_Fwd   : DINT;                 // Peak following error, forward move (counts)
    dPeakFE_Rev   : DINT;                 // Peak following error, reverse move (counts)
    tSettle_Fwd   : TIME;                 // Time from motion Done until error stays in window
    tSettle_Rev   : TIME;
    bBusy, bDone  : BOOL;
END_VAR
VAR
    Axis1         : AXIS_REF;
    fbPower       : MC_Power;
    fbMove        : MC_MoveRelative;
    rtStart       : R_TRIG;
    tonInWin      : TON;
    tonSettleTime : TON;
    nState        : INT := 0;
    bExec         : BOOL;
    rDistance     : LREAL := 90.0;        // user units (for example degrees)
    rVel          : LREAL := 360.0;       // user units/s
    rAcc          : LREAL := 3600.0;      // user units/s^2
    rJerk         : LREAL := 36000.0;     // user units/s^3 (platform dependent)
    dFollowErr    : DINT;                 // Mapped from drive (for example object 0x60F4), counts
    dInPosWindow  : DINT := 200;          // counts
    bInWindow     : BOOL;
END_VAR

rtStart(CLK := bStart);

fbPower(Axis := Axis1, Enable := (nState >= 10), Enable_Positive := TRUE, Enable_Negative := TRUE);

bInWindow := ABS(dFollowErr) <= dInPosWindow;

CASE nState OF
    0:  // Idle
        bBusy := FALSE;
        IF rtStart.Q THEN
            dPeakFE_Fwd := 0; dPeakFE_Rev := 0;
            bDone := FALSE; bBusy := TRUE;
            nState := 10;
        END_IF

    10: // Wait for power
        IF fbPower.Status THEN
            rDistance := ABS(rDistance);
            bExec := TRUE;
            nState := 20;
        END_IF

    20: // Forward move
        IF ABS(dFollowErr) > dPeakFE_Fwd THEN dPeakFE_Fwd := ABS(dFollowErr); END_IF
        IF fbMove.Done THEN
            bExec := FALSE;
            nState := 30;
        END_IF

    30: // Measure settling after forward move
        tonInWin(IN := bInWindow, PT := T#50ms);
        tonSettleTime(IN := TRUE, PT := T#5s);
        IF tonInWin.Q THEN
            tSettle_Fwd := tonSettleTime.ET;
            tonSettleTime(IN := FALSE); tonInWin(IN := FALSE);
            rDistance := -ABS(rDistance);
            bExec := TRUE;
            nState := 40;
        ELSIF tonSettleTime.Q THEN       // Timeout: never settled
            tSettle_Fwd := T#5s;
            tonSettleTime(IN := FALSE); tonInWin(IN := FALSE);
            rDistance := -ABS(rDistance);
            bExec := TRUE;
            nState := 40;
        END_IF

    40: // Reverse move
        IF ABS(dFollowErr) > dPeakFE_Rev THEN dPeakFE_Rev := ABS(dFollowErr); END_IF
        IF fbMove.Done THEN
            bExec := FALSE;
            nState := 50;
        END_IF

    50: // Measure settling after reverse move
        tonInWin(IN := bInWindow, PT := T#50ms);
        tonSettleTime(IN := TRUE, PT := T#5s);
        IF tonInWin.Q OR tonSettleTime.Q THEN
            tSettle_Rev := tonSettleTime.ET;
            tonSettleTime(IN := FALSE); tonInWin(IN := FALSE);
            bDone := TRUE; bBusy := FALSE;
            nState := 0;
        END_IF
END_CASE

fbMove(Axis := Axis1, Execute := bExec, Distance := rDistance,
       Velocity := rVel, Acceleration := rAcc, Deceleration := rAcc, Jerk := rJerk);
```

**Output**

Illustrative results (values depend entirely on the machine and are shown only to demonstrate interpretation):

| Result | Value | Interpretation |
| --- | --- | --- |
| `dPeakFE_Fwd` | 1,850 counts | Peak error during acceleration and deceleration |
| `dPeakFE_Rev` | 1,910 counts | Similar to forward, so the response is symmetric |
| `tSettle_Fwd` | 38 ms | Time after profile end to enter and hold the in-position window |
| `tSettle_Rev` | 41 ms | Similar settling in both directions |

A large asymmetry between forward and reverse values suggests friction, gravity, or backlash effects. A very long settling time with small error suggests weak integral action or stiction.

> **Note:** PLC-scan-based sampling (1 to 10 ms) can miss short peaks and cannot resolve loop dynamics. Treat these numbers as coarse indicators and use the drive's trace for tuning decisions. Behavior may vary with platform, firmware, and PDO mapping latency.

#### Drive Replacement and Parameter Management

- Store tuned drive parameter sets in the PLC project, a version-controlled repository, or on the drive's removable memory.
- Where the platform supports automatic parameter restore on device replacement, verify that it includes tuning and filter parameters, not just communication settings.
- After replacing a drive or motor, or after any mechanical change (gearbox, coupling, payload), re-verify inertia and tuning.

---

### Advanced Techniques

- **Disturbance observer / load observer**: Estimates unmeasured load torque or inertia changes and compensates in real time, improving disturbance rejection and robustness to inertia variation.
- **Model-based vibration suppression**: Uses a model of the two-mass system to shape commands (input shaping, notch on the reference) and reduce residual vibration without lowering loop gains.
- **Dual-loop (load-side) feedback**: Closes the position loop on a load-side encoder (for example a linear scale) while the velocity loop uses the motor encoder, correcting for backlash and compliance. It is more complex and has additional stability considerations.
- **Gain scheduling**: Changes gains with operating point (position, speed, payload) to maintain consistent performance across varying inertia or stiffness.
- **Cross-coupling control**: In multi-axis contouring, couples axes' errors to reduce contour error rather than per-axis error alone.
- **Torque ripple and cogging compensation**: Applies position-dependent torque corrections to improve low-speed smoothness.
- **Jerk-limited and shaped trajectories**: Reduces excitation of resonances at the source, often more effective than adding more filtering.

---

### Best Practices

**Key Points**

- Tune with the load connected and representative of operating conditions. A bare-motor tune does not transfer to the machine.
- Change one parameter at a time and record the effect.
- Use the drive's high-rate trace tool for loop decisions, not PLC scan data.
- Leave stability margin. A loop that is marginally stable at room temperature may oscillate when friction drops as the machine warms.
- Treat resonance by identification and filtering, not by blindly lowering all gains.
- Use feedforward to reduce following error instead of raising loop gains until the system is on the edge of instability.
- Validate with the real motion profile, worst-case inertia, and the extremes of the travel range.
- Keep the tuning procedure, final parameters, and test conditions documented and under version control.
- Re-tune after any change to mechanics, payload, firmware, or motor/drive hardware.

---

### Conclusion

Servo drive tuning is a structured, inside-out process. It begins with correct motor, feedback, and scaling configuration, proceeds through current, velocity, and position loop adjustment, and finishes with feedforward, filtering, and validation. The central relationships are simple. Velocity-loop bandwidth is proportional to $K_{vp}K_t/J_{tot}$, the position loop must stay well below the velocity loop (about $K_{pp} \lesssim \omega_v/4$), and mechanical resonance, feedback resolution, and delay set the practical ceiling on performance. Auto-tuning provides a fast starting point, while frequency-response measurement and application-specific validation provide the confidence required for production. In PLC-based systems, a clear understanding of where each loop is closed (drive versus controller), how cyclic communication interacts with the loops, and how parameters are backed up and restored is essential to keeping tuned axes reliable over the life of the machine.

---

### Related Topics

**Related Topics**

- Motor commutation and field-oriented control (FOC)
- Encoder types, resolution, and feedback interfaces (incremental, absolute, resolver, SinCos)
- Inertia matching and gear ratio selection
- Mechanical resonance analysis and notch filter design
- PLCopen Motion Control function blocks (MC_Power, MC_MoveAbsolute, MC_MoveVelocity, MC_Home)
- CiA 402 drive profile and EtherCAT CoE object mapping
- Cyclic synchronous modes (CSP, CSV, CST) and distributed clocks
- Electronic gearing, camming, and coordinated multi-axis motion
- Trajectory generation and jerk-limited (S-curve) profiles
- Safety functions for drives (STO, SS1, SLS, SBC)
- Servo diagnostics, trace/scope tools, and predictive maintenance
- Disturbance observers and advanced servo control methods