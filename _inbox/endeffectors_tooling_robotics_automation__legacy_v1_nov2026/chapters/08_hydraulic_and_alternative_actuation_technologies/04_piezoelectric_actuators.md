## Piezoelectric actuators


### Overview

A piezoelectric actuator converts an applied electric field into mechanical strain through the **converse piezoelectric effect**. In robotic end-effectors and tooling, these actuators are used where conventional drives (electromagnetic motors, hydraulics, pneumatics) are too large, too slow, too coarse, or too prone to backlash. Typical uses are micro-grippers, fine-positioning stages mounted on a robot flange, ultrasonic tools, non-contact grippers, and precision dispensing heads.

Characteristic strengths:

- **Sub-nanometre resolution** (limited by drive noise rather than by the actuator).
- **Very high force density**, with blocked forces from newtons to tens of kilonewtons.
- **Microsecond-to-millisecond response**, with resonances from kHz to hundreds of kHz.
- **No backlash and no sliding friction** in direct-drive and flexure-guided designs.
- **Zero holding power**: a stack is a capacitor, so it holds position without continuous current, apart from leakage.
- **Compatibility** with vacuum, cleanroom, and strong magnetic fields (non-magnetic designs).

Characteristic limitations:

- **Small strain**: about 0.1–0.15% for ceramic stacks, so stroke is typically tens of micrometres without amplification.
- **Hysteresis and creep** in open-loop operation.
- **High drive voltage** and large reactive currents at high frequency.
- **Brittleness**: ceramics tolerate compression but only very low tension and shear.
- **Temperature limits** imposed by the Curie temperature and self-heating.

### Physical Principles

**Direct and converse effects**

- **Direct effect**: mechanical stress produces electric charge (used in sensors and energy harvesters).
- **Converse effect**: an applied electric field produces strain (used in actuators).

Ferroelectric ceramics such as lead zirconate titanate (PZT) are polycrystalline, with randomly oriented ferroelectric domains. A strong DC field during **poling** aligns the domains and leaves a remanent polarization along the poling axis (axis 3). Axes 1 and 2 are perpendicular to it, and shear planes are indexed 4, 5, 6.

**Constitutive equations (strain-charge form)**

$$S_i = s^E_{ij}\,T_j + d_{ki}\,E_k$$



$$D_m = d_{mj}\,T_j + \varepsilon^T_{mk}\,E_k$$

where $S$ is strain, $T$ is stress (Pa), $E$ is electric field (V/m), $D$ is electric displacement (C/m²), $s^E$ is compliance at constant field (m²/N), $d$ is the piezoelectric charge/strain coefficient (m/V or C/N), and $\varepsilon^T$ is permittivity at constant stress (F/m).

**Principal coefficients**

| Coefficient | Meaning | Mode | Typical use |
| --- | --- | --- | --- |
| $d_{33}$ | Strain along axis 3 per field along axis 3 | Longitudinal | Multilayer stacks |
| $d_{31}$ | Strain along axis 1 per field along axis 3 (negative sign) | Transverse | Benders, tubes, plates |
| $d_{15}$ | Shear strain per field perpendicular to polarization | Shear | Shear stacks, shear gripper jaws |
| $k$ | Electromechanical coupling factor | — | Efficiency and bandwidth of energy conversion |
| $Q_m$ | Mechanical quality factor | — | Resonant (ultrasonic) devices |
| $\tan\delta$ | Dielectric loss tangent | — | Self-heating in dynamic drive |

**Coupling factor**

$$k_{33}^2 = \frac{d_{33}^2}{s^E_{33}\,\varepsilon^T_{33}}$$

It expresses the fraction of electrical energy that can be converted to mechanical energy per cycle (ignoring dissipation).

**Small-signal vs. large-signal behaviour**

Datasheet $d_{ij}$ values are small-signal values. Under high-field actuation the effective (secant) coefficient is typically larger, but it is also nonlinear and hysteretic, and it varies with amplitude, temperature, and prior history. Use manufacturer stroke data for sizing, not small-signal $d$ values alone.

