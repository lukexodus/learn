## Scale, Units and Orientation Errors

Scale, unit and orientation errors occur when the numeric geometry in a model file is interpreted under a different length unit, coordinate system or surface-direction convention than the one its author intended. Typical results are a part that is 25.4x too small, 1000x too large, lying on its side, mirrored, or sliced as inside-out. Formats such as STL carry only raw coordinates, so the interpretation is supplied by the receiving software and operator, which is where these errors originate.

### Core Concepts

- **Triangle mesh**: a surface represented as triangles, each defined by three vertices with $(x, y, z)$ coordinates. STL, OBJ, PLY, 3MF and AMF are all mesh containers.
- **Unit**: the physical length that one coordinate step represents (for example 1.0 = 1 mm). Slicers and printer firmware operate internally in millimeters.
- **Scale factor**: the multiplier $s$ applied to coordinates. Uniform scaling uses one $s$ for all axes. Non-uniform (anisotropic) scaling uses $(s_x, s_y, s_z)$.
- **Handedness**: whether the axis triplet $(X, Y, Z)$ obeys the right-hand rule (right-handed) or its mirror image (left-handed).
- **Up axis**: the axis designated as vertical. Additive manufacturing (AM) systems use +Z as the build direction (ISO/ASTM 52921). Many graphics and CAD tools default to +Y.
- **Winding order and facet normal**: the vertex order of a triangle (counter-clockwise when viewed from outside under the right-hand rule) defines its outward normal. Inconsistent winding produces "inside-out" regions.
- **Build orientation**: the rotation of the part relative to the build plate. It determines supports, anisotropy, surface quality, build time and distortion.

### Unit Metadata by File Format

| Format | Unit metadata | Default / behavior |
| --- | --- | --- |
| STL (ASCII/binary) | None | Unitless floats; slicers assume mm |
| OBJ | None | Unitless; the importer decides |
| PLY | None | Unitless |
| 3MF | `unit` attribute on `<model>`: `micron`, `millimeter`, `centimeter`, `inch`, `foot`, `meter` | Defaults to `millimeter`; per-item `transform` matrix |
| AMF | `unit` attribute on `<amf>`: `millimeter`, `inch`, `feet`, `meter`, `micrometer` | Defaults to `millimeter` |
| STEP / IGES | Length unit declared in header or global parameters | Unit is preserved in the B-rep, then lost at tessellation to STL |
| glTF | Meters by definition, Y-up, right-handed | Export to STL typically needs x1000 |
| FBX / USD | Scene-level unit and up-axis metadata (USD: `metersPerUnit`, `upAxis`) | Exporter-dependent; behavior varies by version |

Tessellation to STL discards unit metadata. This is the point where most silent unit loss occurs.

### Scale Errors

#### Signature Table

| Observed symptom | Likely cause |
| --- | --- |
| Part is about 1/25.4 (3.94%) of expected size | Inch geometry read as mm |
| Part is 25.4x larger than expected | mm geometry treated as inches by a tool |
| Part is 1000x too small | Meter-based export (glTF, Blender default unit) read as mm |
| Part is 1000x too large | mm geometry read as meters, or micron data read as mm |
| Part is 10x or 0.1x off | cm/mm confusion |
| One axis wrong, others correct | Non-uniform scale in an editor, or axis ratio lock off |
| Uniform 1-4% undersize after printing, file is correct | Process shrinkage or printer calibration, not a file error |
| Slicer prompts to rescale a tiny or huge model | Auto-scaling heuristic triggered; may mask the real error |

Slicer auto-scaling prompts differ by tool and version. Treat them as warnings, not as validation.

#### Common Conversion Factors

| Conversion | Factor |
| --- | --- |
| in → mm | 25.4 (exact) |
| mm → in | 0.0393701 |
| ft → mm | 304.8 (exact) |
| cm → mm | 10 |
| m → mm | 1000 |
| µm → mm | 0.001 |

#### Scale Factor Math

The correction factor from a measured (or file) dimension $L_{measured}$ to the intended dimension $L_{expected}$ is:

$$s = \frac{L_{expected}}{L_{measured}}$$

Compensating process shrinkage $\sigma$ (fractional linear shrinkage, for example 0.03 for 3%) requires pre-scaling:

