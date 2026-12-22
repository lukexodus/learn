## Voice coil and linear motor actuators


### Overview

Voice coil actuators (VCAs) and linear motors are **direct-drive electromagnetic actuators**. A current-carrying conductor sits in a permanent-magnet field and produces force along a straight axis. No gearbox, lead screw, belt, or cam sits between the motor and the load. Both families rest on the same physics (the Lorentz force, defined below) and differ mainly in stroke, commutation, magnetic-circuit topology, and force range.

For end-effectors and tooling, these actuators matter because they provide:

- **Force-proportional-to-current behavior**, which allows precise, repeatable, controllable contact forces.
- **Zero or near-zero backlash and low friction**, giving high bandwidth, good backdrivability, and sub-micron resolution when paired with a suitable sensor.
- **High acceleration** from a light moving mass, which enables fast pick-and-place heads, dispensing heads, and fast tool servos.
- **Inherent compliance control**, because current limiting directly limits output force.

**Key Points**

- A VCA is a single-phase, non-commutated linear actuator, usually with a short stroke (sub-millimeter to tens of millimeters) and the highest force-control fidelity.
- A linear motor is usually a three-phase, commutated permanent-magnet synchronous machine unrolled onto a straight track. It offers long stroke, high thrust, and high speed.
- Force follows $F = K_f i$, so force control reduces to current control.
- Heat in the coil, not magnetic saturation, usually sets the continuous force limit.
- Holding a load against gravity costs continuous power in these actuators, so counterbalancing and fail-safe design are essential on vertical axes.

### Operating Principle

#### Lorentz Force and Force Constant

The **Lorentz force** is the force on a conductor of length $\ell$ carrying current $i$ in a perpendicular magnetic flux density $B$:

$$F = B\,\ell\,i$$

For a cylindrical coil with $N$ turns of mean radius $r_c$ fully inside a radial field, the active conductor length is $\ell = 2\pi r_c N$. The **force constant** is

$$K_f = B\,\ell \quad [\mathrm{N/A}]$$

A conductor moving at velocity $v$ through the field generates a **back-EMF** (a voltage opposing the applied voltage, proportional to speed):

$$e = B\,\ell\,v = K_e\,v$$

In SI units, $K_e$ (V·s/m) is numerically equal to $K_f$ (N/A). This follows from energy conservation: the electrical power converted to motion, $e\,i$, equals the mechanical power $F\,v$.

#### Electrical and Mechanical Equations

$$V = iR + L\frac{di}{dt} + K_e v$$



$$m\ddot{x} = K_f i - b\dot{x} - kx - F_{ext}$$

Here $R$ is the coil resistance, $L$ its inductance, $m$ the moving mass, $b$ viscous damping, $k$ any suspension (flexure or spring) stiffness, and $F_{ext}$ the external load. With $k = 0$ and $F_{ext} = 0$, the voltage-to-position transfer function is

$$\frac{X(s)}{V(s)} = \frac{K_f}{s\left[(Ls+R)(ms+b) + K_f K_e\right]}$$

Useful derived quantities:

- Electrical time constant: $\tau_e = L/R$.
- Mechanical time constant under voltage drive, with $b \approx 0$: $\tau_m = \dfrac{mR}{K_f^2}$.
- Natural frequency with a flexure or spring: $\omega_n = \sqrt{k/m}$.
- Peak acceleration capability: $a = F/m$. This is why a light moving mass matters so much.

#### Motor Constant and Thermal Limits

The **motor constant** measures how efficiently a motor converts electrical power into force, independent of winding choice:

$$K_m = \frac{K_f}{\sqrt{R}} \quad [\mathrm{N/\sqrt{W}}]$$



$$F = K_m\sqrt{P}, \qquad P = i^2 R$$

Copper winding resistance rises with temperature:

$$R(T) = R_{25}\left[1 + \alpha_{Cu}(T - 25)\right], \qquad \alpha_{Cu} \approx 0.00393\ \mathrm{K^{-1}}$$

Steady-state coil temperature rise is $\Delta T = P\,R_{th}$, where $R_{th}$ is the coil-to-ambient thermal resistance in K/W. Because $R$ depends on temperature, $P$ and $\Delta T$ must be solved together. The sizing example below does this.

Permanent-magnet flux also falls as temperature rises. For NdFeB magnets the remanence temperature coefficient is on the order of −0.1 %/K, so hot actuators deliver somewhat less force per ampere [Inference: the exact effect depends on magnet grade and magnetic circuit design].

#### Coil Geometry: Overhung and Underhung

- **Overhung coil**: the coil is longer than the magnetic gap, so a constant number of turns stays in the field across the stroke. This gives a very flat $K_f$ versus position, at the cost of extra moving mass and resistance.
- **Underhung coil**: the coil is shorter than the magnet gap, so the coil stays fully in the field. This gives lower mass and resistance but requires a longer, costlier magnet structure.

### Voice Coil Actuator Construction and Variants

A typical moving-coil VCA contains a back-iron housing that carries return flux, a radially magnetized magnet (commonly NdFeB, or SmCo for higher temperature), a center pole, an air gap, a coil wound on or bonded to a bobbin, and a guide (bushing, linear bearing, or flexure).

