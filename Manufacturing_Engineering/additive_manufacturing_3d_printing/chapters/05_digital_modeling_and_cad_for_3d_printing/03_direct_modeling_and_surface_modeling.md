## Direct Modeling and Surface Modeling


### Overview

Two complementary families of CAD techniques sit alongside history-based parametric modeling (a method in which a solid is defined by an ordered feature tree driven by named parameters and constraints):

- **Direct modeling** edits an existing solid by manipulating its faces, edges, and vertices *directly*, without needing, or regard for, a feature history. It is the tool of choice for editing imported geometry, making last-minute changes, and adapting a model for a specific printer.
- **Surface modeling** builds shapes from **zero-thickness surfaces** (planar, analytic, or freeform NURBS) that are trimmed, blended, and knitted together, optionally closing into a solid. It is the tool of choice for organic, aerodynamic, ergonomic, and aesthetic geometry, and for repairing or reconstructing shapes from scan data.

In additive manufacturing (AM), both techniques address practical realities: designs arrive as neutral STEP files without history, printers need clearance and compensation edits, freeform consumer and medical products require smooth surface control, and every printable result must ultimately be a **watertight, manifold solid** that can be tessellated into a triangle mesh.

**Key Points**

- Direct modeling is **history-free**: edits act on the current boundary representation (B-Rep) of the solid, using local topological changes and re-intersection of neighboring faces.
- Surface modeling represents shapes by **parametric surfaces** (most commonly NURBS) and controls quality through **continuity** (G0, G1, G2), curvature, and control-point structure.
- Surfaces become printable only after being **knit into a closed shell** with gaps smaller than the tolerance, then converted to a solid and tessellated.
- Hybrid workflows are standard: parametric solids for engineered features, direct edits for fixes, surfaces for freeform regions.

---

### Part 1: Direct Modeling

#### 1.1 Concept

A **boundary representation (B-Rep)** describes a solid by its **faces** (each lying on an underlying surface such as a plane, cylinder, or NURBS surface), the **edges** where faces meet, and the **vertices** where edges meet, plus topology that records adjacency and orientation. Direct modeling operates *on this B-Rep*: the user selects faces (or edges) and moves, rotates, offsets, deletes, or replaces them. The modeling kernel then locally rebuilds the geometry so the result is still a valid solid.

Because there is no feature tree, the model has no rebuild sequence to break, and the *order* in which a shape was originally created is irrelevant.

#### 1.2 Core Operations

| Operation | Effect | Typical AM use |
| --- | --- | --- |
| **Move / pull face** (push-pull) | Translates a face along its normal or a chosen direction; neighbors extend or trim | Lengthen a boss, thicken a wall, resize a pocket |
| **Offset face(s)** | Moves faces by a uniform distance along their normals | Grow/shrink holes and pins for clearance compensation |
| **Rotate / tilt face** | Rotates a face about an axis | Change a draft or overhang angle |
| **Delete face + heal** | Removes a face and extends neighbors until they re-intersect, closing the gap | Remove a hole, fillet, or small feature |
| **Replace face** | Substitutes a face with another surface (plane, surface body) and trims neighbors to it | Convert a flat top into a curved top |
| **Remove / modify fillet or chamfer** | Recognizes a blend face and edits its radius or removes it | Change a fillet radius on imported geometry; replace a fillet with a chamfer for self-supporting overhangs |
| **Move / rotate body** | Rigid transformation of a whole body | Reposition parts on a plate |
| **Split / combine** | Divides or merges bodies using planes or surfaces | Split a large part into printable sections |
| **Copy / pattern faces** | Duplicates geometry (a hole, rib, boss) elsewhere | Add hole arrays to imported parts |
| **Defeature** | Removes small holes, fillets, and text | Simplify geometry for analysis or to remove sub-resolution detail |

Names differ among products ("Move Face", "Press Pull", "Synchronous" edits, "Flexible Modeling", "Pull"), but the underlying operations are broadly the same.

#### 1.3 How a Move-Face Edit Works

A typical algorithm for moving a face:

1. **Identify** the selected face $F$ and its neighboring faces (those sharing edges).
2. **Transform** the face's underlying surface (translate a plane along its normal; change radius for a cylinder; offset a NURBS surface).
3. **Extend or trim** each neighboring face's surface so it re-intersects the moved surface, producing new edge curves.
4. **Recompute** vertices as intersections of edges (or of three surfaces).
5. **Rebuild** any blend faces (fillets and chamfers) that were tangent to $F$ if the system is told to keep them.
6. **Validate** the topology (closed shell, consistent orientation, no self-intersection); the operation fails or prompts if the result is invalid.

For a plane written as $\mathbf{n}\cdot\mathbf{p}=d$ with unit outward normal $\mathbf{n}$, moving the face by $\delta$ along its normal is simply:

$$d\;\rightarrow\;d+\delta$$

Vertices are then recomputed by solving the intersection of three planes as a $3\times3$ linear system $A\,\mathbf{p}=\mathbf{b}$, where the rows of $A$ are the normals and $\mathbf{b}$ holds the offsets.

**Volume change.** For a planar face of area $A$ moved by $\delta$ along its normal, with neighbors extended (a prismatic neighborhood), the volume change is:

$$\Delta V=A\,\delta$$

For offsetting a cylindrical hole face of length $h$ from radius $r$ to $r+\delta$ (the hole grows, so material is removed):

$$\Delta V=-\pi\left[(r+\delta)^2-r^2\right]h$$

**Worked Example (hole enlargement).** A hole of radius $2.5\ \text{mm}$ and depth $10\ \text{mm}$ is offset outward by $0.2\ \text{mm}$:

$$\Delta V=-\pi\left(2.7^2-2.5^2\right)(10)=-\pi(1.04)(10)\approx-32.7\ \text{mm}^3$$

**Example: a minimal "direct modeler" using half-space planes**

The following sketch shows the core idea (a solid as faces defined by planes; move one face; recompute vertices from plane intersections). Production kernels generalize this to curved surfaces, fillets, and topology repair.

```python
import itertools
import numpy as np

# Each face: (outward unit normal n, offset d) with plane equation n . p = d
faces = {
    "x_min": (np.array([-1, 0, 0.]), 0.0),
    "x_max": (np.array([ 1, 0, 0.]), 40.0),
    "y_min": (np.array([ 0,-1, 0.]), 0.0),
    "y_max": (np.array([ 0, 1, 0.]), 30.0),
    "z_min": (np.array([ 0, 0,-1.]), 0.0),
    "z_max": (np.array([ 0, 0, 1.]), 10.0),
}

def vertices(faces):
    pairs = [("x_min", "x_max"), ("y_min", "y_max"), ("z_min", "z_max")]
    verts = []
    for combo in itertools.product(*pairs):          # one plane from each pair
        A = np.array([faces[k][0] for k in combo])   # rows are normals
        b = np.array([faces[k][1] for k in combo])
        verts.append(np.linalg.solve(A, b))          # 3-plane intersection
    return np.array(verts)

def move_face(faces, name, delta):
    n, d = faces[name]
    faces[name] = (n, d + delta)                     # d -> d + delta

def extents(faces):
    v = vertices(faces)
    return v.max(axis=0) - v.min(axis=0)

e = extents(faces);               print(e, np.prod(e))
move_face(faces, "z_max", 2.0)                       # push top face up by 2 mm
e = extents(faces);               print(e, np.prod(e))
```

**Output**



```
[40. 30. 10.] 12000.0
[40. 30. 12.] 14400.0
```

The volume increased by $A\delta=(40)(30)(2)=2400\ \text{mm}^3$, matching the formula.

#### 1.4 Feature and Intent Recognition

Many direct modelers add **live rules** (also called *inferencing* or *synchronous* behavior) that detect geometric relationships in the existing B-Rep and preserve them during edits, for example:

- Coplanar, parallel, perpendicular, concentric, tangent, and symmetric faces
- Equal-radius fillets and patterned holes
- Coaxial cylindrical features

With such rules active, moving one face can automatically move a coplanar face with it, or keep a hole concentric with a boss. The rules are *recognized* from geometry rather than *recorded* from construction, so their behavior depends on the software and may need manual toggling.

#### 1.5 Direct Versus Parametric

