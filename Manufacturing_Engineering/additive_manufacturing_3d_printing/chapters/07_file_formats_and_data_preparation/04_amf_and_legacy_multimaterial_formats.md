## AMF and Legacy Multimaterial Formats


### Overview

STL, the baseline additive manufacturing (AM) mesh format, stores only an unordered set of triangles: no units, no color, no material assignment, and no metadata. As multi-color and multi-material printing emerged, the industry needed ways to say "this region is material A, that region is material B." Two families of answers appeared:

1. **Purpose-built AM formats**, chiefly **AMF** (Additive Manufacturing File Format), standardized as ASTM F2915 and later ISO/ASTM 52915.
2. **Repurposed general 3D formats and workarounds**, such as one STL per material, OBJ with material libraries, VRML/X3D for full-color powder and binder printing, PLY vertex colors, non-standard color fields in STL, and vendor-specific job formats.

Today the AM-specific format most widely adopted for new multi-material work is 3MF (a zipped, XML-based package format), and AMF has seen limited adoption. AMF and the legacy approaches remain relevant because older files, older machines, and some research and vendor workflows still use them.

**Key Points**

- AMF is an **XML** format (optionally ZIP-compressed) that defines units, indexed vertices, volumes with material assignments, colors, composite materials, textures, and instance arrangements ("constellations").
- AMF's most ambitious features (curved triangle patches, formula-defined graded materials) are rarely implemented in software [Inference based on typical support in common tools; verify per tool].
- Legacy multimaterial approaches typically encode material by **file separation**, **color**, or **vendor conventions**, and often lose units, interfaces, and print metadata.

### AMF Background

| Aspect | Detail |
| --- | --- |
| Standard | Originally ASTM F2915 (first published around 2011 to 2012); later published as ISO/ASTM 52915, with revised editions. Edition years and exact version numbers should be confirmed against the current standard text [Unverified] |
| Encoding | XML text; file extension `.amf` |
| Compression | An AMF may be a ZIP archive containing a single `.amf` XML file; readers detect this by the ZIP signature (`PK`) |
| Design goals | Fix STL's gaps: units, color, materials, curved geometry, multiple objects, metadata, and extensibility |
| Default unit | Millimeter when the unit attribute is absent |
| Typical status | Supported by some slicers and mesh tools; less common than STL and 3MF. Support for individual features varies by software and version |

### AMF Document Structure

An AMF file has a single root `<amf>` element containing, in order of typical use: metadata, materials, textures, objects, constellations, and further metadata.

