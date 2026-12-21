## Industrial Slice Formats and Vendor Specific Build Files


### Overview

Desktop FFF printers consume G-code, but most industrial additive manufacturing (AM) systems consume **layer-based data**: a stack of 2D slices, each described either as vector contours and hatch lines or as a raster image, together with process parameters. Industrial machines typically accept these in a **slice format** (an open or semi-open layer description) or a **vendor-specific build file** (a proprietary container holding geometry, parameters, supports, and job metadata).

Three refreshers help before going further:

- **Slice:** the intersection of a 3D model with a plane at a given height $z$, yielding closed 2D contours.
- **Hatching:** the pattern of closely spaced parallel scan lines that fill the interior of a contour. Hatch lines are what the laser or electron beam actually traces to consolidate material in powder bed processes.
- **Build file (job file):** the complete machine-ready package for one build, including all layers, parameters and part positions on the plate.

**Key Points**

- Industrial AM data pipelines usually separate **geometry preparation** (orientation, supports, nesting) from **scan strategy** and **parameter assignment**, and the build file is the output of all three.
- Open slice formats (CLI, SLC, and similar) carry geometry only. Process parameters usually travel separately or through vendor extensions.
- Vendor-specific formats are generally proprietary and versioned. Specifications are often available only under license or NDA, so the machine vendor's documentation is authoritative [version-dependent].
- Because these files directly control laser power, scan speed, recoater motion and gas flow, the data represents both intellectual property and a safety-relevant machine program.
- There is no single universally accepted industrial build file. Interoperability is improving through standards efforts such as ISO/ASTM 52915 (AMF) and 3MF extensions, but proprietary formats remain dominant for production machines.

### Where Slice Data Sits in the Pipeline

```mermaid
flowchart TD
    A[CAD or mesh model] --> B[Orientation and nesting]
    B --> C[Support generation]
    C --> D[Slicing into layers]
    D --> E[Scan strategy: contours, hatching, rotation]
    E --> F[Parameter assignment per region]
    F --> G[Build file or slice package]
    G --> H[Machine controller]
    H --> I[Laser or beam, recoater, gas flow, platform]
    I --> J[In-process monitoring data]
    J -.-> K[Build report and traceability record]
```

### Open and Semi-Open Slice Formats

#### Common Layer Interface (CLI)

The **Common Layer Interface** is one of the oldest and most widely recognized formats for layered vector data in laser-based systems. It originated in a European research effort in the 1990s and describes each layer as a set of polylines.

| Aspect | Description |
| --- | --- |
| Content | Layer heights, closed **polylines** (contours) with orientation indicating solid or void, and **hatches** (open polyline groups) |
| Encodings | ASCII and binary variants |
| Orientation convention | Polyline direction (clockwise or counterclockwise) distinguishes outer boundaries from inner holes |
| Limits | No native support for arcs or splines, no process parameters beyond simple identifiers, no material or support metadata |
| Typical use | Exchange between slicing software and laser machine control software |

A conceptual ASCII CLI fragment (illustrative; real files use machine- and version-specific headers):

```plaintext
$$HEADERSTART
$$ASCII
$$UNITS/00000000.010000
$$VERSION/200
$$LABEL/1,Part1
$$DIMENSION/0.0,0.0,0.0,100.0,100.0,50.0
$$LAYERS/000250
$$HEADEREND
$$GEOMETRYSTART
$$LAYER/0.0
$$POLYLINE/1,1,5,0,0,100,0,100,100,0,100,0,0
$$HATCHES/1,2,0,0,100,0,0,10,100,10
$$LAYER/0.05
...
$$GEOMETRYEND
```

Header keywords, units conventions and the exact comma-separated structure vary by implementation and version, so consult the target system's specification [version-dependent].

Extensions of CLI add features that the original does not carry, such as per-vector parameter or scan-order information. These extensions are typically vendor-defined and not interchangeable.

#### SLC (3D Systems Slice Contour)

