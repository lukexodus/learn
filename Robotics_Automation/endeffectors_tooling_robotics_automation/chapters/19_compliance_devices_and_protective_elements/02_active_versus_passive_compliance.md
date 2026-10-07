## Active versus Passive Compliance


### Overview

**Compliance** is the ability of a robot end-effector or tool to yield under contact load. It is quantified as displacement per unit load, the inverse of stiffness. In robotic assembly, machining, polishing, and gripping, compliance absorbs positioning error, limits contact force, and protects tool, part, and robot from overload.

There are two ways to obtain it:

- **Passive compliance** comes from physical elasticity in the load path: springs, elastomer shear pads, flexures, soft fingers, or compliant cups. The behavior is fixed by geometry and material and needs no sensor, controller, or software.
- **Active compliance** is synthesized by feedback. A force, torque, position, or motor-current signal is measured, and a controller commands a motion or actuator torque so the tool *behaves* as if it had a chosen stiffness and damping.
- **Semi-active (variable) compliance** combines the two. A passive elastic element has a stiffness or lock state that a controller can change, as in lockable devices, pressure-tuned devices, and series elastic or variable-stiffness actuators.

**Key Points**

- Passive compliance is fast, robust, and inexpensive, but its stiffness, center, and travel are fixed.
- Active compliance is programmable and can regulate force, but it depends on sensing, control-loop rate, and stability margins.
- Compliances in series add, so the softest element dominates. A passive device therefore changes what an active controller sees at the contact.
- The best choice depends on error magnitude, speed, force accuracy, contact stiffness, and safety requirements, not on one approach being universally better.

### Foundations

#### Compliance and Stiffness

For small displacements, the tool-tip response to a wrench $\mathbf{w} = [f_x, f_y, f_z, m_x, m_y, m_z]^T$ is

$$\delta\mathbf{x} = \mathbf{C}\,\mathbf{w}, \qquad \mathbf{K} = \mathbf{C}^{-1}$$

where $\delta\mathbf{x}$ collects small translations and rotations, $\mathbf{C}$ is the $6\times6$ compliance matrix, and $\mathbf{K}$ is the stiffness matrix. Off-diagonal terms couple force to rotation and moment to translation. Coupling of this kind is the cause of wedging in a conventional compliant mount. A **Remote Center Compliance (RCC)** device is a passive device engineered so that at a remote point (the center of compliance) the coupling terms vanish, giving pure translation under lateral force and pure rotation under moment.

#### Series Combination

When two elastic elements carry the same load, their compliances add. In scalar form,

$$\frac{1}{k_{eq}} = \frac{1}{k_1} + \frac{1}{k_2}, \qquad \text{equivalently } c_{eq} = c_1 + c_2$$

The consequences are:

- A stiff robot in series with a soft passive device has an end stiffness close to the device stiffness.
- A soft passive device between a controller's sensor and a stiff environment lowers the stiffness the control loop sees, which widens the stable gain range (see Stability and Bandwidth).

#### Terminology

| Term | Definition |
| --- | --- |
| **Impedance** | Causality in which motion is imposed and force is produced; force as a function of motion |
| **Admittance** | Causality in which force is measured and motion is produced; motion as a function of force |
| **Virtual stiffness $K_d$** | Stiffness that a controller emulates in software, not a physical spring |
| **Selection matrix $\mathbf{S}$** | Diagonal 0/1 matrix that assigns each task-frame axis to force control or position control |
| **Force/torque (F/T) sensor** | Six-axis load cell, usually mounted between robot flange and tool |
| **Series elastic actuator (SEA)** | Actuator with a deliberate spring between motor and load, with spring deflection used as force feedback |
| **Variable stiffness actuator (VSA)** | Actuator whose mechanical stiffness can be changed during operation |
| **Loop delay** | Total latency from force measurement to actuated response, including filtering, communication, and computation |

### Architecture Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" role="img" aria-label="Passive versus active compliance architecture (svg_diagram)">
<rect x="0" y="0" width="720" height="340" fill="#ffffff" stroke="#999999" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Passive versus Active Compliance (svg_diagram)</text>
<line x1="360" y1="34" x2="360" y2="330" stroke="#bbbbbb" stroke-dasharray="4 3" />

