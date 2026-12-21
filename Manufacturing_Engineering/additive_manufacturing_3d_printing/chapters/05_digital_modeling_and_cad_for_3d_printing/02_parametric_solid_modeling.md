## Parametric Solid Modeling


### Overview

**Parametric solid modeling** is a CAD approach in which a 3D solid is defined not as a fixed shape but as the *result of an ordered set of operations driven by named parameters, geometric constraints, and relationships*. Changing a parameter (a wall thickness, a hole diameter, a clearance) causes the model to **regenerate**, recomputing every dependent feature so the solid updates while preserving the designer's intent.

For additive manufacturing (AM), this matters because AM workflows are iterative and highly customized: designers tune clearances to a specific printer, resize a part family, compensate for shrinkage, adapt wall thicknesses to nozzle width, and regenerate files for different build orientations. A well-built parametric model turns each of those changes into a single edit rather than a remodel.

**Key Points**

- A parametric model is a **recipe** (sketches + features + parameters + constraints), not just a shape.
- The recipe is stored as a **feature tree** that forms a **directed acyclic graph (DAG)** of dependencies.
- 2D sketches are solved by a **geometric constraint solver**; 3D features are evaluated by a **geometric modeling kernel** that performs Boundary Representation (B-Rep) operations.
- The final output for printing is a **tessellated mesh** (STL/3MF) or an exact exchange format (STEP), generated *after* the parametric chain is evaluated.
- Robust models depend on deliberate **design intent**, stable references, and fully constrained sketches.

---

### 1. Modeling Paradigms Compared

| Paradigm | How geometry is defined | History retained? | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| **Parametric / history-based** | Ordered features driven by parameters and constraints | Yes (feature tree) | Predictable edits, families of parts, design automation | Fragile references, rebuild failures, order dependence |
| **Direct (history-free) modeling** | Push/pull on faces and edges | No | Fast edits on imported or legacy geometry | Less capture of design intent |
| **Hybrid / synchronous** | Direct edits combined with recognized constraints or optional history | Partial | Flexible edits with some intent capture | Behavior differs by vendor |
| **Script/code-based (procedural)** | Program text produces geometry (OpenSCAD, CadQuery, build123d) | Yes (the code) | Version control, automation, unlimited parametrization | Steeper learning curve, limited interactive selection |
| **Visual programming** | Node graphs generate geometry (Grasshopper-style) | Yes (the graph) | Algorithmic and generative forms | Large graphs become hard to maintain |
| **Implicit / field-based** | Scalar fields and operations on fields | Yes (the field graph) | Lattices, graded structures, robust booleans | Meshing/contouring step needed before slicing in many tools |

Many practical workflows mix paradigms, for example a parametric master model that is later modified with direct edits for a one-off fix.

---

### 2. Core Concepts

#### 2.1 Parameters

A **parameter** is a named value that controls geometry. Common categories:

- **Driving dimensions**: values that *control* the geometry (for example, `width = 60`).
- **Driven (reference) dimensions**: values that are *measured* from geometry and cannot be edited; they update when other parameters change.
- **User/global parameters**: named variables defined independently of any single sketch (for example, `clearance`, `wall`, `layer_h`).
- **Expressions/equations**: relationships among parameters, such as `hole_dia = screw_d + 2*clearance`.
- **Configurations / design tables**: spreadsheets or tables whose rows define variants of one model (for example, sizes S, M, L).

**Good parameter naming** is descriptive and unit-aware (`wall_thk`, `nozzle_d`, `boss_od`), not `d1`, `d2`, `d3`.

#### 2.2 Constraints

A **constraint** restricts geometry. Constraint families:

| Type | Examples |
| --- | --- |
| **Dimensional** | Length, radius/diameter, angle, distance between entities |
| **Geometric** | Coincident, horizontal, vertical, parallel, perpendicular, tangent, concentric, equal, symmetric, midpoint, fixed |
| **Assembly mates** | Coincident faces, concentric axes, distance, angle between parts |
| **Equation-based** | One parameter defined in terms of others |

