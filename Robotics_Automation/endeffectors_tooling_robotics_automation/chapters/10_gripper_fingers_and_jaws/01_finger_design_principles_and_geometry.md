## Finger Design Principles and Geometry


### Overview

**Gripper fingers** (also called jaws, tooling fingers, or fingertips) are the parts of a robotic gripper that make contact with the workpiece. The gripper body (the actuator, whether pneumatic, hydraulic, or electric) supplies motion and force. The fingers convert that motion and force into a secure, repeatable, damage-free grasp. In most industrial installations, the actuator is a catalog item, while the fingers are custom-designed for each part, and they largely determine whether the grasp succeeds.

Finger design is the discipline of choosing contact geometry, materials, mass, compliance, and mounting so that the finger-workpiece system satisfies four requirements:

1. **Holds the part** against gravity, acceleration, and process forces (grasp stability).
2. **Locates the part** repeatably relative to the robot flange or the process (positioning accuracy).
3. **Protects the part** and the gripper from damage (contact stress, deformation, wear).
4. **Fits the cell** (reach, clearance, cycle time, changeover, cost).

**Key Points**

- Fingers are usually the lightest, cheapest, and most modifiable part of the gripping system, yet they account for a large share of grasp failures.
- Grasp mechanics couple three domains: geometry (where contact happens), force (how hard), and material (friction, stiffness, wear).
- Every finger design is a compromise between rigidity, mass, and compliance.
- Grip force and finger geometry should be specified from calculation, then verified by test with the actual part, at production speed.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Base jaw (master jaw) | The moving element of the gripper body that carries the finger; usually has a standardized mounting pattern |
| Finger (top jaw, tooling jaw) | Custom part bolted to the base jaw |
| Fingertip / contact pad | The insert or surface that actually touches the workpiece |
| Grip point | The location on the workpiece where contact occurs |
| Grip force ($F_G$) | Force normal to the workpiece surface applied by each finger (or total, depending on convention; state the convention) |
| Actuator force ($F_A$) | Force produced by the gripper drive at the base jaw |
| Finger length ($L$) | Distance from the base-jaw mounting face (or pivot) to the grip point |
| Gripping stroke | Travel of each base jaw between open and closed positions |
| Form closure | Grasp that constrains the part through geometry alone |
| Force closure | Grasp that constrains the part through friction and applied normal force |
| Payload | Mass of the workpiece plus any carried tooling |
| Safety factor ($S$) | Multiplier applied to the computed minimum grip force |
| Centering | Self-aligning action of a symmetric gripper (parallel or angular) that drives the part to the gripper centerline |

---

### Grasp Mechanics Fundamentals

#### Force Closure via Friction

In a two-finger parallel grasp, the workpiece is held by friction at the contact areas. If the grip force per finger is $F_G$, the friction coefficient is $\mu$, and the number of finger contacts is $n$, the maximum friction force available is $n \mu F_G$. To hold a mass $m$ against gravity and acceleration:

$$n \, \mu \, F_G \ge m \,(g + a) \, S$$

which gives the minimum grip force per finger:

$$F_{G,min} = \frac{m \,(g + a)\, S}{n \, \mu}$$

Here $a$ is the peak acceleration of the robot (or the peak effective acceleration when the direction of acceleration adds to gravity), and $S$ is the safety factor. Common practice uses $S$ between 1.5 and 2 for well-known conditions and higher (often 3 or more) for uncertain friction, oil or contamination, or hazardous parts [Inference: recommended values vary by manufacturer and industry practice].

**Example**: Part mass $m = 2.0\,\text{kg}$, robot peak acceleration $a = 8\,\text{m/s}^2$ acting in the direction that adds to gravity, $\mu = 0.3$ (steel finger on machined steel part), two contacts ($n = 2$), $S = 2$:

$$F_{G,min} = \frac{2.0 \times (9.81 + 8) \times 2}{2 \times 0.3} = \frac{71.24}{0.6} = 118.7\,\text{N}$$

Each finger must apply at least about 119 N of normal force. If the finger is longer than the actuator's catalog reference length, actual finger force drops (see the next section).

#### Orientation Matters: Friction vs. Form Closure

The formula above assumes the friction plane is aligned with the load. Changing the grip orientation changes the required force:

| Grip orientation | Loading on friction contacts | Consequence |
| --- | --- | --- |
| Fingers grip at the sides, load vertical (part hangs by friction) | Full weight plus inertial load resisted by friction | Requires $F_G \ge m(g+a)S / (n\mu)$ |
| Fingers grip from above/below with part resting on a ledge (form closure in the vertical direction) | Weight carried by geometry; friction only resists lateral inertia | Much lower grip force needed |
| Prismatic V-jaws around a cylinder | Wedging multiplies effective normal force | Higher effective friction, self-centering |

When the acceleration acts in more than one direction, evaluate the worst combination, and consider resultant loads (vector sum of gravity, inertial force, and process force):

$$F_{load} = \sqrt{(m g + m a_z)^2 + (m a_x)^2 + (m a_y)^2}$$

The worst-case direction for the friction plane is whichever aligns with the resultant, and torque about the grip axis must also be checked (see below).

#### Torque Loads and Moment Capacity

If the center of mass is offset from the line joining the contact centers by a distance $e$, a moment $M = m(g+a)e$ acts on the part. The contact patch resists it through the friction moment, which depends on contact area and pressure distribution. For a rectangular contact patch of half-width $w$ (along the direction perpendicular to the offset), an approximate resisting moment is:

$$M_{res} \approx n \, \mu \, F_G \, r_{eff}$$

where $r_{eff}$ is the effective moment arm of the friction distribution over the contact patch (of the order of a third to a half of the patch dimension, depending on pressure distribution) [Inference: simplified model; real behavior depends on contact compliance and pressure distribution]. The requirement is $M_{res} \ge M \, S$. Broader contact patches, multiple contacts (three-point or four-point), and form-closing features all raise moment capacity.

#### Effect of Finger Length on Grip Force

For parallel grippers with linear guides, catalog grip forces are quoted at a reference finger length $L_0$ and often a maximum permissible finger length and weight. Beyond the reference length, the moment on the guide increases and the allowed force is derated. A common first-order model is that the moment at the base jaw must not exceed its rated moment $M_{max}$:

$$F_G \cdot L \le M_{max} \quad \Rightarrow \quad F_{G,allowed} = \frac{M_{max}}{L}$$

For angular (pivoting) grippers, the finger acts as a lever about the pivot. Grip force at the fingertip is:

$$F_{G,tip} = F_{G,ref} \cdot \frac{L_{ref}}{L}$$

**Example**: An angular gripper produces $F_{G,ref} = 300\,\text{N}$ at $L_{ref} = 30\,\text{mm}$. With a finger length of $L = 60\,\text{mm}$:

$$F_{G,tip} = 300 \times \frac{30}{60} = 150\,\text{N}$$

Doubling the finger length halves the grip force at the tip. The inverse holds for shorter fingers, but the guide's maximum load rating limits how much force can be exploited.

The manufacturer's data sheet governs both forces and permitted finger dimensions; consult it before design.

---

### Grasp Modes and Finger Geometry Types

#### Parallel (Linear) Gripping

Fingers translate along a common line, closing symmetrically. Advantages: constant relationship between finger position and part width, good for prismatic parts, uniform force distribution. Common variants: 2-jaw parallel, 3-jaw parallel (radial), long-stroke.

#### Angular (Pivoting) Gripping

Fingers rotate about pivot points. The gripping trajectory is an arc. Advantages: large opening angle in a compact body, ability to reach into confined spaces, high force at small stroke. Disadvantages: contact point moves along the part surface, and the effective finger orientation changes with the opening.

#### Concentric (Self-Centering) Gripping

Two, three, or more jaws move synchronously toward a common axis. Suitable for cylindrical parts, shafts, rings, or round bottles. Self-centering error depends on backlash and jaw compliance.

#### Internal vs. External Gripping

- **External gripping**: Fingers close around the outside surface. Preferred when possible, since contact is on the outer face and closing motion adds stability.
- **Internal gripping**: Fingers expand inside a bore, sleeve, or cavity. Used for rings, cups, and tubes. Requires attention to bore-diameter tolerance and part wall stiffness to avoid deformation.

#### Contact Configuration Types

| Configuration | Description | Typical Use | Notes |
| --- | --- | --- | --- |
| Flat pad on flat face | Two planar surfaces | Blocks, plates, machined parts | Simple; friction only |
| V-groove (prismatic) fingers | Angled faces on each finger | Cylindrical parts, shafts, tubes | Self-centering; contact along two lines |
| Half-round (cradle) | Cylindrical contact surface matching part | Round bar, pipe, tube | Large contact area, low contact stress |
| Pin or pocket locating | Protruding pins engaging holes/features | Castings, stamped parts with holes | Form closure; needs feature accuracy |
| Hook or ledge finger | Supports part underneath | Heavy or fragile parts, trays | Carries weight through geometry |
| Wrap-around or clamshell | Multiple contacts enveloping part | Irregular shapes, bags, gears | High stability |
| Needle or spike | Penetrates soft material | Textile, foam, composites | Damages surface; only for unmarked-critical items |
| Soft or compliant (fin-ray, silicone) | Elastic deformation conforms to part | Fragile, variable geometry | Lower force, adaptive |
| Suction-assisted fingers | Vacuum cups on fingers | Smooth flat surfaces combined with mechanical grip | Hybrid |

#### V-Groove Fingers: Wedging and Effective Friction

For a V-groove with included angle $2\alpha$ (each face at angle $\alpha$ from the closing direction), gripping a cylinder, the normal force on each face relates to the finger force by:

$$N = \frac{F_G}{2 \sin \alpha}$$

when two faces support the cylinder, with $F_G$ the force along the closing axis per V-finger. The friction force resisting axial slip (along the cylinder axis) is then $2 \mu N = \mu F_G / \sin\alpha$, so the effective friction coefficient is:

$$\mu_{eff} = \frac{\mu}{\sin \alpha}$$

**Example**: For a 90° V ($\alpha = 45°$), $\mu_{eff} = \mu / 0.7071 = 1.414\,\mu$. With a 60° V ($\alpha = 30°$), $\mu_{eff} = 2\mu$. A smaller V angle increases wedging and effective friction, but also increases sensitivity to diameter variation and the chance of jamming or part damage.

The depth at which a cylinder of diameter $D$ seats in a V with half-angle $\alpha$ (measured from the V centerline) is determined by:

$$h = \frac{D}{2 \sin \alpha}$$

measured from the V apex to the cylinder center. The cylinder center therefore shifts along the centerline as diameter changes:

$$\Delta h = \frac{\Delta D}{2\sin\alpha}$$

