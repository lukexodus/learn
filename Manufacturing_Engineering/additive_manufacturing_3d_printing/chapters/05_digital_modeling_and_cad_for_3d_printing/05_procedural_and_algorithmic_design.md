## Procedural and Algorithmic Design


### Overview

**Procedural design** describes geometry as the *output of a process*: a sequence of rules, functions, and operations that takes inputs (parameters, data, random seeds, fields) and produces a shape. **Algorithmic design** emphasizes expressing the design logic as explicit algorithms (loops, recursion, conditionals, mathematical functions, optimization procedures). In practice the terms overlap and are often grouped under *computational design* or *generative design*.

The core idea is a change of what the designer authors. Instead of drawing the final shape, the designer writes (or wires together) the **generator**: the shape follows from the rules, so thousands of variants, complex repeating structures, and data-driven geometry become practical.

This matters for additive manufacturing (AM) because AM can fabricate geometry that is impractical to draw by hand: lattices with millions of struts, graded porous structures, Voronoi shells, topology-optimized forms, and mass-customized parts. Those shapes are naturally expressed as algorithms.

**Key Points**

- A procedural model separates **intent (rules and parameters)** from **instance (the geometry produced for one parameter set)**.
- Determinism, seeds, and versioned code make procedural designs **reproducible** and testable.
- Common building blocks: arrays and patterns, noise and mathematical fields, recursion and grammars (for example L-systems), Voronoi/Delaunay structures, implicit surfaces (signed distance fields, triply periodic minimal surfaces), and optimization.
- Generated geometry must still pass **AM validation**: watertight manifold mesh, minimum feature size, wall thickness, overhangs, powder/resin escape, and manageable file size.
- Resolution limits of the process should bound the algorithm's depth, density, and detail.

---

### 1. Terminology and Paradigms

| Term | Meaning | Typical example |
| --- | --- | --- |
| **Parametric design** | Geometry controlled by named parameters and constraints within a fixed model structure | A bracket whose width and hole size are editable |
| **Procedural design** | Geometry produced by a rule sequence, where structure itself can vary (counts, branching, recursion) | A tree whose branch count depends on a parameter |
| **Algorithmic design** | Designs expressed as explicit algorithms in code or node graphs | A spiral of seeds placed with the golden angle |
| **Generative design** | The computer explores many candidate solutions against goals and constraints | Topology optimization or evolutionary search |
| **Computational design** | Umbrella term for the above |  |
| **Implicit / field-based modeling** | Geometry defined by scalar fields, with the surface at a level set | Gyroid lattices, graded thickness |
| **Rule-based / grammar design** | Shapes grown by rewriting rules | L-systems, shape grammars |

| Authoring style | Tools (examples; availability and features change) | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Script-based CSG** | OpenSCAD | Simple, text-based, version-controllable | Limited surface editing, slow on heavy booleans |
| **Script-based B-Rep** | CadQuery, build123d, FreeCAD Python scripting, vendor APIs | Exact geometry, STEP export | Selection of faces/edges can be fragile |
| **Visual programming** | Grasshopper (Rhino), Dynamo, Blender Geometry Nodes, Houdini | Fast iteration, visible data flow | Large graphs become hard to maintain |
| **Implicit modelers** | nTop, libfive-style libraries, custom SDF code | Robust booleans, lattices, gradients | Needs meshing/contouring before many slicers |
| **General-purpose languages** | Python (numpy, trimesh, scikit-image), others | Total flexibility, optimization, data integration | You build everything yourself |

---

### 2. Anatomy of a Procedural Model

A procedural design can be viewed as a pipeline (a directed acyclic graph) of **generators**, **modifiers**, **evaluators**, and **exporters**:

$$G=\mathrm{export}\Big(\mathrm{validate}\big(\mathrm{modify}(\mathrm{generate}(\mathbf{p},\,s))\big)\Big)$$

where $\mathbf{p}$ is the parameter vector and $s$ is a random seed (if randomness is used).

