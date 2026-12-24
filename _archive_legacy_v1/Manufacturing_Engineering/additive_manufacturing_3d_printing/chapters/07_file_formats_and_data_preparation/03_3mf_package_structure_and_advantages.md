## 3MF Package Structure and Advantages


### Overview

The 3D Manufacturing Format (3MF) is an open file format for additive manufacturing, developed by the 3MF Consortium. A 3MF file is not a single flat file but a **package**: a ZIP archive laid out according to the Open Packaging Conventions (OPC, ISO/IEC 29500-2), the same container model used by Office Open XML documents. The package carries the 3D model as XML, along with its materials, build layout, metadata, thumbnails and optional extension data.

3MF was designed to address the limits of the older STL (stereolithography) format, which stores an unindexed triangle list with no units, color, material or metadata.

**Key Points**

- A 3MF file is a ZIP archive of named *parts* (XML and binary files) connected by *relationships* and described by a *content types* manifest.
- The mandatory model part defines `metadata`, `resources` (objects, meshes, components, materials) and a `build` section that places objects on the build plate.
- Extensions (materials, production, slice, beam lattice and others) are added through XML namespaces and can be declared as required or optional.
- Compared with STL, 3MF carries units, color, multiple materials, instancing, metadata and an unambiguous mesh topology in one self-describing file.
- Specification versions and extension support differ between tools. Verify against the version published by the 3MF Consortium and against the target software's documentation.

### Package Container: Open Packaging Conventions

OPC defines three building blocks.

| Concept | Description |
| --- | --- |
| **Part** | A named stream of bytes inside the ZIP, such as an XML document or an image. Part names begin with `/`, for example `/3D/3dmodel.model`. |
| **Content type** | A MIME-style label for each part, declared in `[Content_Types].xml`. |
| **Relationship** | A typed, directed link from the package or from a part to a target part, stored in a `.rels` file. |

OPC rules that matter for 3MF:

- Part names are compared case-insensitively. Two names that differ only by case are a conflict.
- A part name must not be formed by appending a path segment to another part's name. For example, `/3D/a` cannot exist alongside `/3D/a/b`.
- ZIP entries use forward slashes and Deflate (or stored) compression. Encryption at the ZIP level is not allowed. Confidentiality is provided by the 3MF Secure Content extension.
- Every part must have a content type, and every relationship target must exist (unless it is marked external).

### Package Layout

| Part | Required | Purpose |
| --- | --- | --- |
| `[Content_Types].xml` | Yes | Maps file extensions (`Default`) and specific part names (`Override`) to content types. |
| `_rels/.rels` | Yes | Package-level relationships. Points to the start part (the model) and optionally a thumbnail and a print ticket. |
| `3D/3dmodel.model` | Yes | The 3D model XML. The name and folder are a convention. The `.rels` relationship identifies the real start part. |
| `3D/_rels/3dmodel.model.rels` | No | Relationships from the model part to resources such as textures. |
| `3D/Textures/*.png` / `*.jpg` | No | Image data referenced by texture resources in the Materials extension. |
| `Metadata/thumbnail.png` | No | Preview image for file browsers and slicers. |
| Additional `.model` parts | No | Extra model parts, for example one object per file under the Production extension. |
| Vendor parts | No | Application-specific files, such as slicer settings (see *Vendor-Specific Parts*). |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 390" width="700" height="390" role="img">
<title>3MF package layout (svg_diagram)</title>
<rect width="700" height="390" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">3MF Package Layout (svg_diagram)</text>
<rect x="20" y="40" width="660" height="305" rx="8" fill="#f8f9fa" stroke="#555555" stroke-width="1.5" />
<text x="34" y="60" font-family="sans-serif" font-size="12" fill="#333333">ZIP archive: model.3mf</text>
<rect x="40" y="72" width="250" height="34" rx="4" fill="#d6eaf8" stroke="#2874a6" />
<text x="52" y="94" font-family="monospace" font-size="12">[Content_Types].xml</text>
<text x="330" y="94" font-family="sans-serif" font-size="12" fill="#333333">Maps extensions and part names to content types</text>
<rect x="40" y="114" width="250" height="34" rx="4" fill="#d6eaf8" stroke="#2874a6" />
<text x="52" y="136" font-family="monospace" font-size="12">_rels/.rels</text>
<text x="330" y="136" font-family="sans-serif" font-size="12" fill="#333333">Package relationships: start part, thumbnail</text>
<rect x="40" y="156" width="250" height="34" rx="4" fill="#d6eaf8" stroke="#2874a6" />
<text x="52" y="178" font-family="monospace" font-size="12">3D/3dmodel.model</text>
<text x="330" y="178" font-family="sans-serif" font-size="12" fill="#333333">XML: metadata, resources, build, extensions</text>
<rect x="40" y="198" width="250" height="34" rx="4" fill="#eaecee" stroke="#7b7d7d" />
<text x="52" y="220" font-family="monospace" font-size="12">3D/_rels/3dmodel.model.rels</text>
<text x="330" y="220" font-family="sans-serif" font-size="12" fill="#333333">Part relationships: textures, other resources</text>
<rect x="40" y="240" width="250" height="34" rx="4" fill="#eaecee" stroke="#7b7d7d" />
<text x="52" y="262" font-family="monospace" font-size="12">3D/Textures/texture1.png</text>
<text x="330" y="262" font-family="sans-serif" font-size="12" fill="#333333">Image data referenced by texture resources</text>
<rect x="40" y="282" width="250" height="34" rx="4" fill="#eaecee" stroke="#7b7d7d" />
<text x="52" y="304" font-family="monospace" font-size="12">Metadata/thumbnail.png</text>
<text x="330" y="304" font-family="sans-serif" font-size="12" fill="#333333">Preview image for file browsers</text>
<rect x="40" y="360" width="16" height="14" fill="#d6eaf8" stroke="#2874a6" />
<text x="62" y="372" font-family="sans-serif" font-size="12" fill="#333333">Required part</text>
<rect x="180" y="360" width="16" height="14" fill="#eaecee" stroke="#7b7d7d" />
<text x="202" y="372" font-family="sans-serif" font-size="12" fill="#333333">Optional part</text>
</svg>