**SLC** is a contour-only slice format introduced in the early stereolithography era. It stores closed 2D contours per layer with a minimum and maximum layer thickness description. It is a geometry-only exchange format and does not express scan strategy or machine parameters.

| Aspect | Description |
| --- | --- |
| Content | Layer contours as closed polylines |
| Strength | Simple and widely readable by legacy software |
| Weakness | Polylines only, no curve primitives, no parameters, no support or material semantics |

#### SLI and Other Vector Slice Variants

Several laser-system vendors use **SLI** or comparable names for their own slice and scan vector files. These share the idea of per-layer vector sets but differ in syntax, and the name alone does not guarantee compatibility between vendors [Unverified for any specific vendor pairing].

#### Raster and Image-Based Slice Packages

For processes in which each layer is exposed as a whole image (DLP, LCD-masked photopolymerization, some binder and material jetting systems), the slice data is a **raster image stack**.

| Aspect | Description |
| --- | --- |
| Content | One bitmap or grayscale image per layer, often PNG or a vendor-specific compressed bitmap |
| Parameters | Exposure time, lift distance, lift speed, layer thickness stored in a settings file or embedded header |
| Packaging | Frequently a ZIP-like archive with an extension chosen by the vendor |
| Grayscale use | Pixel intensity can encode partial exposure, anti-aliasing at edges or per-pixel dose |
| Constraints | Image resolution and pixel pitch set the in-plane resolution; the model must be mapped to the pixel grid with correct physical scale |

The pixel pitch $p$ relates build area to image resolution:

$$p = \frac{W}{N_x}$$

where $W$ is the physical build width and $N_x$ is the pixel count along that axis.

**Example**

A display with 7680 pixels across a 218.88 mm wide exposure area:

$$p = \frac{218.88}{7680} \approx 0.0285\ \text{mm} = 28.5\ \mu\text{m}$$

**Output**

Each pixel represents about 28.5 µm in-plane. Features smaller than a few pixels will not be reproduced accurately, so the effective printable feature size is larger than the pixel pitch and depends on resin, optics and exposure settings.

#### 3MF and Production Extensions

**3MF** is an open, ZIP-and-XML package format originally designed to carry meshes with units, color, materials and metadata. Its extension mechanism supports additional data, including a **Slice Extension** (pre-sliced layer polygons inside the package) and a **Beam Lattice Extension** (struts and nodes for lattices). Support for each extension varies between software and machines, so confirm compatibility before relying on it [version-dependent].

#### AMF (ISO/ASTM 52915)

**AMF** is an XML-based standard for additive manufacturing that supports curved triangles, per-object materials, colors and lattices. It was standardized through ISO/ASTM but has seen less industrial adoption than 3MF. It remains a valid exchange path between systems that support it.

#### Comparison of Open and Semi-Open Formats

| Format | Data Type | Parameters | Curves | Typical Process |
| --- | --- | --- | --- | --- |
| CLI | Vector polylines and hatches | Minimal (extensions add more) | No | Laser PBF, SLA |
| SLC | Vector contours | None | No | Legacy SLA, rapid prototyping |
| Raster stacks | Images | Via settings file | Not applicable | DLP, LCD, jetting |
| 3MF (with Slice Extension) | Polygons in XML package | Metadata, extensible | Limited | Multi-process |
| AMF | Triangle mesh in XML | Materials, colors | Curved triangles | General AM |

### Vendor-Specific Build Files

#### What They Contain

A vendor-specific build file typically bundles far more than geometry:

| Content Category | Typical Items |
| --- | --- |
| Geometry | Per-layer contours, hatches, support structures, lattice data, part positions on the plate |
| Scan strategy | Hatch spacing, scan rotation between layers, island or stripe subdivision, contour offset, scan order |
| Process parameters | Laser power, scan speed, spot size or focus offset, beam compensation, exposure time (vat processes) |
| Machine settings | Layer thickness, recoater speed and mode, gas flow, preheat temperature, platform movement |
| Material definition | Material and parameter set identifiers, powder lot references |
| Job metadata | Part names, build ID, operator, software version, checksums |
| Optional data | Monitoring regions of interest, quality gates, per-part parameter overrides |

