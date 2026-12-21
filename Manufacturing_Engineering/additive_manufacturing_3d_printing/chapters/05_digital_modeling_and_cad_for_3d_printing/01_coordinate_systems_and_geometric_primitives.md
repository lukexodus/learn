## Coordinate Systems and Geometric Primitives


### Overview

Every 3D-printed part begins as a numerical description of geometry placed in a coordinate system. Two foundations underpin that description:

1. **Coordinate systems** define how positions and directions are measured: the axes, the origin, the handedness, the units, and the transformations that relate one frame to another (part frame, build-platform frame, machine frame).
2. **Geometric primitives** are the elementary building blocks (points, lines, curves, planes, surfaces, and basic solids such as boxes, cylinders, spheres, cones, and tori) from which CAD models, tessellated meshes, toolpaths, and slice contours are constructed.

A mistake in either layer (a wrong unit, a mirrored axis, a poorly tessellated cylinder, a misplaced origin) typically surfaces downstream as a dimensionally wrong part, a failed print, or a collision. This reference covers both topics in depth, from CAD sketching through STL/3MF export, slicing, G-code, and machine kinematics.

**Key Points**

- Additive manufacturing (AM) almost universally uses a **right-handed Cartesian** frame with **+Z as the build direction** (up, away from the build platform).
- A single part passes through several frames: model/local, assembly/world, build-platform, and machine. Each hop is a rigid (or scaling) transformation, usually a $4\times4$ homogeneous matrix.
- CAD kernels store exact primitives (analytic surfaces, NURBS); AM file formats such as STL store only **planar triangles**, so curved primitives become approximations controlled by a tessellation tolerance.
- Slicing is, at its core, the intersection of the model with horizontal planes $z=c$; G-code then maps the resulting 2D contours back into machine coordinates.

---

### Part 1: Coordinate Systems

#### 1.1 Cartesian Coordinates and Handedness

A 3D Cartesian system uses three mutually perpendicular axes $X$, $Y$, $Z$ meeting at the origin $O=(0,0,0)$. A point is an ordered triple $\mathbf{p}=(x,y,z)$.

**Right-handed rule:** pointing the right-hand fingers along $+X$ and curling them toward $+Y$ puts the thumb along $+Z$. Equivalently:

$$\hat{x}\times\hat{y}=\hat{z}$$

Handedness matters because:

- Triangle **winding order** (and therefore outward normals in STL) is defined by the right-hand rule.
- Rotation direction (positive angle = counter-clockwise when viewed from the positive axis toward the origin) depends on handedness.
- Importing a model from a left-handed environment without correction yields a **mirrored** part.

**Standard AM convention:** $X$ and $Y$ lie in the build plane; $+Z$ points upward, away from the build platform. Layers stack along $Z$.

(svg_diagram) Right-handed build frame:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 340" width="520" height="340" role="img" aria-label="Right-handed build coordinate system (svg_diagram)">
<title>Right-Handed Build Coordinate System (svg_diagram)</title>
<text x="260" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Right-Handed Build Coordinate System (svg_diagram)</text>
<polygon points="140,270 340,270 410,210 210,210" fill="#888" fill-opacity="0.18" stroke="#888" stroke-width="1.5" />
<text x="275" y="245" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">build platform (XY plane, Z = 0)</text>
<line x1="140" y1="270" x2="390" y2="270" stroke="#d33" stroke-width="3" marker-end="url(#arrX)" />
<line x1="140" y1="270" x2="240" y2="187" stroke="#2a9d3a" stroke-width="3" marker-end="url(#arrY)" />
<line x1="140" y1="270" x2="140" y2="80" stroke="#3568d4" stroke-width="3" marker-end="url(#arrZ)" />
<text x="398" y="275" font-family="sans-serif" font-size="16" font-weight="bold" fill="#d33">+X</text>
<text x="246" y="187" font-family="sans-serif" font-size="16" font-weight="bold" fill="#2a9d3a">+Y</text>
<text x="148" y="82" font-family="sans-serif" font-size="16" font-weight="bold" fill="#3568d4">+Z (build direction)</text>
<circle cx="140" cy="270" r="4" fill="currentColor" />
<text x="60" y="292" font-family="sans-serif" font-size="12" fill="currentColor">O (0, 0, 0)</text>
<text x="260" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Origin placement varies: front-left corner or bed center depending on machine/firmware</text>
</svg>

#### 1.2 Cylindrical and Spherical Coordinates

Non-Cartesian systems arise in AM hardware (delta, polar, and rotary-axis machines) and in geometric definitions of round features.