### Content Types Manifest

`[Content_Types].xml` declares how each part should be interpreted. `Default` entries apply by file extension, and `Override` entries apply to one specific part name.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>
  <Default Extension="png" ContentType="image/png"/>
</Types>
```

Common causes of unreadable packages are a missing `Default` for `rels` or `model`, a missing entry for an image extension, and a content type that does not match the part's actual data.

### Relationships

Relationships are stored in `.rels` files. The package-level file is `_rels/.rels`. A part-level file lives in a `_rels` folder next to the part and is named `<partname>.rels`.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rel0" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel" Target="/3D/3dmodel.model"/>
  <Relationship Id="rel1" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/thumbnail" Target="/Metadata/thumbnail.png"/>
</Relationships>
```

| Relationship type (suffix) | Source | Meaning |
| --- | --- | --- |
| `.../2013/01/3dmodel` | Package | Identifies the start part, the model to load. |
| `.../relationships/metadata/thumbnail` | Package | Preview image. |
| `.../2013/01/3dtexture` | Model part | Texture image used by the Materials extension. |
| `.../2013/01/printticket` | Package or model part | Optional print ticket (Print Schema XML). Rarely used in practice. |

`Id` values must be unique within one `.rels` file.

### The Model Part

The model part is an XML document with the core namespace `http://schemas.microsoft.com/3dmanufacturing/core/2015/02`.

```mermaid
flowchart TD
    M["model element: unit, xml:lang, requiredextensions"]
    M --> MD["metadata elements"]
    M --> R["resources"]
    M --> B["build"]
    R --> BM["basematerials and extension property groups"]
    R --> O["object: id, type, pid, pindex"]
    O --> ME["mesh: vertices and triangles"]
    O --> C["components: objectid and transform"]
    B --> I["item: objectid and transform"]
    I -.->|references| O
```

#### The model element

| Attribute | Meaning |
| --- | --- |
| `unit` | One of `micron`, `millimeter`, `centimeter`, `inch`, `foot`, `meter`. The default is `millimeter`. All coordinates in the part use this unit. |
| `xml:lang` | Language of metadata text. |
| `requiredextensions` | Space-separated list of namespace prefixes the consumer must understand to load the file correctly. |

#### Metadata

Metadata entries are name/value pairs. The core specification reserves names such as `Title`, `Designer`, `Description`, `Copyright`, `LicenseTerms`, `Rating`, `CreationDate`, `ModificationDate` and `Application`. Custom names must be qualified with a declared XML namespace prefix, for example `acme:BatchId`.

