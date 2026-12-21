## STEP, IGES and Neutral CAD Exchange


### Overview

Every CAD system stores designs in a **native format** that encodes proprietary feature trees, sketches, constraints and kernel-specific geometry. Additive manufacturing (AM) workflows routinely cross organizational and software boundaries: designer to service bureau, CAD to simulation, CAD to slicer. A **neutral CAD exchange format** is a vendor-independent, publicly specified file format that carries design data between systems that do not share a native format.

Two refreshers are needed before going further:

- **Boundary representation (B-rep)** describes a solid by its bounding faces, edges and vertices. It stores *geometry* (exact surfaces such as planes, cylinders and NURBS) and *topology* (how faces, edges and vertices connect).
- **NURBS** (Non-Uniform Rational B-Splines) are the parametric curve and surface representation used by nearly all CAD kernels for freeform shapes.

Neutral formats transfer this exact B-rep geometry. This differs from mesh formats such as STL, which approximate surfaces with triangles and are what most slicers ultimately consume.

**Key Points**

- STEP (ISO 10303) is the modern, actively maintained standard. IGES is a legacy standard that remains common.
- Neutral exchange transfers *geometry* and, depending on the format and application protocol, *assembly structure, colors, PMI and metadata*. It almost never transfers *parametric history* (feature trees, sketches, constraints).
- For AM, the exchange goal is a **watertight, correctly scaled solid** that can be tessellated into a printable mesh.
- Exact geometry in a neutral file does not guarantee a valid solid after import. Tolerance mismatches, gaps and missing topology are the main failure sources.

### Fidelity Along the AM Data Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 230" width="780" height="230" font-family="sans-serif" font-size="12">
<title>Data fidelity along the CAD-to-print chain (svg_diagram)</title>
<text x="390" y="20" text-anchor="middle" font-size="14" font-weight="bold">Data Fidelity Along the CAD-to-Print Chain (svg_diagram)</text>
<rect x="10" y="50" width="130" height="70" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="75" y="76" text-anchor="middle">Native CAD</text>
<text x="75" y="94" text-anchor="middle">feature tree</text>
<text x="75" y="108" text-anchor="middle">+ history</text>
<rect x="165" y="50" width="130" height="70" rx="6" fill="#e6f4ea" stroke="#353" />
<text x="230" y="76" text-anchor="middle">STEP / IGES</text>
<text x="230" y="94" text-anchor="middle">exact B-rep</text>
<text x="230" y="108" text-anchor="middle">history lost</text>
<rect x="320" y="50" width="130" height="70" rx="6" fill="#fff4e5" stroke="#653" />
<text x="385" y="76" text-anchor="middle">Healed solid</text>
<text x="385" y="94" text-anchor="middle">sewn, watertight</text>
<text x="385" y="108" text-anchor="middle">units verified</text>
<rect x="475" y="50" width="130" height="70" rx="6" fill="#fce8e6" stroke="#533" />
<text x="540" y="76" text-anchor="middle">Mesh</text>
<text x="540" y="94" text-anchor="middle">STL / 3MF</text>
<text x="540" y="108" text-anchor="middle">chord error</text>
<rect x="630" y="50" width="130" height="70" rx="6" fill="#f3e8fd" stroke="#436" />
<text x="695" y="76" text-anchor="middle">Slicer</text>
<text x="695" y="94" text-anchor="middle">layers, toolpaths</text>
<text x="695" y="108" text-anchor="middle">G-code / build file</text>
<line x1="140" y1="85" x2="163" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="295" y1="85" x2="318" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="450" y1="85" x2="473" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="605" y1="85" x2="628" y2="85" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<text x="75" y="150" text-anchor="middle" fill="#335">editable</text>
<text x="230" y="150" text-anchor="middle" fill="#353">portable</text>
<text x="385" y="150" text-anchor="middle" fill="#653">printable</text>
<text x="540" y="150" text-anchor="middle" fill="#533">approximate</text>
<text x="695" y="150" text-anchor="middle" fill="#436">machine-ready</text>
<line x1="10" y1="175" x2="760" y2="175" stroke="#999" stroke-dasharray="4 3" />
<text x="10" y="198" fill="#555">Exact geometry preserved</text>
<text x="770" y="198" text-anchor="end" fill="#555">Geometry approximated by triangles</text>
</svg>