(Axial cross-section of a cylindrical moving-coil VCA, drawn as raw SVG:)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Moving-Coil Voice Coil Actuator, Axial Cross-Section (svg_diagram)</text>
<rect x="120" y="130" width="30" height="170" fill="#8e9aa6" stroke="#333333" />
<rect x="490" y="130" width="30" height="170" fill="#8e9aa6" stroke="#333333" />
<rect x="120" y="270" width="400" height="30" fill="#8e9aa6" stroke="#333333" />
<rect x="150" y="150" width="30" height="120" fill="#e07a5f" stroke="#333333" />
<rect x="460" y="150" width="30" height="120" fill="#e07a5f" stroke="#333333" />
<rect x="250" y="165" width="140" height="105" fill="#c3ccd5" stroke="#333333" />
<rect x="200" y="150" width="30" height="80" fill="#f2c14e" stroke="#333333" />
<rect x="410" y="150" width="30" height="80" fill="#f2c14e" stroke="#333333" />
<rect x="200" y="126" width="240" height="24" fill="#6aa84f" stroke="#333333" />
<rect x="310" y="80" width="20" height="46" fill="#6aa84f" stroke="#333333" />
<line x1="320" y1="76" x2="320" y2="40" stroke="#c0392b" stroke-width="3" marker-end="url(#vca-arrow-red)" />
<text x="334" y="62" font-size="13" font-weight="bold" fill="#c0392b">F = Kf · i</text>
<circle cx="215" cy="190" r="9" fill="#ffffff" stroke="#111111" />
<line x1="209" y1="184" x2="221" y2="196" stroke="#111111" stroke-width="1.5" />
<line x1="221" y1="184" x2="209" y2="196" stroke="#111111" stroke-width="1.5" />
<circle cx="425" cy="190" r="9" fill="#ffffff" stroke="#111111" />
<circle cx="425" cy="190" r="3" fill="#111111" />
<line x1="184" y1="252" x2="246" y2="252" stroke="#1f4e79" stroke-width="2.5" marker-end="url(#vca-arrow-blue)" />
<line x1="456" y1="252" x2="394" y2="252" stroke="#1f4e79" stroke-width="2.5" marker-end="url(#vca-arrow-blue)" />
<text x="215" y="246" text-anchor="middle" font-size="12" fill="#1f4e79" font-weight="bold">B</text>
<text x="425" y="246" text-anchor="middle" font-size="12" fill="#1f4e79" font-weight="bold">B</text>
<text x="135" y="220" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">1</text>
<text x="505" y="220" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">1</text>
<text x="165" y="215" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">2</text>
<text x="475" y="215" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">2</text>
<text x="320" y="225" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">3</text>
<text x="215" y="222" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">4</text>
<text x="425" y="222" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">4</text>
<text x="320" y="143" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">5</text>
<text x="320" y="108" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">6</text>
<text x="40" y="326" font-size="12" fill="#111111">1 Back-iron housing (flux return path)</text>
<text x="40" y="344" font-size="12" fill="#111111">2 Radially magnetized ring magnet</text>
<text x="40" y="362" font-size="12" fill="#111111">3 Center pole (flux path)</text>
<text x="340" y="326" font-size="12" fill="#111111">4 Moving coil (× current in, • current out)</text>
<text x="340" y="344" font-size="12" fill="#111111">5 Bobbin plate 6 Output shaft to tool</text>
<text x="340" y="362" font-size="12" fill="#111111">Blue arrows: radial flux density B in the gap</text>
</svg>

The radial field crosses the gap and the coil current circulates around the axis. Every conductor segment therefore experiences an axial force of the same sign, and reversing the current reverses the force.

#### Variant Summary

| Variant | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Moving-coil cylindrical | Coil on a bobbin moves in the magnet gap | Light mover, high acceleration, flat force profile | Flexing cable to the moving coil; wear on guide |
| Moving-magnet | Magnet assembly moves; coil is stationary | No flexing cable, good heat path from the coil to the housing | Heavier mover |
| Flat or rectangular | Coil and magnet arrays in a planar layout | Low profile, compact in one axis | Lower force density per volume |
| Flexure-guided | Leaf or diaphragm flexures guide the mover | No friction or stiction, no particle generation, nanometer-class resolution with a suitable sensor | Short stroke, added stiffness, flexure resonances |
| Rotary (limited-angle) voice coil | Arc-shaped coil, limited rotation | Fast swing motion, e.g. wrist-like or lever tools | Limited angle |
| Dual-coil or bidirectional | Two coils or a bipolar field | Higher force or tailored force-stroke curves | More complex wiring and drive |

### Linear Motor Types

A **linear synchronous motor** can be pictured as a rotary permanent-magnet brushless motor cut open and unrolled. The part carrying windings is called the **forcer** (or primary), and the part carrying magnets is the **magnet track** (or secondary). Three-phase currents in the forcer create a traveling magnetic field that locks onto the magnet track and produces thrust.