#### 2.3 Features

A **feature** is a modeling operation with parameters and references. Typical categories:

| Category | Features | Typical inputs |
| --- | --- | --- |
| **Sketch-based (profile) features** | Extrude (boss/cut), revolve, sweep, loft | Sketch profile, depth/angle, path, guide curves |
| **Applied (dress-up) features** | Fillet, chamfer, shell, draft, thicken, offset | Edge/face selections, radius, thickness |
| **Placed features** | Hole (simple, counterbore, countersink, threaded), rib, boss | Location, standard size/specification |
| **Pattern features** | Linear pattern, circular pattern, mirror, fill pattern | Seed feature, spacing/count/axis/plane |
| **Boolean/combine** | Union, subtract, intersect between bodies | Tool body, target body |
| **Reference geometry** | Datum planes, axes, points, coordinate systems | Offsets, angles, existing geometry |

#### 2.4 The Feature Tree as a Dependency Graph

Each feature depends on *parents* (the sketches, faces, edges, datums, and parameters it references). The tree is a **directed acyclic graph**: a feature may not (directly or indirectly) depend on itself. Mathematically, the final solid $S$ is a composition of feature operators $f_i$ acting on parameters $p_i$:

$$S=f_n\!\left(\cdots f_2\!\left(f_1(S_0,\,p_1),\,p_2\right)\cdots,\,p_n\right)$$

With the full parameter vector $\mathbf{p}$, the model is a function $S=M(\mathbf{p})$. Editing one parameter marks the affected features and all their descendants as *dirty*; regeneration re-evaluates them in **topological order**.

```mermaid
flowchart TD
    P["Parameters<br/>L, W, t, hole_d, clearance, R"] --> S1["Sketch 1<br/>base rectangle on XY datum"]
    S1 --> F1["Feature 1: Extrude Boss<br/>depth = t"]
    F1 --> F2["Feature 2: Fillet vertical edges<br/>radius = R"]
    F2 --> S2["Sketch 2<br/>hole centers on top face"]
    P --> S2
    S2 --> F3["Feature 3: Cut-Extrude<br/>through all, dia = hole_d + 2*clearance"]
    F3 --> F4["Feature 4: Chamfer hole edges"]
    F4 --> OUT["Final solid"]
    OUT --> EXP["Export: STEP exact / STL-3MF tessellated"]
```

#### 2.5 Design Intent

**Design intent** is the set of behaviors the designer wants the model to preserve when it changes. Examples:

- "The mounting holes always stay 8 mm from the edge, whatever the plate length."
- "The part stays symmetric about the center plane."
- "The lid clearance is always 0.2 mm per side."
- "Wall thickness is always a whole multiple of the extrusion width."

Design intent is encoded through *how* sketches are dimensioned and constrained, *which* references features attach to, and *which* equations tie parameters together.

---

### 3. Sketching and Geometric Constraint Solving

#### 3.1 Sketch Planes and Entities

Sketches are 2D drawings on a plane (a datum plane or a planar face). Entities include points, lines, arcs, circles, ellipses, splines, and construction geometry (used for reference but not for profile creation). A profile must usually be a **closed, non-self-intersecting loop** (or a set of nested loops, where inner loops become holes) to produce a solid feature.

#### 3.2 Degrees of Freedom

A **degree of freedom (DOF)** is an independent way an entity can still move. For planar sketches:

| Entity | DOF |
| --- | --- |
| Point | 2 |
| Line (free segment) | 4 |
| Circle | 3 (center $x,y$ and radius) |
| Arc | 5 |
| Ellipse | 5 |

Each constraint removes DOF:

| Constraint | DOF removed |
| --- | --- |
| Coincident (point-point) | 2 |
| Point on line/curve | 1 |
| Horizontal / vertical | 1 |
| Parallel / perpendicular | 1 |
| Equal length / radius | 1 |
| Distance, radius, diameter, angle dimension | 1 |
| Fixed point | 2 |

A sketch is **fully constrained** when the remaining DOF is zero, **under-constrained** when DOF > 0, and **over-constrained** when constraints conflict or duplicate each other.

