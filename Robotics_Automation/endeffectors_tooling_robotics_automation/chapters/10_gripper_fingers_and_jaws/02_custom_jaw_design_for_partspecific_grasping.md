## Custom Jaw Design for Part-Specific Grasping


### Overview

A **custom jaw** (also called a tooling jaw, top jaw, soft jaw, or application-specific finger) is a gripper contact element designed around one part or a family of parts. It is attached to the standard **base jaw** (the moving carriage of the gripper) and shapes how force is transferred into the workpiece. Standard gripper bodies are catalog items with fixed strokes, forces, and mounting patterns. The custom jaw is where the application-specific engineering lives: it defines where the part is touched, how it is located, how much force reaches it, and how it is released.

Part-specific jaw design is a structured process that converts a part drawing and a process description into a manufacturable jaw geometry, a material and surface specification, and a verified grip-force setting. The process links several areas that are often treated separately: grasp mechanics, tolerance analysis, structural design, manufacturing, and process integration (robot motion, machine tending, assembly, inspection).

**Key Points**

- A jaw is designed *from the part inward*: datums, grip zones, forbidden zones, and load cases come first; the jaw envelope and material follow.
- The best jaw makes the grasp **geometrically determinate** (form closure or near form closure) and uses friction as reserve, rather than relying on friction alone.
- Design for the whole part population (tolerance range, lot-to-lot variation, contamination), not the nominal part.
- Custom jaws are consumable tooling: design for fast replacement, repeatable relocation, and inspectable wear.
- Every jaw design should end with a verification test on real parts at production speed.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Base jaw (master jaw) | Gripper-body carriage carrying the custom jaw; defines mounting pattern and permitted loads |
| Custom jaw (top jaw) | Application-specific part attached to the base jaw |
| Soft jaw | Jaw made of a machinable material (aluminum, mild steel, plastic) that is cut or printed to match the part contour |
| Hard jaw | Hardened, pre-finished jaw with standard or ground serrations |
| Contact insert (pad) | Replaceable element in the jaw that touches the part |
| Datum | A reference surface or feature of the part used to define position (per GD&T practice) |
| Grip zone | Region of the part surface permitted for contact |
| Keep-out zone | Region of the part that must not be touched (functional, cosmetic, sealing, or thermal-sensitive faces) |
| Lead-in (chamfer) | Angled entry feature that guides the part into the jaw during closing |
| Part family | Set of similar parts that share one jaw or a quick-change set |
| Form closure | Constraint of the part by contact geometry alone, independent of friction |
| Force closure | Constraint of the part by contact normal forces and friction |
| Jaw stroke | Travel of each base jaw between open and closed |
| Capture range | Range of part size or position error the jaw can accept and still grasp |

---

### The Case for Part-Specific Jaws

A generic flat-pad jaw works for a block. It performs poorly on most real parts, which have curved surfaces, drafts, holes, flanges, thin walls, or features that must not be marked. Part-specific jaws provide:

1. **Positive location**: the part always ends up in the same position and orientation in the gripper, which downstream steps (chuck loading, assembly, measurement) rely on.
2. **Higher holding reliability**: form closure and larger conformal contact reduce dependence on friction, especially with oily, wet, or variable-finish parts.
3. **Lower contact stress**: matched geometry spreads load and avoids marking or distorting the part.
4. **Reduced cycle time**: a jaw that captures with tolerance allows faster approach without precise alignment.
5. **Access**: slender or relieved jaws reach into tight spaces (machine tool interiors, fixtures, packaging).
6. **Multi-function tooling**: pockets, pins, sensors, and blow-off channels can be integrated.

The cost is engineering time, part-specific hardware, and changeover complexity, which is why part-family and modular strategies (covered below) matter.

---

### Requirements Definition

Before geometry, gather the inputs. Missing information here is the most common source of jaw redesign.

#### Part Data

- 3D CAD model and drawing with tolerances, materials, mass, and center of mass.
- **Datum structure** and which features the downstream process references.
- **Surface condition**: as-cast, forged, machined, ground, painted, plated, polished, oil-coated.
- **Grip zones** and **keep-out zones**, including cosmetic, sealing, thread, bearing, and sensor surfaces.
- **Stiffness of the part**: thin-walled, flexible, or brittle parts limit permissible contact force and locations.
- **Variation**: dimensional tolerance range, casting or forging variation (draft, flash, parting lines), lot-to-lot differences, and any planned variants.
- **Temperature**: part temperature at grasp and during holding (hot forgings, cooled parts).

#### Process Data

- **Robot motion profile**: maximum velocity, acceleration, and jerk, and the direction of acceleration relative to the grip.
- **Process forces**: insertion, pressing, screwing, or machining loads applied while gripped (for example a part gripped during deburring or assembly).
- **Pick and place conditions**: presentation accuracy (tray, conveyor, bin, chuck), approach direction, and clearance.
- **Release condition**: fixture geometry, chuck jaws, or nest that receives the part.
- **Cycle time** and duty (cycles per hour, expected life in millions of cycles).
- **Environment**: coolant, oil, dust, chips, washdown, cleanroom, weld spatter, magnetic fields.
- **Integration limits**: available envelope, maximum tool mass, sensor and cable routing, changeover frequency.

#### Gripper Data

- Gripper model, stroke, force curve versus finger length, permissible moments and forces on the base jaw, mounting pattern and dowel locations, and repeatability.
- Available actuation: pneumatic pressure range, electric force control, or hydraulic pressure.

