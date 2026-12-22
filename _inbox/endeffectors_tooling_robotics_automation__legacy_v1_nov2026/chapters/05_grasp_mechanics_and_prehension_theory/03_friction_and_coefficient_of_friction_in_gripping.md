## Friction and Coefficient of Friction in Gripping

### Overview

**Friction** is the tangential resistance force that arises at the contact between a gripper finger (or pad) and a workpiece. In a friction grip, the normal force applied by the fingers produces a friction force at each contact, and those friction forces carry the load of the part: its weight, inertial forces during motion, and process forces. The **coefficient of friction** $\mu$ is the dimensionless parameter that relates the maximum tangential force to the normal force at a contact. It sets how much grip force is needed, how robust a grasp is to disturbances, and whether a grasp can be force-closed at all.

Friction is the least certain quantity in grasp design. Geometry, mass, and acceleration are known or measurable, but $\mu$ depends on materials, surface finish, contamination, contact pressure, temperature, speed, wear, and humidity. Good gripping practice treats $\mu$ as a measured, uncertain, bounded quantity and sizes the grip with a safety factor.

**Key Points**

- Under the Coulomb model, the tangential contact force is bounded by $\lVert f_t\rVert\le\mu f_n$, which defines the **friction cone** with half-angle $\alpha=\arctan\mu$.
- Static friction ($\mu_s$) governs whether a held part slips. Kinetic friction ($\mu_k$) is usually lower, so once slip starts it tends to continue.
- $\mu$ is a property of a material pair under specific conditions, not of one material. Values in tables are rough starting points that need measurement for the actual pad and part.
- Required grip force scales as $1/\mu$. An error in $\mu$ translates directly into a loss of safety margin.
- Soft pads raise friction and torsional capacity but make $\mu$ depend on normal load, contact area, and viscoelastic behavior.
- Friction also acts inside the gripper mechanism (guides, tendons, wedges, screws), where it reduces the force delivered to the fingers or provides self-locking.
- Slip is detected and managed with sensing (jaw position, force, tactile) and controlled with margins on $f_t/f_n$.

### Physical Basis of Friction

#### Amontons–Coulomb Laws

The classical empirical laws describe dry sliding friction between rigid bodies:

1. The friction force is proportional to the normal force.
2. The friction force is independent of the apparent contact area.
3. The kinetic friction force is independent of sliding speed.

These laws are good approximations for many hard, dry surfaces. They fail in important ways for the elastomers commonly used on gripper pads (see Contact Mechanics Effects).

#### Origin of Friction

Friction results from several mechanisms that add together to different degrees depending on the materials:

| Mechanism | Description | Relevance to gripping |
| --- | --- | --- |
| Adhesion | Molecular bonds form and shear at the true contact area, which is a small fraction of the apparent area | Dominant for clean, smooth surfaces and for elastomers |
| Deformation (hysteresis) | Asperities of the harder surface deform the softer viscoelastic one, dissipating energy | Important for rubber and polyurethane pads on rough parts |
| Ploughing | Hard asperities cut grooves in a softer surface | Causes marking and wear on soft or finished parts |
| Mechanical interlock | Teeth, serrations, or knurls indent the part | Not a true Coulomb effect, and can damage the part |

#### Static and Kinetic Friction

The maximum static friction force is $F_s=\mu_s F_n$. Once the surfaces slide, the friction force becomes $F_k=\mu_k F_n$ with typically $\mu_k\le\mu_s$. For grip design, use the static coefficient (with margin) as the slip threshold, since slip onset is the failure event. The drop to $\mu_k$ after slip begins means a slipping part has less resistance and can accelerate out of the grip.

#### Velocity Dependence and the Stribeck Effect

Real friction varies with sliding velocity $v$. A common model, the **Stribeck curve**, combines Coulomb, static, and viscous terms:

$$F_f(v)=\Big[F_c+(F_s-F_c)\,e^{-(|v|/v_s)^{\delta}}\Big]\operatorname{sgn}(v)+\sigma_v v$$

where $F_c$ is the Coulomb level, $F_s$ the static (breakaway) level, $v_s$ the Stribeck velocity, $\delta$ a shape exponent, and $\sigma_v$ the viscous coefficient. The falling part of the curve at low speed can cause **stick–slip** oscillation, which matters during slow release, in-hand sliding, and pivoting.

#### Friction Angle

The **friction angle** is $\varphi=\arctan\mu$. It is the steepest inclination at which a part rests on a surface without sliding, and the half-angle of the friction cone.

| $\mu$ | Friction angle $\varphi$ |
| --- | --- |
| 0.1 | $5.7^\circ$ |
| 0.2 | $11.3^\circ$ |
| 0.3 | $16.7^\circ$ |
| 0.5 | $26.6^\circ$ |
| 0.8 | $38.7^\circ$ |
| 1.0 | $45.0^\circ$ |

