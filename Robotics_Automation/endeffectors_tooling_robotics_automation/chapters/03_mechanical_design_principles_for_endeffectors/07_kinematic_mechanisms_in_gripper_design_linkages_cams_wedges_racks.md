## Kinematic Mechanisms in Gripper Design (Linkages, Cams, Wedges, Racks)


### Overview

A gripper's kinematic mechanism converts the motion and force of an actuator (pneumatic piston, electric motor, voice coil, shape-memory element) into the motion and force of the fingers or jaws. The mechanism determines the relationship between actuator effort and gripping force, the finger stroke, the finger trajectory (parallel translation versus angular swing), self-locking behavior, stiffness, speed, and how the gripper responds to loss of power or air pressure.

Four mechanism families dominate industrial and collaborative robot grippers:

| Family | Basic Principle | Typical Gripper Form |
| --- | --- | --- |
| Linkages | Rigid links connected by revolute or prismatic joints | Angular (pivoting) grippers, parallel-motion grippers, toggle grippers |
| Cams | Profiled surface drives a follower | Pin-in-slot (cam-slot) parallel grippers, cam-driven angular grippers |
| Wedges | Inclined plane converts axial motion to transverse motion | Wedge-hook and wedge-slide parallel grippers |
| Racks | Rack-and-pinion (or rack-and-gear) synchronizes opposing jaws | Electric parallel grippers, synchronized pneumatic grippers |

**Key Points**

- Mechanism choice sets the transmission ratio between actuator force and fingertip force, and this ratio often varies with finger position.
- The same actuator can produce very different gripping forces depending on the mechanism and its geometry.
- Friction, backlash, compliance, and wear in the mechanism reduce real-world efficiency relative to ideal kinematic relationships.
- Self-locking mechanisms can hold a part without continuous actuator effort, which affects safety and energy consumption.

---

### Fundamental Concepts

#### Degrees of Freedom and the Gruebler Equation

The mobility of a planar mechanism is given by the Gruebler (Kutzbach) equation:

$$M = 3(n - 1) - 2 j_1 - j_2$$

where $n$ is the number of links (including the fixed frame), $j_1$ is the number of one-degree-of-freedom joints (revolute or prismatic), and $j_2$ is the number of two-degree-of-freedom joints (cam or gear contacts). A single-actuator gripper mechanism is designed for $M = 1$, so one input motion produces a fully determined finger motion.

**Example**

A four-bar linkage has $n = 4$ links and $j_1 = 4$ revolute joints, $j_2 = 0$:

$$M = 3(4 - 1) - 2(4) - 0 = 1$$

**Output**

$M = 1$, so a single input (actuator stroke or motor angle) fully determines the linkage configuration.

#### Virtual Work and Force Transmission

For an ideal, frictionless mechanism, input power equals output power. Using the principle of virtual work with actuator force $F_a$ moving through displacement $\delta x_a$, and gripping force $F_g$ acting through fingertip displacement $\delta x_g$:

$$F_a \, \delta x_a = F_g \, \delta x_g$$

The force amplification ratio, also called the mechanical advantage, is therefore:

$$MA = \frac{F_g}{F_a} = \frac{\delta x_a}{\delta x_g}$$

Real mechanisms include an efficiency factor $\eta$ (where $0 < \eta \le 1$):

$$F_g = \eta \cdot MA \cdot F_a$$

This shows the fundamental trade-off: a mechanism that amplifies force reduces the fingertip stroke obtained per unit of actuator stroke, and vice versa.

#### Grip Force Requirements

The required gripping force for a friction (pinch) grasp of a part of mass $m$ under acceleration $a$, with friction coefficient $\mu$, $n_c$ contact points, and a safety factor $S$, is commonly estimated as:

$$F_g \ge \frac{m (g + a) \cdot S}{\mu \, n_c}$$

**Example**

A part of mass 2.0 kg is held by two finger contacts ($n_c = 2$), with $\mu = 0.3$, robot acceleration $a = 5 \text{ m/s}^2$ in the direction that adds to gravity, and safety factor $S = 2$:

$$F_g \ge \frac{2.0 \times (9.81 + 5) \times 2}{0.3 \times 2} = \frac{59.24}{0.6} \approx 98.7 \text{ N}$$

**Output**

Each finger must apply roughly 99 N. This target drives the choice of actuator and mechanism amplification.