| Aspect | Direct modeling | Parametric (history-based) |
| --- | --- | --- |
| Edit method | Select and drag/offset faces | Edit parameters, sketches, features |
| History | None required | Feature tree is the definition |
| Imported (STEP/IGES) geometry | Works immediately | Needs rebuilding or a "dumb solid" base |
| Design intent | Inferred or manual per edit | Captured by constraints and equations |
| Families of parts / design tables | Weak | Strong |
| Rebuild failures | Rare (no rebuild) | Common source of errors |
| Learning curve | Low | Moderate to high |
| Repeatability | Edits are not automatically reproducible | Re-run by changing parameters |
| Best for | Fixes, concepts, legacy/imported geometry, quick AM adaptations | Engineered, configurable, long-lived designs |

Some systems combine both: a **hybrid** approach lets direct edits be added to a history tree as features, or applies direct edits on top of a parametric base.

#### 1.6 Direct Modeling Workflow for AM

1. **Import** the neutral file (STEP/IGES/Parasolid transmit) and confirm **units** (millimeters) and scale.
2. **Heal/repair**: sew gaps, remove duplicate faces, fix inverted faces, and verify a single valid closed solid.
3. **Inspect** minimum wall thickness, smallest features, and overhangs against process limits.
4. **Defeature** details below the process resolution (tiny fillets, text, micro-holes), or add features required for AM (drain holes in hollow parts, sacrificial tabs).
5. **Compensate** by offsetting faces: enlarge holes, shrink pins, or thicken thin walls.
6. **Replace** fillets on downward-facing edges with $45^\circ$ chamfers so they print without support (self-supporting overhang limits depend on material, cooling, and machine).
7. **Reorient** the body so the intended build direction is $+Z$ and the base face lies on the plate plane.
8. **Export** as 3MF/STL (or STEP) in millimeters and verify in the slicer.

**Limitations.**

- Edits can accumulate errors that are difficult to trace, because no history records what changed.
- Complex edits (for example, moving a face with many tangent-connected neighbors) may fail or produce unintended geometry.
- Dimensions are not stored as parameters, so re-sizing a family of parts is manual.
- Kernels differ in how well they heal after face deletion; results can vary by software and version.

#### 1.7 Direct Editing of Meshes (Distinct Technique)

Direct manipulation of **triangle meshes** (move vertices, smooth, sculpt, decimate, boolean) is related in spirit but is *not* the same as B-Rep direct modeling. Mesh edits have no exact analytic surfaces (a cylinder is a polygonal approximation), so dimensions drift with each edit. Mesh editing is appropriate for scan-derived or organic shapes and for last-stage repairs on STL files, whereas B-Rep direct modeling retains exact geometry and dimensions.

---

### Part 2: Surface Modeling

#### 2.1 Concept and Terminology

A **surface** is a two-dimensional geometric object embedded in 3D, with no thickness. In CAD, surfaces are typically parametric: a map $S(u,v)$ from a 2D parameter domain into 3D space. A **face** is a trimmed region of a surface bounded by edge curves; a **shell** is a connected set of faces; a **solid** is a closed (watertight) shell enclosing volume.

**NURBS** (Non-Uniform Rational B-Splines) are the dominant freeform representation in CAD kernels. A NURBS surface of degrees $p,q$ with control points $P_{ij}$ and weights $w_{ij}$ is:

$$S(u,v)=\frac{\sum_i\sum_j N_{i,p}(u)\,N_{j,q}(v)\,w_{ij}\,P_{ij}}{\sum_i\sum_j N_{i,p}(u)\,N_{j,q}(v)\,w_{ij}}$$

The basis functions $N_{i,p}$ follow the Cox-de Boor recursion:

$$N_{i,0}(u)=\begin{cases}1 & u_i\le u<u_{i+1}\\0 & \text{otherwise}\end{cases}$$



$$N_{i,p}(u)=\frac{u-u_i}{u_{i+p}-u_i}N_{i,p-1}(u)+\frac{u_{i+p+1}-u}{u_{i+p+1}-u_{i+1}}N_{i+1,p-1}(u)$$

Key properties:

- **Local control:** moving one control point changes only a limited region of the surface.
- **Convex hull property:** the surface lies within the convex hull of its control points.
- **Exact conics:** appropriate weights represent circles, cylinders, spheres, and cones exactly.
- **Continuity within a patch:** at a knot of multiplicity $k$, a degree-$p$ B-spline is $C^{p-k}$ continuous.

A **Bézier surface** is the special case with a single span in each direction:

$$S(u,v)=\sum_{i=0}^{m}\sum_{j=0}^{n}B_i^m(u)\,B_j^n(v)\,P_{ij},\qquad B_i^m(u)=\binom{m}{i}u^i(1-u)^{m-i}$$

**Surface normal** (needed for offsets, shading, and support analysis):

$$\mathbf{n}(u,v)=\frac{S_u\times S_v}{\lVert S_u\times S_v\rVert}$$

where $S_u=\partial S/\partial u$ and $S_v=\partial S/\partial v$.

#### 2.2 Surface Types

| Type | Definition | Notes |
| --- | --- | --- |
| **Planar** | $\mathbf{n}\cdot\mathbf{p}=d$ | Simplest; flat faces |
| **Cylindrical, conical, spherical, toroidal** | Analytic quadrics and torus | Exact and compact; preserved in STEP |
| **Extruded** | Profile curve swept along a line | Constant cross-section |
| **Revolved** | Profile rotated about an axis | Rotationally symmetric |
| **Swept** | Profile along a path (optionally with guides/twist control) | Pipes, rails, channels |
| **Lofted** | Blend through ordered section curves | Transitions, ducts, hulls |
| **Ruled** | Straight lines joining two curves | Often developable or nearly so |
| **Coons / boundary patch** | Interpolates four boundary curves | Fill between edges |
| **Network / N-sided patch** | Fills a curve network or n-sided hole | Used for corners and blends |
| **NURBS (freeform)** | Control net with weights and knots | General-purpose freeform |
| **Subdivision (SubD / T-spline-style)** | Refined polygon control cage converging to a smooth limit surface | Intuitive form sculpting; converted to NURBS/B-Rep for manufacturing |

A **developable surface** has zero Gaussian curvature and can be flattened without stretching (cylinders, cones, ruled surfaces such as folded sheets). It matters for sheet-based forms and for conformal flat-to-curved applications such as flexible printed wraps.

#### 2.3 Surface Creation and Editing Operations

| Operation | Purpose |
| --- | --- |
| **Extrude / revolve / sweep / loft** | Create base surfaces from curves |
| **Boundary / fill / patch** | Span a bounded opening with a surface |
| **Network surface** | Interpolate a grid of curves |
| **Offset** | Create a parallel surface at distance $t$ |
| **Blend / fillet / transition** | Smooth connection between surfaces with specified continuity |
| **Trim / split** | Cut surfaces with curves, other surfaces, or planes |
| **Extend** | Lengthen a surface beyond its boundary (natural or tangent) |
| **Untrim / rebuild** | Remove trims or re-fit with a new control structure |
| **Project / wrap / emboss** | Map curves or imagery onto a surface |
| **Knit / sew / stitch** | Join adjacent surfaces into a shell within a tolerance |
| **Thicken** | Offset a surface to create a solid of thickness $t$ |
| **Replace face** | Substitute a solid's face with a surface |
| **Delete face / heal** | Remove faces from a shell and close the gap |

#### 2.4 Continuity

Continuity describes how smoothly two surface patches meet along a shared edge.

| Level | Parametric | Geometric meaning | Visual consequence |
| --- | --- | --- | --- |
| **G0 / C0** | Position continuous | Surfaces touch with no gap | Visible crease |
| **G1** | Tangent-plane continuous | Surface normals match along the edge | No crease; reflections jump at curvature change |
| **G2** | Curvature continuous | Normals *and* normal curvature match | Smooth reflections, high-end aesthetics |
| **G3** | Rate of change of curvature continuous | Smoother curvature transition | Premium (Class-A style) surfacing |

**C** continuity (parametric) depends on the parameterization; **G** continuity (geometric) depends only on the shape. $C^n$ implies $G^n$ but not the reverse.