#### Typical Structure

Most vendor formats follow one of three structural patterns:

```mermaid
flowchart LR
    subgraph P1[Pattern 1: Binary container]
        A1[Header] --> A2[Layer index table] --> A3[Layer blocks]
    end
    subgraph P2[Pattern 2: ZIP package]
        B1[manifest.xml or json] --> B2[Layer files]
        B1 --> B3[Parameter files]
        B1 --> B4[Thumbnails and metadata]
    end
    subgraph P3[Pattern 3: Directory plus project file]
        C1[Project file] --> C2[Referenced slice files]
        C1 --> C3[Parameter library]
    end
```

- **Binary container:** compact and fast to parse, but versioning requires careful header handling.
- **ZIP package:** easy to inspect and extend; modern formats (including 3MF-based) favor this pattern.
- **Directory plus project file:** common in desktop build preparation software where the machine consumes an exported package.

#### Example Vendor Ecosystems

The names below are widely used build preparation tools or formats. Their internal specifications are mostly proprietary, and behavior varies by version and machine model [version-dependent].

| Ecosystem | Typical Role |
| --- | --- |
| **Materialise Magics / Build Processor** | Build preparation and a machine-independent processing layer that can output machine-specific files for several PBF systems |
| **EOS (EOSPRINT)** | Build preparation for EOS laser PBF systems, with its own job and exposure parameter data |
| **SLM Solutions / Nikon SLM (build processor tools)** | Build preparation for their PBF platforms |
| **Renishaw (QuantAM)** | Build preparation for Renishaw PBF machines |
| **Trumpf and other PBF vendors** | Vendor-specific preparation software and files |
| **Arcam (EBM) tools** | Build files for electron beam melting systems |
| **Stratasys, 3D Systems, HP, and other polymer vendors** | Vendor build files, often with tight coupling to resin or powder libraries and cloud services |
| **Autodesk Netfabb** | Build preparation and slicing with export to several machine formats |
| **Siemens NX AM, Dassault, and other CAD/CAM suites** | Integrated AM modules that can output slice or build data |

Support, licensing and output formats of these tools change frequently, and users should verify current capabilities with the vendors [version-dependent].

### Scan Strategy Data in Detail

For laser and electron beam powder bed fusion, the build file's most distinctive content is the scan strategy.

#### Contour and Hatch Paths

- **Contour (border) scans** trace the outline of each layer, often with separate parameters from the interior to control surface finish.
- **Hatch scans** fill the interior. The distance between adjacent hatch lines is the **hatch spacing** $h_s$.
- **Up-skin and down-skin regions** are areas whose upper or lower neighbors are absent. They typically receive different parameters from the bulk to control surface quality and overhang behavior.

#### Layer-to-Layer Rotation

Scan direction is commonly rotated between layers to reduce anisotropy and directional residual stress. A fixed increment $\Delta\phi$ gives the hatch angle at layer $n$:

$$\phi_n = \phi_0 + n\,\Delta\phi \pmod{180^\circ}$$

**Example**

With $\phi_0 = 0^\circ$ and $\Delta\phi = 67^\circ$:

$$\phi_1 = 67^\circ,\quad \phi_2 = 134^\circ,\quad \phi_3 = 201^\circ \bmod 180^\circ = 21^\circ$$

**Output**

The angle pattern repeats only after many layers, which spreads the scan directions evenly. The increment of 67° is a widely cited example, and optimal values depend on machine, material and geometry [Unverified for any specific application].

#### Energy Density

A frequently used summary metric for laser PBF is the **volumetric energy density** $E_v$, combining laser power $P$, scan speed $v$, hatch spacing $h_s$ and layer thickness $t$:

$$E_v = \frac{P}{v\,h_s\,t}$$

**Example**

For $P = 200$ W, $v = 1000$ mm/s, $h_s = 0.10$ mm and $t = 0.04$ mm:

$$E_v = \frac{200}{1000 \times 0.10 \times 0.04} = \frac{200}{4} = 50\ \text{J/mm}^3$$

**Output**

The value is 50 J/mm³. $E_v$ is a convenient comparison number but does not capture melt pool dynamics, spot size or scan strategy effects, so it is not a reliable standalone predictor of part quality.

#### Island and Stripe Strategies

Large areas are often subdivided into **islands** (checkerboard squares) or **stripes** with adjustable overlap. Subdivision limits scan vector length, which reduces accumulated heat and residual stress. The build file stores either the final vectors or the strategy settings that the machine software expands at run time, depending on the vendor.

### Parameter Sets and Material Libraries

Industrial vendors usually distribute **validated parameter sets** (also called process parameters or exposure parameter files) for specific materials, powders, layer thicknesses and machine models.

| Concept | Description |
| --- | --- |
| Parameter set | A named combination of power, speed, spacing, offsets and strategies for a material and layer thickness |
| Parameter region assignment | Different sets for bulk, up-skin, down-skin, contour and support regions |
| Locked vs. open parameters | Some vendors lock validated sets; others allow user-defined sets |
| Per-part overrides | Individual parts in one build can use different sets |
| Traceability | The build file records which parameter set and version was used |

Changing parameters outside a qualified window can void machine warranties or material qualification, so many regulated workflows treat the parameter set as a controlled document.

### Inspecting and Handling Build Files

#### General Approach

Because formats are proprietary, a safe and legal approach is to use vendor tools and documented export features. Where the format is a documented container (for example 3MF, a ZIP-based package, or an ASCII CLI file), generic tools can inspect it.

**Example**

A Python script that lists the contents of a ZIP-based package and reports whether it looks like a 3MF file with slice data. It reads only standard ZIP entries and does not attempt to interpret proprietary binary data.

```python
import sys
import zipfile

def inspect_package(path: str) -> None:
    if not zipfile.is_zipfile(path):
        print("Not a ZIP-based package; may be a binary or ASCII format.")
        return
    with zipfile.ZipFile(path) as z:
        names = z.namelist()
        print(f"Entries: {len(names)}")
        for info in z.infolist()[:20]:
            print(f"  {info.filename}  ({info.file_size} bytes)")
        if "[Content_Types].xml" in names:
            print("Contains [Content_Types].xml: consistent with an OPC/3MF-style package.")
        if any("slice" in n.lower() for n in names):
            print("Entries with 'slice' in the name found; possible slice data.")
        if any(n.lower().endswith((".png", ".bmp")) for n in names):
            print("Image entries found; possible raster layer stack.")

if __name__ == "__main__":
    inspect_package(sys.argv[1])
```

This is a triage aid only. Package contents and naming conventions vary, and the script does not validate that the file is loadable by any machine.

**Example**

A minimal reader that counts layers and polylines in an ASCII CLI-style file. It assumes the simplified `$$LAYER` and `$$POLYLINE` keywords shown earlier; real files may use binary encoding or variant keywords.

```python
import sys

def summarize_cli(path: str) -> None:
    layers = 0
    polylines = 0
    hatches = 0
    with open(path, "r", errors="replace") as f:
        for line in f:
            s = line.strip()
            if s.startswith("$$LAYER"):
                layers += 1
            elif s.startswith("$$POLYLINE"):
                polylines += 1
            elif s.startswith("$$HATCHES"):
                hatches += 1
    print(f"Layers: {layers}")
    print(f"Polyline records: {polylines}")
    print(f"Hatch records: {hatches}")

if __name__ == "__main__":
    summarize_cli(sys.argv[1])
```

Binary CLI files, files with unusual line endings and files with vendor extensions will not parse with this script.