<text x="180" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Passive: mechanical elasticity</text>
<rect x="130" y="64" width="100" height="16" fill="#bbbbbb" stroke="#333333" />
<text x="124" y="76" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">Robot flange</text>
<polyline points="180,80 180,92 168,100 192,112 168,124 192,136 180,144 180,156" fill="none" stroke="#e0a060" stroke-width="3" />
<text x="202" y="122" font-family="sans-serif" font-size="10" fill="#111111">Spring / elastomer</text>
<rect x="140" y="156" width="80" height="14" fill="#bbbbbb" stroke="#333333" />
<text x="134" y="167" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">Tool plate</text>
<rect x="165" y="170" width="30" height="30" fill="#999999" stroke="#333333" />
<text x="180" y="189" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Gripper</text>
<rect x="173" y="200" width="14" height="50" fill="#c9d6ea" stroke="#333333" />
<rect x="130" y="250" width="41" height="30" fill="#d9c7a3" stroke="#333333" />
<rect x="189" y="250" width="41" height="30" fill="#d9c7a3" stroke="#333333" />
<text x="180" y="298" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Peg meets chamfered hole</text>
<text x="180" y="314" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Contact force deflects the elastic element</text>
<text x="180" y="328" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">No sensor, controller, or software</text>

<text x="540" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Active: sensor, controller, actuator</text>
<rect x="490" y="64" width="100" height="16" fill="#bbbbbb" stroke="#333333" />
<text x="484" y="76" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">Robot flange</text>
<rect x="505" y="80" width="70" height="22" fill="#c9d6ea" stroke="#333333" />
<text x="540" y="95" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">F/T sensor</text>
<rect x="536" y="102" width="8" height="54" fill="#888888" stroke="#333333" />
<rect x="500" y="156" width="80" height="14" fill="#bbbbbb" stroke="#333333" />
<text x="494" y="167" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">Tool plate</text>
<rect x="525" y="170" width="30" height="30" fill="#999999" stroke="#333333" />
<text x="540" y="189" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Gripper</text>
<rect x="533" y="200" width="14" height="50" fill="#c9d6ea" stroke="#333333" />
<rect x="490" y="250" width="41" height="30" fill="#d9c7a3" stroke="#333333" />
<rect x="549" y="250" width="41" height="30" fill="#d9c7a3" stroke="#333333" />
<rect x="610" y="64" width="90" height="44" fill="#f4e3c8" stroke="#333333" />
<text x="655" y="84" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Controller</text>
<text x="655" y="98" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(software)</text>
<line x1="575" y1="91" x2="609" y2="91" stroke="#222222" stroke-width="1.5" marker-end="url(#acArrow)" />
<line x1="610" y1="72" x2="591" y2="72" stroke="#222222" stroke-width="1.5" marker-end="url(#acArrow)" />
<text x="655" y="124" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Force in,</text>
<text x="655" y="136" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">motion out</text>
<text x="540" y="298" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Same peg-in-hole contact</text>
<text x="540" y="314" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Force is sensed and converted in software</text>
<text x="540" y="328" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">to a motion or torque command</text>
</svg>

### Passive Compliance

#### Mechanisms

| Mechanism | Principle | Typical use | Limitations |
| --- | --- | --- | --- |
| **Elastomer or flexure RCC** | Shear elements arranged so the center of compliance lies near the mating point | Close-tolerance peg-in-hole, threaded fits | Fixed center distance and stiffness, finite travel |
| **Lateral floating (XY) unit** | Spring-centered or ball-supported lateral slide | Bolt insertion, bushing pressing, offset correction | No remote center, tilt coupling can cause wedging |
| **Angular (tilt) compliance unit** | Spherical or flexure pivot with restoring spring | Aligning flat faces, seating parts | Fixed restoring stiffness |
| **Axial (Z) compliance unit** | Spring plunger or bellows with defined stroke | Force-limited pressing, surface following, deburring contact | Force varies with stroke as $F = k z$, unsuitable for constant force |
| **Soft or underactuated fingers** | Elastic or fin-ray structures adapt to part shape | Delicate or irregular objects | Lower stiffness and positional accuracy |
| **Compliant vacuum cups (bellows)** | Bellows folds absorb height and angle variation | Picking from uneven surfaces | Limited lateral stiffness, cup wear |
| **Breakaway or overload device** | Preloaded spring or detent releases above a threshold, often with a trip switch | Crash protection for tools | Threshold set mechanically, reset needed after trip |