```mermaid
flowchart TD
    A["&lt;amf unit version&gt;"] --> M["&lt;metadata&gt; (name, author, ...)"]
    A --> MAT["&lt;material id&gt;<br/>color, composite, metadata"]
    A --> TEX["&lt;texture id&gt;<br/>embedded image data"]
    A --> OBJ["&lt;object id&gt;"]
    A --> CON["&lt;constellation id&gt;<br/>instances"]
    OBJ --> MESH["&lt;mesh&gt;"]
    OBJ --> OC["&lt;color&gt; (object default)"]
    MESH --> VERTS["&lt;vertices&gt;<br/>vertex, coordinates, normal"]
    MESH --> EDGES["&lt;edges&gt;<br/>(optional tangents)"]
    MESH --> VOL["&lt;volume materialid&gt;<br/>triangle v1 v2 v3"]
    CON --> INST["&lt;instance objectid&gt;<br/>deltax/y/z, rx/ry/rz"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 230" width="680" height="230" font-family="sans-serif" font-size="12">
<text x="340" y="18" text-anchor="middle" font-weight="bold">AMF Element Hierarchy (svg_diagram)</text>
<rect x="270" y="30" width="140" height="30" rx="5" fill="#e8f0fe" stroke="#335" />
<text x="340" y="50" text-anchor="middle">amf (unit, version)</text>
<rect x="20" y="95" width="110" height="30" rx="5" fill="#fdf0e8" stroke="#335" />
<text x="75" y="115" text-anchor="middle">metadata</text>
<rect x="150" y="95" width="110" height="30" rx="5" fill="#fdf0e8" stroke="#335" />
<text x="205" y="115" text-anchor="middle">material</text>
<rect x="280" y="95" width="110" height="30" rx="5" fill="#eaf5ea" stroke="#335" />
<text x="335" y="115" text-anchor="middle">object</text>
<rect x="410" y="95" width="110" height="30" rx="5" fill="#fdf0e8" stroke="#335" />
<text x="465" y="115" text-anchor="middle">texture</text>
<rect x="540" y="95" width="120" height="30" rx="5" fill="#fdf0e8" stroke="#335" />
<text x="600" y="115" text-anchor="middle">constellation</text>
<rect x="215" y="165" width="100" height="30" rx="5" fill="#eaf5ea" stroke="#335" />
<text x="265" y="185" text-anchor="middle">vertices</text>
<rect x="335" y="165" width="100" height="30" rx="5" fill="#eaf5ea" stroke="#335" />
<text x="385" y="185" text-anchor="middle">edges (opt.)</text>
<rect x="455" y="165" width="130" height="30" rx="5" fill="#eaf5ea" stroke="#335" />
<text x="520" y="185" text-anchor="middle">volume (materialid)</text>
<path d="M340 60 V80 H75 V95 M340 60 V80 H205 V95 M340 60 V95 M340 60 V80 H465 V95 M340 60 V80 H600 V95" stroke="#335" stroke-width="1.5" fill="none" />
<path d="M335 125 V145 H265 V165 M335 125 V165 M335 125 V145 H520 V165" stroke="#335" stroke-width="1.5" fill="none" />
<text x="335" y="215" text-anchor="middle">(mesh element sits between object and its vertices/edges/volumes)</text>
</svg>

### Core Elements

| Element | Purpose | Notes |
| --- | --- | --- |
| `<amf unit="..." version="...">` | Root; sets the length unit for all coordinates | Units defined by the standard: inch, millimeter, meter, feet, micrometer |
| `<metadata type="...">` | Name/value descriptive data (name, description, author, copyright, and others) | Can appear on the document, objects, materials, and volumes |
| `<material id>` | Defines a material with optional color, composition, and metadata | Referenced by volumes via `materialid` |
| `<object id>` | A printable item; contains a mesh | Objects are placed using constellations or default placement |
| `<mesh>` | Geometry of an object | Contains vertices, optional edges, and one or more volumes |
| `<vertices>` / `<vertex>` | Indexed vertex list with `<coordinates>` (`<x>`, `<y>`, `<z>`) and optional `<normal>` | Vertices are stored once and referenced by index, unlike STL |
| `<edges>` / `<edge>` | Optional tangent vectors at vertices to describe curved (non-planar) triangles | Rarely supported; unsupporting software typically treats triangles as flat [Inference] |
| `<volume materialid>` | A closed region of the mesh, made of `<triangle>` elements (`<v1>`, `<v2>`, `<v3>` vertex indices) | Each volume is assigned a material; volumes share the mesh's vertex list |
| `<color>` | RGBA values from 0 to 1 (`<r>`, `<g>`, `<b>`, optional `<a>`) | Can be defined on materials, objects, volumes, or triangles (more specific levels override) |
| `<composite>` | Mixes base materials by proportion within a material definition | Proportions can be constants or formulas of position |
| `<texture>` | Embedded image (3D volumetric textures are described by the standard) | Used with formulas to map color or composition |
| `<constellation>` / `<instance>` | Arranges copies of objects with offsets (`deltax`, `deltay`, `deltaz`) and rotations (`rx`, `ry`, `rz`) | Defines a build layout or assembly |

The triangle winding follows the same outward-facing right-hand rule as STL, and an AMF volume is expected to be a closed, non-self-intersecting region. Neighboring volumes may share an interface surface.

### Example: Two-Material AMF

Two closed tetrahedral volumes share a face. Each volume is assigned a different material with a color.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<amf unit="millimeter" version="1.1">
  <metadata type="name">Two-material example</metadata>

  <material id="1">
    <metadata type="name">Red resin</metadata>
    <color><r>0.90</r><g>0.10</g><b>0.10</b></color>
  </material>
  <material id="2">
    <metadata type="name">Blue resin</metadata>
    <color><r>0.10</r><g>0.20</g><b>0.90</b></color>
  </material>

  <object id="0">
    <mesh>
      <vertices>
        <vertex><coordinates><x>0</x><y>0</y><z>0</z></coordinates></vertex>
        <vertex><coordinates><x>10</x><y>0</y><z>0</z></coordinates></vertex>
        <vertex><coordinates><x>0</x><y>10</y><z>0</z></coordinates></vertex>
        <vertex><coordinates><x>0</x><y>0</y><z>10</z></coordinates></vertex>
        <vertex><coordinates><x>10</x><y>10</y><z>10</z></coordinates></vertex>
      </vertices>

      <volume materialid="1">
        <triangle><v1>0</v1><v2>2</v2><v3>1</v3></triangle>
        <triangle><v1>0</v1><v2>1</v2><v3>3</v3></triangle>
        <triangle><v1>0</v1><v2>3</v2><v3>2</v3></triangle>
        <triangle><v1>1</v1><v2>2</v2><v3>3</v3></triangle>
      </volume>

      <volume materialid="2">
        <triangle><v1>1</v1><v2>3</v2><v3>2</v3></triangle>
        <triangle><v1>1</v1><v2>2</v2><v3>4</v3></triangle>
        <triangle><v1>2</v1><v2>3</v2><v3>4</v3></triangle>
        <triangle><v1>3</v1><v2>1</v2><v3>4</v3></triangle>
      </volume>
    </mesh>
  </object>

  <constellation id="0">
    <instance objectid="0">
      <deltax>0</deltax><deltay>0</deltay><deltaz>0</deltaz>
      <rx>0</rx><ry>0</ry><rz>0</rz>
    </instance>
    <instance objectid="0">
      <deltax>30</deltax><deltay>0</deltay><deltaz>0</deltaz>
      <rx>0</rx><ry>0</ry><rz>90</rz>
    </instance>
  </constellation>
</amf>
```