**Multilayer stack (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="currentColor">Multilayer Piezoelectric Stack (svg_diagram)</text>
<rect x="220" y="60" width="160" height="40" fill="#8fb8de" fill-opacity="0.35" stroke="currentColor" />
<rect x="220" y="100" width="160" height="40" fill="#8fb8de" fill-opacity="0.35" stroke="currentColor" />
<rect x="220" y="140" width="160" height="40" fill="#8fb8de" fill-opacity="0.35" stroke="currentColor" />
<rect x="220" y="180" width="160" height="40" fill="#8fb8de" fill-opacity="0.35" stroke="currentColor" />
<rect x="220" y="220" width="160" height="40" fill="#8fb8de" fill-opacity="0.35" stroke="currentColor" />
<line x1="205" y1="60" x2="372" y2="60" stroke="#c0392b" stroke-width="3" />
<line x1="205" y1="140" x2="372" y2="140" stroke="#c0392b" stroke-width="3" />
<line x1="205" y1="220" x2="372" y2="220" stroke="#c0392b" stroke-width="3" />
<line x1="205" y1="60" x2="205" y2="220" stroke="#c0392b" stroke-width="3" />
<line x1="228" y1="100" x2="395" y2="100" stroke="#2c5aa0" stroke-width="3" />
<line x1="228" y1="180" x2="395" y2="180" stroke="#2c5aa0" stroke-width="3" />
<line x1="228" y1="260" x2="395" y2="260" stroke="#2c5aa0" stroke-width="3" />
<line x1="395" y1="100" x2="395" y2="260" stroke="#2c5aa0" stroke-width="3" />
<line x1="300" y1="95" x2="300" y2="65" stroke="currentColor" stroke-width="2" marker-end="url(#arrP)" />
<line x1="300" y1="175" x2="300" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrP)" />
<line x1="300" y1="255" x2="300" y2="225" stroke="currentColor" stroke-width="2" marker-end="url(#arrP)" />
<text x="196" y="52" text-anchor="end" fill="currentColor">+V (parallel bus)</text>
<text x="404" y="278" fill="currentColor">0 V (parallel bus)</text>
<text x="312" y="120" fill="currentColor">P (poling direction)</text>
<line x1="450" y1="140" x2="450" y2="180" stroke="currentColor" />
<line x1="444" y1="140" x2="456" y2="140" stroke="currentColor" />
<line x1="444" y1="180" x2="456" y2="180" stroke="currentColor" />
<text x="462" y="164" fill="currentColor">t_layer (about 30-100 um)</text>
<line x1="170" y1="270" x2="170" y2="290" stroke="currentColor" stroke-width="2" marker-end="url(#arrP)" />
<text x="180" y="302" fill="currentColor">Expansion dL = d33 * n * V</text>
<text x="320" y="322" text-anchor="middle" fill="currentColor">Electrically parallel, mechanically in series</text>
</svg>

### Piezoelectric Materials

**Typical room-temperature properties** (values vary by manufacturer, composition, and measurement method; consult datasheets)

| Material | $d_{33}$ (pC/N) | $d_{31}$ (pC/N) | $k_{33}$ | $\varepsilon_r$ | Curie temp. (°C) | $Q_m$ | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| PZT-5H (soft) | ≈ 590 | ≈ −270 | ≈ 0.75 | ≈ 3400 | ≈ 190–230 | ≈ 65 | Large strain, high loss, popular for stacks and benders |
| PZT-5A (soft) | ≈ 375 | ≈ −170 | ≈ 0.70 | ≈ 1700 | ≈ 350 | ≈ 75 | Better temperature stability |
| PZT-4 (hard) | ≈ 290 | ≈ −120 | ≈ 0.70 | ≈ 1300 | ≈ 320–330 | ≈ 500 | Lower loss, suited to resonant drive |
| PZT-8 (hard) | ≈ 225 | ≈ −97 | ≈ 0.64 | ≈ 1000 | ≈ 300 | ≈ 1000 | High-power ultrasonics |
| PMN-PT single crystal | ≈ 1500–2800 | — | ≈ 0.9 | ≈ 5000+ | ≈ 130–180 (lower phase-transition limit) | — | Very large strain, narrow temperature and field range, costly |
| PVDF (polymer) | ≈ −20 to −33 | — | low | ≈ 10 | ≈ 80–100 (max use) | — | Flexible, mostly sensing and tactile skins |
| AlN thin film | ≈ 5 | — | low | ≈ 10 | very high | — | MEMS and thin-film devices |

**Soft vs. hard PZT**

- **Soft** (donor-doped): high permittivity and large $d$ coefficients, high losses, easy to pole and depole. Preferred for quasi-static actuators.
- **Hard** (acceptor-doped): low losses and high $Q_m$, lower $d$ coefficients. Preferred for resonant and ultrasonic drives.

**Aging**

Polarization relaxes slowly (logarithmically with time) after poling, so properties drift. Stable operation requires staying within temperature, field, and stress limits.

### Actuator Architectures

```mermaid
flowchart TD
    P["Piezoelectric Actuators"] --> Q["Quasi-static Direct Drive"]
    P --> R["Resonant and Ultrasonic"]
    P --> S["Stepping and Long Stroke"]
    Q --> Q1["Multilayer stack"]
    Q --> Q2["Benders: bimorph and unimorph"]
    Q --> Q3["Tube and shear actuators"]
    Q --> Q4["Flexure-amplified actuators"]
    R --> R1["Langevin transducer and horn"]
    R --> R2["Ultrasonic motors"]
    R --> R3["Acoustic levitation plates"]
    S --> S1["Stick-slip inertia drive"]
    S --> S2["Inchworm clamp-extend-clamp"]
    S --> S3["Walking drive"]
```

#### Multilayer Stack Actuators

