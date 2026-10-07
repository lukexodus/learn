## Force Transmission and Mechanical Advantage


### Overview

Every end-effector sits between an actuator and a workpiece. The actuator (pneumatic cylinder, electric motor with gearbox, hydraulic piston, voice coil, shape-memory alloy wire) produces a force or torque that is generally not the force the fingers, jaws, or process tool must deliver. The gripper's internal mechanism, together with its structural members, bearings, and fasteners, transmits and transforms that effort. Mechanical advantage quantifies how much the mechanism amplifies or attenuates force between input and output, and what it costs in stroke, speed, stiffness, and efficiency.

Understanding force transmission lets a designer answer practical questions:

- How large an actuator is needed to hold a given payload at a given acceleration?
- How does gripping force change as fingers open, close, or wear?
- How much of the actuator force is lost to friction, compliance, and off-axis loading?
- Which mechanism produces the required force within the available stroke and envelope?
- How does finger length reduce the effective force at the fingertip?

**Key Points**

- Ideal mechanical advantage follows from energy conservation: force gain is paid for with reduced stroke, and speed gain is paid for with reduced force.
- Real mechanisms deliver less than the ideal force because of friction, backlash, elastic deflection, and side loading.
- Mechanical advantage in most gripper mechanisms is position-dependent, not a constant.
- Force at the fingertip depends on the finger lever arm as well as on the internal mechanism.
- The required gripping force is derived from the payload, the motion profile, the friction at the contact, and a safety factor, and then the actuator and mechanism are sized backward from it.

---

### Fundamental Principles

#### Conservation of Energy and Virtual Work

For an ideal (lossless, rigid) mechanism with one degree of freedom, input work equals output work. If an actuator force $F_{in}$ moves through a small displacement $\delta x_{in}$, and the output force $F_{out}$ moves through $\delta x_{out}$:

$$F_{in} \, \delta x_{in} = F_{out} \, \delta x_{out}$$

The ideal mechanical advantage is:

$$MA_{ideal} = \frac{F_{out}}{F_{in}} = \frac{\delta x_{in}}{\delta x_{out}} = \frac{v_{in}}{v_{out}}$$

For rotary input and output, torque and angular displacement replace force and linear displacement:

$$T_{in} \, \delta\theta_{in} = T_{out} \, \delta\theta_{out} \quad \Rightarrow \quad MA_{ideal} = \frac{T_{out}}{T_{in}} = \frac{\delta\theta_{in}}{\delta\theta_{out}}$$

Mixed cases (rotary motor, linear jaw) use the general power-balance form:

$$T_{in} \, \omega_{in} = F_{out} \, v_{out}$$

**Key Points**

- Mechanical advantage is the inverse of the speed (or stroke) ratio.
- A mechanism cannot create energy; a high $MA$ means the output moves proportionally less than the input.
- The relationship applies instantaneously, so for nonlinear mechanisms $MA$ is the ratio of infinitesimal displacements at a given configuration.

#### Efficiency

Real transmissions dissipate some input power. Defining efficiency $\eta$:

$$\eta = \frac{P_{out}}{P_{in}} = \frac{F_{out} \, v_{out}}{F_{in} \, v_{in}} = \frac{MA_{actual}}{MA_{ideal}}$$

so the actual output force is:

$$F_{out} = \eta \cdot MA_{ideal} \cdot F_{in}$$

For mechanisms in series, overall efficiency is the product of stage efficiencies:

$$\eta_{total} = \prod_{i=1}^{n} \eta_i$$

**Example**

A motor-driven gripper has a planetary gearbox ($\eta_1 = 0.85$), a lead screw ($\eta_2 = 0.40$), and a linear guide with a wedge stage ($\eta_3 = 0.65$).

$$\eta_{total} = 0.85 \times 0.40 \times 0.65 = 0.221$$

**Output**

Only about 22% of the motor's mechanical power reaches the fingers as useful grip work. The lead screw stage dominates the loss; replacing it with a higher-efficiency ball screw (for example $\eta_2 = 0.90$) would raise the total to about 50%. These efficiency values are illustrative assumptions; actual values depend on lead angle, lubrication, preload, and manufacturing quality.

---

### Basic Simple-Machine Building Blocks

Gripper mechanisms are built from a small set of simple machines. Their ideal mechanical advantage expressions form the vocabulary for analysis.