### STEP (ISO 10303)

#### Background

STEP, the **Standard for the Exchange of Product model data**, is formally ISO 10303. It is a large family of standards covering product data across engineering domains, not a single file format. Its main components:

- **EXPRESS (ISO 10303-11):** the data modeling language that defines entities, attributes and constraints.
- **Application Protocols (APs):** domain-specific subsets of STEP's shared resources. The AP determines which data a file can legitimately contain.
- **Implementation methods:** how a model is serialized into a file (Part 21 clear text, Part 28 XML, and others).

#### Application Protocols Relevant to AM

| AP | Name (abbreviated) | Typical Content | AM Relevance |
| --- | --- | --- | --- |
| AP203 | Configuration controlled 3D design | B-rep solids/surfaces, assembly structure, configuration data | Geometry-only transfer; no color or PMI in the original edition |
| AP214 | Core data for automotive mechanical design | Geometry, assemblies, colors, layers, some GD&T | Widely used default in many CAD exporters |
| AP242 | Managed model-based 3D engineering | Merges and extends AP203/AP214; semantic PMI, tessellated geometry, kinematics, validation properties | Preferred modern choice; carries tolerances and annotations without drawings |
| AP238 | Application interpreted model for computerized numerical controllers (STEP-NC) | Machining operations and toolpath semantics | Subtractive-focused; shows the model-driven manufacturing direction |

AP242 has had multiple editions since its first publication. Which entities an exporter writes depends on the edition and software version, so verify with your tools [version-dependent].

#### File Encodings

- **Part 21 (clear-text):** `.step`, `.stp`, `.p21`. By far the most common. ASCII, human-inspectable, line-oriented.
- **Part 28 (XML):** `.stpx`. Verbose and used less frequently.
- Compressed archives (e.g., `.stpz`, zipped Part 21) are used by some vendors and are not universally supported [version-dependent].

#### Part 21 File Structure

A Part 21 file has a **HEADER** section and a **DATA** section. Each entity instance has a unique numeric ID, an entity type and attributes, which may reference other instances by ID (`#123`).

**Example**

An abbreviated fragment (not a complete, valid file). Comments use `/* ... */`.

```plaintext
ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('Bracket'),'2;1');
FILE_NAME('bracket.step','2026-10-01T09:00:00',('Author'),('Org'),
  'Preprocessor','CAD System','');
FILE_SCHEMA(('AP242_MANAGED_MODEL_BASED_3D_ENGINEERING_MIM_LF { 1 0 10303 442 1 1 4 }'));
ENDSEC;
DATA;
/* Units and uncertainty (context) */
#1=( LENGTH_UNIT() NAMED_UNIT(*) SI_UNIT(.MILLI.,.METRE.) );
#2=( NAMED_UNIT(*) PLANE_ANGLE_UNIT() SI_UNIT($,.RADIAN.) );
#3=( NAMED_UNIT(*) SI_UNIT($,.STERADIAN.) SOLID_ANGLE_UNIT() );
#4=UNCERTAINTY_MEASURE_WITH_UNIT(LENGTH_MEASURE(1.E-07),#1,
  'distance_accuracy_value','confusion accuracy');
/* Geometry */
#10=CARTESIAN_POINT('',(0.,0.,0.));
#11=DIRECTION('',(0.,0.,1.));
#12=DIRECTION('',(1.,0.,0.));
#13=AXIS2_PLACEMENT_3D('',#10,#11,#12);
#14=PLANE('',#13);
/* Topology (elided) */
/* ... VERTEX_POINT, EDGE_CURVE, ORIENTED_EDGE, EDGE_LOOP ... */
#40=FACE_OUTER_BOUND('',#39,.T.);
#41=ADVANCED_FACE('',(#40),#14,.T.);
/* ... more faces ... */
#90=CLOSED_SHELL('',(#41 /* , ... */));
#91=MANIFOLD_SOLID_BREP('Bracket',#90);
ENDSEC;
END-ISO-10303-21;
```

#### Key Entities and What They Indicate