**Cylindrical** $(r,\theta,z)$:

$$x=r\cos\theta,\quad y=r\sin\theta,\quad z=z$$

**Spherical** $(\rho,\theta,\phi)$ with $\theta$ the azimuth in the XY plane and $\phi$ the polar angle from $+Z$:

$$x=\rho\sin\phi\cos\theta,\quad y=\rho\sin\phi\sin\theta,\quad z=\rho\cos\phi$$

Conventions for $\theta$ and $\phi$ differ between textbooks and software (physics vs. mathematics conventions swap their roles), so always confirm which one a tool uses.

#### 1.3 The Chain of Reference Frames

A part is described and manipulated in several frames during its journey from CAD to a finished print.

| Frame | Purpose | Typical origin |
| --- | --- | --- |
| **Sketch (2D) frame** | Coordinates of 2D entities on a sketch plane | Sketch origin projected from a datum |
| **Model / local / part frame** | Geometry of one part as authored in CAD | Part origin chosen by designer (often a datum or feature) |
| **Assembly / world frame** | Placement of multiple parts relative to each other | Assembly origin |
| **Build-platform frame** | Placement of parts on the plate in the slicer or nesting software | Plate corner or plate center |
| **Machine frame** | Absolute positions the motion system reports after homing | Home position / endstops |
| **Work / offset frame** | Machine frame shifted by offsets (home offset, nozzle offset, probe offset, mesh compensation) | Firmware-defined |
| **Actuator / joint space** | Motor positions or joint angles | Motor zero |

Mapping a point between frames is a composition of transformations. Using the notation ${}^{A}T_{B}$ for "the pose of frame $B$ expressed in frame $A$":

$$\mathbf{p}_{machine}={}^{machine}T_{plate}\;{}^{plate}T_{model}\;\mathbf{p}_{model}$$

```mermaid
flowchart LR
    A["2D sketch primitives<br/>points, lines, arcs, splines"] --> B["CAD features<br/>extrude, revolve, primitives"]
    B --> C["B-Rep solid<br/>model / part frame"]
    C --> D["Assembly placement<br/>world frame"]
    D --> E["Tessellation<br/>triangle mesh"]
    E --> F["STL / 3MF / AMF export<br/>units + handedness"]
    F --> G["Slicer<br/>build-platform frame"]
    G --> H["Slice contours<br/>planes z = k*h"]
    H --> I["Toolpaths<br/>perimeters, infill, supports"]
    I --> J["G-code<br/>machine / work frame"]
    J --> K["Kinematics<br/>motor or joint space"]
```

#### 1.4 Units

- CAD systems carry an explicit **unit system** (mm, in, etc.) per document.
- **STL is unitless.** It stores bare floating-point numbers; the receiving slicer assumes a unit (most commonly millimeters). Exporting inches and importing as millimeters yields a part that is $1/25.4$ of the intended size.
- **3MF** carries an explicit unit attribute (micron, millimeter, centimeter, inch, foot, meter, with millimeter as the default). **AMF** also carries units.
- G-code selects units with `G21` (millimeters) or `G20` (inches); the vast majority of FFF firmware operates in millimeters.

**Practical rule:** model in millimeters, export in millimeters, and verify the bounding box in the slicer against a known dimension before printing.

#### 1.5 Datums, Planes, and Reference Geometry

Parametric CAD builds models on **reference geometry**:

- **Origin point** and the three **principal planes** (Front/Top/Right or XY/XZ/YZ, naming varies by CAD system; note that some CAD packages are Y-up by default, so "Top" may be the XZ plane).
- **Datum planes, axes, and points** created relative to existing geometry.
- **Local coordinate systems** attached to features for measurement, export, or assembly mates.

Good practice for AM:

- Place the part origin at a meaningful location (center of the base, a mounting-hole center, or a symmetry plane) rather than arbitrarily.
- Orient the base face on the XY plane when possible so the "default" orientation matches a sensible print orientation.
- Choose an origin close to the geometry; extreme coordinates far from the origin can reduce floating-point precision in single-precision formats such as binary STL.

#### 1.6 Y-up vs. Z-up and Left-Handed Systems

| Environment | Up axis | Handedness (typical) |
| --- | --- | --- |
| Most CAD, STL, slicers, G-code machines | Z-up | Right-handed |
| Many DCC/mesh tools (Blender: Z-up; Maya default: Y-up) | Varies | Right-handed |
| glTF | Y-up | Right-handed |
| Unity | Y-up | Left-handed |
| DirectX-style conventions | Y-up | Left-handed |

Conventions vary by software and version, so verify in the specific tool.