$$s_{comp} = \frac{1}{1 - \sigma}$$

For $\sigma = 0.03$, $s_{comp} \approx 1.0309$. Shrinkage is often different in X, Y and Z (typical for sintered, cured and cooled materials), so use per-axis values $(s_x, s_y, s_z)$. Shrinkage values are material-, machine- and geometry-dependent and must be measured empirically.

**Intentional versus erroneous scaling**: shrinkage compensation is a deliberate, documented scale. A unit error is an unintended factor drawn from a discrete set (25.4, 1000, 10 and their reciprocals). A residual deviation of a few percent after unit correction points to process calibration, not units.

### Unit Errors

#### Where Unit Errors Enter

1. **Authoring**: the CAD document is in inches or meters but exports STL without conversion.
2. **Conversion**: a mesh tool applies its own scene unit (for example a 0.01 unit scale) on export.
3. **Import**: the slicer reads the file as mm when it was authored in another unit.
4. **Machine layer**: G-code unit mode or firmware steps-per-mm settings disagree with the model.

#### 3MF Unit and Transform Example

```xml
<?xml version="1.0" encoding="UTF-8"?>
<model unit="millimeter" xml:lang="en-US"
       xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02">
  <resources>
    <object id="1" type="model">
      <mesh>
        <vertices>
          <vertex x="0" y="0" z="0"/>
          <vertex x="20" y="0" z="0"/>
          <vertex x="0" y="20" z="0"/>
          <vertex x="0" y="0" z="20"/>
        </vertices>
        <triangles>
          <triangle v1="0" v2="2" v3="1"/>
          <triangle v1="0" v2="1" v3="3"/>
          <triangle v1="1" v2="2" v3="3"/>
          <triangle v1="2" v2="0" v3="3"/>
        </triangles>
      </mesh>
    </object>
  </resources>
  <build>
    <!-- 12 values: 3x3 rotation/scale (row-major) then translation (tx ty tz) in model units -->
    <item objectid="1" transform="1 0 0 0 1 0 0 0 1 110 110 0"/>
  </build>
</model>
```

If `unit="inch"` were declared on the same vertex data, a conformant consumer would interpret the 20-unit edge as 508 mm. Declared units therefore make the intent unambiguous, provided the consumer honors them.

#### G-code Unit Modes

```gcode
G21        ; interpret XYZ coordinates as millimeters
; G20      ; interpret XYZ coordinates as inches (rare; verify firmware support)
G90        ; absolute positioning
```

Slicers emit `G21` by default. A G-code file with a unit mode that disagrees with the firmware's configured units can produce 25.4x motion errors. Firmware support for `G20` varies.

### Orientation Errors

Three distinct problems share the name "orientation": coordinate-axis convention, surface (winding) direction and build orientation.

#### Axis Convention and Handedness

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270" role="img" aria-label="Axis conventions Y-up versus Z-up (svg_diagram)">
<title>Axis Conventions: Y-up vs Z-up (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Axis Conventions: Y-up vs Z-up (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)">
<line x1="120" y1="190" x2="120" y2="70" />
<line x1="120" y1="190" x2="230" y2="190" />
<line x1="120" y1="190" x2="70" y2="235" />
</g>
<text x="112" y="64" font-size="14" fill="currentColor">Y (up)</text>
<text x="236" y="195" font-size="14" fill="currentColor">X</text>
<text x="44" y="248" font-size="14" fill="currentColor">Z (toward viewer)</text>
<text x="120" y="262" text-anchor="middle" font-size="12" fill="currentColor">Y-up, right-handed</text>
<text x="320" y="150" text-anchor="middle" font-size="13" fill="currentColor">(x, y, z) → (x, −z, y)</text>
<text x="320" y="170" text-anchor="middle" font-size="12" fill="currentColor">= rotate +90° about X</text>
<g stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)">
<line x1="480" y1="190" x2="480" y2="70" />
<line x1="480" y1="190" x2="590" y2="190" />
<line x1="480" y1="190" x2="535" y2="145" />
</g>
<text x="472" y="64" font-size="14" fill="currentColor">Z (up, build direction)</text>
<text x="596" y="195" font-size="14" fill="currentColor">X</text>
<text x="541" y="142" font-size="14" fill="currentColor">Y (away)</text>
<text x="480" y="262" text-anchor="middle" font-size="12" fill="currentColor">Z-up, right-handed (AM convention)</text>
</svg>