```xml
<metadata name="Title">Calibration Cube</metadata>
<metadata name="Designer">Example Lab</metadata>
```

#### Resources

The `resources` element holds everything that can be referenced by an integer `id`. Resource IDs share one ID space across all resource types in the part, so a `basematerials` group and an `object` cannot use the same `id`.

- **`object`** has a `type` (`model`, `solidsupport`, `support`, `surface` or `other`), an optional `name` and `partnumber`, and optional default material attributes `pid` and `pindex`. An object contains either a `mesh` or a `components` element, not both. Objects of type `model` and `solidsupport` are expected to be closed manifolds, while other types have relaxed requirements.
- **`mesh`** contains `vertices` (indexed `x`, `y`, `z` coordinates) and `triangles` (three vertex indices each, plus optional property attributes).
- **`components`** builds an assembly by referencing other objects, each with an optional `transform`. Reference cycles are not allowed.

#### Mesh rules

- Vertices are stored once and referenced by zero-based index.
- A triangle's vertices must be ordered counterclockwise when viewed from outside the solid, so the right-hand-rule normal points outward.
- For a closed manifold, every edge is shared by exactly two triangles, and those two triangles traverse it in opposite directions.
- Triangles must not self-intersect or overlap other triangles, and the mesh must enclose a positive volume.

For a closed surface of genus $g$ (number of "handles"), vertices $V$, edges $E$ and faces $F$ satisfy:

$$V-E+F=2-2g$$

Because each triangle has three edges and each edge belongs to two triangles, $E=\tfrac{3}{2}F$. A genus-0 mesh therefore has approximately $V\approx F/2+2$ vertices, which is why indexed storage is much more compact than listing three vertices per triangle.

The enclosed volume can be computed from the oriented triangles. A positive result confirms outward orientation:

$$V_{solid}=\frac{1}{6}\sum_{i=1}^{F}\mathbf{p}_{i,1}\cdot\left(\mathbf{p}_{i,2}\times\mathbf{p}_{i,3}\right)$$

#### Build

The `build` element lists `item` entries, each referencing an object by `objectid`. An item may carry a `transform` and a `partnumber`. Only objects referenced from the build are produced. Objects that exist only as components or as resources are not printed on their own.

#### Transform matrices

A transform is 12 numbers in row-major order, `m00 m01 m02 m10 m11 m12 m20 m21 m22 m30 m31 m32`. 3MF uses the **row-vector** convention, so the translation occupies the last three values:

$$\begin{bmatrix}x' & y' & z' & 1\end{bmatrix}=\begin{bmatrix}x & y & z & 1\end{bmatrix}\begin{bmatrix}m_{00}&m_{01}&m_{02}&0\\m_{10}&m_{11}&m_{12}&0\\m_{20}&m_{21}&m_{22}&0\\m_{30}&m_{31}&m_{32}&1\end{bmatrix}$$

**Example**

| Operation | `transform` value |
| --- | --- |
| Identity | `1 0 0 0 1 0 0 0 1 0 0 0` |
| Translate by (50, 20, 0) | `1 0 0 0 1 0 0 0 1 50 20 0` |
| Rotate 90° counterclockwise about Z, then translate by (10, 0, 0) | `0 1 0 -1 0 0 0 0 1 10 0 0` |
| Uniform scale by 2 | `2 0 0 0 2 0 0 0 2 0 0 0` |

For a component inside an assembly that is placed by a build item, the component's transform is applied first and the item's transform second. A transform with a negative determinant mirrors the object and flips the triangle winding relative to the outside, which consumers must handle explicitly [behavior may vary by implementation].

### Complete Minimal Example

**Example**

The package below contains one 10 mm cube, a two-instance assembly built from it, and a base material.