Converting **Y-up right-handed to Z-up right-handed** is a proper rotation of $+90^\circ$ about $X$:

$$(x,y,z)_{Y\text{-up}}\;\longmapsto\;(x,\,-z,\,y)_{Z\text{-up}}$$

Check: the Y-up "up" vector $(0,1,0)$ maps to $(0,0,1)$.

Converting from a **left-handed** system requires a **reflection** (for example, negating one axis) in addition to any rotation. A reflection has determinant $-1$ and reverses triangle winding, so a correct converter must also flip vertex order to keep outward normals valid.

#### 1.7 Rigid and Affine Transformations

Using homogeneous coordinates, a point $(x,y,z)$ becomes $(x,y,z,1)^T$ and any affine transformation is a single $4\times4$ matrix:

$$T=\begin{bmatrix}R & \mathbf{t}\\ \mathbf{0}^T & 1\end{bmatrix}$$

where $R$ is the $3\times3$ linear part (rotation, scale, shear, reflection) and $\mathbf{t}$ is the translation.

**Elementary rotations (right-handed, counter-clockwise positive):**

$$R_x(\theta)=\begin{bmatrix}1&0&0\\0&\cos\theta&-\sin\theta\\0&\sin\theta&\cos\theta\end{bmatrix},\quad R_y(\theta)=\begin{bmatrix}\cos\theta&0&\sin\theta\\0&1&0\\-\sin\theta&0&\cos\theta\end{bmatrix},\quad R_z(\theta)=\begin{bmatrix}\cos\theta&-\sin\theta&0\\\sin\theta&\cos\theta&0\\0&0&1\end{bmatrix}$$

**Scale** by factors $(s_x,s_y,s_z)$: $S=\mathrm{diag}(s_x,s_y,s_z)$. **Mirror** across the YZ plane: $S=\mathrm{diag}(-1,1,1)$.

**Properties that matter for AM:**

| Transformation | Linear part | $\det$ | Preserves lengths? | Effect on mesh |
| --- | --- | --- | --- | --- |
| Translation | $I$ | $+1$ | Yes | None on winding |
| Rotation | $R^TR=I$ | $+1$ | Yes | None on winding |
| Uniform scale $s$ | $sI$ | $s^3$ | No (scales by $s$) | None on winding if $s>0$ |
| Non-uniform scale | $\mathrm{diag}(s_x,s_y,s_z)$ | $s_xs_ys_z$ | No | Normals need inverse-transpose |
| Mirror | $\mathrm{diag}(-1,1,1)$ | $-1$ | Yes | **Winding flips**, must be corrected |

**Composition order.** Matrices apply right to left to column vectors. "Rotate, then translate" is:

$$\mathbf{p}'=T\,R\,\mathbf{p}$$

Reversing the order (translate, then rotate) rotates the part about the origin and generally moves it somewhere else.

**Normals** transform with the inverse-transpose of the linear part: $\mathbf{n}'=(R^{-1})^T\mathbf{n}$. For pure rotations, this equals $R$.

**Euler angles, gimbal lock, and quaternions.**

- Euler angles describe an orientation as three sequential rotations, but the **order** (XYZ, ZYX, ...) and whether axes are **intrinsic** (rotating with the body) or **extrinsic** (fixed) must be specified; different tools use different conventions.
- At certain orientations (for example, a middle angle of $\pm90^\circ$ in a Tait-Bryan sequence), two axes align and one degree of freedom is lost: **gimbal lock**.
- A **unit quaternion** $q=\cos\frac{\theta}{2}+\sin\frac{\theta}{2}\,(u_xi+u_yj+u_zk)$ represents rotation by $\theta$ about unit axis $\mathbf{u}$ without gimbal lock and interpolates smoothly (slerp). Orientation-optimization and robotic AM software often use quaternions internally.

**Worked Example: Rotate then translate**

Take $\mathbf{p}=(10,0,5)$, rotate $90^\circ$ about $Z$, then translate by $(20,30,0)$.

1. $R_z(90^\circ)$ maps $(x,y)\to(-y,x)$, so $(10,0,5)\to(0,10,5)$.
2. Translate: $(0,10,5)+(20,30,0)=(20,40,5)$.

```python
import numpy as np

def rot_z(deg):
    t = np.radians(deg)
    c, s = np.cos(t), np.sin(t)
    return np.array([[c, -s, 0, 0],
                     [s,  c, 0, 0],
                     [0,  0, 1, 0],
                     [0,  0, 0, 1]])

def trans(tx, ty, tz):
    T = np.eye(4)
    T[:3, 3] = [tx, ty, tz]
    return T

p = np.array([10, 0, 5, 1.0])          # homogeneous point
M = trans(20, 30, 0) @ rot_z(90)       # rotate first, then translate
print(np.round(M @ p, 6))              # -> [20. 40.  5.  1.]
```

