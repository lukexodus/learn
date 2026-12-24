## Origami and Kirigami Gripper Structures


### Overview

**Origami** structures get their shape and motion from folding a thin sheet along creases. **Kirigami** adds *cuts* to the folds, so the sheet can open, stretch, buckle, or form out-of-plane features that folding alone cannot make. In soft and compliant grippers, both are used as *structural* design tools. The pattern of creases and cuts sets the kinematics, stiffness, and shape change, so the gripper's behavior is largely encoded in a flat sheet.

**Key Points**

- Origami converts a 2D sheet into a 3D mechanism. Its motion is governed by crease geometry (which creases fold, by how much, and in what sequence), not by the material alone.
- Kirigami cuts remove constraints, which lowers in-plane stiffness by orders of magnitude and allows buckling-driven 3D texture, large stretch, and shape morphing.
- Grippers use these structures for **compact packing and deployment**, **single-input multi-joint actuation**, **tunable and anisotropic stiffness**, **bistability**, **low-cost planar fabrication**, and **surface texture (friction)**.
- Main design trade-offs are crease fatigue, low payload (thin sheets), sealing for pneumatic versions, and the difficulty of predicting non-rigid (panel-bending) behavior.

### Why Folding and Cutting Suit Grippers

| Benefit | Mechanism | Gripper relevance |
| --- | --- | --- |
| Single-DOF or few-DOF motion | Rigid-foldable patterns have kinematic constraints that link many creases | One tendon or one vacuum port closes the whole gripper |
| Compact storage | Flat-to-folded volume change | Grippers that fit through small openings, then expand |
| Anisotropy | Folds stiffen one direction and soften another | Stiff in the grasp direction, compliant for conformability |
| Programmable stiffness | Crease spring constant, fold angle, panel thickness | Stiffness varies with configuration (stiffness changes as folding proceeds) |
| Bistability or multistability | Snap-through between folded states | Energy-efficient hold without continuous power |
| Planar manufacturing | Laser cutting and laminate stacking | Low-cost, rapid prototyping, scalable |
| Surface texture (kirigami) | Cut-induced pop-out features | Anisotropic friction and improved grip on smooth objects |

### Illustration: Crease Patterns and Cut Patterns

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" role="img" font-family="sans-serif" font-size="12">

<title>Origami Crease Pattern vs Kirigami Cut Pattern (svg_diagram)</title>

<text x="320" y="20" text-anchor="middle" font-weight="bold">Origami Crease Pattern vs Kirigami Cut Pattern (svg_diagram)</text>

<text x="150" y="48" text-anchor="middle">Origami: degree-4 vertex (folds only)</text>

<rect x="50" y="60" width="200" height="160" fill="none" stroke="#555" />

<line x1="50" y1="140" x2="250" y2="140" stroke="`#b03030`" stroke-width="2.5" />

<line x1="150" y1="60" x2="150" y2="140" stroke="`#2f5fa5`" stroke-width="2.5" stroke-dasharray="7 4" />

<line x1="150" y1="140" x2="100" y2="220" stroke="`#b03030`" stroke-width="2.5" />

<line x1="150" y1="140" x2="200" y2="220" stroke="`#b03030`" stroke-width="2.5" />

<text x="150" y="245" text-anchor="middle">Solid = mountain, dashed = valley</text>

<text x="150" y="262" text-anchor="middle">Maekawa: |M − V| = 2 at each vertex</text>

<text x="490" y="48" text-anchor="middle">Kirigami: staggered slits (folds + cuts)</text>

<rect x="390" y="60" width="200" height="160" fill="none" stroke="#555" />

<line x1="410" y1="90" x2="480" y2="90" stroke="#222" stroke-width="3" />

<line x1="500" y1="90" x2="570" y2="90" stroke="#222" stroke-width="3" />

<line x1="430" y1="125" x2="520" y2="125" stroke="#222" stroke-width="3" />

<line x1="540" y1="125" x2="575" y2="125" stroke="#222" stroke-width="3" />

<line x1="410" y1="160" x2="480" y2="160" stroke="#222" stroke-width="3" />

<line x1="500" y1="160" x2="570" y2="160" stroke="#222" stroke-width="3" />