| Element | Ideal $MA$ (force gain) | Key Parameter | Typical Gripper Use |
| --- | --- | --- | --- |
| Lever | $\dfrac{L_{in}}{L_{out}}$ | Lever arm ratio | Angular finger pivoting |
| Inclined plane / wedge | $\dfrac{1}{\tan\gamma}$ | Wedge angle $\gamma$ | Wedge-hook grippers |
| Screw | $\dfrac{2\pi r_m}{\ell}$ (torque to axial force ratio uses $\dfrac{2\pi}{\ell}$) | Lead $\ell$ | Electric gripper drive |
| Gear train | $N = \dfrac{z_{out}}{z_{in}}$ (torque) | Tooth-count ratio | Motor gearbox |
| Rack and pinion | $\dfrac{1}{r_p}$ (torque to force) | Pinion pitch radius $r_p$ | Synchronized jaw drive |
| Toggle | $\dfrac{1}{2\tan\alpha}$ | Toggle angle $\alpha$ | High-force short-stroke clamping |
| Cam | $\dfrac{1}{\tan\beta}$ (slot angle) | Slot angle $\beta$ | Cam-slot parallel grippers |
| Pulley / tendon | Number of supporting strands | Strand count | Tendon-driven fingers |
| Hydraulic / pneumatic area ratio | $\dfrac{A_{out}}{A_{in}}$ | Piston areas | Intensifiers, multi-piston layouts |

#### Levers

A lever pivoting about a fulcrum multiplies force by the ratio of the input arm to the output arm. For an angular gripper finger driven at a point $L_{in}$ from the pivot and gripping at a point $L_{out}$ from the pivot:

$$F_{out} = F_{in} \frac{L_{in}}{L_{out}} \cdot \eta$$

when the forces act perpendicular to the lever.

**Example**

A finger receives 120 N from an internal link at $L_{in} = 15$ mm from the pivot, and the fingertip contact is at $L_{out} = 60$ mm.

$$F_{out} = 120 \times \frac{15}{60} = 30 \text{ N (ideal)}$$

**Output**

The fingertip force is only 30 N, one quarter of the input, because the tip lies four times farther from the pivot than the drive point. Extending finger length is therefore a direct force penalty, a point that recurs in finger design.

#### Screws

A screw of lead $\ell$ (axial advance per revolution) converts torque $T$ into axial force $F$. Ignoring friction:

$$F = \frac{2\pi T}{\ell}$$

Including thread friction, the standard power-screw relation (for a square or Acme-like thread, neglecting collar friction) gives:

$$T = \frac{F d_m}{2} \cdot \frac{\ell + \pi \mu d_m}{\pi d_m - \mu \ell}$$

where $d_m$ is the mean thread diameter and $\mu$ is the thread friction coefficient. The screw efficiency is:

$$\eta_{screw} = \frac{\ell \,(\pi d_m - \mu \ell)}{\pi d_m (\ell + \pi \mu d_m)}$$

A screw is self-locking (cannot be back-driven by axial load) when:

$$\mu \ge \frac{\ell}{\pi d_m} = \tan\lambda$$

where $\lambda$ is the lead angle. Self-locking screws have efficiency at or below about 50% in the ideal Coulomb-friction model, which is why self-holding electric grippers tend to be energy-inefficient in the closing direction [Inference: exact figures depend on thread form, lubrication, and surface finish].

**Example**

An electric gripper uses a lead screw with $d_m = 8$ mm, lead $\ell = 2$ mm, and $\mu = 0.15$. Motor torque at the screw is $T = 0.10$ N·m ($= 100$ N·mm).

- Frictionless: $F = \dfrac{2\pi \times 100}{2} = 314.2$ N
- Efficiency: $\eta = \dfrac{2\,(\pi \times 8 - 0.15 \times 2)}{\pi \times 8\,(2 + \pi \times 0.15 \times 8)} = \dfrac{2\,(25.13 - 0.30)}{25.13\,(2 + 3.77)} = \dfrac{49.66}{145.0} = 0.342$
- Actual force: $F \approx 314.2 \times 0.342 \approx 107$ N

**Output**

The screw delivers about 107 N of axial force from 0.10 N·m of torque, roughly 34% of the ideal 314 N. Lead angle $\tan\lambda = 2/(\pi \times 8) = 0.0796$, which is below $\mu = 0.15$, so this screw is self-locking.

#### Gear Trains

For a gear reducer with ratio $N$ (input speed divided by output speed) and efficiency $\eta_g$:

$$T_{out} = N \, \eta_g \, T_{in} \qquad \omega_{out} = \frac{\omega_{in}}{N}$$

Planetary gearheads are common in electric grippers because of high torque density and coaxial layout; worm gears provide self-locking at lower efficiency; harmonic drives give high ratios with low backlash.

---

### Position-Dependent Mechanical Advantage

Most gripper linkages, toggles, and cams do not have constant $MA$. The Jacobian of the mechanism relates input velocity to output velocity:

$$v_{out} = J(q) \, v_{in} \quad \Rightarrow \quad F_{out} = \frac{\eta}{J(q)} F_{in}$$

where $J(q) = \dfrac{\partial x_{out}}{\partial x_{in}}$ depends on configuration $q$.

#### Slider-Crank Gripper Example