**Output**



```
[20. 40.  5.  1.]
```

#### 1.8 Coordinate Systems in AM File Formats

| Format | Units | Coordinate conventions | Notes |
| --- | --- | --- | --- |
| **STL** (ASCII/binary) | Unitless | Right-handed; outward normal by right-hand vertex order | Binary layout: 80-byte header, `uint32` triangle count, then 50 bytes per triangle (normal, 3 vertices as `float32`, 2-byte attribute). The original specification required all-positive vertex coordinates; modern software generally does not enforce this. |
| **OBJ** | Unitless | Right-handed; up-axis by convention of the exporter | Often Y-up from DCC tools; check on import. |
| **AMF** | Explicit | Right-handed | Supports curved patches, materials. |
| **3MF** | Explicit (default millimeter) | Right-handed, Z-up | Each build item carries a transform (12 values, row-vector convention for a $4\times3$ affine matrix), so placement on the plate is stored in the file. |
| **STEP / IGES** | Explicit | Right-handed | Exact B-Rep; preserves analytic primitives. |

#### 1.9 Coordinates in G-code and Machine Control

G-code positions are interpreted in the machine's active coordinate frame:

- `G90` absolute / `G91` relative positioning for axes; `M82` / `M83` select absolute / relative extruder (E) positioning (Marlin-style flavors).
- `G92` redefines the current position without moving (commonly `G92 E0` to reset the extruder).
- `G28` homes axes, establishing the machine zero from endstop positions.
- Home offsets, probe offsets, and nozzle offsets for multi-extruder machines shift the effective frame. Firmware naming and commands differ between Marlin, Klipper, RepRapFirmware, and others, so behavior depends on firmware and version.
- **Bed-level compensation** adds a position-dependent correction $\Delta z(x,y)$ so that commanded $z$ follows the measured bed surface.

**Example: first-layer move sequence**

```gcode
G21            ; millimeters
G90            ; absolute XYZ
M83            ; relative extrusion
G28            ; home all axes
G1 Z0.2 F600   ; move nozzle to first layer height
G1 X10 Y10 F3000
G1 X60 Y10 E2.0 F1200   ; extrude a 50 mm line along +X
G1 X60 Y60 E2.0         ; extrude a 50 mm line along +Y
```

#### 1.10 Machine Kinematics: Mapping Cartesian Targets to Actuators

Slicers and G-code speak Cartesian, but motors may not.

| Architecture | Relationship between Cartesian target and actuators |
| --- | --- |
| **Cartesian (XYZ)** | One motor per axis; direct 1:1 mapping. |
| **CoreXY / H-bot** | Two motors drive both X and Y. With belt-motor positions $A$ and $B$: $A=X+Y$, $B=X-Y$ (signs and scaling depend on layout). |
| **Delta** | Three vertical towers with carriages at heights $z_i$ connected by arms of length $L$ to an effector at $(x,y,z)$. Inverse kinematics: $z_i=z+\sqrt{L^2-(x-x_i)^2-(y-y_i)^2}$ with tower positions $(x_i,y_i)$ (effector and carriage offsets omitted for clarity). |
| **Polar** | Bed rotation $\theta$ and radial axis $r$: $r=\sqrt{x^2+y^2}$, $\theta=\operatorname{atan2}(y,x)$. |
| **SCARA / articulated robot arm** | Joint angles from inverse kinematics; used in robotic and large-format AM, including non-planar toolpaths. |

**Resolution consequence.** Positional resolution in Cartesian space depends on the architecture: delta printers have position-dependent resolution; polar and rotary systems have resolution that varies with radius.

#### 1.11 Coordinate Systems Beyond Filament Printers

- **Vat photopolymerization (MSLA/DLP):** each layer is a 2D raster image. A pixel $(i,j)$ maps to $x=i\,p_x,\;y=j\,p_y$ where $p_x,p_y$ is the pixel pitch projected onto the resin surface. XY resolution is therefore quantized by pixel size rather than motion resolution.
- **Laser-scanned systems (SLA, laser powder bed fusion):** a galvanometer scanner steers the beam over a scan field. The mapping from commanded field coordinates to physical position includes lens distortion correction (for example, $f\text{-}\theta$ optics) via calibration tables.
- **Powder bed systems:** parts are nested within a build volume in three dimensions, and orientation relative to the recoater direction and gas flow is part of the coordinate setup.
- **Directed energy deposition and robotic AM:** toolpaths are expressed as poses (position + orientation), often 5-axis or 6-axis, requiring a tool frame (TCP) and a base frame.
- **Voxel-based processes (binder jetting, multi-material jetting):** geometry is addressed as a voxel grid with indices $(i,j,k)$ mapped to physical coordinates.