<line x1="430" y1="195" x2="520" y2="195" stroke="#222" stroke-width="3" />

<line x1="540" y1="195" x2="575" y2="195" stroke="#222" stroke-width="3" />

<text x="490" y="245" text-anchor="middle">Thick lines = cuts; ligaments between cuts</text>

<text x="490" y="262" text-anchor="middle">Stretch → ligaments buckle out of plane</text>

</svg>

### Foundations of Origami Mechanics

#### Crease Types and Vertex Rules

A **vertex** is a point where creases meet. For a **flat-foldable** vertex (one that can fold flat without the sheet stretching), two classical rules apply.

**Maekawa's theorem**: the numbers of mountain ($N_M$) and valley ($N_V$) creases differ by exactly two.

$$N_M-N_V=\pm 2$$

**Kawasaki's theorem**: the sector angles $\alpha_i$ around the vertex, taken in order, have alternating sums equal to $\pi$.

$$\sum_{i\ \mathrm{odd}}\alpha_i=\sum_{i\ \mathrm{even}}\alpha_i=\pi$$

These are necessary conditions for local flat-foldability of a single vertex. Global flat-foldability of an entire pattern also depends on layer ordering and is a harder problem.

#### Rigid Origami and Degrees of Freedom

In **rigid origami**, panels are treated as rigid plates and creases as ideal hinges, so all motion happens at the creases. A Maxwell-type counting estimate for the number of degrees of freedom is:

$$\mathrm{DOF}\approx n_c-3\,n_v$$

where $n_c$ is the number of interior creases (each contributing one fold angle) and $n_v$ is the number of interior vertices (each contributing three closure constraints). A generic degree-4 vertex gives $4-3=1$ DOF, which is why the Miura-ori and waterbomb families are single-DOF mechanisms. [Inference: this count assumes independent constraints; special flat-foldable patterns can have more DOF than the count predicts, and the flat state itself is singular.]

#### Non-Rigid Behavior and Crease Stiffness

Real gripper sheets are not rigid. Panels bend and creases behave like finite-width hinges with torsional stiffness. A common first-order model treats each crease as a torsional spring:

$$M=k_f(\theta-\theta_0)$$

where $\theta_0$ is the rest (unstressed) fold angle. For a crease modeled as a thin hinge region of width $\ell_h$, thickness $t$, length $L_c$, modulus $E$, and Poisson's ratio $\nu$:

$$k_f\approx\frac{E\,t^3}{12(1-\nu^2)\,\ell_h}\,L_c$$

[Inference: a thin-hinge approximation. Real creases show plastic set, hysteresis, and fatigue, so measure $k_f$ experimentally for the chosen material and fold history.]

The total elastic energy of the structure in a given configuration is:

$$U=\sum_i\tfrac{1}{2}k_i(\theta_i-\theta_{0,i})^2$$

Equilibrium under actuation follows the principle of virtual work. For a tendon with tension $T$ and shortening $\delta s$:

$$T\,\delta s=\sum_i M_i\,\delta\theta_i$$

For a vacuum-driven origami bellows with differential pressure $\Delta P$ and enclosed volume $V$ changing with axial displacement $x$, the ideal pneumatic force is:

$$F\approx\Delta P\left|\frac{dV}{dx}\right|-F_{elastic}$$

where $F_{elastic}$ is the restoring force from crease springs and skin. [Inference: neglects skin stretching, friction, and leakage.]

#### Modeling Approaches

| Model | Fidelity | Use |
| --- | --- | --- |
| Rigid-origami kinematics (rotation matrices at hinges) | Low, fast | Folding path, DOF, interference check |
| Torsional-spring crease model | Low to medium | Actuation force, stiffness, bistability screening |
| Bar-and-hinge model | Medium | Panel stretching, shearing, and bending in addition to folding; global behavior of large patterns |
| Finite element analysis (shell elements) | High, slow | Stress concentration, buckling, contact, kirigami ligaments |
| Experimental calibration | Ground truth | Crease stiffness, hysteresis, pressure-force curves |

Open-source tools used in the community include origami simulators based on bar-and-hinge formulations and dedicated rigid-origami design software. Check each tool's current documentation, since capabilities change over time.