### Coefficient of Friction

#### Definition

$$\mu=\frac{F_t}{F_n}\ \ \text{at the onset of slip (static) or during steady sliding (kinetic)}$$

Here $F_t$ is the tangential force and $F_n$ the normal force at the contact. At a contact that is not about to slip, $F_t/F_n<\mu_s$. The ratio $F_t/F_n$ is the **utilization** of friction. Gripping reliability depends on keeping utilization well below $\mu_s$ for the worst-case load.

#### Properties of $\mu$

- It is a **system property**: it changes with the material pair, finish, contamination, environment, and loading history.
- It is **dimensionless**.
- It is not bounded by 1. Elastomers on clean, smooth surfaces can exceed 1.
- It can depend on **direction** (anisotropic textures such as grooves or directional micro-structures).
- It is **statistical**: repeated measurements on the same pair scatter, so design values should come from a lower percentile of measured data rather than a mean.

#### Typical Values

The ranges below are rough, commonly cited orders of magnitude for dry or lightly contaminated conditions. They are not design values. Measure the actual pad and part combination under realistic conditions.

| Pad / part combination | Rough static $\mu$ range |
| --- | --- |
| Steel on steel, clean and dry | about 0.4 to 0.8 |
| Steel on steel, light oil film | about 0.1 to 0.2 |
| Aluminum on steel, dry | about 0.3 to 0.6 |
| Nylon or acetal on steel | about 0.2 to 0.4 |
| PTFE on steel | about 0.04 to 0.1 |
| Polyurethane pad on metal | about 0.5 to 1.0 |
| Silicone or nitrile rubber pad on dry metal | about 0.6 to 1.0 or higher |
| Elastomer on oily or wet metal | can fall to about 0.1 to 0.4 [Inference: strongly dependent on fluid, finish, and pad texture] |

#### Factors Affecting $\mu$

| Factor | Effect on friction |
| --- | --- |
| Material pair and hardness | Sets adhesion and hysteresis levels. Softer elastomers generally give higher friction. |
| Surface roughness | Very smooth and very rough surfaces can both behave differently. The relation is not monotonic. |
| Contamination (oil, coolant, dust, release agent, fingerprints) | Can lower $\mu$ sharply. This is the most common cause of field slip. |
| Moisture and humidity | Can raise or lower $\mu$ depending on the materials and surface. |
| Normal load and contact pressure | Elastomer $\mu$ often falls as normal load rises. |
| Contact area and pad geometry | Affects pressure, torsional capacity, and deformation. |
| Temperature | Elastomer stiffness and viscoelastic behavior change with temperature, which shifts friction. |
| Sliding speed and frequency of loading | Viscoelastic materials show rate-dependent friction. |
| Dwell time | Static friction can increase with time under load because of creep and bond formation. |
| Wear and aging | Pads glaze, polish, harden, or accumulate debris, which usually lowers $\mu$. |

### Contact Mechanics Effects

#### Elastomer Pads and Load Dependence

For a rigid sphere pressing into an elastic flat, the Hertz contact area grows as $A\propto N^{2/3}$. If the friction force is the interfacial shear strength $\tau_s$ times the true contact area, then

$$F_t=\tau_s A\propto N^{2/3}\quad\Rightarrow\quad\mu=\frac{F_t}{N}\propto N^{-1/3}$$

So the effective coefficient decreases as normal load increases. This is a single-asperity adhesion model with constant shear strength, and real pads with texture, thickness, and viscoelasticity deviate from it. The practical consequence is that a single constant $\mu$ is an approximation. Measure friction at the grip forces and pad geometry actually used.

#### Contact Patch and Pressure

A pad with a larger contact area spreads the load and raises torsional capacity but changes the local pressure that influences $\mu$ and part damage. The mean contact pressure is $p=F_n/A$. Delicate or finished surfaces tolerate only limited pressure, which can cap the usable grip force and therefore the friction available.

#### Incipient Slip

Slip does not start suddenly across the whole contact patch. In a Cattaneo–Mindlin description of tangential contact, the outer annulus of the patch begins to slip first while the inner core still sticks, and the slip region grows inward as tangential load rises. Detecting this **incipient slip** (micro-motion or high-frequency vibration at the contact edge) gives a warning before gross slip. Tactile sensors exploit this to raise grip force just in time.

#### Viscoelastic Effects

Elastomer friction depends on loading rate and temperature. Creep under constant load and relaxation of contact stress can change the effective grip force and friction over seconds to minutes. Behavior varies by compound, so use manufacturer data and tests for long-hold applications.