---

### Part 2: Geometric Primitives

#### 2.1 Dimensional Hierarchy of Primitives

| Dimension | Primitive | Definition |
| --- | --- | --- |
| 0D | **Point / vertex** | A location $\mathbf{p}=(x,y,z)$ |
| 1D | **Line, ray, segment** | $\mathbf{p}(t)=\mathbf{p}_0+t\,\mathbf{d}$; segment for $t\in[0,1]$ with $\mathbf{d}=\mathbf{p}_1-\mathbf{p}_0$ |
| 1D | **Arc, circle, ellipse** | Conic curves with parametric forms (below) |
| 1D | **Spline curves** | Bézier, B-spline, NURBS |
| 2D | **Plane** | $\mathbf{n}\cdot(\mathbf{p}-\mathbf{p}_0)=0$ |
| 2D | **Polygon / triangle** | Closed planar loop of segments; triangle is the simplest polygon |
| 2D | **Surface** | Planar, cylindrical, conical, spherical, toroidal, swept, lofted, NURBS |
| 3D | **Solid** | Closed volume bounded by surfaces: box, cylinder, sphere, cone, torus, prism, wedge, and compound solids |

**Common curve parameterizations:**

- Circle (center $\mathbf{c}$, radius $r$, in-plane orthonormal vectors $\mathbf{u},\mathbf{v}$):

$$\mathbf{p}(t)=\mathbf{c}+r\left(\cos t\,\mathbf{u}+\sin t\,\mathbf{v}\right),\quad t\in[0,2\pi)$$

- Cubic Bézier curve with control points $P_0,\dots,P_3$:

$$B(t)=\sum_{i=0}^{3}\binom{3}{i}(1-t)^{3-i}t^{i}P_i,\quad t\in[0,1]$$

- NURBS curve of degree $p$ with control points $P_i$, weights $w_i$, and B-spline basis functions $N_{i,p}$:

$$C(u)=\frac{\sum_i N_{i,p}(u)\,w_i\,P_i}{\sum_i N_{i,p}(u)\,w_i}$$

NURBS can represent conic sections (circles, ellipses) **exactly** using appropriate weights, which is why they are the dominant freeform representation in CAD kernels.

#### 2.2 Solid Primitives and Their Properties

Solid modelers provide parametric primitives as starting shapes for CSG-style modeling.

| Primitive | Parameters | Volume | Surface area |
| --- | --- | --- | --- |
| **Box (cuboid)** | $a,b,c$ | $abc$ | $2(ab+bc+ca)$ |
| **Cylinder** | radius $r$, height $h$ | $\pi r^2h$ | $2\pi r(r+h)$ |
| **Sphere** | radius $r$ | $\frac{4}{3}\pi r^3$ | $4\pi r^2$ |
| **Cone** | base radius $r$, height $h$ | $\frac{1}{3}\pi r^2h$ | $\pi r\left(r+\sqrt{r^2+h^2}\right)$ |
| **Torus** | major radius $R$, minor radius $r$ | $2\pi^2Rr^2$ | $4\pi^2Rr$ |
| **Prism / extrusion** | base area $A_b$, height $h$ | $A_bh$ | $2A_b+P_bh$ (with base perimeter $P_b$) |

**Example (cylinder):** $r=10\ \text{mm}$, $h=20\ \text{mm}$ gives $V=\pi(10)^2(20)\approx6283\ \text{mm}^3$. For a filament at density $\approx1.24\ \text{g/cm}^3$ (typical PLA, material-dependent), a fully solid part would weigh about $7.8\ \text{g}$ before accounting for infill and shells.

#### 2.3 Analytic Surfaces in CAD (B-Rep)

A boundary representation (B-Rep) models a solid as a set of **faces** (each lying on an underlying surface), bounded by **edges** (curves), meeting at **vertices**, with topology recording adjacency. Typical underlying surfaces:

| Surface | Implicit/parametric form (axis along $Z$) |
| --- | --- |
| Plane | $ax+by+cz=d$ |
| Cylinder | $x^2+y^2=r^2$ |
| Cone | $x^2+y^2=(z\tan\alpha)^2$ |
| Sphere | $x^2+y^2+z^2=r^2$ |
| Torus | $\left(\sqrt{x^2+y^2}-R\right)^2+z^2=r^2$ |
| Extruded / revolved | Profile curve swept along a vector or around an axis |
| NURBS surface | $S(u,v)$ tensor-product of NURBS basis functions |