`[Content_Types].xml` and `_rels/.rels` are as shown in the preceding sections. The model part:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<model unit="millimeter" xml:lang="en-US"
       xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02">
  <metadata name="Title">Calibration Cube</metadata>
  <resources>
    <basematerials id="1">
      <base name="PLA Red" displaycolor="#C0392B"/>
    </basematerials>
    <object id="2" type="model" pid="1" pindex="0" name="Cube">
      <mesh>
        <vertices>
          <vertex x="0"  y="0"  z="0"/>
          <vertex x="10" y="0"  z="0"/>
          <vertex x="10" y="10" z="0"/>
          <vertex x="0"  y="10" z="0"/>
          <vertex x="0"  y="0"  z="10"/>
          <vertex x="10" y="0"  z="10"/>
          <vertex x="10" y="10" z="10"/>
          <vertex x="0"  y="10" z="10"/>
        </vertices>
        <triangles>
          <triangle v1="3" v2="2" v3="1"/>
          <triangle v1="3" v2="1" v3="0"/>
          <triangle v1="4" v2="5" v3="6"/>
          <triangle v1="4" v2="6" v3="7"/>
          <triangle v1="0" v2="1" v3="5"/>
          <triangle v1="0" v2="5" v3="4"/>
          <triangle v1="1" v2="2" v3="6"/>
          <triangle v1="1" v2="6" v3="5"/>
          <triangle v1="2" v2="3" v3="7"/>
          <triangle v1="2" v2="7" v3="6"/>
          <triangle v1="3" v2="0" v3="4"/>
          <triangle v1="3" v2="4" v3="7"/>
        </triangles>
      </mesh>
    </object>
    <object id="3" type="model" name="Cube Pair">
      <components>
        <component objectid="2"/>
        <component objectid="2" transform="1 0 0 0 1 0 0 0 1 20 0 0"/>
      </components>
    </object>
  </resources>
  <build>
    <item objectid="3" transform="1 0 0 0 1 0 0 0 1 100 100 0"/>
  </build>
</model>
```

Reading this file:

- Object `2` is the mesh. It has 8 vertices and 12 triangles, so $V-E+F=8-18+12=2$.
- Object `3` instantiates object `2` twice, so the mesh data is stored once.
- The build item places the pair at (100, 100, 0), giving cubes at X = 100–110 and X = 120–130.

### Materials, Colors and Textures

The core specification provides `basematerials`, a list of named materials with a `displaycolor` (`#RRGGBB` or `#RRGGBBAA`). Objects select a material with `pid` (the resource ID of the group) and `pindex` (the entry inside it). A triangle can override this with its own `pid`, `p1`, `p2` and `p3`, one index per vertex.

The **Materials and Properties extension** (namespace `http://schemas.microsoft.com/3dmanufacturing/material/2015/02`) adds richer property resources:

| Resource | Purpose |
| --- | --- |
| `colorgroup` | A list of RGBA colors, assignable per triangle vertex for gradients. |
| `texture2d` / `texture2dgroup` | Image textures with UV coordinates, backed by image parts in the package. |
| `compositematerials` | Mixtures of base materials by volume ratio. |
| `multiproperties` | Combines several property layers on one surface. |

```xml
<model unit="millimeter" xml:lang="en-US"
       xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02"
       xmlns:m="http://schemas.microsoft.com/3dmanufacturing/material/2015/02"
       requiredextensions="m">
  <resources>
    <m:colorgroup id="4">
      <m:color color="#FF0000FF"/>
      <m:color color="#0000FFFF"/>
    </m:colorgroup>
    <!-- mesh object with triangles using pid="4" p1="0" p2="1" p3="1" -->
  </resources>
</model>
```

How a given slicer or printer interprets color and material data (for example mapping a color to an extruder or filament) is vendor-specific.

### Extension Architecture

Extensions add elements and attributes under their own XML namespaces. A file declares the namespace on the `model` element with a prefix. If the prefix appears in `requiredextensions`, a consumer that does not support that extension must reject the file rather than silently drop data. Extensions not listed as required can be ignored without changing the file's meaning.

| Extension | Namespace (as published) | Adds |
| --- | --- | --- |
| Materials and Properties | `.../material/2015/02` | Color groups, textures, composite materials, multi-properties. |
| Production | `.../production/2015/06` | `p:UUID` identifiers on builds and items, and `p:path` references that let components point to objects in other model parts. |
| Slice | `.../slice/2015/07` | Pre-sliced geometry as stacks of 2D polygon layers in place of, or alongside, a mesh. |
| Beam Lattice | `.../beamlattice/2017/02` | Lattice structures defined by beams (vertex pair plus radii and end caps) rather than millions of triangles. |
| Other published extensions | varies | Boolean operations, displacement, triangle sets, secure content (encryption and signing), volumetric and implicit modeling. Maturity and version differ [verify current status with the 3MF Consortium]. |

Namespaces are written here with the common prefix `http://schemas.microsoft.com/3dmanufacturing` abbreviated as `...`.