#### Requirement Summary Template

| Item | Value (example) |
| --- | --- |
| Part mass | 1.2 kg |
| Peak robot acceleration | 6 m/s² |
| Surface | Machined steel, coolant wet |
| Critical datum | Ø40 h6 bore axis (must hold to ±0.03 mm) |
| Keep-out | Ground bearing journal, threaded end |
| Grip zone | Ø60 flange OD, 12 mm wide band |
| Environment | Coolant, chips |
| Cycle | 18 s, 24/7 |
| Design life | 5 million cycles |

---

### Grasp Strategy Selection

#### Order of Preference

1. **Form closure with force reserve**: geometry captures the part in the directions of the main loads; friction and clamping force cover the remainder.
2. **Partial form closure (ledge, shoulder, pocket)**: geometry resists the largest load (usually gravity or a process force), while clamping force resists lateral loads.
3. **Force closure by friction only**: acceptable for light parts, well-controlled surfaces, and low acceleration; increases sensitivity to contamination and friction variation.

#### Internal vs. External Grasp

- **External** contacts (part outer surfaces): common, stable, adds part support from the jaw shape.
- **Internal** contacts (bores, cavities): needed for rings, cups, and tubes; check wall stiffness and bore tolerance, since expanding jaws load the wall in hoop tension and can distort thin parts.
- **Combined** internal and external contact grasps stiff features while leaving faces free.

#### Location Strategy Using the 3-2-1 Principle

Six degrees of freedom of a rigid part can be constrained with six point contacts arranged as 3-2-1: three points on a primary datum plane, two on a secondary plane, one on a tertiary plane. Applied to a jaw design:

| Datum level | Constrains | Typical jaw implementation |
| --- | --- | --- |
| Primary (3 points) | 1 translation, 2 rotations | Support pads or a ledge under the part, or three raised pads on the jaw |
| Secondary (2 points) | 1 translation, 1 rotation | V-block or two locating pads |
| Tertiary (1 point) | 1 translation | Single stop or the closing jaw's contact |

For a gripper, the closing motion can supply the last constraint (clamp), while the jaw geometry supplies the others. Over-constraint on rigid parts should be avoided; add floating or spring-loaded pads where more than the minimum contacts are needed for support.

#### Grip Point Selection

Choose grip zones that:

1. Are close to the center of mass, minimizing offset moments.
2. Lie on stiff sections of the part, so contact force does not deform it.
3. Reference the same datums used by the downstream process, so gripping reinforces location.
4. Avoid keep-out surfaces and features with poor tolerance (casting parting lines, forging flash).
5. Remain accessible to the jaws during approach and to the process while the part is held.
6. Give a stable grasp when the part is picked from a mispositioned presentation (capture range).

---

### Jaw Geometry Design

#### Geometry Catalog

| Geometry | Best For | Advantages | Limitations |
| --- | --- | --- | --- |
| Flat pad | Prismatic parts with flat faces | Simple, cheap | Friction-only; sensitive to tilt |
| V-groove | Cylinders, shafts, tubes | Self-centering; wedging raises effective friction | Center height varies with diameter |
| Cradle (part-matched profile) | Round or irregular parts | Large contact area, low pressure, high location accuracy | Needs part-specific tolerance control, tighter presentation |
| Ledge or shelf | Heavy parts, trays, flanged parts | Weight carried by geometry | Limited to parts with a bearing surface |
| Pocket or nest | Parts with defined outline | Full lateral form closure | Requires accurate presentation or good lead-in |
| Locating pins and bosses | Parts with holes | Positive location by features | Depends on hole tolerance; pin wear |
| Hooks and lip fingers | Parts with undercuts, rims, flanges | Positive engagement | Clearance and release direction constraints |
| Expanding (internal) fingers | Bores, cups, rings | Grip from inside | Wall deformation; bore tolerance sensitivity |
| Multi-point or floating pads | Irregular, cast, or forged shapes | Adapts to variation, distributes load | Additional complexity, less rigid |
| Compliant or elastomer inserts | Fragile or variable parts | Conformable; high friction | Creep, wear, less positional accuracy |

#### Cradle Contact: Matching Radius and Clearance

When a cradle matches a cylindrical surface of nominal radius $R_p$ with jaw radius $R_j$, the conformity ratio is $R_j / R_p$. For a concave jaw of radius $R_j$ closely matching a convex part of radius $R_p$, the effective (relative) radius of contact is:

$$\frac{1}{R_{eff}} = \frac{1}{R_p} - \frac{1}{R_j}$$

As $R_j \to R_p$, $R_{eff} \to \infty$ (a conforming contact) and peak pressure falls, but the contact becomes highly sensitive to diameter tolerance and orientation errors, which can produce edge loading. A commonly used approach sets the jaw radius slightly larger than the maximum part radius so contact is near-line at the seating position and relieves at the edges, or uses a compliant insert to accommodate variation [Inference: exact clearance depends on tolerance stack and surface requirements; verify on prototype].

**Example**: For a part diameter $D = 40\,\text{mm} \pm 0.05$ ($R_p = 20\,\text{mm}$ nominal), specify a jaw bore of diameter 40.2 mm ($R_j = 20.1\,\text{mm}$):