(Layout of a flat permanent-magnet linear synchronous motor, drawn as raw SVG:)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="700" height="300" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Flat Permanent-Magnet Linear Synchronous Motor Layout (svg_diagram)</text>
<line x1="260" y1="58" x2="420" y2="58" stroke="#c0392b" stroke-width="3" marker-end="url(#lm-arrow-red)" />
<text x="430" y="62" font-size="12" fill="#c0392b" font-weight="bold">Thrust F (travel direction)</text>
<rect x="150" y="80" width="280" height="20" fill="#6aa84f" stroke="#333333" />
<text x="290" y="95" text-anchor="middle" font-size="11" fill="#111111">Forcer mount plate (moving, carries end-effector)</text>
<rect x="150" y="100" width="46" height="60" fill="#f2c14e" stroke="#333333" />
<rect x="197" y="100" width="46" height="60" fill="#f2c14e" stroke="#333333" />
<rect x="243" y="100" width="46" height="60" fill="#f2c14e" stroke="#333333" />
<rect x="290" y="100" width="46" height="60" fill="#f2c14e" stroke="#333333" />
<rect x="337" y="100" width="46" height="60" fill="#f2c14e" stroke="#333333" />
<rect x="383" y="100" width="46" height="60" fill="#f2c14e" stroke="#333333" />
<text x="173" y="135" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">A</text>
<text x="220" y="135" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">B</text>
<text x="266" y="135" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">C</text>
<text x="313" y="135" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">A</text>
<text x="360" y="135" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">B</text>
<text x="406" y="135" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">C</text>
<text x="440" y="166" font-size="11" fill="#111111">air gap g</text>
<rect x="70" y="170" width="70" height="30" fill="#e07a5f" stroke="#333333" />
<rect x="140" y="170" width="70" height="30" fill="#6fa8dc" stroke="#333333" />
<rect x="210" y="170" width="70" height="30" fill="#e07a5f" stroke="#333333" />
<rect x="280" y="170" width="70" height="30" fill="#6fa8dc" stroke="#333333" />
<rect x="350" y="170" width="70" height="30" fill="#e07a5f" stroke="#333333" />
<rect x="420" y="170" width="70" height="30" fill="#6fa8dc" stroke="#333333" />
<rect x="490" y="170" width="70" height="30" fill="#e07a5f" stroke="#333333" />
<rect x="560" y="170" width="70" height="30" fill="#6fa8dc" stroke="#333333" />
<text x="105" y="191" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">N</text>
<text x="175" y="191" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">S</text>
<text x="245" y="191" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">N</text>
<text x="315" y="191" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">S</text>
<text x="385" y="191" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">N</text>
<text x="455" y="191" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">S</text>
<text x="525" y="191" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">N</text>
<text x="595" y="191" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">S</text>
<rect x="70" y="200" width="560" height="20" fill="#8e9aa6" stroke="#333333" />
<text x="350" y="214" text-anchor="middle" font-size="11" fill="#111111">Steel back plate (magnet track)</text>
<line x1="70" y1="222" x2="70" y2="250" stroke="#555555" />
<line x1="140" y1="222" x2="140" y2="250" stroke="#555555" />
<line x1="210" y1="222" x2="210" y2="250" stroke="#555555" />
<line x1="350" y1="222" x2="350" y2="250" stroke="#555555" />
<line x1="72" y1="244" x2="138" y2="244" stroke="#222222" stroke-width="1.5" marker-start="url(#lm-arrow)" marker-end="url(#lm-arrow)" />
<line x1="212" y1="244" x2="348" y2="244" stroke="#222222" stroke-width="1.5" marker-start="url(#lm-arrow)" marker-end="url(#lm-arrow)" />
<text x="105" y="264" text-anchor="middle" font-size="12" fill="#111111">τp (pole pitch)</text>
<text x="280" y="264" text-anchor="middle" font-size="12" fill="#111111">2τp = one electrical period (360°)</text>
<text x="350" y="288" text-anchor="middle" font-size="12" fill="#111111">3 coils per 2 magnet poles: coil pitch = 2τp/3 = 120° electrical (phase labels follow the chosen positive direction)</text>
</svg>

The electrical angle advances $\pi$ radians for every pole pitch $\tau_p$ of travel:

$$\theta_e = \frac{\pi x}{\tau_p} + \theta_0$$

where $\theta_0$ is the commutation offset between the encoder zero and the magnet field. The electrical frequency at speed $v$ is $f_e = v/(2\tau_p)$. For a surface-mounted permanent-magnet machine, using peak-amplitude dq conventions, thrust is

$$F = \frac{3}{2}\,\frac{\pi}{\tau_p}\,\lambda_{pm}\,i_q$$

where $\lambda_{pm}$ is the permanent-magnet flux linkage per phase and $i_q$ is the torque-producing (quadrature) current. The force constant is therefore $K_f = \frac{3\pi}{2\tau_p}\lambda_{pm}$ in N per peak ampere. Datasheets often quote N per RMS ampere, which is larger by a factor of $\sqrt{2}$, so always check the convention.

#### Linear Motor Topologies

| Topology | Construction | Strengths | Limitations |
| --- | --- | --- | --- |
| Iron-core flat (PMLSM) | Slotted laminated-iron forcer over a magnet track | Highest thrust density, good heat path | Cogging force, large attractive normal force to the track |
| Ironless (coreless) flat or U-channel | Coils in epoxy, moving between two magnet rows | No cogging, no attractive force, low moving mass, smooth motion | Lower thrust density; coil heat path is harder |
| Slotless | Winding on a smooth iron back yoke | Low cogging, simpler construction | Larger effective air gap, less force per volume |
| Tubular (rod-type) | Magnet rod slides through a cylindrical coil stack | Compact, symmetric, no net attractive force, easy to sealed-package | Rod deflection limits stroke and length; thinner thermal path |
| Linear stepper (Sawyer) | Toothed forcer on a toothed platen, often with air bearing | Open-loop positioning | Resonance, stall, lower efficiency |
| Linear induction | Traveling field induces current in a conductive secondary | No magnets on the track | Lower efficiency and force density; rare in precision tools |
| Linear switched reluctance | Salient-pole forcer and passive toothed track | Robust, no magnets | Force ripple, nonlinear control |

#### Cogging and Attractive Force

- **Cogging force** is a position-dependent force ripple caused by the interaction between iron teeth and the magnet pattern, repeating every slot pitch. It can be reduced by skewing, shaping magnet edges, or compensated with a look-up table in the controller.
- **Attractive normal force** between an iron-core forcer and the magnet track can be several times the continuous thrust. It loads bearings, deflects thin structures, and complicates installation. Ironless and tubular designs avoid it.

#### Taxonomy