```mermaid
flowchart TD
    P["Inputs<br/>parameters, data, seed"] --> G["Generators<br/>patterns, curves, fields, grammars"]
    G --> M["Modifiers<br/>booleans, offsets, blends, trims"]
    M --> V{"Validation<br/>watertight, min wall,<br/>min feature, overhangs"}
    V -- Fail --> A["Adjust parameters<br/>or constraints"]
    A --> G
    V -- Pass --> E["Export<br/>STL / 3MF / STEP"]
    E --> S["Slicer and print"]
    S --> F["Measure result<br/>calibrate parameters"]
    F --> P
```

**Principles of robust procedural models**

| Principle | Practice |
| --- | --- |
| **Determinism** | Same inputs and seed yield the same geometry; record the seed with the output |
| **Parameter validation** | Reject or clamp values that would break the model (negative thickness, zero counts) |
| **Separate data from geometry** | Compute positions/values first, build geometry last |
| **Units** | Work in millimeters throughout |
| **Composability** | Small functions with clear inputs/outputs |
| **Testability** | Assert volume, bounding box, watertightness for known parameter sets |
| **Version control** | Keep source and parameter files in version control and tag printed variants |
| **Resolution awareness** | Cap recursion depth, density, and detail at what the process can resolve |

---

### 3. Algorithmic Building Blocks

#### 3.1 Patterns and Arrays

| Pattern | Rule | Notes |
| --- | --- | --- |
| **Linear array** | $\mathbf{p}_i=\mathbf{p}_0+i\,\mathbf{d}$ | Rows, ribs, vents |
| **Rectangular grid** | $\mathbf{p}_{ij}=\mathbf{p}_0+i\,\mathbf{d}_x+j\,\mathbf{d}_y$ | Hole arrays, pegboards |
| **Polar array** | $\theta_i=2\pi i/n$, $\mathbf{p}_i=\mathbf{c}+r(\cos\theta_i,\sin\theta_i)$ | Bolt circles, gear teeth |
| **Spiral** | $r=a+b\theta$ | Coils, volutes |
| **Phyllotaxis (Vogel model)** | $r_n=c\sqrt n,\ \theta_n=n\cdot137.508^\circ$ | Even packing, sunflower patterns |

The **golden angle** is $360^\circ\left(1-\tfrac1\varphi\right)\approx137.508^\circ$ with $\varphi=\tfrac{1+\sqrt5}{2}$. Using $r\propto\sqrt n$ keeps the point density uniform.

```openscad
// Phyllotaxis plate: n bosses on a base disc (all units mm)
n = 200;  c = 2.0;  golden = 137.508;   // degrees

cylinder(r = c * sqrt(n) + 2, h = 1, $fn = 120);      // connecting base

for (i = [1 : n]) {
    r = c * sqrt(i);
    a = i * golden;
    translate([r * cos(a), r * sin(a), 1])
        cylinder(d = 1.2 + 0.004 * i, h = 2, $fn = 24);   // boss grows slowly outward
}
```

#### 3.2 Interpolation, Remapping, and Easing

Procedural designs constantly map one range to another.

- **Linear interpolation:** $\mathrm{lerp}(a,b,t)=a+t(b-a)$
- **Remap:** $y=y_0+\dfrac{x-x_0}{x_1-x_0}(y_1-y_0)$
- **Smoothstep:** $s(t)=3t^2-2t^3$ for $t\in[0,1]$ (zero slope at both ends)

Example: a strut diameter varying from $0.8\ \text{mm}$ at the base ($z=0$) to $1.6\ \text{mm}$ at the top ($z=40$) is $d(z)=\mathrm{lerp}(0.8,1.6,z/40)$; at $z=10$, $d=1.0\ \text{mm}$.

#### 3.3 Noise, Randomness, and Seeds