Typical conventions (defaults vary by application, version and user settings):

| System | Up axis | Handedness |
| --- | --- | --- |
| Slicers, printer firmware, ISO/ASTM 52921 | +Z | Right |
| Blender, FreeCAD, Rhino, Onshape | +Z | Right |
| SolidWorks, Autodesk Inventor, Fusion (typical defaults) | +Y | Right |
| glTF, OpenGL, Maya | +Y | Right |
| Unity | +Y | Left |
| Unreal Engine | +Z | Left |

**Symptoms and fixes**

- A Y-up part imported into a Z-up slicer appears rotated 90° about X (lying on its back). Fix with the right-handed Y-up to Z-up transform: $(x, y, z) \rightarrow (x, -z, y)$, a rotation of $+90°$ about X with determinant $+1$.
- A left-handed Y-up part (Unity) converted to right-handed Z-up uses the axis swap $(x, y, z) \rightarrow (x, z, y)$. Its determinant is $-1$, so it is a reflection and **triangle vertex order must be reversed** after applying it.
- A mirrored result (text reads backwards, left and right parts swapped) indicates an unintended negative scale or handedness flip.

#### Winding Order and Facet Normals

For a closed mesh with triangle vertices $\mathbf{v}_0^{(i)}, \mathbf{v}_1^{(i)}, \mathbf{v}_2^{(i)}$, the signed enclosed volume is:

$$V = \frac{1}{6}\sum_{i} \mathbf{v}_0^{(i)} \cdot \left(\mathbf{v}_1^{(i)} \times \mathbf{v}_2^{(i)}\right)$$

A positive $V$ means outward-facing counter-clockwise winding. A negative $V$ means the mesh is inverted, typically after a reflection (negative-determinant transform) or a faulty export. Mixed winding in a single shell produces slicer artifacts such as missing walls, filled voids, or infill in the wrong regions. STL facet normals can also disagree with their vertex winding. Most slicers recompute normals from winding, but behavior varies by tool.

#### Build Orientation

Build orientation is a design decision, not strictly an error. It becomes an error when the file or operator leaves it at an unintended default (for example a tall thin part printed standing on its smallest face).

| Process | Orientation effects |
| --- | --- |
| FDM/FFF | Interlayer (Z) bonding is typically the weakest direction. Overhangs beyond roughly 45° from vertical usually require supports. Curved or inclined surfaces show stair-stepping. |
| Resin (SLA/DLP/MSLA) | Large flat faces parallel to the vat film increase peel forces. Tilting reduces cross-section per layer. Cupped (concave) regions can trap resin and need drain holes. |
| Powder bed polymer (SLS/MJF) | Orientation affects nesting density, build height (time), thermal behavior, and axis-dependent shrinkage. Anisotropy is usually less pronounced than FDM but present. |
| Metal powder bed fusion | Orientation drives residual stress, support volume, down-skin roughness, and recoater-collision risk for long features aligned with the recoating direction. |

Stair-step cusp height for an inclined surface with layer height $t$ and angle $\theta$ between the surface normal and the build direction is approximately:

$$c \approx t \cos\theta \quad (0° < \theta < 90°)$$

Vertical walls ($\theta = 90°$) have no cusp. Surfaces near horizontal have cusp height approaching $t$ with very wide steps, so they are visually the most stair-stepped. This is a geometric approximation that ignores extrusion profile and layer rounding.

ISO/ASTM 52921 designates specimen orientation with axis letters. The first letter is the axis parallel to the longest part dimension, the second to the next longest, and the third to the shortest. XYZ means the longest dimension lies along X and the shortest along Z. Use this convention when documenting mechanical-test builds.

#### Origin Offset and Floating-Point Precision

Parts positioned far from the origin (for example georeferenced or assembly-space coordinates) lose precision in 32-bit floats, which STL stores. The spacing between adjacent float32 values near magnitude $|x|$ is approximately:

$$\Delta x \approx 2^{\lfloor \log_2 |x| \rfloor - 23}$$