**Production extension sketch**

```xml
<model unit="millimeter" xml:lang="en-US"
       xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02"
       xmlns:p="http://schemas.microsoft.com/3dmanufacturing/production/2015/06"
       requiredextensions="p">
  <resources>
    <object id="1" type="model">
      <components>
        <component objectid="1" p:path="/3D/Objects/part_a.model"
                   p:UUID="11111111-2222-3333-4444-555555555555"/>
      </components>
    </object>
  </resources>
  <build p:UUID="aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee">
    <item objectid="1" p:UUID="bbbbbbbb-cccc-dddd-eeee-ffffffffffff"/>
  </build>
</model>
```

Splitting objects into separate model parts keeps each XML document smaller and lets tools update one object without rewriting the whole file. UUIDs allow stable identification of items across edits and exports.

**Beam lattice sketch**

```xml
<mesh>
  <vertices>...</vertices>
  <triangles>...</triangles>
  <b:beamlattice minlength="0.1" radius="0.5">
    <b:beams>
      <b:beam v1="0" v2="1"/>
      <b:beam v1="1" v2="2" r1="0.3" r2="0.6"/>
    </b:beams>
  </b:beamlattice>
</mesh>
```

### Vendor-Specific Parts in Slicer Project Files

Many slicers write 3MF "project" files that add their own parts to the package. These are not part of the 3MF specification, and their names and schemas change between releases.

| Application family | Typical additional content [verify per version] |
| --- | --- |
| PrusaSlicer-based | `Metadata/Slic3r_PE.config` (print settings) and `Metadata/Slic3r_PE_model.config` (per-object settings, painted supports, modifiers). |
| Bambu Studio and OrcaSlicer-based | `Metadata/project_settings.config`, `Metadata/model_settings.config`, plate thumbnails, and sometimes sliced G-code per plate. |
| Cura | Profile and preference data under a `Cura/` folder. |

Consequences:

- A project 3MF may open as plain geometry in another tool, with the vendor's settings ignored.
- Opening such a file in a slicer from the same family restores printer, filament and per-object settings.
- Vendor parts should be treated as opaque unless the vendor documents them.

### Advantages

#### Comparison with other formats

| Capability | STL | OBJ | AMF | 3MF |
| --- | --- | --- | --- | --- |
| Mesh representation | Unindexed triangle list | Indexed polygons | Indexed triangles (curved patches optional) | Indexed triangles (lattices and slices via extensions) |
| Units | None | None | Yes | Yes |
| Color and material | None in the standard | Via companion MTL file | Yes | Yes (core plus Materials extension) |
| Multiple objects and build layout | By convention only | Groups | Yes | Yes, with transforms |
| Instancing | No | No | Yes | Yes (components) |
| Metadata and thumbnail | None | Limited | Yes | Yes |
| Extensibility | None | None | Limited | Namespaced extensions with required/optional flags |
| Container | None | None | Optional ZIP | Mandatory OPC ZIP |
| Governance | De facto | De facto | ISO/ASTM 52915 | 3MF Consortium specification |

STEP (a boundary-representation CAD exchange format) is a different category. It preserves exact CAD geometry, whereas 3MF is a manufacturing-ready mesh format. The two are complementary.

#### Technical advantages

1. **Units and scale are explicit.** STL files carry no unit, so a part may import 25.4 times too large or small. 3MF declares its unit.
2. **Shared vertices.** Indexed storage removes the duplication of STL, where every vertex is repeated for each triangle that uses it. Topology (which triangles share an edge) is explicit, so manifold checks are simple.
3. **Higher coordinate precision.** Binary STL stores 32-bit floats. For coordinates near 100 mm, float spacing is about $2^{-17}\approx7.6\times10^{-6}$ mm. 3MF coordinates are decimal text, so the producer controls precision.
4. **Color, materials and properties.** Multi-material and full-color information travels with the geometry.
5. **Assemblies and instancing.** Components reference one mesh many times with different transforms, which reduces file size and keeps relationships between parts.
6. **Build plate semantics.** Items, transforms and part numbers describe the prepared build rather than a single anonymous mesh.
7. **Metadata and thumbnails.** Authorship, licensing and preview images are stored in the file.
8. **Extensible and validated.** XML schemas allow automated validation, and the required/optional extension mechanism avoids silent data loss.
9. **Compact and standard container.** ZIP with Deflate compresses repetitive XML, and any ZIP tool can inspect the package.
10. **Open implementation support.** The consortium publishes open-source reference code (lib3mf), and major CAD and slicer tools read and write 3MF [support for extensions varies].