---

### Linkage Mechanisms

#### Overview

Linkage grippers use rigid bars with revolute (pin) joints, and sometimes prismatic sliders, to transmit motion. Their advantages include high mechanical advantage potential, low friction (rolling or pin-joint contacts), compact packaging, and design flexibility in tuning the force-versus-position characteristic. Disadvantages include nonlinear force transmission, finger paths that may be arcs rather than straight lines, and design sensitivity to link-length tolerances.

#### Common Linkage Types

| Linkage | Description | Finger Motion | Notes |
| --- | --- | --- | --- |
| Slider-crank | Piston drives a crank-connected finger | Angular swing | Compact; force varies strongly with angle |
| Four-bar (crank-rocker, double-rocker) | Four links, four revolute joints | Angular swing | Versatile; can produce approximate parallel motion |
| Parallelogram four-bar | Opposite links equal length | Translational motion of the coupler (finger stays parallel) | Fingers remain parallel to a reference orientation while moving on arcs |
| Toggle linkage | Links approach a collinear ("dead center") configuration | Angular or linear | Very high force amplification near toggle; self-locking possible |
| Scissor / pantograph | Crossed link pairs | Linear extension | Large stroke; used in stroke-amplifying designs |
| Watt / Stephenson six-bar | Six links | Angular or complex | Used for adaptive (underactuated) fingers |

#### Slider-Crank Angular Gripper

A pneumatic piston pushes a slider connected by a connecting rod (coupler) to a finger that pivots about a fixed axis.

Let the crank (finger lever) have length $r$, the connecting rod length $l$, and let $\theta$ be the crank angle measured from the line of slider travel. The slider displacement is:

$$x(\theta) = r \cos\theta + \sqrt{l^2 - r^2 \sin^2\theta}$$

The instantaneous transmission of piston force to finger torque follows from the velocity relationship. Differentiating gives the slider velocity:

$$\dot{x} = -r \dot{\theta}\left(\sin\theta + \frac{r \sin\theta \cos\theta}{\sqrt{l^2 - r^2 \sin^2\theta}}\right)$$

For an ideal mechanism, the finger torque $\tau$ relates to the piston force $F_a$ by:

$$\tau = F_a \left|\frac{dx}{d\theta}\right|$$

and the gripping force at a fingertip located at distance $L_f$ from the pivot (force perpendicular to the finger) is:

$$F_g = \frac{\tau}{L_f} = F_a \frac{\left|dx/d\theta\right|}{L_f}$$

**Example**

Let $r = 20$ mm, $l = 60$ mm, and evaluate at $\theta = 60°$ with $F_a = 200$ N and $L_f = 50$ mm.

- $\sin 60° = 0.866$, $\cos 60° = 0.5$
- $\sqrt{l^2 - r^2 \sin^2\theta} = \sqrt{3600 - 400 \times 0.75} = \sqrt{3300} \approx 57.45$ mm
- $\left|\frac{dx}{d\theta}\right| = r\left(\sin\theta + \frac{r \sin\theta \cos\theta}{57.45}\right) = 20 \times \left(0.866 + \frac{20 \times 0.866 \times 0.5}{57.45}\right) = 20 \times (0.866 + 0.1507) = 20.33$ mm/rad
- $\tau = 200 \times 20.33 = 4066$ N·mm
- $F_g = \frac{4066}{50} \approx 81.3$ N (ideal, frictionless)

**Output**

The ideal fingertip force is about 81 N at $\theta = 60°$. With an efficiency of, for instance, $\eta = 0.85$ (an assumed value; actual efficiency depends on joint design and lubrication), the delivered force would be roughly 69 N.

#### Parallelogram Linkage Gripper

A parallelogram four-bar keeps the finger pad orientation constant while it moves along an arc. Two equal-length parallel cranks of length $r$ connect a fixed base to a coupler (the finger). As the cranks rotate by $\phi$, the coupler translates without rotating, tracing a circular arc of radius $r$.

The lateral (jaw-opening) displacement of the finger for crank angle $\phi$ measured from vertical is:

$$y = r \sin\phi$$

and the accompanying vertical displacement (which causes the fingertip to rise or drop) is:

$$z = r (1 - \cos\phi)$$

**Example**

With $r = 30$ mm and $\phi = 20°$:

- $y = 30 \sin 20° = 10.26$ mm
- $z = 30(1 - \cos 20°) = 30 \times 0.0603 = 1.81$ mm

**Output**

The finger moves about 10.3 mm laterally while rising about 1.8 mm. This vertical drift is a known characteristic of parallelogram linkages and affects part-height engagement when gripping.

**Key Points**

- Parallelogram linkages preserve finger orientation but not finger height.
- The vertical drift scales approximately with $y^2 / (2r)$ for small angles, so longer cranks reduce it.
- Doubling the crank length halves the vertical drift for the same lateral stroke.

#### Toggle Linkage

A toggle linkage consists of two links that approach a collinear configuration under the actuator load. Near the toggle position, the output force grows rapidly for a fixed input force.

For a symmetric toggle with two links of length $L$ each, inclined at angle $\alpha$ from the line perpendicular to the input force direction, the output force (clamping force) for input force $F_a$ is:

$$F_g = \frac{F_a}{2 \tan\alpha}$$

As $\alpha \to 0$, $F_g \to \infty$ in the ideal case. In real mechanisms, link elasticity, joint clearance, and friction limit the achievable force, and over-center behavior can cause locking.

**Example**

With $F_a = 100$ N and $\alpha = 5°$:

$$F_g = \frac{100}{2 \tan 5°} = \frac{100}{2 \times 0.0875} \approx 571 \text{ N}$$

At $\alpha = 2°$:

$$F_g = \frac{100}{2 \times 0.03492} \approx 1432 \text{ N}$$

**Output**

Reducing the toggle angle from 5° to 2° raises the ideal clamping force from about 571 N to about 1432 N for the same 100 N input, but the usable stroke near this configuration is very small. Real forces will be lower because of elastic deflection and friction. [Inference: actual achievable force depends heavily on link stiffness and joint clearance and must be validated by testing.]

**Design considerations for toggle grippers**

- Toggle grippers give large force over a very short stroke; they are suited to clamping parts of tightly controlled size.
- Because force depends steeply on angle, part size variation produces large force variation. Compliance (a spring in the linkage) is often added to limit peak force.
- Over-center toggle can hold the part if actuator pressure is lost, which is a safety feature but can complicate release.

#### Underactuated (Adaptive) Linkage Fingers

Underactuated fingers use multiple phalanges driven by a single actuator through a linkage or tendon, with springs or mechanical limits distributing motion. The finger conforms to the object shape before the actuator force is fully applied. Six-bar and eight-bar linkage fingers are common in adaptive robotic hands. The mechanism naturally distributes contact forces among phalanges according to the linkage's force-transmission geometry.

#### Linkage Design Guidance

- Use the transmission angle (angle between coupler and output link) as a quality metric. Transmission angles far from 90° cause poor force transmission and possible binding; a common design guideline is to keep the minimum transmission angle above about 30° to 40° [Inference: the exact threshold depends on friction and application].
- Analyze the mechanism through the full stroke, not only at the grip point, because force transmission varies with angle.
- Include joint clearance and link compliance in the tolerance analysis for precision applications.
- Use bushings or needle bearings on high-cycle pivots to limit wear and backlash.

---

### Cam Mechanisms

#### Overview

Cam mechanisms use a shaped contour (a slot, groove, or edge) to guide a follower (a pin or roller). In grippers, the most common form is the cam-slot (pin-in-slot) parallel gripper: a piston-driven cam plate has angled slots, and pins on the jaws ride in those slots. As the piston moves axially, the slot's inclination forces the jaws to translate perpendicular to the piston axis.

#### Slot Cam Kinematics

For a straight slot inclined at angle $\beta$ from the piston axis, the jaw displacement $y$ relates to the piston displacement $x$ by:

$$y = x \tan\beta$$

The velocity and force relationships are:

$$\dot{y} = \dot{x} \tan\beta$$



$$F_g = \frac{F_a}{\tan\beta} \cdot \eta$$

for a frictionless slot per jaw when the piston force $F_a$ is shared among the jaws, with $\eta$ accounting for friction.

For two symmetric jaws sharing the piston force equally, each jaw receives:

$$F_{g,\text{per jaw}} = \frac{F_a}{2 \tan\beta} \cdot \eta$$

**Example**