```mermaid
flowchart TD
    A["Direct-drive electric linear actuators"] --> B["Voice coil actuators"]
    A --> C["Linear motors"]
    B --> B1["Moving coil, cylindrical"]
    B --> B2["Moving magnet"]
    B --> B3["Flat or rectangular coil"]
    B --> B4["Flexure-guided"]
    B --> B5["Rotary voice coil, limited angle"]
    C --> C1["Permanent magnet synchronous"]
    C --> C2["Linear stepper, Sawyer"]
    C --> C3["Linear induction"]
    C --> C4["Linear switched reluctance"]
    C1 --> C1a["Iron-core flat"]
    C1 --> C1b["Ironless, U-channel"]
    C1 --> C1c["Slotless and tubular"]
```

### Comparison with Other Actuation Options

[Inference] The ranges below are representative of typical catalog offerings and vary widely by vendor, size, and cooling.

| Attribute | Voice coil actuator | Ironless linear motor | Iron-core linear motor | Ball screw + rotary servo | Pneumatic cylinder |
| --- | --- | --- | --- | --- | --- |
| Continuous force | mN to ~100 N class | Several N to a few hundred N | Tens of N to several kN | Hundreds of N to many kN | Tens of N to kN |
| Stroke | Sub-mm to tens of mm | Limited by track length | Limited by track length | Limited by screw length | mm to hundreds of mm |
| Force-control quality | Excellent (current-proportional) | Excellent | Good (cogging ripple) | Poor to fair (friction, inertia, backlash) | Fair (pressure dynamics) |
| Backdrivability | High | High | High | Low | Moderate |
| Position resolution | Sensor-limited, can reach nm class | Sensor-limited | Sensor-limited | Encoder + mechanics | Poor without feedback |
| Holding load at rest | Costs continuous power | Costs continuous power | Costs continuous power | Often self-locking (lead dependent) | Cost of air pressure |
| Moving parts and wear | Very few | Very few | Very few | Screw and nut wear | Seals and piston |

### End-Effector Application Patterns

#### Force-Controlled Placement and Soft Landing

A vertical VCA or tubular linear motor in a pick-and-place head can set the placement force directly with current. The head approaches at controlled velocity, detects contact (by load cell, current, or position deviation), then ramps to the target force. This protects thin dies, wafers, glass, and fragile components. A rough estimate of the peak impact force for an undamped mass-spring contact is

$$F_{imp} \approx v\sqrt{k_e\,m_{eff}}$$

where $v$ is the contact velocity, $k_e$ the environment stiffness, and $m_{eff}$ the moving mass. For $m_{eff} = 0.25\ \mathrm{kg}$ and $k_e = 10^5\ \mathrm{N/m}$, a 0.05 m/s impact gives about 7.9 N, while 0.01 m/s gives about 1.6 N. This ignores control action and damping, so real results will differ.

#### Constant-Force Finishing Tools

For sanding, polishing, deburring, and grinding, a VCA mounted between a robot flange and the tool regulates the contact force while the robot positions the path. The robot's positioning error (often tenths of a millimeter to millimeters) is absorbed by VCA stroke, and the VCA's force bandwidth (commonly hundreds of hertz) is typically much higher than the force bandwidth achievable by controlling the whole robot arm. Gravity compensation must account for tool orientation, because the gravity component along the actuator axis changes with tilt.

#### Precision and Delicate Grippers

A VCA-driven jaw produces grip force proportional to current, and its fingers can be backdriven by the part. For a two-finger parallel gripper with friction coefficient $\mu$ at each finger, the minimum clamping force per finger is

$$F_{grip} \ge \frac{m\,(g + a)}{2\mu}$$

with $m$ the part mass, $g$ gravity, and $a$ the part acceleration. Apply a safety factor on top. Trade-offs:

- Holding a part requires continuous current and therefore heat. Spring-biased "normally closed" jaws, a mechanical latch, or a brake can remove the holding current.
- Without a mechanical bias, a power loss releases the part, which may or may not be acceptable.
- Force-limited gripping is a natural fit for fragile or biological samples, microassembly, and handling of mixed part sizes.

#### Active Compliance and Vibration Isolation

A VCA in series with a rigid tool acts as a programmable compliance element. Under impedance control, it can emulate a virtual spring and damper to give gentle contact. It can also be used for active isolation, absorbing flange vibrations before they reach a sensitive tool.

#### Insertion and Assembly

For peg-in-hole and connector mating, the actuator uses force feedback and compliant search motions (spiral or dither patterns) with limited force. The back-drivable, low-friction axis makes jam detection by current and force signatures practical.

#### High-Throughput Linear Motor Axes

Ironless or iron-core linear motor stages carry pick-and-place heads, inspection tools, or dispensing heads at several m/s with accelerations of tens of m/s² or more. A tubular linear motor often serves as a compact Z or Z-θ quill under such heads.

#### Fast Tool Servo, Dispensing, Probing, and Haptics

- **Fast tool servo**: a VCA modulates tool position at high frequency for micro-structure cutting or vibration-assisted machining.
- **Dispensing and needle insertion**: precise force and position profiles control needle penetration or valve actuation.
- **Probing**: VCAs apply controlled contact force for wire bonding, test probing, and surface sensing.
- **Haptics**: the same force-current relationship supports force-reflecting end-effectors in teleoperation.

### Sizing Methodology

1. **Define the motion profile**: stroke, move time, dwell, payload, orientation, and any process force.
2. **Compute acceleration and velocity** for the chosen profile. For a triangular velocity profile covering distance $d$ in time $T$:

$$a = \frac{4d}{T^2}, \qquad v_{peak} = \frac{2d}{T}$$

