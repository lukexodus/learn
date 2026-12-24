## Vibration, Resonance and Damping


### Overview

**Vibration** is oscillatory motion of a structure about an equilibrium position. **Resonance** occurs when a periodic excitation frequency approaches a **natural frequency** of the structure, so the response amplitude grows far beyond the static deflection. **Damping** is the mechanism by which vibrational energy is dissipated (converted to heat, mostly), which limits resonant amplitudes and makes disturbances decay.

In robots and automated machines, these three concepts decide how fast and how precisely a mechanism can move:

- **Settling time and accuracy**: after a fast move, residual vibration of a flexible link or frame must decay before the tool can work, measure, or place a part.
- **Servo bandwidth**: structural and drivetrain resonances limit how aggressively a feedback controller can be tuned before it destabilizes the mode.
- **Process quality**: vibration at the tool shows up as surface-finish defects (machining, dispensing, welding, laser processing), placement errors, and image blur for vision systems.
- **Durability**: cyclic stress at resonance accelerates fatigue in links, brackets, welds, cables, and fasteners.
- **Noise and human comfort**: audible noise and operator vibration exposure, particularly for collaborative and mobile robots.
- **Sensor integrity**: encoders, IMUs, cameras, and force sensors are corrupted by structural vibration and by its coupling into feedback loops.

**Key Points**

- Every elastic structure has natural frequencies and mode shapes; the design task is to place them away from excitation frequencies and control bandwidth, and to provide enough damping for the modes that remain.
- At resonance the dynamic amplification is approximately $1/(2\zeta)$, where $\zeta$ is the damping ratio. Small damping ratios (a fraction of a percent to a few percent in many metal structures) mean very large amplification.
- Stiffness raises natural frequencies, mass lowers them, and damping controls the peak. Raising the stiffness-to-mass ratio is usually the most robust strategy, with damping added where modes remain troublesome.
- Behavior of real assemblies varies with joints, preload, temperature, and amplitude, so damping and joint stiffness should be treated as measured, uncertain quantities.

### Single-Degree-of-Freedom Fundamentals

A single-degree-of-freedom (SDOF) model of mass $m$, spring stiffness $k$, and viscous damper $c$ captures a single mode and is the building block for understanding multi-mode structures.

$$m\ddot{x} + c\dot{x} + k x = f(t)$$

Defining the natural frequency, damping ratio, and critical damping:

$$\omega_n = \sqrt{\frac{k}{m}}, \qquad \zeta = \frac{c}{c_{cr}} = \frac{c}{2\sqrt{km}} = \frac{c}{2 m \omega_n}, \qquad f_n = \frac{\omega_n}{2\pi}$$

For $\zeta < 1$ (underdamped, the usual case for structures) the damped natural frequency is

$$\omega_d = \omega_n \sqrt{1 - \zeta^2}$$

#### Free Response

After an initial disturbance, the response decays exponentially while oscillating:

$$x(t) = X\, e^{-\zeta \omega_n t} \cos(\omega_d t - \phi)$$

The **logarithmic decrement** over one cycle relates successive peak amplitudes $x_i$ and $x_{i+1}$ to damping:

$$\delta = \ln\frac{x_i}{x_{i+1}} = \frac{2\pi\zeta}{\sqrt{1-\zeta^2}} \approx 2\pi\zeta \quad (\text{small } \zeta)$$

The number of cycles for the amplitude to decay by a given fraction is therefore set by $\zeta$ and $f_n$: a settling time to 2 percent amplitude is approximately $4/(\zeta\omega_n)$.

#### Forced Harmonic Response

For a harmonic force $f(t) = F_0 \sin(\omega t)$ and frequency ratio $r = \omega/\omega_n$, the steady-state amplitude relative to the static deflection $F_0/k$ (the **dynamic amplification factor**) is

$$\frac{|X|}{F_0/k} = \frac{1}{\sqrt{(1-r^2)^2 + (2\zeta r)^2}}$$

with phase lag

$$\phi = \tan^{-1}\left(\frac{2\zeta r}{1 - r^2}\right)$$

Key behavior:

- For $r \ll 1$ (low-frequency excitation), the response is quasi-static; amplification is near 1.
- Near $r = 1$ the amplification peaks at approximately $1/(2\zeta)$; the phase passes through 90 degrees.
- For $r \gg 1$, inertia dominates, amplification falls as $1/r^2$, and the mass barely moves.

The exact peak occurs at $r = \sqrt{1 - 2\zeta^2}$ with magnitude $1/\left(2\zeta\sqrt{1-\zeta^2}\right)$.

#### Quality Factor and Bandwidth