| Entity | Meaning |
| --- | --- |
| `CARTESIAN_POINT`, `DIRECTION`, `AXIS2_PLACEMENT_3D` | Basic geometric primitives and local coordinate frames |
| `PLANE`, `CYLINDRICAL_SURFACE`, `B_SPLINE_SURFACE_WITH_KNOTS` | Surface geometry (analytic and freeform) |
| `LINE`, `CIRCLE`, `B_SPLINE_CURVE_WITH_KNOTS` | Curve geometry |
| `VERTEX_POINT`, `EDGE_CURVE`, `ORIENTED_EDGE`, `EDGE_LOOP` | Topology: connectivity of the boundary |
| `ADVANCED_FACE`, `CLOSED_SHELL` | Faces bounded by loops and grouped into a shell |
| `MANIFOLD_SOLID_BREP` | A true **solid** (closed shell with inside/outside) |
| `SHELL_BASED_SURFACE_MODEL`, `MANIFOLD_SURFACE_SHAPE_REPRESENTATION` | **Surface-only** models; not guaranteed to enclose volume |
| `PRODUCT`, `PRODUCT_DEFINITION`, `NEXT_ASSEMBLY_USAGE_OCCURRENCE` | Part identity and assembly hierarchy |
| `STYLED_ITEM`, `COLOUR_RGB` | Presentation color attached to geometry |
| `TESSELLATED_SOLID` (AP242) | Mesh-based geometry carried in STEP [availability depends on edition and exporter] |

#### AP242 Capabilities Useful to AM

- **Semantic PMI:** GD&T, datums and dimensions stored as machine-readable data tied to model faces, not as drawing annotations. This supports downstream inspection planning.
- **Validation properties:** volume, surface area and centroid computed by the sender and stored in the file so the receiver can verify the translation.
- **Assembly and product structure:** retains part hierarchy, which matters for multi-body builds and nesting.
- **Tessellated geometry:** lets a file carry a mesh alongside or in place of exact B-rep, used for lightweight visualization and some mesh-heavy workflows.
- Whether and how a given exporter or importer supports these items varies, so run a test round-trip before relying on them [version-dependent].

### IGES

#### Background

**IGES (Initial Graphics Exchange Specification)** was published as an ANSI standard (ANSI Y14.26M) in the early 1980s. Its last published version is 5.3 (1996), and active standardization development has ceased, with STEP as its recognized successor. It persists because many legacy systems, supplier pipelines and surfacing tools still export it.

#### File Structure

IGES files are fixed-format ASCII with **80-character records**. Columns 1-72 carry data, column 73 holds the section letter and columns 74-80 hold a sequence number.

| Section | Letter | Purpose |
| --- | --- | --- |
| Start | S | Human-readable description |
| Global | G | Delimiters, product ID, **units flag**, scale, **minimum resolution**, maximum coordinate, author |
| Directory Entry | D | Two 80-column lines per entity: type, parameter pointer, status, form, color, layer, transformation |
| Parameter Data | P | The actual numeric/geometric parameters of each entity |
| Terminate | T | Record counts for the other sections |

A schematic of the layout (illustrative, not column-accurate):

```plaintext
Bracket test model                                                      S      1
1H,,1H;,7Hbracket,11Hbracket.igs,...,2,...,1.0E-05,...;                 G      1
     126       1       0       1       0       0       0       0       0D      1
     126       0       0       4       0                                D      2
126,3,2,0,0,1,0,...;                                                    1P      1
S      1G      3D      2P      1                                        T      1
```

#### Common Entity Types

| Type | Entity |
| --- | --- |
| 100 | Circular arc |
| 110 | Line |
| 126 | Rational B-spline curve |
| 128 | Rational B-spline surface |
| 142 | Curve on a parametric surface |
| 143 / 144 | Bounded surface / Trimmed (parametric) surface |
| 186 | Manifold solid B-rep object |
| 502, 504, 508, 510, 514 | Vertex list, edge list, loop, face, shell (B-rep topology) |
| 314 | Color definition |

#### The Surface-Only Problem

Most IGES exports represent a part as a **collection of independent trimmed surfaces** (types 128, 142, 144) without shared topology. Each surface carries its own trim curves, and adjacent surfaces are only *intended* to meet along their boundaries. On import, the receiving system must **sew** (stitch) these faces together by matching edges within a tolerance. If the exporter and importer tolerances disagree, you get:

- Gaps or slivers between faces
- Duplicate or overlapping faces
- Failure to form a closed shell, so no solid can be created

Entity 186 (manifold solid B-rep) can carry true topology, but many exporters do not write it, so receivers cannot count on it.

### STEP vs. IGES

| Aspect | STEP | IGES |
| --- | --- | --- |
| Status | Maintained, evolving ISO standard | Legacy, last version 1996 |
| Solids with topology | Standard (`MANIFOLD_SOLID_BREP`) | Possible (type 186) but often absent |
| Assemblies | Supported | Weak/limited |
| Colors, layers | Supported (AP214/AP242) | Supported (basic) |
| PMI / GD&T | Semantic PMI in AP242 | Not semantic; drawing-oriented annotations |
| Validation data | Supported (AP242 and recommended practices) | None |
| Typical failure | Unit/tolerance mismatch, unsupported AP content | Gaps, unsewn surfaces, lost solids |
| Recommendation | Default for neutral exchange | Use only when the partner system requires it |

### Other Exchange Formats

| Format | Type | Notes |
| --- | --- | --- |
| Parasolid (`.x_t`, `.x_b`) | Kernel-native, widely licensed | Not strictly neutral, but a de facto exchange format between Parasolid-based systems; usually higher fidelity than STEP between them |
| ACIS (`.sat`, `.sab`) | Kernel-native | Similar role for ACIS-based systems |
| JT (ISO 14306) | Lightweight visualization + B-rep | Common in PLM and large assemblies |
| STL | Triangle mesh | Geometry only; no units, color or topology guarantees |
| 3MF | Mesh + print metadata (ZIP/XML) | Carries units, color, materials and build data; designed for AM |
| AMF (ISO/ASTM 52915) | Mesh + metadata (XML) | Standardized AM format; less adopted in practice than 3MF |
| OBJ, PLY | Mesh | Color/texture-capable; occasionally used in full-color AM |
| DXF | 2D (and limited 3D) | Used for 2D profiles; not a general 3D solid exchange format |

### Neutral Exchange in an AM Pipeline

```mermaid
flowchart TD
    A[Native CAD model] --> B{Recipient needs editable features?}
    B -- Yes, same CAD vendor --> C[Send native file]
    B -- Yes, different vendor --> D[Send STEP plus design intent notes]
    B -- No, geometry only --> E{Need PMI, color, assembly?}
    E -- Yes --> F[Export STEP AP242 or AP214]
    E -- No --> G[Export STEP AP203/AP214]
    D --> H[Import and validate]
    F --> H
    G --> H
    H --> I{Valid closed solid?}
    I -- No --> J[Heal: sew, fix, rebuild faces]
    J --> H
    I -- Yes --> K[Tessellate within chord tolerance]
    K --> L[Export STL or 3MF]
    L --> M[Slicer]
```

### Tessellation: Where Exact Geometry Becomes a Mesh

Slicers generally consume triangle meshes, so the B-rep in a STEP file is tessellated at some point. The key control is **chord deviation** (the sagitta $s$), the maximum distance between the true curve and the straight chord of length $c$ on a circle of radius $r$:

$$s = r - \sqrt{r^2 - \left(\tfrac{c}{2}\right)^2}$$

Solving for the longest allowable chord for a target deviation:

$$c = 2\sqrt{2rs - s^2}$$

The angle subtended by each chord and the segment count for a full circle are:

$$\theta = 2\arcsin\left(\tfrac{c}{2r}\right), \qquad N = \frac{2\pi}{\theta}$$

**Example**

A hole of radius $r = 10$ mm with a target deviation $s = 0.01$ mm:

$$c = 2\sqrt{2(10)(0.01) - 0.01^2} = 2\sqrt{0.1999} \approx 0.894\ \text{mm}$$



$$\theta = 2\arcsin(0.0447) \approx 0.0894\ \text{rad}, \qquad N \approx 70.3 \Rightarrow 71\ \text{segments}$$

**Output**

Roughly 71 facets around the circumference keep the hole within 10 µm of the true circle. Halving the allowed deviation increases $N$ by about $\sqrt{2}$ for small $s$, which is why tight tolerances inflate file size quickly. Choose a tolerance below the printer's effective resolution, since going finer inflates the mesh without improving the part.