### Friction Grip Force Models

#### Basic Two-Jaw Model

Two opposed jaws each apply a normal force $F_g$. The grip axis is horizontal, and the load acts perpendicular to the grip axis (for example, vertical load). Friction at both contacts must carry the load:

$$n\mu F_g\ge S\,F_t,\qquad F_g=\frac{S\,F_t}{n\mu}$$

Here $n$ is the number of friction contacts (2 for a two-jaw grip), $F_t$ is the load component perpendicular to the grip axis, and $S$ is the safety factor. For a vertical load with upward acceleration $a$:

$$F_t=m(g+a),\qquad F_g=\frac{S\,m(g+a)}{2\mu}$$

Combine acceleration components vectorially. For a gripper-frame acceleration $\vec a$, the force the jaws must exert on the part is $\vec F=m(\vec a-\vec g)$. Subtract its component along the grip axis (carried by the normal forces and the jaw mechanism, not by friction) to obtain $F_t$.

#### Orientation Cases

| Configuration | What friction must carry | Governing relation |
| --- | --- | --- |
| Horizontal grip axis, vertical load | Weight plus vertical inertial load | $F_g=\dfrac{S\,m(g+a)}{2\mu}$ |
| Vertical grip axis, part gripped from above and below, load along the grip axis | Load is carried by normal contact, not friction | Friction mainly resists lateral and torsional loads |
| Part on a ledge or in a pocket | Lateral and inertial loads only (form-fit carries gravity) | Same relation with $F_t=S\,m\,a_{lat}$ |
| V-groove, axial load | Load along the groove axis | $\mu_{eff}=\mu/\cos\beta$ (below) |
| Load offset from the grip axis | Torque about the grip axis | Torsional friction limit (below) |

#### V-Groove Effective Friction

For a cylindrical part pressed into a V-groove by a force $F_g$ along the groove's bisector, with each face normal inclined by angle $\beta$ to that bisector, equilibrium gives $2N\cos\beta=F_g$, so each face carries $N=F_g/(2\cos\beta)$. For a load along the groove axis, friction on both faces gives

$$F_{axial,max}=2\mu N=\frac{\mu}{\cos\beta}F_g\quad\Rightarrow\quad\mu_{eff}=\frac{\mu}{\cos\beta}$$

For $\mu=0.4$ and $\beta=45^\circ$, $\mu_{eff}\approx 0.566$. The wedging action multiplies friction for loads along the groove, which is why V-jaws are common for round stock.

#### General Multi-Contact Condition

For $k$ contacts with normal forces $N_i$ and tangential forces $f_{t,i}$, slip is avoided if every contact satisfies

$$\lVert f_{t,i}\rVert\le\mu_iN_i$$

Load sharing between contacts depends on geometry, compliance, and moments. In redundant grasps the distribution is statically indeterminate, so equal sharing is an assumption that must be justified.

#### Safety Factor

Practitioners commonly use factors from about 1.5 to 3 or higher for friction grips, with larger values for high acceleration, shock, uncertain or contaminated friction, and hazardous parts [Inference: the appropriate value is application specific, so follow gripper manufacturer sizing guidance and validate empirically]. The safety factor is a margin on friction utilization: with $S=2$ the nominal utilization is $50\%$ of $\mu_sN$.

#### Reading Datasheet Grip Forces

