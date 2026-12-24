## Engineering Drawing, CAD, and Tolerancing Basics


### Overview

Engineering drawing is the standardized graphical language used to communicate the shape, size, material, finish, and functional requirements of a part or assembly. Computer-Aided Design (CAD) is the digital environment in which these designs are modeled, analyzed, documented, and managed. Tolerancing defines the permissible variation in size, form, orientation, and location so that parts manufactured independently still assemble and function correctly. In Cyber-Physical Systems (CPS) and Industry 4.0, these disciplines connect the digital thread: a CAD model feeds simulation, CAM toolpaths, additive manufacturing, inspection programs, digital twins, and product lifecycle management (PLM).

**Key Points**

- A drawing or annotated 3D model is a legal and contractual specification, not only a picture.
- Standards (ISO, ASME, DIN, JIS) make drawings unambiguous across organizations and countries.
- Tolerances trade off function, manufacturability, and cost: tighter tolerances generally raise cost.
- Model-Based Definition (MBD) embeds tolerances and annotations directly in 3D CAD, feeding automated manufacturing and inspection.

---

### Standards Landscape

| Domain | Common Standards | Scope |
| --- | --- | --- |
| Technical drawing practices | ISO 128 series, ASME Y14.2, ASME Y14.3, ASME Y14.100 | Line types, views, sections, sheet conventions |
| Dimensioning and tolerancing (US) | ASME Y14.5 (e.g., Y14.5-2018) | Dimensioning, GD&T, datum systems |
| Geometrical product specification (ISO) | ISO 1101, ISO 5459, ISO 2768, ISO 8015, ISO 14405 | GPS: geometric tolerances, datums, general tolerances, fundamental principles |
| Limits and fits | ISO 286-1 and ISO 286-2 | IT grades, fundamental deviations, fits |
| Surface texture | ISO 21920, legacy ISO 1302, ASME Y14.36 | Roughness, waviness, lay |
| Digital product definition | ASME Y14.41, ISO 16792 | 3D annotated models (MBD) |
| CAD data exchange | ISO 10303 (STEP: AP203, AP214, AP242), IGES, JT, 3MF | Neutral formats |
| Threads | ISO 68-1, ISO 261, ASME B1.1 | Metric and unified thread profiles and designations |

Differences exist between ISO GPS and ASME Y14.5 (for example, the default treatment of size and envelope requirements); the governing standard must be stated on the drawing.

---

### Engineering Drawing Fundamentals

#### Projection Methods

Orthographic projection represents a 3D object with multiple 2D views on mutually perpendicular planes.

| Method | Layout | Symbol | Region |
| --- | --- | --- | --- |
| First-angle | Object between viewer and projection plane; right-side view appears on the left of the front view | Truncated cone symbol, with the circular end on the right | ISO, Europe, Asia |
| Third-angle | Projection plane between viewer and object; right-side view appears on the right of the front view | Same cone, mirrored | US, Canada |

Standard six-view arrangement: front, top, right, left, bottom, rear. Most parts need only the views necessary for complete definition (commonly three).

#### Pictorial Views

- **Isometric**: three axes at 120° apart, equal foreshortening (scale factor about 0.816 for true projection, though drawings often use full scale).
- **Oblique**: front face true shape, depth lines at an angle.
- **Perspective**: used for visualization, not manufacturing.

#### Line Types (ISO 128 / ASME Y14.2)

| Line | Appearance | Use |
| --- | --- | --- |
| Visible (object) | Thick continuous | Visible edges |
| Hidden | Thin dashed | Hidden edges |
| Center | Thin long-short-long dash | Axes, circle centers |
| Dimension and extension | Thin continuous | Dimensioning |
| Cutting plane | Thick dash or long-dash with arrows | Section location |
| Phantom | Thin long-short-short dash | Alternate positions, adjacent parts |
| Break | Thin freehand or zigzag | Shortened views |
| Hatching | Thin continuous, usually 45° | Sectioned surfaces |

#### Sectional Views

- **Full section**: cutting plane passes entirely through the part.
- **Half section**: symmetric parts show one half in section.
- **Offset section**: cutting plane bends to pass through multiple features.
- **Revolved and removed sections**: show cross-section profile of ribs, spokes, or bars.
- **Broken-out section**: local cutaway.
- Conventions: ribs, webs, shafts, fasteners, keys, and pins are typically not hatched when cut longitudinally.

#### Auxiliary and Detail Views

- **Auxiliary views** show true shape of inclined surfaces.
- **Detail views** enlarge complex regions at a stated scale.
- **Scale**: 1:1, reduction (1:2, 1:5) or enlargement (2:1, 5:1); the scale is stated in the title block, and dimension values always reflect the true size regardless of drawing scale.