### Practical Workflows

#### Inspecting a STEP File Without a CAD System

A dependency-free Python script that reads the schema, unit declarations and entity counts. It helps identify whether a file contains true solids or surfaces only.

```python
import re
import sys
from collections import Counter

def inspect_step(path: str) -> None:
    with open(path, encoding="latin-1") as f:
        text = f.read()
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)  # strip comments

    schema = re.search(r"FILE_SCHEMA\s*\(\s*\(\s*'([^']*)'", text)
    print("Schema:", schema.group(1).strip() if schema else "not found")

    # Simple (non-complex) entity instances only: #id=NAME(
    counts = Counter(
        re.findall(r"#\d+\s*=\s*([A-Z0-9_]+)\s*\(", text)
    )

    solids = counts["MANIFOLD_SOLID_BREP"] + counts["BREP_WITH_VOIDS"]
    surface_models = (counts["SHELL_BASED_SURFACE_MODEL"]
                      + counts["MANIFOLD_SURFACE_SHAPE_REPRESENTATION"])
    print(f"Solid B-reps: {solids}")
    print(f"Surface-only models: {surface_models}")
    print(f"Faces: {counts['ADVANCED_FACE']}")
    print(f"Products: {counts['PRODUCT']}")
    print(f"Tessellated solids: {counts['TESSELLATED_SOLID']}")

    if "SI_UNIT(.MILLI.,.METRE.)" in text.replace(" ", ""):
        print("Length unit: millimetre")
    elif "INCH" in text:
        print("Length unit: inch (check scaling for AM)")
    else:
        print("Length unit: not determined by this script")

    if solids == 0 and surface_models > 0:
        print("WARNING: surface-only content; sewing will be required.")

if __name__ == "__main__":
    inspect_step(sys.argv[1])
```

This script does not parse complex entity instances (`#1=( A() B() )`) and will not recognize every unit declaration style, so treat its output as a quick triage rather than validation.

#### Import, Heal, Verify, Tessellate with pythonocc-core (OpenCASCADE)

```python
from OCC.Core.STEPControl import STEPControl_Reader
from OCC.Core.IFSelect import IFSelect_RetDone
from OCC.Core.ShapeFix import ShapeFix_Shape
from OCC.Core.BRepCheck import BRepCheck_Analyzer
from OCC.Core.BRepMesh import BRepMesh_IncrementalMesh
from OCC.Core.StlAPI import StlAPI_Writer
from OCC.Core.GProp import GProp_GProps
from OCC.Core.BRepGProp import brepgprop

def step_to_stl(src: str, dst: str, lin_defl: float = 0.01, ang_defl: float = 0.1):
    reader = STEPControl_Reader()
    if reader.ReadFile(src) != IFSelect_RetDone:
        raise RuntimeError("STEP read failed")
    reader.TransferRoots()
    shape = reader.OneShape()

    if not BRepCheck_Analyzer(shape).IsValid():
        fixer = ShapeFix_Shape(shape)
        fixer.Perform()
        shape = fixer.Shape()
        if not BRepCheck_Analyzer(shape).IsValid():
            raise RuntimeError("Shape still invalid after healing")

    props = GProp_GProps()
    brepgprop.VolumeProperties(shape, props)
    print(f"Volume: {props.Mass():.3f} (model units cubed)")

    # linear deflection (model units), relative flag, angular deflection (rad)
    BRepMesh_IncrementalMesh(shape, lin_defl, False, ang_defl, True)

    writer = StlAPI_Writer()
    writer.SetASCIIMode(False)  # binary STL
    writer.Write(shape, dst)

step_to_stl("part.step", "part.stl")
```

Method names and signatures for volume properties differ between pythonocc-core releases (older versions expose `brepgprop_VolumeProperties`), so adjust to your installed version [version-dependent].

#### Mesh-Side Verification with trimesh

```python
import trimesh

mesh = trimesh.load("part.stl")
print("Watertight:", mesh.is_watertight)
print("Winding consistent:", mesh.is_winding_consistent)
print("Volume:", mesh.volume)
print("Bounding box extents:", mesh.extents)
```