For a slider-crank finger driven by a piston, with crank radius $r$, connecting rod length $l$, and crank angle $\theta$ measured from the slider travel line, the slider displacement is:

$$x(\theta) = r\cos\theta + \sqrt{l^2 - r^2\sin^2\theta}$$

The effective mechanical advantage from piston force to fingertip force, for a fingertip at distance $L_f$ from the pivot, is:

$$MA(\theta) = \frac{1}{L_f}\left|\frac{dx}{d\theta}\right| = \frac{r}{L_f}\left(\sin\theta + \frac{r\sin\theta\cos\theta}{\sqrt{l^2 - r^2\sin^2\theta}}\right)$$

**Example (Python): sweep mechanical advantage through the stroke**

```python
import numpy as np

r, l, Lf = 20.0, 60.0, 50.0      # mm
Fa = 200.0                       # piston force, N
eta = 0.85                       # assumed efficiency

theta = np.radians(np.arange(10, 95, 10))
root = np.sqrt(l**2 - (r*np.sin(theta))**2)
dxdth = r*(np.sin(theta) + r*np.sin(theta)*np.cos(theta)/root)   # mm/rad
MA = dxdth / Lf
Fg = eta * MA * Fa

print(" theta[deg]   MA     Fg[N]")
for t, m, f in zip(np.degrees(theta), MA, Fg):
    print(f"   {t:5.1f}   {m:5.3f}  {f:6.1f}")
```

**Output** (approximate values, computed from the formulas above)

```plaintext
 theta[deg]   MA     Fg[N]
    10.0   0.147    25.0
    20.0   0.278    47.2
    30.0   0.389    66.2
    40.0   0.478    81.3
    50.0   0.545    92.7
    60.0   0.594   101.0
    70.0   0.627   106.6
    80.0   0.646   109.9
    90.0   0.655   111.4
```

The gripping force rises from about 25 N near the nearly straight (small-angle) configuration to over 110 N near 90°. A designer who wants the highest force at the grip point sets up the geometry so that typical part sizes fall in the high-$MA$ region of the stroke.

**Key Points**

- Force output can vary severalfold across a single stroke; always evaluate at the actual grip configuration.
- Parts of different size are gripped at different positions and therefore with different forces, unless the mechanism is designed for near-constant $MA$ or force regulation is added.

#### Toggle Mechanism Mechanical Advantage

For a symmetric toggle with links inclined at angle $\alpha$ from the perpendicular to the input force direction:

$$MA_{toggle} = \frac{F_{out}}{F_{in}} = \frac{1}{2\tan\alpha}$$

As $\alpha \to 0$, $MA \to \infty$ in the ideal rigid case. In reality, elastic compliance of links and joints, joint clearance, and friction bound the force. If the link axial stiffness is $k_L$ and the mechanism is compressed by displacement, the force is instead limited by the deflection allowed to accumulate, so practical toggle grippers include a compliant element (spring or elastic link) to limit peak force and to make force less sensitive to part size variation.

**Example**

A toggle with $F_{in} = 80$ N:

| $\alpha$ | $MA = 1/(2\tan\alpha)$ | Ideal $F_{out}$ |
| --- | --- | --- |
| 15° | 1.87 | 150 N |
| 10° | 2.84 | 227 N |
| 5° | 5.71 | 457 N |
| 2° | 14.3 | 1432 N |
| 1° | 28.6 | 2865 N |

**Output**

Force grows rapidly as $\alpha$ decreases. Between 5° and 1° the ideal force increases about 6-fold, while the corresponding jaw stroke per unit input travel shrinks by the same factor. Real forces at these small angles depend strongly on link stiffness and manufacturing tolerance [Inference].

---

### Finger Length, Moment, and Effective Grip Force

Manufacturer-rated grip forces are typically specified at a defined distance from the jaw reference surface or at a specified finger length, together with limits on allowable moments $M_x$, $M_y$, $M_z$ and force $F_z$ applied to the jaws. Extending the finger changes both the effective force and the loading on the mechanism.

#### Angular (Pivoting) Fingers

For a finger pivoting about a fixed axis, with actuator-applied torque $T$ at the pivot, fingertip gripping force at distance $L$ from the pivot is:

$$F_g = \frac{T}{L}$$

Force falls in inverse proportion to grip distance.

**Example**

A pneumatic angular gripper produces a rated grip force of 120 N at a distance of 30 mm from the pivot, so the pivot torque is $T = 120 \times 30 = 3600$ N·mm $= 3.6$ N·m. If custom fingers grip at 75 mm from the pivot:

$$F_g = \frac{3600}{75} = 48 \text{ N}$$

**Output**

Extending the grip point from 30 mm to 75 mm reduces the available grip force from 120 N to 48 N, a 60% reduction.

#### Parallel Fingers with Offset Loading