**Worked Example: rectangle with a hole**

Entities: 4 lines + 1 circle = $4\times4+3=19$ DOF.

1. 4 coincident corner constraints: $-8$ → 11
2. 4 horizontal/vertical constraints: $-4$ → 7
3. Fix lower-left corner: $-2$ → 5
4. Width and height dimensions: $-2$ → 3
5. Horizontal and vertical distances from corner to circle center: $-2$ → 1
6. Circle diameter: $-1$ → **0 (fully constrained)**

#### 3.3 Constraints as Equations

Each constraint becomes one or more equations in the sketch's unknown coordinates:

| Constraint | Equation (residual $=0$) |
| --- | --- |
| Coincident points | $x_1-x_2=0,\;\;y_1-y_2=0$ |
| Horizontal line | $y_1-y_2=0$ |
| Distance $d$ between two points | $(x_2-x_1)^2+(y_2-y_1)^2-d^2=0$ |
| Perpendicular lines (direction vectors $\mathbf{d}_1,\mathbf{d}_2$) | $\mathbf{d}_1\cdot\mathbf{d}_2=0$ |
| Parallel lines | $d_{1x}d_{2y}-d_{1y}d_{2x}=0$ |
| Line tangent to circle (radius $r$) | (distance from circle center to line) $-\,r=0$ |
| Equal length | $\lVert\mathbf{d}_1\rVert^2-\lVert\mathbf{d}_2\rVert^2=0$ |

Collecting all residuals gives a (generally nonlinear) system $\mathbf{F}(\mathbf{x})=\mathbf{0}$. Solvers typically use iterative methods such as **Newton-Raphson**:

$$J(\mathbf{x}_k)\,\Delta\mathbf{x}=-\mathbf{F}(\mathbf{x}_k),\qquad \mathbf{x}_{k+1}=\mathbf{x}_k+\Delta\mathbf{x}$$

where $J$ is the Jacobian of $\mathbf{F}$. For generic configurations, the remaining DOF equals $n-\operatorname{rank}(J)$ with $n$ the number of unknowns. Commercial solvers also decompose the constraint graph into smaller solvable clusters, detect redundant or conflicting constraints, and use robust variants (for example, least-squares or Levenberg-Marquardt) [Inference: exact algorithms are vendor-specific and generally not fully documented].

**Example: a tiny constraint solver**

A point $P=(x,y)$ must be 5 mm from $A=(0,0)$ and 5 mm from $B=(6,0)$.

```python
import numpy as np

A = np.array([0.0, 0.0]); B = np.array([6.0, 0.0]); d = 5.0

def F(p):
    return np.array([np.sum((p - A)**2) - d**2,
                     np.sum((p - B)**2) - d**2])

def J(p):
    return np.array([2*(p - A), 2*(p - B)])

def solve(p0, tol=1e-10, max_iter=50):
    p = np.array(p0, dtype=float)
    for _ in range(max_iter):
        dp = np.linalg.solve(J(p), -F(p))
        p += dp
        if np.linalg.norm(dp) < tol:
            break
    return p

print(np.round(solve([3.0,  3.0]), 6))   # starts above the A-B line
print(np.round(solve([3.0, -3.0]), 6))   # starts below the A-B line
```

**Output**



```
[3. 4.]
[ 3. -4.]
```

The system has two valid solutions (mirror images across line AB). The solver converges to the one **nearest the starting geometry**, which is why a sketch can "flip" to the other solution when a dimension is edited drastically, and why drawing the initial sketch approximately correct improves stability.