**Curve-level conditions for two cubic Bézier segments** with control points $P_0\ldots P_3$ and $Q_0\ldots Q_3$ meeting at $P_3=Q_0$:

- **G0:** $P_3=Q_0$
- **G1:** $P_2$, $P_3=Q_0$, and $Q_1$ are collinear with $Q_1$ on the opposite side of the joint from $P_2$
- **C1:** $P_3-P_2=Q_1-Q_0$ (equal tangent *vectors*, a stronger condition than G1)

The same conditions extend to Bézier surface patches along each shared boundary (the two rows of control points adjacent to the boundary must satisfy the collinearity/vector relationship at every boundary position).

(svg_diagram) G1 joint between two cubic Bézier segments:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 320" width="520" height="320" role="img" aria-label="G1 joint between two cubic Bezier curves (svg_diagram)">
<title>G1 Joint Between Two Cubic Bezier Segments (svg_diagram)</title>
<text x="260" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">G1 Joint Between Two Cubic Bezier Segments (svg_diagram)</text>
<polyline points="40,200 80,80 160,60 220,130" fill="none" stroke="#888" stroke-width="1.2" stroke-dasharray="5 4" />
<polyline points="220,130 262,179 340,220 440,120" fill="none" stroke="#888" stroke-width="1.2" stroke-dasharray="5 4" />
<path d="M40,200 C80,80 160,60 220,130" fill="none" stroke="#3568d4" stroke-width="3" />
<path d="M220,130 C262,179 340,220 440,120" fill="none" stroke="#d33" stroke-width="3" />
<line x1="160" y1="60" x2="262" y2="179" stroke="#2a9d3a" stroke-width="1.5" />
<circle cx="40" cy="200" r="5" fill="currentColor" />
<circle cx="80" cy="80" r="5" fill="currentColor" />
<circle cx="160" cy="60" r="5" fill="currentColor" />
<circle cx="220" cy="130" r="6" fill="#2a9d3a" />
<circle cx="262" cy="179" r="5" fill="currentColor" />
<circle cx="340" cy="220" r="5" fill="currentColor" />
<circle cx="440" cy="120" r="5" fill="currentColor" />
<text x="26" y="222" font-family="sans-serif" font-size="13" fill="currentColor">P0</text>
<text x="62" y="72" font-family="sans-serif" font-size="13" fill="currentColor">P1</text>
<text x="156" y="50" font-family="sans-serif" font-size="13" fill="currentColor">P2</text>
<text x="190" y="124" font-family="sans-serif" font-size="13" fill="currentColor">P3 = Q0</text>
<text x="270" y="190" font-family="sans-serif" font-size="13" fill="currentColor">Q1</text>
<text x="338" y="240" font-family="sans-serif" font-size="13" fill="currentColor">Q2</text>
<text x="446" y="116" font-family="sans-serif" font-size="13" fill="currentColor">Q3</text>
<text x="260" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">P2, P3 = Q0, Q1 are collinear (green line): tangent direction matches, so the joint is G1</text>
<text x="260" y="306" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">C1 would additionally require equal tangent vectors: P3 - P2 = Q1 - Q0</text>
</svg>

#### 2.5 Curvature and Quality Evaluation

For a point on a surface, the **principal curvatures** $\kappa_1,\kappa_2$ give:

$$K=\kappa_1\kappa_2\quad(\text{Gaussian curvature}),\qquad H=\tfrac{1}{2}(\kappa_1+\kappa_2)\quad(\text{mean curvature})$$

- $K=0$ everywhere: developable surface.
- $K>0$: dome-like (elliptic); $K<0$: saddle-like (hyperbolic).

Common visual diagnostics in CAD:

| Tool | What it reveals |
| --- | --- |
| **Zebra stripes** | Continuity across edges (broken or offset stripes show G0/G1 breaks) |
| **Curvature comb (curves)** | Curvature magnitude and sign changes along curves |
| **Gaussian/mean curvature maps** | Surface regions of high or sign-changing curvature |
| **Environment/reflection mapping, isophotes** | Reflection smoothness |
| **Deviation/analysis colors** | Distance between surfaces or against scan data |
| **Draft analysis** | Surface angle relative to a pull or build direction |

**Quality guidelines** (rules of thumb; practice varies by company and discipline [Inference]):