The **quality factor** $Q \approx 1/(2\zeta)$ describes the sharpness of the resonance. The **half-power (−3 dB) bandwidth** gives damping from a measured frequency response: if $f_1$ and $f_2$ are the frequencies on either side of a resonance at $f_n$ where the amplitude falls to $1/\sqrt{2}$ of the peak,

$$\zeta \approx \frac{f_2 - f_1}{2 f_n}$$

(valid for light damping and well-separated modes).

#### Base Excitation and Isolation

When the support moves, the transmissibility from base motion to mass motion is

$$T = \frac{\sqrt{1 + (2\zeta r)^2}}{\sqrt{(1 - r^2)^2 + (2\zeta r)^2}}$$

Vibration is attenuated ($T < 1$) only for $r > \sqrt{2}$. Above this ratio, more damping *increases* transmissibility (it lets more high-frequency motion leak through), while below it damping reduces the peak. An isolator is therefore tuned to a low mounting natural frequency (well under the disturbance frequency), with just enough damping to control the resonance passage.

#### Unbalance Excitation

A rotating unbalance of eccentric mass $m_e$ at radius $e$ on a machine of total mass $M$ produces a force $m_e e \omega^2$ and a response

$$\frac{M |X|}{m_e e} = \frac{r^2}{\sqrt{(1-r^2)^2 + (2\zeta r)^2}}$$

The same ratio applies to rotating parts of robots (motor rotors, gear stages, spindles, wheels), motivating balancing and avoidance of operating speeds at critical frequencies.

### Multi-Degree-of-Freedom Systems and Modes

Real structures have many degrees of freedom. The linearized equations are

$$\mathbf{M}\ddot{\mathbf{u}} + \mathbf{C}\dot{\mathbf{u}} + \mathbf{K}\mathbf{u} = \mathbf{f}(t)$$

with mass matrix $\mathbf{M}$, damping matrix $\mathbf{C}$, stiffness matrix $\mathbf{K}$, displacement vector $\mathbf{u}$, and force vector $\mathbf{f}$.

#### Undamped Modes

The undamped free vibration problem gives the generalized eigenvalue problem

$$\left(\mathbf{K} - \omega_i^2 \mathbf{M}\right)\boldsymbol{\phi}_i = \mathbf{0}$$

where $\omega_i$ is the $i$-th natural frequency and $\boldsymbol{\phi}_i$ the mode shape. Mode shapes are orthogonal with respect to $\mathbf{M}$ and $\mathbf{K}$:

$$\boldsymbol{\phi}_i^T \mathbf{M} \boldsymbol{\phi}_j = m_i\,\delta_{ij}, \qquad \boldsymbol{\phi}_i^T \mathbf{K} \boldsymbol{\phi}_j = \omega_i^2 m_i\,\delta_{ij}$$

#### Modal Superposition

Writing $\mathbf{u} = \sum_i \boldsymbol{\phi}_i q_i(t)$ decouples the equations (when damping is proportional or modal) into SDOF equations in the modal coordinates $q_i$:

$$\ddot{q}_i + 2\zeta_i \omega_i \dot{q}_i + \omega_i^2 q_i = \frac{\boldsymbol{\phi}_i^T \mathbf{f}(t)}{m_i}$$

The **frequency response function (FRF)** between the displacement at degree of freedom $p$ and the force at $q$ (the receptance) is the modal sum

$$H_{pq}(\omega) = \sum_{i=1}^{N} \frac{\phi_{pi}\,\phi_{qi}}{m_i\left(\omega_i^2 - \omega^2 + 2 j \zeta_i \omega_i \omega\right)}$$

which shows that each mode contributes a resonance peak whose height depends on the mode shape at the excitation point and measurement point, and on modal damping. If the force acts at, or the response is measured at, a **node** of a mode (a point of zero mode-shape amplitude), that mode is neither excited nor observed.

#### Continuous Elements: Cantilever Beam Modes

For a uniform cantilever link of length $L$, the natural frequencies of the bending modes are

$$\omega_n = (\beta_n L)^2 \sqrt{\frac{E I}{\rho A L^4}}, \qquad \beta_1 L \approx 1.875,\; \beta_2 L \approx 4.694,\; \beta_3 L \approx 7.855$$

so the second bending mode appears at about 6.3 times the first, and the third at about 17.5 times. Adding a tip mass (a payload, a tool, a motor) lowers the first frequency substantially; an approximate SDOF estimate uses the beam stiffness $3EI/L^3$ and an effective mass of the tip mass plus about 23 percent of the beam mass.

#### Excitation Frequency Sources and the Campbell Diagram

A **Campbell diagram** plots natural frequencies (horizontal lines) and excitation orders (lines proportional to rotational speed) against speed; crossings flag critical speeds.