(svg_diagram) Driving dimensions of a parametric plate:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 320" width="520" height="320" role="img" aria-label="Parametric plate with driving dimensions (svg_diagram)">
<title>Parametric Plate With Driving Dimensions (svg_diagram)</title>
<text x="260" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Parametric Plate: Driving Dimensions (svg_diagram)</text>
<rect x="90" y="60" width="300" height="150" fill="#888" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<circle cx="150" cy="135" r="30" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="105" x2="150" y2="165" stroke="currentColor" stroke-dasharray="4 3" stroke-width="1" />
<line x1="120" y1="135" x2="180" y2="135" stroke="currentColor" stroke-dasharray="4 3" stroke-width="1" />
<line x1="90" y1="228" x2="150" y2="228" stroke="currentColor" stroke-width="1.5" marker-start="url(#dimArrow)" marker-end="url(#dimArrow)" />
<text x="120" y="244" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">e</text>
<line x1="90" y1="270" x2="390" y2="270" stroke="currentColor" stroke-width="1.5" marker-start="url(#dimArrow)" marker-end="url(#dimArrow)" />
<text x="240" y="288" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">W (width)</text>
<line x1="420" y1="60" x2="420" y2="210" stroke="currentColor" stroke-width="1.5" marker-start="url(#dimArrow)" marker-end="url(#dimArrow)" />
<text x="430" y="140" font-family="sans-serif" font-size="13" fill="currentColor">H</text>
<line x1="150" y1="135" x2="228" y2="95" stroke="currentColor" stroke-width="1" />
<text x="232" y="92" font-family="sans-serif" font-size="13" fill="currentColor">D (hole diameter)</text>
<text x="260" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Driving: W, H, D, e. Driven example: edge ligament = e - D/2</text>
</svg>

---

### 4. Features in Detail

#### 4.1 Sketch-Based Features

| Feature | Geometry created | Notes for AM |
| --- | --- | --- |
| **Extrude (boss)** | Profile swept along a straight line | Extrusion along the build axis creates vertical walls that print cleanly |
| **Extrude (cut)** | Removes material | "Through all" cuts keep holes valid when the part thickness changes |
| **Revolve** | Profile rotated about an axis | Good for round, symmetrical parts; orient the axis with the build direction for best roundness |
| **Sweep** | Profile along a path | Used for tubes, channels, and conformal features; check self-intersection on tight bends |
| **Loft** | Blend between profiles | Transitions between cross-sections; control guide curves to avoid twisting |

Extrude end conditions: blind (fixed depth), up-to-surface, up-to-next, through-all, symmetric (mid-plane), offset-from-surface.

#### 4.2 Applied Features and Their Order

Applied features reference existing topology and are the most common source of rebuild failures. Typical sequence:

1. Base geometry (sketch-based features)
2. Structural features (ribs, bosses, cuts)
3. Holes
4. **Fillets and chamfers last** (or late)
5. Shells and drafts as required by the process

Placing fillets late reduces the chance that later edits invalidate the fillet's edge references. Draft is rarely needed for FFF but is often essential for molded masters or certain casting patterns made by AM.

#### 4.3 Patterns and Mirrors

A **pattern** replicates a seed feature with a rule (spacing, count, angle). Pattern parameters can be driven by expressions (for example, `count = floor(L / pitch)`) so features add or remove themselves as the part resizes. A **mirror** about a datum plane enforces symmetry by construction rather than by duplicate dimensions.

#### 4.4 Boolean Operations on Solids

Features ultimately combine solids with **regularized Boolean operations**:

- **Union** $A\cup B$: material in either body
- **Intersection** $A\cap B$: material in both
- **Difference** $A\setminus B$: material in $A$ not in $B$ (order matters: $A\setminus B\neq B\setminus A$)

*Regularized* operations discard dangling lower-dimensional pieces (faces, edges, isolated points) so the result remains a valid solid.

---

### 5. Geometric Modeling Kernels and B-Rep

A **boundary representation (B-Rep)** describes a solid by its bounding faces (each on an analytic or NURBS surface), the edges where faces meet, and the vertices where edges meet, together with topology recording adjacency and orientation. A **NURBS** (Non-Uniform Rational B-Spline) is a freeform curve/surface defined by control points, weights, and a knot vector; it can represent conic sections exactly.

A **modeling kernel** implements B-Rep creation, booleans, fillets, offsets, and queries (mass properties, intersections). Commonly encountered kernels (as publicly documented; products and licensing change over time):