#### File size model

Binary STL size is:

$$S_{STL}=84+50F\ \text{bytes}$$

An uncompressed 3MF mesh, assuming about 50 bytes of text per vertex line and about 47 bytes per triangle line, with $V\approx F/2$, is roughly:

$$S_{3MF,raw}\approx 50V+47F\approx 72F\ \text{bytes}$$

| Triangles ($F$) | Binary STL | 3MF uncompressed XML (estimate) | 3MF after Deflate (estimate) |
| --- | --- | --- | --- |
| 100,000 | about 4.8 MiB | about 6.9 MiB | about 1.4–2.3 MiB |
| 1,000,000 | about 47.7 MiB | about 68.7 MiB | about 14–23 MiB |

The compressed column assumes Deflate reduces this kind of XML by about 3–5× [Inference: the ratio depends on number formatting and mesh regularity]. Actual sizes vary with coordinate precision, model structure and the exporting application.

### Limitations and Pitfalls

| Issue | Detail |
| --- | --- |
| Text parsing cost | Large meshes require parsing millions of XML elements, which is slower than reading a binary STL. Streaming parsers are commonly used [Inference]. |
| Extension fragmentation | A file that declares a required extension fails in tools that do not implement it. |
| Mesh-only geometry | 3MF stores tessellated geometry, not exact CAD surfaces. Curved surfaces are approximated by triangles. |
| Vendor project data | Slicer settings embedded in vendor parts are not portable. |
| Specification version differences | Newer attributes and extensions may be ignored or rejected by older readers. |
| Handedness and mirroring | Negative-determinant transforms flip winding and need correct handling. |
| Resource ID collisions | Duplicate IDs across object, material and texture resources break the file. |
| Non-manifold or inverted meshes | Self-intersections, open edges and inward normals cause slicing errors even in a structurally valid package. |
| OPC compliance | Wrong content types, backslashes in ZIP paths, case-conflicting part names or missing relationship targets cause loaders to fail. |

### Inspecting a Package Programmatically

The script below builds a minimal 3MF containing one cube, then reads it back and checks mesh topology.

```python
import zipfile
import xml.etree.ElementTree as ET
from collections import Counter

CORE = "http://schemas.microsoft.com/3dmanufacturing/core/2015/02"
NS = {"m": CORE}

CONTENT_TYPES = """<?xml version="1.0" encoding="UTF-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>
</Types>"""

RELS = """<?xml version="1.0" encoding="UTF-8"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rel0" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel" Target="/3D/3dmodel.model"/>
</Relationships>"""

VERTS = [(0, 0, 0), (10, 0, 0), (10, 10, 0), (0, 10, 0),
         (0, 0, 10), (10, 0, 10), (10, 10, 10), (0, 10, 10)]
TRIS = [(3, 2, 1), (3, 1, 0), (4, 5, 6), (4, 6, 7), (0, 1, 5), (0, 5, 4),
        (1, 2, 6), (1, 6, 5), (2, 3, 7), (2, 7, 6), (3, 0, 4), (3, 4, 7)]


def build_package(path):
    vx = "\n".join(f'          <vertex x="{x}" y="{y}" z="{z}"/>' for x, y, z in VERTS)
    tr = "\n".join(f'          <triangle v1="{a}" v2="{b}" v3="{c}"/>' for a, b, c in TRIS)
    model = f"""<?xml version="1.0" encoding="UTF-8"?>
<model unit="millimeter" xml:lang="en-US" xmlns="{CORE}">
  <resources>
    <object id="1" type="model">
      <mesh>
        <vertices>
{vx}
        </vertices>
        <triangles>
{tr}
        </triangles>
      </mesh>
    </object>
  </resources>
  <build>
    <item objectid="1"/>
  </build>
</model>"""
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("[Content_Types].xml", CONTENT_TYPES)
        z.writestr("_rels/.rels", RELS)
        z.writestr("3D/3dmodel.model", model)


def signed_volume(pts, tris):
    vol = 0.0
    for a, b, c in tris:
        (x1, y1, z1), (x2, y2, z2), (x3, y3, z3) = pts[a], pts[b], pts[c]
        vol += (x1 * (y2 * z3 - z2 * y3)
                + y1 * (z2 * x3 - x2 * z3)
                + z1 * (x2 * y3 - y2 * x3))
    return vol / 6.0


def inspect(path):
    with zipfile.ZipFile(path) as z:
        print("Parts:", z.namelist())
        root = ET.fromstring(z.read("3D/3dmodel.model"))
    print("Unit:", root.get("unit"))
    for obj in root.findall("m:resources/m:object", NS):
        pts = [tuple(float(v.get(k)) for k in "xyz")
               for v in obj.findall("m:mesh/m:vertices/m:vertex", NS)]
        tris = [tuple(int(t.get(k)) for k in ("v1", "v2", "v3"))
                for t in obj.findall("m:mesh/m:triangles/m:triangle", NS)]
        directed = Counter()
        for a, b, c in tris:
            directed.update([(a, b), (b, c), (c, a)])
        closed = (all(n == 1 for n in directed.values())
                  and all((b, a) in directed for a, b in directed))
        edges = len(directed) // 2
        print(f"Object {obj.get('id')}: vertices={len(pts)}, "
              f"triangles={len(tris)}, edges={edges}")
        print("Closed, consistently oriented:", closed)
        print("Euler characteristic V - E + F =", len(pts) - edges + len(tris))
        print(f"Signed volume: {signed_volume(pts, tris):.1f} mm^3")


build_package("cube.3mf")
inspect("cube.3mf")
```