#### Title Block and Drawing Sheet Elements

- Part or assembly name, drawing number, revision level, and revision history
- Material and heat treatment, surface treatment or coating
- Scale, projection symbol, units, sheet size (ISO A0–A4; ANSI/ASME A–E)
- General tolerance note, governing standard, and default surface finish
- Drawn, checked, and approved signatures and dates
- Zone grid, bill of materials (BOM) or parts list, and balloon (item) numbers on assemblies

#### Dimensioning Principles

- Every feature is dimensioned once, and only once; avoid redundant or conflicting dimensions.
- Dimensions are placed in the view that most clearly shows the feature, outside the part outline where practical.
- Use functional dimensioning: dimension from datums that reflect how the part mates and functions.
- Avoid closed dimension chains (over-constraint) unless one dimension is marked as reference, shown in parentheses (e.g., `(45)`).
- Methods: chain (series), baseline (parallel), and coordinate/ordinate dimensioning. Baseline dimensioning avoids tolerance accumulation.
- Common symbols: `Ø` diameter, `R` radius, `SØ` spherical diameter, `□` square, `⌴` counterbore, `⌵` depth, `↧` depth or `⌳` countersink (symbol appearance varies by standard), `×` for repeated features (e.g., `4× Ø6`).

---

### Threads, Fasteners, and Standard Features

| Item | Example Designation | Meaning |
| --- | --- | --- |
| Metric coarse thread | `M10` | 10 mm nominal diameter, coarse pitch (1.5 mm) |
| Metric fine thread | `M10×1.25` | 10 mm, pitch 1.25 mm |
| Metric tolerance class | `M10×1.5 – 6g` | External thread, tolerance class 6g |
| Unified thread | `1/4-20 UNC-2A` | 0.25 in, 20 threads per inch, class 2A (external) |
| Pipe thread | `G 1/2`, `1/2 NPT` | Parallel (ISO 228) vs tapered (NPT) |

Threaded-hole depth, tap drill diameter, thread relief, chamfers, and fillet radii are specified explicitly. Standard components (bolts, bearings, seals, pins) are referenced by standard number rather than dimensioned in detail.

---

### Tolerancing Fundamentals

#### Why Tolerances Exist

No manufacturing process reproduces a nominal dimension exactly. Tolerance is the total permissible variation:

$$T = U - L$$

where $U$ is the upper limit and $L$ is the lower limit of size. Tolerance can be expressed as:

- **Bilateral**: $25.00 \pm 0.05$
- **Unilateral**: $25.00\ ^{+0.10}_{0}$
- **Limit dimensions**: `25.10 / 25.00`

#### Interchangeability and Cost

Tighter tolerances need more precise machines, slower feeds, more inspection, and more scrap. The relationship is strongly nonlinear [Inference: commonly modeled as exponential or reciprocal cost–tolerance curves; actual coefficients are process specific]. Assign tolerances no tighter than function requires.

---

### Limits and Fits (ISO 286)

#### Terminology

- **Basic size**: nominal size shared by hole and shaft.
- **Fundamental deviation**: deviation closest to the basic size, indicated by a letter (uppercase for holes, lowercase for shafts).
- **International Tolerance (IT) grade**: a number (IT01, IT0, IT1 ... IT18) that sets tolerance magnitude for a given size range. Smaller numbers mean tighter tolerance.
- **Designation**: hole `H7`, shaft `g6`, fit `H7/g6` (or `Ø25 H7/g6`).

#### Fit Types

| Fit | Condition | Typical Designation | Typical Use |
| --- | --- | --- | --- |
| Clearance | Shaft always smaller than hole | H7/g6, H8/f7 | Sliding, running bearings, guides |
| Transition | May result in clearance or interference | H7/k6, H7/n6 | Locating parts, keyed hubs |
| Interference | Shaft always larger than hole | H7/p6, H7/s6 | Press fits, permanent assembly |

- **Hole-basis system**: hole fundamental deviation is `H` (lower deviation zero); shaft varies. This is most common because holes are produced by fixed-size tooling (drills, reamers).
- **Shaft-basis system**: shaft is `h`; used when a single standard shaft accepts several fits (e.g., drawn shafting).

#### Fit Limits

$$C_{max} = D_{max} - d_{min},\qquad C_{min} = D_{min} - d_{max}$$

A negative value indicates interference.

**Example**

Fit $\varnothing 25\ \mathrm{H7/g6}$. Using ISO 286 values for the 18–30 mm size range (typical tabulated values):