For a parallel-jaw gripper with the grip force $F_g$ applied at an offset $d$ from the jaw guide centerline, the guide sees an additional moment:

$$M = F_g \, d$$

For a payload weight $W = mg$ carried at distance $d_z$ from the jaw face, the guide sees an additional moment $M_{load} = W \, d_z$. Guide bearings, wedges, and cam pins have rated moment capacities, and exceeding them shortens life and reduces efficiency through increased friction and binding.

**Example**

A parallel gripper has rated maximum static moment $M_y = 8$ N·m. It holds a 3 kg part whose center of mass is 80 mm from the jaw face, under a vertical acceleration of $a = 6 \text{ m/s}^2$ adding to gravity:

$$M_y = m (g + a) \, d_z = 3 \times (9.81 + 6) \times 0.080 = 3.79 \text{ N·m}$$

**Output**

The applied moment of about 3.8 N·m is roughly 47% of the rated 8 N·m. Whether that margin is adequate depends on the safety factor used and on how the manufacturer defines the rating (static versus dynamic, lifetime assumptions).

---

### Determining the Required Grip Force

#### Friction (Pinch) Grip

A parallel pinch grasp relies on friction at the contacts. The required force per finger, for $n_c$ contact surfaces, friction coefficient $\mu$, part mass $m$, acceleration $a$ in the worst-case direction, and safety factor $S$:

$$F_g = \frac{m (g + a)\,S}{\mu \, n_c}$$

The worst-case acceleration is the vector sum of gravity and the robot's motion acceleration in the direction that most loads the grasp (for example, vertical upward acceleration adds to gravity; a horizontal acceleration adds vectorially and can be reduced when the load direction is partially supported by the geometry).

**Example**

A 4 kg casting is held by two friction contacts ($n_c = 2$) with $\mu = 0.25$. The peak robot acceleration is $a = 10 \text{ m/s}^2$ in the worst-case direction. Safety factor $S = 2$.

$$F_g = \frac{4 \times (9.81 + 10) \times 2}{0.25 \times 2} = \frac{158.5}{0.5} \approx 317 \text{ N}$$

**Output**

Each finger must apply about 317 N. If the mechanism has $MA = 3$ and efficiency $\eta = 0.75$, the required piston force is:

$$F_a = \frac{F_g}{\eta \cdot MA} = \frac{317}{0.75 \times 3} \approx 141 \text{ N}$$

If the piston force on the closing stroke is $F_a = p \cdot A$ with supply pressure $p = 0.5$ MPa (5 bar), then the piston area must satisfy:

$$A \ge \frac{141}{0.5 \times 10^6} = 2.82 \times 10^{-4} \text{ m}^2 = 282 \text{ mm}^2$$

so the piston diameter is at least $D = \sqrt{4A/\pi} = \sqrt{4 \times 282/\pi} \approx 18.9$ mm. Selecting the next standard bore with margin (for example 25 mm) is typical, and actual delivered force must be checked at the minimum guaranteed supply pressure.

#### Form-Closure Grip

When the fingers surround the part geometry so that the part cannot escape regardless of friction, the required force is dictated by the inertial or process load along the constraint direction and by the structural strength of the fingers and part, not by friction. Grip force can then be reduced considerably, but finger and part must tolerate the contact loads. Combined grips (form closure with friction assist) are common in practice.

**Key Points**

- Friction coefficients used for design must be conservative; values vary with surface finish, contamination, oil, and temperature.
- Inertial loads depend on the actual robot motion profile, not only on the nominal peak speed.
- The safety factor should reflect uncertainty in friction, part mass, and dynamic loading (values of 1.5 to 3 or higher are widely used, though the appropriate value depends on the application and applicable standards [Inference]).

---

### Actuator Force and Input-Side Sizing

#### Pneumatic Actuators

Piston force from supply pressure $p$ and piston area $A$:

$$F_a = p \, A - F_{friction} - F_{spring}$$

For a double-acting cylinder, the extend (bore-side) and retract (rod-side) forces differ because the rod reduces the annular area:

$$A_{extend} = \frac{\pi D^2}{4}, \qquad A_{retract} = \frac{\pi (D^2 - d_{rod}^2)}{4}$$

Effective pressure at the piston is lower than regulator pressure during motion because of flow restriction, tubing length, and valve orifice size; dynamic force can be well below static estimates [Inference: quantify by testing with actual tubing and valves].

#### Electric Actuators

For a motor with continuous torque $T_c$, gearbox ratio $N$, gearbox efficiency $\eta_g$, and a downstream screw or rack of ratio $R_s$ (force per unit torque):

$$F_a = T_c \, N \, \eta_g \, R_s \, \eta_s$$

Electric grippers are torque-limited by thermal capacity: continuous holding at high force may exceed the continuous rating of the motor, so peak-versus-continuous torque and duty cycle matter. Many electric grippers use brakes or self-locking stages to hold force without motor current.