### Foundations of Kirigami Mechanics

Cuts remove load paths. A sheet with parallel slits behaves as arrays of **ligaments** (narrow strips between cuts). Under tension, ligaments rotate and bend. If they cannot accommodate the rotation in-plane, they **buckle out of plane**, producing 3D features.

**Bending-dominated stiffness scaling.** For ligaments of width $w$ and length $\ell$ that deform mainly by bending, the effective in-plane modulus relative to the uncut sheet scales as:

$$\frac{E_{eff}}{E}\sim\left(\frac{w}{\ell}\right)^3$$

[Inference: a scaling law from beam theory, not a precise prediction. Actual values depend on the cut layout and boundary conditions.]

**Characteristic behavior of stretched kirigami sheets**

1. A low-stiffness, large-stretch regime while ligaments rotate and bend.
2. An out-of-plane buckling transition in many patterns, producing pop-up texture.
3. Strain stiffening when ligaments straighten and carry load axially, which gives a J-shaped stress-strain curve.

This gives the designer a built-in "soft first, then stiff" response, which is useful for gentle contact followed by load-bearing.

### Pattern Families Used in Grippers

| Pattern | Type | Key behavior | Typical gripper use |
| --- | --- | --- | --- |
| Miura-ori | Origami | Single-DOF planar fold, in-plane expansion and contraction | Foldable fingers, deployable pads |
| Yoshimura / cylindrical | Origami | Axial contraction with radial change | Vacuum or pneumatic bellows, contraction actuators |
| Waterbomb | Origami | Radial collapse around a center | Enveloping and ball-shaped grippers |
| Kresling | Origami | Coupled axial contraction and twist, can be bistable | Twisting and bistable actuators and grippers |
| Twisted tower | Origami | Stackable twist and contract modules | Telescoping or multi-stage fingers |
| Square twist, flasher | Origami | Rotational closure | Iris-like or aperture-style grippers |
| Sarrus-style folds | Origami | Straight-line motion from folded linkages | Linear gripper jaws |
| Pop-up laminates | Origami and kirigami | Planar-fabricated 3D linkages | Micro grippers, thin tweezers |
| Parallel-slit and brick kirigami | Kirigami | Stretchable, buckling skin | Friction pads, conformable grip surfaces |
| Kirigami shells | Kirigami | Cut thin shells that snap or curl | Wrapping and enveloping grasps |

### Gripper Architectures

#### Vacuum-Driven Origami Grippers

A flexible skeleton with an origami fold pattern is sealed in an airtight skin. Evacuating the interior makes the ambient pressure collapse the structure *along its predefined fold pattern*, with the folds directing the deformation. Waterbomb-type "ball" grippers and Yoshimura-type bellows have been demonstrated this way. They are simple (a single port), lightweight, and can wrap around irregular objects.

#### Tendon-Driven Folded Fingers

A finger built from folded panels with creases acting as hinges. A tendon routed along the finger closes it, and crease springs return it. Because the crease stiffness is designed, the finger's bending profile (which segment bends first) can be tuned by varying crease geometry. This is a compact underactuated architecture.

#### Origami Fingers With Stiffness-Tunable Joints

Creases are replaced or supplemented by joints whose stiffness can be switched, for example by thermally switched materials. The gripper can then select its grasp mode (which joints bend) and its compliance on demand. [Unverified: representative of reported research, such as adjustable-stiffness origami grippers; verify details in the original publications.]

#### Kresling and Bistable Grippers

Kresling modules combine axial contraction with twisting and can be bistable. A small trigger moves the module between two stable states, so the gripper can hold a grasp without continuous power. Chaining modules gives multi-position articulation. Bistability requires careful geometry control, as the energy barrier depends on the crease angles.

#### Kirigami Shell and Skin Grippers

- **Kirigami shells**: patterned thin shells that conform to objects and close around them from a simple input.
- **Kirigami skins and pads**: cut sheets whose ligaments pop out when stretched, creating scale-like features. These give **direction-dependent friction** (high resistance in one sliding direction, low in the other), which helps grip smooth objects without high clamping force.