$$\frac{1}{R_{eff}} = \frac{1}{20} - \frac{1}{20.1} = 0.05 - 0.049751 = 2.49\times10^{-4}\,\text{mm}^{-1} \quad\Rightarrow\quad R_{eff} \approx 4{,}020\,\text{mm}$$

Effective radius is about 200 times the part radius, so contact pressure is far lower than for a V-groove line contact, while the diametral clearance of 0.2 mm (minus tolerance) would let the part rock if only one jaw contacted it. In a two-jaw clamp, both jaws close on the part, and the closing force centers it.

#### V-Jaw Geometry

For a V with half-angle $\alpha$ measured from the V centerline, gripping a cylinder of diameter $D$:

- Seating depth from V apex to cylinder center: $h = \dfrac{D}{2\sin\alpha}$
- Center shift with diameter variation: $\Delta h = \dfrac{\Delta D}{2\sin\alpha}$
- Normal force on each face for closing force $F_G$: $N = \dfrac{F_G}{2\sin\alpha}$
- Effective friction coefficient for axial slip: $\mu_{eff} = \dfrac{\mu}{\sin\alpha}$

Smaller $\alpha$ gives stronger wedging and higher $\mu_{eff}$, but produces a larger center shift per diameter change and risks jamming when $\alpha$ is small enough that the part wedges without release. As a check against self-locking, the part tends to stick in the V if $\tan\alpha < \mu$ (for the wedge acting on release), so use $\alpha$ comfortably above $\arctan\mu$ [Inference: simplified wedge model; verify release behavior experimentally].

#### Lead-In and Capture Range

The lead-in (chamfer or funnel) allows the jaw to accept positional error $e_p$ (part presentation) and orientation error. For a chamfer of lead-in height $c_h$ and angle $\beta$ from the closing direction, the lateral capture is approximately:

$$e_{capture} \approx c_h \tan \beta$$

Choose lead-in geometry so that $e_{capture} \ge e_p + e_{robot}$ with margin, where $e_{robot}$ is robot positioning error. Shallow lead-in angles (10 to 30 degrees from the closing direction) reduce the wedge force that pushes the part sideways, while steeper angles capture more error in less height, at the cost of pushing the part as the jaws close [Inference: recommended angle depends on part mass, friction, and approach speed].

#### Clearance Allocation

Define clearances explicitly:

$$s_{open} \ge W_{max} + 2 c_a, \qquad c_a \ge e_p + e_{robot} + e_{thermal}$$

where $s_{open}$ is the jaw opening at the grip plane, $W_{max}$ is the maximum part dimension including tolerance, and $c_a$ is the approach clearance per side. Include thermal growth for hot parts (of the order of $\Delta L = \alpha_{th} L \Delta T$: a 100 mm steel part heated by 300 K grows about $12\times10^{-6} \times 100 \times 300 = 0.36\,\text{mm}$).

---

### Force and Load Analysis for Custom Jaws

#### Required Grip Force

For a friction-dominated grasp:

$$F_{G,min} = \frac{m (g + a) S}{n \, \mu_{eff}}$$

For a form-closure grasp with clamping force resisting only lateral loads, replace the weight term with the lateral inertial load. The worst case combines all directions:

$$F_{load} = m \sqrt{(g + a_z)^2 + a_x^2 + a_y^2}$$

**Example**: A 1.2 kg part, robot accelerating at 6 m/s² in the vertical direction (adding to gravity), and 4 m/s² laterally, safety factor $S = 2.5$:

$$F_{load} = 1.2 \sqrt{(9.81 + 6)^2 + 4^2} = 1.2 \times \sqrt{250.0 + 16} = 1.2 \times 16.31 = 19.6\,\text{N}$$

If the part rests on a ledge (form closure vertically), the clamping force only needs to resist the lateral component. With $\mu = 0.15$ (oily steel on steel), two contacts:

$$F_{G,min,lateral} = \frac{1.2 \times 4 \times 2.5}{2 \times 0.15} = 40\,\text{N}$$

Without the ledge, friction must carry the whole 19.6 N load with safety factor:

$$F_{G,min,friction} = \frac{19.6 \times 2.5}{2 \times 0.15} = 163\,\text{N}$$

A ledge reduces the required clamping force by about 75% in this example, and removes the dependence on the friction coefficient for the dominant load. This is the quantitative argument for form closure.

#### Force Transmission Through the Jaw

The gripper's catalog force is defined at a reference point. If the grip point is offset from the reference by distance $L$ along the jaw, the derated force and the moment on the base jaw guide are:

$$M_{base} = F_G \cdot L + m_{jaw}(g + a) L_{cg}$$

with $L_{cg}$ the distance of the jaw's center of mass from the guide reference. Verify $M_{base}$, the axial load, and the transverse load against the gripper's rated $M_x$, $M_y$, $M_z$, and $F_z$ limits, and use the manufacturer's finger-length force chart where available.

#### Contact Pressure and Part Protection

Nominal pressure:

$$p_{nom} = \frac{F_G}{A_c}$$

Limit $p$ to a fraction of the part material's yield or the surface damage threshold. For thin-walled parts, also check the wall deformation:

- **Ring under diametral pinch load** (two opposite contacts): a thin ring of mean radius $R$, wall thickness $t$, axial width $w$, modulus $E$, under pinch force $F$ deflects diametrally by approximately:

$$\delta \approx 0.149 \frac{F R^3}{E I}, \qquad I = \frac{w t^3}{12}$$