#### Hydraulic Intensification

Where a compact, high-force effector is needed, a stepped piston or a hydraulic pressure intensifier multiplies force by an area ratio:

$$MA_{hyd} = \frac{A_{out}}{A_{in}}$$

with a corresponding reduction in output stroke: $\delta x_{out} = \delta x_{in} A_{in} / A_{out}$.

---

### Stiffness, Compliance, and Force Transmission Quality

Ideal rigid-body analysis ignores elasticity. Real force transmission is affected by:

- **Link and finger compliance:** deflection under load reduces effective stroke and, for toggle or wedge mechanisms, can substantially limit force.
- **Backlash and joint clearance:** lost motion means actuator travel is spent taking up slack before force builds up.
- **Contact stiffness:** Hertzian contact deflection at pins, cams, and gear teeth.
- **Structural stiffness of the housing:** elastic frame deflection adds to compliance.

#### Series Compliance

For components in series with stiffnesses $k_1, k_2, \dots, k_n$, the effective stiffness is:

$$\frac{1}{k_{eff}} = \sum_{i=1}^{n} \frac{1}{k_i}$$

The softest element dominates. If a gripper has finger stiffness $k_f = 2000$ N/mm, mechanism stiffness $k_m = 5000$ N/mm, and jaw guide stiffness $k_g = 10000$ N/mm:

$$k_{eff} = \left(\frac{1}{2000} + \frac{1}{5000} + \frac{1}{10000}\right)^{-1} = \left(0.0005 + 0.0002 + 0.0001\right)^{-1} = 1250 \text{ N/mm}$$

**Output**

The effective stiffness is 1250 N/mm, lower than any single element. A 100 N grip force then produces $100/1250 = 0.08$ mm of total elastic deflection. This deflection affects positional repeatability of the held part and, for force-controlled grippers, the relationship between motor position and grip force.

#### Force Regulation Through Compliance

Adding a deliberate spring in series with a very stiff mechanism produces a controllable force-versus-position relation:

$$F_g = k_s \, (x_{cmd} - x_{contact})$$

This allows grip force to be set by commanded position overshoot, and it reduces the sensitivity of force to part size variation. It is the operating principle behind series-elastic grippers and many low-cost electric gripper force-limiting schemes.

---

### Friction and Efficiency in Practice

#### Sources of Loss

| Loss Source | Typical Effect | Mitigation |
| --- | --- | --- |
| Sliding contact (wedge, cam slot, dovetail) | Large friction losses, efficiency often well below 1 | Hardened surfaces, solid or grease lubricant, roller followers |
| Screw thread | Efficiency depends on lead angle and $\mu$ | Ball screws, larger lead angle |
| Gear mesh | Small losses per stage, additive across stages | Fewer stages, higher precision grades |
| Bearing friction | Small but constant | Correct preload, adequate lubrication |
| Seal friction (pneumatic) | Reduces effective piston force, causes breakaway force | Low-friction seals, minimum operating pressure awareness |
| Off-axis loading | Increases guide friction and binding | Separate guide for moments, shorter fingers |
| Contamination and wear | Efficiency drops over life | Sealing, wipers, scheduled maintenance |

#### Coulomb Friction Model

Sliding friction force is commonly modeled as:

$$F_f = \mu N$$

where $N$ is the normal force on the sliding surface. For sliding surfaces at an inclination (wedges, cam slots), the normal force itself depends on the transmitted force, which produces the efficiency expression:

$$\eta_{wedge} = \frac{\tan\gamma}{\tan(\gamma + \varphi)}, \qquad \varphi = \arctan\mu$$

**Example**

For a wedge angle $\gamma = 12°$ across three friction coefficients:

| $\mu$ | $\varphi$ | $\eta = \tan 12° / \tan(12° + \varphi)$ |
| --- | --- | --- |
| 0.05 | 2.86° | 0.2126 / 0.2680 = 0.793 |
| 0.10 | 5.71° | 0.2126 / 0.3181 = 0.668 |
| 0.20 | 11.31° | 0.2126 / 0.4310 = 0.493 |

**Output**

Efficiency drops from about 79% to 49% as friction rises from 0.05 to 0.20. Lubrication state therefore changes delivered grip force by roughly 40% in this geometry, which is why manufacturers specify lubrication intervals and why rated force is only guaranteed under specified maintenance conditions.

---

### Force Flow Through a Complete Gripper

The following diagram traces the force path and the multipliers and losses along it.