Compare `mesh.volume` against the volume computed from the B-rep. A large discrepancy points to missing faces, a unit error or inverted orientation.

#### Using CadQuery

```python
import cadquery as cq

result = cq.importers.importStep("part.step")
cq.exporters.export(result, "part.stl", tolerance=0.01, angularTolerance=0.1)
```

### Validation Checklist

| Check | Why | How |
| --- | --- | --- |
| Units | A silent inch/mm mismatch yields a part 25.4 times too large or small | Read the unit entities in STEP or the units flag in IGES Global; confirm bounding box against the design |
| Solid vs. surface | Slicers need enclosed volume | Look for `MANIFOLD_SOLID_BREP`; confirm the importer reports a solid |
| Volume and area | Detect lost or duplicated faces | Compare against sender-provided validation properties or the native CAD mass properties |
| Face count | Detect unintended face splitting or merging | Compare face counts before and after |
| Shape validity | Detect bad topology | `BRepCheck_Analyzer` or the CAD system's check/analyze tool |
| Watertightness | Required for most slicers | Check after tessellation (`is_watertight`) |
| Minimum features | Thin walls and tiny edges may not print | Verify against the process's minimum wall and feature size |

The **CAx Implementor Forum (CAx-IF)** publishes recommended practices for STEP translators, including validation properties, and NIST provides a free STEP File Analyzer and Viewer that reports which entities a file contains. Check the current versions of both resources before use.

### Common Failure Modes

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Part appears at wrong scale | Unit flag misread or ignored | Set import units explicitly; re-export with units declared |
| Gaps or "open shell" after IGES import | Sewing tolerance smaller than the exporter's gap | Increase sewing tolerance in controlled steps; re-export as STEP |
| Imported as surfaces, not a solid | Source exported surface bodies, or the AP/export option omitted solids | Re-export with "solid" option; sew and thicken or cap manually |
| Missing colors | AP203 (no color support) or exporter option off | Use AP214/AP242 and enable color export |
| Sliver faces, tiny edges | Tolerance mismatch between kernels | Run healing (small-edge removal, face merge) |
| Inverted normals / inside-out solid | Orientation flags lost or inconsistent | Re-orient shell; recompute orientation on import |
| Assembly flattened to one body | Export set to single-body or bodies merged | Export assembly structure; or merge intentionally for printing |
| Smooth surfaces look faceted in the print | Tessellation tolerance too coarse | Reduce chord deviation and angular deflection |
| Round-trip changes shape slightly | Different curve parameterization and approximation in the new kernel | Accept within tolerance; validate volume and key dimensions |

### Best Practices for AM

- Keep the **native file as the master**. Treat STEP as an exchange and archive copy, not as an editable source.
- Use **STEP AP242 or AP214** by default, and use IGES only when a partner system requires it.
- Export **solids**, not surface bodies, and one body per printed part unless an assembly is intended.
- Declare and confirm **units** (millimetres is the norm for AM) on both ends.
- Perform a **round-trip test** with a representative part: export, import in the target system, compare volume, bounding box and face count.
- Tessellate with a tolerance matched to the process resolution, and prefer **3MF** for the final hand-off to the slicer when it supports it, since it carries units and metadata that STL lacks.
- Record the exporter name and version, the AP used and the tolerances in the delivery notes.

### Conclusion

STEP is the dependable neutral format for moving exact B-rep geometry, assemblies and, with AP242, semantic PMI between CAD systems, while IGES survives mainly as a legacy interface with weaker topology guarantees. In AM, neutral exchange is one stage in a longer chain: the imported geometry must be verified as a watertight solid with correct units before it is tessellated into the mesh the slicer needs. Validating volume, units and topology at each handoff prevents most downstream print failures.

**Related Topics**

- B-rep topology and NURBS surface mathematics
- STL, 3MF and AMF mesh formats and their metadata
- Mesh repair: hole filling, non-manifold edge removal, normal orientation
- Geometry healing and sewing tolerances in CAD kernels
- Parasolid, ACIS, and JT for kernel-level and PLM exchange
- Model-based definition (MBD) and semantic PMI in AP242
- Lattice and implicit geometry export to AM formats
- Design for AM checks: minimum wall, overhang and feature size verification