At $|x| \approx 10^5$ mm (in $[2^{16}, 2^{17})$), $\Delta x = 2^{-7} \approx 0.0078$ mm. This is enough to cause visible faceting or sliver triangles. Recenter geometry near the origin before export.

Also check Z placement: geometry with minimum Z above 0 floats off the plate, and below 0 is clipped or buried. Slicers usually offer "drop to bed", but a fixed Z offset in the file is a symptom of an upstream placement error.

### Detection and Diagnosis

```mermaid
flowchart TD
    A["Load model file"] --> B{"Unit metadata in file?"}
    B -- "Yes: 3MF / AMF / STEP" --> C["Convert declared unit to mm"]
    B -- "No: STL / OBJ / PLY" --> D["Compute bounding box extents"]
    C --> E{"Extents match design intent?"}
    D --> E
    E -- "Ratio about 25.4 or 0.0394" --> F["Inch vs mm confusion"]
    E -- "Ratio about 1000 or 0.001" --> G["Meter or micron vs mm confusion"]
    E -- "Ratio about 10 or 0.1" --> H["Centimeter vs mm confusion"]
    E -- "One axis only" --> I["Non-uniform scale applied"]
    E -- "Ratio about 1" --> J{"Up axis and handedness correct?"}
    F --> K["Apply scale factor"]
    G --> K
    H --> K
    I --> K
    J -- "No" --> L["Apply axis transform; reverse winding if determinant negative"]
    J -- "Yes" --> M{"Signed volume positive?"}
    L --> M
    M -- "No" --> N["Invert normals / fix winding"]
    M -- "Yes" --> O["Drop to plate, choose build orientation"]
    K --> J
    N --> O
```

#### Audit Script

The script below reports extents, winding consistency, signed volume and plausible unit interpretations for any mesh file. It requires `numpy` and `trimesh`. Metadata handling for 3MF varies by `trimesh` version.

```python
#!/usr/bin/env python3
"""Pre-flight scale / unit / orientation audit for a mesh file."""
import sys
import numpy as np
import trimesh

MM_PER_UNIT = {"um": 0.001, "mm": 1.0, "cm": 10.0, "m": 1000.0, "in": 25.4, "ft": 304.8}
ENVELOPE_MM = np.array([220.0, 220.0, 250.0])  # build volume X, Y, Z
MIN_PLAUSIBLE_MM = 2.0                         # smallest sensible largest-dimension


def audit(path, intended_max_mm=None):
    mesh = trimesh.load(path, force="mesh")
    ext = np.asarray(mesh.extents)

    print(f"declared units (metadata): {mesh.units}")
    print(f"raw extents: {ext}")
    print(f"watertight: {mesh.is_watertight} | winding consistent: {mesh.is_winding_consistent}")
    print(f"signed volume: {mesh.volume:.6g}  (negative suggests inverted or mirrored)")
    print(f"min z: {mesh.bounds[0][2]:.6g}")
    print(f"max |coordinate|: {np.abs(mesh.vertices).max():.6g}")

    print("\nunit hypotheses (extents converted to mm):")
    for unit, k in MM_PER_UNIT.items():
        e = ext * k
        fits = bool(np.all(np.sort(e) <= np.sort(ENVELOPE_MM)))
        plausible = fits and e.max() >= MIN_PLAUSIBLE_MM
        line = f"  {unit:>2}: {np.round(e, 3)} mm  plausible={plausible}"
        if intended_max_mm:
            ratio = e.max() / intended_max_mm
            line += f"  ratio_to_intent={ratio:.4f}"
            if abs(ratio - 1.0) < 0.01:
                line += "  <-- MATCH"
        print(line)


if __name__ == "__main__":
    audit(sys.argv[1], float(sys.argv[2]) if len(sys.argv) > 2 else None)
```

Run with the intended largest dimension for an unambiguous match: `python audit.py part.stl 50.8`.

### Correction