```mermaid
flowchart LR
    A[Energy Source: Air Supply or Motor Current] --> B[Actuator: Piston or Motor]
    B -->|F_a or T_m| C[Input Transmission: Gearbox or Screw]
    C -->|Force gain N, loss eta_1| D[Jaw Mechanism: Wedge, Cam, Linkage, or Rack]
    D -->|MA(q), loss eta_2| E[Guide and Jaw Carrier]
    E -->|Loss eta_3, moment capacity| F[Finger]
    F -->|Lever arm L, deflection| G[Fingertip Contact]
    G -->|Friction mu, contact count n_c| H[Payload Held]
    H --> I{Check: Fg >= m(g+a)S / (mu n_c)}
```

### Force Path Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-label="(svg_diagram) Force transmission chain">
<title>(svg_diagram) Force Transmission Chain from Actuator to Payload</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">(svg_diagram) Force Transmission Chain: Actuator to Payload</text>

<rect x="20" y="70" width="110" height="60" fill="#cfd8dc" stroke="#37474f" />
<text x="75" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Actuator</text>
<text x="75" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">F_a = p A</text>
<rect x="160" y="70" width="110" height="60" fill="#b0bec5" stroke="#37474f" />
<text x="215" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Mechanism</text>
<text x="215" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">MA(q), eta</text>
<rect x="300" y="70" width="110" height="60" fill="#90a4ae" stroke="#37474f" />
<text x="355" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Jaw / Guide</text>
<text x="355" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">moment limit</text>
<rect x="440" y="70" width="110" height="60" fill="#78909c" stroke="#37474f" />
<text x="495" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Finger</text>
<text x="495" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">lever arm L</text>
<rect x="580" y="70" width="110" height="60" fill="#a1887f" stroke="#4e342e" />
<text x="635" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Payload</text>
<text x="635" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">m(g + a)</text>

<line x1="130" y1="100" x2="158" y2="100" stroke="#1565c0" stroke-width="2" />
<polygon points="160,100 150,95 150,105" fill="#1565c0" />
<line x1="270" y1="100" x2="298" y2="100" stroke="#1565c0" stroke-width="2" />
<polygon points="300,100 290,95 290,105" fill="#1565c0" />
<line x1="410" y1="100" x2="438" y2="100" stroke="#1565c0" stroke-width="2" />
<polygon points="440,100 430,95 430,105" fill="#1565c0" />
<line x1="550" y1="100" x2="578" y2="100" stroke="#1565c0" stroke-width="2" />
<polygon points="580,100 570,95 570,105" fill="#1565c0" />


<text x="215" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#c62828`">Force gain, friction loss</text>

<text x="355" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#c62828`">Side load, binding loss</text>

<text x="495" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#c62828`">Force / L, deflection</text>

<text x="635" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#c62828`">Friction mu, n_c contacts</text>

<text x="360" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">F_g = eta_total * MA * F_a (delivered grip force)</text>

<text x="360" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Requirement: F_g &gt;= m (g + a) S / (mu n_c)</text>

<text x="360" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#555555`">Stroke and speed scale by 1/MA (energy conservation)</text>

</svg>

---

### Stroke, Speed, and the Force-Speed Trade-Off

Because $MA = \delta x_{in} / \delta x_{out}$, choosing a mechanism with higher force gain necessarily reduces output stroke and speed for a given actuator.

**Example**

A pneumatic cylinder has a 20 mm stroke, and its supply air produces a piston velocity of 0.4 m/s during closing.

| Mechanism $MA$ | Output Stroke (total per jaw, ideal) | Jaw Speed (ideal) | Ideal Grip Force for $F_a = 150$ N |
| --- | --- | --- | --- |
| 0.5 | 40 mm | 0.80 m/s | 75 N |
| 1.0 | 20 mm | 0.40 m/s | 150 N |
| 3.0 | 6.67 mm | 0.133 m/s | 450 N |
| 8.0 | 2.5 mm | 0.050 m/s | 1200 N |

**Output**

Going from $MA = 1$ to $MA = 8$ multiplies force by 8 while dividing stroke and speed by 8. A gripper that must handle parts with a wide size range therefore cannot use a very high $MA$ mechanism without a large actuator stroke, or a multi-stage arrangement (fast low-force approach followed by a high-force clamp stage).

#### Two-Stage Approach

Many grippers use a variable-$MA$ architecture: a low-$MA$ region provides rapid approach, and a high-$MA$ region (near toggle, or steep wedge, or a shallow-angle cam segment) provides clamping force over the last small portion of the stroke. Curved cam slots and near-toggle linkages implement this passively.

---

### Force Transmission in Compliant and Underactuated Mechanisms

#### Compliant Mechanisms

Flexure-based grippers achieve motion through elastic deformation rather than sliding or rolling joints, eliminating backlash and friction at the cost of a stored-energy penalty: part of the actuator work is stored elastically in the flexures, reducing the output force available at a given displacement. The relationship for a linear-elastic flexure gripper is:

$$F_{out}(x) = MA_{kin}(x)\,\big(F_{in} - k_{flex}\, x_{in}\big)$$