#### Governing Relations

For a passive device with lateral stiffness $k$ and payload mass $m$, three quantities matter.

The correcting force for a lateral error $e$ within the travel limit $\delta_{max}$ is

$$F = k\,e, \qquad e \leq \delta_{max}$$

Beyond $\delta_{max}$ the device bottoms out and behaves as rigid. Gravity sag with a horizontal tool axis is

$$\delta_g = \frac{m\,g}{k}$$

and the lateral natural frequency, ignoring coupling with tilt and payload rotational inertia, is

$$f_n \approx \frac{1}{2\pi}\sqrt{\frac{k}{m}}, \qquad \zeta = \frac{D}{2\sqrt{k\,m}}$$

Here $D$ is the viscous or material damping coefficient. Elastomer elements provide inherent damping, while metal flexures are lightly damped and can ring after fast stops.

**Key Points**

- Passive response is limited only by the device's own mechanics, not by any sensing or computation latency.
- The stiffness trade-off is fixed at design time: soft devices correct errors with little force but sag under tool weight, and stiff devices resist sag but need more insertion force.
- Elastomer stiffness can drift with temperature, aging, and creep, so a nominal value should be checked in the actual environment [Unverified: magnitude is material-specific].

### Active Compliance

#### Impedance Control

Impedance control makes the tool behave like a virtual mass-spring-damper about a desired trajectory $\mathbf{x}_d$. With $\tilde{\mathbf{x}} = \mathbf{x} - \mathbf{x}_d$, the target relation between external force and motion error is

$$\mathbf{f}_{ext} = \mathbf{M}_d\,\ddot{\tilde{\mathbf{x}}} + \mathbf{D}_d\,\dot{\tilde{\mathbf{x}}} + \mathbf{K}_d\,\tilde{\mathbf{x}}$$

A simplified joint-torque implementation, omitting inertia shaping and Coriolis compensation, is

$$\boldsymbol{\tau} = \mathbf{g}(\mathbf{q}) + \mathbf{J}^T(\mathbf{q})\left[\mathbf{K}_d(\mathbf{x}_d - \mathbf{x}) + \mathbf{D}_d(\dot{\mathbf{x}}_d - \dot{\mathbf{x}})\right]$$

where $\mathbf{g}(\mathbf{q})$ is gravity compensation and $\mathbf{J}$ is the manipulator Jacobian. This form requires torque-controllable joints, as in robots with joint torque sensing or series elastic joints. Many collaborative robots offer it as a built-in Cartesian mode.

#### Admittance Control

Admittance control measures the contact force and computes a compliant motion offset that a stiff position controller then executes:

$$\mathbf{M}_d\,\ddot{\tilde{\mathbf{x}}} + \mathbf{D}_d\,\dot{\tilde{\mathbf{x}}} + \mathbf{K}_d\,\tilde{\mathbf{x}} = \mathbf{f}_{ext}, \qquad \mathbf{x}_c = \mathbf{x}_d + \tilde{\mathbf{x}}$$

where $\mathbf{x}_c$ is the position command sent to the robot. In steady state $\tilde{\mathbf{x}} = \mathbf{K}_d^{-1}\mathbf{f}_{ext}$, so the virtual compliance is $\mathbf{C}_d = \mathbf{K}_d^{-1}$. Critical damping per axis satisfies

$$D_d = 2\sqrt{M_d\,K_d}, \qquad \omega_n = \sqrt{\frac{K_d}{M_d}}$$

A common discrete implementation with sample period $T$ uses semi-implicit Euler integration:

$$\ddot{\tilde{x}}_k = \frac{f_k - D_d\,\dot{\tilde{x}}_{k-1} - K_d\,\tilde{x}_{k-1}}{M_d}, \quad \dot{\tilde{x}}_k = \dot{\tilde{x}}_{k-1} + T\,\ddot{\tilde{x}}_k, \quad \tilde{x}_k = \tilde{x}_{k-1} + T\,\dot{\tilde{x}}_k$$

#### Impedance versus Admittance

| Aspect | Impedance control | Admittance control |
| --- | --- | --- |
| **Input / output** | Measured motion in, force or torque out | Measured force in, motion command out |
| **Typical hardware** | Torque-controlled or series elastic joints | Position-controlled industrial robot plus wrist F/T sensor |
| **Free-space accuracy** | Depends on model and friction compensation | High, since the position loop is stiff |
| **Contact with stiff surfaces** | Generally handled well when set soft | Generally more prone to instability at high gain, since a stiff position loop and sensor delay sit in the force path |
| **Force sensing needed** | Optional, torque estimates may suffice | Required, with gravity and tool-mass compensation |
| **Retrofit** | Requires suitable joints or controller access | Add-on sensor and software layer |

These are general tendencies. Specific robots, sensors, and controller implementations can invert them [Unverified].

#### Hybrid Force/Position Control

Many tasks need force control along some axes and position control along others, such as pressing down on a surface while sliding along it. A diagonal selection matrix $\mathbf{S}$ assigns axes:

$$\mathbf{x}_c = (\mathbf{I} - \mathbf{S})\,\mathbf{x}_{pos} + \mathbf{S}\,\mathbf{x}_{force}$$

where $\mathbf{x}_{pos}$ follows the programmed trajectory and $\mathbf{x}_{force}$ is produced by a force regulator, for example an integral law $\Delta x_f[k+1] = \Delta x_f[k] - \beta\,(f[k] - f_d)$ with gain $\beta$ in m/N. The task frame in which $\mathbf{S}$ is defined should align with the contact surface, and errors in that alignment couple axes.

#### Active Implementation Options

| Option | Sensing | Notes |
| --- | --- | --- |
| **Cartesian impedance mode** | Joint torque sensors or motor-current model | Built into some collaborative robots, best for torque-controlled joints |
| **Wrist F/T admittance layer** | Six-axis F/T sensor at flange | Works with position-controlled robots, needs tool calibration and drift handling |
| **Force-guarded move** | Force threshold or contact detection | Stops or switches behavior on contact, a discrete form of active compliance |
| **Search patterns with force trigger** | Force or depth signal | Spiral or raster search until the peg drops in, adds cycle time |
| **Gripper force control** | Motor current or finger load cell | Regulates grip force on electric grippers, sets finger compliance in software |
| **Sensorless (current-based) compliance** | Motor-current estimation | Low cost, but friction and modeling error limit accuracy [Unverified] |

#### Practical Requirements

- **Sensor calibration**: tool mass, center of mass, and sensor bias must be identified so that gravity and inertial loads are removed. Otherwise a static tool is read as a contact force.
- **Filtering**: low-pass filtering reduces noise but adds phase lag that reduces stability margin.
- **Sensor placement**: an F/T sensor on the robot side of a passive device measures the force through the device. One on the tool side measures the contact force directly but excludes elastic-element dynamics.
- **Workspace and joint limits**: virtual compliance can drive the robot away from the nominal path, so limits on displacement, velocity, and force are typically added.

### Semi-Active and Hybrid Approaches