| Function | Description | Use |
| --- | --- | --- |
| **Pseudo-random numbers** | Reproducible sequence from a seed | Scatter, jitter |
| **Perlin / simplex noise** | Smooth, spatially coherent random field | Organic surfaces, texture displacement |
| **Fractal (fBm) noise** | $\sum_k a^k\,n(2^k\mathbf{x})$ | Natural-looking detail at multiple scales |
| **Worley (cellular) noise** | Distance to nearest random seed point | Voronoi-like patterns |
| **Poisson-disk sampling** | Random points with a minimum spacing | Evenly spaced random seeds |

Always **fix and store the seed**; otherwise a design cannot be regenerated exactly.

#### 3.4 Voronoi and Delaunay Structures

A **Voronoi diagram** partitions space into cells, each containing all points closer to one seed than to any other. Its dual, the **Delaunay triangulation**, connects seeds whose cells share a boundary and maximizes the minimum angle among triangulations of the same points.

AM uses:

- **Voronoi skeletons/shells:** cell edges thickened into struts or cell walls offset into sheets, for lightweight, organic structures.
- **Lloyd relaxation:** repeatedly move each seed to its cell's centroid to produce more uniform cells.
- **Density-graded seeding:** more seeds where stiffness is needed (seed density as a function of a field).

Printability depends on strut thickness, cell size, and the minimum angle between joining struts.

#### 3.5 Recursion, L-Systems, and Grammars

An **L-system** rewrites symbols in parallel according to rules, then interprets the final string geometrically (for example with a turtle that moves forward on `F` and turns on `+`/`-`).

Koch curve rule: $F\rightarrow F+F--F+F$ with a $60^\circ$ turning angle. At iteration $n$ the curve has $4^n$ segments of length $3^{-n}$ (relative to the starting length), so its length is $(4/3)^n$.

**Resolution-limited recursion depth.** If the starting edge is $L_0$ and the smallest feature the process can produce is $\ell_{min}$, recursion should stop at:

$$n_{max}=\left\lfloor\log_3\frac{L_0}{\ell_{min}}\right\rfloor$$

For $L_0=60\ \text{mm}$ and $\ell_{min}=0.8\ \text{mm}$: $\log_3(75)\approx3.93$, so $n_{max}=3$. Deeper iterations create geometry below the process resolution.

```python
import math

rules = {"F": "F+F--F+F"}

def expand(axiom, rules, n):
    s = axiom
    for _ in range(n):
        s = "".join(rules.get(ch, ch) for ch in s)   # parallel rewriting
    return s

def turtle(s, step, angle_deg=60):
    x = y = a = 0.0
    pts = [(x, y)]
    for ch in s:
        if ch == "F":
            x += step * math.cos(math.radians(a))
            y += step * math.sin(math.radians(a))
            pts.append((x, y))
        elif ch == "+":
            a += angle_deg
        elif ch == "-":
            a -= angle_deg
    return pts

for n in range(4):
    s = expand("F", rules, n)
    step = (1 / 3) ** n
    pts = turtle(s, step)
    segs = len(pts) - 1
    print(n, segs, round(segs * step, 4))
```

**Output**



```
0 1 1.0
1 4 1.3333
2 16 1.7778
3 64 2.3704
```

(svg_diagram) Koch curve iterations 0, 1, 2:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 410" width="540" height="410" role="img" aria-label="Koch curve iterations (svg_diagram)">
<title>Koch Curve Iterations 0 to 2 (svg_diagram)</title>
<text x="270" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Koch Curve Iterations 0 to 2 (svg_diagram)</text>
<text x="60" y="52" font-family="sans-serif" font-size="12" fill="currentColor">n = 0: 1 segment, length 1</text>
<polyline points="60,70 460,70" fill="none" stroke="#3568d4" stroke-width="2.5" />
<text x="60" y="130" font-family="sans-serif" font-size="12" fill="currentColor">n = 1: 4 segments, length 4/3</text>
<polyline points="60,210 193.3,210 260,94.5 326.7,210 460,210" fill="none" stroke="#2a9d3a" stroke-width="2.5" />
<text x="60" y="236" font-family="sans-serif" font-size="12" fill="currentColor">n = 2: 16 segments, length 16/9</text>
<polyline points="60,360 104.4,360 126.7,321.5 148.9,360 193.3,360 215.6,321.5 193.3,283 237.8,283 260,244.5 282.2,283 326.7,283 304.4,321.5 326.7,360 371.1,360 393.3,321.5 415.6,360 460,360" fill="none" stroke="#d33" stroke-width="2.5" />
<text x="270" y="392" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Each segment is replaced by four segments one third as long; stop at the process resolution</text>
</svg>