3. **Compute the force at each phase**: $F = m\,a + m\,g\cos\theta + F_{process}$, with the correct sign for each phase.
4. **Compute peak force** (the largest magnitude) and **RMS force** over the full duty cycle:

$$F_{rms} = \sqrt{\frac{1}{T_c}\int_0^{T_c} F^2\,dt}$$

5. **Select an actuator** whose continuous force rating exceeds $F_{rms}$ and peak force rating exceeds $F_{peak}$, both with margin.
6. **Check thermal limits**: solve the coil temperature with the temperature-dependent resistance, and compare with the winding and magnet temperature limits.
7. **Check the voltage budget**: peak voltage demand $V \approx i_{peak} R_{hot} + K_e v_{peak}$ plus the $L\,di/dt$ term during current reversals.
8. **Check bandwidth and resonance**: electrical bandwidth and the mechanical resonances of the guide, flexures, and tool.

**Example**

A vertical Z axis moves a 0.25 kg assembly 20 mm up and 20 mm down in 40 ms per move, with a 10 ms dwell after each move. The candidate VCA has $K_f = 6\ \mathrm{N/A}$, $R_{25} = 4\ \Omega$, and $R_{th} = 3.5\ \mathrm{K/W}$ (illustrative values).

```python
import math

G = 9.81            # m/s^2
ALPHA_CU = 0.00393  # 1/K, copper temperature coefficient of resistance

# ---- Task definition (vertical axis, +z up) ----
m       = 0.25      # kg   total moving mass (coil + tool + payload)
d       = 0.020     # m    stroke per move
t_move  = 0.040     # s    duration of each move
t_dwell = 0.010     # s    dwell after each move

# ---- Triangular velocity profile ----
a    = 4 * d / t_move**2     # peak acceleration, m/s^2
v_pk = 2 * d / t_move        # peak velocity, m/s
F_a  = m * a                 # inertial force, N
F_g  = m * G                 # gravity force, N

# (force in N, duration in s): up move, dwell, down move, dwell
phases = [
    ( F_a + F_g, t_move / 2),   # up, accelerate
    (-F_a + F_g, t_move / 2),   # up, decelerate
    ( F_g,       t_dwell),      # dwell at top
    (-F_a + F_g, t_move / 2),   # down, accelerate
    ( F_a + F_g, t_move / 2),   # down, decelerate
    ( F_g,       t_dwell),      # dwell at bottom
]
t_cycle = sum(t for _, t in phases)
F_rms = math.sqrt(sum(f**2 * t for f, t in phases) / t_cycle)
F_pk  = max(abs(f) for f, _ in phases)

# ---- Candidate VCA (illustrative datasheet values) ----
Kf, R25, Rth = 6.0, 4.0, 3.5      # N/A, ohm at 25 C, K/W coil-to-ambient
I_rms, I_pk = F_rms / Kf, F_pk / Kf

# Self-consistent coil temperature rise: dT = A * (1 + alpha * dT)
A      = Rth * I_rms**2 * R25
dT     = A / (1 - A * ALPHA_CU)   # valid while A * alpha < 1
R_hot  = R25 * (1 + ALPHA_CU * dT)
P_hot  = I_rms**2 * R_hot
V_pk   = I_pk * R_hot + Kf * v_pk   # back-EMF constant Ke equals Kf in SI units

print(f"Peak accel      : {a:.1f} m/s^2 ({a / G:.1f} g)")
print(f"Peak velocity   : {v_pk:.2f} m/s")
print(f"Peak force      : {F_pk:.2f} N")
print(f"RMS force       : {F_rms:.2f} N")
print(f"Peak current    : {I_pk:.2f} A")
print(f"RMS current     : {I_rms:.2f} A")
print(f"Coil temp rise  : {dT:.1f} K")
print(f"Hot resistance  : {R_hot:.2f} ohm")
print(f"Coil power (hot): {P_hot:.1f} W")
print(f"Peak bus demand : {V_pk:.1f} V")
```

**Output**



```
Peak accel      : 50.0 m/s^2 (5.1 g)
Peak velocity   : 1.00 m/s
Peak force      : 14.95 N
RMS force       : 11.45 N
Peak current    : 2.49 A
RMS current     : 1.91 A
Coil temp rise  : 63.7 K
Hot resistance  : 5.00 ohm
Coil power (hot): 18.2 W
Peak bus demand : 18.5 V
```

Interpretation: a candidate actuator needs at least about 12 N continuous (preferably 15 N or more for margin) and a peak rating comfortably above 15 N. The 64 K coil temperature rise must be compared with the datasheet winding limit, and a 24 V supply provides headroom over the roughly 18.5 V peak demand, subject to the current-reversal inductive transient on the actual drive. Roughly 2.45 N of the continuous load is pure gravity. A spring or pneumatic counterbalance would reduce both RMS force and heat. Results will vary with the real motor constants, thermal paths, and drive.

### Drive Electronics and Control

#### Amplifiers

- **Current-mode (transconductance) drive**: the amplifier regulates current, so command and force are proportional. This is the standard configuration for force-controlled end-effectors.
- **Linear amplifiers** give very low noise and no switching ripple, which suits sub-micron work, but dissipate more heat.
- **PWM (switch-mode) amplifiers** are efficient and compact. Switching ripple and audible noise can be managed with high switching frequency and adequate coil inductance.
- A VCA needs a bipolar single-phase (H-bridge or linear) drive, while a three-phase linear motor needs a three-phase inverter with commutation.

#### Feedback Sensors