This means that in a V-groove, part center height varies with diameter tolerance, a positioning error that matters if the process references the part center. For a 90° V, the center moves $0.707\,\Delta D$ per unit diameter change.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="100%" role="img" aria-label="Finger contact geometry types (svg_diagram)">
<title>Finger Contact Geometry Types (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" stroke="#999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial" font-size="18" font-weight="bold">Finger Contact Geometry Types (svg_diagram)</text>


<text x="150" y="65" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Flat pads on block</text>

<rect x="60" y="90" width="30" height="120" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="210" y="90" width="30" height="120" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="100" y="120" width="100" height="60" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<line x1="40" y1="150" x2="60" y2="150" stroke="#c00" stroke-width="3" />

<polygon points="60,150 52,145 52,155" fill="#c00" />

<line x1="260" y1="150" x2="240" y2="150" stroke="#c00" stroke-width="3" />

<polygon points="240,150 248,145 248,155" fill="#c00" />

<text x="150" y="235" text-anchor="middle" font-family="Arial" font-size="11">friction only (force closure)</text>



<text x="450" y="65" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">V-groove on cylinder</text>

<polygon points="360,90 420,90 450,190 400,190" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" transform="translate(0,0)" />

<polygon points="540,90 480,90 450,190 500,190" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<circle cx="450" cy="150" r="30" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<text x="450" y="235" text-anchor="middle" font-family="Arial" font-size="11">self-centering, wedge multiplies friction</text>



<text x="750" y="65" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Ledge / hook fingers</text>

<rect x="660" y="90" width="20" height="120" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="660" y="190" width="45" height="20" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="820" y="90" width="20" height="120" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="795" y="190" width="45" height="20" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="695" y="130" width="115" height="60" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<text x="750" y="235" text-anchor="middle" font-family="Arial" font-size="11">weight carried by geometry</text>



<text x="150" y="280" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Locating pins in holes</text>

<rect x="60" y="300" width="180" height="40" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<circle cx="100" cy="320" r="8" fill="`#ffffff`" stroke="`#8a5a00`" />

<circle cx="200" cy="320" r="8" fill="`#ffffff`" stroke="`#8a5a00`" />

<rect x="94" y="270" width="12" height="55" fill="`#c9d6e8`" stroke="`#1f4e9c`" />

<rect x="194" y="270" width="12" height="55" fill="`#c9d6e8`" stroke="`#1f4e9c`" />

<text x="150" y="365" text-anchor="middle" font-family="Arial" font-size="11">form closure, needs hole accuracy</text>



<text x="450" y="280" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Internal (expanding) grip</text>

<rect x="380" y="300" width="140" height="50" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<rect x="415" y="300" width="70" height="50" fill="`#ffffff`" stroke="`#8a5a00`" />

<rect x="418" y="285" width="10" height="60" fill="`#c9d6e8`" stroke="`#1f4e9c`" />

<rect x="472" y="285" width="10" height="60" fill="`#c9d6e8`" stroke="`#1f4e9c`" />

<line x1="435" y1="320" x2="415" y2="320" stroke="#c00" stroke-width="3" />

<line x1="465" y1="320" x2="485" y2="320" stroke="#c00" stroke-width="3" />

<text x="450" y="375" text-anchor="middle" font-family="Arial" font-size="11">fingers expand against bore wall</text>



<text x="750" y="280" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Compliant (fin-ray type)</text>

<path d="M690,300 Q720,340 700,365 L730,365 Q740,335 720,300 Z" fill="`#dff5e1`" stroke="`#1e7a34`" stroke-width="2" />

<path d="M810,300 Q780,340 800,365 L770,365 Q760,335 780,300 Z" fill="`#dff5e1`" stroke="`#1e7a34`" stroke-width="2" />

<circle cx="750" cy="335" r="14" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<text x="750" y="390" text-anchor="middle" font-family="Arial" font-size="11">adapts to part shape</text>

</svg>

#### Three-Point and Four-Point Contact Principles

A rigid workpiece in a plane is fully located by contacts at three points if they are chosen so that the part is constrained against translation and rotation (subject to friction and force direction). In practice:

- A **two-finger parallel grasp on flat faces** constrains one translation and, through friction, resists the others. It is under-constrained geometrically.
- A **two-finger V-V grasp** on a cylinder constrains the part in the plane of the V (two translations) through four line contacts, and the axial direction only by friction.
- **Three-jaw concentric grasp** centers the part axis; each jaw contacts at 120° intervals.
- **Fixture-style locating (3-2-1 principle)** applied to fingers: three points on a primary datum, two on a secondary, and one on a tertiary datum constrain all six degrees of freedom of a rigid body. Gripper fingers can carry locating pads at these points so that the robot both grasps and locates the part.

Over-constraining (more contacts than needed) in rigid systems produces indeterminate force distribution and potential part distortion, so redundancy should be provided through compliance (springs, floating pads, elastomer inserts).

---

### Contact Mechanics and Pad Design

#### Contact Pressure

Nominal contact pressure is grip force divided by contact area:

$$p_{nom} = \frac{F_G}{A_c}$$

Limit this to well below the material yield stress or the surface damage threshold of the workpiece. For thin-walled or soft parts, nominal pressures of a few MPa or less may be needed, while hardened machined steel parts tolerate much more [Inference: allowable values depend on material, finish, and requirements; verify by test].

For line and point contacts (for example a cylinder in a V-groove, or a ball on a flat), pressure is far higher than the nominal average and follows **Hertzian contact** theory. For a cylinder of radius $R$ pressed along length $\ell$ against a flat with normal load $N$, the half-width of the contact strip and the maximum pressure are:

$$b = \sqrt{\frac{4 N R}{\pi \ell E^*}}, \qquad p_{max} = \frac{2N}{\pi b \ell}$$

with the effective (reduced) modulus:

$$\frac{1}{E^*} = \frac{1 - \nu_1^2}{E_1} + \frac{1 - \nu_2^2}{E_2}$$

**Example**: A steel cylinder of radius $R = 10\,\text{mm}$ pressed into a steel V-face with $N = 500\,\text{N}$ over contact length $\ell = 20\,\text{mm}$. For steel-on-steel, $E \approx 210\,\text{GPa}$, $\nu \approx 0.3$, so $E^* = E / (2(1-\nu^2)) = 210 / (2 \times 0.91) = 115.4\,\text{GPa}$.

$$b = \sqrt{\frac{4 \times 500 \times 0.010}{\pi \times 0.020 \times 1.154\times10^{11}}} = \sqrt{\frac{20}{7.25\times10^{9}}} = \sqrt{2.76 \times 10^{-9}} = 5.25 \times 10^{-5}\,\text{m} = 0.0525\,\text{mm}$$



$$p_{max} = \frac{2 \times 500}{\pi \times 5.25\times10^{-5} \times 0.020} = \frac{1000}{3.30 \times 10^{-6}} = 3.03 \times 10^{8}\,\text{Pa} \approx 303\,\text{MPa}$$

A peak contact pressure near 300 MPa is acceptable on hardened steel, but would indent aluminum, brass, or plastics. Using a cradle finger with a radius matched to the part (conformal contact) drastically lowers peak pressure, at the cost of tighter tolerance requirements.

#### Friction and Surface Treatments

Typical friction coefficient ranges (dry, indicative; verify by test):

| Finger surface | Against | Approximate $\mu$ |
| --- | --- | --- |
| Hardened steel, smooth | Steel, dry | 0.15 to 0.25 |
| Steel, knurled or serrated | Steel | 0.3 to 0.6 (with local indentation) |
| Aluminum | Steel or aluminum | 0.2 to 0.4 |
| Polyurethane (PU) pad | Metal, dry | 0.5 to 1.0 |
| Rubber / elastomer (NBR, silicone) | Metal, dry | 0.6 to 1.2 |
| PTFE / UHMW | Metal | 0.05 to 0.15 |
| Diamond-coated or carbide-grit insert | Metal | 0.4 to 0.8 |
| Any of the above, oil-wetted | Metal | often drops to about a third or less of dry values |

The variation is large and depends on surface finish, contact pressure, temperature, and contamination [Unverified: values are indicative ranges rather than measured data]. For safety-critical designs, measure $\mu$ on production parts under production conditions (including coolant, oil, dust) and apply the lowest realistic value.

Design options to raise effective grip:

- **Serrations and knurling**: Sharp teeth indent the surface; suitable for rough, unfinished, or forged parts, not for cosmetic surfaces.
- **Elastomer or PU pads**: High friction, lower contact stress, conforming; limited by temperature, wear, and contamination.
- **Coatings**: Diamond, carbide, or ceramic grit coatings for hard, smooth surfaces.
- **Vacuum or magnetic assist**: Additional normal force independent of finger actuation.

#### Compliance and Fingertip Stiffness

A finger with elastomer contact pad behaves as a spring of stiffness $k_p$ in series with the finger's bending stiffness $k_f$. Total stiffness:

$$\frac{1}{k_{total}} = \frac{1}{k_p} + \frac{1}{k_f}$$

Compliance in the pad allows small alignment errors, absorbs impact, and helps distribute load among several contact points. It also lets the part shift slightly under load, which is undesirable when positioning accuracy is critical. Where accuracy matters, use rigid locating features and let compliant elements only handle force distribution and preload.

---

### Structural Design of Fingers

#### Finger as a Cantilever Beam

A finger clamped at the base jaw and loaded at its tip by grip force $F_G$ (perpendicular to the finger axis) is a cantilever beam. Tip deflection and maximum bending stress for a prismatic finger of rectangular section (width $b$, thickness $h$ in the bending direction, length $L$):

$$\delta = \frac{F_G L^3}{3 E I}, \qquad I = \frac{b h^3}{12}$$



$$\sigma_{max} = \frac{M c}{I} = \frac{F_G L (h/2)}{I} = \frac{6 F_G L}{b h^2}$$

**Example**: Aluminum 7075 finger ($E = 71\,\text{GPa}$, yield about 500 MPa), length $L = 80\,\text{mm}$, width $b = 20\,\text{mm}$, thickness $h = 8\,\text{mm}$, grip force $F_G = 120\,\text{N}$:

$$I = \frac{0.020 \times 0.008^3}{12} = 8.53 \times 10^{-10}\,\text{m}^4$$



$$\delta = \frac{120 \times 0.080^3}{3 \times 71\times10^{9} \times 8.53\times10^{-10}} = \frac{0.06144}{181.7} = 3.38 \times 10^{-4}\,\text{m} = 0.34\,\text{mm}$$



$$\sigma_{max} = \frac{6 \times 120 \times 0.080}{0.020 \times 0.008^2} = \frac{57.6}{1.28\times10^{-6}} = 45\,\text{MPa}$$

Stress is comfortably low, but the 0.34 mm tip deflection under load would matter for a precision grasp. Deflection scales with $L^3$ and inversely with $h^3$, so a modest thickness increase brings a large gain: increasing $h$ from 8 mm to 10 mm cuts deflection by a factor of $(10/8)^3 \approx 1.95$.

Fingers are also loaded in torsion and in the transverse direction (part inertia, process force), so verify stress and deflection for each load case, including stress concentrations at fillets, holes, and steps. Fatigue matters because fingers see millions of cycles: apply a fatigue safety factor, use generous fillet radii, and avoid sharp notches.

#### Natural Frequency and Dynamic Behavior

A long finger with a heavy tip mass can vibrate during robot motion, causing part shift or positioning error after moves. The fundamental frequency of a cantilever with tip mass $m_t$ and negligible beam mass:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m_t}} = \frac{1}{2\pi}\sqrt{\frac{3EI}{L^3 m_t}}$$