Because these are exact, a B-Rep cylinder is a true cylinder at any zoom level, a property that is lost on export to a triangle mesh.

#### 2.4 Sketch Primitives and Degrees of Freedom

Parametric 2D sketches use primitives constrained by dimensions and geometric relations (coincident, parallel, perpendicular, tangent, equal, symmetric, horizontal/vertical, concentric).

| 2D entity | Degrees of freedom (DOF) |
| --- | --- |
| Point | 2 |
| Line (free segment with two endpoints) | 4 |
| Circle | 3 (center $x,y$ + radius) |
| Arc | 5 (center, radius, start angle, end angle) |
| Ellipse | 5 |

A sketch is **fully constrained** when every DOF is fixed by a dimension or relation. Fully constrained sketches are predictable and robust to parametric edits, which matters when a design is regenerated for different print sizes or tolerances.

**Example:** A rectangle drawn from four free lines has $4\times4=16$ DOF. Coincident endpoint constraints (4 corners $\times$ 2 DOF removed each) reduce this to 8. Horizontal/vertical constraints (4 lines) remove 4 more, leaving 4. Fixing the lower-left corner (2 DOF) and giving width and height dimensions (2 DOF) reaches 0 DOF.

#### 2.5 Primitive-Based Modeling Schemes

| Scheme | Primitive building blocks | Strengths | Limitations for AM |
| --- | --- | --- | --- |
| **CSG (Constructive Solid Geometry)** | Primitives combined with union, intersection, difference | Compact, parametric, guaranteed solids | Limited freeform capability |
| **B-Rep** | Faces, edges, vertices on analytic/NURBS geometry | Exact geometry, rich features, STEP exchange | Must be tessellated for most AM workflows |
| **Triangle mesh** | Vertices, edges, triangles | Universal AM exchange (STL, 3MF), simple slicing | Approximates curves; defects (holes, non-manifold edges) possible |
| **Voxels** | Regular grid of cells | Natural for multi-material and graded properties | Memory-intensive; stair-stepped boundaries |
| **Implicit / signed distance fields (SDF)** | A scalar function $f(\mathbf{p})$; surface at $f=0$ | Robust booleans, lattices, field-driven design | Needs meshing/contouring before slicing for many tools |
| **Point cloud** | Unstructured points | Output of 3D scanning | Requires surface reconstruction |

**Signed distance function examples:**

- Sphere: $f(\mathbf{p})=\lVert\mathbf{p}-\mathbf{c}\rVert-r$ (negative inside, positive outside).
- Boolean operations on SDFs: union $\min(f_a,f_b)$, intersection $\max(f_a,f_b)$, difference $\max(f_a,-f_b)$. (These produce valid zero-level sets, though the result is not an exact distance field away from the surface.)

#### 2.6 Primitives in Code: OpenSCAD and CadQuery

**OpenSCAD (CSG, script-based)**

```openscad
// All dimensions in millimeters
$fn = 96;                                     // facets per full circle

difference() {
    union() {
        cube([40, 30, 10]);                   // box, corner at origin (center=false)
        translate([20, 15, 10])
            cylinder(h = 15, r = 8);          // boss on top face
    }
    translate([20, 15, -1])
        cylinder(h = 30, r = 4);              // through-hole along Z
}
```

Notes: `cube` places its corner at the origin unless `center=true`; `cylinder` extends along $+Z$ from its base; `rotate([ax, ay, az])` applies rotations about X, then Y, then Z (fixed axes) in OpenSCAD's documented convention; `$fn`, `$fa`, `$fs` control tessellation.

**CadQuery (Python, B-Rep via OpenCascade)**

```python
import cadquery as cq

part = (
    cq.Workplane("XY")
    .box(40, 30, 10, centered=(False, False, False))       # box, corner at origin
    .faces(">Z").workplane(centerOption="CenterOfBoundBox")
    .circle(8).extrude(15)                                  # cylindrical boss
    .faces(">Z").workplane(centerOption="CenterOfBoundBox")
    .hole(8)                                                # 8 mm diameter through-hole
)

cq.exporters.export(part, "bracket.step")   # exact B-Rep
cq.exporters.export(part, "bracket.stl", tolerance=0.01, angularTolerance=0.1)  # tessellated
```

API details (argument names, defaults) can change between CadQuery versions, so confirm against the installed version's documentation.

#### 2.7 From Exact Primitives to Triangles: Tessellation