```python
import numpy as np
import trimesh

def fix(path, out, scale=1.0, y_up_to_z_up=False, left_to_right_handed=False):
    mesh = trimesh.load(path, force="mesh")

    if scale != 1.0:
        mesh.apply_scale(scale)                      # e.g. 25.4 for inch -> mm

    if y_up_to_z_up:                                 # (x,y,z) -> (x,-z,y), det = +1
        mesh.apply_transform(trimesh.transformations.rotation_matrix(
            np.radians(90.0), [1, 0, 0]))

    if left_to_right_handed:                         # (x,y,z) -> (x,z,y), det = -1
        swap = np.array([[1, 0, 0, 0],
                         [0, 0, 1, 0],
                         [0, 1, 0, 0],
                         [0, 0, 0, 1]], dtype=float)
        mesh.apply_transform(swap)

    if mesh.volume < 0:                              # reflection or bad export
        mesh.invert()                                # reverse winding

    b = mesh.bounds                                  # center XY, rest on plate
    mesh.apply_translation([-(b[0][0] + b[1][0]) / 2,
                            -(b[0][1] + b[1][1]) / 2,
                            -b[0][2]])
    mesh.export(out)

# Example: meter-based Y-up export -> mm, Z-up
fix("in.stl", "out.stl", scale=1000.0, y_up_to_z_up=True)
```

Always re-run the audit on the output and confirm one physical dimension against design intent. Whether `apply_transform` flips winding automatically for reflections can vary by version, which is why the script checks signed volume afterwards.

### Printer-Side Scale Calibration

If the file is verified correct and printed parts are consistently off by a fixed ratio per axis, the machine is miscalibrated. Steps-per-mm for a belt or lead-screw axis follow from hardware:

$$\text{steps/mm}_{belt} = \frac{\text{motor steps/rev} \times \text{microstepping}}{\text{belt pitch} \times \text{pulley teeth}}$$



$$\text{steps/mm}_{leadscrew} = \frac{\text{motor steps/rev} \times \text{microstepping}}{\text{lead}}$$

Empirical correction from a measured test print:

$$\text{steps}_{new} = \text{steps}_{old} \times \frac{L_{expected}}{L_{measured}}$$

Marlin-style firmware example (command set varies by firmware and version):

```gcode
M503              ; report current settings
M92 X80 Y80 Z400  ; set steps/mm (example values only)
M500              ; save to EEPROM
```

Measure along each axis separately with calipers on a large calibration part (100 mm or more reduces relative measurement error). Distinguish calibration error (axis-specific, repeatable) from XY skew (squareness error, diagonal measurements differ), thermal shrinkage (material-specific) and elephant foot (first-layer bulge, not a scale error).

### Pre-flight Checklist

1. Record the authoring unit and up axis at export time. Prefer 3MF, which carries a unit attribute.
2. Export in millimeters, Z-up, right-handed, with the part near the origin.
3. Run the bounding-box audit and compare the largest extent with design intent.
4. Verify signed volume is positive and the mesh is watertight with consistent winding.
5. Inspect the slicer's reported part dimensions before slicing. Do not rely on auto-scaling prompts.
6. Select build orientation deliberately, with supports, anisotropy and surface requirements in mind.
7. Confirm G-code unit mode (`G21`) and the machine's calibrated steps/mm.
8. Measure the first physical print against the nominal dimension, then separate file error (discrete factor) from process error (small percentage).

**Key Points**

- STL, OBJ and PLY are unitless. The unit lives only in the operator's and software's assumptions.
- Unit errors produce discrete factors (25.4, 1000, 10 and reciprocals). Percent-level deviations are process or calibration effects.
- Axis conversions with negative determinants reverse handedness, so triangle winding must be reversed to keep normals outward.
- A negative signed volume is a reliable machine-checkable flag for inverted or mirrored meshes.
- Float32 coordinate storage limits precision for parts far from the origin.
- Build orientation is a process-dependent trade-off between strength, surface quality, supports and build time.

**Related Topics**

- 3MF package structure, build items and component transforms
- STL repair: non-manifold edges, holes and normal unification
- Tessellation tolerance (chordal deviation and angular deviation) when exporting from CAD
- Shrinkage compensation workflows per process and material
- Support generation strategy and overhang analysis
- Dimensional accuracy test artifacts and GD&T for AM
- Slicer coordinate systems, origin modes and bed-center offsets
- Mechanical anisotropy testing per ISO/ASTM 52921 orientations