Include some beam mass by adding about one quarter of the finger's own mass to $m_t$ (a standard equivalent-mass approximation, roughly $0.23\,m_{beam}$ for a uniform cantilever).

**Example**: Use the finger above ($k = F/\delta = 120 / 3.38\times10^{-4} = 3.55 \times 10^{5}\,\text{N/m}$) with effective tip mass (part share plus finger equivalent) of 0.5 kg:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{3.55\times10^{5}}{0.5}} = \frac{1}{2\pi} \times 842.6 \approx 134\,\text{Hz}$$

Keep the finger natural frequency well above the frequency content of the robot's motion profile (a factor of several is a reasonable design aim), or use smoother trajectories.

#### Mass and Its Consequences

Finger and tooling mass counts as payload for the robot and for the gripper's guide, and consumes part of the robot's rated capacity. Lightweight design principles:

- Use **aluminum alloys** (6061, 7075) for general fingers, **titanium** or **carbon fiber composites** where stiffness-to-weight is critical, and **steel** (hardened, tool steel) only where strength or wear demands it.
- **Add pockets and lightening holes** in low-stress regions, while keeping stiffness in bending directions.
- **Use ribbed or I-section profiles** to raise $I$ per unit mass.
- **Additive manufacturing** (SLS nylon, MJF, metal powder bed fusion) for complex, low-volume, quickly iterated fingers, with attention to anisotropy and stiffness [Inference: properties depend on process and orientation].