**Shape grammars and growth rules** generalize this idea: rules that replace shapes with other shapes (for example, subdividing a facade into panels, branching structures for supports, or space-colonization algorithms for tree-like supports and vascular networks).

#### 3.6 Cellular Automata, Reaction-Diffusion, and Growth

- **Cellular automata** update each grid cell from its neighbors' states; used to generate porous or maze-like structures.
- **Reaction-diffusion** (for example, Gray-Scott systems) generates spots and stripes that can be thresholded into perforation patterns or textures.
- **Differential growth** simulates edge growth with repulsion to create folded, coral-like forms.

These are simulation-driven: the result depends on timestep and iteration count, so record them with the seed for reproducibility.

---

### 4. Implicit and Field-Based Modeling

#### 4.1 Signed Distance Fields

A **signed distance function (SDF)** $f(\mathbf{p})$ returns the distance from point $\mathbf{p}$ to the nearest surface, negative inside and positive outside. The surface is the zero level set $f=0$. A sphere of radius $r$ at center $\mathbf{c}$:

$$f(\mathbf{p})=\lVert\mathbf{p}-\mathbf{c}\rVert-r$$

| Operation | Formula |
| --- | --- |
| Union | $\min(f_a,f_b)$ |
| Intersection | $\max(f_a,f_b)$ |
| Difference $A\setminus B$ | $\max(f_a,-f_b)$ |
| Offset (grow by $t$) | $f-t$ |
| Shell of thickness $t$ | $\lvert f\rvert-\tfrac{t}{2}$ |
| Smooth union (polynomial, blend width $k$) | $\mathrm{smin}(a,b,k)=\min(a,b)-\dfrac{h^2k}{4}$ with $h=\dfrac{\max(k-\lvert a-b\rvert,\,0)}{k}$ |

The min/max booleans give correct zero level sets, though the result is not an exact distance field far from the surface. Smooth blending produces fillet-like transitions that are hard to create with boundary-representation booleans.

**Advantages:** booleans never fail topologically, offsets and shells are trivial, and fields can be varied smoothly in space. **Costs:** a surface must be extracted by sampling.

#### 4.2 Surface Extraction and Sampling Cost

Slicers need triangles, so the field is sampled on a grid and contoured, most commonly with **marching cubes** (each grid cell is classified by which of its 8 corners are inside; 256 corner configurations reduce to 15 unique cases) or **dual contouring** (can preserve sharp features by placing vertices using gradient information).

A grid of spacing $h$ over a region of size $S^3$ has:

$$N=\left(\frac{S}{h}\right)^3\ \text{cells}$$

For $S=100\ \text{mm}$ and $h=0.1\ \text{mm}$, $N=10^9$, which is impractical for dense arrays, so production tools use sparse structures (octrees, sparse voxel grids) or evaluate lazily. Features smaller than about $2h$ are not captured reliably.

#### 4.3 Triply Periodic Minimal Surface (TPMS) Lattices

TPMS structures are smooth, periodic, self-connected surfaces approximated by trigonometric level sets. With coordinates scaled by $k=2\pi/L$ (cell size $L$), so $x=kX$ and so on:

| Structure | Level-set function $f(x,y,z)$ |
| --- | --- |
| **Gyroid** | $\sin x\cos y+\sin y\cos z+\sin z\cos x$ |
| **Schwarz P** | $\cos x+\cos y+\cos z$ |
| **Schwarz D (diamond)** | $\sin x\sin y\sin z+\sin x\cos y\cos z+\cos x\sin y\cos z+\cos x\cos y\sin z$ |

Two ways to make a solid:

- **Skeletal (solid-network):** solid where $f\le c$. The offset constant $c$ controls volume fraction.
- **Sheet-based:** solid where $\lvert f\rvert\le\delta$, a wall around the zero surface.

For a sheet with $\lvert f\rvert\le\delta$, the local wall thickness is, to first order:

$$t\approx\frac{2\delta}{\lVert\nabla f\rVert}$$

so the thickness is *not* uniform unless the gradient magnitude is. For thin walls the relative density is approximately the surface area per cell times thickness over cell volume:

$$\rho_{rel}\approx\frac{a_s\,t}{L}$$

where $a_s$ is the surface area per unit-cell face area ($\approx3.09$ for the gyroid, $\approx2.35$ for Schwarz P, and $\approx3.84$ for Schwarz D; approximate literature values). For a gyroid with $L=10\ \text{mm}$ and $t=0.5\ \text{mm}$: $\rho_{rel}\approx3.09(0.5)/10\approx0.155$.

**Grading.** Because $L$, $\delta$, and $c$ may be functions of position, one can create lattices whose cell size or density varies smoothly, for example denser near load paths:

$$f\big(\mathbf{x}\big)=\sin\!\big(k(\mathbf{x})X\big)\cdots,\qquad c=c(\mathbf{x})$$

(Spatially varying $k$ requires care so that the phase stays continuous; implementations typically warp the coordinates rather than scale them directly.)

**Example: sheet gyroid with marching cubes**

```python
import numpy as np
from skimage import measure
import trimesh

L, size, h, delta = 10.0, 30.0, 0.25, 0.35      # cell, block edge, grid step, half-thickness (mm)
n = int(size / h) + 1
ax = np.linspace(0, size, n)
X, Y, Z = np.meshgrid(ax, ax, ax, indexing="ij")
k = 2 * np.pi / L

f = (np.sin(k*X)*np.cos(k*Y) + np.sin(k*Y)*np.cos(k*Z) + np.sin(k*Z)*np.cos(k*X))
g = np.abs(f) - delta                             # negative inside the sheet
g = np.pad(g, 1, mode="constant", constant_values=1.0)   # outside padding closes the mesh

verts, faces, _, _ = measure.marching_cubes(
    g, level=0.0, spacing=(h, h, h), gradient_direction="ascent")  # object is the lower side
verts -= h                                        # undo the padding offset

mesh = trimesh.Trimesh(verts, faces)
trimesh.repair.fix_normals(mesh)
print("watertight:", mesh.is_watertight, "| volume (mm^3):", round(mesh.volume, 1))
mesh.export("gyroid_block.stl")
```

Library behavior (argument names, orientation conventions) can differ between versions, so verify the printed checks (watertight, positive volume) and inspect the result in a slicer. The block's cut faces here are closed by the padding step; thin walls near the block boundary may be clipped.

#### 4.4 Strut-Based Lattices

| Unit cell | Strut layout | Approximate relative density (slender struts, node overlap ignored) |
| --- | --- | --- |
| **Simple cubic (SC)** | 3 orthogonal struts per cell | $\rho\approx\dfrac{3\pi}{4}\left(\dfrac dL\right)^2$ |
| **Body-centered cubic (BCC)** | 8 half-diagonals from corners to center | $\rho\approx\sqrt3\,\pi\left(\dfrac dL\right)^2$ |
| **Octet truss, diamond, and others** | Face-diagonal or tetrahedral layouts | Cell-specific formulas |

Here $d$ is the strut diameter and $L$ the cell edge. Node overlap makes these estimates high at larger $d/L$.

**Worked Example.** Choose a simple cubic lattice with $L=5\ \text{mm}$ and target $\rho=0.10$:

$$d=L\sqrt{\frac{4\rho}{3\pi}}=5\sqrt{\frac{0.4}{9.4248}}\approx5(0.2060)\approx1.03\ \text{mm}$$

Orientation matters for AM. In a BCC lattice with its cell axes aligned to the build axes, struts make about $35.3^\circ$ with the horizontal (steeper than $45^\circ$ from vertical), so they may need support in processes with a $45^\circ$ self-supporting limit. In a simple cubic lattice the horizontal struts are bridges. Rotating the lattice relative to the build direction, or choosing a cell with more favorable angles, is a common design parameter. Minimum strut diameters and cell sizes depend strongly on process and material (a few tenths of a millimeter for fine metal powder processes, around a millimeter or more for typical filament printing) [Inference: process- and machine-dependent; calibrate with test prints].

---

### 5. Optimization and Generative Design

#### 5.1 Topology Optimization

Topology optimization distributes material in a design domain to optimize an objective under constraints. The common density-based **SIMP** formulation assigns each finite element a density $\rho_e\in[\rho_{min},1]$ and penalizes intermediate values:

$$E(\rho_e)=E_{min}+\rho_e^{\,p}\,(E_0-E_{min}),\qquad p\approx3$$



$$\min_{\boldsymbol\rho}\;c=\mathbf F^T\mathbf u\quad\text{s.t.}\quad K(\boldsymbol\rho)\,\mathbf u=\mathbf F,\quad\sum_e\rho_e v_e\le f\,V_0$$

where $c$ is compliance (inverse stiffness), $K$ the stiffness matrix, $\mathbf u$ the displacement vector, $\mathbf F$ the load vector, $v_e$ element volumes, $f$ the allowed volume fraction, and $V_0$ the domain volume. A **density filter** controls the minimum feature size by averaging within radius $r_{min}$:

$$\tilde\rho_e=\frac{\sum_i w_{ei}\,v_i\,\rho_i}{\sum_i w_{ei}\,v_i},\qquad w_{ei}=\max\big(0,\,r_{min}-\mathrm{dist}(e,i)\big)$$

**AM-specific considerations:**

- Set $r_{min}$ so features exceed the process's minimum feature size.
- Use overhang or build-direction constraints, or plan to add supports.
- The raw density field is *not* a printable model; it must be thresholded, smoothed, converted to a mesh or implicit body, and verified (stress, thickness, watertightness).
- Results are mesh- and parameter-dependent and may be local optima.

#### 5.2 Evolutionary and Search-Based Methods

A **genetic algorithm (GA)** evolves a population of parameter vectors:

1. **Initialize** a random population.
2. **Evaluate** a fitness function for each candidate (for example, mass, simulated stiffness, print time).
3. **Select** parents (tournament or rank selection).
4. **Crossover and mutate** to create offspring.
5. **Repeat** until convergence or a generation limit.

For several competing goals, the result is a **Pareto front**: the set of designs where improving one objective necessarily worsens another. A designer then chooses among Pareto-optimal designs using priorities the algorithm does not know.

```mermaid
flowchart TD
    A["Define goals, constraints,<br/>loads, materials, process limits"] --> B["Generate candidates<br/>random, GA, or optimizer"]
    B --> C["Build geometry<br/>parametric / implicit model"]
    C --> D["Evaluate<br/>simulation, mass, print metrics"]
    D --> E{"Constraints met?"}
    E -- No --> F["Penalize or discard"]
    E -- Yes --> G["Rank by objectives<br/>Pareto front"]
    F --> H{"Stop criterion?"}
    G --> H
    H -- No --> I["Select, recombine, mutate"]
    I --> B
    H -- Yes --> J["Designer selects candidate"]
    J --> K["Post-process<br/>smooth, verify, add interfaces"]
    K --> L["Export for printing"]
```

#### 5.3 Parameter Sweeps and Surrogates