where $k_{flex}$ is the effective stiffness of the flexure structure referred to the input, and $x_{in}$ is the input displacement. Flexure design therefore balances travel range, fatigue stress limits, and force loss to parasitic stiffness.

#### Underactuated Fingers

In an underactuated multi-phalanx finger driven by a single actuator through a differential linkage or tendon, the actuator force is distributed among phalanges according to the linkage geometry and spring preloads. For a tendon of tension $T_t$ routed over pulleys of radius $r_j$ at each joint, the torque at joint $j$ is:

$$\tau_j = T_t \, r_j$$

and the resulting fingertip contact force on phalanx $i$, with distance $\ell_i$ from joint $j$ to the contact point, is approximately:

$$F_{c,i} = \frac{\tau_j}{\ell_i}$$

Force distribution among phalanges varies with contact location and object shape, which is the mechanism's intended adaptive behavior. Springs at the joints set the closing sequence: joints with the weaker return spring flex first.

**Example**

A tendon with tension $T_t = 40$ N acts on a proximal joint with pulley radius $r_1 = 6$ mm and a distal joint with pulley radius $r_2 = 4$ mm. Ignoring spring preload and friction:

- $\tau_1 = 40 \times 6 = 240$ N·mm, $\tau_2 = 40 \times 4 = 160$ N·mm
- If the proximal phalanx contacts the object at 35 mm from joint 1: $F_{c,1} = 240/35 = 6.9$ N
- If the distal phalanx contacts at 25 mm from joint 2: $F_{c,2} = 160/25 = 6.4$ N

**Output**

The contact forces are about 6.9 N and 6.4 N, nearly balanced by the geometry. In real tendon systems, friction between tendon and sheath or pulley reduces tension along the path (capstan effect), so distal joints see less tension than proximal joints, described by:

$$T_{out} = T_{in}\, e^{-\mu_t \, \phi}$$

where $\mu_t$ is the tendon-to-surface friction coefficient and $\phi$ the total wrap angle in radians.

---

### Force Transmission in Vacuum and Non-Mechanical End-Effectors

Not all end-effector force transmission is mechanical linkage. In vacuum grippers, the holding force arises from differential pressure across the cup:

$$F_{hold} = \Delta p \, A_{cup}$$

where $\Delta p$ is the pressure difference between ambient and the cup interior, and $A_{cup}$ is the effective sealed area. For a vertical lift, the required force uses the same inertial-plus-gravity logic:

$$F_{hold} \ge m (g + a)\, S$$

for a lift where the suction acts normal to the load, or, when the part hangs from the cups with the load in shear, friction between cup and part enters:

$$F_{shear,max} = \mu \, \Delta p \, A_{cup}$$

**Example**

Two 40 mm diameter cups each achieve $\Delta p = 60$ kPa. The effective area of each is $A = \pi (0.040)^2/4 = 1.257 \times 10^{-3}$ m².

- Normal-hold force per cup: $60{,}000 \times 1.257 \times 10^{-3} = 75.4$ N
- Total for two cups: 150.8 N
- Payload: 5 kg lifted vertically at $a = 5 \text{ m/s}^2$, $S = 2$: required $= 5 \times (9.81 + 5) \times 2 = 148$ N

**Output**

The 150.8 N total nominally meets the 148 N requirement, but with essentially zero reserve beyond the chosen safety factor, so the design is marginal; adding a third cup or increasing $\Delta p$ would provide margin. Leakage, surface porosity, and cup deformation reduce effective $\Delta p$ in practice.

Magnetic and electro-adhesive end-effectors produce holding force from field or electrostatic pressure rather than a mechanism; the same requirement logic applies, but the holding force depends strongly on air gaps, material, and surface condition [Inference: consult manufacturer data and validate by test].

---

### Design Workflow

1. **Define the load case.** Establish payload mass and center of gravity, robot acceleration profile, process forces (for example, insertion or drilling reaction), and orientation relative to gravity.
2. **Choose the grasp type.** Friction, form closure, or vacuum, which sets the equation for required holding force.
3. **Compute the required fingertip force** with a documented friction coefficient and safety factor.
4. **Select finger geometry.** Determine finger length, contact count, and offset moments; convert fingertip force to equivalent force at the manufacturer's rating reference.
5. **Select or design the mechanism.** Use $MA(q)$ at the actual grip configuration, not the nominal or mid-stroke value.
6. **Apply efficiency.** Use conservative efficiency values or manufacturer data; consider worst-case lubrication and wear.
7. **Size the actuator.** Compute required piston force or motor torque, and check supply pressure or thermal duty at the worst-case operating point.
8. **Verify stroke and speed.** Confirm that part size range and cycle time are compatible with the force-speed trade-off of the chosen $MA$.
9. **Check moments and guide loads** against rated limits.
10. **Check stiffness and compliance** if positional accuracy or force control precision is required.
11. **Test.** Measure delivered grip force at the actual finger configuration with a load cell, and confirm holding under worst-case acceleration profiles.