Mass moment effects on the gripper guide: a finger with center of mass at distance $L_{cg}$ from the guide imposes a moment $M = m_f (g + a) L_{cg}$ on the base jaw. Sum all such moments and verify against the manufacturer's rated moments and forces (typically specified as maximum $M_x$, $M_y$, $M_z$, and $F_z$ on the jaw).

#### Material Selection

| Material | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- |
| Aluminum 6061-T6, 7075-T6 | Light, easy to machine, good stiffness-to-weight | Lower wear resistance; may scratch soft parts | General-purpose fingers |
| Steel (mild, 4140, tool steels, hardened) | High strength, stiffness, wear resistance | Heavy | Heavy loads, wear-critical contacts, hot environments |
| Stainless steel (304, 316, 17-4PH) | Corrosion resistance, hygiene | Heavier, lower thermal conductivity | Food, medical, washdown |
| Titanium (Ti-6Al-4V) | Very high specific strength, corrosion resistance | Cost, machining difficulty | Weight-critical, corrosive |
| Carbon fiber reinforced polymer (CFRP) | Extremely high stiffness-to-weight | Cost, anisotropic, edges wear | Long, lightweight reach fingers |
| Engineering plastics (POM/Delrin, nylon, PEEK, UHMW) | Light, non-marring, chemical resistance, insulating | Lower stiffness, creep, temperature limits | Protective pads, electrical isolation |
| Polyurethane and elastomers | High friction, conformable | Wear, temperature, compression set | Pads on fragile or slippery parts |
| 3D printed polymers/metals | Geometry freedom, fast iteration | Anisotropy, surface finish, limited stiffness | Prototypes, complex low-volume parts |
| Ceramics and carbide inserts | Extreme wear resistance, hardness | Brittle | High-wear contact pads |

---

### Grasp Planning Geometry

#### Choosing Grip Points

Selection criteria for grasp locations on a part:

1. **Close to the center of mass** to minimize moment loads.
2. **On stiff, robust regions** that tolerate contact pressure without deformation.
3. **Away from functional or cosmetic surfaces** (sealing faces, threads, painted or polished areas).
4. **Accessible to the finger** during approach, and to the process (machining, welding, assembly) while grasped.
5. **Repeatable**, referencing well-controlled features, ideally machined datum surfaces rather than casting or forging surfaces.
6. **Compatible with both pick and release conditions**, including any orientation changes and the receiving fixture geometry.

#### Approach and Clearance

Finger geometry must allow the gripper to approach the part without collision with neighbors (in a tray, bin, or fixture) and to open enough to pass over the part with clearance. Define:

$$s_{open} \ge W_{max} + 2 c$$

where $W_{max}$ is the maximum part width at the grip plane (including tolerances) and $c$ is the clearance per side (commonly a few millimeters, tied to positioning accuracy of the robot and part presentation). The gripper stroke must cover the stroke from open to closed:

$$s_{stroke,per\ jaw} \ge \frac{(W_{max} + 2c) - W_{min}}{2}$$

for a parallel gripper whose jaws each move half the total travel, where $W_{min}$ is the smallest part width. Add margin for wear and changes of part variant.

**Example**: Parts range from $W_{min} = 38\,\text{mm}$ to $W_{max} = 42\,\text{mm}$, with $c = 3\,\text{mm}$:

$$s_{stroke,per\ jaw} \ge \frac{(42 + 6) - 38}{2} = 5\,\text{mm}$$

A gripper with at least 5 mm stroke per jaw is required; in practice one would choose a stroke of 8 to 10 mm to allow for margin, and to leave usable force control range near the closed position.