- H7 hole: $+0.021 / 0$ mm, so $D_{max} = 25.021$, $D_{min} = 25.000$
- g6 shaft: $-0.007 / -0.020$ mm, so $d_{max} = 24.993$, $d_{min} = 24.980$

$$C_{max} = 25.021 - 24.980 = 0.041\ \mathrm{mm}$$



$$C_{min} = 25.000 - 24.993 = 0.007\ \mathrm{mm}$$

**Output**

The fit is a clearance fit with clearance ranging from 0.007 mm to 0.041 mm, suitable for a precise sliding fit. Verify values against the current ISO 286 tables before production use.

#### Approximate IT Tolerance Magnitude

The standard tolerance unit for sizes up to 500 mm is:

$$i = 0.45\sqrt[3]{D} + 0.001D\quad(\mu\mathrm{m},\ D\ \text{in mm, geometric mean of the size range})$$

IT6 through IT16 tolerances are multiples of $i$ (e.g., IT7 ≈ $16i$, IT8 ≈ $25i$, IT9 ≈ $40i$). IT values are tabulated and rounded in the standard.

#### Typical Process Capability by IT Grade

| IT Grade | Typical Processes [Inference: general guidance, varies by machine and material] |
| --- | --- |
| IT5–IT6 | Grinding, lapping, honing |
| IT7–IT8 | Fine turning, reaming, boring |
| IT9–IT11 | Milling, turning, drilling |
| IT12–IT14 | Sheet metal, casting (machined), rough operations |
| IT15–IT16 | Sand casting, rolling, flame cutting |

#### General Tolerances

ISO 2768-1 provides default linear and angular tolerances for dimensions without individual tolerances, in classes f (fine), m (medium), c (coarse), v (very coarse). ISO 2768-2 adds general geometrical tolerances in classes H, K, L. A note such as `ISO 2768-mK` in the title block applies them.

---

### Geometric Dimensioning and Tolerancing (GD&T)

Size tolerances alone do not control shape, orientation, or position adequately. GD&T (ASME Y14.5) and ISO GPS (ISO 1101) add geometric controls using symbols in feature control frames.

#### Feature Control Frame

A feature control frame is read left to right:

```plaintext
| symbol | Ø tolerance value  modifier | datum A | datum B | datum C |
```

Example reading of `⌖ | Ø0.1 Ⓜ | A | B | C`: position tolerance of a cylindrical zone 0.1 mm diameter, applied at maximum material condition, relative to datum A (primary), B (secondary), and C (tertiary).

#### Geometric Characteristic Symbols

| Category | Characteristic | Datum Required? | Tolerance Zone (typical) |
| --- | --- | --- | --- |
| Form | Straightness | No | Two parallel lines or a cylinder |
| Form | Flatness | No | Two parallel planes |
| Form | Circularity (roundness) | No | Two concentric circles |
| Form | Cylindricity | No | Two concentric cylinders |
| Orientation | Perpendicularity | Yes | Two parallel planes or cylinder |
| Orientation | Parallelism | Yes | Two parallel planes |
| Orientation | Angularity | Yes | Two planes at a basic angle |
| Location | Position | Yes | Cylinder or parallel planes around true position |
| Location | Concentricity, Symmetry | Yes | Central-point or median-point controls (ASME Y14.5-2018 removed concentricity and symmetry; use position or runout) |
| Runout | Circular runout | Yes | Circular elements about datum axis |
| Runout | Total runout | Yes | Whole surface about datum axis |
| Profile | Profile of a line | Optional | Two boundary lines |
| Profile | Profile of a surface | Optional | Two boundary surfaces |

#### Datums and the Datum Reference Frame

A datum is a theoretically exact reference (plane, axis, or point) established from a real datum feature. A **Datum Reference Frame (DRF)** constrains the six degrees of freedom of a part (three translations, three rotations) using a primary, secondary, and tertiary datum:

- Primary datum: constrains three degrees of freedom (typically a plane, contacting at least three points).
- Secondary datum: constrains two more (two-point contact).
- Tertiary datum: constrains the last one (one-point contact).

Datum selection should mirror assembly and function so that measurement replicates how the part is actually used.

#### Basic Dimensions and True Position

A **basic dimension** is a theoretically exact value shown in a rectangle (e.g., `[25]`) and carries no tolerance of its own; the tolerance comes from the feature control frame. Position tolerance zones are centered on true positions defined by basic dimensions.

For a cylindrical position tolerance zone, the actual position deviation of a hole axis is:

$$\delta = 2\sqrt{(x - x_{TP})^2 + (y - y_{TP})^2}$$

The feature is acceptable if $\delta \le T_{pos}$ (the diameter of the tolerance zone).

**Example**

A hole has true position at $(30.000, 20.000)$ mm and a position tolerance of $\varnothing 0.10$ mm. Measured axis location: $(30.03, 19.98)$ mm.

$$\delta = 2\sqrt{(0.03)^2 + (-0.02)^2} = 2\sqrt{0.0009 + 0.0004} = 2(0.03606) = 0.0721\ \mathrm{mm}$$

**Output**

$\delta = 0.072\ \mathrm{mm} \le 0.10\ \mathrm{mm}$, so the hole passes the position requirement (assuming its size is also within limits).

#### Material Condition Modifiers

| Modifier | Symbol | Meaning |
| --- | --- | --- |
| Regardless of Feature Size (RFS) | (default in ASME Y14.5 since 1994) | Tolerance is constant regardless of size |
| Maximum Material Condition (MMC) | Ⓜ | Tolerance grows as the feature departs from its MMC size ("bonus tolerance") |
| Least Material Condition (LMC) | Ⓛ | Tolerance grows as the feature departs from its LMC size |

**Bonus tolerance** for a hole at MMC:

$$T_{pos,\ allowed} = T_{stated} + (D_{actual} - D_{MMC,\ hole})$$

where the hole MMC is its smallest allowed diameter.

**Example**

A hole is specified $\varnothing 6.00 \pm 0.10$ with position $\varnothing 0.20\ \text{Ⓜ}$. Hole MMC size is 5.90 mm. Actual measured hole diameter is 6.06 mm.

$$T_{allowed} = 0.20 + (6.06 - 5.90) = 0.36\ \mathrm{mm}$$

**Output**

The position tolerance zone available is $\varnothing 0.36$ mm because the hole is larger than its MMC size, granting bonus tolerance. This is why functional gauges and CMM programs need actual-size-dependent evaluation.

#### Virtual and Resultant Condition

- **Virtual condition** (outer boundary for external features at MMC): $VC = \text{MMC size} \pm \text{geometric tolerance}$ (plus for shafts, minus for holes).
- Fixed-fastener assembly rule (conceptual): hole diameter at MMC minus position tolerance must be at least the fastener MMC diameter.

$$D_{hole,\ MMC} - T_{pos} \ge d_{fastener,\ MMC}$$

**Example**

Clearance holes for an M6 screw. Screw MMC diameter is 6.0 mm. Hole is $\varnothing 6.4\ ^{+0.1}_{0}$, so the hole MMC is 6.4 mm.

$$T_{pos} \le 6.4 - 6.0 = 0.4\ \mathrm{mm}$$

**Output**

Maximum position tolerance (floating fastener case, both parts having clearance holes and only one being calculated per part) is $\varnothing 0.4$ mm for this simplified calculation; a fixed-fastener case uses half the total available clearance per part.

---

### Tolerance Stack-Up Analysis

A tolerance stack-up computes the variation of a critical assembly gap or dimension from the tolerances of contributing dimensions.

#### Worst-Case (Arithmetic) Method

$$T_{total} = \sum_{i=1}^{n} |T_i|$$

Guarantees 100 % interchangeability, but produces very tight individual tolerances.

#### Statistical (Root-Sum-Square, RSS) Method

$$T_{RSS} = \sqrt{\sum_{i=1}^{n} T_i^2}$$