| Kernel | Developer / provider | Examples of use |
| --- | --- | --- |
| **Parasolid** | Siemens | SolidWorks, Siemens NX, Solid Edge, Onshape |
| **ACIS** | Spatial (Dassault Systèmes) | Various CAD/CAM applications |
| **Open CASCADE Technology (OCCT)** | Open source | FreeCAD, CadQuery, build123d |
| **ASM** | Autodesk | Fusion, Inventor |
| **CGM** | Dassault Systèmes | CATIA |

**Tolerance.** Kernels operate with modeling tolerances (distance below which two points are considered coincident). Features thinner than these tolerances, tiny sliver faces, or near-tangent intersections are common causes of boolean and fillet failures. Actual tolerance values are kernel- and version-dependent.

---

### 6. Regeneration and Failure Modes

```mermaid
flowchart TD
    A["Edit parameter or feature"] --> B["Mark dependent features dirty"]
    B --> C["Order dirty features topologically"]
    C --> D["Re-solve sketches<br/>constraint solver"]
    D --> E{"Sketch valid?<br/>closed, solvable"}
    E -- No --> X["Report sketch error"]
    E -- Yes --> F["Re-evaluate feature<br/>kernel operation"]
    F --> G{"References resolved?<br/>operation succeeds?"}
    G -- No --> Y["Report rebuild error<br/>suppress or repair"]
    G -- Yes --> H{"More dirty features?"}
    H -- Yes --> D
    H -- No --> I["Valid updated solid"]
    I --> J["Tessellate and export"]
```

#### 6.1 The Persistent Naming (Topological Naming) Problem

Features often reference faces and edges ("fillet *this* edge"). Internally, those references are held through identifiers produced by the kernel's current evaluation. When an upstream edit changes topology (a face splits, merges, or disappears), identifiers can change, and a downstream feature may attach to the **wrong** face or **lose** its reference. This is widely called the *topological naming problem*. Mitigations:

- Reference **datum planes, axes, and sketch geometry** (stable) rather than faces created by earlier fillets or cuts (unstable).
- Build features from the **origin planes** and fully constrained sketches.
- Place applied features (fillets, chamfers) **late** in the tree.
- Prefer **rule-based selections** (for example, "all edges parallel to Z") when a system supports them, though these re-evaluate each rebuild and can select different geometry if the shape changes.
- Behavior varies by software and version; some systems have implemented improvements to their naming mechanisms in recent releases [version-dependent].

#### 6.2 Common Errors and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Sketch won't extrude | Open profile, self-intersection, overlapping loops | Close gaps, remove duplicate entities, use "check sketch" tools |
| Over-defined sketch | Redundant or conflicting dimensions/constraints | Delete the least-important constraint; convert dimension to driven (reference) |
| Fillet fails | Radius larger than adjacent face allows; tangent-edge conflicts | Reduce radius, reorder fillets, fillet larger radii first, split into multiple features |
| Lost reference | Upstream topology change | Re-attach to datum or sketch geometry; restructure to reference stable entities |
| Circular reference | Parameter A depends on B and B on A | Break the loop; define one as the independent driver |
| Zero-thickness geometry | Cuts that leave razor-thin walls | Add margin or enforce minimum wall with an expression |
| Shell fails | Thickness exceeds local feature size | Reduce thickness, remove problem faces, apply shell earlier |
| Tiny sliver faces | Near-coincident edges from rounding | Use rounded parameter values; align features to shared planes |
| Slow rebuilds | Very long trees, heavy patterns, complex booleans | Suppress features, reduce pattern complexity, split into multiple bodies/parts |

---

### 7. Design Strategies for Robust Parametric Models

