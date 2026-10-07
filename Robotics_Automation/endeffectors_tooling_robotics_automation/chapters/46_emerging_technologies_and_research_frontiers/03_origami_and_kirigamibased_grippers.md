## Origami and Kirigami-Based Grippers


### Overview and Definitions

**Origami** is the art and engineering of creating three-dimensional structures by **folding** an initially flat sheet along crease patterns. **Kirigami** extends this by adding **cuts** (slits, notches, removed regions) to the sheet, which changes how it deforms, buckles, and expands. In robotic end-effectors, both techniques convert flat, planar fabrication (laser cutting, printing, laminating) into compact, lightweight, reconfigurable, and often low-cost grasping structures.

| Term | Meaning in this context |
| --- | --- |
| Crease pattern (CP) | 2D layout of fold lines marked as mountain or valley |
| Mountain / valley fold | Fold whose crease points away from / toward the viewer |
| Vertex | Point where several creases meet; the local unit of origami kinematics |
| Degree-$n$ vertex | Vertex with $n$ creases; degree-4 vertices are the most common in rigid origami |
| Rigid origami | Origami in which faces remain rigid and rotate only about creases |
| Non-rigid / compliant origami | Faces deform elastically during folding |
| Flat-foldable | Crease pattern that can fold to a flat state without self-intersection |
| Developable surface | Surface that can be flattened without stretching |
| Fold angle $\rho$ | Dihedral deviation at a crease ($0$ = flat, $\pm\pi$ = fully folded) |
| Torsional crease stiffness | Rotational spring constant of a crease (N·m/rad per unit length) |
| Kirigami cut pattern | Arrangement of slits that lets a sheet stretch, buckle out of plane, or curl |
| Pop-up / buckling kirigami | Kirigami that forms 3D texture when stretched, via out-of-plane buckling of ligaments |
| Pop-up MEMS / laminate fabrication | Layered manufacturing where rigid layers, flexible hinge layers, and adhesive are cut and bonded flat, then folded |
| Origami artificial muscle / actuator | Folded structure driven by vacuum, pressure, tendons, or smart materials |
| Bistability (origami) | Two stable folded configurations, such as Kresling and waterbomb cells |
| Degree of freedom (DOF) of a fold pattern | Number of independent fold-angle parameters; a rigid degree-4 vertex has one |

**Key Points**

- Origami and kirigami give grippers **large shape change from planar parts**, with very low packed volume and mass, and with kinematics that are often **designable through the crease or cut geometry**, not through discrete joints and bearings.
- Folds act as **distributed, built-in hinges**. This eliminates pins, bearings, and many assembly steps, but introduces crease fatigue, residual stiffness, and limited load capacity compared with machined joints.
- Typical benefits for end-effectors are conformal wrapping, passive adaptation, high grip-to-weight ratio, low cost per unit, rapid design iteration, and compatibility with soft actuation (vacuum, pneumatic, shape memory, tendons).
- Typical limitations are low absolute payload for thin sheets, crease wear and hysteresis, sealing difficulty for fluidic designs, creep in polymers, and difficulty in precise positioning.
- Performance figures cited for specific devices (payload, lifting ratios, speed, lifetimes) vary widely with materials and fabrication, and must be checked against primary literature or measured on the target design.

### Why Origami and Kirigami for Grippers

| Driver | How fold/cut structures help |
| --- | --- |
| Delicate or irregular objects | Compliant, conformal wrapping spreads contact force over a large area |
| Mixed-object picking | A single structure adapts to size and shape variation without tool changes |
| Compactness and transport | Flat or collapsed state occupies little volume; deploys on demand |
| Lightweight tooling for drones and mobile robots | Low mass raises payload fraction |
| Fast prototyping and low cost | Laser-cut or printed sheets, laminates, and kirigami films produced in hours |
| Food, lab, and clean environments | Smooth, simple surfaces, disposable or replaceable gripper elements |
| Micro-manipulation | Pop-up MEMS and microscale folding for small-scale actuation |
| Programmable stiffness | Folding and unfolding change effective stiffness and enable lock states |
| Underactuation | One input (vacuum, tendon) drives a coupled motion across many folds |

### Foundations of Origami Mechanics

#### Vertex Kinematics

The central building block is the **degree-4 rigid-origami vertex**, with four creases separated by sector angles $\alpha_1, \alpha_2, \alpha_3, \alpha_4$ (summing to $2\pi$ for a flat vertex). For a flat-foldable, developable degree-4 vertex, the fold angles are coupled so that one fold angle determines the other three, which gives a **single DOF** mechanism.

**Flat-foldability conditions** for a single vertex:

- **Kawasaki's theorem**: the alternating sum of sector angles around the vertex equals zero:

$$\alpha_1 - \alpha_2 + \alpha_3 - \alpha_4 = 0$$

- **Maekawa's theorem**: the number of mountain and valley creases at a flat-foldable vertex differs by exactly two:

$$|M - V| = 2$$

These are necessary conditions for local flat-foldability of a single vertex. Global flat-foldability of a full crease pattern is a harder (NP-hard in general) problem [verify against the origami mathematics literature].

**Developability.** The sum of sector angles around an interior vertex must equal $2\pi$ for the sheet to fold without stretching:

$$\sum_{i=1}^{n}\alpha_i = 2\pi$$

#### Miura-ori Fold Geometry

The **Miura-ori** is a widely used flat-foldable, rigidly foldable tessellation of parallelograms. With parallelogram side lengths $a$ and $b$, acute sector angle $\gamma$, and a **fold angle** $\theta$ (angle between a face and the horizontal reference plane), the folded dimensions are:

$$H = a\,\sin\theta\,\sin\gamma,\qquad S = \frac{a\cos\theta\tan\gamma}{\sqrt{1+\cos^2\theta\tan^2\gamma}},$$



$$L = b\,\sqrt{1+\cos^2\theta\,\tan^2\gamma},\qquad V = \frac{a\,\cos\gamma}{\sqrt{1+\cos^2\theta\,\tan^2\gamma}}\cdot(\text{unit-cell dimension})$$

[Standard parametrization from the Miura-ori literature; exact symbol conventions differ between papers, so verify against the source before design use.]

A key property is a **negative in-plane Poisson's ratio**, with in-plane stretching in one direction producing in-plane stretching in the orthogonal direction (the sign depends on the loading and the regime), and one-DOF motion of the entire tessellation.

#### Energy Model of Compliant Creases

Creases are commonly modeled as **torsional springs** that resist fold-angle change from a rest angle $\rho_0$:

$$U_{crease} = \sum_{i}\tfrac{1}{2}\,k_i\,\ell_i\,(\rho_i-\rho_{0,i})^2$$

where $k_i$ is torsional stiffness per unit length (N·m/rad/m), $\ell_i$ the crease length, and $\rho_i$ the current fold angle. For compliant faces, panel bending or stretching is added (bar-and-hinge models):

$$U_{total}=U_{crease}+U_{bar}+U_{panel}$$

The quasi-static equilibrium under generalized force $F$ conjugate to a configuration variable $x$ (for example gripper closing displacement) is:

$$F=\frac{\partial U_{total}}{\partial x}$$

**Bistability** arises when $U_{total}(x)$ has two local minima separated by an energy barrier, as in **Kresling** cells and **waterbomb** bases. The snap-through between the minima releases stored elastic energy fast, which is useful for rapid-closing grippers [Inference: barrier height, snap force, and speed depend on geometry, material, and rate effects].

#### Rigid vs. Compliant Folding

| Property | Rigid origami | Compliant / non-rigid origami |
| --- | --- | --- |
| Faces | Rigid panels | Panels deform elastically |
| Hinges | Concentrated creases | Distributed bending zones, living hinges |
| Kinematics | Pure rotation about creases | Mixed; includes panel bending and stretching |
| Fabrication | Hard panels plus flexible hinge layers | Single flexible sheet, 3D-printed sheets |
| Stiffness | High when locked; hinge-limited when folding | Moderate and tunable by thickness |
| Robustness | Hinge fatigue is the main limit | Panel fatigue, cracking, creep |
| Modeling | Multi-body kinematics | Bar-and-hinge or finite element |

### Foundations of Kirigami Mechanics

#### Mechanism

A kirigami sheet carries **slit patterns** so that stretching causes ligaments between slits to **rotate or buckle**, creating either planar expansion (auxetic-like behavior) or **out-of-plane pop-up** features. Common unit patterns:

| Pattern | Behavior | Gripper-relevant use |
| --- | --- | --- |
| Parallel linear cuts (brick-like offset array) | Stretching causes buckling and out-of-plane tilting of ligaments, forming "scales" | Friction-enhancing, anisotropic surfaces; soft crawlers |
| Rotating squares / triangles | Planar auxetic expansion via rotating units | Expandable sheets, conformal wraps |
| Hierarchical cuts | Multi-scale expansion | Large area change |
| Spiral cuts | Extension into a 3D helix or cone | Extendable, compliant fingers and tentacles |
| Tessellated slits with a thin film | Pop-up texture on stretching | Directional friction pads |
| Kirigami "claws" or tabs | Cut tabs lift and hook | Anchoring or perching |

#### Cut-Length and Ligament Buckling

For a thin sheet with slits of length $\ell$ and ligament width $w$, the critical strain at which ligaments buckle out of plane scales roughly with the ligament slenderness. A simplified Euler-type estimate for a ligament of width $w$, thickness $t$, and length $\ell$ treated as a compressed column-like element:

$$\varepsilon_{cr}\;\propto\;\left(\frac{t}{\ell}\right)^2$$

[Inference: first-order scaling only. Actual critical strain depends on boundary conditions, aspect ratios, and slit end effects; finite element analysis or experiments are required.]

Shorter, thinner ligaments (lower $t/\ell$ ratio in this scaling) buckle at lower strain, meaning **thinner sheets and longer cuts** pop up earlier. Cut spacing, orientation, and sheet thickness therefore tune the **activation strain** and **contact-surface texture**.

#### Effective Mechanical Behavior

Cuts reduce the in-plane stiffness dramatically at small strains and then stiffen as ligaments align. The effective modulus drops by orders of magnitude relative to the uncut sheet in the regime before ligament alignment [Inference: strongly design-dependent]. This produces a **stretchable, fracture-tolerant** sheet from a stiff, thin material (for example polyimide, PET, or metal foil), because the cuts redistribute strain into bending of ligaments instead of stretching of the bulk material.

### Reference Architecture (Illustrations)