- Prefer lower degree (commonly cubic, sometimes quintic for high-continuity work) and as few spans as the shape allows.
- Keep control-point rows evenly spaced and well-ordered to avoid wiggles.
- Keep isoparametric (UV) layout aligned with the shape's flow lines.
- Avoid degenerate poles (collapsed edges) where possible, and place them away from critical regions.
- Rebuild over-complicated imported surfaces with a simpler control structure.

#### 2.6 Surface Offsetting and Thickening

An **offset surface** at distance $t$ along the normal is:

$$S_t(u,v)=S(u,v)+t\,\mathbf{n}(u,v)$$

Offsetting changes local radii of curvature: a surface patch with radius of curvature $\rho$ becomes radius $\rho+t$ when offset away from its center of curvature and $\rho-t$ when offset toward it. When $t\ge\rho_{min}$ (the smallest local radius of curvature on the side offset toward the center), the offset **self-intersects or collapses to a cusp**, producing an invalid result.

Consequences for AM:

- **Thickening a surface into a wall** of thickness $t$ fails or self-intersects wherever the surface curves more tightly than $t$ allows. Check minimum radius of curvature before choosing wall thickness.
- **Offsets of NURBS surfaces are generally not exactly NURBS**, so kernels approximate them within a tolerance. Very large offsets or complex surfaces can produce approximation artifacts.
- For uniform shells (vases, enclosures, lampshades), compare thickness with local curvature and with the process's minimum wall.

#### 2.7 From Surfaces to a Printable Solid

A printable solid needs a **closed, manifold, consistently oriented** boundary.

```mermaid
flowchart TD
    A["Curves and sketches<br/>section profiles, guides"] --> B["Create surfaces<br/>loft, sweep, boundary, network"]
    B --> C["Trim, extend, blend<br/>set G0/G1/G2 continuity"]
    C --> D["Analyze quality<br/>zebra, curvature, deviation"]
    D --> E{"Quality OK?"}
    E -- No --> B
    E -- Yes --> F["Knit / sew surfaces<br/>tolerance below process resolution"]
    F --> G{"Closed shell?<br/>no naked or non-manifold edges"}
    G -- No --> H["Repair gaps<br/>patch, extend, adjust tolerance"]
    H --> F
    G -- Yes --> I["Convert to solid<br/>or thicken to wall t"]
    I --> J["Validate<br/>volume > 0, min wall, self-intersection"]
    J --> K["Tessellate<br/>chord and angular tolerance"]
    K --> L["Export 3MF / STL / STEP"]
```

**Edge-manifold conditions for a watertight mesh or shell:**

- Every edge is shared by **exactly two** faces. An edge with one face is a **naked (free/open) edge**; an edge with three or more faces is **non-manifold**.
- Face orientations are consistent (all outward).
- No self-intersections or duplicate faces.

**Example: detecting naked edges in a triangle mesh**

```python
from collections import Counter

# Tetrahedron with vertices 0..3, but the face (1, 2, 3) is missing
tris = [(0, 2, 1), (0, 1, 3), (0, 3, 2)]

edge_count = Counter()
for a, b, c in tris:
    for e in ((a, b), (b, c), (c, a)):
        edge_count[tuple(sorted(e))] += 1

naked = sorted(e for e, n in edge_count.items() if n == 1)       # open edges
nonmanifold = sorted(e for e, n in edge_count.items() if n > 2)  # edges shared by 3+ faces
print(len(naked), naked, nonmanifold)
```

**Output**



```
3 [(1, 2), (1, 3), (2, 3)] []
```

The three naked edges outline the missing face; closing them would make the shell watertight. In CAD, the equivalent check reports free edges after knitting; the knit tolerance (the largest gap the system will close automatically) should be well below the printer's resolution so that sewing does not silently distort the shape.

#### 2.8 Tessellation of Surfaces

Slicers consume triangles, so each trimmed surface face is converted to a mesh. For a surface locally approximated by radius of curvature $R$, a chord of length $c$ deviates from the true surface by the **sagitta**:

$$s\approx\frac{c^2}{8R}\quad\Longrightarrow\quad c\approx\sqrt{8Rs}$$