**Example**: An aluminum ring ($E = 70\,\text{GPa}$), $R = 30\,\text{mm}$, $t = 1.5\,\text{mm}$, $w = 15\,\text{mm}$ pinched with $F = 50\,\text{N}$:

$$I = \frac{0.015 \times 0.0015^3}{12} = 4.22\times10^{-12}\,\text{m}^4$$



$$\delta \approx 0.149 \times \frac{50 \times 0.030^3}{70\times10^{9} \times 4.22\times10^{-12}} = 0.149 \times \frac{1.35\times10^{-3}}{0.2954} = 6.8 \times 10^{-4}\,\text{m} = 0.68\,\text{mm}$$

A 0.68 mm distortion is significant for a precision part, so a thin-walled ring should be gripped over a wider arc (three or more contact points, or a full-contact cradle) or by internal support, not by two-point pinch. This is a formula for small deflections of an idealized ring, and it is a screening estimate only [Inference: real parts have stiffening features and boundary conditions].

---

### Structural and Dynamic Design of the Jaw

#### Stiffness and Strength

Model the jaw as a cantilever from the base-jaw interface. For a jaw of length $L$, section modulus, and second moment of area $I$, tip deflection and maximum bending stress under the tip force $F$:

$$\delta = \frac{F L^3}{3 E I}, \qquad \sigma_{max} = \frac{F L}{Z}, \qquad Z = \frac{I}{c}$$

For complex geometry, use finite element analysis with contact and realistic constraints. Include:

- **Stress concentrations** at fillets, holes, and steps (use radii of at least 1 to 2 mm where possible).
- **Fatigue**: at millions of cycles, apply endurance limits with surface finish, notch, and mean-stress corrections; aluminum lacks a true endurance limit, so assign a fatigue strength at the design life.
- **Torsion and off-axis loads** from offset centers of mass.

#### Deflection Budget

Jaw deflection consumes part of the accuracy budget. Allocate it:

$$e_{total} = \sqrt{e_{gripper}^2 + e_{mount}^2 + \delta_{jaw}^2 + e_{part}^2 + e_{wear}^2}$$

using root-sum-square for independent contributors or worst-case addition when required by the specification.

**Example**: Required part-position accuracy ±0.05 mm; gripper repeatability 0.02 mm; mount tolerance 0.015 mm; jaw deflection 0.02 mm; part-tolerance centering effect 0.02 mm; wear allowance 0.01 mm:

$$e_{RSS} = \sqrt{0.02^2 + 0.015^2 + 0.02^2 + 0.02^2 + 0.01^2} = \sqrt{0.0004 + 0.000225 + 0.0004 + 0.0004 + 0.0001} = \sqrt{0.001525} = 0.039\,\text{mm}$$

RSS is within ±0.05 mm, but the arithmetic sum (0.085 mm) is not, so the acceptance criterion (statistical vs. worst-case) must be agreed before the design is accepted.

#### Vibration

Fundamental natural frequency of a cantilever jaw with a tip mass, including one quarter of the jaw's own mass:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{3EI}{L^3 (m_t + 0.23\, m_{jaw})}}$$

Keep $f_n$ well above the excitation frequency content of the robot motion. If not, shorten the jaw, increase section depth, or add mass-efficient stiffening.

#### Mass Minimization

Jaw mass adds to the robot payload and the gripper guide load. Approaches:

- Pocket non-loaded regions and use ribs along load paths.
- Choose materials by specific stiffness $E/\rho$: aluminum, titanium, or carbon fiber composites for long reach.
- Use additive manufacturing for organic, topology-optimized shapes, then verify stiffness and anisotropy.
- Use lightweight inserts (plastic) on top of a stiff, lightweight body.

---

### Materials and Contact Surface Specification

#### Jaw Body Materials

| Material | Use | Notes |
| --- | --- | --- |
| Aluminum 6061-T6 / 7075-T6 | Default for general custom jaws | Light, machinable; anodize for wear and corrosion |
| Mild steel / 4140 / tool steels | High force, high temperature, wear-critical | Heavier; harden if contact is direct |
| Stainless steel | Food, medical, corrosive | Heavier; non-magnetic grades available |
| Titanium | Weight-critical, corrosive | Costly to machine |
| Engineering plastics (POM, nylon, PEEK, UHMW) | Non-marring, insulating, lightweight | Lower stiffness; creep and temperature limits |
| Carbon fiber laminates | Long reach, stiff-light | Anisotropic; edges need protection |
| 3D printed nylon (SLS/MJF), resin, or metal | Prototypes, low volume, complex geometry | Anisotropy, surface finish; verify strength |

#### Contact Pad and Insert Options

| Insert | Purpose |
| --- | --- |
| Polyurethane (Shore A 60 to 95) | Non-marring, higher friction, damping |
| Silicone or NBR elastomer | Very high friction, conformable; wear and contamination limit |
| POM / UHMW / PEEK | Non-marring, low-stick release, hygiene |
| Bronze or brass | Soft metal contact to protect ground steel surfaces |
| Serrated or knurled hardened steel | Bite into rough or unfinished surfaces |
| Carbide or diamond grit coated | Grip hard, smooth surfaces; wear resistant |
| Vulcanized rubber sheet | Cheap replaceable friction surface |