#### Pop-Up Laminate and Self-Folding Grippers

Layered laminates (rigid layers, flexible hinge layers, and adhesive) are cut flat, then folded or popped up into a 3D gripper. Self-folding versions use embedded shape-memory or thermally responsive layers to fold themselves when heated. These are well suited to millimeter-scale and micro grippers, and to rapid prototyping.

#### Origami Muscle-Style Actuators

Contracting skeleton-and-skin actuators with origami fold patterns generate large contraction ratios under vacuum, and can be used directly as gripper fingers, pulling elements, or hinge actuators.

### Actuation Strategies

| Strategy | Principle | Strength | Limitation |
| --- | --- | --- | --- |
| Vacuum or pneumatic | Pressure difference drives the fold pattern | Simple, many folds from one input | Needs sealed skin and a pressure source |
| Tendon | Cable tension drives folding | Precise, direct | Friction, routing complexity |
| Shape memory alloy / polymer | Heat-triggered fold or unfold | Self-folding, compact | Slow cooling, energy cost |
| Magnetic | Embedded magnets or magnetic particles in panels | Untethered, remote | Weak forces, field source required |
| Electrostatic / dielectric | Electrostatic force closes or folds panels | Fast, low profile | High voltage |
| Motor on hinge | Direct hinge drive | Strong, controllable | Adds rigid hardware, loses softness |
| Mechanical trigger (snap) | Bistable transition | Zero holding power | Requires energy-barrier tuning |

### Materials and Fabrication

**Materials**

- Thin polymer films (PET, polyimide, Mylar), paper and cardstock, fabric, thermoplastic polyurethane (TPU), and thin metal foils.
- Elastomer skins (silicone, TPU film) for airtight pneumatic or vacuum versions.
- Stiff panels (fiberglass, carbon-fiber, or plastic sheets) with flexible hinge layers for laminate designs.
- Shape memory polymer or alloy layers for self-folding.

**Fabrication methods**

- Laser cutting, die cutting, or blade cutting of flat sheets, with perforation or partial-depth scoring for creases.
- Laminate stacking with adhesive layers, then folding.
- Heat sealing and thermoforming to set crease angles or seal skins.
- 3D printing (flexible filaments, multi-material prints) with printed living hinges.
- Molding of elastomer skins over folded skeletons.

**Process notes**

- Crease behavior depends heavily on the **crease-forming process** (perforated, scored, thinned, pre-creased, or heat-set). Document the process, because it affects $k_f$ and fatigue life.
- Hinge thickness relative to panel thickness controls how well the structure behaves as a rigid-panel mechanism.
- Alignment of laminate layers sets the accuracy of the kinematics.

### Stiffness, Bistability, and Compliance Design

- **Configuration-dependent stiffness**: stiffness changes as folds close, because the geometry changes the lever arms and load paths. Designers can exploit this by making the gripper softer near open and stiffer near closed.
- **Anisotropy**: fold orientation and cut layout create directions that are stiff versus compliant.
- **Crease tuning**: thicker or narrower hinges raise $k_f$, and wider hinges or perforations lower it.
- **Bistability**: occurs when the energy landscape $U(\theta)$ has two local minima. Kresling and certain waterbomb or kirigami designs show this. The barrier height must be above the disturbance load expected in operation but low enough for the available actuator to trigger a transition.
- **Switchable stiffness**: combine with thermal, jamming, or other stiffness-switching elements when a wide range is needed.

### Design Workflow

```mermaid
flowchart TD
    A[Define grasp requirements: object size, mass, fragility, stroke] --> B[Select pattern family]
    B --> C[Choose actuation: vacuum, tendon, SMA, bistable]
    C --> D[Parametrize geometry: panel sizes, sector angles, cut lengths]
    D --> E[Check flat-foldability and DOF: Maekawa, Kawasaki, counting]
    E --> F[Simulate: rigid kinematics, spring model, bar-and-hinge, FEA]
    F --> G{Meets force, stroke, stiffness targets?}
    G -- No --> D
    G -- Yes --> H[Select material and crease process]
    H --> I[Fabricate flat sheet and assemble]
    I --> J[Characterize: crease stiffness, force vs stroke, cycle life]
    J --> K{Experiment matches model?}
    K -- No --> L[Calibrate model, adjust hinge or cut parameters]
    L --> D
    K -- Yes --> M[Integrate with sensing and control]
```