- **Parameter sweep / design of experiments (DOE):** evaluate the model on a grid or sampled set of parameters.
- **Surrogate models:** fit a fast approximation (regression, Gaussian process, neural network) to expensive simulation results, then optimize on the surrogate and verify the best candidates with the full model.
- Cost grows quickly with the number of parameters: a full factorial design with $m$ levels for each of $d$ parameters needs $m^d$ evaluations (for example, $5^6=15{,}625$), which motivates sampling methods.

---

### 6. Procedural Control of the Printing Process Itself

Algorithmic design can act at the **toolpath** level as well as at the geometry level: spiral (vase) paths, non-planar layers, variable-density infill, and custom G-code generated directly by a script.

**Extrusion per path length.** For a deposited line of width $w$ and height $h$, the filament length to feed per millimeter of path is:

$$k=\frac{w\,h}{\pi\left(d_f/2\right)^2}$$

For $w=0.45\ \text{mm}$, $h=0.2\ \text{mm}$, $d_f=1.75\ \text{mm}$: $k=\dfrac{0.09}{2.405}\approx0.0374\ \text{mm of filament per mm of path}$ (a $50\ \text{mm}$ line needs about $1.87\ \text{mm}$ of filament, before any flow-rate calibration).

```python
import math

w, h, df = 0.45, 0.20, 1.75                  # line width, layer height, filament diameter (mm)
k = w * h / (math.pi * (df / 2) ** 2)        # filament mm per mm of path
R, layers, seg = 20.0, 3, 72                 # circle radius, layer count, segments per circle
cx = cy = 100.0

lines = ["G21", "G90", "M83"]                # mm, absolute XYZ, relative extrusion
for layer in range(layers):
    lines.append(f"G1 Z{h * (layer + 1):.2f} F600")
    for i in range(seg + 1):
        a = 2 * math.pi * i / seg
        x, y = cx + R * math.cos(a), cy + R * math.sin(a)
        if i == 0:
            lines.append(f"G0 X{x:.3f} Y{y:.3f} F6000")
        else:
            d = math.hypot(x - px, y - py)
            lines.append(f"G1 X{x:.3f} Y{y:.3f} E{k * d:.4f} F1800")
        px, py = x, y

print(len(lines))
print("\n".join(lines[:6]))
```

**Output**



```
225
G21
G90
M83
G1 Z0.20 F600
G0 X120.000 Y100.000 F6000
G1 X119.924 Y101.743 E0.0653 F1800
```

This minimal script omits heating, homing, priming, retraction, cooling, and layer-change logic; G-code dialects (Marlin, Klipper, RepRapFirmware) differ in commands and behavior, so any generated code must be validated for the specific machine and simulated before use.

---

### 7. Validating Generated Geometry for AM

Procedural generators can produce valid-looking but unprintable models. Build checks into the pipeline.

| Check | Method | Typical action on failure |
| --- | --- | --- |
| **Watertight, manifold mesh** | Edge-use counts (each edge shared by exactly 2 faces); positive signed volume | Repair, re-contour at finer resolution, or fix the generator |
| **Minimum wall / strut thickness** | Ray casting along inward normals; medial-axis or sphere-fitting analysis | Increase thickness parameter; clamp parameters |
| **Minimum feature size** | Compare the smallest edge/gap/hole with the process limit | Limit recursion/density; thicken |
| **Overhang angle** | Facet normal test $\hat{\mathbf n}\cdot\hat{\mathbf z}<-\sin\theta_{max}$ | Reorient, add supports, or modify angles |
| **Trapped volumes** | Connected-component analysis of empty space | Add drain/escape holes or choose open-cell lattices |
| **Powder or resin removal paths** | Check lattice and cavity connectivity to the outside | Open channels; adjust cell design |
| **Dimensional accuracy** | Compare bounding boxes and key dimensions | Calibrate scale and compensation parameters |
| **File size** | Triangle count and file format | Use adaptive contouring, decimation within tolerance, or lattice-aware formats |