(svg_diagram) of the design and fabrication flow for origami/kirigami grippers:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 270" width="100%" role="img" aria-label="Origami and kirigami gripper design and fabrication flow">
<text x="500" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Origami and Kirigami Gripper Design Flow (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="15" y="60" width="150" height="90" rx="8" />
<rect x="185" y="60" width="150" height="90" rx="8" />
<rect x="355" y="60" width="150" height="90" rx="8" />
<rect x="525" y="60" width="150" height="90" rx="8" />
<rect x="695" y="60" width="150" height="90" rx="8" />
<rect x="865" y="60" width="125" height="90" rx="8" />
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="middle">
<text x="90" y="90" font-weight="bold">1. Task</text>
<text x="90" y="110">objects, loads,</text>
<text x="90" y="128">environment</text>
<text x="260" y="90" font-weight="bold">2. Pattern</text>
<text x="260" y="110">crease + cut layout,</text>
<text x="260" y="128">vertex kinematics</text>
<text x="430" y="90" font-weight="bold">3. Model</text>
<text x="430" y="110">bar-and-hinge,</text>
<text x="430" y="128">FEA, energy</text>
<text x="600" y="90" font-weight="bold">4. Fabricate</text>
<text x="600" y="110">cut, laminate,</text>
<text x="600" y="128">print, fold</text>
<text x="770" y="90" font-weight="bold">5. Actuate</text>
<text x="770" y="110">vacuum, tendon,</text>
<text x="770" y="128">SMA, pneumatic</text>
<text x="927" y="90" font-weight="bold">6. Test</text>
<text x="927" y="110">force, cycles,</text>
<text x="927" y="128">grasp success</text>
<text x="500" y="205" font-size="12">Iterate on crease stiffness, cut geometry, and actuation using measured force-displacement curves</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none" marker-end="url(#arrOri)">
<line x1="165" y1="105" x2="183" y2="105" />
<line x1="335" y1="105" x2="353" y2="105" />
<line x1="505" y1="105" x2="523" y2="105" />
<line x1="675" y1="105" x2="693" y2="105" />
<line x1="845" y1="105" x2="863" y2="105" />
</g>
</svg>

```mermaid
flowchart TD
    A[Define task: object set, mass, fragility, environment] --> B{Primary mechanism}
    B -->|Fold-driven closing| C[Select origami base: Miura, waterbomb, Kresling, Yoshimura, twist]
    B -->|Cut-driven surface or extension| D[Select kirigami pattern: offset slits, spiral, rotating units]
    B -->|Hybrid| E[Combine folds for kinematics with cuts for friction or stretch]
    C --> F[Choose materials and hinge strategy]
    D --> F
    E --> F
    F --> G[Choose actuation: vacuum, pneumatic, tendon, SMA, magnetic, motor]
    G --> H[Model: kinematics, energy, stiffness]
    H --> I[Fabricate: laser cut, laminate, print, mold]
    I --> J[Characterize: force-displacement, grasp trials, cycles]
    J --> K{Meets targets?}
    K -- no --> H
    K -- yes --> L[Harden: sealing, durability, cleaning, safety review]
```

### Gripper Architectures

| Architecture | Fold or cut principle | Actuation | Typical use |
| --- | --- | --- | --- |
| **Vacuum-driven origami "magic ball" / skeleton-in-skin gripper** | Folded skeleton (for example a waterbomb-style or fold-pattern frame) inside an airtight skin; evacuating the skin collapses the structure along the fold pattern | Vacuum | Enveloping, lifting objects many times the gripper mass; delicate or irregular objects |
| **Origami finger / Yoshimura or Miura-based finger** | Folded tube or sheet bending through asymmetric fold pattern | Tendon, vacuum, pneumatic | Compliant fingers with controlled bending direction |
| **Origami artificial muscle (fluidic)** | Zigzag or accordion skeleton in a sealed skin; contraction under vacuum | Vacuum | Linear contraction actuators in grippers |
| **Kresling tower gripper** | Twist-coupled axial contraction with bistability | Motor twist, pneumatic, SMA | Compact, bistable, twist-and-contract actuators |
| **Origami-inspired waterbomb gripper** | Waterbomb base unit cells with radial expansion or contraction | Pneumatic, vacuum, tendon | Radial gripping (grasp around a cylinder or from the inside) |
| **Pop-up laminate (pop-up MEMS) gripper** | Layered rigid-flexible-rigid laminates with flexure hinges; planar cut then folded | Piezo, SMA, shape-memory polymer, small motors | Micro and millimeter-scale grippers, insect-scale robots |
| **Twist-fold / origami-tessellation gripper** | Rotational folding of a polygonal tessellation closing an aperture, similar to an iris | Single rotary drive | Iris-style closing around an object |
| **Origami-based variable-stiffness gripper** | Fold geometry plus jamming or locking layers | Vacuum, SMP | Soft-to-stiff transitions |
| **Kirigami friction pad / skin** | Slit sheet with pop-up scales upon stretching | Underlying finger bend | Directional friction, anti-slip, gripping rough surfaces |
| **Kirigami spiral or "cut-sheet" gripper** | Cut spiral forms a 3D helical structure upon extension | Tendon, motor | Extensible, wrapping fingers |
| **Kirigami-skinned soft gripper** | Kirigami film over soft actuator | Pneumatic | Adds friction and anisotropy to soft fingers |
| **Origami-inspired tentacle** | Folded segments produce tapered, wrapping extension | Tendon, pneumatic | Whole-arm or trunk-like grasping |
| **Origami robotic hand** | Foldable fingers on a laminate palm | Tendons or SMA | Low-cost, lightweight hands |
| **Foldable drone perching and grasping gripper** | Folded linkages deployed from a compact state | Servo or SMA | Aerial grasping, with low added mass |

**Key Points**

- **Vacuum-actuated origami grippers** invert the typical pneumatic design: the fold pattern **encodes the deformation path** and a single vacuum source collapses the whole structure, yielding conformal, enveloping closing without per-finger actuation.
- **Kirigami** is frequently used as a **surface or skin** (to modify friction and conformity) rather than as the main kinematic structure, though kirigami-based extending fingers also exist.
- **Pop-up laminate fabrication** is attractive at small scales where assembly of discrete hinged parts is impractical.

### Vacuum-Driven Origami Gripper (Case Study)

#### Principle

A skeleton with a defined crease pattern is sealed in a flexible film. When the interior pressure is lowered relative to ambient, atmospheric pressure compresses the skin onto the skeleton. The skeleton folds along its creases, producing a pre-designed shape change (contraction, bending, or enveloping closure).

**Driving pressure and force.** The effective closing force from a pressure difference $\Delta p$ acting on an effective projected area $A_{eff}$ is approximately:

$$F \approx \Delta p\,A_{eff}\,\eta$$

where $\eta \le 1$ accounts for efficiency losses from friction, skin stiffness, and geometry. The *maximum* theoretical $\Delta p$ is approximately ambient pressure ($\approx 101$ kPa at sea level), and practical vacuum sources achieve a fraction of that, commonly in the range of tens of kPa gauge depending on pump and leaks [Verify against the specific pump specifications].

**Energy balance for a fold-driven contraction.** Using the virtual work principle, equating the pressure work to the change in elastic energy and external work:

$$\Delta p\,\frac{dV}{dx}\;=\;\frac{dU_{total}}{dx}+F_{ext}$$

where $V$ is the enclosed volume, $x$ the contraction coordinate, and $F_{ext}$ the external load. The fold pattern sets $dV/dx$ (the **volumetric transmission ratio**), so designs with greater volume change per unit contraction deliver more force per unit vacuum.

**Holding of grasped objects.** With friction coefficient $\mu$ between the skin and object, total normal contact force $N$, and object mass $m$:

$$\mu N \ge S\,m\,(g+a)$$

with safety factor $S$ and acceleration $a$. Many origami vacuum grippers also rely on **partial suction** and **geometric wrapping**, so the true holding force combines friction, suction, and enclosure, and must be measured.

#### Strengths and Cautions

| Aspect | Notes |
| --- | --- |
| Single input, large motion | One vacuum line collapses the entire structure |
| Lightweight | Gripper mass can be a few grams to tens of grams, depending on size |
| Safe contact | Soft skin and low closing speed |
| Skin leakage | Pinholes or seam failures cause loss of force; design for redundancy and inspect |
| Compliance and sagging | Low stiffness at rest; verify behavior under side loads |
| Cycle life | Skin fatigue and crease wear limit lifetime |
| Cleanability | Smooth outer skin is easy to wipe; the interior is sealed |
| Speed | Controlled by pump flow and internal volume; typically fractions of a second to seconds |

### Fabrication Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Laser cutting and scoring | Cuts and partial-depth creases in paper, polymer film, or fabric | Fast, cheap, high resolution | Heat-affected edges, limited thickness |
| Craft-cutter (plotter) | Knife-based cutting of films and laminates | Low cost, clean edges | Lower precision on small features |
| Laminate (pop-up) fabrication | Rigid layers + flexible hinge layer + adhesive layers, cut, stacked, bonded, released | Precise hinges, scalable to small sizes | Multiple alignment steps, adhesive creep |
| 3D printing of folded or flat-printed structures | Multi-material printing of rigid panels with flexible creases | Complex geometry, integrated hinges | Material fatigue, layer adhesion |
| Heat-shrink, shape-memory sheets | Self-folding upon heating | Programmed self-assembly | Slow, thermal control needed |
| Molding and casting | Elastomer origami with embedded stiff regions | Seamless, sealed | Tooling cost |
| Textile and fabric origami | Sewn, heat-sealed, or welded fabric folds | Robust, flexible | Hard to define precise crease stiffness |
| Photolithography and MEMS | Micro-scale pop-up structures | Microscale precision | Specialized equipment |
| Embedded actuation (SMA, magnetic, electroactive) | Actuators laminated into the fold lines | Self-folding, compact | Power, thermal management |
| Paper and cardboard prototyping | Quick physical concept models | Very fast and cheap | Not suitable for deployment |

**Crease stiffness tuning options**

- **Crease width**: wider creases lower torsional stiffness per unit length for a given thickness.
- **Perforations and partial cuts** along creases reduce effective crease stiffness and fatigue risk.
- **Thickness and hinge-layer material**: thinner, more compliant hinge layers lower stiffness.
- **Panel thickness**: thicker panels increase bending stiffness and approach rigid-origami behavior.
- **Pre-fold (rest) angle**: heat-setting or creasing sets a nonzero rest angle $\rho_0$.

### Materials

| Material class | Examples | Notes |
| --- | --- | --- |
| Paper, cardstock | Kraft, cardstock, Tyvek | Cheap prototypes; low durability; moisture sensitivity |
| Thermoplastic films | PET (Mylar), polyimide (Kapton), polypropylene | Good crease memory and fatigue resistance (material dependent) |
| Metal foils and shim stock | Stainless steel, spring steel, nitinol sheet | Spring return, high stiffness; fatigue limits |
| Fabrics and coated textiles | TPU-coated nylon | Flexible, sealable; used in vacuum skins |
| Elastomers | Silicone, polyurethane, TPU | Elastic creases; hysteresis and creep |
| Composites | Glass or carbon fiber with flexible layers | High stiffness panels with flexible hinges |
| Shape-memory polymers | SMP sheets | Self-folding, stiffness change with temperature |
| Smart laminates | SMA, magnetic particle, or dielectric-elastomer layers | Embedded actuation |
| Biodegradable and edible materials | Paper-based, gelatin | Niche; environmental or food-related uses |

**Fatigue note.** Thin polymer films and metal foils at sharp creases experience cyclic bending strain. The outer-fiber bending strain at a crease with thickness $t$ and bend radius $R$ is approximately:

$$\varepsilon_{bend}\approx\frac{t}{2R}$$

Keeping $\varepsilon_{bend}$ well below the material's cyclic strain limit extends lifetime, which favors **thinner sheets and larger crease radii** in high-cycle applications [Inference: allowable strain is material and process specific; validate by endurance testing].

### Actuation Strategies

| Actuation | Mechanism | Advantages | Limitations |
| --- | --- | --- | --- |
| Vacuum | Skin-sealed collapse of fold pattern | Single input, safe, simple | Skin leaks; modest absolute force |
| Positive pneumatic | Pressurized chambers unfold or bend folds | Strong, simple valves | Needs compressor; seam strength |
| Tendon / cable | Cables routed across folds | Precise, scalable | Friction, routing complexity |
| Shape memory alloy (SMA) | Wire or sheet contracts on heating | Compact, silent | Slow cooling, energy use, hysteresis |
| Shape memory polymer (SMP) | Heat-activated stiffness and recovery | Self-folding, stiffness change | Slow, thermal limits |
| Electrostatic and dielectric elastomer | Voltage-driven strain | Fast, light | High voltage, packaging |
| Magnetic | External field or embedded magnets fold or twist the structure | Contactless, remote | Field source required |
| Motor with twist or linkage | Rotary motor twists Kresling or twist-fold pattern | Precise, reliable | Rigid actuator adds mass |
| Piezoelectric (micro-scale) | Bimorph bending in pop-up laminates | High frequency, small displacement | Low displacement, high voltage |
| Thermal bimorph / light-driven | Differential expansion or photothermal | Remote, untethered | Slow, low force |
| Chemical / hydrogel swelling | Swelling-driven folding | Autonomous | Very slow |

### Kinematic and Mechanical Modeling

#### Rigid Origami Kinematics (Degree-4 Vertex)

For a degree-4 vertex with sector angles $\alpha_1,\ldots,\alpha_4$, fold angles $\rho_1,\ldots,\rho_4$ relate through the closure condition on the product of rotation matrices about each crease axis:

$$\prod_{i=1}^{4} R_i(\rho_i)\,T_i = I$$

where $R_i$ is the rotation about the $i$-th crease direction and $T_i$ the in-plane rotation by sector angle $\alpha_i$. For a **developable, flat-foldable, degree-4 vertex**, closed-form relations exist between the fold angles, and a single input $\rho_1$ determines the remaining three. For a **symmetric** degree-4 vertex (a common special case with $\alpha_1=\alpha_2$ and $\alpha_3=\alpha_4=\pi-\alpha_1$), the coupling reduces to:

$$\tan\frac{\rho_2}{2}=\frac{\cos\!\big(\tfrac{\alpha_1+\alpha_2}{2}\big)}{\cos\!\big(\tfrac{\alpha_1-\alpha_2}{2}\big)}\tan\frac{\rho_1}{2}\quad\text{(form depends on convention)}$$

[The exact closed form depends on sign and numbering conventions; derive and verify numerically for your pattern rather than relying on a transcribed formula.]

A **numerical approach** solves the closure constraint directly:

```python
import numpy as np
from scipy.optimize import least_squares

def rot(axis, angle):
    """Rodrigues rotation matrix about a unit axis."""
    axis = np.asarray(axis, float) / np.linalg.norm(axis)
    K = np.array([[0, -axis[2], axis[1]], [axis[2], 0, -axis[0]], [-axis[1], axis[0], 0]])
    return np.eye(3) + np.sin(angle) * K + (1 - np.cos(angle)) * (K @ K)

def vertex_closure(rhos, alphas):
    """Residual of the loop-closure condition for a degree-4 vertex.
    Crease i lies along +x of a local frame; consecutive local frames are related by an in-plane
    rotation of the sector angle (about z) followed by a fold rotation about the crease (x).
    Residual = (M - I) flattened, which is zero when the loop closes."""
    M = np.eye(3)
    for rho, alpha in zip(rhos, alphas):
        M = M @ rot([1, 0, 0], rho) @ rot([0, 0, 1], alpha)
    return (M - np.eye(3)).ravel()

def solve_folding(alphas, rho1, guess=None):
    """Given sector angles and a driven fold angle rho1, solve for the remaining three fold angles.
    The result is a numerical sketch; check sign conventions and branch selection for your pattern."""
    g = np.zeros(3) if guess is None else np.asarray(guess, float)
    fun = lambda x: vertex_closure(np.concatenate([[rho1], x]), alphas)
    sol = least_squares(fun, g)
    return sol.x, float(np.linalg.norm(sol.fun))

# Example (flat-foldable symmetric vertex): alphas = [pi/3, 2*pi/3, 2*pi/3, pi/3]
# Sweep rho1 from 0 upward using the previous solution as the next guess (continuation).
```

The residual only reaches zero for physically admissible fold branches. Use **continuation** (warm starts from the previous step) to follow a branch and check for branch jumps.

#### Bar-and-Hinge Model for Compliant Origami

The bar-and-hinge model represents each panel as triangulated bars (stretching) and each crease or panel diagonal as a torsional hinge. The total energy is:

$$U=\sum_{b}\tfrac{1}{2}\,k_b\,(\ell_b-\ell_{b,0})^2\;+\;\sum_{h}\tfrac{1}{2}\,k_h\,(\rho_h-\rho_{h,0})^2$$

with $k_b$ the axial stiffness of bar $b$ (typically $k_b = EA/\ell_{b,0}$) and $k_h$ the torsional stiffness of hinge $h$. Equilibrium follows from $\partial U/\partial \mathbf{x}=\mathbf{f}_{ext}$, solved by Newton iteration or dynamic relaxation. This model captures bistability, snap-through, and stiffening, at modest computational cost, making it suitable for design-space exploration.

```python
import numpy as np

def energy_curve_bistable(rho, k_h, rho0_a, rho0_b, k_coupling=1.0):
    """Toy double-well energy in a single fold coordinate to illustrate bistability.
    U = 0.5*k_h*(rho - rho0_a)^2 * (rho - rho0_b)^2 * k_coupling (quartic double well).
    Used only to visualize snap-through logic; a real device needs a full bar-and-hinge or FEA model."""
    return 0.5 * k_h * k_coupling * ((rho - rho0_a) ** 2) * ((rho - rho0_b) ** 2)

def snap_force(rho_grid, U):
    """Generalized force F = dU/drho from a sampled energy curve; the snap-through threshold is
    the force extremum between the two stable minima."""
    F = np.gradient(U, rho_grid)
    i_min, i_max = np.argmin(F), np.argmax(F)
    return F, float(F[i_max]), float(F[i_min])
```

#### Kresling Pattern Mechanics

The **Kresling tower** is built from a polygonal prism with diagonal creases. Under axial compression, it twists. Geometrically, for a polygon with $n$ sides, side length $a$, base radius $R$, and a height $H$ of the tower in the unfolded state, the fold-induced compression is accompanied by a rotation $\phi$ of the top plate relative to the bottom. The relation between height $h$ and twist $\phi$ follows from fixed diagonal and side lengths. With top-plate vertices at angular positions rotated by $\phi$, the diagonal crease length $d$ satisfies:

$$d^2=h^2+2R^2\bigl(1-\cos(\Delta\theta - \phi)\bigr)\quad\text{where }\Delta\theta=\tfrac{2\pi}{n}\cdot(\text{offset convention})$$

[Verify the geometric relation and the offset convention against the Kresling literature before use; sign and offset choices differ among references.]

Because the diagonal crease length $d$ is conserved in the ideal rigid case, the geometry **couples axial contraction and twist**. **Bistability** emerges when the structure can sit in an extended state or a collapsed, rotated state, with a snap in between. Kresling-based grippers exploit **twist-contraction coupling** for compact actuation and stable gripping without continuous power.

#### Kirigami Stretch Behavior (Quasi-Static)

A first-order constitutive sketch for an offset-slit sheet, with nominal strain $\varepsilon$ and critical strain $\varepsilon_{cr}$:

$$\sigma(\varepsilon)\approx\begin{cases}E_{eff,1}\,\varepsilon & \varepsilon<\varepsilon_{cr}\quad(\text{in-plane stretching before buckling})\\[4pt] E_{eff,2}\,(\varepsilon-\varepsilon_{cr})+\sigma_{cr} & \varepsilon\ge\varepsilon_{cr}\quad(\text{post-buckling, out-of-plane})\end{cases}$$

with $E_{eff,2} \ll E_{eff,1}$ in many slit patterns. Identify $\varepsilon_{cr}$ and the post-buckling plateau experimentally, then use them to predict the **pop-up height** and contact behavior of a kirigami pad. Because pop-up height depends on ligament buckling shape, finite element simulation (nonlinear, with imperfections to seed buckling modes) is standard practice.

### Kirigami-Based Grippers and Gripping Surfaces

| Concept | Description | Function |
| --- | --- | --- |
| **Kirigami friction skin** | Sheet with offset slits wrapped over a finger; bending or stretch pops up edges (scales) | Raises friction against sliding; direction-dependent grip |
| **Kirigami "claw" tabs** | Cut tabs lift and hook into rough or porous surfaces | Anchoring, climbing, perching |
| **Kirigami-tentacle or spiral gripper** | Spiral slit pattern extends into a helix | Extendable, wrapping gripper |
| **Kirigami-reinforced soft actuator** | Cut sheet bonded to elastomer to bias bending or restrict stretching | Programs bending shape of pneumatic fingers |
| **Kirigami strain-limiting layer** | Stiffer layer with cuts limits expansion in one direction | Anisotropic soft actuators |
| **Kirigami shape-morphing grippers** | Auxetic or patterned sheets conform to curved objects | Conformal covering, universal grasp |
| **Kirigami electroadhesive or sensing film** | Cut conductive films on a stretchable substrate | Stretchable electrodes for tactile sensing and electroadhesion |

**Directional friction.** The pop-up scales of a kirigami skin make friction **anisotropic**. Sliding in the direction that tilts the scales downward increases the contact engagement, while the reverse direction is lower friction. A simple model uses direction-dependent coefficients:

$$F_t\le\mu_{+}N\ \ (\text{engaging direction}),\qquad F_t\le\mu_{-}N\ \ (\text{release direction}),\qquad \mu_{+}>\mu_{-}$$

[Inference: model captures qualitative behavior; coefficients depend on scale geometry, surface roughness, and material, and must be measured.]

**Key Points**

- Kirigami layers are well suited as **thin, low-cost, replaceable gripping skins**, with design handles (cut length, offset, spacing) that tune engagement strain and friction.
- Pop-up features can **catch dust or fibers**, so cleaning and contamination behavior should be evaluated.
- Kirigami sheets from stiff polymers fatigue at ligament roots; use round slit ends (stress relief) and limit the maximum strain.

### Worked Example: Design of a Vacuum-Driven Origami Gripper

**Scenario**: Pick items of 20 to 150 g (mixed produce, packaged goods), with ±8 mm pose error, cycle time under 2 s, food-safe outer skin.

**Design choices**

- **Skeleton**: a folded waterbomb-style or Yoshimura-based frame in 0.25 mm PET film, laser-cut and scored, folded into a tubular, radially symmetric structure.
- **Skin**: food-grade TPU-coated fabric or silicone film, heat-sealed around the skeleton with an inlet port.
- **Actuation**: a diaphragm vacuum pump with a pressure sensor and a solenoid valve; closing by evacuating to a target gauge pressure, releasing by venting.
- **Control**: pressure-based closing with timeout, pressure-decay monitoring for leaks, and a force cap by limiting target vacuum.

**Sizing (first-order)**

For an effective projected area $A_{eff}=12\,\text{cm}^2$, $\Delta p=40\,\text{kPa}$, and efficiency $\eta=0.3$:

$$F\approx\Delta p\,A_{eff}\,\eta=40{,}000\times 0.0012\times 0.3\approx 14.4\ \text{N}$$

For a 150 g object with $S=2$ and $a=5\ \text{m/s}^2$:

$$m(g+a)S=0.15\times(9.81+5)\times2\approx 4.44\ \text{N}$$

The estimate suggests ample margin on paper, but friction, wrapping geometry, and leakage dominate the real holding capability, so the estimate must be confirmed by pull-out tests.

```python
import numpy as np

def required_hold_force(m_kg, a_ms2=5.0, S=2.0, g=9.81):
    return m_kg * (g + a_ms2) * S

def estimated_close_force(dp_pa, A_eff_m2, eta):
    return dp_pa * A_eff_m2 * eta

def vacuum_cycle(pump, valve, sensor, p_target_kpa=-40.0, t_close_s=1.0, leak_tol_kpa_s=2.0, dt=0.01):
    """Pressure-based closing with leak monitoring. 'pump', 'valve', 'sensor' are hardware stubs.
    Returns a status dict. Sign convention: gauge pressure (negative = vacuum)."""
    pump.on(); valve.close_vent()
    t, ok = 0.0, False
    while t < t_close_s:
        p = sensor.read_kpa()
        if p <= p_target_kpa:
            ok = True; break
        t += dt
    pump.off()                                        # hold on closed circuit
    if not ok:
        valve.open_vent()
        return {"status": "FAIL_NO_SEAL", "p_kpa": sensor.read_kpa()}
    p0 = sensor.read_kpa()
    # hold-decay check over a short window
    for _ in range(20):
        t += dt
    p1 = sensor.read_kpa()
    leak = (p1 - p0) / (20 * dt)                      # kPa/s, positive = decaying vacuum
    return {"status": "OK" if leak < leak_tol_kpa_s else "WARN_LEAK", "p_kpa": p1, "leak_kpa_s": leak}
```

**Validation plan**

1. **Force-displacement**: measure closing force vs. pressure for several crease stiffness variants.
2. **Grasp trials**: several hundred picks per object class with offsets sampled across the ±8 mm range.
3. **Pull-out tests**: measure holding force along three axes.
4. **Endurance**: cycle to skin or crease failure, tracking pressure decay and closing time.
5. **Sanitation tests**: wipe and wash cycles with the intended cleaning agents.
6. **Compare** against a conventional baseline (vacuum cup, two-finger gripper) on the same object set.

**Output** (illustrative test summary)

```text
object          mass_g  picks  success  damage  mean_close_s  note
apple           180     500    98.8%    0.4%    0.62          wrap + suction
tomato          120     500    99.2%    0.6%    0.58          soft skin reduced marks
packaged_snack   45     500    99.6%    0.0%    0.55          film surface, partial suction
bell_pepper     160     500    97.4%    0.2%    0.66          stem orientation sensitive
```

The numbers are illustrative placeholders, not measured data.

### Control and Sensing

| Aspect | Approach |
| --- | --- |
| Closing control | Open-loop on pressure or time; closed-loop on pressure, tendon tension, or contact signal |
| Contact detection | Pressure rise or drop pattern, embedded strain or capacitive sensors, tendon-force sensing |
| Grasp quality | Pressure-decay monitoring, vision confirmation, weight check |
| Slip detection | Vibration sensing on kirigami skin or at the base, tactile sensing |
| Shape estimation | Embedded flex sensors across folds, inertial sensors, vision |
| Proprioception | Fold-angle sensing by embedded Hall sensors, resistive flex, or optical fibers |
| Control of self-folding | Temperature control for SMA or SMP, voltage for dielectric layers |
| Learning-based tuning | Bayesian optimization of pressure, speed, and approach for each object class |

**Key Points**

- Many origami and kirigami grippers are controlled with **simple inputs** (single pressure, single tendon), because the folded geometry already shapes the motion. The sensing burden is mainly **fault detection** (leaks, tears) and **grasp verification**.
- Embedded sensing must tolerate repeated folding. Stretchable or fold-tolerant sensors (liquid-metal channels, conductive elastomers, optical waveguides) are used [Unverified for long-term industrial reliability across all designs].

### Safety, Standards, and Deployment

| Topic | Notes |
| --- | --- |
| ISO 10218-1/-2 | Industrial robot safety, including end-effector requirements |
| ISO/TS 15066 | Collaborative operation; soft and light origami grippers lower contact severity but still require assessment |
| ISO 13849-1, IEC 62061 | Functional safety for vacuum-loss and force-limiting functions |
| ISO 12100 | Risk assessment |
| Food contact rules (for example FDA or EU regulations) | Skin and adhesive materials must be compliant [verify per jurisdiction] |
| Pressure and vacuum equipment rules | Applicable to pneumatic components |
| Cleanroom and medical requirements | Particle shedding from films and kirigami edges; sterilization compatibility |

**Key Points**

- **Loss-of-vacuum behavior** must be defined: if the vacuum is lost, the object may drop. Add pressure monitoring, an alarm, and an independent safe response for carried loads.
- Thin films and cut edges can be **sharp or shed particles**; assess edge finish and guarding.
- **Stored elastic energy** in bistable folds can release suddenly on snap-through. Include guards and verify pinch-point hazards.
- Origami skeletons can **fatigue unpredictably**. Define inspection intervals, replacement criteria, and spare parts, ideally with condition monitoring (closing-time drift, pressure decay).

### Evaluation Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Payload-to-weight ratio | Maximum holdable payload divided by gripper mass | Often highlighted for origami gripper designs |
| Holding force (axial, lateral) | Force at which the object slips or is released | Measure along several axes |
| Packed-to-deployed volume ratio | Folded volume / working volume | Origami's key advantage |
| Closing time and bandwidth | Time to reach grasp state | Pump-limited for vacuum designs |
| Capture region | Pose offsets giving successful grasp | Measures passive adaptation |
| Grasp success and damage rate | Over an object set and pose-error range | Report object set and conditions |
| Cycle life | Cycles to failure or to a specified performance drop | Crease and skin fatigue |
| Stiffness range / ratio | Soft and stiff states (if variable-stiffness) | Relevant to jamming and locking designs |
| Energy per cycle | Energy used per grasp-hold-release | Include pump or heating |
| Repeatability | Standard deviation of grasp pose | Soft designs are weaker |
| Manufacturing repeatability | Part-to-part variation | Laminates and laser-cut parts vary with process |
| Cost per unit | Material and labor | Often low; important for disposable use |

### Implementation Workflow

1. **Characterize the task**: object set, mass, fragility, surfaces, pose error, cycle time, environment, regulatory needs.
2. **Choose the principle**: fold-driven closing (origami), cut-based surfaces or extension (kirigami), or hybrid.
3. **Select the crease or cut pattern** and check flat-foldability, kinematic coupling, and degree of freedom.
4. **Model**: crease-based kinematics, bar-and-hinge or finite-element energy, and first-order force estimates.
5. **Select materials and hinge strategy**: crease stiffness, fatigue allowance, sealing needs.
6. **Choose actuation and sensing** matching the force and speed needs.
7. **Prototype rapidly** from paper or film; iterate crease geometry, stiffness, and cut parameters.
8. **Characterize** force-displacement, grasp success, and failure modes; fit model parameters (crease stiffness, effective area, efficiency).
9. **Harden**: sealing method, skin material, edge finish, cleaning, spare parts, labeling.
10. **Add monitoring**: pressure decay, closing time, force signature, vision check.
11. **Validate against baseline** and perform a risk assessment.
12. **Operate and maintain**: replacement schedule, wear tracking, process-parameter retuning.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating folds as ideal hinges | Over-predicted motion, under-predicted stiffness | Model crease torsional stiffness; calibrate with tests |
| Ignoring crease fatigue | Early cracking, creep, loss of shape | Larger crease radii, thinner sheets, perforated creases, endurance tests |
| Skin leaks in vacuum designs | Sudden loss of grasp force | Seam design, redundancy, pressure-decay monitoring |
| Poor flat-foldability or branch jumps | Jamming or unintended configurations | Verify vertex conditions; constrain fold range; simulate continuation |
| Over-reliance on first-order force estimates | Under-sized or over-sized designs | Calibrate efficiency $\eta$ and effective area experimentally |
| Low lateral stiffness | Sagging and swinging payload | Add stiffening layers, locking, or restrict motion with guides |
| Kirigami fatigue at slit ends | Tearing and shedding | Rounded slit ends, strain limits, material choice |
| Contamination of pop-up features | Loss of anisotropic friction | Cleaning protocols, protective covers |
| Unmodeled hysteresis and creep in polymers | Drift in force and shape | Characterize across temperature and time; precondition |
| Assuming softness equals safety | Missed hazards (snap-through, sharp edges, dropped loads) | Per-application risk assessment |
| Complex fabrication for a simple task | High cost without benefit | Compare with baseline grippers early |
| Embedded sensors breaking at folds | Sensor failure | Route sensors along neutral regions or use fold-tolerant sensing |
| No defined fail-safe state | Dropped loads or uncontrolled release | Define vacuum-loss and power-loss behavior |
| Scaling a prototype without redesign | Failure of thin-sheet mechanisms at larger loads | Re-run scaling and structural analysis |

**Conclusion**

Origami and kirigami give end-effector designers a family of **planar-fabricated, geometrically programmed mechanisms**: crease patterns that encode kinematics and coupled motion, cut patterns that encode stretch, friction, and 3D surface texture, and hybrids that combine both. Vacuum-collapsed origami skeletons, Kresling and waterbomb cells, pop-up laminate grippers, and kirigami friction skins each trade absolute payload and positioning accuracy for light weight, conformity, compactness, low cost, and design flexibility. Reliable deployment depends on calibrated crease and material models, fatigue-aware hinge design, sealed and monitored skins for fluidic variants, defined failure states, and comparison against strong conventional baselines. Parameters, ranges, and performance numbers in this reference are representative and must be verified against primary literature, material data, and the specific application.

**Related Topics**

- Rigid origami kinematics and flat-foldability theory
- Bar-and-hinge and finite element modeling of compliant origami
- Kresling, waterbomb, Yoshimura, and Miura-ori mechanics
- Vacuum-driven origami artificial muscles and skeleton-in-skin actuators
- Pop-up laminate (pop-up MEMS) fabrication for millimeter-scale grippers
- Kirigami metamaterials: auxetic and buckling-induced pop-up behavior
- Self-folding with shape memory alloys, polymers, and magnetic actuation
- Fatigue and creep of creases in polymer films and metal foils
- Bistable and snap-through mechanisms for low-power grippers
- Fold-tolerant sensing and stretchable electronics for foldable grippers