The shared face (vertices 1, 2, 3) appears in both volumes with opposite winding, as each volume's outward normal points away from its own interior. The constellation places two instances of the object, the second shifted 30 mm in x and rotated 90 degrees about z. Handling of constellations, and which one is used for the build, varies by software.

### Composite and Graded Materials

AMF can describe a material as a mixture of other materials:

```xml
<material id="3">
  <metadata type="name">Blend A/B</metadata>
  <composite materialid="1">0.7</composite>
  <composite materialid="2">0.3</composite>
</material>
```

The composite proportions are intended to describe volume fractions of the referenced base materials. For physical meaning they should be non-negative and normalized:

$$\sum_i w_i=1,\qquad 0\le w_i\le1$$

The standard also allows these proportions, and color channels, to be **formulas** of the spatial coordinates $x$, $y$, $z$, enabling functionally graded materials, for example a smooth transition from material 1 to material 2 along $x$:

$$w_1(x)=1-\frac{x}{L},\qquad w_2(x)=\frac{x}{L}$$

The formula grammar and available functions are defined in the standard; software support for formulas and textures is limited and inconsistent [Unverified], so graded materials in AMF should be treated as a feature to test on the target toolchain rather than assume.

### Units

| AMF unit | Millimeters per unit |
| --- | --- |
| `millimeter` (default) | 1 |
| `micrometer` | 0.001 |
| `meter` | 1000 |
| `inch` | 25.4 |
| `feet` | 304.8 |

A significant advantage over STL is that the unit is explicit, removing the 25.4x ambiguity of unit-less files.

### Example: Reading AMF in Python

```python
import zipfile
import xml.etree.ElementTree as ET
import numpy as np

UNIT_MM = {"millimeter": 1.0, "micrometer": 0.001, "meter": 1000.0,
           "inch": 25.4, "feet": 304.8}

def load_amf_xml(path):
    with open(path, "rb") as f:
        sig = f.read(2)
    if sig == b"PK":                                       # compressed AMF is a ZIP archive
        with zipfile.ZipFile(path) as z:
            name = next(n for n in z.namelist() if n.lower().endswith(".amf"))
            return z.read(name)
    with open(path, "rb") as f:
        return f.read()

def read_amf(path):
    root = ET.fromstring(load_amf_xml(path))
    scale = UNIT_MM.get(root.get("unit", "millimeter"), 1.0)

    materials = {}
    for m in root.findall("material"):
        c = m.find("color")
        rgb = tuple(float(c.findtext(k, "0")) for k in "rgb") if c is not None else None
        name = next((md.text for md in m.findall("metadata") if md.get("type") == "name"), None)
        materials[m.get("id")] = {"name": name, "rgb": rgb}

    objects = []
    for obj in root.findall("object"):
        mesh = obj.find("mesh")
        verts = np.array([[float(v.findtext(f"coordinates/{a}")) for a in "xyz"]
                          for v in mesh.findall("vertices/vertex")]) * scale
        volumes = []
        for vol in mesh.findall("volume"):
            tris = np.array([[int(t.findtext(k)) for k in ("v1", "v2", "v3")]
                             for t in vol.findall("triangle")])
            p = verts[tris]                                # (F, 3, 3)
            signed_vol = np.einsum("ij,ij->i", p[:, 0], np.cross(p[:, 1], p[:, 2])).sum() / 6.0
            volumes.append({"materialid": vol.get("materialid"),
                            "triangles": len(tris),
                            "volume_mm3": float(signed_vol)})
        objects.append({"id": obj.get("id"), "vertices": len(verts), "volumes": volumes})
    return materials, objects

materials, objects = read_amf("example.amf")
print(materials)
for o in objects:
    print(o)
```