STL and most slicer inputs use **triangles**. A triangle with vertices $\mathbf{v}_0,\mathbf{v}_1,\mathbf{v}_2$ has outward normal given by the right-hand rule on vertex order:

$$\mathbf{n}=\frac{(\mathbf{v}_1-\mathbf{v}_0)\times(\mathbf{v}_2-\mathbf{v}_0)}{\lVert(\mathbf{v}_1-\mathbf{v}_0)\times(\mathbf{v}_2-\mathbf{v}_0)\rVert}$$

**Approximating a circle with chords.** For a circle of radius $r$ approximated by $n$ segments, each chord subtends angle $\theta=2\pi/n$. The maximum radial deviation (the **sagitta**, or chord error) is:

$$s=r\left(1-\cos\frac{\theta}{2}\right)$$

Solving for the number of segments required to stay within deviation $s$:

$$n=\left\lceil\frac{\pi}{\arccos\left(1-s/r\right)}\right\rceil$$

**Worked Example:** $r=10\ \text{mm}$.

| Allowed deviation $s$ | $s/r$ | $n$ (segments) |
| --- | --- | --- |
| 0.1 mm | 0.01 | 23 |
| 0.01 mm | 0.001 | 71 |
| 0.001 mm | 0.0001 | 223 |

For small $s/r$, a useful approximation is $n\approx\pi/\sqrt{2s/r}$. Choosing $s$ below the process's achievable accuracy (for example, well under the nozzle or laser-spot resolution) only inflates file size without improving the printed part; a common practical target is a deviation at or below roughly one tenth of the layer height or the process resolution [Inference: a rule of thumb, not a standard].

**Mesh validity requirements for printing (manifold, watertight solid):**

1. Every edge is shared by **exactly two** triangles.
2. Triangle normals are consistently oriented outward.
3. No self-intersections, zero-area (degenerate) triangles, or duplicate faces.
4. The mesh encloses a volume.

For a closed, genus-$g$ triangle mesh with $V$ vertices, $E$ edges, and $F$ faces:

$$V-E+F=2-2g,\qquad E=\tfrac{3}{2}F$$

For a tetrahedron: $V=4$, $E=6$, $F=4$, so $4-6+4=2$ (genus 0).

**Signed volume from a mesh.** By the divergence theorem, a closed mesh with outward-oriented triangles has volume:

$$V=\frac{1}{6}\sum_{k}\mathbf{v}_{0}^{(k)}\cdot\left(\mathbf{v}_{1}^{(k)}\times\mathbf{v}_{2}^{(k)}\right)$$

Each term is the signed volume of the tetrahedron formed by the triangle and the origin. A **negative total** indicates inverted (inward-facing) normals.

```python
import numpy as np

# Tetrahedron with legs of 10 mm along each axis; outward-oriented faces
A = np.array([0, 0, 0.]); B = np.array([10, 0, 0.])
C = np.array([0, 10, 0.]); D = np.array([0, 0, 10.])
tris = [(A, C, B), (A, B, D), (A, D, C), (B, C, D)]

def signed_volume(triangles):
    return sum(np.dot(v0, np.cross(v1, v2)) for v0, v1, v2 in triangles) / 6.0

print(round(signed_volume(tris), 3))   # expected: 10**3 / 6 = 166.667
```

**Output**



```
166.667
```

Reversing every triangle's vertex order flips the sign to $-166.667$, which is the numerical signature of an inside-out mesh.

#### 2.8 Slicing as Primitive Intersection

Slicing intersects the triangle mesh with horizontal planes $z=c_k$, usually at $c_k=k\,h$ (layer height $h$), or at layer mid-heights to better represent each layer's extent [Inference: slicer-dependent choice]. For a triangle edge from $\mathbf{a}=(x_a,y_a,z_a)$ to $\mathbf{b}=(x_b,y_b,z_b)$ crossing the plane:

$$t=\frac{c-z_a}{z_b-z_a},\qquad \mathbf{q}=\mathbf{a}+t(\mathbf{b}-\mathbf{a}),\quad 0\le t\le1$$

Each intersected triangle contributes one **line segment**; chaining segments yields closed **polygon loops** (contours), whose nesting and winding classify outer boundaries versus holes.

**Worked Example:** Edge from $(0,0,0)$ to $(10,0,10)$ and plane $z=2.5$: $t=0.25$, so $\mathbf{q}=(2.5,0,2.5)$.

Slice contours are then offset inward (perimeters), filled (infill), and converted into G-code moves, all of which are 2D primitive operations (polygon offsetting, clipping, line generation) lifted back to 3D by assigning $z=c_k$.