| Sensor | Use | Notes |
| --- | --- | --- |
| Linear optical or magnetic encoder | Position, commutation, velocity | Resolution from microns to nanometers, depending on type and interpolation |
| LVDT or capacitive sensor | Short-stroke, high-resolution position | Common on flexure-guided VCAs |
| Hall sensors | Coarse commutation | Low resolution, used for startup or backup |
| Load cell or force sensor | Direct force feedback | Needed when accuracy better than the force-constant model is required |
| Coil temperature sensor (thermistor or PTC) | Thermal protection and derating | Directly measures the limiting variable |

#### Cascaded Control Architecture

**Cascaded control** nests loops from fast to slow: an inner current loop, a middle velocity loop, and an outer position or force loop. Each loop assumes the loop inside it responds much faster.

```mermaid
flowchart LR
    SP["Setpoint: position, force, or impedance"] --> OL["Outer loop: force or position controller"]
    FF["Feedforward: gravity, acceleration, friction"] --> CC
    OL --> CC["Current controller"]
    CC --> AMP["Power stage: linear amp or PWM bridge"]
    AMP --> ACT["Actuator: VCA or linear motor"]
    ACT --> LOAD["Tool and workpiece"]
    LOAD --> FB1["Encoder"]
    LOAD --> FB2["Load cell"]
    FB1 --> OL
    FB2 --> OL
    ACT --> FB3["Current sense"]
    FB3 --> CC
```

Practical tuning notes:

- Gravity and acceleration feedforward (with $K_f$ and moving mass) removes most of the required control effort and improves tracking.
- Notch filters handle flexure or structural resonances.
- Force-loop gain must stay well below the point where contact stiffness, sensor filtering, and delays create oscillation (chatter or bounce).

#### Force Estimation Without a Force Sensor

Along an axis where $+z$ points toward the workpiece, the contact force can be estimated from the equation of motion:

$$\hat{F}_c = K_f\,i + F_{grav} - b\,v - m\,a$$

In quasi-static contact ($a \approx 0$, $v \approx 0$), this reduces to $K_f i + F_{grav}$. Errors arise from the temperature dependence of $K_f$, friction, cable forces, and misestimated mass, so a load cell is preferred when force accuracy matters.

#### Impedance Control

**Impedance control** regulates the dynamic relationship between motion deviation and force, so the end-effector behaves like a virtual spring-damper:

$$F = K_d\,(x_d - x) + B_d\,(\dot{x}_d - \dot{x})$$

Low $K_d$ yields compliant, gentle contact. Higher $K_d$ yields stiffer positioning. The back-drivable, low-friction VCA axis makes this practical at high bandwidth.

#### Soft-Landing Sequence

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Approach: start cycle
    Approach --> Regulate: load cell above contact threshold
    Approach --> Fault: stroke limit or timeout
    Regulate --> Retract: dwell complete
    Regulate --> Fault: force or temperature limit
    Retract --> Idle: home reached
    Fault --> Idle: reset
```

**Example**

A reference implementation of an approach, contact, regulate, retract sequence for a force-regulated VCA tool. The `io` object is a hardware abstraction that must provide `position_m()`, `velocity_mps()`, `load_cell_n()`, `tilt_rad()`, `set_current_a()`, `over_temperature()`, `z_limit_m()`, `home_m()`, `approach_timeout_s()`, and `raise_alarm()`. Gains are illustrative and must be tuned on the real hardware.

```python
import math

G = 9.81


class PI:
    """PI controller with conditional-integration anti-windup."""
    def __init__(self, kp, ki, out_min, out_max):
        self.kp, self.ki = kp, ki
        self.out_min, self.out_max = out_min, out_max
        self.integ = 0.0

    def reset(self):
        self.integ = 0.0

    def step(self, err, dt):
        u = self.kp * err + self.integ
        u_sat = min(max(u, self.out_min), self.out_max)
        # Integrate unless saturated and the error pushes further into saturation
        if u == u_sat or (u - u_sat) * err < 0.0:
            self.integ += self.ki * err * dt
        return u_sat


class ConstantForceTool:
    """Approach -> regulate -> retract sequence for a VCA end-effector.
    Axis convention: +z points toward the workpiece; positive current pushes +z."""
    IDLE, APPROACH, REGULATE, RETRACT, FAULT = range(5)

    def __init__(self, io, kf, m_tool, i_limit, f_contact=0.3, ramp_n_per_s=20.0):
        self.io, self.kf, self.m_tool = io, kf, m_tool
        self.i_limit = i_limit
        self.f_contact = f_contact          # N, contact detection threshold
        self.ramp = ramp_n_per_s            # N/s, force setpoint ramp
        self.vel_pi = PI(2.0, 20.0, -i_limit, i_limit)    # A per (m/s)
        self.force_pi = PI(0.15, 1.5, -i_limit, i_limit)  # A per N
        self.state, self.t_state = self.IDLE, 0.0
        self.f_target, self.f_sp = 0.0, 0.0
        self.v_approach, self.dwell_s = 0.0, 0.0

    def start(self, f_target, v_approach, dwell_s):
        self.f_target, self.v_approach, self.dwell_s = f_target, v_approach, dwell_s
        self.f_sp = 0.0
        self.vel_pi.reset()
        self.force_pi.reset()
        self._enter(self.APPROACH)

    def _enter(self, state):
        self.state, self.t_state = state, 0.0

    def update(self, dt):
        io = self.io
        z, v = io.position_m(), io.velocity_mps()
        f_meas = io.load_cell_n()
        # Gravity component along +z (theta = 0 when +z points straight down)
        f_grav = self.m_tool * G * math.cos(io.tilt_rad())
        self.t_state += dt
        i_cmd = 0.0

        if self.state in (self.APPROACH, self.REGULATE) and (
                io.over_temperature() or f_meas > 1.5 * self.f_target):
            self._enter(self.FAULT)

        if self.state == self.APPROACH:
            # Gravity compensation + velocity trim
            i_cmd = -f_grav / self.kf + self.vel_pi.step(self.v_approach - v, dt)
            if f_meas > self.f_contact:
                self.force_pi.reset()
                self.f_sp = f_meas
                self._enter(self.REGULATE)
            elif z > io.z_limit_m() or self.t_state > io.approach_timeout_s():
                self._enter(self.FAULT)

        elif self.state == self.REGULATE:
            self.f_sp = min(self.f_sp + self.ramp * dt, self.f_target)
            # Contact force = Kf*i + f_grav, so feedforward is (f_sp - f_grav)/Kf
            i_ff = (self.f_sp - f_grav) / self.kf
            i_cmd = i_ff + self.force_pi.step(self.f_sp - f_meas, dt)
            if self.t_state > self.dwell_s:
                self._enter(self.RETRACT)

        elif self.state == self.RETRACT:
            i_cmd = -f_grav / self.kf + self.vel_pi.step(-self.v_approach - v, dt)
            if z <= io.home_m():
                self._enter(self.IDLE)

        elif self.state == self.FAULT:
            io.raise_alarm()
            i_cmd = -f_grav / self.kf + self.vel_pi.step(-0.5 * self.v_approach - v, dt)

        i_cmd = min(max(i_cmd, -self.i_limit), self.i_limit)
        io.set_current_a(i_cmd)
        return self.state