- Many thin ceramic layers (about 30–100 µm for low-voltage types) with interleaved electrodes, wired electrically in parallel. This reduces the voltage needed for a given field.
- Each layer expands by $d_{33} V$, and the layer displacements add in series.
- Typical low-voltage operating range is 0–100/120/150 V (unipolar). High-voltage bulk stacks with thicker layers run up to about 1000 V.
- Typical maximum strain is 0.1–0.15% of the active length.
- Stiffness is tens to hundreds of N/µm, and blocked force is hundreds of N to tens of kN.
- Co-fired multilayer designs with ceramic or metal-free encapsulation tolerate humidity better than glued, polymer-coated stacks.

#### Bender Actuators (Bimorph, Unimorph, Multilayer Bender)

- Two bonded layers expand and contract oppositely (bimorph), or one active layer is bonded to a passive substrate (unimorph), producing bending.
- Tip deflection is large (0.1 to a few mm) but force is small (mN to a few N) and stiffness is low.
- Typical gripper use: cantilever jaws, valve flappers, and haptic fingertips.

#### Tube and Shear Actuators

- **Tubes** have electrodes on the inner and outer walls. Radial electrodes allow 2D or 3D scanning, as in scanning probe microscopes.
- **Shear actuators** use $d_{15}$, with the field perpendicular to polarization. They give lateral displacement and can be stacked to scale stroke.

#### Flexure-Amplified Actuators

A compliant mechanism (lever, bridge/Scott-Russell, diamond/rhombic, or Moonie/Cymbal) converts the small axial stack stroke into a larger output stroke at lower force. Ideal relations for amplification $A$:

$$\Delta x_{out} = A\,\Delta L,\qquad F_{out} = \frac{F_b}{A},\qquad k_{out} = \frac{k}{A^2}$$

Flexure hinges add parasitic stiffness and reduce free stroke (see the sizing section). They also preload the stack and guide it against shear.

#### Stick-Slip (Inertia) Drives

- A piezo element is driven with an asymmetric sawtooth. A slow ramp moves the slider with the element (stick). A fast return exceeds friction and the slider stays behind (slip).
- Travel range is unlimited (set by the rail), step sizes are about 10 nm to a few µm, and sub-step resolution comes from analog operation.
- Unpowered holding force comes from friction, which can be tens of N for linear stages. Wear and load-dependent step size are drawbacks.

#### Inchworm / Clamp-Extend-Clamp and Walking Drives

- Two clamping piezos alternately grip a rod while a third extends. This yields long stroke, high force, and high stiffness.
- Walking drives use several legs in a coordinated cycle. These can reach high holding forces (tens of N) with nanometre resolution.

#### Ultrasonic Motors and Transducers

- **Traveling-wave and standing-wave ultrasonic motors** drive a rotor or slider via friction contact from elliptical micro-motion of a stator at 20–200 kHz.
- They have high torque at low speed, self-locking when unpowered (friction preload), and quiet operation, and are not affected by magnetic fields.
- **Langevin (bolt-clamped) transducers** with horns/sonotrodes act as half-wavelength resonators for ultrasonic welding, cutting, and machining.

### Performance Modelling

#### Free Stroke, Blocked Force, and Stiffness

For a stack with $n$ layers, layer thickness $t$, cross-section area $A$, length $L$, voltage $V$:

$$\Delta L_0 \approx d_{33}\,n\,V$$



$$k_p = \frac{A}{s^E_{33}\,L}$$



$$F_b = k_p\,\Delta L_0$$

(The first expression uses the large-signal effective $d_{33}$ appropriate to the drive amplitude.)

**Load line**

When the stack works against a spring load $k_L$, the displacement and force are:

$$\Delta L = \Delta L_0\,\frac{k_p}{k_p + k_L},\qquad F = k_L\,\Delta L$$

Maximum mechanical work occurs at matched stiffness ($k_L = k_p$):

$$W_{max} = \tfrac{1}{4}F_b\,\Delta L_0$$

Any series spring (preload spring, flexure, soft adhesive) reduces the effective stroke by the factor $k_p/(k_p+k_s)$.