**File size explosion.** Triangle count grows with cell count and with the inverse square of the mesh edge length. A lattice with a million struts can produce hundreds of millions of triangles. The 3MF format includes a Beam Lattice Extension that stores struts as beams (endpoints and radii) instead of triangles, though support depends on the software chain [Inference: verify support in the specific slicer or printer software]. Implicit representations can also be sliced directly by some tools without creating a triangle mesh.

**Testing procedural models.** Treat the generator like software:

```python
def test_bracket_volume_and_bbox():
    part = make_bracket(length=60, width=30, thickness=4)
    bb = part.val().BoundingBox()
    assert abs(bb.xlen - 60) < 1e-6 and abs(bb.zlen - 4) < 1e-6
    assert part.val().Volume() > 0
```

(`make_bracket` stands for any generator function; the same pattern applies to meshes: assert watertightness, bounding box, minimum wall, and volume range for known parameter sets.)

---

### 8. Workflow and Best Practices

1. **Define the problem and constraints first:** envelope, loads, materials, process (FFF, resin, powder bed), minimum features, orientation.
2. **Choose the representation:** B-Rep scripting for exact engineering features; implicit/field modeling for lattices and gradients; meshes for organic or scan-based forms.
3. **Parameterize deliberately:** expose a small set of meaningful parameters, with sensible ranges and units.
4. **Fix randomness:** store seeds; version the code; archive parameter sets with each print.
5. **Build in process limits:** derive minimum thickness, maximum recursion depth, and cell size from machine capability.
6. **Validate automatically:** run geometry checks on every generated variant.
7. **Control file size:** match sampling and tessellation to the process resolution.
8. **Calibrate with test coupons:** print small samples to check strut diameters, clearances, and porosity before scaling up.
9. **Close the loop:** feed measured results (dimensions, weight, strength) back into the parameters.
10. **Document the algorithm:** record the rules and their rationale so the design can be reproduced and modified.

| Common pitfall | Cause | Remedy |
| --- | --- | --- |
| Non-reproducible results | Unseeded randomness; floating-point or library differences | Fix seeds; pin library versions |
| Parameter combinations fail | No validation of ranges | Add guard clauses and clamp values |
| Details vanish when printed | Features below process resolution | Cap depth/density; add minimum-feature rules |
| Huge, slow files | Over-fine sampling or tessellation | Adaptive resolution; beam-based lattices; decimation within tolerance |
| Lattice fails to depowder or drain | Closed cells, no escape paths | Choose open-cell designs; add holes |
| Optimization result unprintable | No manufacturing constraints; raw density field | Add filters, overhang limits; post-process and verify |
| Local minima or biased results | Single starting point, narrow search | Multiple runs, varied seeds, broader sampling |

**Conclusion**

Procedural and algorithmic design shifts the designer's effort from drawing individual shapes to authoring the rules that generate them. Patterns, noise, recursion, Voronoi structures, implicit fields, lattices, and optimization algorithms give access to geometry that is difficult or impossible to create manually, and AM is uniquely able to fabricate it. The cost is responsibility for **validity**: every generator must respect the process's resolution, thickness, overhang, and file-size limits, and must be reproducible and tested like any other piece of engineering software.

**Related Topics**

- Parametric and feature-based modeling
- Implicit modeling, signed distance fields, and level-set methods
- TPMS and strut lattice design: unit cells, grading, and homogenization
- Voronoi and Delaunay methods, Lloyd relaxation, and stochastic foams
- Topology optimization (SIMP, level-set, density filtering, overhang constraints)
- Evolutionary algorithms, multi-objective optimization, and surrogate modeling
- L-systems, shape grammars, and space-colonization algorithms
- Marching cubes, dual contouring, and sparse voxel structures (octrees, VDB)
- Mesh validation and repair for generated geometry
- Non-planar slicing, custom toolpath generation, and G-code scripting
- 3MF Beam Lattice and other compact lattice representations
- Design for Additive Manufacturing: minimum features, overhangs, and powder/resin removal