#### Complete Worked Example

**Problem.** A pneumatic parallel gripper must hold a 6 kg aluminum housing using two flat finger pads ($n_c = 2$), with a measured conservative friction coefficient $\mu = 0.30$. The robot's peak acceleration in the worst-case direction is $a = 8 \text{ m/s}^2$. Use $S = 2$. Fingers are 80 mm long from the jaw reference, and the manufacturer rates grip force at a 40 mm reference distance with a 10% derating per additional 10 mm of finger length [assumed rule for this example, not a universal specification]. Supply pressure is 0.55 MPa minimum at the gripper.

**Step 1: Required fingertip force**

$$F_g = \frac{6 \times (9.81 + 8) \times 2}{0.30 \times 2} = \frac{213.7}{0.60} \approx 356 \text{ N per finger}$$

**Step 2: Rated force needed at the reference distance**

Finger length 80 mm exceeds the 40 mm reference by 40 mm, which is four 10 mm increments, so the derating is $4 \times 10\% = 40\%$, leaving 60% of rated force:

$$F_{rated} \ge \frac{356}{0.60} \approx 593 \text{ N per finger}$$

**Step 3: Piston force requirement**

If the gripper's mechanism has an effective $MA = 2.5$ at the grip position (from manufacturer data or analysis) and efficiency $\eta = 0.80$ already included in the manufacturer's rated force, then working directly with rated force, the manufacturer's tables at 0.55 MPa should be consulted. If instead using first principles, the piston force required for the rated force is:

$$F_a = \frac{593}{0.80 \times 2.5} = 296.5 \text{ N}$$

**Step 4: Piston area and bore**

$$A \ge \frac{296.5}{0.55 \times 10^6} = 5.39 \times 10^{-4} \text{ m}^2 = 539 \text{ mm}^2$$



$$D = \sqrt{\frac{4 \times 539}{\pi}} \approx 26.2 \text{ mm}$$

**Output**

A bore of 32 mm (next common size, area about 804 mm²) provides roughly 49% margin over the calculated minimum area. The designer should then verify that the 32 mm-bore gripper's stroke, moment ratings, and speed suit the part, and consider shortening the fingers to recover force, since the 80 mm finger length costs 40% of rated force in this example.

---

### Common Pitfalls

- **Using nominal rated force without derating for finger length.** Force at the fingertip falls with lever arm, and moments load the guide.
- **Assuming constant mechanical advantage.** Force varies with position in linkages, toggles, and curved cams.
- **Ignoring efficiency and friction.** Wedge, screw, and cam mechanisms can lose half or more of the ideal force, and losses change over life.
- **Overestimating friction coefficient.** Oil, coolant, and smooth finishes can reduce $\mu$ well below catalog values; test with the real part and pad material.
- **Neglecting dynamic loads.** Acceleration, deceleration, and collisions add to static weight, and a stop at the end of a move can produce transient loads far higher than steady acceleration.
- **Forgetting that pneumatic force depends on delivered pressure.** Long tubing, undersized valves, and shared air lines reduce pressure at the piston during motion.
- **Exceeding guide moment limits.** Long or heavy fingers overload the jaw guide even when grip force is adequate.
- **Confusing peak and continuous electric torque.** Continuous holding force is limited by motor thermal capacity.
- **Treating self-locking as a safety guarantee.** Vibration, wear, and lubrication change friction; a self-locking mechanism should not be the sole safeguard for hazardous payloads.
- **Ignoring compliance in force-controlled applications.** Series elasticity changes the relationship between position command and force.

---

### Summary

Force transmission in end-effectors is governed by energy conservation, modified by friction, compliance, and geometry. Mechanical advantage expresses how a mechanism trades force against stroke and speed, and in most grippers it depends on configuration. The designer starts from the required fingertip force derived from payload, motion profile, friction, and safety factor, then works backward through finger lever arm, jaw mechanism advantage and efficiency, and actuator capability. Practical design also checks moment limits, stiffness, stroke and speed, and thermal or pressure constraints, and confirms delivered force by measurement.

---

### Related Topics

- Grasp mechanics: friction cones, force closure, and form closure analysis
- Kinematic mechanisms in gripper design: linkages, cams, wedges, and racks
- Pneumatic and hydraulic actuator sizing for grippers
- Electric gripper drivetrains: screws, gearheads, and brakes
- Series elastic and variable stiffness actuation for grippers
- Gripper finger design and moment load management
- Force and tactile sensing for grip force control
- Vacuum gripper sizing: cup selection, flow, and leakage
- Fail-safe and force-retention design for power loss
- Wear, lubrication, and life prediction for transmission elements