- Check whether the quoted force is **per jaw** or **total** across the fingers.
- Check the reference finger length and offset. Effective force drops with longer fingers and larger offsets because of mechanism moment limits.
- Include the mass of the fingers in the dynamic load.
- Confirm the pressure and voltage assumptions for pneumatic and electric grippers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Friction Grip Free-Body Diagram (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Friction Grip Free-Body Diagram (svg_diagram)</text>
<rect x="250" y="110" width="140" height="140" fill="#dbe7f5" stroke="#2c3e50" stroke-width="2" />
<rect x="190" y="100" width="60" height="160" fill="#95a5a6" stroke="#2c3e50" stroke-width="2" />
<rect x="390" y="100" width="60" height="160" fill="#95a5a6" stroke="#2c3e50" stroke-width="2" />
<text x="220" y="92" text-anchor="middle" font-size="12" fill="#222222">Jaw A</text>
<text x="420" y="92" text-anchor="middle" font-size="12" fill="#222222">Jaw B</text>
<text x="320" y="130" text-anchor="middle" font-size="12" fill="#222222">Part (mass m)</text>
<line x1="100" y1="180" x2="186" y2="180" stroke="#c0392b" stroke-width="3" marker-end="url(#frN)" />
<line x1="540" y1="180" x2="454" y2="180" stroke="#c0392b" stroke-width="3" marker-end="url(#frN)" />
<text x="143" y="170" text-anchor="middle" fill="#c0392b">F_g</text>
<text x="497" y="170" text-anchor="middle" fill="#c0392b">F_g</text>
<line x1="268" y1="235" x2="268" y2="152" stroke="#1e8449" stroke-width="3" marker-end="url(#frF)" />
<line x1="372" y1="235" x2="372" y2="152" stroke="#1e8449" stroke-width="3" marker-end="url(#frF)" />
<text x="268" y="262" text-anchor="middle" fill="#1e8449">f_t ≤ μF_g</text>
<text x="372" y="262" text-anchor="middle" fill="#1e8449">f_t ≤ μF_g</text>
<line x1="320" y1="190" x2="320" y2="310" stroke="#222222" stroke-width="3" marker-end="url(#frW)" />
<text x="332" y="296" fill="#222222">m(g + a)</text>
<text x="320" y="346" text-anchor="middle" font-size="12" fill="#222222">Red: normal (grip) force per jaw. Green: friction force acting up on the part at each pad.</text>
<text x="320" y="364" text-anchor="middle" font-size="12" fill="#222222">Black: weight plus inertial load. Slip is avoided when 2μF_g ≥ S·m(g + a).</text>
<text x="320" y="382" text-anchor="middle" font-size="12" fill="#222222">The utilization f_t / (μF_g) should stay well below 1.</text>
</svg>

### Friction Cone and Grasp Stability

#### Friction Cone

At each contact, the force transmitted must lie in the friction cone around the inward contact normal $n_c$:

$$FC=\{f_nn_c+f_t:\ \lVert f_t\rVert\le\mu f_n,\ f_n\ge0\}$$

In the plane the cone is a wedge with edge directions $n_c\pm\mu t$ ($t$ the unit tangent). In 3D the cone is circular and is often approximated by an inscribed pyramid with $m$ faces. An inscribed pyramid underestimates the true cone and is therefore conservative for slip checks.

#### Link to Force Closure

A grasp resists arbitrary external wrenches (has **force closure**) if contact forces within the friction cones can balance any wrench. Friction expands the set of balanceable wrenches, which is why frictional grasps need fewer contacts than frictionless ones. A frictional point contact in the plane or in space transmits forces within a cone, whereas a frictionless contact transmits one direction only.

#### Minimum Friction Coefficient for Two Contacts

Two frictional point contacts in the plane yield force closure if the line joining them lies inside both friction cones. With $\theta_1$ and $\theta_2$ the angles between that line and the two inward normals,

$$\mu_{min}=\tan\big(\max(\theta_1,\theta_2)\big)$$

**Example**

A part is gripped across parallel faces $40\ \text{mm}$ apart, but the two contacts are laterally offset by $15\ \text{mm}$ because of positioning error. The contact line is tilted by $\theta=\arctan(15/40)\approx20.6^\circ$, so $\mu_{min}=0.375$.

- With $\mu=0.3$ (cone half-angle about $16.7^\circ$), the contact line falls outside the cones and the grasp cannot resist all disturbances.
- With $\mu=0.5$ (cone half-angle about $26.6^\circ$), the grasp has force closure.

**Conclusion of the example**: lateral misalignment consumes friction margin. High-friction pads and centering geometry make the grasp tolerant of positioning error.

### Torsional Friction and Soft Contacts

#### Why Torsional Friction Matters

A point contact with friction cannot resist a moment about its normal. A real pad has a finite contact patch, and friction distributed over the patch resists rotation about the grip axis. This **torsional friction** is critical when the center of mass is offset from the grip axis or when a process applies a twisting load.

#### Torsional Capacity

For a circular contact patch of radius $a$ and normal force $N$, the maximum torsional moment is

$$M_{max}=\kappa\,\mu\,N\,a$$

with $\kappa=2/3$ for uniform pressure and $\kappa=3\pi/16\approx0.589$ for a Hertzian pressure distribution. Real pads with non-uniform pressure and elastomer deformation differ, so treat these as estimates to validate.

#### Combined Tangential and Torsional Limit

Tangential force and torsional moment share the same friction budget. A common smooth approximation is an elliptical limit surface:

$$\left(\frac{f_t}{\mu N}\right)^2+\left(\frac{M}{\kappa\mu Na}\right)^2\le1$$

Applying a safety factor $S$ to the loads and sharing them equally over $n$ contacts gives a closed-form required normal force per contact:

$$N_{req}=\frac{S}{n\mu}\sqrt{F_t^{2}+\left(\frac{M}{\kappa a}\right)^{2}}$$

where $F_t$ is the total tangential load and $M$ the total moment about the grip axis. The elliptical limit surface is an approximation, and the real combined limit depends on pad geometry and pressure distribution.

#### Design Implications

- Grip close to the center of mass to reduce the moment arm $d$ in $M=F_td$.
- Increase pad radius $a$. Torsional capacity rises with contact patch size.
- Use soft or compliant pads, which both enlarge the patch and raise $\mu$.
- Add a third contact or a form-fit feature if the moment is large.

### Friction in Attractive Grippers

Vacuum, magnetic, and electroadhesive grippers create the normal force without finger squeeze. Friction then governs resistance to **shear** (sliding) loads.

| Gripper | Normal-force source | Shear capacity |
| --- | --- | --- |
| Vacuum cup | $F_{vac}=\Delta p\,A$ (pressure difference times sealed area) | $F_H\approx\mu F_{vac}$, plus any lip or form-fit effects |
| Magnetic | Magnetic pull force | $F_H\approx\mu F_{pull}$ on the part surface |
| Electroadhesion | Electrostatic attraction | Friction-like shear dependent on surface and voltage |

**Example**

A suction cup of diameter $40\ \text{mm}$ at a vacuum level of $60\ \text{kPa}$ has a theoretical holding force of

$$F_{vac}=\Delta p\,A=60\,000\times\pi(0.02)^2\approx75.4\ \text{N}$$

With $\mu=0.5$ between the cup and part, the theoretical horizontal friction capacity is about $37.7\ \text{N}$ before applying a safety factor. Real cups have lower effective area, leakage, and lip deformation, so use manufacturer data and apply large margins for dynamic horizontal motion [Inference: manufacturers commonly recommend larger safety factors for horizontal and dynamic loads than for static lifting].

Because the normal force in these grippers is tied to the part surface condition (porosity, roughness, ferromagnetic content), both $F_n$ and $\mu$ depend on the part rather than only on the gripper.

### Friction Inside the Gripper Mechanism

Friction is not only at the finger–part interface.

#### Efficiency of Guides and Linkages

Sliding guides, pivots, and gears lose force to friction. The delivered finger force is $F_{finger}=\eta F_{nominal}$ with efficiency $\eta<1$ that changes with load, lubrication, and wear. Datasheet grip forces usually already include efficiency at nominal conditions, but not necessarily at long finger lengths or high offsets.

#### Self-Locking Wedges and Screws

A wedge or lead screw is **self-locking** (it holds the position without drive power) when the wedge angle or lead angle $\lambda$ is no greater than the friction angle:

$$\tan\lambda\le\mu\quad\Leftrightarrow\quad\lambda\le\varphi$$

Self-locking gives fail-safe holding on power loss in some electric grippers. The condition depends on friction, so vibration, lubrication, or wear can unlock it. Behavior varies by design, so check manufacturer documentation.

#### Tendon Friction (Capstan Effect)

In tendon-driven fingers, a tendon wrapped over a guide or routed through a sheath loses tension to friction. For a total wrap angle $\phi$ (radians) and tendon–guide friction $\mu_t$, the output tension is approximately

$$T_{out}\approx T_{in}\,e^{-\mu_t\phi}$$

For $\mu_t=0.1$, a $180^\circ$ bend transmits about $73\%$ of the tension and a $360^\circ$ bend about $53\%$. Friction in routing also causes hysteresis between opening and closing, which reduces force control accuracy.

### Enhancing and Reducing Friction

#### Increasing Friction

| Approach | Mechanism | Trade-offs |
| --- | --- | --- |
| Elastomer pads (polyurethane, silicone, nitrile) | High adhesion and hysteresis, compliance | Wear, dust pickup, outgassing or contamination concerns in clean environments |
| Textured pads | Increased real contact, drainage of fluid | Anisotropy, marking on delicate surfaces |
| Serrated or knurled metal jaws | Mechanical interlock | Marks or damages parts, not suitable for finished surfaces |
| Diamond-coated or abrasive-coated jaws | Micro-interlock | Aggressive on surfaces, used for hard materials |
| Micro-structured dry adhesives (gecko-inspired) | Van der Waals adhesion with directional shear | Sensitive to dust, often limited lifetime and force |
| Cleaning (solvent wipe, air blast) | Removes contaminant films | Adds process steps |
| Increasing grip force | Raises $F_t$ capacity linearly (to a point) | Risk of crushing, and elastomer $\mu$ may fall with load |

#### Reducing Friction

Low-friction contact is useful for sliding-in-hand adjustment, part alignment during closure, and clean release. Materials such as PTFE-coated or polished metal fingers lower $\mu$, but reduce grip security, so only use them where form-fit or other geometry holds the part.

#### Release Considerations

Parts can stick to pads because of adhesion on small, light parts, stiction at low speed, or residual vacuum. Strategies include a fast final opening, low-adhesion surface finishes, and blow-off pulses.

### Measuring Friction for Grip Design

#### Methods

| Method | Procedure | Result |
| --- | --- | --- |
| Inclined plane | Place a pad sample on the part surface and raise the angle until sliding begins | $\mu_s=\tan\theta_{slip}$ |
| Sled or tribometer pull test | Pull a loaded pad sample across the surface with a force gauge | $\mu=F_t/N$, static and kinetic |
| In-gripper slip test | Grip the actual part, then reduce the grip force slowly until the part slips while recording the load | $\mu=\dfrac{F_t}{n\,F_{slip}}$ |
| Force sensing at fingers | Record $f_t$ and $f_n$ at slip onset using fingertip force sensors | Continuous online estimate of $\hat\mu$ |

The in-gripper test is the most representative because it uses real pads, real parts, real pressure, real alignment, and real contamination.

#### Standards

Relevant references include ASTM D1894 (static and kinetic friction of plastic film and sheeting), ASTM G115 (guide for measuring and reporting friction coefficients), and ISO 8295 (plastics film and sheeting friction). These standards are most directly applicable to flat sheet or film samples, and gripping pads and parts often need custom tests. Confirm current editions and applicability.

#### Test Protocol Guidelines

1. Use the actual pad material, part material, finish, and contamination state.
2. Test at the contact pressure and temperature of the application.
3. Repeat enough trials to compute a lower percentile, not only a mean.
4. Test after wear-in and after aging of pads.
5. Include the worst plausible contamination (coolant, oil, dust).
6. Record whether the pad was cleaned between trials.

### Sensing and Control of Friction Limits

#### Slip Detection

| Sensor | Detects | Notes |
| --- | --- | --- |
| Fingertip force sensor (normal and shear) | Ratio $f_t/f_n$ approaching $\mu$ | Direct measure of friction utilization |
| Tactile array | Micro-slip patterns, vibration at contact edge | Early warning of incipient slip |
| Vibration or acoustic sensing | High-frequency slip signature | Simple but sensitive to noise |
| Wrist force/torque sensor | Sudden load change after a drop | Late detection, useful as a backup |
| Jaw position or vision | Part displacement or drop | Verification rather than prevention |

#### Grip Force Control Law

A margin-based controller sets the commanded normal force from the measured or estimated tangential load $f_t$ and a friction estimate $\hat\mu$:

$$F_{cmd}=\frac{\lvert f_t\rvert}{\hat\mu}(1+\delta)$$

where $\delta$ is the relative safety margin. The estimate $\hat\mu$ can come from a slip-onset event, from a table value discounted for uncertainty, or from online adaptation. With tactile slip detection, the controller raises force when incipient slip is detected, which reduces the force needed for delicate parts.

```mermaid
flowchart TD
    A["Measure normal force fn and tangential force ft at contact"] --> B["Estimate friction utilization r = ft / fn"]
    B --> C{"Incipient slip detected or r above threshold?"}
    C -->|"No"| D["Hold grip force"]
    C -->|"Yes"| E["Increase grip force by a bounded step"]
    E --> F{"Force limit or damage limit reached?"}
    F -->|"No"| B
    F -->|"Yes"| G["Reduce acceleration or trigger regrasp or stop"]
    D --> B
```

### Design Workflow for a Friction Grip

```mermaid
flowchart TD
    A["Define part mass, geometry, surface, and motion profile"] --> B["Select pad material and texture"]
    B --> C["Measure or look up design mu with lower-percentile margin"]
    C --> D["Compute tangential load Ft including worst-case acceleration"]
    D --> E["Compute torsional load M from center-of-mass offset"]
    E --> F["Compute required grip force with combined tangential and torsional limit"]
    F --> G{"Within pad pressure, part strength, and gripper rating?"}
    G -->|"No"| H["Change pad, add form-fit, move contact, reduce acceleration, add third contact"]
    H --> C
    G -->|"Yes"| I["Apply safety factor and select fail-safe behavior"]
    I --> J["Validate with in-gripper slip tests under worst-case contamination"]
```

### Computational Example

This Python example sizes a friction grip for combined acceleration, checks torsion, computes the effective friction of a V-groove, and estimates the probability of slip when $\mu$ is uncertain. It uses NumPy and the standard library.

**Example**

```python
import math
import numpy as np

G = 9.81


def unit(v):
    v = np.asarray(v, dtype=float)
    return v / np.linalg.norm(v)


def load_on_part(m, accel, grip_axis=(1, 0, 0)):
    """Force the jaws must apply to the part (gripper frame, z up) and its
    component perpendicular to the grip axis (carried by friction)."""
    g_vec = np.array([0.0, 0.0, -G])
    F = m * (np.asarray(accel, dtype=float) - g_vec)
    ax = unit(grip_axis)
    F_t = F - np.dot(F, ax) * ax
    return F, float(np.linalg.norm(F_t))


def grip_force_translational(m, accel, mu, S=2.0, n=2, grip_axis=(1, 0, 0)):
    """Normal force per contact so that n contacts of friction mu carry the load."""
    _, F_t = load_on_part(m, accel, grip_axis)
    return S * F_t / (n * mu), F_t


def grip_force_combined(F_t, M, mu, a_pad, S=2.0, n=2, kappa=2.0 / 3.0):
    """Per-contact normal force with an elliptical tangential/torsional limit:
    (f_t/(mu N))^2 + (M_c/(kappa mu N a))^2 <= 1/S^2."""
    return S / (n * mu) * math.sqrt(F_t**2 + (M / (kappa * a_pad))**2)


def v_groove_axial_mu(mu, beta_deg):
    """Effective friction for axial load in a V-groove; beta = angle between each
    face normal and the closing (bisector) axis."""
    return mu / math.cos(math.radians(beta_deg))


def slip_probability(S, mu_med=0.4, sigma_ln=0.25, n_samples=400_000, seed=0):
    """P(mu_actual < mu_med/S) for lognormal mu; the grip is sized for mu_med with factor S."""
    rng = np.random.default_rng(seed)
    mu = mu_med * np.exp(sigma_ln * rng.standard_normal(n_samples))
    mc = float(np.mean(mu < mu_med / S))
    z = math.log(1.0 / S) / sigma_ln
    exact = 0.5 * (1.0 + math.erf(z / math.sqrt(2.0)))
    return mc, exact


if __name__ == "__main__":
    m, mu, S = 1.5, 0.4, 2.0

    Fg, Ft = grip_force_translational(m, (0, 0, 8.0), mu, S)
    print(f"Vertical lift a_z=8      : F_t = {Ft:6.2f} N | F_grip/jaw = {Fg:6.2f} N")

    Fg2, Ft2 = grip_force_translational(m, (0, 5.0, 8.0), mu, S)
    print(f"Combined a_y=5, a_z=8    : F_t = {Ft2:6.2f} N | F_grip/jaw = {Fg2:6.2f} N")

    print(f"Capacity if mu falls to 0.25 : effective S = {2 * 0.25 * Fg / Ft:4.2f}")

    d = 0.025
    M = Ft * d
    for a_pad in (0.006, 0.015):
        N = grip_force_combined(Ft, M, mu, a_pad, S)
        print(f"Offset {d*1000:.0f} mm, pad radius {a_pad*1000:4.1f} mm : M = {M:.3f} N*m | "
              f"F_grip/jaw = {N:6.1f} N")

    print(f"V-groove mu_eff (mu=0.4, beta=45 deg): {v_groove_axial_mu(0.4, 45):.3f}")

    print("Safety factor vs. slip probability (lognormal mu, median 0.4, sigma_ln 0.25):")
    for s in (1.0, 1.5, 2.0, 3.0):
        mc, ex = slip_probability(s)
        print(f"  S = {s:3.1f} | Monte Carlo: {mc:.5f} | analytic: {ex:.6f}")
```

**Output**



```
Vertical lift a_z=8      : F_t =  26.72 N | F_grip/jaw =  66.79 N
Combined a_y=5, a_z=8    : F_t =  27.75 N | F_grip/jaw =  69.37 N
Capacity if mu falls to 0.25 : effective S = 1.25
Offset 25 mm, pad radius  6.0 mm : M = 0.668 N*m | F_grip/jaw =  422.7 N
Offset 25 mm, pad radius 15.0 mm : M = 0.668 N*m | F_grip/jaw =  179.8 N
V-groove mu_eff (mu=0.4, beta=45 deg): 0.566
Safety factor vs. slip probability (lognormal mu, median 0.4, sigma_ln 0.25):
  S = 1.0 | Monte Carlo: 0.50012 | analytic: 0.500000
  S = 1.5 | Monte Carlo: 0.05266 | analytic: 0.052417
  S = 2.0 | Monte Carlo: 0.00289 | analytic: 0.002781
  S = 3.0 | Monte Carlo: 0.00001 | analytic: 0.000006
```

**Key Points of the Example**

- A $1.5\ \text{kg}$ part with $\mu=0.4$, $S=2$, and $8\ \text{m/s}^2$ upward acceleration needs about $66.8\ \text{N}$ per jaw, since $F_g=2\times26.72/(2\times0.4)$. Adding $5\ \text{m/s}^2$ of lateral acceleration raises the load only modestly because accelerations combine as a vector sum.
- If the real $\mu$ is $0.25$ instead of $0.4$, the effective safety factor falls from $2.0$ to $1.25$ (since $2\times0.25\times66.79/26.72\approx1.25$). Friction uncertainty erodes margin directly.
- A $25\ \text{mm}$ center-of-mass offset creates a moment of $0.668\ \text{N·m}$. With a small $6\ \text{mm}$ pad radius the combined tangential and torsional requirement is about $423\ \text{N}$ per jaw, which is likely impractical. Enlarging the pad radius to $15\ \text{mm}$ (or moving the grip nearer the center of mass) lowers it to about $180\ \text{N}$.
- The V-groove increases effective friction for axial loads by a factor of $1/\cos\beta$, which is about $1.41$ at $\beta=45^\circ$.
- With a lognormal spread in $\mu$ (median $0.4$, log-standard-deviation $0.25$), slip probability falls from $50\%$ at $S=1$ to about $5\%$ at $S=1.5$ and about $0.3\%$ at $S=2$. The lognormal spread is an assumed distribution, so replace it with measured data. Exact Monte Carlo values vary with the random seed and library version.

### Failure Modes Related to Friction

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Translational slip | Low $\mu$, insufficient grip force, contamination | Raise grip force, change pad material, clean surfaces, add form-fit |
| Torsional rotation | Load offset, small contact patch | Move grip near the center of mass, enlarge pad, add a third contact |
| Slip during acceleration or stop | Peak inertial load exceeds friction capacity | Limit acceleration, increase $S$, use deceleration profiles |
| Friction decline with wear | Pad glazing, polishing, debris | Scheduled pad inspection and replacement |
| Stick–slip chatter | Falling friction with speed during slow sliding | Change materials, increase damping, avoid slow sliding contacts |
| Pad contamination | Oil, coolant, dust | Cleaning, protective covers, textured or draining pads |
| Part damage | Excessive force chosen to compensate for low $\mu$ | Improve friction instead of force, use compliant pads, use form-fit |
| Adhesion at release | Small parts stick to pads | Release dynamics, blow-off, low-adhesion pad surfaces |
| Friction estimate error | Table value used without validation | Measure $\mu$ in-gripper and use lower-percentile values |
| Lost mechanism force | Friction losses in guides or tendons | Use datasheet force at the actual finger length and offset, check lubrication |

### Practical Checklist

1. Identify the pad and part materials, surface finish, and likely contaminants.
2. Choose a design $\mu$ from measurement, using a lower percentile and the actual contact pressure.
3. Compute the tangential load $F_t$ from weight, worst-case acceleration, and process forces.
4. Compute the moment about the grip axis and check torsional capacity with the combined limit.
5. Calculate the required grip force and apply a safety factor.
6. Check that grip force stays within pad pressure limits, part strength, and the gripper's rating at the actual finger length and offset.
7. Decide whether form-fit geometry or additional contacts should take part of the load.
8. Verify the antipodal margin: confirm $\mu$ exceeds $\mu_{min}$ for expected misalignment.
9. Add sensing (jaw position, force, or tactile) if the part is fragile, friction is uncertain, or the cost of dropping is high.
10. Validate with in-gripper slip tests under worst-case contamination, temperature, and wear.
11. Define fail-safe behavior for power or air loss, and verify any reliance on self-locking.
12. Schedule pad inspection and replacement.

**Conclusion**

Friction turns grip force into load-carrying capacity. The Coulomb relation $\lVert f_t\rVert\le\mu f_n$ gives simple sizing formulas, such as $F_g=S\,m(g+a)/(n\mu)$, and a geometric picture (the friction cone) that connects to antipodal conditions and force closure. The coefficient $\mu$, however, is a conditional, uncertain quantity that depends on materials, surface state, load, and aging, and elastomer pads depart from the simple Coulomb model. Reliable gripping therefore combines measured design values of $\mu$, safety factors, checks of torsional capacity, attention to contamination and wear, mechanism-level friction effects, and sensing where the consequences of slip are high. Rigid-body, constant-$\mu$ models are a starting point, and physical validation closes the gap.

**Related Topics**

- Contact mechanics: Hertzian contact, adhesion models, and elastomer viscoelasticity
- Limit surface models for combined force and torsion
- Form closure, force closure, and minimum friction for grasp planning
- Gripper pad materials, textures, and wear behavior
- Tactile sensing and incipient slip detection
- Grip force control and slip-avoidance algorithms
- Vacuum gripper design and suction cup selection
- Magnetic and electroadhesive gripping
- Gecko-inspired and dry-adhesive end-effectors
- Tendon routing, sheath friction, and transmission efficiency