**Output** (for the example file above)



```
{'1': {'name': 'Red resin', 'rgb': (0.9, 0.1, 0.1)}, '2': {'name': 'Blue resin', 'rgb': (0.1, 0.2, 0.9)}}
{'id': '0', 'vertices': 5, 'volumes': [{'materialid': '1', 'triangles': 4, 'volume_mm3': 166.66...},
                                       {'materialid': '2', 'triangles': 4, 'volume_mm3': <positive value>}]}
```

**Key Points**

- A negative signed volume for a volume indicates inverted winding.
- This reader ignores curved edges, textures, formulas, and constellations; a full implementation must handle these or document that it does not.
- XML namespaces, optional elements, and differing version attributes (for example 1.0, 1.1, 1.2) can appear; behavior varies by writer.

### Legacy Multimaterial Approaches

Because STL cannot assign materials, many workflows grew up around it and around other general 3D formats.

| Approach | How material or color is encoded | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **One STL per material** | Each material's geometry is a separate file; the slicer or printer software assigns a material/extruder to each file | Works with any STL-capable tool; simple | No unit or color; interface between parts is implicit; files must share the same coordinate origin; overlap or gaps at interfaces; assignment is outside the file |
| **Multi-shell STL with named solids (ASCII)** | Separate `solid ... endsolid` blocks named per material | Single file | Not universally parsed; names are not standardized; binary STL cannot hold them |
| **STL with color in attribute bytes or header** | The 2-byte attribute field (or a header tag) carries a color value | Single file, per-triangle color | Non-standard; different vendors use incompatible conventions; typically limited to color, not material [Unverified compatibility] |
| **OBJ + MTL** | Faces reference named materials (`usemtl`) defined in a companion `.mtl` file, which can include color and texture maps | Widely supported; textures | Two or more files that must travel together; no units; material properties describe appearance, not physical material |
| **VRML / X3D** | Colors and textures per face or vertex in a scene description | Used by some full-color powder/binder-jet and color-jet workflows; supports textures | Appearance-oriented; large; no print metadata |
| **PLY** | Per-vertex (sometimes per-face) color properties | Common for scan data; simple | Vertex color blends across faces; no material concept |
| **COLLADA (DAE), 3DS, FBX** | Scene and material descriptions from DCC tools | Rich appearance data | Not designed for manufacturing; units and scale inconsistent |
| **Vendor-specific job or project formats** | Proprietary packages describing material assignment, resolution, and print recipes for specific machines (for example inkjet photopolymer and powder-binder systems) | Complete control for that machine | Not portable; documentation may be limited; exact structures are vendor and version specific [Unverified] |
| **Slice formats (for example SLC, CLI)** | Pre-sliced contours per layer, possibly with parts or hatches | Machine-ready, compact for some processes | Geometry is already sliced; loses 3D model; limited material information |

OBJ material snippet:



```
mtllib parts.mtl
o PartA
usemtl red_plastic
v 0 0 0
v 10 0 0
v 0 10 0
f 1 2 3
```

and the corresponding `parts.mtl`:



```
newmtl red_plastic
Kd 0.9 0.1 0.1
```

Here `Kd` is the diffuse color, which describes appearance only; mapping it to a physical printer material is a convention agreed between the user and the slicer.

#### Problems Common to Legacy Workflows