1. **Plan the feature order before modeling.** Start with the primary form (base feature), then add secondary features.
2. **Sketch on origin planes first.** Symmetric sketches about the origin make symmetric parts by construction.
3. **Constrain fully.** Under-constrained sketches can move unpredictably during regeneration.
4. **Dimension once.** Avoid redundant dimensions; use equations instead of duplicate values.
5. **Name parameters, features, and sketches meaningfully.**
6. **Use master/skeleton sketches** (a top-level sketch or layout part that drives multiple features or parts) so global changes live in one place.
7. **Parent from stable references**, not from incidental faces.
8. **Keep features simple**: several simple features usually regenerate more reliably than one very complex feature.
9. **Test the model's limits.** Edit parameters across their intended range (minimum and maximum) and check that regeneration succeeds and the geometry stays valid.
10. **Document intent.** Add comments or custom properties describing units, valid ranges, and relationships.

---

### 8. Parametric Design for Additive Manufacturing

#### 8.1 Process Parameters as Model Parameters

Linking geometry to the process makes parts adaptable between machines and materials.

| Parameter | Typical role | Example expression |
| --- | --- | --- |
| `nozzle_d` | Nozzle diameter | `0.4` |
| `line_w` | Extrusion width | `1.1 * nozzle_d` (slicer-dependent) |
| `layer_h` | Layer height | `0.2` |
| `wall` | Wall thickness | `n_perim * line_w` |
| `clearance` | Per-side gap for fits | `0.2` (printer/material dependent) |
| `shrink` | Shrinkage compensation fraction | Material-dependent |
| `min_feature` | Smallest printable feature | Process-dependent |

**Wall thickness as a multiple of line width.** Walls that are whole multiples of the extrusion width avoid gap-fill artifacts:

$$t_{wall}=n_{perim}\,w_{line}$$

For $w_{line}=0.45\ \text{mm}$ and $n_{perim}=3$: $t_{wall}=1.35\ \text{mm}$.

**Heights as multiples of layer height.** Vertical dimensions that are multiples of the layer height land on layer boundaries and avoid partial-layer rounding by the slicer:

$$H=n_{layers}\,h$$

For $h=0.2\ \text{mm}$, $H=20.0\ \text{mm}$ is exactly 100 layers; $H=20.1\ \text{mm}$ may be rounded or produce a thin last layer depending on the slicer (first-layer height differences adjust the arithmetic).

#### 8.2 Parametric Clearances and Fits

Fit parameters keep mating parts consistent:

- Hole diameter: $d_{hole}=d_{nominal}+2c$
- Peg diameter: $d_{peg}=d_{nominal}-2c'$ (where $c'$ may differ from $c$)

where $c$ is the per-side clearance. Typical FDM clearances for sliding fits are often a few tenths of a millimeter [Inference: values depend heavily on printer calibration, material, and geometry; calibrate with test prints]. Holes commonly print *undersized*, so many designers add a separate `hole_comp` parameter so one value can be tuned after a calibration print.

**Shrinkage compensation.** If a material shrinks by fractional amount $\varepsilon$, a first-order compensating scale is:

$$s=\frac{1}{1-\varepsilon}$$

Shrinkage values are material- and process-specific and should come from measured data.

#### 8.3 Self-Supporting Geometry Through Parameters

**Teardrop holes.** A horizontal circular hole of radius $r$ has an unsupported ceiling. Adding two tangent lines at $45^\circ$ from vertical produces an apex at height $r\sqrt{2}$ above the circle center, because the tangent lines satisfy $\sin 45^\circ=r/d$ with $d=r\sqrt{2}$. The sloped sides are self-supporting for typical FFF overhang limits (about $45^\circ$ from vertical, material- and cooling-dependent).

**Chamfers instead of fillets** on downward-facing edges: a $45^\circ$ chamfer is self-supporting where a large fillet is not.

**Parametric overhang control.** A bridge length or overhang angle can be a parameter checked against limits (for example, `max_bridge = 40` mm [Inference: machine-dependent]).

#### 8.4 Parametric Mechanical Relationships

Closed-form engineering relationships can be written directly as equations that drive geometry. Example: the maximum strain at the root of a rectangular cantilever snap-fit of length $L$, thickness $t$, and tip deflection $y$ is:

$$\varepsilon_{max}=\frac{3\,t\,y}{2\,L^2}$$

Rearranged, the minimum length for an allowable strain $\varepsilon_{allow}$ is:

$$L_{min}=\sqrt{\frac{3\,t\,y}{2\,\varepsilon_{allow}}}$$

If `L = max(L_min, L_user)` is written as an equation, the snap-fit lengthens automatically when thickness or deflection increases. Allowable strain depends on material and print orientation (layer-line direction strongly affects strength), so use measured values [Inference: values vary widely].

#### 8.5 Orientation Awareness

Because FFF parts are anisotropic (weaker across layer lines), parametric models can place features with the build direction in mind: aligning thin tabs, hinges, and snap arms *in the XY plane* rather than stacking them along Z, and choosing the base plane of the model to be the intended print bed.

---

### 9. Worked Examples in Code

#### 9.1 CadQuery: Parametric Bracket

```python
import cadquery as cq

def make_bracket(length=60.0, width=30.0, thickness=4.0,
                 hole_d=5.0, hole_edge=8.0, fillet_r=3.0, clearance=0.2):
    """Flat bracket with two clearance holes; all dimensions in mm."""
    hole_dia = hole_d + 2 * clearance          # equation-driven parameter
    return (
        cq.Workplane("XY")
        .box(length, width, thickness)         # centered on the origin
        .edges("|Z").fillet(fillet_r)          # round the four vertical edges
        .faces(">Z").workplane()               # sketch plane on the top face
        .pushPoints([(-length/2 + hole_edge, 0),
                     ( length/2 - hole_edge, 0)])
        .hole(hole_dia)                        # through-all holes
    )

part = make_bracket()
print(round(part.val().Volume(), 1))
```

**Output** (analytic expectation: $60\times30\times4=7200$ minus corner fillet losses $\approx30.9$ and two $\varnothing5.4$ holes $\approx183.2$)



```
6985.9
```

CadQuery argument names and selector behavior can change between versions, so confirm against the installed version's documentation.

**Generating a family of parts** (a minimal "design table"):

```python
variants = {"S": dict(length=40, width=20),
            "M": dict(length=60, width=30),
            "L": dict(length=90, width=45)}

for name, params in variants.items():
    p = make_bracket(**params)
    cq.exporters.export(p, f"bracket_{name}.step")                  # exact B-Rep
    cq.exporters.export(p, f"bracket_{name}.stl",
                        tolerance=0.01, angularTolerance=0.1)        # tessellated
```

#### 9.2 OpenSCAD: Peg and Socket With Clearance and Teardrop Hole

```openscad
// Parameters (mm)
peg_d     = 8;
depth     = 10;
clearance = 0.2;      // per-side
$fn       = 96;

module peg() {
    cylinder(d = peg_d, h = depth);
}

module socket() {
    difference() {
        cylinder(d = peg_d + 6, h = depth + 2);
        translate([0, 0, 2])                              // 2 mm floor
            cylinder(d = peg_d + 2 * clearance, h = depth + 1);
    }
}

// 2D teardrop: circle plus a square rotated 45 degrees (apex at r*sqrt(2))
module teardrop_2d(r) {
    union() {
        circle(r);
        rotate(45) square(r);
    }
}

// Horizontal hole along Y with its apex pointing +Z (self-supporting)
module teardrop_hole(r, len) {
    rotate([90, 0, 0])
        linear_extrude(height = len, center = true)
            teardrop_2d(r);
}

socket();
translate([20, 0, 0]) peg();
```

Because `peg_d`, `depth`, and `clearance` are variables, one edit resizes and re-fits both parts.

#### 9.3 Expression-Driven Parameters (Typical CAD Syntax)

Most GUI CAD systems accept expressions in their parameter tables (exact syntax varies):



```
nozzle_d   = 0.4 mm
line_w     = 1.1 * nozzle_d
n_perim    = 3
wall       = n_perim * line_w
clearance  = 0.2 mm
screw_d    = 3.0 mm
hole_d     = screw_d + 2 * clearance
boss_od    = hole_d + 2 * wall
layer_h    = 0.2 mm
height     = round(25 mm / layer_h) * layer_h
```

---

### 10. From Parametric Model to Printable File

