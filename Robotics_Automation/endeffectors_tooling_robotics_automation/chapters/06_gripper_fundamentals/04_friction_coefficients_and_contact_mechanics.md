## Friction Coefficients and Contact Mechanics


### Overview

A **gripper** holds a workpiece through contacts between fingers, pads, cups, or jaws and the part surface. Every friction-based grasp is only as reliable as the **friction coefficient** assumed at those contacts, and every contact is limited by **contact mechanics**: how surfaces deform, how much real area touches, how pressure distributes, and how much force the part and the pad can tolerate.

Two questions link the two topics:

- **How much tangential force can a contact transmit before it slips?** This is governed by friction, normal force, and the real contact area.
- **How much normal force can the contact carry before something is damaged or deforms unacceptably?** This is governed by contact pressure, material stiffness, and geometry.

The friction coefficient is not a fixed material constant. It is a property of a **tribological system**: the two materials, their surface finish, any interfacial film (oil, dust, moisture), load, sliding speed, temperature, and wear state. Handbook values are therefore starting points. The values in this reference are representative planning figures. Confirm them by measurement on the actual pad and part pair, under the actual surface condition.

**Key Points**

- Friction coefficients are system properties and vary widely with contamination, speed, temperature, and wear; measure them on the real material pair.
- Static friction sets the no-slip limit; kinetic friction governs behavior once slip starts, and is usually lower.
- Elastomer pads do not follow the simple constant-$\mu$ model; friction depends on load, contact area, and speed.
- Contact mechanics (Hertz theory and its extensions) links force, pad geometry, and stiffness to contact area and pressure, which in turn sets both friction capacity and part damage limits.
- A friction-based design should use a conservative lower-bound $\mu$ and be verified by test.

### Coulomb Friction Model

The classical model, often called Amontons–Coulomb friction, has three statements:

1. The friction force is proportional to the normal force.
2. It is independent of the apparent contact area.
3. It is independent of sliding speed (for kinetic friction).

**Static (no-slip) condition** at a point contact with normal force $f_n \ge 0$ and tangential force $f_t$:

$$\|f_t\| \le \mu_s\, f_n$$

**Kinetic friction** once sliding begins:

$$\|f_t\| = \mu_k\, f_n, \qquad \mu_k \le \mu_s$$

**Friction angle and cone**: the resultant contact force must lie inside a cone about the surface normal with half-angle:

$$\alpha = \arctan(\mu_s)$$

A contact whose applied force direction exceeds this angle will slip.

**Tilt-plane (inclined plane) measurement**: a part resting on a pad-covered incline begins to slide at the angle $\theta_{slip}$, giving:

$$\mu_s = \tan\theta_{slip}$$

**Example**

A steel block on a urethane pad starts to slide when the incline reaches $\theta_{slip} = 32^\circ$ (hypothetical):

$$\mu_s = \tan 32^\circ \approx 0.62$$

After sliding begins, the block continues at constant speed at $24^\circ$:

$$\mu_k = \tan 24^\circ \approx 0.45$$

**Output**

| Quantity | Angle | Coefficient |
| --- | --- | --- |
| Static (onset of slip) | 32° | approx. 0.62 |
| Kinetic (steady sliding) | 24° | approx. 0.45 |

The drop from static to kinetic friction matters for grippers: once a part begins to slip, it can accelerate out of the grasp because the available friction has fallen.

### Physical Origins of Friction

Friction arises from several mechanisms whose importance depends on the material pair.

| Mechanism | Description | Dominant for |
| --- | --- | --- |
| Adhesion | Molecular bonds form at real contact spots and must be sheared | Clean metals, smooth polymers, elastomers on smooth surfaces |
| Deformation (plowing) | Hard asperities plow grooves in a softer surface | Hard serrations on soft parts, abrasive contact |
| Hysteresis (viscoelastic) | Energy is lost as the elastomer deforms around asperities and recovers | Rubber, urethane, and silicone on rough surfaces |
| Interlocking | Geometric engagement of asperities or textures | Textured pads, serrated jaws |
| Third-body effects | Films, particles, or debris carry or reduce load | Oil, coolant, dust, wear debris |

**Real contact area**: surfaces touch only at asperity peaks. The real area $A_r$ is much smaller than the apparent area $A_a$. In the adhesion picture, the friction force is the shear strength $\tau_s$ of the junctions times the real area:

$$F_f = \tau_s\, A_r$$

For plastic asperity contact, the real area is proportional to load, $A_r \approx F_n / H$, where $H$ is the hardness of the softer material, which yields $\mu \approx \tau_s / H$. This explains why Coulomb friction is proportional to load for many rigid materials. [Inference] For elastomers, the real area grows less than linearly with load, so friction does not follow this simple picture.

### Typical Friction Coefficients

| Material pair | Condition | Approximate $\mu_s$ range |
| --- | --- | --- |
| Steel on steel | Dry, clean | 0.5 to 0.8 |
| Steel on steel | Lightly oiled | 0.1 to 0.2 |
| Steel on aluminum | Dry | 0.4 to 0.6 |
| Rubber (NBR, natural) on steel | Dry | 0.6 to 1.0 |
| Rubber on steel | Wet or oily | 0.1 to 0.4 |
| Polyurethane on steel | Dry | 0.5 to 0.9 |
| Silicone on smooth glass or metal | Dry | 0.5 to 1.0 or higher (adhesion-dominated) |
| PTFE on steel | Dry | 0.04 to 0.1 |
| Nylon or acetal on steel | Dry | 0.2 to 0.4 |
| Serrated hardened steel on steel | Dry | Effective 0.8 or higher (mechanical bite) |
| Rubber on paper or cardboard | Dry | 0.5 to 0.9 |
| Foam pad on cardboard | Dry | 0.7 to 1.2 [Inference] |

These ranges are illustrative and overlap heavily, and published values from different sources disagree because of differences in surface finish, test method, and conditions. Treat them as orders of magnitude for early screening only.

### Factors That Change the Friction Coefficient

| Factor | Effect | Practical implication |
| --- | --- | --- |
| Surface contamination (oil, coolant, release agents, fingerprints) | Often large reduction | Test with the actual film; design for the worst credible condition |
| Dust and particulates | Can raise or lower $\mu$, and cause wear | Include cleaning or protective measures |
| Moisture and humidity | Varies by material; can lower or raise adhesion | Test at expected humidity |
| Surface roughness | Non-monotonic: very smooth surfaces can show higher adhesion; moderate roughness can lower it; rough surfaces increase interlocking | Specify finish on both pad and part when critical |
| Normal load | Elastomer $\mu$ often decreases as load or pressure increases | Do not extrapolate a low-load test to high load |
| Sliding speed | $\mu_k$ often varies with speed; elastomers show a speed-dependent peak | Test at the relevant slip speeds |
| Temperature | Changes elastomer stiffness and hysteresis, and adhesion | Test at operating temperature limits |
| Contact time (dwell) | Static friction can rise with dwell time as junctions age [Inference] | Consider both fresh and aged contacts |
| Wear and glazing | Pad surfaces polish, harden, or accumulate film and lose grip | Set replacement limits and inspection intervals |
| Coatings and paint | Change the effective material pair | Test on the finished part surface |
| Pad hardness (Shore) | Softer pads conform better and often give higher friction, but deform more | Balance friction, stiffness, and durability |

**Directional and anisotropic effects**: textured, knurled, or ribbed surfaces, and fiber-structured dry adhesives, can have direction-dependent friction. Confirm the direction of the dominant load against the texture orientation.

### Elastomer Friction and the Load Dependence

For rubber-like pads the constant-$\mu$ model is often inadequate. A commonly used empirical relation expresses the friction force as a power law in normal load:

$$F_f = c\, F_n^{\,n}, \qquad \mu_{eff} = \frac{F_f}{F_n} = c\, F_n^{\,n-1}$$

with $c$ a constant and an exponent $n$ typically between about 0.7 and 1.0 for elastomers ($n = 1$ recovers Coulomb friction). When $n < 1$, the effective coefficient falls as normal force rises. [Inference] The exponent depends on the material and the geometry (a curved pad has a growing contact area with load), so it must be fitted from measurements on the actual pad.

**Example**

A hemispherical rubber fingertip is tested at two loads: $F_n = 5\ \text{N}$ gives a slip force of $F_f = 4.0\ \text{N}$, and $F_n = 20\ \text{N}$ gives $F_f = 12.2\ \text{N}$ (hypothetical). Fit the exponent from the two points:

$$n = \frac{\ln(F_{f,2}/F_{f,1})}{\ln(F_{n,2}/F_{n,1})} = \frac{\ln(12.2/4.0)}{\ln(20/5)} = \frac{1.115}{1.386} \approx 0.80$$

Effective coefficients:

$$\mu_{eff}(5\ \text{N}) = \frac{4.0}{5} = 0.80, \qquad \mu_{eff}(20\ \text{N}) = \frac{12.2}{20} = 0.61$$

**Output**

| Normal force | Slip force | Effective $\mu$ |
| --- | --- | --- |
| 5 N | 4.0 N | 0.80 |
| 20 N | 12.2 N | 0.61 |
| Fitted exponent $n$ |  | approx. 0.80 |

A grasp designed with the low-load $\mu = 0.80$ but operating at 20 N would over-predict capacity by roughly 30 percent. Use the coefficient measured at the operating force.

### Contact Mechanics Fundamentals

**Hertzian contact** describes the elastic contact of smooth, curved bodies without adhesion. Two bodies with radii of curvature and elastic properties combine into an **effective radius** $R^*$ and **effective modulus** $E^*$:

$$\frac{1}{R^*} = \frac{1}{R_1} + \frac{1}{R_2}, \qquad \frac{1}{E^*} = \frac{1-\nu_1^2}{E_1} + \frac{1-\nu_2^2}{E_2}$$

where $E_i$ and $\nu_i$ are Young's modulus and Poisson's ratio of each body. A flat surface has infinite radius, so a sphere on a flat gives $R^* = R$.

**Sphere on flat (point contact)**: for normal force $F_n$, the circular contact radius $a$, the maximum contact pressure $p_0$, the mean pressure $p_m$, and the approach (indentation) $\delta$ are:

$$a = \left(\frac{3 F_n R^*}{4 E^*}\right)^{1/3}$$



$$p_0 = \frac{3 F_n}{2\pi a^2}, \qquad p_m = \frac{F_n}{\pi a^2} = \frac{2}{3}p_0$$



$$\delta = \frac{a^2}{R^*}$$

**Key scaling**: the contact area grows as $A = \pi a^2 \propto F_n^{2/3}$. This is exactly the sublinear growth behind the elastomer load dependence above: if friction is proportional to real area, then $F_f \propto F_n^{2/3}$, giving $n = 2/3$ for a perfectly smooth Hertzian contact. Measured exponents fall between $2/3$ and $1$ depending on roughness and geometry.

**Example**

A hemispherical urethane fingertip of radius $R = 10\ \text{mm}$ presses on a rigid steel part with $F_n = 20\ \text{N}$. Urethane has $E_1 = 20\ \text{MPa}$, $\nu_1 = 0.45$ (hypothetical); steel is treated as rigid (its compliance term is negligible).

$$E^* \approx \frac{E_1}{1-\nu_1^2} = \frac{20\times10^{6}}{1 - 0.2025} = 2.51\times10^{7}\ \text{Pa}$$



$$a = \left(\frac{3 \times 20 \times 0.010}{4 \times 2.51\times10^{7}}\right)^{1/3} = \left(\frac{0.6}{1.004\times10^{8}}\right)^{1/3} = (5.98\times10^{-9})^{1/3} \approx 1.82\times10^{-3}\ \text{m}$$

Contact area and pressures:

$$A = \pi a^2 = \pi (1.82\times10^{-3})^2 \approx 1.04\times10^{-5}\ \text{m}^2 = 10.4\ \text{mm}^2$$



$$p_0 = \frac{3 \times 20}{2\pi (1.82\times10^{-3})^2} = \frac{60}{2.08\times10^{-5}} \approx 2.88\times10^{6}\ \text{Pa} \approx 2.9\ \text{MPa}$$

Indentation:

$$\delta = \frac{a^2}{R^*} = \frac{(1.82\times10^{-3})^2}{0.010} = 3.3\times10^{-4}\ \text{m} = 0.33\ \text{mm}$$

**Output**

| Quantity | Value |
| --- | --- |
| Contact radius $a$ | approx. 1.8 mm |
| Contact area | approx. 10.4 mm² |
| Peak pressure $p_0$ | approx. 2.9 MPa |
| Mean pressure $p_m$ | approx. 1.9 MPa |
| Indentation $\delta$ | approx. 0.33 mm |