#### 2.9 Orientation-Dependent Geometry: Overhangs

The angle between a facet's outward normal $\hat{\mathbf{n}}$ and the build direction determines whether it needs support. For a downward-facing facet, let $\varphi$ be the angle between $\hat{\mathbf{n}}$ and $-\hat{\mathbf{z}}$:

- $\varphi=0^\circ$: horizontal ceiling (worst case).
- $\varphi=90^\circ$: vertical wall (needs no support).

If the maximum printable overhang angle measured from vertical is $\theta_{max}$ (commonly about $45^\circ$ for FFF, though this depends on material, cooling, and machine), a facet needs support when:

$$\hat{\mathbf{n}}\cdot\hat{\mathbf{z}}<-\sin\theta_{max}$$

For $\theta_{max}=45^\circ$ this is $n_z<-0.7071$.

**Example:** A facet with unit normal $(0.6,0,-0.8)$ has $n_z=-0.8<-0.7071$, so it is steeper than the threshold and **requires support**. A facet with normal $(0.8,0,-0.6)$ has $n_z=-0.6$ and prints unsupported.

Reorienting a part is a rotation $R$ applied to all vertices and normals, so the same primitive geometry yields entirely different support volumes, surface finish, and anisotropic strength depending on orientation.

---

### Part 3: Practical Workflow and Pitfalls

**Recommended workflow**

1. Choose and fix the unit system (millimeters) before modeling.
2. Place the origin and base plane deliberately; keep $Z$ as the intended build direction.
3. Build the model from well-constrained sketch primitives and solid features.
4. Export with a tessellation tolerance matched to the process resolution.
5. Import into the slicer and verify bounding-box dimensions, orientation, and scale.
6. Inspect the first layers or a preview for mirrored or misplaced features.
7. Check the machine's origin convention (corner vs. center) and bed size against the sliced position.

**Common pitfalls**

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Unit mismatch (inch/mm) | Part $25.4\times$ too large or small | Confirm export units; check slicer's imported dimensions |
| Y-up/Z-up mismatch | Model imports lying on its side | Apply a $90^\circ$ rotation about $X$ |
| Left-handed to right-handed conversion without winding fix | Mirrored part or inverted normals | Reflect and reverse triangle winding |
| Mirror applied as negative scale | Slicer reports inverted/flipped normals | Recompute or flip normals after mirroring |
| Coarse tessellation | Visible facets on cylinders and holes; undersized or oversized holes | Lower chord deviation; use 3MF/STEP-aware workflows where available |
| Over-fine tessellation | Huge files, slow slicing | Relax tolerance toward process resolution |
| Origin far from geometry | Loss of float precision, awkward rotations | Re-center the part near the origin |
| Non-manifold edges, holes, self-intersections | Slicer errors, missing walls | Repair mesh; fix source geometry |
| Features below process resolution | Features vanish or merge | Check minimum feature size and wall thickness |
| Hole shrinkage | Printed holes smaller than modeled | Compensate in CAD (offset hole radius); amount depends on process and material |

**Key Points (Summary)**

- Use right-handed, Z-up, millimeter conventions and verify them at every file hop.
- Treat transformations as $4\times4$ matrices; mind the composition order and the determinant sign (mirrors flip winding).
- CAD primitives are exact; STL triangles are approximations governed by sagitta error.
- Slicing intersects planes with triangles; G-code turns 2D contours into machine-frame motion, which firmware maps to actuator space via kinematics.

**Conclusion**

Mastery of coordinate systems and geometric primitives gives a designer the ability to reason about where geometry lives, how it is represented, and how it changes at each stage of the digital thread from sketch to printed part. Correct frames and units prevent scale, orientation, and mirroring errors, while a sound understanding of primitives (exact versus tessellated) allows deliberate control over accuracy, file size, and manufacturability.

**Related Topics**

- Parametric and feature-based modeling (sketches, constraints, feature trees)
- Constructive Solid Geometry vs. Boundary Representation
- NURBS curves and surfaces, subdivision surfaces
- STL, 3MF, AMF, and STEP file format internals
- Mesh repair: manifold checks, hole filling, normal reconstruction
- Boolean operations and their robustness
- Slicing algorithms and toolpath generation (offsetting, infill)
- Machine kinematics: CoreXY, delta, SCARA, robotic arm inverse kinematics
- Build orientation optimization and support generation
- Implicit modeling, signed distance fields, and lattice generation
- Tolerance, resolution, and dimensional accuracy in AM
- Quaternion and rotation-representation mathematics for orientation planning