- **Registration:** one file per material relies on an identical coordinate frame. Re-centering or re-orienting any one file shifts it relative to the others.
- **Interface ambiguity:** shared or overlapping surfaces between materials are not defined; slicers must decide which material wins in overlaps, and gaps leave voids.
- **Appearance versus physics:** color is a display property, not a material specification, so "red" does not identify a printable material unless a table maps it.
- **Missing metadata:** no standard place for units, layer height, or material profile names.
- **Fragility:** companion files (MTL, textures) can be lost or renamed.

### AMF Compared with Legacy Formats and 3MF

| Feature | STL | OBJ + MTL | AMF | 3MF |
| --- | --- | --- | --- | --- |
| Units | No | No | Yes | Yes |
| Indexed vertices | No | Yes | Yes | Yes |
| Color | No (hacks) | Via MTL | Yes | Yes |
| Multiple materials | No | Appearance only | Yes (volumes, materials) | Yes (base materials and extensions) |
| Material mixing / gradients | No | No | Yes (composites, formulas) | Through extensions and implementation-specific features |
| Curved patches | No | No | Yes (optional) | No in core (beam-lattice and other extensions exist) |
| Multiple objects and placement | Limited | Yes | Yes (constellations) | Yes (build items) |
| Metadata | No | Limited | Yes | Yes |
| Single self-contained file | Yes | No (companion files) | Yes (XML or ZIP) | Yes (ZIP package) |
| Practical industry adoption | Very high | High in graphics | Low | High and growing |

AMF's lower adoption relative to 3MF is commonly attributed to slow tool support, feature complexity, and the later emergence of 3MF with broad industry backing [Inference]. Exact support depends on the specific software and version.

### Conversion and Migration Guidance

- **AMF to 3MF:** convert when moving to current slicers; verify that materials, colors, units, and object placement survive. Features such as curved edges, formulas, and textures may not have equivalents and may be dropped or flattened.
- **Multi-STL to AMF/3MF:** place all parts in a shared coordinate frame, assign each to a material, and check interface overlap before writing; the container then preserves the registration.
- **OBJ/VRML color to material:** define an explicit mapping from color (or MTL name) to physical material before printing; do not assume.
- **Round-trip testing:** after conversion, re-import and compare volume, bounding box, material counts, and units against the source.

### Validation Checklist

- Units declared (AMF) or confirmed (legacy formats).
- Every volume is closed, outward-oriented, and has positive signed volume.
- Material IDs referenced by volumes exist; no orphan references.
- Interfaces between materials are either shared faces (consistent) or deliberately overlapped, with the slicer's priority rule known.
- All files for a multi-file set share one origin.
- Colors map to defined physical materials.
- The target slicer or printer software actually supports the features used (test with a small sample part).

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Assuming AMF features are widely supported | Features silently ignored (curves, formulas, textures) | Test on the target software with a simple sample |
| Misdetecting compressed AMF | Parser fails | Check the ZIP signature before XML parsing |
| Missing or wrong `unit` | Part printed at wrong size | Always set the unit explicitly; verify bounding box |
| Overlapping volumes of different materials | Ambiguous material at overlap | Make volumes share faces or define priority |
| Gaps between volumes | Voids at material interfaces | Use shared interface geometry |
| Treating color as material | Wrong material printed | Maintain an explicit color-to-material table |
| Re-saving individual files in a multi-STL set | Parts shift relative to each other | Keep a shared origin; avoid recentering individual files |
| Losing MTL or texture files | Colors lost | Package all files together, or use a container format |
| Using non-standard color-in-STL conventions across tools | Incorrect or no color | Prefer a format with defined color support |

**Conclusion**

AMF extended STL with units, indexed geometry, materials, color, composites, and arrangements, and defined an XML structure intended for multi-material AM, but its advanced features have seen limited real-world support and 3MF has become the more broadly adopted AM package format. Legacy multi-material workflows (separate STL files, OBJ/MTL, VRML, PLY, vendor formats) work by convention rather than by a shared standard, so they require explicit registration, material mapping, and testing. For new work, choose a format the full toolchain supports, and always verify units, interfaces, and material assignments after any conversion. Software behavior and standard editions vary by version and vendor.

**Related Topics**

- 3MF structure, materials extension, and build packages
- STL structure and limitations
- Color management and full-color printing (binder jetting, material jetting)
- Functionally graded materials and voxel-based material representation
- Material jetting digital materials and interface behavior
- Mesh interfaces and Boolean operations for multi-material parts
- Vendor job formats and printer-specific data preparation
- Slice formats and machine-ready data (SLC, CLI)