```

Behavior depends on the real drive latency, sensor noise, contact stiffness, and tuning. Validate with conservative current limits, low approach speeds, and a verified safe-stop path before use on real parts.

#### Three-Phase Commutation for Linear Motors

**Field-oriented control (FOC)** transforms the three phase currents into a rotating (here, traveling) reference frame aligned with the magnet field. The *d-axis* current aligns with the magnet flux, and the *q-axis* current produces thrust. For a surface-mounted-magnet motor, commanding $i_d = 0$ and $i_q = F/K_f$ gives thrust without wasting current. The inverse transform below converts $(i_d, i_q)$ and the electrical angle into three phase-current commands.

**Example**

```python
import math

def force_constant(pole_pitch_m, flux_linkage_wb):
    """Kf in N per ampere of peak phase current (amplitude-invariant dq convention)."""
    return 1.5 * math.pi / pole_pitch_m * flux_linkage_wb

def inverse_park_clarke(i_d, i_q, theta_e):
    i_alpha = i_d * math.cos(theta_e) - i_q * math.sin(theta_e)
    i_beta  = i_d * math.sin(theta_e) + i_q * math.cos(theta_e)
    i_a = i_alpha
    i_b = -0.5 * i_alpha + (math.sqrt(3) / 2) * i_beta
    i_c = -0.5 * i_alpha - (math.sqrt(3) / 2) * i_beta
    return i_a, i_b, i_c

tau_p, lam_pm = 0.012, 0.02          # m, Wb (illustrative values)
x, theta_0 = 0.0045, 0.0             # m position, rad commutation offset
kf = force_constant(tau_p, lam_pm)
iq = 40.0 / kf                       # command 40 N of thrust
theta = math.pi * x / tau_p + theta_0
ia, ib, ic = inverse_park_clarke(0.0, iq, theta)