Specify insert hardness, thickness (thicker soft pads compress more and reduce positional stiffness), attachment (screws, adhesive, dovetail), and replacement interval. Match materials to environment (coolant, temperature, chemicals) using supplier compatibility data.

#### Surface Treatments

- Anodizing (hard anodize for aluminum), black oxide, nitriding, or hard chrome for steel jaws.
- PVD/DLC coatings for low friction or wear resistance.
- Media blasting or texturing for controlled friction.
- Avoid sharp edges on contact zones: break edges with small radii to prevent marking.

---

### Manufacturing Methods

| Method | Best For | Considerations |
| --- | --- | --- |
| CNC machining (milling, turning) | Precision, metals, high stiffness | Standard for production jaws; geometry limited by tooling access |
| Wire EDM | Hardened steel profiles, tight tolerance contours | Excellent for cradle profiles and inserts |
| Soft-jaw boring/profiling in place | Machine-tool chucks and grippers using blank jaws | Profile cut with the machine itself to match the actual gripper geometry, eliminating cumulative errors |
| Additive manufacturing (FDM, SLS, MJF, SLA, DMLS/SLM) | Prototypes, complex organic geometry, low volume | Anisotropy, surface roughness, lower stiffness in polymers; heat treatment and finishing for metals |
| Sheet metal / laser cut and bent | Simple, inexpensive brackets and fingers | Limited stiffness and precision |
| Casting/molding (polyurethane casting, injection molding) | High-volume inserts and pads | Tooling cost |
| Composite layup | Very lightweight, long reach | Specialist process |

**Design for manufacture (DFM) guidelines**:

- Dimension from the mounting datums (dowel holes and mounting face) so inspection matches function.
- Keep internal corner radii compatible with standard cutter sizes.
- Provide relief cuts and undercuts only where required.
- Specify tolerances only where functional (locating surfaces, dowel bores, contact profiles), and leave others general.
- Add inspection features (witness lines, gauge pin holes) that verify wear and position.

---

### Interface with the Gripper

#### Mounting and Location

- Use **two dowel pins** (or a dowel and a slot) at the gripper's specified locations, plus bolts clamped to specified torque, for repeatable relocation after removal.
- Ensure a **flat, perpendicular mounting face**. Tip error from mount misalignment is $\Delta x \approx L\,\theta$: for $L = 80\,\text{mm}$ and $\theta = 0.05° = 8.7\times10^{-4}\,\text{rad}$, the tip error is $0.07\,\text{mm}$.
- Use **thread locking or locking washers** for vibration environments and verify bolt preload from torque:

$$T = K \, d \, F_{preload}$$

with nut factor $K$ commonly in the range 0.15 to 0.25 depending on lubrication [Inference: use fastener manufacturer torque tables].

- Adhere to the gripper's maximum jaw mass and allowed offsets.

#### Quick-Change and Modularity

Quick-change jaw systems (dovetail, ball-lock, or precision pin-and-clamp) allow tool changes in seconds with repeatable position. They add height and mass and reduce stiffness at the interface, so their added compliance must enter the deflection budget.

**Modular strategy for part families**:

1. Identify common features across the family (shared grip diameter, flange width).
2. Create a **common jaw body** with an **exchangeable insert** carrying the part-specific profile.
3. Provide mechanical **keying or coding** so the wrong insert cannot be installed.
4. Define **adjustment range** (slots, shims) to accommodate variants without new jaws.
5. Consider **automatic finger change** by robot for high-mix cells.

#### Sensors and Utilities

- **Part-presence sensing**: inductive, optical, or air-gauge sensors in the jaw confirm the part is seated.
- **Position feedback**: gripper stroke sensors verify closing position, which also detects incorrect parts (a range window on closed position).
- **Blow-off or coolant-clearing channels**: air passages that clean the seating surface before or during grip.
- **Cable and hose routing**: strain relief, protected paths, and no snag points.

---

### Design Workflow

```mermaid
flowchart TD
    A[Collect part, process, and gripper data] --> B[Define datums, grip zones, keep-out zones]
    B --> C[Select grasp strategy: form closure with friction reserve]
    C --> D[Sketch jaw concepts: ledge, V, cradle, pins, pocket]
    D --> E[Compute grip force and load cases with safety factor]
    E --> F[Design jaw structure: material, section, mass]
    F --> G[Check stress, deflection, natural frequency, contact pressure]
    G --> H{Requirements met?}
    H -- No --> D
    H -- Yes --> I[Detail design: dowels, inserts, lead-in, sensors, DFM]
    I --> J[Prototype: machined or 3D printed]
    J --> K[Test: capture range, holding, positioning, release, wear]
    K --> L{Validated on real parts at speed?}
    L -- No --> D
    L -- Yes --> M[Release drawings, set grip force, define inspection and replacement plan]
```

---

### Illustration: Part-Specific Jaw Concepts

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="100%" role="img" aria-label="Custom jaw concepts for a flanged part (svg_diagram)">
<title>Custom Jaw Concept for a Flanged Shaft Part (svg_diagram)</title>
<rect x="0" y="0" width="900" height="430" fill="#ffffff" stroke="#999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial" font-size="18" font-weight="bold">Custom Jaw for a Flanged Shaft (svg_diagram)</text>


<text x="230" y="62" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Side view: ledge captures flange</text>