A cam-slot gripper has a slot angle of $\beta = 30°$, piston force $F_a = 300$ N, two jaws, and assumed efficiency $\eta = 0.8$:

$$F_{g,\text{per jaw}} = \frac{300}{2 \tan 30°} \times 0.8 = \frac{300}{2 \times 0.5774} \times 0.8 = 259.8 \times 0.8 \approx 208 \text{ N}$$

**Output**

Each jaw delivers about 208 N under these assumptions. The jaw stroke is $y = x \tan 30° = 0.577 x$; a 20 mm piston stroke gives about 11.5 mm of jaw travel per jaw.

#### Effect of Slot Angle

| Slot Angle $\beta$ | $\tan\beta$ | Stroke Ratio $y/x$ | Ideal Force Ratio per Jaw $F_g/F_a$ (two jaws) |
| --- | --- | --- | --- |
| 15° | 0.268 | 0.268 | 1.87 |
| 30° | 0.577 | 0.577 | 0.87 |
| 45° | 1.000 | 1.000 | 0.50 |
| 60° | 1.732 | 1.732 | 0.29 |

Small slot angles produce large force amplification and small stroke; large slot angles produce high speed and long stroke at reduced force.

#### Contact Stress and Wear

Pin-in-slot contacts concentrate load along a line or point, so contact stress and wear are primary design constraints. Hertzian contact stress for a cylindrical pin in a flat-bottomed slot (line contact) can be estimated by the maximum contact pressure:

$$p_{\max} = \sqrt{\frac{F' E^*}{\pi R^*}}$$

where $F'$ is the force per unit contact length, $E^*$ is the effective modulus, and $R^*$ is the effective contact radius. For steel-on-steel contact, hardened (often case-hardened or through-hardened) pins and slots and adequate lubrication are standard practice. Roller followers reduce friction and wear relative to sliding pins.

#### Variable-Profile Cams

A curved slot can vary the mechanical advantage along the stroke. A slot with a shallow angle near the closed position and a steeper angle near the open position gives high force at the grip point with fast opening travel. The slot profile can be designed by specifying the desired $y(x)$ relationship:

$$\frac{dy}{dx} = \tan\beta(x)$$

**Example**

A designer wants a jaw travel-to-piston-travel ratio of 0.3 near the closed position and 1.0 near fully open. A slot profile with $\beta$ ramping from about 16.7° ($\tan\beta = 0.3$) to 45° ($\tan\beta = 1.0$) achieves this. The grip force is highest when the jaws are near closed, where most gripping occurs.

**Output**

The gripper delivers high gripping force at small openings while retaining rapid opening and closing over the large-stroke portion. The tradeoff is more complex slot machining.

#### Cam Design Considerations

- The pressure angle (angle between the follower's motion direction and the contact normal force direction) should be limited to reduce side loads and binding. Commonly cited limits are in the range of 30° for translating followers [Inference: acceptable limits depend on lubrication, materials, and duty].
- Slot angles below about the friction angle can cause self-locking (see Wedges below), which may be desired or undesired.
- Cam-slot grippers concentrate moment loads on the guide; a separate linear guide (for example, a dovetail slide or recirculating-ball guide) supports the jaws and carries moments, while the cam only transmits the actuating force.

---

### Wedge Mechanisms

#### Overview

A wedge converts axial motion into transverse motion through an inclined sliding surface. In grippers, a wedge (or wedge hook) driven by the piston pushes against inclined surfaces on the jaws, forcing them outward or inward. Wedge grippers offer very high force amplification, high stiffness, and strong resistance to external moments, and they are widely used where heavy or high-force gripping is required.

#### Wedge Force Analysis

Consider a wedge of half-angle... more precisely, a wedge whose inclined surface makes angle $\gamma$ with the direction of piston motion, in contact with a jaw surface at friction coefficient $\mu$. Define the friction angle:

$$\varphi = \arctan\mu$$

For a wedge pushed by force $F_a$ along its axis, driving a jaw against a clamping load $F_g$ (the transverse force on the jaw), the ideal (frictionless) relation is:

$$F_g = \frac{F_a}{\tan\gamma}$$

With friction on the inclined surface (and neglecting friction elsewhere), the relationship becomes:

$$F_g = F_a \, \frac{1 - \mu \tan\gamma}{\tan\gamma + \mu}$$

Rearranging using the friction angle for a cleaner form:

$$F_g = \frac{F_a}{\tan(\gamma + \varphi)}$$

**Example**

A wedge with $\gamma = 10°$, friction coefficient $\mu = 0.1$ (so $\varphi = \arctan 0.1 = 5.71°$), and $F_a = 500$ N:

- Ideal (frictionless): $F_g = \frac{500}{\tan 10°} = \frac{500}{0.1763} = 2836$ N
- With friction: $F_g = \frac{500}{\tan(10° + 5.71°)} = \frac{500}{\tan 15.71°} = \frac{500}{0.2810} \approx 1779$ N

Efficiency for this wedge is therefore:

$$\eta = \frac{\tan\gamma}{\tan(\gamma + \varphi)} = \frac{0.1763}{0.2810} \approx 0.627$$

**Output**

The ideal clamping force is about 2836 N, but friction reduces it to about 1779 N, an efficiency of roughly 63%. Friction losses in wedge mechanisms are significant, so lubrication and surface treatment strongly influence delivered force.

#### Self-Locking Condition

A wedge is self-locking (the load cannot back-drive the wedge) when the wedge angle is smaller than the friction angle:

$$\gamma \le \varphi = \arctan\mu$$

**Example**

With $\mu = 0.1$, $\varphi = 5.71°$. A wedge with $\gamma = 4°$ is self-locking: pushing on the jaw cannot force the wedge back. A wedge with $\gamma = 10°$ is not self-locking under those friction conditions.

**Output**

Self-locking wedges hold the part after actuator pressure is lost, but they may also require a pull force to release, and stick-slip can produce jerky release. Friction coefficient varies with lubrication, temperature, and wear, so self-locking behavior should be treated with margin [Inference: relying on self-locking alone for safety-critical holding is not recommended without independent verification].

#### Wedge-Hook Parallel Gripper

The wedge-hook design uses a wedge-shaped piston head engaging hook-shaped tongues in the jaws. When the piston moves, the wedge surface forces the jaws to translate along a linear guide. The wedge mechanism provides:

- High gripping force relative to piston size.
- High stiffness and precision because the wedge and guide surfaces support the jaws over large contact areas.
- Force multiplication that is nearly constant over the stroke if the wedge angle is constant.
- Good force retention if pressure drops, when combined with a spring or a small self-locking angle.

#### Wedge Design Considerations

- Balance between force amplification (small $\gamma$) and stroke (large $\gamma$).
- Use hardened, ground wedge and mating surfaces; add solid-lubricant coatings for dry running.
- Provide a separate linear guide to carry moments so the wedge only transmits the actuating force.
- Account for thermal expansion: wedge fits are tight, and temperature change can alter preload.

---

### Rack-and-Pinion Mechanisms

#### Overview

A rack-and-pinion gripper uses a central pinion gear meshing with two racks, one on each jaw carrier. When the pinion rotates (or when one rack is driven linearly and the pinion synchronizes the other), the two racks move in opposite directions, giving symmetric, synchronized, centering jaw motion. Electric parallel grippers commonly drive the pinion with a motor and gearbox, while pneumatic versions use a piston with a rack that turns the pinion, which in turn drives the opposing jaw.

#### Kinematics

For a pinion of pitch radius $r_p$ rotating by angle $\theta$, each rack moves by:

$$y = r_p \theta$$

With racks on opposite sides of the pinion, the two jaws move in opposite directions, so the total jaw opening change is $2 r_p \theta$.

The force relationship, with motor torque $T_m$ at the pinion (after any gearbox reduction of ratio $N$ and efficiency $\eta_g$):

$$F_g = \frac{N \, \eta_g \, T_m}{r_p} \cdot \eta_{rp}$$

where $\eta_{rp}$ is the rack-and-pinion mesh efficiency (typically high for well-made spur gearing; the exact value depends on manufacturing quality and lubrication [Inference]).

For a single pinion between two racks, both jaws experience equal and opposite force, so the force per jaw equals the tangential force at the pinion pitch circle.

**Example**

A brushless motor delivers $T_m = 0.05$ N·m. A planetary gearbox has ratio $N = 16$ with $\eta_g = 0.85$. The pinion pitch radius is $r_p = 8$ mm $= 0.008$ m. The rack-and-pinion mesh efficiency is assumed to be $\eta_{rp} = 0.95$.

$$F_g = \frac{16 \times 0.85 \times 0.05}{0.008} \times 0.95 = \frac{0.68}{0.008} \times 0.95 = 85 \times 0.95 \approx 80.8 \text{ N}$$

**Output**

Each jaw delivers about 81 N. The total jaw speed for a motor speed of 6000 rpm (100 rev/s at the motor, giving $100/16 = 6.25$ rev/s at the pinion):

- Linear speed per jaw: $v = 2\pi r_p \times 6.25 = 2\pi \times 0.008 \times 6.25 \approx 0.314$ m/s
- Relative closing speed between jaws: about $0.628$ m/s, ignoring acceleration limits and motor torque-speed characteristics.

#### Stroke and Tooth Load

Total jaw stroke $S$ (opening change) relates to pinion rotation by:

$$S = 2 r_p \theta$$

For a total stroke of 40 mm and $r_p = 8$ mm:

$$\theta = \frac{S}{2 r_p} = \frac{40}{16} = 2.5 \text{ rad} \approx 143°$$

The tooth bending load must be checked, for instance with the Lewis bending equation for gear teeth:

$$\sigma = \frac{F_t}{b \, m \, Y}$$

where $F_t$ is the tangential load, $b$ the face width, $m$ the module, and $Y$ the Lewis form factor. Gripping applications involve intermittent, shock-prone loads (impact on part contact), so a suitable service factor should be applied.

#### Backlash and Precision

Backlash in the rack-and-pinion mesh appears as play in jaw position, affecting position repeatability and centering precision. Mitigations include:

- Preloaded split (anti-backlash) pinions.
- Spring-loaded rack or spring-preloaded pinion pairs.
- Higher-precision (ground) gear quality grades.
- Designing the gripping load direction so the mesh remains loaded on one flank during holding.

#### Rack-and-Pinion Design Considerations

- Provides inherently synchronized, self-centering motion, which is valuable for centering cylindrical or symmetric parts.
- Not self-locking in the general case (rack-and-pinion is reversible), so an electric gripper typically needs a holding torque from the motor, a brake, or a worm-type or lead-screw stage elsewhere in the drivetrain to hold force without power.
- The pinion can be driven by a lead screw and a nut with racks, or by a worm gear, to add self-locking and further reduction.
- Efficiency is generally higher than wedge or cam-slot designs, improving power economy in electric grippers.

---

### Combined and Hybrid Mechanisms

Real grippers often combine mechanisms to exploit their respective advantages.

| Combination | Example | Benefit |
| --- | --- | --- |
| Lead screw + linkage | Electric gripper with screw driving a toggle | Motor-driven high force, self-locking near toggle |
| Piston + wedge + rack synchronizer | Pneumatic parallel gripper with wedge drive and a rack-and-pinion synchronizing the jaws | High force from wedge, centering from rack |
| Motor + worm gear + linkage | Angular electric gripper | Self-locking drivetrain with linkage geometry for force shaping |
| Cam + spring | Cam-actuated gripper with spring return | Fail-safe close or open |
| Linkage + compliance element | Adaptive finger with springs | Conforms to varied part shapes |

---

### Comparison of Mechanisms

| Attribute | Linkage | Cam-Slot | Wedge | Rack-and-Pinion |
| --- | --- | --- | --- | --- |
| Force amplification potential | High (especially toggle) | Moderate to high | High to very high | Set by gear ratio |
| Stroke per actuator travel | Variable (nonlinear) | Set by slot angle | Set by wedge angle | Fixed by pinion radius |
| Finger path | Arc (angular) or approximate parallel | Straight (parallel) | Straight (parallel) | Straight (parallel) |
| Synchronization / centering | Depends on layout | Yes for symmetric slots | Yes for symmetric wedges | Inherent |
| Self-locking tendency | Toggle: yes; others: no | Low slot angle: possible | Small angle: yes | Generally no |
| Efficiency | High (pin joints) | Moderate (sliding contact) | Lower (sliding friction) | High |
| Stiffness / moment capacity | Depends on links | Needs separate guide | High | Needs separate guide |
| Backlash | Joint clearance | Slot-pin clearance | Wedge fit clearance | Gear backlash |
| Complexity to manufacture | Moderate | Moderate to high (slot machining) | Moderate (ground surfaces) | Moderate (gear cutting) |
| Typical use | Angular, adaptive, toggle clamps | Pneumatic parallel grippers | Heavy-duty pneumatic parallel grippers | Electric parallel, synchronized grippers |

---

### Mechanism Architecture Diagram

```mermaid
flowchart TD
    A[Actuator: Pneumatic Piston / Motor / Voice Coil] --> B{Mechanism Family}
    B --> C[Linkage]
    B --> D[Cam-Slot]
    B --> E[Wedge]
    B --> F[Rack and Pinion]
    C --> C1[Slider-crank: angular jaws]
    C --> C2[Parallelogram: parallel-orientation fingers]
    C --> C3[Toggle: high force, short stroke]
    C --> C4[Underactuated: adaptive fingers]
    D --> D1[Straight slot: constant ratio]
    D --> D2[Curved slot: variable ratio]
    E --> E1[Wedge-hook: high force, stiff]
    E --> E2[Self-locking small angle]
    F --> F1[Single pinion: centering, sync]
    F --> F2[Preloaded pinion: low backlash]
    C1 --> G[Fingers / Jaws]
    C2 --> G
    C3 --> G
    C4 --> G
    D1 --> G
    D2 --> G
    E1 --> G
    E2 --> G
    F1 --> G
    F2 --> G
    G --> H[Part Grip: Friction or Form Closure]
```

### Mechanism Schematic Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img" aria-label="(svg_diagram) Cam-slot and wedge gripper schematics">
<title>(svg_diagram) Cam-Slot and Wedge Parallel Gripper Schematics</title>
<rect x="0" y="0" width="720" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">(svg_diagram) Cam-Slot vs Wedge Gripper Kinematics</text>


<text x="170" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#222222`">Cam-Slot Gripper</text>


<rect x="60" y="70" width="220" height="200" fill="#eceff1" stroke="#37474f" />

<rect x="150" y="90" width="40" height="170" fill="#90a4ae" stroke="#37474f" />

<line x1="150" y1="130" x2="110" y2="170" stroke="#c62828" stroke-width="3" />
<line x1="190" y1="130" x2="230" y2="170" stroke="#c62828" stroke-width="3" />

<rect x="70" y="170" width="40" height="60" fill="#607d8b" stroke="#263238" />
<rect x="230" y="170" width="40" height="60" fill="#607d8b" stroke="#263238" />

<circle cx="110" cy="170" r="4" fill="#000000" />
<circle cx="230" cy="170" r="4" fill="#000000" />

<line x1="170" y1="280" x2="170" y2="262" stroke="#1565c0" stroke-width="2" />
<polygon points="170,258 164,270 176,270" fill="#1565c0" />
<text x="170" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1565c0">Piston force Fa (axial)</text>
<text x="170" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Jaw motion: y = x tan(beta)</text>
<text x="170" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Force per jaw: Fa / (2 tan(beta))</text>


<text x="540" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#222222`">Wedge Gripper</text>


<rect x="430" y="70" width="220" height="200" fill="#eceff1" stroke="#37474f" />

<polygon points="540,90 510,190 570,190" fill="#90a4ae" stroke="#37474f" />

<rect x="440" y="170" width="60" height="60" fill="#607d8b" stroke="#263238" />
<rect x="580" y="170" width="60" height="60" fill="#607d8b" stroke="#263238" />

<line x1="510" y1="190" x2="500" y2="190" stroke="#c62828" stroke-width="3" />
<line x1="570" y1="190" x2="580" y2="190" stroke="#c62828" stroke-width="3" />

<line x1="540" y1="280" x2="540" y2="262" stroke="#1565c0" stroke-width="2" />
<polygon points="540,258 534,270 546,270" fill="#1565c0" />
<text x="540" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1565c0">Piston force Fa (axial)</text>
<text x="540" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Ideal: Fg = Fa / tan(gamma)</text>
<text x="540" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">With friction: Fg = Fa / tan(gamma + phi)</text>
</svg>

---

### Selection Guidance

#### Decision Workflow

1. **Establish requirements:** required grip force, stroke, cycle time, part size range, environment (dust, washdown, temperature), power source (air, electric), and fail-safe behavior on power loss.
2. **Match finger motion to the part:** angular jaws suit round or irregular parts and tight envelopes; parallel jaws suit prismatic parts and centering; adaptive linkages suit variable or fragile items.
3. **Choose the mechanism by dominant need:**
   - Highest force and stiffness at small size: wedge or toggle.
   - Synchronized centering with efficient electric drive: rack-and-pinion.
   - Compact pneumatic parallel gripper with moderate force: cam-slot.
   - Adaptive, conformal grasp: underactuated linkage.
4. **Check self-locking and fail-safe behavior** against safety requirements.
5. **Validate force through the full stroke** (not only at nominal), including friction and compliance.
6. **Validate tolerance, backlash, and wear** against repeatability and life requirements.

#### Sizing Example: Electric Gripper With Rack-and-Pinion

**Requirement:** Grip a 1.5 kg part using two fingertip contacts with $\mu = 0.4$, acceleration $a = 8 \text{ m/s}^2$, safety factor $S = 2$.

$$F_g \ge \frac{1.5 \times (9.81 + 8) \times 2}{0.4 \times 2} = \frac{53.43}{0.8} \approx 66.8 \text{ N per finger}$$

For a pinion of $r_p = 10$ mm, the required pinion torque at the mesh is:

$$T_p = F_g \, r_p = 66.8 \times 0.010 = 0.668 \text{ N·m}$$

With a gearbox ratio $N = 20$ and $\eta_g = 0.8$, the motor torque needed is:

$$T_m = \frac{T_p}{N \, \eta_g} = \frac{0.668}{20 \times 0.8} = 0.0418 \text{ N·m}$$

**Output**

A motor delivering at least about 0.042 N·m continuous torque (with margin, for example 1.5 times, giving roughly 0.063 N·m) meets the requirement. Holding this force continuously produces heat, so the thermal duty of the motor must also be checked.

---

### Common Pitfalls

- **Assuming constant force through the stroke.** Linkages and toggles vary strongly with angle; a gripper rated at nominal force may deliver far less at the end of stroke.
- **Neglecting friction in wedge and cam designs.** Sliding contact efficiency can be well below 1, and it changes with lubrication and wear.
- **Relying on self-locking for safety without margin.** Friction coefficient varies; vibration can reduce effective friction and allow creep.
- **Using the mechanism to carry external moments.** Cams, racks, and linkages transmit actuation force; a separate guide (linear rail, dovetail, cross-roller) should carry moment loads from long or heavy fingers.
- **Ignoring backlash.** Backlash in racks, joints, and slots degrades repeatability and can allow part shift during acceleration.
- **Overlooking finger length effects.** Longer fingers reduce the effective force at the tip and increase deflection; manufacturer force ratings are typically specified at a defined finger length and moment limit.
- **Ignoring actuator dynamics.** Pneumatic supply pressure, valve response, and cushioning affect real grip force and timing; behavior may vary with supply conditions.
- **Poor transmission angle in linkages.** Near dead-center or at small transmission angles, joint friction and clearance dominate and can cause binding.

---

### Summary

Kinematic mechanisms in gripper design translate actuator motion into finger motion while shaping force, stroke, speed, stiffness, and locking behavior. Linkages offer flexible, low-friction designs and can achieve very high force near toggle, at the cost of nonlinear force transmission. Cam-slot mechanisms provide compact, synchronized parallel motion with a force-to-stroke ratio set by slot angle, subject to contact stress and wear. Wedge mechanisms deliver high force and stiffness with self-locking potential, at the cost of sliding-friction losses. Rack-and-pinion mechanisms provide efficient, inherently synchronized, centering motion, generally requiring a separate holding strategy. Effective design analyzes force transmission through the full stroke, includes friction and compliance, separates actuation from guidance, and validates against real grip requirements and fail-safe conditions.

---

### Related Topics

- Grasp mechanics: friction cone, force closure, and form closure
- Underactuated and adaptive finger design (differential mechanisms, tendon-driven fingers)
- Pneumatic actuator sizing, cushioning, and air consumption for grippers
- Electric gripper drivetrains: lead screw, worm gear, harmonic, and planetary reducers
- Compliant mechanisms and flexure-based gripper design
- Gripper finger design: stiffness, mass reduction, and finger-to-part interface
- Fail-safe and holding-force design (spring-return, self-locking, brakes)
- Force and position sensing in gripper mechanisms
- Wear, lubrication, and life prediction for sliding and rolling mechanism elements
- Multi-fingered dexterous hand mechanism design