| Excitation | Typical frequency |
| --- | --- |
| Rotor unbalance, shaft misalignment | 1x and 2x rotational frequency |
| Gear mesh | Number of teeth times rotational frequency of that shaft, with sidebands |
| Bearing defects | Characteristic defect frequencies (inner race, outer race, rolling element, cage), computed from bearing geometry |
| Motor cogging | $\mathrm{LCM}(N_{slots}, N_{poles})$ cycles per revolution |
| Motor torque ripple, commutation | Multiples of electrical frequency |
| PWM and inverter switching | Kilohertz range, normally above structural modes but can excite small components and produce audible noise |
| Belt and chain drives | Tooth-passing frequency and belt-span natural frequencies |
| Reciprocating or cyclic motion profiles | Fundamental of the cycle time and its harmonics |
| Floor and environmental vibration | Typically low-frequency, from nearby machinery, forklifts, or building modes |
| Process forces | Tooth-passing frequency in milling, impacts in riveting or stamping |
| Trajectory discontinuities | Broadband content from abrupt acceleration changes (high jerk) |

### Damping Mechanisms and Models

#### Types of Damping

- **Viscous damping**: force proportional to velocity, $f_d = c\dot{x}$; mathematically convenient, used in most dynamic models. Dampers, fluid films, and eddy-current dampers are approximately viscous.
- **Structural (hysteretic) damping**: energy loss per cycle independent of frequency, characterized by a loss factor $\eta$; at resonance $\eta \approx 2\zeta$ and $Q \approx 1/\eta$. Material internal friction is often modeled this way.
- **Coulomb (dry friction) damping**: force of constant magnitude opposing motion; dominant in bolted joints, sliding interfaces, cable and hose rubbing, and seals. It is amplitude dependent: effective damping tends to be higher at larger amplitudes (more slip) and can stick at very small amplitudes.
- **Viscoelastic damping**: polymers and elastomers dissipate energy through molecular relaxation, with properties strongly dependent on temperature and frequency.
- **Aerodynamic and radiation damping**: usually small for robot structures but relevant for large, light, or fast-moving members.
- **Electromechanical damping**: back-EMF in motors with shorted or loaded terminals, eddy currents, and active velocity feedback in the servo loop provide damping through control action.

#### Common Conversions

| Measure | Relationship |
| --- | --- |
| Damping ratio | $\zeta = c/(2\sqrt{km})$ |
| Quality factor | $Q \approx 1/(2\zeta)$ |
| Loss factor (at resonance) | $\eta \approx 2\zeta$ |
| Logarithmic decrement | $\delta = 2\pi\zeta/\sqrt{1-\zeta^2}$ |
| Resonant amplification | $\approx 1/(2\zeta)$ |

#### Typical Magnitudes

[Inference] Typical damping ratios of structures are small and highly assembly dependent. As rough orientation only: monolithic and welded metal structures often show damping ratios on the order of a few tenths of a percent to about one percent; bolted and jointed assemblies often show roughly one to a few percent due to joint friction; composite and polymer structures and structures with viscoelastic layers can be higher; and damping often changes with amplitude, temperature, and age. Measured values from the actual assembly should replace estimates in any design that depends on them.

#### Damping in Finite Element and Simulation Models

Damping is not derived from geometry in standard linear FE models; it is assigned:

- **Modal damping**: a damping ratio $\zeta_i$ specified for each mode (most common and most physically transparent).
- **Rayleigh (proportional) damping**: $\mathbf{C} = \alpha\mathbf{M} + \beta\mathbf{K}$, giving $\zeta_i = \tfrac{1}{2}\left(\alpha/\omega_i + \beta\omega_i\right)$; coefficients are fit to match two target frequencies, and damping elsewhere follows the resulting curve (higher than intended at low and high frequencies relative to the target band).
- **Discrete dampers**: dashpots in joints and mounts, with measured or datasheet coefficients.
- **Material loss factors**: frequency-dependent complex moduli for viscoelastic layers in frequency-domain analyses.

### Drivetrain and Joint Resonance in Robots

Most robot axes include a compliant transmission between the motor and the load: gearbox, belt, shaft, coupling, and joint structure. The simplest useful model is a **two-mass system** (motor inertia $J_m$, load inertia $J_L$, joint stiffness $k$, joint damping $c$):

$$J_m \ddot{\theta}_m = \tau - c(\dot{\theta}_m - \dot{\theta}_L) - k(\theta_m - \theta_L)$$



$$J_L \ddot{\theta}_L = c(\dot{\theta}_m - \dot{\theta}_L) + k(\theta_m - \theta_L)$$

The transfer function from motor torque to motor angle is

$$\frac{\theta_m(s)}{\tau(s)} = \frac{J_L s^2 + c s + k}{s^2\left[J_m J_L s^2 + (J_m + J_L)(c s + k)\right]}$$

and to load angle