<rect x="120" y="170" width="220" height="40" fill="#f2e2c4" stroke="#8a5a00" stroke-width="2" />
<rect x="200" y="140" width="40" height="100" fill="#f2e2c4" stroke="#8a5a00" stroke-width="2" />
<text x="220" y="262" text-anchor="middle" font-family="Arial" font-size="11">flange (grip zone)</text>
<text x="130" y="160" font-family="Arial" font-size="11">keep-out journal</text>
<text x="270" y="160" font-family="Arial" font-size="11">keep-out thread</text>

<rect x="150" y="100" width="40" height="150" fill="#c9d6e8" stroke="#1f4e9c" stroke-width="2" />
<rect x="150" y="230" width="60" height="20" fill="#c9d6e8" stroke="#1f4e9c" stroke-width="2" />

<rect x="250" y="100" width="40" height="150" fill="#c9d6e8" stroke="#1f4e9c" stroke-width="2" />
<rect x="230" y="230" width="60" height="20" fill="#c9d6e8" stroke="#1f4e9c" stroke-width="2" />
<text x="170" y="92" text-anchor="middle" font-family="Arial" font-size="11">Jaw A</text>
<text x="270" y="92" text-anchor="middle" font-family="Arial" font-size="11">Jaw B</text>

<line x1="110" y1="120" x2="148" y2="120" stroke="#c00" stroke-width="3" marker-end="url(#cj)" />
<line x1="330" y1="120" x2="292" y2="120" stroke="#c00" stroke-width="3" marker-end="url(#cj)" />


<text x="680" y="62" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Top view: cradle with lead-in</text>

<circle cx="680" cy="190" r="45" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<path d="M560,110 L620,110 L640,150 Q650,190 640,230 L620,270 L560,270 Z" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<path d="M800,110 L740,110 L720,150 Q710,190 720,230 L740,270 L800,270 Z" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<text x="590" y="295" text-anchor="middle" font-family="Arial" font-size="11">lead-in chamfer</text>

<text x="770" y="295" text-anchor="middle" font-family="Arial" font-size="11">lead-in chamfer</text>

<text x="680" y="265" text-anchor="middle" font-family="Arial" font-size="11">cradle radius</text>

<line x1="530" y1="190" x2="558" y2="190" stroke="#c00" stroke-width="3" marker-end="url(#cj)" />

<line x1="830" y1="190" x2="802" y2="190" stroke="#c00" stroke-width="3" marker-end="url(#cj)" />


<rect x="60" y="340" width="20" height="14" fill="#c9d6e8" stroke="#1f4e9c" />
<text x="90" y="352" font-family="Arial" font-size="11">Custom jaw</text>
<rect x="200" y="340" width="20" height="14" fill="#f2e2c4" stroke="#8a5a00" />
<text x="230" y="352" font-family="Arial" font-size="11">Workpiece</text>
<line x1="340" y1="347" x2="370" y2="347" stroke="#c00" stroke-width="3" marker-end="url(#cj)" />
<text x="380" y="352" font-family="Arial" font-size="11">Closing motion</text>
<text x="450" y="395" text-anchor="middle" font-family="Arial" font-size="12">Ledges carry weight (form closure); cradle centers; chamfers add capture range</text>
</svg>

---

### Worked Example: Jaw Design for a Machined Flange Housing

**Part**: Aluminum die-cast housing, machined flange face. Mass 0.9 kg. Overall length 120 mm, flange outer diameter 64 mm ± 0.05, flange thickness 10 mm. Machined bore Ø22 H7 is the downstream datum for a press-fit operation. Cast surfaces have ±0.3 mm variation and visible parting lines. Surface is lightly oiled after machining.

**Process**: Robot picks the part from a machining fixture and places it on a press nest. Peak acceleration 5 m/s², lateral 3 m/s². Requirement: part located within ±0.05 mm relative to the gripper axis before placement, with no marks on the machined flange face or the bore.

**Step 1: Datums and zones.**

- Grip zone: flange OD (machined, Ø64) and flange back face (machined shoulder).
- Keep-out: bore, flange front face (sealing), cast surfaces (poor tolerance).
- Datum for placement: bore axis, indirectly referenced through the flange OD, whose concentricity to the bore is assumed to be 0.02 mm from the drawing [Inference: verify concentricity from the part drawing].

**Step 2: Grasp strategy.** Use a two-finger parallel gripper with V-cradle jaws contacting the flange OD along its machined 10 mm band, plus a ledge under the flange back face for form closure in the vertical direction. Hard-anodized aluminum jaw body with replaceable bronze inserts on the cradle to protect the machined surface.

**Step 3: V geometry.** Choose a 100° included V ($\alpha = 50°$, $\sin\alpha = 0.766$). Center shift from diameter tolerance (±0.05 mm, so $\Delta D = 0.10\,\text{mm}$):

$$\Delta h = \frac{0.10}{2 \times 0.766} = 0.065\,\text{mm}$$

This is within the ±0.05 mm target only partially (0.065 mm peak-to-peak means ±0.033 mm), so it consumes most of the budget. Check the release tendency: $\tan\alpha = 1.19 > \mu$ (0.15 to 0.3), so the part will not wedge-lock.

**Step 4: Load and force.**