Assumes independent, roughly normal, centered variations. It permits looser tolerances but allows a small fraction of assemblies to fall outside limits. Often a correction factor (e.g., Bender's 1.5) is applied to account for non-ideal distributions [Inference: factor is an empirical convention, not universal].

#### Process Capability Link

$$C_p = \frac{USL - LSL}{6\sigma},\qquad C_{pk} = \min\!\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

A $C_{pk}$ of at least 1.33 is a widely used industrial target for capable processes (organization dependent).

**Example**

Four stacked parts, each with tolerance $\pm 0.10$ mm (total 0.20 mm each, so bilateral half-width 0.10).

- Worst case: $\pm(0.10 \times 4) = \pm 0.40\ \mathrm{mm}$
- RSS: $\pm\sqrt{4 \times 0.10^2} = \pm 0.20\ \mathrm{mm}$

**Output**

Worst-case variation of the gap is $\pm 0.40$ mm; statistical variation is $\pm 0.20$ mm. The RSS approach halves the expected variation but does not guarantee 100 % conformance.

#### Stack-Up Procedure

1. Define the critical requirement (e.g., minimum clearance).
2. Draw a loop or vector chain through the assembly from one side of the gap to the other.
3. Assign a positive or negative sign to each contributing dimension based on direction.
4. Convert all dimensions to equal-bilateral form (mean value plus symmetric tolerance).
5. Sum mean values for the nominal gap; sum tolerances by worst-case or RSS.
6. Compare min/max gap against requirements; revise tolerances or design.

#### Python Stack-Up Calculator

```python
import math

# (name, nominal mean, +/- tolerance, direction sign)
chain = [
    ("Housing bore depth",  50.00, 0.10, +1),
    ("Bearing width",       20.00, 0.05, -1),
    ("Spacer length",       10.00, 0.05, -1),
    ("Gear hub length",     18.50, 0.08, -1),
]

nominal = sum(sign * val for _, val, _, sign in chain)
wc  = sum(tol for _, _, tol, _ in chain)
rss = math.sqrt(sum(tol**2 for _, _, tol, _ in chain))

print(f"Nominal gap : {nominal:.3f} mm")
print(f"Worst case  : {nominal - wc:.3f} to {nominal + wc:.3f} mm")
print(f"RSS         : {nominal - rss:.3f} to {nominal + rss:.3f} mm")
```

**Output**

Nominal gap is 1.500 mm; worst-case range is 1.220 to 1.780 mm; RSS range is approximately 1.348 to 1.652 mm.

---

### Surface Texture

| Parameter | Meaning |
| --- | --- |
| $R_a$ | Arithmetic mean deviation of the roughness profile |
| $R_z$ | Mean maximum peak-to-valley height (definition differs between standards) |
| $R_q$ | Root-mean-square roughness |
| Lay | Direction of the dominant surface pattern |

$$R_a = \frac{1}{L}\int_0^{L} |z(x)|\,dx$$

Approximate typical $R_a$ values [Inference: indicative ranges, process dependent]: rough machining 6.3–12.5 µm; general machining 1.6–3.2 µm; fine turning or grinding 0.4–0.8 µm; lapping below 0.1 µm. Sealing surfaces, sliding fits, and bearing seats have specific roughness requirements; over-specifying finish adds cost.

---

### CAD Fundamentals

#### CAD Modeling Types

| Type | Description | Typical Use |
| --- | --- | --- |
| 2D drafting | Lines, arcs, and annotations in a plane | Schematics, layouts, legacy drawings |
| 3D solid modeling | Volumetric bodies with mass properties | Mechanical parts and assemblies |
| Surface modeling | Boundary surfaces (NURBS, Bézier) | Consumer products, aerodynamics, styling |
| Mesh modeling | Triangulated facets | Scanning, 3D printing, visualization |
| Direct modeling | Push/pull geometry without history | Quick edits, imported geometry |
| Parametric (feature-based) modeling | Ordered features driven by dimensions and constraints | Design intent-driven parts |
| Generative and topology-optimized design | Algorithmic geometry from loads and constraints | Lightweight structures, additive manufacturing |

#### Solid Representation

- **B-rep (boundary representation)**: solid described by faces, edges, and vertices with topology. Dominant in mechanical CAD kernels (Parasolid, ACIS, OpenCASCADE).
- **CSG (constructive solid geometry)**: solids built by Boolean union, difference, and intersection of primitives.
- **Implicit and voxel representations**: used in field-driven design and additive manufacturing.
- **NURBS** curve of degree $p$:

$$C(u) = \frac{\sum_{i=0}^{n} N_{i,p}(u)\, w_i\, \mathbf{P}_i}{\sum_{i=0}^{n} N_{i,p}(u)\, w_i}$$

where $\mathbf{P}_i$ are control points, $w_i$ weights, and $N_{i,p}$ B-spline basis functions.

#### Parametric Modeling Workflow

1. **Sketch** on a plane with geometric constraints (coincident, tangent, parallel, perpendicular, equal, symmetric) and dimensional constraints.
2. Aim for **fully constrained** sketches, which remove ambiguity and unintended movement.
3. Apply **features**: extrude, revolve, sweep, loft, hole, fillet, chamfer, shell, pattern, mirror.
4. Manage the **feature tree** (history) and parameters (named dimensions, equations, configurations or variants).
5. Build **assemblies** using mates or constraints (coincident, concentric, distance, gear, cam).
6. Derive **drawings** with associative views, sections, and annotations tied to the model.

#### Design Intent and Good Practice

- Base the first sketch on the datum planes and origin so the model is orientation-consistent.
- Use meaningful feature and parameter names.
- Keep sketches simple; avoid referencing unstable edges (topological naming issues).
- Add fillets and chamfers late in the tree to reduce rebuild failures.
- Use skeleton or master models and top-down design for multi-part assemblies.
- Use configurations or design tables for part families (e.g., bolt sizes).

#### Assembly Modeling

- **Bottom-up**: create parts separately, then assemble.
- **Top-down**: define parts in the context of the assembly using shared references.
- **Degrees of freedom**: an unconstrained rigid body has 6; each mate removes some. Use interference and clearance checks, motion studies, and exploded views.
- **Bill of materials** is generated automatically from the assembly structure.

#### Mass Properties

For a solid body, volume, mass, center of mass, and inertia tensor are computed from the model:

$$m = \rho V,\qquad \mathbf{r}_{cm} = \frac{1}{m}\int_V \rho\,\mathbf{r}\,dV$$



$$I_{zz} = \int_V \rho\,(x^2 + y^2)\,dV$$

These values feed dynamics simulation, robot kinematics, and balancing calculations.

#### Common CAD Software Landscape

| Category | Examples |
| --- | --- |
| Mechanical CAD | SolidWorks, Autodesk Inventor, Fusion, PTC Creo, Siemens NX, Solid Edge, CATIA, Onshape, FreeCAD |
| 2D/architectural drafting | AutoCAD, LibreCAD, DraftSight |
| Electrical/electronic CAD (ECAD) | KiCad, Altium Designer, Autodesk Eagle, Cadence Allegro, EPLAN (electrical panels), SEE Electrical |
| Code-based CAD | OpenSCAD, CadQuery (Python on OpenCASCADE), build123d |
| Open kernels | OpenCASCADE, CGAL (geometry algorithms) |

The catalogue above is representative; product names and licensing change over time.

#### Scripted CAD Example (CadQuery)

```python
import cadquery as cq

# Parametric mounting plate with four holes and a central bore
length, width, thickness = 80.0, 50.0, 6.0
hole_dia, hole_offset = 6.0, 8.0
bore_dia = 20.0

plate = (
    cq.Workplane("XY")
    .box(length, width, thickness)
    .faces(">Z").workplane()
    .rect(length - 2*hole_offset, width - 2*hole_offset, forConstruction=True)
    .vertices()
    .hole(hole_dia)
    .faces(">Z").workplane()
    .hole(bore_dia)
    .edges("|Z").fillet(3.0)
)

cq.exporters.export(plate, "mount_plate.step")   # neutral STEP output
cq.exporters.export(plate, "mount_plate.stl")    # mesh for 3D printing
```

**Output**

The script produces a parametric 80 × 50 × 6 mm plate with four Ø6 mm mounting holes, a Ø20 mm central bore, and filleted vertical corners, exported as STEP and STL. Modifying the parameters regenerates the model, which suits automation and design-of-experiments workflows. Exact API behavior can vary by CadQuery version.

---

### Data Formats and Interoperability

| Format | Type | Notes |
| --- | --- | --- |
| STEP (ISO 10303, AP203/AP214/AP242) | Neutral B-rep, assembly, PMI (AP242) | Preferred for exchange; AP242 supports semantic GD&T and MBD |
| IGES | Neutral surfaces and curves | Legacy |
| STL | Triangulated mesh | Widely used for 3D printing; no units, color, or topology |
| 3MF | Mesh with metadata | Modern additive manufacturing format |
| DXF / DWG | 2D and 3D drafting | Laser cutting, waterjet, plotting |
| PDF (3D PDF, PRC) | Documentation | Viewing and archiving |
| JT, glTF, USD | Lightweight visualization | Digital twin and AR/VR |
| Gerber, ODB++, IPC-2581 | PCB manufacturing | ECAD output |
| G-code, ISO 6983, STEP-NC (ISO 14649/10303-238) | CNC instructions | CAM output |

---

### Model-Based Definition and the Digital Thread

**Model-Based Definition (MBD)** places product and manufacturing information (PMI: dimensions, GD&T, notes, surface finish) directly on the 3D model. Semantic (machine-readable) PMI allows downstream systems to consume tolerances automatically.

```mermaid
flowchart LR
    REQ[Requirements] --> CAD[CAD Model + PMI]
    CAD --> SIM[FEA / CFD / Kinematics]
    SIM --> CAD
    CAD --> PLM[PLM / PDM Revision Control]
    PLM --> CAM[CAM Toolpaths]
    PLM --> AM[Additive Manufacturing Prep]
    PLM --> CMM[CMM / Inspection Plan]
    CAM --> MACH[CNC Machine]
    AM --> PRINT[3D Printer]
    MACH --> PART[Physical Part]
    PRINT --> PART
    PART --> CMM
    CMM --> QDATA[Measurement Data - QIF]
    QDATA --> DT[Digital Twin]
    DT --> PLM
```

Related standards and initiatives:

- **QIF (Quality Information Framework, ISO 23952)**: XML-based format linking PMI, inspection plans, and measurement results.
- **STEP AP242** semantic PMI is the exchange format for MBD.
- **AutomationML, OPC UA, and the Asset Administration Shell (AAS)** attach mechanical data to Industry 4.0 asset descriptions.

---

### Engineering Drawings for Electrical, Electronic, and CPS Systems

CPS work spans more than mechanical parts. Related drawing types include:

| Drawing Type | Content | Standards / Tools |
| --- | --- | --- |
| Electrical schematic | Circuits, components, wiring logic | IEC 60617 (symbols), IEC 81346, ASME Y14.44, EPLAN |
| Wiring/harness drawing | Wire lists, connectors, routing | IPC/WHMA-A-620 (assemblies) |
| Panel layout | Enclosure component placement | EPLAN, SEE Electrical |
| P&ID (piping and instrumentation diagram) | Process equipment, valves, instruments | ISO 10628, ISA-5.1 |
| Fluid power schematic | Hydraulic and pneumatic circuits | ISO 1219-1/-2 |
| PCB layout | Copper layers, footprints, stackup | IPC-2221, IPC-7351, KiCad/Altium |
| Network and system architecture | Controllers, fieldbuses, switches | Vendor tools, SysML |
| Block diagram and SysML | System structure and behavior | OMG SysML |

Mechatronic design commonly coordinates MCAD and ECAD (for enclosures, PCB outlines, connector positions) through exchange of STEP models and IDF/IDX or ECAD–MCAD collaboration formats.

---

### Tolerancing in Manufacturing and Inspection

#### Manufacturing Considerations

- **Machining**: achievable tolerances depend on machine rigidity, thermal stability, tooling, and fixturing.
- **Additive manufacturing**: typical dimensional accuracy is looser than machining and varies by process and material; critical features are frequently machined after printing [Inference: specific accuracies depend on process, machine calibration, and geometry].
- **Sheet metal**: bend allowance and springback affect tolerances; general tolerances are wider.
- **Injection molding**: shrinkage, warpage, and draft angles shape tolerance choices.
- **PCB and electronics**: registration, hole-to-pad tolerances, and component placement accuracy govern design rules.

#### Thermal Effects

Dimensional change with temperature affects precision assemblies:

$$\Delta L = \alpha L_0 \Delta T$$

Standard reference temperature for dimensional measurement is 20 °C (ISO 1).

**Example**

A 200 mm steel part ($\alpha \approx 11.5\times10^{-6}\ \mathrm{K^{-1}}$) is measured at 30 °C.

$$\Delta L = (11.5\times10^{-6})(200)(10) = 0.023\ \mathrm{mm}$$

**Output**

The part appears about 23 µm longer than at 20 °C, which is significant compared to IT6/IT7 tolerances at that size, so temperature compensation or controlled metrology environments are needed.

#### Inspection Tools

| Tool | Typical Use |
| --- | --- |
| Calipers, micrometers | Direct linear and diameter measurement |
| Height gauges, dial indicators | Height, runout |
| Go/No-Go (limit) gauges | Fast pass/fail for holes, threads, shafts |
| Gauge blocks | Calibration reference standards |
| CMM (coordinate measuring machine) | 3D probing of GD&T features |
| Optical and vision systems | 2D features, non-contact |
| Laser scanners and structured-light scanners | Full-surface point clouds for profile comparison |
| Industrial CT | Internal features and porosity |
| Surface profilometers | Roughness parameters |

Measurement uncertainty should be small relative to the tolerance; a common rule of thumb is a **10:1** ratio (with **4:1** often the practical minimum) between tolerance and measurement uncertainty [Inference: conventions vary by industry].

**Gauge repeatability and reproducibility (GR&R)** assesses whether the measurement system is adequate; a total GR&R below about 10 % of tolerance is generally considered acceptable, and 10–30 % marginal, per common AIAG guidance.

---

### Reading a Drawing: Worked Example

Consider this annotated specification for a shaft:

```plaintext
Material: 42CrMo4, quenched and tempered, 300-350 HB
General tolerances: ISO 2768-mK
Surface roughness: Ra 3.2 (default), Ra 0.8 on bearing seats
Ø25 k6, Ra 0.8, cylindricity 0.005
Ø20 h7, circular runout 0.01 relative to A-B
Keyway: 8 P9 x 4, position 0.05 relative to A
Thread: M16x1.5 - 6g
Chamfers: 1 x 45 deg unless noted
Datum A, B: bearing journals (common axis A-B)
```

**Interpretation**

- The two bearing journals establish a common datum axis A-B, mirroring how the shaft rotates in its bearings.
- `Ø25 k6` is a shaft tolerance class that produces a transition-to-light-interference fit with an `H7` bearing bore, suitable for locating a bearing inner ring.
- Circular runout of 0.01 mm relative to A-B controls eccentricity and form of the `Ø20 h7` surface with respect to the rotation axis.
- The keyway width tolerance `P9` is a width fit for a standard key; position 0.05 to datum A controls its location.
- `M16×1.5 – 6g` specifies fine pitch, external thread tolerance class 6g.
- Undimensioned features fall under `ISO 2768-mK` general tolerances.

---

### Common Drawing and Tolerancing Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Over-tolerancing | Cost increase, low yield | Tolerance to function; apply process capability data |
| Missing datums for geometric tolerances | Ambiguous inspection | Define DRF from functional datum features |
| Redundant or conflicting dimensions | Interpretation disputes | Dimension each feature once; use reference dimensions |
| Ignoring assembly stack-up | Interference or excessive play | Perform worst-case or RSS analysis early |
| Using ± tolerances for location of hole patterns | Rectangular zones, tolerance accumulation | Use basic dimensions with position |
| Unspecified standard | Different interpretations of symbols | State governing standard in the title block |
| Thermal effects ignored | Measurement or fit errors | Specify reference temperature; consider CTE mismatch |
| Untracked revisions | Wrong version manufactured | PLM control, revision clouds, change orders |
| Over-reliance on model without PMI | Downstream ambiguity | Establish clear authority: drawing, model, or both |
| Rebuild failures in CAD | Broken features, lost intent | Robust constraints, stable references, and simple feature trees |

---

### Diagram: GD&T Datum Reference Frame (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="13">
<title>Datum Reference Frame (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold" font-size="15">Datum Reference Frame A-B-C (svg_diagram)</text>
<polygon points="140,200 380,200 470,150 230,150" fill="#e8f0fe" stroke="#333" />
<text x="305" y="182" text-anchor="middle">Datum A (primary plane, 3 contact points)</text>
<polygon points="140,200 380,200 380,110 140,110" fill="#e6f4ea" stroke="#333" fill-opacity="0.75" />
<text x="260" y="160" text-anchor="middle">Datum B (secondary plane, 2 points)</text>
<polygon points="380,200 470,150 470,60 380,110" fill="#fef7e0" stroke="#333" fill-opacity="0.85" />
<text x="425" y="130" text-anchor="middle" font-size="12">Datum C</text>
<text x="425" y="146" text-anchor="middle" font-size="11">(1 point)</text>
<circle cx="200" cy="185" r="4" fill="#c5221f" />
<circle cx="330" cy="185" r="4" fill="#c5221f" />
<circle cx="260" cy="160" r="4" fill="#c5221f" />
<line x1="300" y1="270" x2="300" y2="212" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<text x="300" y="288" text-anchor="middle" font-size="11">Primary datum constrains 3 DOF; secondary 2; tertiary 1 (total 6 DOF)</text>
</svg>

---

### Conclusion

Engineering drawing, CAD, and tolerancing together turn design intent into manufacturable, inspectable, and verifiable products. Drawings and annotated 3D models communicate geometry and requirements through standardized conventions; parametric CAD encodes design intent and enables automation; tolerancing (limits and fits, GD&T, stack-up analysis) manages the inevitable variation in real manufacturing. In Industry 4.0, semantic PMI, STEP AP242, QIF, and PLM integration carry this information across the digital thread from design to simulation, machining or additive manufacturing, inspection, and digital twin feedback.

**Next Steps**

- ISO GPS versus ASME Y14.5 differences in detail
- Advanced GD&T: composite position, profile with datum targets, bonus and shift tolerances
- Statistical tolerance analysis and Monte Carlo simulation
- Parametric and constraint-based modeling techniques
- Design for Manufacturing and Assembly (DFM/DFA)
- MCAD–ECAD co-design workflows
- CAM toolpath generation and G-code
- Additive manufacturing design rules and build-orientation planning
- Metrology, CMM programming, and measurement uncertainty
- PLM/PDM, revision control, and engineering change management
- Digital twin geometry, AAS, and OPC UA asset models
- Reverse engineering and 3D scanning