| Approach | Mechanism | Benefit | Trade-off |
| --- | --- | --- | --- |
| **Lockable compliance** | Passive device with pneumatic or mechanical lock | Rigid during fast transport, compliant only during mating | Added valve and control logic, lock repeatability |
| **Pressure-tuned compliance** | Pneumatic chamber whose pressure sets stiffness or force | Adjustable stiffness or constant-force behavior | Compressor dependence, response limited by pneumatics |
| **Series elastic actuator** | Spring between motor and load, deflection measured for force feedback | Force fidelity, shock tolerance, safety | Lower force bandwidth than a rigid drive, reduced position stiffness |
| **Variable stiffness actuator** | Mechanism that changes spring preload or lever ratio | Stiffness selected per task phase | Mechanical complexity, added mass |
| **Jamming or electro/magnetorheological elements** | Material stiffness switched by vacuum, field, or fluid state | Compliant to rigid transitions | Limited maturity and load capacity in production tooling [Inference] |
| **Passive device plus active force loop** | Compliant layer between robot and contact, force loop on top | Wider stable gain range, fast local absorption of shocks | Extra stack height and payload, sag to manage |
| **Instrumented passive device** | Passive compliance with deflection sensing | Fast passive correction plus jam detection | Added wiring and calibration |

### Stability and Bandwidth

#### Why Active Compliance Has Limits

An active loop is a sampled feedback system. Its performance is limited by sensor noise, filter lag, computation and communication delay, the inner position or torque loop bandwidth, and the environment stiffness. A widely used guideline is that the outer compliance loop bandwidth should be kept well below the inner loop bandwidth, often by a factor of several [Inference]. Passive devices have no such loop, but they have their own mechanical resonance.

#### A Simplified Stability Model

Consider an integral force-regulation law acting on an ideal inner position loop. Let the contact have stiffness $k_{c}$ as seen by the force sensor, and let $e[k] = f[k] - f_d$ be the force error. With gain $\beta$ (m/N), the update $x[k+1] = x[k] - \beta\,e[k-n]$ gives, with $a = \beta\,k_{c}$:

$$e[k+1] = e[k] - a\,e[k-n]$$

- With **no delay** ($n = 0$), the pole is $z = 1 - a$, stable for $0 < a < 2$.
- With **one sample of delay** ($n = 1$), the characteristic equation is $z^2 - z + a = 0$. For complex roots, $|z| = \sqrt{a}$, so stability requires $0 < a < 1$.

The stable gain limit is therefore $\beta < 2/k_c$ without delay and $\beta < 1/k_c$ with one sample of delay. A stiffer contact forces a smaller gain and hence a slower force loop. This is a deliberately simple model. Real systems have sensor dynamics, inner-loop dynamics, and multiple delays, so it indicates trends and does not replace identification and testing [Inference].

#### Effect of a Series Passive Device

If the force sensor sits on the robot side of a passive device of stiffness $k_{dev}$ and the environment has stiffness $k_e$, the loop sees

$$k_{c} = \frac{k_{dev}\,k_e}{k_{dev} + k_e} \approx k_{dev} \quad \text{when } k_e \gg k_{dev}$$

Since compliances add, $1/k_c = 1/k_e + 1/k_{dev}$. The stable gain limit becomes $\beta < 1/k_c$, which is larger than the bare-contact limit by the ratio $k_e / k_c$. This is the principle behind adding a compliant layer to force-controlled tools, and behind series elastic actuators.

### Worked Example

**Example**

A compliant lateral device with $k_c = 2.0\times10^{4}\ \text{N/m}$ (20 N/mm) carries a 1.5 kg tool. The robot's own end stiffness is $k_r = 1.0\times10^{5}\ \text{N/m}$. A peg has a lateral error $e = 0.5\ \text{mm}$. For the active alternative, an admittance controller uses $M_d = 2\ \text{kg}$ and $K_d = 2.0\times10^{4}\ \text{N/m}$ with critical damping. The contact stiffness of a rigid fixture is $k_e = 1.0\times10^{6}\ \text{N/m}$ and the loop has one sample of delay.

Series stiffness of robot and passive device:

$$k_{eq} = \frac{k_r k_c}{k_r + k_c} = \frac{10^{5}\times 2\times10^{4}}{1.2\times10^{5}} \approx 16{,}667\ \text{N/m}$$

Passive correcting force, gravity sag, and natural frequency:

$$F = k_c\,e = 2\times10^{4}\times 5\times10^{-4} = 10\ \text{N}$$