### Worked Example: Folded Finger and Kirigami Scaling

The script estimates the crease stiffness of a thin PET hinge, the tendon force needed to bend a six-crease folded finger, the kirigami stiffness scaling, and a flat-foldability check for single vertices.

**Example**

```python
import math

def crease_stiffness(E, t, hinge_w, crease_len, nu=0.0):
    """Torsional stiffness (N*m/rad) of a thin-sheet crease modeled as a finite-width hinge."""
    return E * t**3 / (12.0 * (1.0 - nu**2) * hinge_w) * crease_len

def tendon_finger(n, k, h, theta):
    """n identical creases, tendon offset h from each hinge axis, each hinge bent by theta."""
    T = k * theta / h              # M = T*h = k*theta at each hinge
    stroke = n * h * theta         # small-offset approximation
    energy = 0.5 * n * k * theta**2
    return T, stroke, energy

def kirigami_modulus_ratio(w, l):
    """Bending-dominated in-plane stiffness knockdown scaling (w: ligament width, l: ligament length)."""
    return (w / l) ** 3

def check_flat_foldable_vertex(angles_deg, creases, tol=1e-6):
    """Kawasaki: alternating sector angles sum to 180 deg. Maekawa: |M - V| = 2."""
    alt = sum(a if i % 2 == 0 else -a for i, a in enumerate(angles_deg))
    kawasaki = abs(alt) < tol
    maekawa = abs(creases.count("M") - creases.count("V")) == 2
    return kawasaki, maekawa

if __name__ == "__main__":
    k = crease_stiffness(E=3.5e9, t=0.1e-3, hinge_w=1e-3, crease_len=20e-3, nu=0.38)
    print(f"Crease stiffness k      : {k:.3e} N*m/rad")
    T, s, U = tendon_finger(n=6, k=k, h=3e-3, theta=math.radians(30))
    print(f"Tendon tension T        : {T:.3f} N")
    print(f"Tendon stroke           : {s*1e3:.1f} mm")
    print(f"Stored elastic energy   : {U*1e3:.2f} mJ")
    print(f"Kirigami stiffness ratio: {kirigami_modulus_ratio(1.0, 10.0):.1e}")
    print("Vertex [90,90,90,90]   MVMM:", check_flat_foldable_vertex([90,90,90,90], list("MVMM")))
    print("Vertex [60,120,120,60] MMMV:", check_flat_foldable_vertex([60,120,120,60], list("MMMV")))
    print("Vertex [80,100,80,100] MVMV:", check_flat_foldable_vertex([80,100,80,100], list("MVMV")))
```

**Output**

```text
Crease stiffness k      : 6.818e-03 N*m/rad
Tendon tension T        : 1.190 N
Tendon stroke           : 9.4 mm
Stored elastic energy   : 5.61 mJ
Kirigami stiffness ratio: 1.0e-03
Vertex [90,90,90,90]   MVMM: (True, True)
Vertex [60,120,120,60] MMMV: (True, True)
Vertex [80,100,80,100] MVMV: (False, False)
```

The tendon model assumes each hinge bends equally and that the tendon offset $h$ is constant, so it ignores friction, panel bending, and geometry change. Treat the results as design-stage estimates. The two checks in each tuple are (Kawasaki, Maekawa). The third vertex fails both: its alternating angle sum is not zero, and a 2-mountain, 2-valley assignment breaks Maekawa's rule.

### Characterization and Testing

- **Crease torque-angle test**: bend a single crease on a fixture and record $M(\theta)$, including loading and unloading to quantify hysteresis and permanent set.
- **Force-stroke curves**: measure tendon force or pressure-force output across the full folding stroke, in both directions.
- **Grasp tests**: holding force, pull-out force, and payload-to-weight ratio with objects of various shape, size, and surface.
- **Stiffness mapping**: indentation or cantilever tests at several fold configurations.
- **Cycle life**: repeated fold-unfold cycles to find crease fatigue, delamination, and seal failures.
- **Friction tests for kirigami skins**: sliding resistance in each direction, versus strain.
- **Digital image correlation or motion capture**: for buckling patterns and fold angles.