Load case: vertical $(9.81 + 5) = 14.81\,\text{m/s}^2$, lateral $3\,\text{m/s}^2$. Resultant acceleration: $\sqrt{14.81^2 + 3^2} = 15.11\,\text{m/s}^2$; load $= 0.9 \times 15.11 = 13.6\,\text{N}$. The ledge takes the vertical component; the clamp resists lateral load. Bronze on oiled aluminum: assume $\mu = 0.1$, $\mu_{eff} = 0.1/0.766 = 0.13$ with V wedging (note, the lateral direction is across the V, resisted partly by geometry, so this is conservative). $S = 3$:

$$F_{G,min} = \frac{m a_{lat} S}{2 \mu_{eff}} = \frac{0.9 \times 3 \times 3}{2 \times 0.13} = \frac{8.1}{0.26} = 31\,\text{N}$$

Even a friction-only estimate for the full 13.6 N would be:

$$F_{G,min,friction} = \frac{13.6 \times 3}{2 \times 0.13} = 157\,\text{N}$$

The ledge reduces required clamp force by about 80%. Select a set force of 60 N per jaw, close to twice the lateral requirement, and limited to protect the flange from deformation.

**Step 5: Contact pressure.** Contact band 10 mm along the axis, and V-face normal force $N = F_G/(2\sin\alpha) = 60/1.532 = 39\,\text{N}$ per face. Using the Hertz line-contact formula with bronze ($E \approx 105\,\text{GPa}$, $\nu = 0.34$) on aluminum ($E = 70\,\text{GPa}$, $\nu = 0.33$), $R = 32\,\text{mm}$:

$$\frac{1}{E^*} = \frac{1-0.34^2}{105\times10^9} + \frac{1-0.33^2}{70\times10^9} = 8.42\times10^{-12} + 1.273\times10^{-11} = 2.115\times10^{-11}$$



$$E^* = 4.73\times10^{10}\,\text{Pa}$$



$$b = \sqrt{\frac{4 \times 39 \times 0.032}{\pi \times 0.010 \times 4.73\times10^{10}}} = \sqrt{\frac{4.99}{1.486\times10^{9}}} = \sqrt{3.36\times10^{-9}} = 5.8\times10^{-5}\,\text{m}$$



$$p_{max} = \frac{2 \times 39}{\pi \times 5.8\times10^{-5} \times 0.010} = \frac{78}{1.82\times10^{-6}} = 4.3\times10^{7}\,\text{Pa} \approx 43\,\text{MPa}$$

Peak contact pressure near 43 MPa is well below the yield strength of typical die-cast aluminum (order of 150 MPa or more) but might leave a faint mark on a cosmetic surface. Because the flange OD is a functional (non-cosmetic) surface, this is acceptable. If marking were unacceptable, replace bronze with POM or polyurethane and accept the lower positioning stiffness [Inference: marking thresholds depend on the surface specification].

**Step 6: Jaw structure.** Jaw length from base-jaw face to the V center $L = 55\,\text{mm}$, 7075 aluminum ($E = 71\,\text{GPa}$), section 22 mm wide × 10 mm thick (bending thickness):

$$I = \frac{0.022 \times 0.010^3}{12} = 1.83\times10^{-9}\,\text{m}^4$$



$$\delta = \frac{60 \times 0.055^3}{3 \times 71\times10^{9} \times 1.83\times10^{-9}} = \frac{9.98\times10^{-3}}{389.8} = 2.56\times10^{-5}\,\text{m} = 0.026\,\text{mm}$$

Stress $\sigma = \dfrac{6FL}{b h^2} = \dfrac{6 \times 60 \times 0.055}{0.022 \times 0.010^2} = 9.0\,\text{MPa}$. Deflection of 0.026 mm consumes a slice of the accuracy budget. Combined with the 0.033 mm half-range center shift, the RSS is:

$$e_{RSS} = \sqrt{0.033^2 + 0.026^2 + 0.02^2 + 0.015^2} = \sqrt{0.001089 + 0.000676 + 0.0004 + 0.000225} = 0.049\,\text{mm}$$

where 0.02 mm is gripper repeatability and 0.015 mm is mounting tolerance. This is marginal against ±0.05 mm. Options: increase jaw thickness to 12 mm (cuts deflection by a factor of about 1.7), narrow the V tolerance sensitivity with a larger $\alpha$ [note: larger $\alpha$ reduces $\Delta h$ per $\Delta D$ only when $\sin\alpha$ increases, which caps at 90°, i.e., a flat], or add a final fine-locating step at the press nest (for example a tapered lead-in pin into the bore). The team elects a fine-locating pin at the nest, since the accuracy budget is otherwise consumed by the gripper.

**Step 7: Lead-in and capture.** Presentation error from the machining fixture is ±0.3 mm and robot positioning error ±0.1 mm, so required capture is ±0.4 mm plus margin. Provide a 15° lead-in chamfer 5 mm high, giving $e_{capture} \approx 5 \tan 15° \times$ (per side, geometry-dependent) $\approx 1.3\,\text{mm}$, adequate with margin [Inference: simplified capture estimate].

**Step 8: Sensing and utilities.** Add a part-presence proximity sensor pointing at the flange back face, and an air channel that blows chips off the ledge before closing. Verify closed-position window: closed jaw position must lie within a range corresponding to the flange OD ±0.15 mm, otherwise flag "wrong part or misgrip".

**Step 9: Verification plan.**

- 500-cycle grip test at production acceleration with oiled parts.
- Drop and slip test: repeat with an artificial increase of acceleration to 1.5× to confirm margin.
- Measurement of part location repeatability with a CMM or dial gauge on the bore axis.
- Inspection of contact surface marks under magnification.
- Wear tracking on bronze inserts over 100,000 cycles; define replacement at 0.1 mm wear.