$$\delta_g = \frac{1.5\times9.81}{2\times10^{4}} \approx 0.736\ \text{mm}, \qquad f_n = \frac{1}{2\pi}\sqrt{\frac{2\times10^{4}}{1.5}} \approx 18.4\ \text{Hz}$$

Active admittance design:

$$D_d = 2\sqrt{2\times 2\times10^{4}} = 400\ \text{N·s/m}, \qquad \omega_n = \sqrt{\frac{2\times10^{4}}{2}} = 100\ \text{rad/s} \approx 15.9\ \text{Hz}$$

Gain limits for the force-regulation loop with one sample of delay:

$$\beta_{max,\,bare} = \frac{1}{k_e} = 1.0\ \mu\text{m/N}, \qquad k_c^{eff} = \frac{k_c k_e}{k_c + k_e} \approx 19{,}608\ \text{N/m}, \qquad \beta_{max,\,device} = \frac{1}{k_c^{eff}} = 51\ \mu\text{m/N}$$

**Output**

- The passive device corrects 0.5 mm with about 10 N of contact force and no software. Its cost is about 0.74 mm of sag with a horizontal tool axis, comparable in size to the error being corrected.
- The admittance controller can emulate the same 20 N/mm stiffness, and gravity is removed by compensation rather than absorbed as sag. However, its 15.9 Hz virtual dynamics must sit well below the bandwidth of the sensor, filter, and position loop.
- Against a rigid fixture, one sample of delay limits the force-loop gain to 1.0 µm/N. Adding the 20 N/mm passive device raises the limit to 51 µm/N, so the passive layer buys a much wider stable gain range.

### Example Code: Compliance Sizing and Stability Check

The sketch reproduces the calculations above. Real systems show nonlinear stiffness, sensor dynamics, and multi-sample delays, so results should be validated by measurement.

```python
import math

def series_stiffness(k1, k2):
    return k1 * k2 / (k1 + k2)

def admittance_params(m_d, k_d, zeta=1.0):
    d_d = 2.0 * zeta * math.sqrt(m_d * k_d)
    wn = math.sqrt(k_d / m_d)
    return d_d, wn, wn / (2.0 * math.pi)

def max_pole_magnitude(a, delay_samples):
    """Integral force-regulation loop: e[k+1] = e[k] - a * e[k - delay]."""
    if delay_samples == 0:
        return abs(1.0 - a)
    disc = 1.0 - 4.0 * a          # z^2 - z + a = 0
    if disc < 0.0:
        return math.sqrt(a)
    return (1.0 + math.sqrt(disc)) / 2.0

def max_stable_gain(k_contact, delay_samples):
    """Largest beta (m/N) for stability of a = beta * k_contact."""
    return (2.0 if delay_samples == 0 else 1.0) / k_contact

# Passive device: 20 N/mm lateral stiffness, 1.5 kg tool, robot end stiffness 100 N/mm
k_c, k_r, m = 2.0e4, 1.0e5, 1.5
print(f"Series stiffness (robot + device): {series_stiffness(k_r, k_c) / 1e3:.1f} N/mm")
print(f"Passive force for 0.5 mm error: {k_c * 0.5e-3:.1f} N")
print(f"Gravity sag, horizontal axis: {m * 9.81 / k_c * 1e3:.3f} mm")
print(f"Passive lateral natural frequency: {math.sqrt(k_c / m) / (2.0 * math.pi):.2f} Hz")

# Active admittance design
d_d, wn, fn = admittance_params(2.0, 2.0e4)
print(f"Admittance: D_d = {d_d:.1f} N*s/m, wn = {wn:.1f} rad/s ({fn:.2f} Hz)")

# Stability against a rigid fixture
k_e = 1.0e6
for beta in (4.0e-7, 1.5e-6):
    a = beta * k_e
    for n in (0, 1):
        mag = max_pole_magnitude(a, n)
        verdict = "stable" if mag < 1.0 else "unstable"
        print(f"a = {a:.1f}, delay = {n}: max |z| = {mag:.3f} -> {verdict}")

# Effect of a series passive device on the stable gain range
k_eff = series_stiffness(k_e, k_c)
print(f"Contact stiffness seen with device: {k_eff:.1f} N/m")
print(f"Max stable gain, bare (1-sample delay): {max_stable_gain(k_e, 1) * 1e6:.1f} um/N")
print(f"Max stable gain, with device (1-sample delay): {max_stable_gain(k_eff, 1) * 1e6:.1f} um/N")
```