### Failure Modes and Mitigations

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Crease fatigue or cracking | Repeated bending at a sharp crease | Wider hinges, tougher films, lower fold angles, use of hinge layers |
| Permanent set | Plastic deformation at crease | Select elastic hinge material, heat-set the rest angle |
| Panel buckling or warping | Panels too thin or too long | Stiffen panels, reduce panel size, add ribs |
| Self-collision or interference | Thickness not accounted for in the geometry | Thickness-accommodating designs, offset hinges |
| Leakage | Pinholes or seal peeling (pneumatic versions) | Better film, seal geometry, redundancy, leak checks |
| Delamination | Weak laminate adhesion | Surface treatment, appropriate adhesive, bonded area |
| Unwanted bistability or lock-up | Energy landscape mismatch | Adjust sector angles, add restoring springs |
| Kirigami tearing at cut tips | Stress concentration | Rounded cut ends, stress-relief holes |
| Poor repeatability | Variation in crease forming | Controlled crease process, quality checks |

### Applications

- Grasping delicate or irregular items in logistics, food handling, and agriculture.
- Compact, deployable grippers for tight-access tasks such as pipe inspection, inspection through narrow openings, and space systems.
- Micro grippers for assembling or handling small parts, built from pop-up laminates.
- Low-cost, disposable, or sterile single-use end-effectors.
- Wearable and assistive grasping aids using folded, lightweight structures.
- Surface-texture gripper pads based on kirigami skins for smooth or slippery objects.

### Limitations and Open Challenges

- **Payload**: thin sheets limit force. Reinforcement or hybrid rigid-soft designs are often required.
- **Modeling**: real folding is not rigid, and crease behavior is history-dependent. Predictive models usually need calibration.
- **Durability**: crease and cut-tip fatigue limit life compared with conventional hinged mechanisms.
- **Sealing and integration**: airtight skins add stiffness and complexity.
- **Scaling**: folding becomes difficult at very small scale (thickness effects) and cut features become harder to control.
- **Control and sensing**: embedding sensors in folded structures is an active research area.

**Conclusion**

Origami and kirigami give soft grippers a way to encode motion, stiffness, and surface behavior in a flat sheet. Folds set the kinematics and compliance, such as single-input closing, configuration-dependent stiffness, and bistable holding. Cuts give large stretch, tunable stiffness, and friction texture. Successful designs pair a pattern whose flat-foldability and degrees of freedom have been checked with a material and crease process that suit the loads and cycle life, and then calibrate models against measured crease and force data.

**Representative Literature**

[Unverified: listed from memory, so confirm titles, authors, and years in the original publications.]

- Li et al., "Fluid-driven origami-inspired artificial muscles," PNAS (2017).
- Li et al., vacuum-driven origami "magic-ball" soft gripper, ICRA (2019).
- Firouzeh and Paik, origami gripper with adjustable stiffness joints, IEEE/ASME Transactions on Mechatronics (2017).
- Felton et al., "A method for building self-folding machines," Science (2014).
- Rafsanjani and Bertoldi, "Buckling-induced kirigami," Physical Review Letters (2017).
- Rafsanjani et al., "Kirigami skins make a simple soft actuator crawl," Science Robotics (2018).
- Yang et al., "Grasping with kirigami shells," Science Robotics (2021).
- Schenk and Guest, "Geometry of Miura-folded metamaterials," PNAS (2013).

### Related Topics

**Related Topics**

- Rigid-foldable origami kinematics and thickness accommodation
- Bar-and-hinge and finite element modeling of folded structures
- Kresling, waterbomb, and Yoshimura pattern design
- Bistable and multistable mechanisms for energy-efficient holding
- Pop-up laminate and smart composite microstructure fabrication
- Self-folding materials and shape-memory-driven folding
- Kirigami metamaterials and buckling-induced 3D structures
- Variable stiffness mechanisms in origami joints
- Vacuum and pneumatic soft actuation
- Embedded sensing for folded and cut structures