**Worked Example:** $R=10\ \text{mm}$, allowed deviation $s=0.01\ \text{mm}$:

$$c\approx\sqrt{8(10)(0.01)}=\sqrt{0.8}\approx0.894\ \text{mm}$$

Around a full circle of this radius, that is $2\pi R/c\approx70$ to $71$ segments. Adaptive tessellators place small triangles in high-curvature regions and large triangles on flat or gently curved faces. Two tolerances usually control this: **chord (linear) deviation** and **angular deviation** between adjacent facet normals.

Choosing deviation far below the printer's resolution inflates the file without improving the part; choosing it too large produces visible faceting and dimensional error on curved surfaces.

#### 2.9 Worked Example: Evaluating a Bézier Patch

A bicubic Bézier patch has a $4\times4$ control net $P_{ij}=(10i,\,10j,\,z_{ij})$. The center four heights are $10$ and the border heights are $0$.

```python
import numpy as np
from math import comb

def bernstein(n, i, t):
    return comb(n, i) * t**i * (1 - t)**(n - i)

# 4x4 control net: x = 10*i, y = 10*j, z from the height table
z = np.array([[0,  0,  0, 0],
              [0, 10, 10, 0],
              [0, 10, 10, 0],
              [0,  0,  0, 0]], dtype=float)
P = np.array([[[10*i, 10*j, z[i, j]] for j in range(4)] for i in range(4)])

def patch_point(u, v):
    pt = np.zeros(3)
    for i in range(4):
        for j in range(4):
            pt += bernstein(3, i, u) * bernstein(3, j, v) * P[i, j]
    return pt

print(patch_point(0.5, 0.5))

# Regular 9x9 sampling grid -> triangle mesh count
n = 9
grid = [[patch_point(u, v) for v in np.linspace(0, 1, n)] for u in np.linspace(0, 1, n)]
print("triangles:", 2 * (n - 1) * (n - 1))
```

**Output**



```
[15.    15.     5.625]
triangles: 128
```

At $u=v=0.5$ the cubic Bernstein weights are $[1/8,\,3/8,\,3/8,\,1/8]$, so only the four center control points contribute to the height: $z=\left(\tfrac{3}{8}\right)^2\cdot10\cdot4=5.625$. The patch does not pass through its interior control points (it only approximates them), a defining property of Bézier and B-spline surfaces.

---

### Part 3: Combining Direct, Parametric, and Surface Techniques

| Task | Suggested approach |
| --- | --- |
| Configurable engineered part (bracket family, enclosure sizes) | Parametric solid with parameters and equations |
| Edit an imported STEP with no history | Direct modeling (move/offset/delete faces) |
| Add print clearance to existing holes/pins | Direct modeling: offset cylindrical faces by a clearance amount |
| Freeform housing, grip, or ergonomic handle | Surface modeling or SubD, then knit and thicken |
| Replace a flat face with a curved face on a solid | Surface body + *Replace Face* or trim-and-knit |
| Scan-based part (prosthetic socket, orthotic) | Mesh cleanup, then patch layout and NURBS fitting (reverse engineering), or direct mesh edits |
| Remove tiny details for analysis or to meet minimum feature size | Direct modeling defeature |
| Split a big part for a small build volume | Direct modeling split plus added alignment features |
| Lattice or field-driven interior | Implicit/field modeling combined with surface-defined boundary |

```mermaid
flowchart TD
    S["Start: what is the source geometry?"] --> Q1{"Existing neutral file<br/>no feature history?"}
    Q1 -- Yes --> D["Direct modeling<br/>heal, defeature, offset faces"]
    Q1 -- No --> Q2{"Freeform, organic,<br/>or high-continuity shape?"}
    Q2 -- Yes --> SF["Surface or SubD modeling<br/>then knit and thicken"]
    Q2 -- No --> Q3{"Needs parameters,<br/>families, or design tables?"}
    Q3 -- Yes --> PM["Parametric solid modeling"]
    Q3 -- No --> D
    SF --> H["Hybrid: add engineered features<br/>holes, bosses, interfaces"]
    PM --> H
    D --> H
    H --> V["Validate solid: manifold, min wall, units"]
    V --> X["Tessellate and export for slicing"]
```