**Output**

```plaintext
Series stiffness (robot + device): 16.7 N/mm
Passive force for 0.5 mm error: 10.0 N
Gravity sag, horizontal axis: 0.736 mm
Passive lateral natural frequency: 18.38 Hz
Admittance: D_d = 400.0 N*s/m, wn = 100.0 rad/s (15.92 Hz)
a = 0.4, delay = 0: max |z| = 0.600 -> stable
a = 0.4, delay = 1: max |z| = 0.632 -> stable
a = 1.5, delay = 0: max |z| = 0.500 -> stable
a = 1.5, delay = 1: max |z| = 1.225 -> unstable
Contact stiffness seen with device: 19607.8 N/m
Max stable gain, bare (1-sample delay): 1.0 um/N
Max stable gain, with device (1-sample delay): 51.0 um/N
```

### Side-by-Side Comparison

| Criterion | Passive compliance | Active compliance |
| --- | --- | --- |
| **Response** | Immediate, set by mechanical natural frequency and damping | Limited by sensing, filtering, delay, and inner-loop bandwidth (often millisecond-scale control cycles, robot-dependent) [Unverified] |
| **Stiffness adjustment** | Fixed, changed only by swapping elements or using a semi-active variant | Software-selectable per axis and per task phase |
| **Force regulation** | Force follows deflection ($F = k\,x$), not constant | Can regulate a target force or force profile |
| **Sensing and software** | None | F/T sensor or torque sensing, calibration, controller tuning |
| **Cost and integration** | Generally lower, mounts mechanically | Generally higher, needs sensor, controller access, and commissioning |
| **Repeatability** | Affected by hysteresis, elastomer creep, and temperature | Affected by sensor drift, calibration, and model error |
| **Gravity handling** | Sags under tool weight unless stiffness or lock is adequate | Gravity compensation removes the load, given accurate tool data |
| **Range of correctable error** | Limited by device travel | Limited by robot workspace and programmed displacement limits |
| **Failure behavior** | Elastic return to neutral, mechanical wear | Software or sensor fault can drive unwanted motion, so safe limits and monitoring are needed |
| **Contact stability** | No feedback loop to destabilize | Loop gain must respect contact stiffness and delay |
| **Best suited to** | High-speed, repeatable close-tolerance mating, crash protection, harsh environments | Variable parts, force-controlled processes, polishing, deburring, adaptive assembly |

**Key Points**

- Passive compliance excels at absorbing small, fast, repeatable errors at low cost and with high reliability.
- Active compliance excels where the required force, path, or stiffness changes between parts or phases.
- Combining them, with a passive layer for shocks and stability and an active loop for force accuracy, is common in demanding contact tasks.

### Selection Logic

```mermaid
flowchart TD
    A[Task: contact type, error budget, cycle time, force accuracy] --> B{Need a specified or measured contact force?}
    B -- Yes --> C{Robot supports torque or force-sensed control?}
    C -- Yes --> D[Active: impedance or admittance control]
    C -- No --> E[Add F/T sensor for admittance, or compliant device with deflection sensing]
    B -- No --> F{Errors small, direction-known, and repeatable?}
    F -- Yes --> G[Passive: RCC, floating unit, soft fingers]
    F -- No --> H{Stiffness must change between phases?}
    H -- Yes --> I[Semi-active: lockable or pressure-tuned device, or VSA]
    H -- No --> J[Passive plus search strategy or vision]
    D --> K{Stiff contact and significant loop delay?}
    K -- Yes --> L[Add series passive compliance to widen stable gain range]
    K -- No --> M[Validate with worst-case tolerances and fault injection]
    E --> M
    G --> M
    I --> M
    J --> M
    L --> M
```