$$\frac{\theta_L(s)}{\tau(s)} = \frac{c s + k}{s^2\left[J_m J_L s^2 + (J_m + J_L)(c s + k)\right]}$$

With negligible damping, the key frequencies are:

$$\omega_{a} = \sqrt{\frac{k}{J_L}} \;\;(\text{anti-resonance of the motor-side response}), \qquad \omega_{r} = \sqrt{\frac{k\,(J_m + J_L)}{J_m J_L}} \;\;(\text{resonance})$$

The ratio $\omega_r/\omega_a = \sqrt{(J_m + J_L)/J_m}$ grows with the load-to-motor inertia ratio; high inertia ratios separate the antiresonance and resonance widely and make the motor-side response look like a rigid body at low frequencies followed by a sharp dip and peak.

**Key Points**

- Measuring position at the **motor** (collocated with the actuator) keeps the resonance as a pole-zero pair with phase staying within a bounded band, which tolerates high gain better.
- Measuring position at the **load** (non-collocated) adds extra phase lag of 180 degrees per mode past the resonance, which limits bandwidth sharply and can destabilize the loop unless the controller is designed for it.
- Dual-encoder (motor and load) and torque-sensing joint designs permit active damping of the drivetrain mode.
- Gearbox stiffness is typically nonlinear (softer at low torque, with hysteresis and backlash), so the resonance frequency and damping vary with operating torque.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 200" width="640" height="200" role="img">
<title>Two-Mass Compliant Drivetrain Model (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Two-Mass Compliant Drivetrain Model (svg_diagram)</text>
<line x1="30" y1="130" x2="610" y2="130" stroke="#999" stroke-dasharray="3 3" />
<rect x="80" y="85" width="90" height="60" rx="6" fill="#e8f1ff" stroke="#333" />
<text x="125" y="112" text-anchor="middle" font-family="sans-serif" font-size="13">Motor J_m</text>
<text x="125" y="130" text-anchor="middle" font-family="sans-serif" font-size="11">theta_m</text>
<rect x="470" y="75" width="110" height="80" rx="6" fill="#fff4e0" stroke="#333" />
<text x="525" y="112" text-anchor="middle" font-family="sans-serif" font-size="13">Load J_L</text>
<text x="525" y="130" text-anchor="middle" font-family="sans-serif" font-size="11">theta_L</text>
<polyline points="170,105 200,105 210,90 230,120 250,90 270,120 290,90 310,120 320,105 350,105" fill="none" stroke="#333" stroke-width="2" />
<text x="260" y="78" text-anchor="middle" font-family="sans-serif" font-size="12">spring k</text>
<line x1="170" y1="130" x2="210" y2="130" stroke="#333" stroke-width="2" />
<rect x="210" y="122" width="60" height="16" fill="#fff" stroke="#333" />
<line x1="240" y1="123" x2="240" y2="137" stroke="#333" />
<line x1="270" y1="130" x2="350" y2="130" stroke="#333" stroke-width="2" />
<text x="240" y="158" text-anchor="middle" font-family="sans-serif" font-size="12">damper c</text>
<line x1="350" y1="105" x2="350" y2="130" stroke="#333" stroke-width="2" />
<line x1="350" y1="115" x2="470" y2="115" stroke="#333" stroke-width="2" />
<line x1="40" y1="60" x2="40" y2="105" stroke="#c0392b" stroke-width="2" marker-end="url(#vt)" />
<text x="40" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">torque tau</text>
<text x="320" y="185" text-anchor="middle" font-family="sans-serif" font-size="11">resonance sqrt(k(Jm+JL)/(Jm JL)); anti-resonance sqrt(k/JL)</text>
</svg>

### Interaction with Control

#### Bandwidth Limits

Feedback controllers add phase lag and gain around the crossover frequency; a lightly damped mode within or near the loop bandwidth can produce instability or sustained ringing. A common guideline in servo design is to keep the closed-loop crossover frequency well below the lowest relevant structural or drivetrain resonance, often by a factor of several (the exact factor depends on the control architecture, damping, sensor location, and filtering). [Inference] This is a rule of thumb rather than a guarantee; verify with measured open-loop frequency responses.

#### Notch and Low-Pass Filtering

A notch filter inserted in the command or current loop attenuates the controller's gain at the resonance:

$$N(s) = \frac{s^2 + 2\zeta_z\omega_n s + \omega_n^2}{s^2 + 2\zeta_p\omega_n s + \omega_n^2}, \qquad \zeta_z < \zeta_p$$

The depth is set by $\zeta_z/\zeta_p$ and the width by $\zeta_p$. Notches add phase lag below the notch frequency and rely on a stable, known resonance location; resonance drift with payload, pose, and temperature motivates adaptive or multiple wider notches.

#### Input Shaping and Trajectory Design

**Input shaping** convolves a reference command with a short sequence of impulses timed and scaled so that the vibration excited by each impulse cancels the others. For a mode with natural frequency $\omega_n$ and damping $\zeta$, the **zero-vibration (ZV) shaper** uses two impulses:

$$A_1 = \frac{1}{1 + K},\; t_1 = 0, \qquad A_2 = \frac{K}{1 + K},\; t_2 = \frac{\pi}{\omega_d}, \qquad K = e^{-\zeta\pi/\sqrt{1-\zeta^2}}$$

The **ZVD shaper** adds a third impulse for robustness to frequency error:

$$A_1 = \frac{1}{(1+K)^2},\; A_2 = \frac{2K}{(1+K)^2},\; A_3 = \frac{K^2}{(1+K)^2}, \quad t = 0,\; \frac{\pi}{\omega_d},\; \frac{2\pi}{\omega_d}$$

Shapers delay the motion by the duration of the sequence (half or one damped period) but need no feedback. Robustness to frequency uncertainty (payload and pose dependence) is improved by longer shapers (ZVD, EI, multi-mode), at the cost of added delay.

**Jerk-limited (S-curve) trajectories** reduce high-frequency content in the commanded acceleration, lowering excitation of resonances; smoother polynomial or spline profiles with continuous jerk (or higher derivatives) are common in precision motion systems.

#### Active Damping

Feedback of a measured structural state can add effective damping:

- **Velocity feedback with collocated sensors** (positive position feedback, direct velocity feedback, or load-side acceleration feedback in drivetrain control) increases modal damping when sensor and actuator are collocated.
- **Torque-sensor-based damping** in joints feeds back measured joint torque or its derivative.
- **Disturbance observers** estimate the load-side motion and cancel the resonant component.
- **Piezoelectric or voice-coil actuators with shunt circuits or feedback** damp lightweight structures and precision stages.

Active control has finite bandwidth, can destabilize higher unmodeled modes (spillover), and needs robust design.

### Passive Vibration Mitigation Strategies

```mermaid
flowchart TD
    A[Identify problem: residual vibration, noise, instability, fatigue] --> B[Characterize source, path, receiver]
    B --> C{Can the source be reduced?}
    C -- Yes --> D[Balance, smooth trajectory, reduce torque ripple, change speed]
    C -- No --> E{Is the path modifiable?}
    E -- Yes --> F[Isolate, add damping, reroute load path, add mass]
    E -- No --> G[Harden receiver: stiffen, relocate sensors, tune controller]
    D --> H[Re-measure FRF and response]
    F --> H
    G --> H
    H --> I{Meets targets?}
    I -- No --> B
    I -- Yes --> J[Document modes, damping, margins, and test method]
```

#### Design Principles

1. **Raise natural frequencies**: increase stiffness-to-mass ratio with efficient sections, shorter load paths, closed profiles, and stiff joints. A natural frequency scales as $\sqrt{k/m}$, so a 4-fold stiffness increase doubles the frequency.
2. **Separate frequencies**: keep structural modes away from known excitation frequencies and control crossover (a separation margin of tens of percent is common practice, set by the project); use a Campbell analysis for variable-speed machinery.
3. **Reduce excitation at the source**: balance rotors, choose motors and gearing with low torque ripple, use helical gears or low-backlash drives, smooth motion profiles, and avoid abrupt acceleration reversals.
4. **Add damping where modal strain energy is high**: damping treatments are most effective where the mode has large strain (bending curvature) or large relative motion across the damping element.
5. **Control reaction forces**: fast axes push on their base with equal and opposite forces; use heavier bases, counter-masses, counter-moving axes, or momentum compensation, and place the base on isolators or stiff, grouted foundations as appropriate.
6. **Isolate sensitive components** from structure-borne vibration (cameras, IMUs, metrology) and isolate disturbing components (motors, pumps, compressors) from the structure.

#### Damping Treatments and Devices

| Technique | Mechanism | Notes |
| --- | --- | --- |
| Free-layer (extensional) viscoelastic coating | Layer strained in extension as the structure bends | Simple; moderate damping increase; needs a thick layer relative to the base |
| Constrained-layer damping | Viscoelastic layer sheared between the structure and a stiff constraining layer | Higher damping per unit mass; temperature-sensitive; effective where bending strain is large |
| Damped joints and interfaces | Controlled friction or viscoelastic gaskets in bolted joints | Damping depends on preload and amplitude |
| High-damping materials | Cast iron, mineral cast (polymer concrete), granite, magnesium, some composites | Used for machine bases and precision frames |
| Tuned mass damper (TMD) | A secondary mass-spring-damper tuned near a target mode removes energy from it | Effective in a narrow band; requires accurate tuning and a suitable mounting location (high modal amplitude) |
| Particle or impact dampers | Energy loss through collisions in cavities | Broadband and nonlinear; amplitude dependent |
| Elastomeric, wire-rope, spring, and air isolators | Soft mounting with controlled damping | Choose by load, frequency, environment, and rocking behavior |
| Active damping | Sensors and actuators in a feedback loop | Needs power, control, and robustness analysis |
| Cable and hose management | Avoids unplanned resonances and friction nonlinearity | Cable guides, clamps, and dress packs change joint friction and stiffness |

#### Tuned Mass Damper Design (Den Hartog Optimum)

For a primary mode with modal mass $m_p$ and natural frequency $f_p$, add a tuned mass $m_t = \mu\, m_p$ with mass ratio $\mu$. For an undamped primary structure driven by a harmonic force, the classical optimum is

$$f_t = \frac{f_p}{1 + \mu}, \qquad \zeta_t = \sqrt{\frac{3\mu}{8(1+\mu)^3}}$$

**Example**: a link mode with $f_p = 12$ Hz and modal mass 5 kg, using $\mu = 0.05$ ($m_t = 0.25$ kg):

- Target frequency $f_t = 12/1.05 \approx 11.4$ Hz
- Optimal damping ratio $\zeta_t = \sqrt{0.15 / (8 \times 1.05^3)} \approx 0.127$
- Spring stiffness $k_t = m_t (2\pi f_t)^2 \approx 0.25 \times (71.8)^2 \approx 1.3\times 10^3$ N/m
- Damper coefficient $c_t = 2\zeta_t\sqrt{k_t m_t} \approx 4.6$ N·s/m

The device splits the single sharp resonance into two lower, damped peaks. Because the optimum assumes known primary frequency, payload variation detunes it, and the achievable damping improvement scales with $\mu$.

### Worked Example: Residual Vibration of a Long-Reach Link

**Given**: A link mode with $f_n = 12$ Hz and $\zeta = 0.02$ is excited by a point-to-point move.

1. **Dynamic amplification at resonance**: $1/(2\zeta) = 25$. A disturbance at the mode frequency is amplified about 25 times relative to its static effect.
2. **Log decrement**: $\delta = 2\pi\zeta/\sqrt{1-\zeta^2} \approx 0.126$; each cycle the amplitude falls by about 12 percent ($e^{-0.126} \approx 0.88$).
3. **Settling time to 2 percent**: $\approx 4/(\zeta\omega_n) = 4/(0.02 \times 75.4) \approx 2.7$ s, a long wait for a high-throughput machine.
4. **Input shaping**: $K = e^{-\zeta\pi/\sqrt{1-\zeta^2}} \approx 0.939$; the ZV shaper uses impulses of about 0.516 at $t = 0$ and 0.484 at $t = \pi/\omega_d \approx 41.7$ ms. Convolving the command with this sequence cancels most residual vibration at the design frequency at the cost of about 42 ms of added delay.

```python
import numpy as np
from scipy import signal

# ---------- 1. Two-mass drivetrain: resonance and anti-resonance ----------
Jm, JL = 0.002, 0.05       # kg m^2
k, c = 5000.0, 2.0         # N m/rad, N m s/rad
w_a = np.sqrt(k / JL)
w_r = np.sqrt(k * (Jm + JL) / (Jm * JL))
print(f"anti-resonance = {w_a/(2*np.pi):.1f} Hz, resonance = {w_r/(2*np.pi):.1f} Hz")

# theta_m / tau = (JL s^2 + c s + k) / (s^2 [Jm JL s^2 + (Jm+JL)(c s + k)])
num = [JL, c, k]
den = [Jm * JL, c * (Jm + JL), k * (Jm + JL), 0.0, 0.0]
sys_m = signal.TransferFunction(num, den)
w = np.logspace(1, 4, 800)                       # rad/s
w, mag, phase = signal.bode(sys_m, w)            # mag in dB, phase in deg
print(f"peak magnitude near resonance: {mag[np.argmin(abs(w - w_r))]:.1f} dB")

# ---------- 2. ZV and ZVD input shapers ----------
def zv_shaper(fn, zeta):
    wn = 2 * np.pi * fn
    wd = wn * np.sqrt(1 - zeta**2)
    K = np.exp(-zeta * np.pi / np.sqrt(1 - zeta**2))
    A = np.array([1.0, K]) / (1.0 + K)
    t = np.array([0.0, np.pi / wd])
    return A, t

def apply_shaper(u, dt, A, t):
    n_delay = np.round(t / dt).astype(int)
    y = np.zeros(len(u) + n_delay.max())
    for a, nd in zip(A, n_delay):
        y[nd:nd + len(u)] += a * u
    return y

A, t = zv_shaper(12.0, 0.02)
print("ZV amplitudes:", np.round(A, 3), "times [ms]:", np.round(t * 1e3, 1))

# ---------- 3. Step response of the flexible mode, with and without shaping ----------
fn, zeta = 12.0, 0.02
wn = 2 * np.pi * fn
plant = signal.TransferFunction([wn**2], [1, 2 * zeta * wn, wn**2])
dt = 1e-3
tt = np.arange(0, 3.0, dt)
u = np.ones_like(tt)
_, y_raw, _ = signal.lsim(plant, u, tt)
u_sh = apply_shaper(u, dt, A, t)[:len(tt)]
_, y_sh, _ = signal.lsim(plant, u_sh, tt)
print(f"overshoot raw = {100*(y_raw.max()-1):.1f} %, "
      f"overshoot shaped = {100*(y_sh.max()-1):.2f} %")

# ---------- 4. Damping ratio estimate from half-power points ----------
def half_power_zeta(freq, mag):
    i_pk = np.argmax(mag)
    thr = mag[i_pk] / np.sqrt(2)
    lo = np.where(mag[:i_pk] <= thr)[0][-1]
    hi = i_pk + np.where(mag[i_pk:] <= thr)[0][0]
    return (freq[hi] - freq[lo]) / (2 * freq[i_pk])

f = np.linspace(5, 20, 20000)
H = np.abs(1 / ((1 - (f / fn)**2) + 2j * zeta * (f / fn)))
print(f"estimated zeta = {half_power_zeta(f, H):.4f}")
```

**Output** (approximate): anti-resonance near 50 Hz and resonance near 257 Hz for the drivetrain parameters; the ZV amplitudes near 0.516 and 0.484 at about 41.7 ms; a step response with roughly 60 percent overshoot unshaped (for $\zeta = 0.02$) falling to a very small residual when shaped (not exactly zero because of discretization of the 41.7 ms delay to the 1 ms time step); and a half-power damping estimate close to the true 0.02.

### Measurement and Identification

#### Experimental Modal Analysis

1. **Excitation**: an instrumented impact hammer (fast, simple, good for small and medium structures) or an electrodynamic shaker (controlled, repeatable, better signal-to-noise and larger structures), with random, swept-sine, or stepped-sine signals.
2. **Response sensors**: accelerometers (mass-loading matters on light structures), laser Doppler vibrometers (non-contact), strain gauges, and microphones.
3. **FRF estimation**: compute $H_1(\omega) = S_{xf}/S_{ff}$ (less sensitive to noise on the force channel) or $H_2$ and check **coherence** ($\gamma^2$ near 1 indicates a reliable estimate); use windowing and averaging.
4. **Parameter extraction**: curve-fit resonance peaks (single-mode circle fit, rational fraction polynomial, PolyMAX/LSCF methods) to obtain natural frequencies, damping ratios, and mode shapes.
5. **Boundary conditions**: test in free-free (suspended on soft supports) to compare directly with free-free FE results, or in the installed configuration for operating behavior.
6. **Correlation**: compare test and FE modes by frequency error and the Modal Assurance Criterion (MAC).

#### Operational and Servo-Based Identification

- **Operational modal analysis** extracts modes from ambient or operating vibration without measuring the input, useful for installed machines.
- **Servo-loop frequency response**: injecting swept-sine or broadband excitation into the current or torque command and measuring the motor encoder, load encoder, or accelerometer gives plant FRFs directly in the control environment; this identifies the resonance, anti-resonance, and phase behavior needed for filter design.
- **Pose and payload dependence**: repeat across workspace poses and payload states to map frequency variation, since the first mode of a serial arm shifts with configuration and tool mass.

#### Practical Measurement Considerations

- Accelerometer mounting method (stud, adhesive, magnet) limits usable bandwidth; mass of the sensor can shift light-structure modes.
- Avoid double hits with impact hammers and check for overload.
- Nonlinearities (backlash, friction, stick-slip, contact) make measured damping and frequency depend on amplitude; test at representative amplitudes.
- Temperature and preload change joint behavior; record test conditions.

### Analysis Methods and Standards

| Method | Application |
| --- | --- |
| Closed-form SDOF and beam formulas | Early sizing, sanity checks |
| FE modal analysis | Natural frequencies, mode shapes, modal masses and participation factors |
| FE harmonic response | FRFs and amplitudes to periodic excitation |
| FE random vibration (PSD) | Response of mounted robots and electronics to broadband base excitation, with statistical outputs |
| FE transient and shock | Impacts and emergency stops; shock response spectrum (SRS) |
| Multibody dynamics with flexible bodies | Pose-dependent dynamics of moving arms, using reduced-order modal models (Craig-Bampton) |
| Fatigue under vibration | Spectral or rainflow methods combined with S-N data |

Testing and acceptance often reference environmental and machinery standards such as the IEC 60068-2 series for vibration testing (sinusoidal and random) and the ISO 20816 series for machine vibration measurement and evaluation (the successor to the ISO 10816 series). Consult the current editions and the project's specification for applicable limits.

### Architectural Practices for Robots and Automation

- **Frame and base**: use a stiff, massive, well-damped base (welded steel, mineral cast, grouted, or isolated foundation as appropriate); a lightweight base amplifies reaction-force vibration.
- **Kinematic layout**: place heavy actuators near the base to reduce distal inertia and lower the excitation of flexible modes; consider counterbalance and gravity compensation to reduce motor torque and reduce preload variation.
- **Drivetrain choice**: select transmissions with adequate torsional stiffness and low backlash; dual-encoder or joint-torque-sensing designs enable active damping of drivetrain modes.
- **Sensor placement**: prefer collocated sensing for high-bandwidth loops; place accelerometers near the point of interest; avoid placing sensors at node points of key modes.
- **Cabling**: route cables and hoses to avoid friction nonlinearity and varying stiffness; secure to minimize rattling and cable-borne resonances.
- **Modular verification**: define target frequencies for sub-assemblies (for example, tool flange cantilever, gantry crossbeam, base) and verify each before integration.
- **Control-structure co-design**: establish the achievable bandwidth from measured or predicted resonances, then allocate stiffness, mass, and damping to meet the cycle time, instead of tuning the controller after the structure is fixed.
- **Design margins**: account for variation of resonance with payload, pose, temperature, wear, and manufacturing tolerance; maintain margin so notch filters and shapers do not have to be exactly tuned.

### Common Pitfalls

- Assuming links are rigid and ignoring drivetrain, bearing, and joint compliance, which frequently set the lowest resonance.
- Estimating damping from handbooks and trusting it; measured damping can differ by large factors and varies with amplitude.
- Using Rayleigh damping coefficients fit to two frequencies and then reading damping-sensitive results elsewhere in the spectrum.
- Evaluating the structure in a single pose or payload; first-mode frequency can change substantially across the workspace.
- Fixing a model rigidly at the joint in FE modal analysis, which overestimates the frequency.
- Placing an isolator with a natural frequency near the disturbance frequency (amplifying rather than isolating).
- Adding damping (or stiffening) at a location with low modal strain energy or low modal displacement, where it has little effect.
- Tuning a notch filter to a resonance that shifts with payload or temperature, leaving the loop unstable at the drifted frequency.
- Using non-collocated feedback with high gain without addressing the extra phase lag of the mode.
- Ignoring higher-order modes and control spillover when adding active damping.
- Mounting accelerometers in ways that mass-load the structure or restrict bandwidth, then misinterpreting artifacts as modes.
- Treating a resonance that appears only in simulation as real without testing, or ignoring one in test because the model did not predict it.

### Design Checklist

- Have the first several natural frequencies of every link, joint, tool, and base been estimated, and are they above the control crossover with margin?
- Are known excitation frequencies (motor, gear mesh, cogging, belt, process) separated from the structural modes across the operating speed range?
- Is the drivetrain resonance and anti-resonance known and handled in the controller (notch, shaper, active damping)?
- Is damping measured, not assumed, and is its variation with amplitude and temperature understood?
- Are reaction forces on the base accounted for, and is the base mass or isolation adequate?
- Are payload, pose, and wear variations covered in the analysis and tests?
- Are the measurement chain and test conditions (boundary conditions, sensors, excitation) documented?
- Are acceptance metrics defined: residual vibration amplitude, settling time, FRF peak limits, RMS acceleration at the tool, noise level?

**Conclusion**

Vibration, resonance, and damping govern how quickly and precisely robots and automated machines can move. Natural frequencies follow from stiffness and mass, resonant amplification is inversely proportional to damping, and control bandwidth is bounded by the lowest lightly damped mode seen by the loop. Effective architecture raises and separates frequencies through stiff, light structures; reduces excitation through balancing, smooth trajectories, and good drivetrains; adds damping where modal strain energy is highest; and uses notch filters, input shaping, and active damping to manage the modes that remain. Because damping and joint stiffness are uncertain and amplitude and condition dependent, measurement of the real assembly across poses and payloads is essential to confirm the design.

**Related Topics**

- Link design, stiffness, and deflection
- Finite element modal and harmonic analysis
- Experimental modal analysis and model correlation
- Servo control design for compliant drivetrains (notch filters, disturbance observers)
- Input shaping and trajectory generation for flexible systems
- Active vibration control and collocated versus non-collocated sensing
- Vibration isolation and mounting design
- Viscoelastic and constrained-layer damping materials
- Reaction force and momentum compensation in high-speed gantries
- Bearing and gearbox dynamics and condition monitoring