**Force-stroke load line (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="560" height="340" font-family="sans-serif" font-size="12">
<text x="280" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="currentColor">Piezo Stack Force-Stroke Load Line (svg_diagram)</text>
<line x1="80" y1="280" x2="500" y2="280" stroke="currentColor" stroke-width="2" marker-end="url(#arrL)" />
<line x1="80" y1="280" x2="80" y2="50" stroke="currentColor" stroke-width="2" marker-end="url(#arrL)" />
<text x="500" y="300" text-anchor="end" fill="currentColor">Force F</text>
<text x="70" y="45" text-anchor="end" fill="currentColor">Stroke dL</text>
<line x1="80" y1="80" x2="440" y2="280" stroke="#c0392b" stroke-width="3" />
<line x1="80" y1="280" x2="350" y2="130" stroke="#2c5aa0" stroke-width="3" stroke-dasharray="6,4" />
<circle cx="260" cy="180" r="5" fill="currentColor" />
<text x="90" y="72" fill="currentColor">dL0 (free stroke, F = 0)</text>
<text x="440" y="270" text-anchor="middle" fill="currentColor">Fb (blocked force)</text>
<text x="272" y="176" fill="currentColor">Operating point (k_L = k_p)</text>
<text x="356" y="126" fill="#2c5aa0">Load line, slope = k_L</text>
<text x="170" y="118" fill="#c0392b">Actuator line, slope = k_p</text>
<text x="280" y="328" text-anchor="middle" fill="currentColor">Matched load: F = Fb/2, dL = dL0/2, maximum work = Fb*dL0/4</text>
</svg>

#### Dynamics

For fixed-free operation with an end load mass $m_L$ and stack mass $m_p$:

$$f_0 = \frac{1}{2\pi}\sqrt{\frac{k_p}{m_L + m_p/3}}$$

Rules of thumb (they vary with damping, controller, and amplifier):

- **Rise time**: a step response without ringing takes roughly $t_r \approx \frac{1}{3 f_0}$ with an amplifier that can deliver the required current.
- **Continuous sinusoidal tracking** is generally kept well below $f_0$ (typically a small fraction of it) to limit phase lag and resonance excitation.

#### Electrical Behaviour

A stack is mostly a capacitor:

$$C = n\,\frac{\varepsilon^T_{33}\,A_{layer}}{t}$$

Currents and losses for drive amplitude $V_{pk}$ (peak of the AC component) at frequency $f$:

$$I_{pk} = 2\pi f\,C\,V_{pk}$$



$$P_{diss} \approx \pi f\,C\,V_{pk}^2\tan\delta$$

For a step of $\Delta V$ over time $\Delta t$, $I = C\,\Delta V/\Delta t$. Capacitance and $\tan\delta$ vary with amplitude, temperature, and frequency, so treat results as estimates.

Energy stored in the capacitor is $E = \tfrac12 C V^2$, which matters for safe discharge in high-voltage stacks.

**Amplifier slew limit**

$$\frac{dV}{dt}\bigg|_{max} = \frac{I_{max}}{C}\quad\Rightarrow\quad f_{max} \approx \frac{I_{max}}{\pi\,C\,V_{pp}}\ \text{(sinusoid)}$$

#### Bender Estimates

For a series-connected bimorph cantilever of length $L$, total thickness $t$, width $w$, modulus $Y$, drive voltage $V$ across the full thickness (ideal, equal layer properties, rigid clamp):

$$\delta_{tip} = \frac{3\,d_{31}\,V\,L^2}{2\,t^2},\qquad F_b = \frac{3\,d_{31}\,V\,Y\,w\,t}{8\,L}$$

A parallel-wired bimorph with the same applied voltage per layer produces about twice the deflection. Real devices deviate because of electrodes, bond layers, and clamp compliance.

### Nonlinearities and Operating Limits

**Hysteresis**

- Open-loop hysteresis in PZT stacks is typically around 10–15% of full stroke (device dependent).
- It is rate-weakly dependent in quasi-static operation, so models like Preisach, Prandtl-Ishlinskii, and Bouc-Wen are commonly used.
- **Charge control** (driving the stack with a charge or current instead of voltage) substantially reduces hysteresis (often to a few percent) but has more low-frequency drift because of leakage.

**Creep**

After a voltage step, the stroke continues to change slowly, approximately logarithmically:

$$\Delta L(t) \approx \Delta L(t_0)\left[1 + \gamma\,\log_{10}\!\left(\frac{t}{t_0}\right)\right]$$

where $\gamma$ is typically a few percent per decade in open loop (device dependent). Position feedback removes it.

**Thermal effects**

- Self-heating from dielectric loss raises the temperature, which changes $d_{33}$, capacitance, and loss.
- Keep operating temperature well below the Curie temperature (a common guideline is not above about half of $T_c$ in °C; check the datasheet).
- The pyroelectric effect generates voltage on temperature change, so shield and discharge as needed.

**Mechanical limits**

- Ceramics are strong in compression and weak in tension and shear. Dynamic operation requires **preload** so the stack never sees tension, and a mechanical interface that transmits only axial force (ball tips, flexure guides, or a decoupling element).
- Typical limits (compressive in the tens to hundreds of MPa range, tensile only a few MPa) depend heavily on stack design; use datasheet values.

**Electrical limits**

- **Maximum field** limited by dielectric breakdown and depolarization.
- **Reverse voltage**: soft PZT stacks tolerate only limited negative field (a fraction of the coercive field). Prolonged or large reverse bias can depole the element.
- **Humidity and leakage**: some polymer-coated stacks can fail under high humidity and DC bias. Co-fired, fully ceramic-encapsulated designs are more robust.

### Drive Electronics

| Amplifier type | Characteristics | Typical use |
| --- | --- | --- |
| Linear voltage amplifier | Low noise, high linearity, higher dissipation | Precision positioning |
| Switching (PWM) amplifier | Efficient, higher noise and ripple | High-power dynamic drive |
| Charge-recovery (resonant) | Recycles energy between cycles | High-frequency large-stroke drive |
| Charge amplifier | Reduces hysteresis, drift-prone at DC | Fast scanning |
| Sawtooth driver | Asymmetric slopes with high peak current | Stick-slip drives |
| Ultrasonic oscillator with frequency tracking | Locks to resonance via phase or current feedback | Ultrasonic tools, motors |

Design considerations:

- **Peak current** matters more than average. Fast steps on a µF-class load need amperes.
- **Noise** sets resolution. At sub-nm scales, amplifier noise density and ripple dominate.
- **Output stability** into a capacitive load (compensation, output resistor).
- **Safety**: discharge resistors, current limiting, interlocks, and guarded terminals for stacks above 60 V.

### Sensing and Control

**Position sensing**

- **Strain gauges (SGS)**: compact, integrated in the stack or flexure, moderate bandwidth, some thermal drift.
- **Capacitive sensors**: sub-nm resolution, very linear, high bandwidth, need clean targets.
- **LVDT and inductive sensors**: robust and nanometre-class.
- **Self-sensing**: using the stack's electrical signals (charge or voltage) to estimate displacement. It saves space but is more sensitive to drift and hysteresis.
- **Force sensing**: piezoresistive or strain-gauge elements in gripper jaws for grip-force feedback.

**Control architecture**

```mermaid
flowchart LR
    SP["Setpoint"] --> FF["Feedforward inverse hysteresis model"]
    SP --> ERR["Error summing"]
    ERR --> PID["PI or PID with notch filter"]
    FF --> SUM["Command sum"]
    PID --> SUM
    SUM --> LIM["Slew and voltage limiter"]
    LIM --> DAC["DAC"]
    DAC --> AMP["High-voltage amplifier"]
    AMP --> PZT["Piezo actuator and flexure"]
    PZT --> SEN["Position or force sensor"]
    SEN --> ADC["ADC and filtering"]
    ADC --> ERR
```

Common techniques:

- **Feedforward with inverse hysteresis model** (Prandtl-Ishlinskii, Preisach) to linearize open-loop response.
- **PI/PID** with a **notch filter** placed at the dominant mechanical resonance.
- **Damping controllers** such as Positive Position Feedback (PPF) and Integral Resonant Control (IRC) to damp the resonant peak and extend bandwidth.
- **Input shaping** and trajectory smoothing (S-curve) to limit excitation of resonance.
- **Slew-rate limiting** matched to amplifier current capability.

**Example: control update with feedforward, anti-windup PI, and slew limiting**

```python
class PiezoController:
    def __init__(self, kp, ki, dt, v_min, v_max, ff_gain, slew_v_per_s):
        self.kp, self.ki, self.dt = kp, ki, dt
        self.v_min, self.v_max = v_min, v_max
        self.ff_gain = ff_gain            # volts per metre (static inverse model)
        self.max_dv = slew_v_per_s * dt   # max voltage change per sample
        self.integ = 0.0
        self.v_prev = 0.0

    def update(self, setpoint, measured):
        err = setpoint - measured
        u_ff = self.ff_gain * setpoint
        u_pi = self.kp * err + self.integ
        v_raw = u_ff + u_pi

        # Clamp output; stop integrating while saturated (anti-windup)
        v_clamped = min(max(v_raw, self.v_min), self.v_max)
        if v_clamped == v_raw:
            self.integ += self.ki * err * self.dt

        # Slew-rate limit to protect amplifier and avoid exciting resonance
        dv = min(max(v_clamped - self.v_prev, -self.max_dv), self.max_dv)
        self.v_prev += dv
        return self.v_prev
```

Behaviour depends on sensor noise, loop rate, and resonance. A notch filter and sample rate several times above the dominant resonance are usually required in practice.

### Piezoelectric Actuators in End-Effectors and Tooling

#### Micro-grippers

Typical architecture: a monolithic flexure (wire-EDM or etched metal/silicon) with one or two compliant jaws, driven by a stack through a lever. Design points:

- **Stroke** of 50–500 µm per jaw, **grip force** mN to tens of N depending on scale.
- **Parallel-motion flexures** keep the jaw faces parallel through the stroke.
- **Force control** is done by commanding the over-travel after contact, since force $\approx k_{tip}\times$ overtravel for a rigid part.
- **Integrated sensing**: strain gauges on the flexure for jaw position and force.

**Scaling issue: adhesion vs. gravity**

At the micro scale, surface forces dominate because gravity scales with $r^3$ while adhesive forces scale with $r$. Representative expressions for a sphere of radius $R$ on a flat:

$$F_{vdW} \approx \frac{A_H\,R}{6\,z_0^2},\qquad F_{cap} \approx 4\pi\,\gamma\,R\cos\theta$$

where $A_H$ is the Hamaker constant, $z_0$ the contact separation, $\gamma$ the liquid surface tension, and $\theta$ the contact angle. Electrostatic forces add to these.

Practical release strategies: low-contact-area jaw tips, low-adhesion coatings, humidity control, grounded/dissipative jaws, vibration-assisted release (driving the stack briefly at a few kHz), and a push-off pin or substrate adhesion that exceeds jaw adhesion.

#### Ultrasonic Non-contact Grippers

A piezo-driven plate vibrating at tens of kHz generates a **squeeze-film (near-field acoustic levitation)** pressure that lifts or holds thin, flat parts such as wafers, glass, and solar cells without contact. It reduces particle generation and contact damage. Lateral holding is provided by edge stops or Bernoulli-type guiding.

#### Ultrasonic Process Tooling

- **Ultrasonic welding** and **wire bonding** with Langevin transducers and sonotrodes (tens of kHz up to over 100 kHz, depending on application).
- **Ultrasonic cutting blades** for food, composites, and honeycomb, reducing cutting force and tearing.
- **Vibration-assisted drilling, grinding, and machining**, which reduces cutting forces and improves chip evacuation. Benefits depend on material and parameters.

#### Fast Tool Servo and Fine Positioning

- Stack-driven fast tool servo for diamond turning of non-rotationally symmetric surfaces.
- **Macro-micro (dual-stage) manipulation**: the robot provides range, a flexure-guided piezo stage on the flange provides fine position, compensating robot positioning error.
- Photonics packaging and active alignment of fibers and lenses with multi-axis piezo stages.

#### Dispensing and Fluid Handling

- Piezo jet valves and drop-on-demand heads dispense adhesives, solder paste, and lubricants. Piezo benders actuate the valve seat or squeeze the fluid chamber.
- Piezo proportional pneumatic valves provide very fast response in pilot stages for vacuum gripper control.

#### Vibration Control and Tactile Sensing

- Piezo patches and stack actuators damp vibrations of compliant tooling or long end-effector booms.
- Piezo (and PVDF) elements serve as dynamic force, slip, and contact sensors in fingertips. A single bender can both actuate and sense (self-sensing).

### Comparison with Other Actuation Technologies

Approximate orders of magnitude for typical devices (wide variation with design):

| Technology | Stroke | Force | Bandwidth | Resolution | Holding power | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Piezo stack | µm to ~0.5 mm (mm with amplification) | N to tens of kN | kHz to tens of kHz | sub-nm | Near zero | Hysteresis, high voltage |
| Piezo stepping (stick-slip, walking) | mm to cm and more | mN to tens of N | Step rate kHz | nm | Friction hold, near zero power | Wear, load-dependent steps |
| Hydraulic cylinder | cm to m | kN to MN | ~10–100 Hz typical | µm to 0.1 mm | High for pressure-hold | Pump, hoses, leakage |
| Pneumatic cylinder | cm to m | 10 N to kN | typically below 50 Hz | mm to 0.1 mm | Air consumption | Compliance, simple |
| Voice coil | mm to cm | N to hundreds of N | kHz | sub-µm | Continuous current | Heating at hold |
| Electric servo plus gearing | Large | N to kN | 10–100s Hz | µm and above | Brakes needed | Backlash, friction |
| Shape-memory alloy | mm to cm | N to hundreds of N | ~1–10 Hz (thermal) | Limited | Heating power | Slow, hysteretic |

### Design and Selection Procedure

1. **Define requirements**: stroke, force or stiffness, speed and bandwidth, resolution, duty cycle, environment (temperature, vacuum, humidity, cleanliness), mass and volume, control mode (open or closed loop).
2. **Choose the architecture**: stack (small stroke, high force), flexure-amplified stack (mm-class stroke), bender (large deflection, low force), stepping drive (unbounded travel), or ultrasonic resonator (process energy).
3. **Compute the load line**: $\Delta L_0$, $k_p$, $F_b$, and include series stiffnesses (preload, flexures) and the load stiffness.
4. **Check dynamics**: effective mass, $f_0$, rise time, allowable trajectory bandwidth.
5. **Check electrical limits**: capacitance, peak current, thermal dissipation, amplifier slew limit.
6. **Specify sensing and control**: choose a sensor with resolution at least a factor of several better than the target accuracy, add notch/damping and feedforward as needed.
7. **Design the mechanical interface**: preload, shear and bending decoupling, alignment, bonding or clamping method, thermal path.
8. **Verify life and safety**: amplitude, temperature, humidity limits, discharge circuits, fault handling.

### Worked Example

**Example**

A flexure-guided micro-gripper uses a single 10:1 lever per jaw, driven by a 5 × 5 × 18 mm multilayer PZT stack. Requirements: jaw travel of 100 µm to reach the part, 5 N grip force on a rigid part, 1 kHz vibration-release burst. Assumed stack data (representative, not a specific product): 180 layers of 100 µm, $d_{33}^{eff} = 600$ pm/V, $s^E_{33} = 20\times10^{-12}$ m²/N, $\varepsilon_r = 3400$, $\tan\delta = 0.02$, $V_{max} = 150$ V. Assumed flexure parasitic stiffness referred to the stack axis is 10 N/µm, and the effective load mass on the stack axis is 10 g.

```python
import math

EPS0 = 8.854e-12  # F/m

# Stack data (assumed representative 5 x 5 x 18 mm PZT multilayer stack)
n_layers = 180
t_layer = 100e-6      # m
A = 25e-6             # m^2
L = 18e-3             # m
d33 = 600e-12         # m/V (large-signal effective)
s33 = 20e-12          # m^2/N
eps_r = 3400
tan_d = 0.02
rho = 7800.0          # kg/m^3
v_max = 150.0         # V

# Mechanism and load assumptions
amp = 10.0            # lever ratio
k_flex = 10e6         # N/m, parasitic flexure stiffness on stack axis
m_load = 0.010        # kg, effective load mass on stack axis
gap = 100e-6          # m, jaw travel to contact
f_grip = 5.0          # N
f_drive = 1000.0      # Hz, release burst (0-150 V, 75 V amplitude)

# Quasi-static
dL0 = d33 * n_layers * v_max
k_p = A / (s33 * L)
F_b = k_p * dL0
dL_eff = dL0 * k_p / (k_p + k_flex)
tip_free = amp * dL_eff
k_tip = (k_p + k_flex) / amp**2
F_tip_b = F_b / amp
overtravel = f_grip / k_tip
v_cmd = v_max * (gap + overtravel) / tip_free

# Dynamics
m_p = rho * A * L
m_eff = m_load + m_p / 3
f0 = math.sqrt(k_p / m_eff) / (2 * math.pi)

# Electrical
C = n_layers * eps_r * EPS0 * A / t_layer
t_rise = 1 / (3 * f0)
i_step = C * v_max / t_rise
v_pk = v_max / 2
i_pk = 2 * math.pi * f_drive * C * v_pk
p_diss = math.pi * f_drive * C * v_pk**2 * tan_d
e_store = 0.5 * C * v_max**2

print(f"Free stroke, unloaded stack : {dL0*1e6:.2f} um")
print(f"Stack stiffness             : {k_p/1e6:.2f} N/um")
print(f"Blocked force, stack        : {F_b:.0f} N")
print(f"Effective stack stroke      : {dL_eff*1e6:.2f} um")
print(f"Jaw free stroke (tip)       : {tip_free*1e6:.2f} um")
print(f"Jaw stiffness (tip)         : {k_tip/1e6:.3f} N/um")
print(f"Jaw blocked force (tip)     : {F_tip_b:.1f} N")
print(f"Overtravel for 5 N grip     : {overtravel*1e6:.2f} um")
print(f"Command voltage             : {v_cmd:.1f} V")
print(f"Resonance (10 g on axis)    : {f0/1e3:.2f} kHz")
print(f"Capacitance                 : {C*1e6:.3f} uF")
print(f"Step rise time (1/(3 f0))   : {t_rise*1e6:.2f} us")
print(f"Step current                : {i_step:.2f} A")
print(f"Sine current @1 kHz (peak)  : {i_pk:.3f} A")
print(f"Dissipation @1 kHz          : {p_diss:.3f} W")
print(f"Stored energy at 150 V      : {e_store*1e3:.1f} mJ")
```

**Output**



```
Free stroke, unloaded stack : 16.20 um
Stack stiffness             : 69.44 N/um
Blocked force, stack        : 1125 N
Effective stack stroke      : 14.16 um
Jaw free stroke (tip)       : 141.61 um
Jaw stiffness (tip)         : 0.794 N/um
Jaw blocked force (tip)     : 112.5 N
Overtravel for 5 N grip     : 6.29 um
Command voltage             : 112.6 V
Resonance (10 g on axis)    : 12.55 kHz
Capacitance                 : 1.355 uF
Step rise time (1/(3 f0))   : 26.56 us
Step current                : 7.65 A
Sine current @1 kHz (peak)  : 0.638 A
Dissipation @1 kHz          : 0.479 W
Stored energy at 150 V      : 15.2 mJ
```

**Interpretation**

- The lever delivers about 142 µm of jaw stroke, enough margin over the required 100 µm travel.
- Gripping a rigid part with 5 N needs only about 6.3 µm of overtravel beyond contact, reached at roughly 113 V (linear approximation). In open loop, hysteresis and creep can shift this by several percent, so the grip force should be set from sensor feedback.
- Parasitic flexure stiffness reduces free stroke but does not reduce the tip blocked force.
- A 150 V step in one third of a resonance period would demand about 7.65 A, so the amplifier's current rating (or a softer command trajectory) sets achievable speed, not the stack.
- At 1 kHz release vibration, the stack dissipates about half a watt, which is acceptable for short bursts but would need thermal management for continuous operation.
- The stack is heavily oversized for 5 N of grip force. A smaller stack, or a higher-ratio lever, would reduce size and cost, at the price of lower stiffness and resonance.

All parameters are assumed for illustration. Actual stroke, stiffness, capacitance, and losses vary by product, amplitude, temperature, and age.

### Mounting, Integration, and Reliability

- **Preload**: apply compressive preload through a spring or flexure so that dynamic operation never induces tension. Account for the stroke reduction from the preload spring stiffness.
- **Force introduction**: use spherical or flexure-decoupled interfaces so that only axial force is transmitted. Avoid shear, bending, and point loads on the ceramic faces.
- **Bonding**: use adhesives or clamps that keep thermal expansion mismatch and stress concentrations low. Do not solder directly on ceramic electrodes unless the datasheet allows.
- **Thermal management**: provide heat paths for high-frequency drive and monitor temperature.
- **Environment**: use hermetic or ceramic-encapsulated stacks in humid or hazardous environments. Avoid condensation with DC bias.
- **Cabling and EMC**: shield and keep leads short for the high-impedance, high-voltage signals and sensors.
- **Electrical safety**: add bleed resistors, interlocks, and current limits. Treat charged stacks as energy-storing devices, because they can retain voltage after disconnection.
- **Lifetime**: multilayer stacks can reach on the order of $10^9$ or more cycles under suitable conditions [Inference: exact life depends strongly on field, temperature, humidity, and mechanical conditions].
- **Standards**: terminology and measurement methods for piezoelectric ceramics are defined in standards such as IEEE Std 176 and the EN/IEC 50324 series.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Stroke lower than expected | Series stiffness (preload, flexure), low drive voltage, depolarization, high load | Recompute the load line, check voltage at the stack terminals, check temperature and reverse-voltage history |
| Position drifts after a step | Creep, temperature, leakage (charge drive) | Close the loop, allow settling, use a sensor |
| Overshoot or ringing | Resonance excited by step | Add notch or damping control, shape the trajectory |
| Amplifier overheats or clips | Peak current too high for load capacitance and slew | Reduce slew rate or amplitude, use a higher-current amplifier |
| Stack cracks | Tension, shear, point load, impact, thermal shock | Add preload, decouple force introduction, fix alignment |
| Sudden loss of capacitance or short | Delamination or electrode failure, humidity | Check the environment, replace the stack, use encapsulated types |
| Jaw does not release the part | Adhesion forces | Change tip material, vibrate to release, add push-off mechanism |
| Noise on position signal | Amplifier noise, ground loops, sensor noise | Improve shielding and grounding, filter, use a lower-noise amplifier |
| Ultrasonic tool detunes | Heating, wear, load change | Use frequency tracking (phase or current lock), control temperature |

### Key Points

**Key Points**

- Piezoelectric actuators exploit the converse piezoelectric effect. Stack stroke is $\Delta L_0 \approx d_{33}\,n\,V$, roughly 0.1% of stack length.
- Blocked force is $F_b = k_p\,\Delta L_0$, and stiffness is $k_p = A/(s^E_{33}L)$. Any series compliance reduces stroke by $k_p/(k_p+k_s)$.
- Flexure amplification $A$ trades force and stiffness for stroke: output stroke scales by $A$, force by $1/A$, and stiffness by $1/A^2$.
- Stacks are capacitive loads. Peak current, not average power, determines amplifier size and achievable speed, and $\tan\delta$ determines self-heating.
- Hysteresis (about 10–15% open loop), creep, and temperature effects require feedforward and closed-loop control for precision work.
- Ceramics need compressive preload and force decoupling. Avoid tension, shear, and impact.
- In end-effectors, piezo technology provides micro-grippers, non-contact ultrasonic grippers, ultrasonic process tools, fine-positioning stages, and dispensing heads.
- At the micro scale, adhesion often dominates over gravity, so release strategy is a core design issue.

### Conclusion

**Conclusion**

Piezoelectric actuators fill the performance gap that hydraulic, pneumatic, and electromagnetic drives leave at the micro and nano scale. They offer nanometre resolution, kHz-class bandwidth, high force density, and compact, backlash-free construction. Their small intrinsic stroke, nonlinearity, high drive voltage, and mechanical fragility are managed by flexure amplification, preload and force decoupling, charge or feedback control, and carefully sized drive electronics. For end-effector design, the key calculations are the load line (stroke vs. force with series stiffness), the electrical and thermal budget (capacitance, peak current, dissipation), and the dynamic limits set by the effective-mass resonance.

### Related Topics

**Related Topics**

- Piezoelectric materials engineering (poling, doping, domain engineering, lead-free ceramics)
- Compliant mechanisms and flexure hinge design for amplification and guidance
- Hysteresis modelling and compensation (Preisach, Prandtl-Ishlinskii, Bouc-Wen)
- Charge control and self-sensing techniques
- High-voltage piezo amplifier design and energy recovery
- Ultrasonic motors (traveling-wave and standing-wave designs)
- Stick-slip and inertia drives for nanopositioning
- Acoustic levitation and squeeze-film non-contact gripping
- Ultrasonic welding, wire bonding, and vibration-assisted machining
- Micro-gripper design, micro-assembly, and adhesion management
- Macro-micro (dual-stage) robot manipulation
- Electroactive polymers and electrostrictive actuators
- Magnetostrictive actuators and shape-memory alloys
- MEMS and electrostatic micro-actuators