---

### Part 4: Common Problems and Remedies

| Problem | Typical cause | Remedy |
| --- | --- | --- |
| Surfaces will not knit into a solid | Gaps larger than knit tolerance; missing face; mismatched edges | Inspect free edges; add a patch or fill surface; extend/trim; adjust tolerance within reason |
| Solid has non-manifold edges | Three or more faces share an edge; overlapping bodies | Split into separate bodies or remove duplicate faces; re-knit |
| Inverted normals | Reversed surface orientation | Flip surface direction before knitting |
| Thicken or shell fails | Thickness exceeds local radius of curvature; tiny edges | Reduce thickness, simplify the surface, split into sections, or rebuild the surface |
| Visible creases on a smooth surface | Only G0 continuity at the joint | Rebuild boundaries with G1/G2 matching; check with zebra stripes |
| Wavy or lumpy surface | Poor control-point distribution; high degree | Rebuild with fewer control points and lower degree |
| Delete-face heal fails | Neighbors cannot be extended to intersect (parallel or diverging) | Replace the face with a surface, or add bridging geometry manually |
| Move-face breaks fillets | Fillet tangency cannot be maintained | Remove fillet first, edit, then re-add it |
| Tiny sliver faces after boolean | Nearly coincident edges or faces | Align features to shared planes; clean up with face merge |
| Faceted curved surfaces after export | Coarse tessellation tolerance | Tighten chord/angular deviation to match process resolution |
| Dimension drift after many direct edits | No parameters; accumulated approximations | Verify critical dimensions by measurement; rebuild key features parametrically |
| Size mismatch after import | Unit mismatch (inch versus millimeter) | Confirm units on import; compare a known dimension |

---

### Part 5: Best Practices

**Direct modeling**

1. Verify the imported solid is valid and in millimeters before editing.
2. Make one edit at a time and check dimensions after each critical change.
3. Remove or edit fillets before moving faces they touch, then re-apply them.
4. Use **offset face** for uniform clearance compensation rather than moving faces individually.
5. Keep a copy of the original body for comparison and rollback.

**Surface modeling**

1. Build surfaces from clean, fair curves; surface quality cannot exceed curve quality.
2. Use the minimum control-point density that captures the shape.
3. Match continuity to the requirement: G0 for hidden joins, G1 for most functional joins, G2 or better where reflections or airflow matter.
4. Knit with a tolerance well below the printer resolution, and confirm the result is a single closed solid before export.
5. Check minimum radius of curvature before thickening; compare wall thickness with process minimums.
6. Keep trims simple and avoid surfaces with extreme aspect ratios or degenerate poles near important features.

**Both**

1. Final geometry should be a closed, manifold solid with positive volume.
2. Tessellate only at the end, using tolerances matched to the process.
3. Archive the native model (including history, if any) alongside the exported mesh as the source of truth.

**Conclusion**

Direct modeling and surface modeling extend the CAD toolkit beyond the feature tree. Direct modeling gives fast, history-free control over existing B-Rep geometry, making it ideal for repairing imported files and tailoring parts to a specific printer. Surface modeling supplies the mathematical machinery (NURBS, continuity, curvature control, offsets) for freeform shapes that cannot be captured by simple extrusions and revolves. Understanding how each technique manipulates the underlying B-Rep, and how surfaces are knitted, thickened, and tessellated into a watertight solid, allows designers to move reliably from concept or scan data to a printable result.

**Related Topics**

- Parametric solid modeling and feature-based design
- Boundary Representation (B-Rep) topology and Euler operators
- NURBS theory: knot vectors, degree elevation, knot insertion, and refinement
- Subdivision surface modeling and T-splines
- Class-A surfacing and curvature-continuity analysis
- Reverse engineering: scan data, mesh cleanup, patch layout, and surface fitting
- Mesh repair and watertightness checking
- Offset, shell, and thicken algorithms and their failure modes
- Tessellation algorithms and tolerance selection for STL/3MF
- Defeaturing and simplification for simulation and printing
- Implicit and field-based modeling for lattices and gradients
- Design for Additive Manufacturing: wall thickness, overhangs, and self-supporting angles