### Selection Workflow

1. **Characterise the contact**: mating clearance, contact stiffness, friction, part mass, and whether force or position is the controlled quantity.
2. **Build the error budget**: robot repeatability, fixture and part tolerances, and expected tilt and offset ranges.
3. **Check whether passive travel suffices**: compare the worst-case error with device travel, and check sag and natural frequency against tool mass and motion profile.
4. **Decide whether force must be regulated**: if a target force or profile is required, plan for active control or an instrumented device.
5. **Match to the robot**: torque-controlled joints suit impedance control, and position-controlled robots suit an F/T-sensor admittance layer.
6. **Check stability**: estimate loop delay and contact stiffness, choose gains within the stable range, and consider a series passive layer if the margin is thin.
7. **Add protection**: force, displacement, and velocity limits, plus collision detection.
8. **Validate on production parts** at cycle speed, including worst-case tolerance stacks, temperature range, and injected sensor faults.

### Failure Modes and Remedies

| Failure mode | Typical cause | Remedy |
| --- | --- | --- |
| Wedging or jamming during mating | Tilt coupling from a floating unit, poor center location | Use an RCC with the center at the mating point, improve chamfers and alignment |
| Tool sag | Passive stiffness too low for tool mass | Stiffer elements, lockable device, or active gravity compensation |
| Ringing after fast stops | Passive resonance near motion-profile content | Smoother profiles, more damping, lock during transport |
| Stiffness drift | Elastomer creep, aging, temperature | Scheduled inspection, temperature-compatible elastomer, recalibration |
| Bottoming out | Error exceeds passive travel or virtual displacement limit | Improve fixturing or vision, use a larger-travel device |
| Controller oscillation on contact | Gain too high for contact stiffness and delay | Lower gain, reduce delay, add series passive compliance |
| False contact readings | Poor tool-mass calibration or sensor drift | Recalibrate, re-zero before each cycle, temperature compensation |
| Slow force response | Heavy filtering or low control rate | Increase rate, revise filter, reduce virtual inertia |
| Unexpected drift under compliance | Virtual stiffness too low or offset in force reading | Displacement limits, bias correction, higher stiffness |
| Sensor or software fault | Cable damage, dropped communication | Watchdogs, plausibility checks, safe-stop response |

### Safety and Protective Role

Compliance also serves a protective function:

- **Crash protection**: passive breakaway devices decouple the tool under overload and signal a trip switch so the robot stops. They act mechanically even if control software fails.
- **Collaborative operation**: active compliance and force limiting are common ways to meet contact-force requirements. The applicable requirements are set by ISO 10218 and ISO/TS 15066, and the current editions should be checked for a specific application.
- **Safety-related functions**: any control function that a safety argument depends on, such as force limiting or stopping, should be designed and validated to the required performance level, for example under ISO 13849-1, with the level set by risk assessment.
- **Defense in depth**: a passive element that stays effective when software fails complements an active loop whose safety depends on sensors and code.

**Conclusion**

Passive and active compliance solve the same problem in different ways. Passive devices bake elasticity into the load path, giving instant, sensor-free, robust error absorption with fixed stiffness and finite travel. Active methods create compliance in software, giving programmable stiffness and controlled force, at the cost of sensing, tuning, and stability limits set by delay and contact stiffness. Because compliances add in series, the two combine well: a passive layer handles fast shocks and widens the stable gain range, while an active loop supplies force accuracy and adaptability. The right choice comes from the error budget, force requirement, cycle time, robot capability, and safety case.

**Related Topics**

- Remote Center Compliance (RCC) device design and center-distance matching
- Lockable and pressure-adjustable compliance units
- Series elastic and variable stiffness actuators
- Impedance and admittance controller tuning and passivity analysis
- Hybrid force/position control and task-frame formalism
- Force/torque sensor calibration, gravity compensation, and drift handling
- Force-guided search strategies for peg-in-hole assembly
- Overload and collision protection devices with trip sensing
- Soft and underactuated finger design as distributed passive compliance
- Collaborative-robot contact force limiting and safety validation