Note the difference between total stroke and per-jaw stroke; catalog data may quote either, so confirm the convention.

#### Tolerance Stack and Repeatability

Positioning error of the part relative to the gripper centerline arises from several contributors:

- Part dimensional tolerance (through the centering action, error is half the width variation in a symmetric gripper).
- Gripper backlash and guide clearance (manufacturer's repeatability).
- Finger deflection under load.
- Finger-to-base-jaw mounting tolerance and pin location.
- Wear of contact surfaces.

A root-sum-square estimate for independent contributors:

$$e_{total} = \sqrt{e_1^2 + e_2^2 + \dots + e_n^2}$$

while a worst-case (arithmetic) sum is used when contributors may all align. Choose which is appropriate for the process capability requirement.

**Example**: Contributors: part width tolerance ±0.05 mm giving centering error 0.025 mm, gripper repeatability 0.02 mm, finger deflection 0.03 mm, mounting tolerance 0.02 mm:

$$e_{total,RSS} = \sqrt{0.025^2 + 0.02^2 + 0.03^2 + 0.02^2} = \sqrt{0.000625 + 0.0004 + 0.0009 + 0.0004} = \sqrt{0.002325} = 0.048\,\text{mm}$$

Worst-case sum: 0.095 mm. If the process requires ±0.05 mm, the design is marginal under worst-case assumptions and would need stiffer fingers or a locating datum feature.

---

### Finger Interfaces and Mounting

#### Mounting to Base Jaws

- **Bolted with locating dowels**: Two dowel pins (or a dowel and a slot) locate the finger repeatably, and bolts clamp it. Preferred for repeatability and rapid replacement.
- **Standardized quick-change interfaces**: Ready-made finger-change systems allowing changeover in seconds, with tolerance for repeatable location.
- **T-slot or dovetail mounting**: Adjustable position; lower repeatability unless combined with locating features.
- **Adjustable stops and shims**: Allow tuning of grip position and finger parallelism at commissioning.

**Guidelines**:

- Use the mounting hole pattern and dowel size specified by the gripper manufacturer, and keep engagement length adequate.
- Apply thread-locking or safeties on bolts that see vibration.
- Provide a flat, ground mounting surface and check flatness and perpendicularity, since angular error at the base multiplies by finger length.
- For angular error $\theta$ at the mount, tip position error is approximately $L \tan\theta \approx L\theta$: with $L = 100\,\text{mm}$ and $\theta = 0.1°$ (0.00175 rad), tip error is 0.175 mm.

#### Symmetry, Parallelism, and Synchronization

For symmetric parallel and concentric grippers, use identical fingers (same mass and stiffness) so that the centering action remains balanced. Mass imbalance shifts the center of gravity and produces uneven loads on guides. Independently actuated fingers (for example on some electric grippers) may require calibration to align positions.

#### Wear Compensation and Serviceability

- Replaceable **contact inserts** (bolted, dovetail, or bonded) protect the finger body and simplify maintenance.
- Use **hardened inserts** or coatings on high-wear contacts.
- Design for **inspection** of wear surfaces and for **calibration**, with witness marks or gauge features that confirm finger position and wear condition.

---

### Environmental and Process Considerations

| Condition | Design Response |
| --- | --- |
| High temperature (foundry, forging, heat treatment) | Use steel or high-temperature alloys, thermal barriers and heat shields, account for thermal expansion of fingers, avoid polymers that soften; consider water- or air-cooled fingers [Inference: specific limits depend on material] |
| Cleanroom or food | Smooth stainless or plastic surfaces, no crevices, washdown-rated; particle generation controlled |
| Oily or wet parts | Serrated or profiled contacts, drain channels, higher safety factor, form closure preferred |
| Abrasive or dusty | Hardened, replaceable inserts; protective covers on guides |
| Delicate parts (glass, ceramics, electronics) | Compliant or low-durometer pads, force control, wide contact area, non-marring materials |
| Magnetic or electrostatic-sensitive parts | Non-magnetic materials, ESD-safe plastics |
| Corrosive chemicals | Stainless, titanium, or chemically resistant plastics (PEEK, PTFE, PVDF) |
| Welding and spatter | Spatter guards, replaceable copper or ceramic-coated contact areas, insulation from weld current |

---

### Special Finger Types

#### Long-Reach and Slender Fingers

When the grip point is far from the gripper body (deep pockets, inside a machine tool), stiffness and mass become limiting:

- Use tapered profiles (thicker at the root, thinner at the tip), ribs, or tubular sections.
- Consider carbon fiber, titanium, or steel depending on the load.
- Reduce the moment on the base jaw by counterbalancing tooling mass where possible.
- Confirm that the derated grip force at the fingertip (from the manufacturer's finger-length diagram) meets the requirement.

#### Multi-Part and Multi-Pocket Fingers

Fingers with several pockets carry multiple parts per cycle (for example a machine-tending double gripper). Design considerations: independent grip force per pocket or floating pads so both parts are held, staggered opening to prevent collisions, and load-sharing analysis for the case where one part is present and the other is not.

#### Compliant and Soft Fingers

Compliant mechanisms and elastomer fingers (fin-ray effect structures, pneumatic soft fingers, silicone webs) conform to part geometry by deformation. They tolerate positioning errors and part variation, but their force-displacement behavior is nonlinear and less precise. Design guidelines:

- Select elastomer hardness (Shore A) for compliance without excessive creep; typical soft-finger materials range from about Shore A 20 to 70 [Unverified: range indicative].
- Check for fatigue and tear resistance at hinge points and thin sections.
- Characterize grip force versus closing displacement experimentally.

#### Adaptive and Underactuated Fingers

Underactuated fingers use linkages, tendons, or differential mechanisms so that a single actuator closes multiple phalanges, wrapping around unknown shapes with self-adapting contact distribution. Useful when parts vary widely; limited in accuracy and holding precision.

#### Sensor-Integrated Fingers

Fingers may carry force/tactile sensors, proximity sensors, or part-presence switches. Design points: routing of cables without snagging, protecting sensors from impact and contamination, calibration, and mechanical decoupling so that the sensor measures the contact force rather than structural strain from the finger. Sensing enables closed-loop grip force, slip detection, and verification of part presence.

---

### Design Workflow

```mermaid
flowchart TD
    A[Define part: mass, geometry, tolerance, material, surface finish] --> B[Define process: motion profile, accelerations, forces, environment]
    B --> C[Select grasp mode: parallel, angular, concentric, internal or external]
    C --> D[Choose grip points and contact geometry: flat, V, cradle, pins, hooks]
    D --> E[Compute required grip force: n mu F = m g plus a times S]
    E --> F[Select gripper size: stroke, force at finger length, moment limits]
    F --> G[Design finger structure: material, section, mass, stiffness]
    G --> H[Check stress, deflection, natural frequency, contact pressure]
    H --> I{All checks pass?}
    I -- No --> G
    I -- Yes --> J[Design mounting interface, locating dowels, wear inserts]
    J --> K[Prototype: machined or 3D printed]
    K --> L[Test with real parts at production speed and contamination]
    L --> M{Grasp reliable and part undamaged?}
    M -- No --> D
    M -- Yes --> N[Release drawings, define maintenance and inspection plan]
```

#### Recommended Sequence

1. **Collect requirements**: part geometry, mass and center of mass, tolerances, material and finish, allowed contact zones, cycle time, accelerations, environment, changeover variants.
2. **Choose grip strategy**: prefer form closure supported by friction, gripping near the center of mass, with the fewest features needed.
3. **Calculate required force** with an appropriate safety factor, considering the worst-case load direction and lowest realistic friction.
4. **Select the gripper** whose force at the planned finger length, stroke, and permissible moments meet the requirement.
5. **Design finger geometry**, then run stiffness, stress, and dynamic checks.
6. **Prototype and test**, including drop tests, acceleration tests, cycle life tests, and contamination tests.
7. **Refine** contact materials, pad geometry, and mass based on observations.
8. **Document** grip force settings, finger drawings, inspection intervals, and replacement criteria.

---

### Worked Example: Finger Design for a Machined Shaft Handler

**Requirements**: Load and unload machined steel shafts (diameter 30 mm ± 0.05 mm, length 150 mm, mass 0.83 kg) from a CNC lathe using a robot with peak acceleration $a = 6\,\text{m/s}^2$. The shaft is gripped by its diameter near its center. Fingers must self-center on the shaft axis, avoid marring the finished surface, and tolerate coolant on the shaft.

**Step 1: Grasp strategy.** Use a two-finger parallel gripper with V-groove fingers (90° included angle, so $\alpha = 45°$) fitted with replaceable bronze or POM/UHMW inserts to avoid scratching the ground surface. The V provides self-centering and wedging.

**Step 2: Friction assumptions.** With coolant present, assume the lowest dry-friction value reduced substantially: use $\mu = 0.10$ for smooth bronze/POM on a wet shaft (conservative). Effective friction with V-groove: $\mu_{eff} = \mu / \sin\alpha = 0.10 / 0.707 = 0.141$ when computing axial slip resistance per finger with force $F_G$ along the closing axis.

**Step 3: Load case.** The shaft hangs with axis horizontal, gripped at the middle. The load is the weight plus inertia: $m(g + a) = 0.83 \times (9.81 + 6) = 13.1\,\text{N}$. Tangential loads are resisted by friction in the V contacts; for slip along the shaft axis (the direction perpendicular to the V's plane), the total friction capacity is $2\,\mu_{eff} F_G$ (two fingers). Given the load is mostly vertical and the shaft sits in the V seat of the lower finger geometry, but here we design conservatively as if friction alone carries the load:

$$F_{G,min} = \frac{m (g + a) S}{2 \mu_{eff}} = \frac{13.1 \times 3}{2 \times 0.141} = \frac{39.3}{0.282} = 139\,\text{N}$$

(using $S = 3$ for wet conditions). Each finger needs about 140 N.

**Step 4: Check the offset moment.** If the shaft center of mass is offset axially by $e = 5\,\text{mm}$ from the grip line, the moment is $M = 13.1 \times 0.005 = 0.066\,\text{N·m}$, well below the moment capacity from the V contact patches (line contacts spaced 25 mm to 30 mm along the shaft when the V pads are 25 mm long: $M_{res} \approx \mu F_G \times$ moment arm of about $0.01\,\text{m}$ is around 0.14 N·m per finger per contact, so the check passes at $S \approx 2$ or more) [Inference: simplified moment model].

**Step 5: Contact pressure (Hertz check).** Take contact length $\ell = 25\,\text{mm}$ along the shaft, shaft radius $R = 15\,\text{mm}$, normal load per V face $N = F_G / (2\sin\alpha) = 139 / 1.414 = 98\,\text{N}$. For a POM insert against steel, use $E_{POM} \approx 3\,\text{GPa}$ and $\nu \approx 0.35$, steel $E = 210\,\text{GPa}$, $\nu = 0.3$:

$$\frac{1}{E^*} = \frac{1 - 0.35^2}{3\times10^9} + \frac{1 - 0.3^2}{210\times10^9} = 2.925\times10^{-10} + 4.33\times10^{-12} = 2.968\times10^{-10}$$



$$E^* = 3.37\times10^{9}\,\text{Pa}$$



$$b = \sqrt{\frac{4 \times 98 \times 0.015}{\pi \times 0.025 \times 3.37\times10^{9}}} = \sqrt{\frac{5.88}{2.647\times10^{8}}} = \sqrt{2.22\times10^{-8}} = 1.49\times10^{-4}\,\text{m} = 0.149\,\text{mm}$$



$$p_{max} = \frac{2 \times 98}{\pi \times 1.49\times10^{-4} \times 0.025} = \frac{196}{1.17\times10^{-5}} = 1.67\times10^{7}\,\text{Pa} \approx 16.7\,\text{MPa}$$

A peak pressure near 17 MPa is within the compressive capability of POM (order of tens of MPa) and is far below the ground steel's threshold for marking, so the design is acceptable [Inference: POM allowable pressure depends on grade, temperature, and creep].

**Step 6: Centering accuracy.** In the V, the shaft center height varies with diameter as $\Delta h = \Delta D / (2\sin\alpha) = 0.10 / 1.414 = 0.071\,\text{mm}$ for the full ±0.05 mm diameter range. If the chuck loading operation needs ±0.05 mm concentricity at the tool-side, the design should use a compliant chuck or a chamfered lead-in feature to accommodate this remaining error, or reference the shaft on a shoulder.

**Step 7: Finger structure.** Fingers made of 6061 aluminum, length $L = 70\,\text{mm}$ from the base-jaw face to the V center, section 25 mm × 12 mm (bending along the 12 mm dimension):

$$I = \frac{0.025 \times 0.012^3}{12} = 3.6\times10^{-9}\,\text{m}^4, \quad E = 69\,\text{GPa}$$



$$\delta = \frac{139 \times 0.070^3}{3 \times 69\times10^{9} \times 3.6\times10^{-9}} = \frac{0.04768}{745.2} = 6.4\times10^{-5}\,\text{m} = 0.064\,\text{mm}$$



$$\sigma_{max} = \frac{6 \times 139 \times 0.070}{0.025 \times 0.012^2} = \frac{58.4}{3.6\times10^{-6}} = 16.2\,\text{MPa}$$

Deflection under load is small and stress is low, so the section can be lightened through pockets in low-stress regions, keeping the same bending stiffness in the loaded direction.

**Step 8: Verify gripper capability.** The chosen parallel gripper must provide at least 140 N per finger at $L = 70\,\text{mm}$ (check the manufacturer's finger-length derating chart), have stroke of at least $\approx 5\,\text{mm}$ per jaw for the shaft diameter tolerance plus clearance, and permit the resulting moments on the guide.

**Conclusion**: The final design uses V-groove aluminum fingers with replaceable POM inserts, a grip force setting near 140 N per finger (adjustable, with a lower force used when the shaft is dry), and verification on production shafts under coolant. The main risks (wet friction, offset load, diameter-driven center shift) were quantified and addressed with conservative friction, safety factor, and a lead-in feature.

---

### Common Design Pitfalls

- **Ignoring finger length derating**: The catalog grip force applies at a reference length, and long fingers lose force and overload the guide.
- **Using dry friction values in wet or oily conditions**, leading to slippage.
- **Over-stiff, over-heavy fingers** that overload the gripper and robot, or **over-flexible fingers** that deflect and lose accuracy.
- **Rigid over-constraint**, causing indeterminate loads and part distortion or unpredictable location.
- **Sharp internal corners and thin sections** that cause fatigue cracks.
- **Marring the part** through knurls or hard inserts on finished surfaces.
- **No provision for wear**, so grip performance decays unnoticed.
- **Mounting errors**: no dowels, poor flatness, or unequal finger masses.
- **Forgetting to check release**: the part must let go cleanly without sticking (adhesion, elastomer tack, magnetization) or being dragged by residual friction.
- **Neglecting collisions during approach**: fingers wider than the gap between adjacent parts.
- **Untested designs**: analytical estimates need to be confirmed with real parts under production speed, temperature, and contamination.

---

### Emerging Directions

- **Generative and topology-optimized finger design**, combined with additive manufacturing, producing lightweight, stiff, application-specific geometry.
- **Lattice and variable-stiffness structures** enabling tuned compliance in specific directions.
- **Embedded sensing** (tactile skins, strain gauges, optical fibers) enabling closed-loop force control and slip detection.
- **Electroadhesive, gecko-inspired, and micro-structured dry adhesive pads** for gentle handling of smooth, flat, or delicate parts [Inference: maturity varies; mostly in specialized or research use].
- **Quick-change, tool-free finger systems** to support high-mix production.
- **Simulation-driven design**, using finite element analysis and contact simulation to predict grasp stability and pressure before building.

---

**Related Topics**

- Grip force calculation and gripper sizing
- Parallel, angular, and three-jaw gripper mechanisms
- Contact pad materials, coatings, and friction characterization
- Finger quick-change systems and modular tooling
- Compliant and soft gripper fingers (fin-ray, silicone, underactuated)
- Form closure and force closure grasp theory
- Vacuum-assisted and hybrid gripper fingers
- Finite element analysis and topology optimization of gripper fingers
- Additive manufacturing of gripper fingers
- Tactile sensing and slip detection in fingertips