#### Conversion Between Formats

Conversion between slice formats is lossy whenever the target format cannot express the source's content:

| Conversion | Typical Loss |
| --- | --- |
| Vendor build file to CLI | Parameters, scan strategy metadata, support and part semantics |
| CLI to raster | Vector precision is replaced by pixel resolution |
| 3MF slice data to machine-specific file | Depends on whether the vendor tool accepts the 3MF extension |
| Mesh (STL) to any slice format | Requires slicing and scan strategy generation, which are not neutral operations |

Reverse-engineering proprietary formats can violate license terms and, for production hardware, can introduce safety and qualification risk. Prefer vendor-supported export paths.

### Validation and Quality Considerations

| Check | Purpose | Method |
| --- | --- | --- |
| Layer count and thickness | Confirm the build height matches the intent | Compare layer count × thickness with the part height plus supports |
| Part positions | Detect collisions or out-of-plate placement | Preview in build preparation software against plate dimensions |
| Minimum feature size | Ensure thin walls and small holes are printable | Check against machine and material rules |
| Parameter set assignment | Prevent wrong material or untested parameters | Review the assigned set per part and region |
| Support coverage | Ensure overhangs are supported | Inspect down-skin regions in the preview |
| File integrity | Detect corruption or truncation | Compare checksums or use the vendor's file validation |
| Version compatibility | Avoid loading files from incompatible software versions | Match build preparation software version to machine software version |
| Simulation (optional) | Anticipate distortion and recoater collisions | Use thermomechanical simulation tools where available |

In-process monitoring (melt pool cameras, photodiodes, layer imaging) produces data that is typically tied to the build file by layer and coordinates, supporting later review of anomalies [version-dependent].

### Data Management and Traceability

Industrial builds, especially in aerospace and medical contexts, are usually governed by quality systems that require traceability from part to build to machine to material lot.

- **Archive the build file with its parameter set, software versions and machine ID.** A build file alone may not be reproducible if the parameter library has changed.
- **Treat build files as controlled data.** They can reveal geometry, parameters and process know-how, so apply access control and encryption in transit and at rest.
- **Record post-build data** such as powder lot, oxygen levels, operator and monitoring summaries alongside the file.
- **Digital thread:** link the build file to the CAD model, qualification records and inspection results so changes can be traced.

### Best Practices

- Use the **vendor's build preparation software** or an officially supported export to generate machine files.
- Keep the **native job project** (not only the exported machine file) so edits can be made without re-importing lossy data.
- Prefer **open, documented packages** (3MF with extensions) for exchange between systems when both ends support them.
- Verify **units, layer thickness, plate origin and part orientation** in the preview before sending a job.
- Lock down **parameter sets** for production, and version them like source code.
- Maintain a **compatibility matrix** of build software version, machine software version and file format version.
- Validate the first build of a new part, material or parameter set with test coupons before committing production.

### Conclusion

Industrial AM relies on layered data rather than continuous G-code toolpaths. Open slice formats such as CLI and SLC carry geometry for interchange, raster stacks serve image-based vat and jetting processes, and 3MF and AMF extend neutral exchange. Production work is dominated by vendor-specific build files that bundle geometry, scan strategy, parameters and metadata under proprietary, versioned specifications. Reliable use depends on matching software and machine versions, controlling parameter sets, validating previews and archiving the complete build record.

**Related Topics**

- Scan strategy design: island, stripe and contour-hatch sequencing
- Volumetric energy density, melt pool physics and process windows
- Build preparation: orientation, nesting and support generation
- 3MF Slice Extension and Beam Lattice Extension in practice
- In-process monitoring and layer-wise data correlation
- Residual stress and distortion simulation prior to printing
- Qualification and certification of AM parameter sets (ISO/ASTM 52900-series standards)
- Digital thread and traceability in regulated AM production
- Raster slice optimization for DLP and LCD resin printing
- Cybersecurity and intellectual property protection for build files