print(f"Kf = {kf:.3f} N/A (peak)")
print(f"iq = {iq:.3f} A")
print(f"theta_e = {math.degrees(theta):.1f} deg")
print(f"ia={ia:.3f} A, ib={ib:.3f} A, ic={ic:.3f} A")
```

**Output**



```
Kf = 7.854 N/A (peak)
iq = 5.093 A
theta_e = 67.5 deg
ia=-4.705 A, ib=4.041 A, ic=0.665 A
```

The three phase currents sum to zero, as expected for a three-wire connection. The sign convention for the q-axis depends on how the commutation offset is determined, so verify direction on hardware at low current first.

**Commutation initialization options**

- **Hall sensors**: coarse sector commutation at startup, optionally refined by the encoder.
- **Phase finding by current injection**: apply a small current vector and observe where the forcer settles, or use a controlled search motion, to compute $\theta_0$ with an incremental encoder.
- **Absolute encoder with stored offset**: the offset is measured once at commissioning and stored.

### Integration and Design Considerations

#### Mechanical

- Keep the moving mass low, since it directly sets acceleration and the force needed.
- Provide a bearing or flexure suited to side loads. A cylindrical moving-coil VCA needs the coil to stay centered in the gap, and side loads can cause rubbing.
- Ensure cable flex life is adequate for moving-coil designs, or use moving-magnet or tubular designs with fixed coils.
- Allow for the attractive normal force of iron-core linear motors in structure and bearing design.

#### Gravity Compensation and Fail-Safe Behavior

Because these actuators have no inherent holding capability, a vertical axis falls on power loss or fault. Options:

- **Spring or constant-force spring** counterbalance, which also cuts steady-state heat.
- **Pneumatic counterbalance** with adjustable pressure for varying payloads.
- **Mechanical brake or clamp**, engaged on power loss.
- **Mechanical hard stops** and soft stroke limits in the controller.
- A safe-torque-off (STO) strategy that considers what the load does when current is removed.

#### Thermal

- Continuous force is set by coil heating. Monitor coil temperature with an embedded sensor and derate or shut down before the winding limit.
- Remember the combined effect of rising $R$ and falling magnet flux at high temperature.
- Heat near the tool tip can cause thermal expansion errors in precision processes, so consider forced air or liquid cooling, and consider moving-magnet designs that keep the coil on the stationary housing.

#### Magnetic and Environmental

- Permanent magnets attract ferrous debris, which can foul the gap or contaminate a cleanroom. Use covers and non-magnetic shielding where appropriate.
- Stray fields can disturb nearby Hall sensors, magnetic encoders, and other sensitive equipment, so check clearances and shielding.
- Check magnet temperature limits (grade-dependent) against the coil and ambient temperatures to avoid partial demagnetization.
- Flexure-guided VCAs produce no sliding wear particles, which suits cleanroom use.

#### Electrical and Safety

- Separate power and signal wiring, use shielded cables, and route current-sense and encoder lines carefully, because PWM switching noise can degrade fine position and force signals.
- Current limiting gives an inherent force limit, but it does not by itself constitute a safety-rated function. For collaborative applications, consult the relevant standards, such as ISO 10218 and ISO/TS 15066 for robot systems, IEC 61800-5-2 for drive safety functions such as STO, and ISO 13849-1 for safety-related control system performance levels, and use certified components and risk assessment where required.

### Datasheet Parameters and Selection Checklist

| Parameter | Symbol | Unit | Use |
| --- | --- | --- | --- |
| Continuous force | $F_c$ | N | Compare with $F_{rms}$ at the stated ambient and heat-sinking conditions |
| Peak force | $F_p$ | N | Compare with $F_{peak}$; check allowed pulse duration |
| Force constant | $K_f$ | N/A (check peak or RMS) | Convert force to current |
| Back-EMF constant | $K_e$ | V·s/m | Voltage budget at speed |
| Motor constant | $K_m$ | N/√W | Compare efficiency across motors |
| Resistance (25 °C) | $R$ | Ω | Heating and voltage drop |
| Inductance | $L$ | mH | Current-loop bandwidth, di/dt limits |
| Stroke |  | mm | Include end-of-stroke force fall-off |
| Moving mass | $m$ | kg | Acceleration capability |
| Thermal resistance | $R_{th}$ | K/W | Steady-state temperature rise |
| Maximum coil temperature |  | °C | Insulation class and thermal protection setting |
| Pole pitch | $\tau_p$ | mm | Commutation, electrical frequency |
| Cogging force |  | % of $F_c$ | Smoothness at low speed (iron-core) |
| Attractive normal force |  | N | Bearing and structure design (iron-core) |
| Force uniformity or ripple |  | % | Force accuracy across the stroke |

Checklist:

1. Does the continuous rating cover $F_{rms}$ at the real ambient temperature and heat-sinking?
2. Does the peak rating cover $F_{peak}$ with margin, within the permitted pulse duration?
3. Does the supply voltage cover $i R_{hot} + K_e v + L\,di/dt$ at the worst point in the profile?
4. Is the stroke sufficient, including the region where force constant remains flat?
5. Is there a counterbalance and a defined power-loss behavior for vertical axes?
6. Are magnet and coil temperature limits respected, with thermal monitoring?
7. Do the sensor resolution and bandwidth support the required force and position accuracy?
8. Does the environment (cleanroom, debris, stray field) fit the magnet structure?

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Tool drops on power loss | No counterbalance, brake, or stop | Add spring or pneumatic counterbalance, brake, hard stop |
| Force drifts as the actuator warms | Rising coil resistance and falling magnet flux | Closed-loop force control, temperature compensation, derating |
| Buzzing or bounce at contact | Force-loop gain too high for contact stiffness and delay; high approach speed | Lower gain, reduce approach speed, add damping or compliance |
| Overheating | $F_{rms}$ too high, or holding load against gravity | Counterbalance, larger actuator, cooling, duty-cycle reduction |
| Force ripple or rough motion (iron-core) | Cogging and end effects | Ripple compensation table, ironless motor, skewed design |
| Runaway or unstable commutation | Wrong commutation offset or encoder direction | Repeat phase finding, verify sign convention at low current |
| Position jitter | Encoder noise, amplifier noise, grounding | Linear amplifier, filtering, shielding, interpolation settings |
| Rubbing or uneven wear | Side load or misalignment in the guide | Re-align, improve guide, reduce side forces |
| Contamination or stuck mover | Ferrous debris in gap | Covers, non-magnetic shielding, cleaning schedule |
| Marks or damage on part | Excess impact force | Soft landing, lower approach velocity, impact estimate and limits |

**Conclusion**

Voice coil actuators and linear motors give end-effectors direct, backlash-free, high-bandwidth force and position control, where force is simply motor constant times current. VCAs excel at short-stroke, high-fidelity force regulation, such as soft landing, constant-force finishing, and delicate gripping. Linear motors extend the same principles to long-stroke, high-speed, high-thrust axes. Successful designs treat thermal limits, gravity compensation, fail-safe behavior, and commutation or control tuning as first-class design inputs. Sizing starts from the motion profile, then checks peak force, RMS force, coil temperature, and voltage margin against datasheet values.

**Related Topics**

- Piezoelectric and magnetostrictive micro-actuators
- Series elastic and variable-stiffness actuators
- Electric parallel and angular grippers (servo and stepper driven)
- Force/torque sensing and load cell integration
- Remote center compliance and passive compliance devices
- Impedance and admittance control for contact tasks
- Servo drive tuning and current-loop design
- Linear encoders and commutation sensing
- Thermal modeling and derating of electromagnetic actuators
- Pneumatic and vacuum end-effectors and counterbalancing
- Tool changers and power/signal interfaces for actuated tooling
- Functional safety for robot end-effectors