1. **Verify validity**: check for failed features, warnings, interferences, and mass properties (volume, center of mass) against expectations.
2. **Choose export format**:
   - **STEP** for exact geometry exchange (parametric history is *not* carried).
   - **STL** for mesh exchange (unitless; triangles only).
   - **3MF** for mesh plus units, colors, materials, and build-item transforms.
3. **Set tessellation tolerance** (chordal deviation and angular tolerance) consistent with the printer's resolution. A circle of radius $r$ approximated with $n$ segments has maximum chord error $s=r\left(1-\cos\frac{\pi}{n}\right)$.
4. **Export in millimeters** and confirm the bounding box in the slicer.
5. **Keep the native parametric file** as the source of truth; the exported mesh is a snapshot of one parameter set.
6. **Version-control** the parameter set (and, for code-based CAD, the source) alongside the printed result so a print can be reproduced.

**Interoperability limits.** Neutral formats rarely preserve the feature tree. Importing a STEP or STL gives a "dumb" solid (or mesh) with no parameters, so edits to imported geometry usually use direct-modeling tools.

---

### 11. Automation, Optimization, and Customization

- **Mass customization:** a parametric template plus user-entered values (a web form, a spreadsheet row) yields personalized parts (sized brackets, labeled tags, fitted enclosures).
- **Design of experiments (DOE) and parametric sweeps:** regenerate a model across parameter ranges, run analysis (mass, simulated stress, print-time estimates) on each variant, and tabulate results.
- **Optimization loops:** an optimizer adjusts $\mathbf{p}$ to minimize an objective such as mass subject to constraints:

$$\min_{\mathbf{p}}\;m(\mathbf{p})\quad\text{subject to}\quad \sigma_{max}(\mathbf{p})\le\sigma_{allow},\;\; p_{min}\le \mathbf{p}\le p_{max}$$

- **Generative and field-based design:** topology optimization and lattice generation produce shapes that are not naturally feature-tree objects; they are often imported back as meshes or implicit bodies and combined with parametric interface features (mounting holes, datum faces).
- **APIs:** many CAD systems expose scripting interfaces (for example, Python or a vendor API) for batch regeneration and export; availability and syntax are product-specific.

---

### 12. Best-Practice Checklist

| Area | Checklist item |
| --- | --- |
| Setup | Units set to mm; origin and base plane chosen for print orientation |
| Parameters | Named, grouped, documented; process parameters (clearance, line width, layer height) isolated |
| Sketches | Fully constrained; profiles closed; stable plane references |
| Features | Simple, ordered logically; fillets/chamfers late; patterns driven by expressions |
| Robustness | Parameter extremes tested; no dangling or ambiguous references |
| DfAM | Minimum wall and feature size enforced by equations; self-supporting angles; hole compensation |
| Output | Tessellation tolerance matched to process; verified in slicer; native file archived |

**Conclusion**

Parametric solid modeling captures a design as a controllable, re-evaluable recipe rather than a static shape. Combining constrained sketches, ordered features, named parameters, and equations lets a single model adapt to different sizes, printers, materials, and tolerances. Mastery requires understanding the layers beneath the interface: the constraint solver that positions sketch geometry, the kernel that performs B-Rep operations, the dependency graph that governs regeneration, and the tessellation step that finally converts exact geometry into printable triangles.

**Related Topics**

- Direct modeling and hybrid (history-free) editing techniques
- Constraint solving algorithms and sketch diagnostics
- Boundary Representation internals and Euler operators
- NURBS curves and surfaces, surface continuity (G0/G1/G2)
- Assembly modeling, mates, and top-down (skeleton) design
- Design tables, configurations, and custom property automation
- Script-based CAD (OpenSCAD, CadQuery, build123d) and version control
- Design for Additive Manufacturing rules: wall thickness, overhangs, bridges, clearances
- Mesh generation, tessellation tolerance, and STL/3MF export
- Topology optimization, generative design, and lattice structures
- Implicit and field-driven modeling
- Tolerance analysis and fits for printed assemblies