If the part has an allowable contact pressure of 1 MPa, this fingertip would exceed it. A flatter or larger pad, or a softer material, would lower the pressure.

**Line and flat contacts**

- **Cylinder on flat (line contact)**: the contact width scales as $b \propto \sqrt{F'/E^*R^*}$ where $F'$ is force per unit length, and the peak pressure is $p_0 = \sqrt{F' E^* / (\pi R^*)}$. Contact width grows as the square root of load per length.
- **Flat pad on flat part**: ideal contact spreads pressure uniformly, $p = F_n/A$, but in practice misalignment and edge effects concentrate pressure at edges or corners, so allow for edge pressure well above the average.
- **Compliant thin layer on a rigid backing**: when a soft layer is thin relative to the contact size, it behaves stiffer than the bulk material, and the contact pressure becomes more peaked. [Inference] Use the layer thickness ratio and manufacturer data, or test with pressure film, because simple Hertz theory is inaccurate here.

**Limits of Hertz theory**: it assumes small elastic strains, frictionless contact, smooth surfaces, and no adhesion. It becomes inaccurate for large deformation of soft elastomers, strongly adhesive contacts, thin layers, and rough surfaces. For adhesive elastic contact, the Johnson–Kendall–Roberts (JKR) theory adds a surface-energy term that increases contact area and creates a pull-off force:

$$F_{pull-off} = \tfrac{3}{2}\pi\, w\, R^*$$

where $w$ is the work of adhesion per unit area. [Inference] This is relevant to soft, clean, smooth pads (silicone, dry adhesives) where adhesion contributes significantly to holding and release behavior.

### Soft-Finger Contact and Torsional Friction

A compliant fingertip forms a finite contact patch that can transmit not only normal and tangential forces but also a **torsional moment** about the contact normal. This matters for parts whose CoG is offset from the pinch line.

For a circular patch of radius $a$ with uniform pressure and friction coefficient $\mu$, the maximum torsional moment before rotational slip is approximately:

$$M_{z,\max} \approx \tfrac{2}{3}\,\mu\, a\, F_n$$

For a Hertzian (non-uniform, peaked) pressure distribution, the coefficient differs. The exact factor for Hertzian pressure is $3\pi/16 \approx 0.59$ rather than $2/3 \approx 0.67$:

$$M_{z,\max} \approx \tfrac{3\pi}{16}\,\mu\, a\, F_n$$

[Inference] Both are idealized, and the true capacity depends on the actual pressure distribution and on coupling between tangential and torsional slip.

**Coupling of tangential and torsional capacity (limit surface)**: the contact cannot simultaneously use its full tangential and full torsional capacity. A common approximation is an elliptical limit surface:

$$\left(\frac{f_t}{\mu F_n}\right)^2 + \left(\frac{M_z}{M_{z,\max}}\right)^2 \le 1$$

**Example**

Using the fingertip above ($a = 1.82\ \text{mm}$, $F_n = 20\ \text{N}$) with a measured effective $\mu = 0.61$, the torsional capacity with Hertzian pressure is:

$$M_{z,\max} \approx 0.589 \times 0.61 \times 1.82\times10^{-3} \times 20 = 0.0131\ \text{N·m}$$

Only about 13 N·mm of torque can be resisted per contact, which is small. A part with a gravity moment of $M = m g e = 0.2 \times 9.81 \times 0.02 = 0.039\ \text{N·m}$ about the pinch axis would rotate.

**Output**

| Quantity | Value |
| --- | --- |
| Torsional capacity per contact | approx. 0.013 N·m |
| Gravity moment (0.2 kg, offset 20 mm) | approx. 0.039 N·m |
| Result | Part pivots; grip closer to CoG or use larger pads |

The result shows why small fingertip patches resist very little torque, and why pinch grasps must be placed near the CoG or supplemented with geometric features.

### Micro-Slip and the Transition to Gross Slip

Real contacts do not switch abruptly from stuck to sliding. Under a tangential load smaller than the limit, the outer annulus of a curved contact begins to slip while the center remains stuck. This is **partial (micro) slip**, described by the Cattaneo–Mindlin analysis.

- The **stick region** shrinks as the tangential load rises toward $\mu F_n$, and gross slip occurs when it vanishes.
- Micro-slip causes small part shifts under load and is the origin of **fretting wear** under cyclic loading.
- Tactile sensors detect incipient slip from micro-slip vibrations, allowing grip force to be raised before gross slip.

For a sphere on a flat under tangential force $F_t$, the stick-region radius $c$ relates to the contact radius $a$ by:

$$\frac{c}{a} = \left(1 - \frac{F_t}{\mu F_n}\right)^{1/3}$$

so half the tangential capacity already reduces the stick region to about 79 percent of the contact radius.

**Example**

At $F_t/(\mu F_n) = 0.5$:

$$\frac{c}{a} = (1 - 0.5)^{1/3} = 0.794$$

At $F_t/(\mu F_n) = 0.9$:

$$\frac{c}{a} = (0.1)^{1/3} = 0.464$$

**Output**

| Load ratio $F_t/\mu F_n$ | Stick radius $c/a$ |
| --- | --- |
| 0.5 | approx. 0.79 |
| 0.9 | approx. 0.46 |
| 1.0 | 0 (gross slip) |

This gradual transition is the physical basis of slip-detection sensing, and it also implies that a part held at 90 percent of its friction limit is already experiencing substantial micro-slip.

### Friction Grasp Capacity with Realistic Contacts

Combining friction and contact mechanics gives a more realistic grasp calculation than a single fixed $\mu$.

**Required clamping force with a load-dependent coefficient**: with $F_f = c\,F_n^{\,n}$ at each of $n_c$ contacts, the no-slip condition against a tangential load $F_t$ with safety factor $SF$ is:

$$n_c\, c\, F_c^{\,n} \ge SF \cdot F_t \quad\Longrightarrow\quad F_c \ge \left(\frac{SF \cdot F_t}{n_c\, c}\right)^{1/n}$$

**Example**

Using the fitted fingertip ($n = 0.80$). From the test point at 5 N, $c = F_f / F_n^{\,n} = 4.0 / 5^{0.80} = 4.0 / 3.624 = 1.104$. A two-finger grasp must resist $F_t = 15\ \text{N}$ with $SF = 2$:

$$F_c \ge \left(\frac{2 \times 15}{2 \times 1.104}\right)^{1/0.80} = (13.59)^{1.25}$$



$$F_c \ge e^{1.25 \ln 13.59} = e^{1.25 \times 2.609} = e^{3.261} \approx 26.1\ \text{N per finger}$$

Compare with a constant-$\mu$ estimate using the low-load $\mu = 0.80$: $F_c \ge 2 \times 15 / (2 \times 0.80) = 18.75\ \text{N}$. The constant-$\mu$ model under-predicts the required force by about 28 percent.

**Output**

| Model | Required clamping force per finger |
| --- | --- |
| Constant $\mu = 0.80$ (low-load value) | approx. 18.8 N |
| Load-dependent friction ($n = 0.80$) | approx. 26.1 N |

### Measurement of Friction Coefficients

Direct measurement on the actual materials is the reliable route.

| Method | Procedure | Notes |
| --- | --- | --- |
| Inclined plane (tilt test) | Increase incline until the part slides; $\mu_s = \tan\theta$ | Simple, low load, sensitive to pad dwell and vibration |
| Pull test with force gauge | Pull a weighted sample at slow, steady speed and record peak (static) and steady (kinetic) force | Repeat multiple times; control speed and dwell |
| Gripper-in-the-loop slip test | Clamp the real part in the real gripper, apply increasing tangential load, record the load at slip | Captures actual geometry, pad compliance, and force |
| Pin-on-disk or tribometer | Rotating or reciprocating contact with controlled load and speed | Gives speed and wear dependence; lab equipment |
| Pressure-sensitive film | Film records contact area and pressure distribution | Verifies contact patch and peak pressure, not friction directly |
| Tactile or force/torque sensing | Measure normal and tangential force at the fingertip during slip | Enables in-situ estimation of $\mu$ |

**Procedure recommendations**

1. Test the **actual pad material and the actual part surface**, including coatings, finish, and any film present in production.
2. Test at the **operating normal force**, not a convenient low load.
3. Test in **worst-case conditions**: contaminated, worn pad, minimum and maximum temperature.
4. Take **multiple repetitions** (at least 10 to 30) and report mean and spread.
5. Distinguish **static** (peak before slip) from **kinetic** (steady sliding) values.
6. Use the **lower bound** (for example mean minus a multiple of the standard deviation, or the worst observed value) as the design $\mu$.

For $n$ tests with measured coefficients $\mu_i$:

$$\bar{\mu} = \frac{1}{n}\sum_{i=1}^{n}\mu_i, \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(\mu_i - \bar{\mu})^2}, \qquad \mu_{design} = \bar{\mu} - k\, s$$

with $k$ chosen for the required confidence (a multiplier of 3 is a common engineering choice [Inference]). If worn or contaminated states exist, apply the multiplier to the worst state or apply a separate degradation factor $\gamma_\mu$.

**Example**

Twenty slip tests give $\bar{\mu} = 0.52$ and $s = 0.06$ (hypothetical), with a contaminated-surface test averaging $0.31$. Using $k = 3$ on the clean data:

$$\mu_{design} = 0.52 - 3(0.06) = 0.34$$

The contaminated mean of 0.31 is lower still, so the design should use about 0.30 if contamination is credible in production.

**Output**

| Quantity | Value |
| --- | --- |
| Clean mean $\bar{\mu}$ | 0.52 |
| Standard deviation | 0.06 |
| Lower-bound design $\mu$ ($k = 3$) | 0.34 |
| Contaminated mean | 0.31 |
| Recommended design $\mu$ | approx. 0.30 |

### Pad and Surface Design

| Design choice | Effect on friction and contact |
| --- | --- |
| Soft elastomer pad (low Shore A) | Higher friction and conformity; more deformation, lower positioning accuracy, faster wear |
| Hard pad (high Shore A, plastic) | Lower deformation and better accuracy; lower friction |
| Serrated or knurled steel | High effective friction by mechanical bite; marks the part |
| Textured or patterned elastomer | Drains fluid and controls contact; anisotropic behavior |
| Flat pad | Distributed pressure, needs alignment |
| Curved (crowned) pad | Tolerates misalignment, concentrates pressure |
| Larger pad area | Lower pressure, higher torsional capacity |
| Thin compliant layer over rigid backing | Conformity with good stiffness; peaked pressure |
| Dry adhesive (microstructured) | High shear adhesion on smooth clean surfaces; sensitive to dirt |
| Replaceable pad inserts | Restores friction after wear |

**Pad wear**: friction changes as the pad wears, glazes, or embeds debris. Set a replacement criterion from measured $\mu$ or from cycle count, and inspect regularly.

**Hard-part damage**: serrated jaws on soft, coated, or finished parts cause marking. Choose pad material with the part's cosmetic requirements in mind.

### Contact Pressure Limits and Part Protection

The maximum permitted contact force is the smaller of the limits set by pressure and deformation.

$$p_{contact} = \frac{F_n}{A_{contact}} \le p_{allow}$$

The allowable pressure depends on the part material and finish: soft plastics, painted or anodized finishes, thin sheet, produce, glass, and coated optics all have low limits. Because Hertzian peak pressure exceeds the mean by 50 percent for a spherical contact ($p_0 = 1.5\,p_m$), compare the **peak** pressure with the allowable limit when local damage (denting, marking, cracking) is the concern.

**Edge and corner loading**: a flat pad misaligned by a small angle contacts only at an edge, raising local pressure far above the nominal value. Compliance in the pad or a floating finger reduces this.

**Combined check with friction**: friction capacity rises with $F_n$, but damage risk rises too. The workable window is:

$$\frac{SF \cdot F_t}{n_c\,\mu_{design}} \le F_c \le p_{allow}\,A_{contact}$$

If the window is empty, increase $\mu$ (better pad), increase $A_{contact}$, add geometric features, or change the grasp principle.

**Example**

A painted housing tolerates $p_{allow} = 0.4\ \text{MPa}$. A flat urethane pad of $A = 6.0\ \text{cm}^2 = 6.0\times10^{-4}\ \text{m}^2$ gives $F_{c,\max} = 0.4\times10^{6} \times 6.0\times10^{-4} = 240\ \text{N}$. The load requires a lower bound of $F_c \ge 26\ \text{N}$ with $\mu_{design} = 0.30$ scaled up: for a tangential load of $F_t = 12\ \text{N}$, $SF = 2$, $n_c = 2$, $\mu_{design} = 0.30$:

$$F_c \ge \frac{2 \times 12}{2 \times 0.30} = 40\ \text{N}$$

**Output**

| Quantity | Value |
| --- | --- |
| Lower bound (friction) | 40 N |
| Upper bound (pressure) | 240 N |
| Window ratio | 6.0 |

The wide window makes this design robust to friction degradation, provided the pad stays aligned so the assumed area holds.

### Friction in Non-Clamping Grippers

- **Vacuum cups**: shear capacity is $\mu\,\Delta P\,A_{eff}$, so the cup-lip material and the part surface (smooth, oily, textured) set the coefficient. Oil films on sheet metal drastically reduce shear capacity; use textured or foam pads, or add mechanical support.
- **Magnetic grippers**: shear resistance is $\mu F_{eff}$ across the magnet face, and oily or painted surfaces reduce $\mu$. Non-slip face materials or mechanical stops are common remedies.
- **Electroadhesive pads**: shear adhesion is influenced by the electrostatic normal force and the friction of the dielectric layer; humidity and surface roughness change it.
- **Soft and enveloping fingers**: distribute contact over large areas at low pressure, and friction combines with geometric support, so the grasp is less sensitive to $\mu$.

### Analysis and Selection Workflow

```mermaid
flowchart TD
    A[Identify pad material and part surface, finish, coatings] --> B[Identify contamination, temperature, speed, and wear conditions]
    B --> C[Screen handbook mu range]
    C --> D[Measure mu on real pair at operating normal force]
    D --> E{Load-dependent friction observed?}
    E -- Yes --> F[Fit power-law or use measured mu at operating force]
    E -- No --> G[Use constant mu]
    F --> H[Compute lower-bound design mu with degradation factor]
    G --> H
    H --> I[Compute required clamping force with safety factor]
    I --> J[Compute contact area, peak pressure, and torsional capacity]
    J --> K{Pressure and torque within limits?}
    K -- No --> L[Change pad, area, geometry, or grasp principle]
    L --> A
    K -- Yes --> M[Define wear limits and inspection interval]
    M --> N[Verify by slip and margin tests on real parts]
```

### Common Mistakes

- Using a handbook $\mu$ for a clean surface when production parts are oily, dusty, or coated.
- Treating $\mu$ as a constant when the pad is an elastomer whose friction falls with load.
- Testing friction at a convenient low load and applying it at a much higher operating force.
- Confusing static and kinetic coefficients, and designing on the static value with no margin for post-slip behavior.
- Ignoring pad wear, glazing, and contamination build-up over the service life.
- Assuming the apparent contact area is the real contact area, or ignoring edge loading from misalignment.
- Using mean pressure when peak pressure governs local damage.
- Overlooking the small torsional capacity of fingertip-sized contact patches.
- Applying a high clamping force to raise friction capacity without checking the part's pressure limit.
- Using a single friction test with no repetition or spread, and no lower-bound design value.
- Neglecting temperature and humidity effects on elastomer friction and stiffness.
- Assuming Hertz theory holds for large-deformation soft pads, thin layers, or adhesive contacts.

**Key Points**

- Friction is a property of the whole contact system, and the design coefficient should be a measured lower bound on the actual pad and part surface under worst-case conditions.
- Coulomb friction ($\|f_t\| \le \mu f_n$) is the base model; elastomer pads show load-dependent friction, often approximated by $F_f = c\,F_n^{\,n}$ with $n$ near $2/3$ to $1$.
- Hertz contact theory gives contact radius, area, and peak pressure from force, pad radius, and moduli, and explains the sublinear growth of contact area with load.
- Small contact patches resist little torque; torsional capacity scales with $\mu\,a\,F_n$, so grip close to the CoG or enlarge the patch.
- Slip begins gradually through micro-slip, which is the basis of tactile slip detection and of fretting wear.
- A valid grasp needs force between the friction-driven lower bound and the pressure-limited upper bound; verify by slip and margin tests on real parts.

### Related Topics

- Grasp force calculation and safety factors
- Grasp types: force closure, form closure, friction, enveloping, and pinching
- Pad and finger material selection (elastomers, polymers, serrated metals)
- Tactile sensing and incipient slip detection
- Tribology of elastomers and adhesion (JKR and DMT contact theories)
- Vacuum cup design and shear capacity on contaminated surfaces
- Dry adhesives and electroadhesion contact behavior
- Wear, fretting, and maintenance of gripper contact surfaces