**Output**



```
Parts: ['[Content_Types].xml', '_rels/.rels', '3D/3dmodel.model']
Unit: millimeter
Object 1: vertices=8, triangles=12, edges=18
Closed, consistently oriented: True
Euler characteristic V - E + F = 2
Signed volume: 1000.0 mm^3
```

The directed-edge test confirms that every edge appears once in each direction, which means the mesh is closed and consistently wound. The positive volume of 1000 mm³ ($10^3$) confirms that the winding is outward.

### Validation Checklist

1. The file opens as a ZIP, and `[Content_Types].xml` is present (conventionally the first entry).
2. Every part has a content type, either from a `Default` extension or an `Override`.
3. `_rels/.rels` contains a model relationship whose target exists.
4. The model XML validates against the core schema, and the namespace and `unit` are correct.
5. All resource IDs are unique and every `objectid`, `pid` and `p:path` target resolves.
6. Components contain no reference cycles.
7. Every extension namespace used is declared, and each extension needed to interpret the file is listed in `requiredextensions`.
8. Meshes are closed, consistently wound, free of self-intersections, and enclose positive volume.
9. Build items reference printable objects and fit inside the machine's build volume after transforms.
10. Vendor-specific parts are not required for the geometry to be understood by other tools.

### Best Practices

- Export in millimeters unless there is a reason not to, and always state the unit explicitly.
- Run a manifold and orientation check before export. Repair meshes rather than relying on the consumer to fix them.
- Use components for repeated parts to reduce size and preserve instance relationships.
- Declare only the extensions that are needed, and mark an extension as required only when ignoring it would change the printed result.
- Include a thumbnail for files that people browse.
- Use consistent, descriptive object names and part numbers so assemblies stay identifiable after import.
- Keep the printable model data portable. Treat vendor-specific settings as a convenience layer on top.
- Test the file in more than one consumer if it will be shared across toolchains.

**Conclusion**

A 3MF file is an OPC package whose required parts are a content-types manifest, a package relationships file and a model XML part. The model's `resources` and `build` sections describe geometry, materials, assemblies and placement, and namespaced extensions add features such as colors, textures, slices and lattices. Compared with STL, 3MF carries units, topology, materials, instancing and metadata, which removes ambiguity between design and slicing tools. Its practical limits are text parsing cost, uneven extension support across tools, and non-portable vendor data in slicer project files.

**Related Topics**

- Open Packaging Conventions (ISO/IEC 29500-2) in depth: part naming, relationship targets and digital signatures
- STL, OBJ and AMF format structure and comparison
- Mesh repair: manifold edges, normals, self-intersections and hole filling
- Materials and Properties extension: textures, composite materials and multi-properties
- Slice extension and pre-sliced production workflows
- Beam Lattice extension and lattice design for lightweighting
- Production extension: UUIDs, multi-part packages and traceability
- Secure Content extension: encryption and signing of 3MF content
- lib3mf and other parsing and writing libraries
- Slicer project files and printer-specific metadata