**Conclusion**: The jaw combines a ledge (form closure for weight), a V-cradle (self-centering), replaceable bronze inserts (surface protection), a lead-in (capture range), and sensing (verification). The force required from the gripper falls from about 157 N (friction-only) to about 31 N (with ledge), and the locating budget forces a decision to add fine location at the place station rather than rely only on the gripper.

---

### Testing, Validation, and Iteration

#### Prototyping

- **3D printed (SLS nylon, MJF, resin, or metal)** or **soft aluminum** prototypes verify geometry, clearances, and access quickly and cheaply.
- Use **actual production parts**, including worst-case parts (largest, smallest, dirtiest, most cast variation).
- Verify functionality at **production speed and acceleration**.

#### Test Matrix

| Test | Method | Pass Criterion (example) |
| --- | --- | --- |
| Static hold | Apply increasing pull force to the held part; record slip force | Slip force at least 2× to 3× the maximum process load |
| Dynamic hold | Run the robot program at 100% to 150% of production acceleration for N cycles | No slip, no drop, no marking |
| Capture range | Present the part with offsets and tilts up to the specified maximum | Successful grasp across the whole range |
| Location repeatability | Measure the part position after grasp with a gauge or vision | Within the accuracy budget (for example ±0.05 mm) |
| Part damage | Inspect surfaces and features after many cycles | No visible or measurable damage |
| Release | Confirm clean release; check for sticking or dragging | Reliable release at open command |
| Contamination | Repeat with oil, coolant, chips, dust | Retains hold and location |
| Wear and life | Long cycle test; measure insert wear, dowel wear, fastener loosening | Stays within limits for planned interval |
| Thermal | Test at maximum and minimum expected temperature | Grasp and location preserved |
| Failure mode | Power loss or air loss during hold | Defined and safe behavior |

#### Statistical Validation

For safety-critical or high-volume grasps, evaluate grasp reliability statistically. If a test of $N$ trials has zero failures, the lower bound of reliability at confidence level $C$ is approximately:

$$R_{lower} = (1 - C)^{1/N}$$

**Example**: 300 consecutive successful grasps give $R_{lower} = 0.05^{1/300} = 0.990$ at 95% confidence, meaning the true success rate is at least about 99.0% with 95% confidence. Demonstrating 99.99% at the same confidence would need roughly 30,000 zero-failure trials, so validation effort should match the consequence of failure.

---

### Wear, Maintenance, and Lifecycle

- **Replaceable inserts** protect the jaw body and simplify maintenance; specify replacement criteria (wear depth, visual condition, loss of friction).
- **Inspection schedule**: check contact surfaces, dowel fit, fastener torque, and closed-position window periodically; log observations.
- **Wear drift**: as inserts wear, the closed position shifts; compare against the closed-position window to detect wear, and use it to trigger maintenance.
- **Spares and version control**: keep drawing revisions tied to jaw serial numbers; store spare jaws and inserts.
- **Cleaning**: remove chips and residues from contact surfaces, air channels, and sensor faces.

---

### Common Pitfalls

- Designing to the nominal part and ignoring tolerance, casting variation, and contamination.
- Relying on friction alone when a ledge or pocket would provide form closure.
- Excessive jaw length or mass, leading to force derating, deflection, and vibration.
- Over-constrained rigid contacts that distort parts or give unpredictable location.
- Marking or deforming thin-walled or finished surfaces due to small contact areas.
- No capture range, requiring impractically accurate part presentation.
- Missing dowels or poor mounting geometry, causing location shifts after jaw changes.
- Neglecting release: parts sticking to elastomer pads or wedged in V grooves.
- Skipping sensors and closed-position monitoring, so mispicks or wrong parts go unnoticed.
- Choosing an insert material without checking compatibility with coolant, oil, or temperature.
- Not planning for wear, so accuracy degrades gradually between inspections.
- Skipping testing with real parts at production speed.

---

### Emerging Practices

- **Topology optimization and generative design** combined with additive manufacturing produce lightweight jaws with integrated channels, sensor pockets, and compliant regions.
- **Automated jaw configuration**: parametric CAD templates that generate jaw geometry from a part model and grasp definition, reducing engineering time for part families.
- **Simulation-driven validation**: finite element and multibody simulation of grasp stability, contact pressure, and dynamic hold before prototyping [Inference: fidelity varies with friction modeling accuracy].
- **Vision-guided adaptive gripping**: cameras adjust approach and jaw opening to part variation, reducing the required capture range.
- **Smart jaws**: embedded force, tactile, and proximity sensors, RFID-identified jaw sets, and wear monitoring integrated into the control system.
- **Robot-changed modular fingers** that support high-mix, low-volume production with no manual changeover.

---

**Related Topics**

- Finger design principles and contact geometry
- Grip force calculation and gripper sizing
- Quick-change jaw and finger systems
- Soft jaw machining and in-place boring for chucks and grippers
- Contact pad materials, coatings, and friction characterization
- Form closure and force closure grasp theory
- Additive manufacturing of gripper jaws and topology optimization
- Tolerance analysis and GD&T for grasp location
- Sensor-integrated jaws and grasp verification
- Part-family and modular tooling strategies for high-mix cells