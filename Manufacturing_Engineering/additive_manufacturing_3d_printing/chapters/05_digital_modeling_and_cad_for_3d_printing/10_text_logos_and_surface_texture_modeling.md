## Text, Logos and Surface Texture Modeling


### Overview

Text, logos, and surface textures are **surface-level features** that add identification, branding, grip, aesthetics, or function to 3D printed parts. Unlike a flat 2D print, a printed part has a finite resolution set by nozzle width, laser spot size, pixel size, and layer height. A feature that is crisp on screen may be illegible, fused, or invisible once printed. Modeling these features therefore requires matching feature size, depth, orientation, and representation to the capabilities of the process.

There are three broad families of technique:

1. **Geometric modeling**: text or logo outlines are converted to solid geometry and added to or subtracted from the part (embossing, engraving, debossing).
2. **Displacement and texture mapping**: a grayscale image, procedural noise, or pattern displaces the surface by a variable depth.
3. **Process-level texture**: the slicer or machine produces texture without changing the CAD model (for example, fuzzy skin, ironing patterns, or layer-line aesthetics).

**Key Points**

- Feature size must be compared against the process resolution. Details smaller than roughly one extrusion width (FDM) or laser spot or pixel size (SLA, SLS) will not resolve reliably.
- Raised (embossed) text generally prints more reliably than engraved text in FDM, because small recessed slots are prone to filling or bridging problems. This depends on orientation and settings.
- Vector sources (SVG, DXF) produce clean geometry. Raster images require tracing or displacement mapping.
- Mesh density must be sufficient to carry texture detail, but excessive density produces enormous files.
- Numeric values given here are starting points and vary by machine, material, and calibration, so validate with a test print.

### Fundamentals: Resolution and Legibility

#### Process Resolution Limits

| Process | Practical limiting factor | Representative minimum feature [Inference] |
| --- | --- | --- |
| FDM / FFF | Nozzle diameter and extrusion width | About one to two nozzle widths (roughly 0.4 to 0.8 mm for a 0.4 mm nozzle) |
| SLA / DLP | Laser spot size or pixel pitch, plus light bleed | About 0.1 to 0.3 mm |
| SLS / MJF | Powder grain size and thermal bleed | About 0.3 to 0.5 mm; small recesses fill with powder |
| PBF-LB metal | Laser spot and powder size | About 0.2 to 0.5 mm; surface roughness is high |
| Material jetting | Droplet size | About 0.1 to 0.2 mm |

These values vary substantially by machine and material. Treat them as unverified for any specific system.

#### Text Size Guidelines

Legibility depends on the **stroke width** (the thickness of the lines forming each letter), not only the font height. A useful relation between stroke width $w_s$, nozzle width $w_n$, and minimum legible stroke is:

$$w_s \ge k \cdot w_n, \qquad k \approx 1 \text{ to } 2$$

[Speculation] The constant $k$ is an empirical heuristic, not a standard. Use calibration prints to find the right value.

General guidelines:

- Choose **bold or sans-serif fonts** with thick, uniform strokes. Thin serifs and hairlines disappear.
- Use a **minimum character height** of roughly 3 to 5 mm for FDM raised text, and often smaller for resin [Inference].
- Maintain **letter and word spacing** (tracking) wide enough that adjacent features do not merge. Increase tracking slightly compared with on-screen use.
- Avoid **enclosed counters** (the holes in letters such as "A", "B", "O", "e") at small sizes, because they close up. Stencil fonts, which break the enclosed regions, avoid this when needed.

### Text Modeling

#### Embossing, Engraving, and Debossing

| Technique | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Embossed (raised) | Text extruded outward from the surface | Reliable in FDM, easy to color-paint, readable | Adds to outer dimensions; vulnerable to impact |
| Engraved (cut) | Text cut into the surface | Protected, does not change outer dimensions | Narrow slots can clog, need depth control, bridging issues if facing down |
| Debossed (inset, flush) | Recess filled by a different color or material | Allows multi-color or inlay | Requires multi-material printing or manual fill |
| Flush multi-color | Text and base share one surface plane | Smooth surface | Needs multi-material, color-change pauses, or painting |

Depth guidelines:

- **Raised height**: At least a few layer heights (commonly 0.4 to 1.0 mm for FDM). Taller text is more visible but more fragile.
- **Engraved depth**: Typically similar to raised height. Excessively deep narrow cuts are hard to clean in powder and resin processes.
- Add a slight **draft or chamfer** on the walls of engraved text to help powder or resin drain and to improve visual contrast.

#### Orientation Effects

Text orientation relative to the build direction has a large effect on quality:

- **Text on the top face (facing up)**: Prints cleanly, especially with ironing. Layer lines run beneath the text.
- **Text on a vertical wall**: Letter edges follow layer lines. Horizontal strokes are accurate, but diagonal and curved strokes show stair-stepping. This is usually acceptable.
- **Text on a downward-facing surface**: Needs support, and the supported surface will be rough. Avoid when possible.
- **Text on an angled surface**: Quality depends on angle, and shallow angles show pronounced stair-stepping.

For raised text on a vertical wall, strokes parallel to the layers are generally sharpest. Where strokes cross layers at a steep angle, the finer the layer height the better.

#### Text Creation Workflow

1. Select a font with suitable stroke thickness and ensure licensing permits conversion to geometry.
2. Create text in CAD, either with a native text tool or by importing vector outlines.
3. Convert outlines to a closed sketch or face profile.
4. Extrude (embossed), cut (engraved), or offset as required.
5. Apply fillets or chamfers sparingly. Small fillets on text are often below mesh resolution and can create degenerate geometry.
6. Export and inspect the mesh, then verify in the slicer preview.

Most CAD systems and many open-source tools provide text-to-geometry features. In scripting environments, text outlines can be converted to polygons and extruded. The following Python-style example produces raised text on a plate using the `trimesh` and `shapely` libraries. The exact helper availability varies by library version, and font handling is only sketched here.

```python
import trimesh
from shapely.geometry import box
from shapely.ops import unary_union
import numpy as np

def make_plate(width, depth, thickness):
    """Base plate as a box mesh (mm)."""
    return trimesh.creation.box(extents=(width, depth, thickness))

def text_polygons_from_outlines(outlines):
    """
    outlines: list of shapely Polygons already converted from a font.
    Font-to-polygon conversion is library specific and omitted here.
    """
    return unary_union(outlines)

def extrude_polygon(polygon, height):
    """Extrude a shapely polygon into a mesh."""
    return trimesh.creation.extrude_polygon(polygon, height)

# Demonstration with a placeholder rectangle in place of real glyph outlines
plate = make_plate(60, 20, 3)
glyph_proxy = box(-20, -4, 20, 4)                 # stand-in for text outline
text = text_polygons_from_outlines([glyph_proxy])
raised = extrude_polygon(text, 0.8)               # 0.8 mm raised relief

# Place text on the top face of the plate (top face at z = +1.5)
raised.apply_translation([0, 0, 1.5])
model = trimesh.util.concatenate([plate, raised])
print("faces:", len(model.faces), "volume (mm^3):", round(model.volume, 1))
```

**Output**

The script reports the face count and combined volume of the plate plus the proxy text body. Exact numbers depend on the library version. Note that `concatenate` joins the meshes without a boolean union. For printing, use a proper boolean operation or confirm that slicer merging produces a single solid.

### Logo Modeling

#### Source Artwork and Vectorization

Logos are best modeled from **vector artwork**:

| Source format | Handling |
| --- | --- |
| SVG, EPS, AI, PDF (vector) | Import as sketch or curves, close open paths, extrude |
| DXF | Common CAD interchange for 2D profiles; check units and scale |
| PNG, JPG (raster) | Trace to vector (for example, with Potrace or Inkscape's trace tool) or use as a displacement or lithophane source |

Vector import steps:

1. **Clean the artwork**: Remove stray points, merge overlapping shapes, and convert strokes to filled outlines.
2. **Simplify curves**: Reduce node counts so the resulting spline surfaces stay manageable. Over-dense paths cause long boolean computations.
3. **Check scale and units**: SVG files often use pixels or points, and the import may need scaling to millimeters.
4. **Fix tiny features**: Remove or enlarge any detail below the process minimum. A logo with fine hairlines should be redesigned in a simplified "print-friendly" variant.
5. **Verify closed regions and winding**: Open paths and wrongly oriented contours produce failed extrusions or inverted holes.

#### Simplification for Printing

A logo drawn for paper rarely survives printing unmodified. Common adaptations:

- Thicken thin strokes to at least the minimum stroke width.
- Increase gaps between elements so they do not merge.
- Remove gradients and tiny decorative details.
- Convert fine text inside the logo to a bolder variant or omit it.
- Merge islands that would otherwise be disconnected floating pieces, or add connecting bridges (as in stencils).

#### Stencils and Islands

Stencils cut text or a logo through a thin sheet for spraying or marking. Enclosed regions such as the center of the letter "O" would fall out, so stencil design adds **bridges** that connect the island to the surrounding sheet. Bridge width should be at least a few extrusion widths.

#### Multi-Color and Multi-Material Logos

Several approaches give color contrast:

- **Layer-based color change**: Pause the print at a chosen layer and switch filament, producing a flat, planar color change. This suits raised text on a top surface.
- **Multi-material or multi-color systems (AMS-style units, tool changers, multi-head printers)**: Assign separate bodies or painted regions to different filaments.
- **Separate bodies**: Model the logo as a separate body flush with the base, then assign each body its own extruder or material in the slicer.
- **Painting or inlay fill**: Engrave the logo, then fill the recess with paint, epoxy, or resin.
- **Material jetting**: Full-color systems can print color directly, with 3MF or similar formats carrying the color or material per object.

In 3MF, multiple objects and per-object material or color assignments can be stored in one file. Support varies by slicer and printer, so verify with the target workflow.

### Surface Texture Modeling

#### Why Texture?

Textures serve several purposes:

- **Grip and ergonomics**: knurling, diamond patterns, dimples.
- **Aesthetics and branding**: leather grain, wood grain, organic patterns.
- **Hiding layer lines**: fine texture masks stair-stepping and surface defects.
- **Functional surface properties**: hydrophobic patterns, light diffusion, controlled friction, or bonding surfaces for adhesives.
- **Tactile and accessibility cues**: Braille and tactile indicators.

#### Texture Categories

| Category | Description | Example |
| --- | --- | --- |
| Geometric / patterned | Regular repeating features | Knurling, hexagonal grids, dimples, louvers |
| Procedural | Generated by mathematical functions | Noise, Voronoi, wave patterns |
| Image-based (displacement) | Grayscale image drives surface height | Leather scan, logo relief, lithophane |
| Scan-based | Real surface captured as a height map | Rock, bark, fabric |
| Process-based | Produced by slicer or machine settings | Fuzzy skin, ironing, layer-line pattern |

#### Displacement Mapping

Displacement mapping moves each surface point along its normal by an amount determined by a height map $h(u,v)$:

$$\mathbf{p}'(u,v) = \mathbf{p}(u,v) + d \cdot \big(h(u,v) - h_0\big)\, \mathbf{n}(u,v)$$

where $\mathbf{p}$ is the original surface point, $\mathbf{n}$ is the unit normal, $d$ is the maximum displacement depth (amplitude), $h \in [0,1]$ is the normalized grayscale value, and $h_0$ is a reference level (commonly 0.5, so that the texture displaces both outward and inward, or 0 for outward-only). Choosing $h_0 = 0.5$ keeps the average surface position close to the original dimensions.

Practical considerations:

- **Mesh resolution**: The mesh must be dense enough to sample the height map. A guideline is that edge length should be at most a fraction of the smallest texture wavelength $\lambda_{\min}$, for example:

$$e \le \frac{\lambda_{\min}}{4}$$

[Inference] This is a rule of thumb. Finer sampling gives better fidelity at the cost of file size.

- **UV mapping / projection**: Textures need a mapping from surface to the 2D image. Options include planar, cylindrical, spherical, triplanar, and UV unwrapping. Triplanar projection avoids stretching on complex shapes, while cylindrical projection suits tubes and handles.
- **Seams and tiling**: Use tileable textures to avoid visible seams, and check wrap-around at boundaries.
- **Amplitude**: Keep depth within the printable range. Very shallow texture (below about one layer height) is lost to stair-stepping, and very deep texture creates overhangs and trapped cavities.

#### Procedural Textures

Procedural textures are defined by functions and need no image files, so they scale to any resolution. Common building blocks:

**Perlin or simplex noise** produces smooth, organic variation. A multi-octave (fractal) sum is:

$$h(\mathbf{x}) = \sum_{i=0}^{N-1} a^{i}\, \text{noise}\big(2^{i} f_0\, \mathbf{x}\big)$$

where $f_0$ is the base frequency, $N$ is the number of octaves, and $a \in (0,1)$ is the amplitude decay (persistence).

**Voronoi (cellular) patterns** produce cracked, leathery, or scale-like surfaces, where the height depends on the distance to the nearest feature point:

$$h(\mathbf{x}) = \min_i \lVert \mathbf{x} - \mathbf{c}_i \rVert$$

**Wave and ripple patterns**, such as sinusoidal ridges:

$$h(x,y) = \tfrac{1}{2}\Big(1 + \sin(2\pi x/\lambda)\Big)$$

**Knurling** is a periodic pattern of crossed grooves, often modeled by combining two such wave functions along helical or orthogonal directions. A diamond knurl is the product or sum of two diagonal waves.

#### Texture on Curved Surfaces

Applying texture to curved surfaces needs care:

- **Conformal mapping** wraps the texture along the surface so pattern scale stays consistent. Planar projection stretches the pattern on slopes.
- **Normal-direction displacement** keeps depth consistent but can cause self-intersection in concave regions if the amplitude exceeds the local radius of curvature. As a rule, keep displacement amplitude well below the minimum radius of curvature $R_{\min}$:

$$d < R_{\min}$$

[Inference] In practice a safety margin well below this limit is needed to avoid folded geometry.

- **Boundary blending**: Fade the texture amplitude to zero near edges, holes, and interfaces that must keep tolerances (such as mating faces or threads), using a mask $m(\mathbf{x}) \in [0,1]$:

$$h'(\mathbf{x}) = m(\mathbf{x})\, h(\mathbf{x})$$

#### Implicit and Field-Based Texture

Implicit modeling workflows can apply texture as a field operation. A texture field $\tau(\mathbf{x})$ is added to a distance field $f(\mathbf{x})$ to produce a textured surface:

$$f'(\mathbf{x}) = f(\mathbf{x}) - d\,\tau(\mathbf{x})$$

This avoids mesh self-intersection issues because the surface is regenerated from the combined field, and it scales to very fine patterns without the memory cost of explicit B-Rep texture surfaces.

#### Tactile and Braille Text

Braille and tactile marks need dimension standards. Braille dot dimensions follow published accessibility guidelines (for example, standards from national braille authorities and accessibility regulations), and the dimensions must be checked against the applicable standard. FDM can produce dome-shaped dots if the dot is modeled as a spherical cap or a rounded cylinder, and the dot height must be enough to be felt but low enough to avoid snagging. [Unverified] Printed braille may not meet legal or regulatory tactile requirements, so verify compliance for any safety or public-signage use.

### Texture Pipeline

```mermaid
flowchart TD
    A[Define purpose: grip, aesthetics, branding, function] --> B[Choose approach: geometric, procedural, image, or slicer-based]
    B --> C{Model-based or process-based?}
    C -- Process-based --> D[Set slicer options: fuzzy skin, ironing, pattern]
    C -- Model-based --> E[Prepare source: vector, height map, or function]
    E --> F[Select projection and scale]
    F --> G[Set amplitude and mask boundaries]
    G --> H[Refine mesh to resolve texture wavelength]
    H --> I[Apply displacement or boolean features]
    I --> J[Check overhangs, thickness, and self-intersections]
    J --> K[Decimate within tolerance and repair mesh]
    K --> L[Export STL or 3MF]
    D --> M[Slice and preview]
    L --> M
    M --> N[Print test patch and evaluate]
    N --> O{Acceptable?}
    O -- No --> B
    O -- Yes --> P[Release]
```

### Process-Based Textures

Many surface effects need no CAD change:

| Technique | Effect | Notes |
| --- | --- | --- |
| Fuzzy skin | Random jitter on outer perimeter produces a rough, matte, grippy surface | Hides layer lines; reduces dimensional accuracy; slicer setting |
| Ironing | Nozzle passes over top surfaces to smooth them | Improves top-surface text and flat-region finish; adds print time |
| Layer height variation | Fine layers on detailed regions, coarse elsewhere | Variable layer height gives sharper text on curved parts |
| Seam placement | Controls where perimeters start and end | Hides or aligns the seam so it does not cut through text |
| Wall order and wall generator | Changes how thin features are produced | Arachne-style variable-width perimeters can render thin text strokes more faithfully [Unverified: behavior depends on slicer version] |
| Texture painting or modifier meshes | Apply different settings to regions | Useful for local fuzzy skin or increased perimeter count around text |
| Surface finish by build material | Matte vs. glossy filaments or resins | Changes appearance, not geometry |

Slicer capabilities and option names differ between software and versions, so consult current documentation.

### Post-Processing for Text and Texture

- **Sanding and priming**: Smooths surfaces but can erode fine text, so apply gently or prior to adding text in paint.
- **Paint and dry brushing**: Highlights raised text and texture by catching color on the high points only.
- **Filling engraved text**: Paint, resin, or inlay materials give strong contrast.
- **Vapor smoothing** (for example, acetone for ABS): Rounds sharp edges and can blur fine detail.
- **Media blasting and tumbling** (powder-bed parts): Produces a uniform matte finish but softens small features.
- **Dyeing** (nylon powder parts): Colors the part but not the contrast between raised and recessed regions.

### Mesh and File Considerations

Textured models can become very large:

- A displacement texture over a large surface at fine resolution can produce millions of triangles.
- **Adaptive subdivision** refines only where the texture has detail.
- **Decimation** with a controlled error tolerance reduces triangles while retaining fine features. Set the tolerance well below the amplitude so texture is preserved.
- Use **3MF** instead of STL when possible, as it supports compression, multiple objects, and color or material assignment. STL is simpler but larger and carries no units or color.
- **Watertightness**: Verify that the final mesh is manifold with no self-intersections, particularly after displacement. Run a mesh repair pass before slicing.
- **Boolean operations on textured meshes** can be slow and fragile. Prefer applying texture last, after all other modeling operations, or use implicit or voxel methods for robustness.

### Dimensional and Functional Considerations

- Embossed text and positive texture **increases overall dimensions**, so account for it when fitting parts into assemblies or enclosures. Reserve clearance for the maximum relief height.
- Textures on **mating or sealing surfaces** can break fits or leak. Mask them out of those regions.
- Surface texture affects **friction and wear**, so grip textures on sliding surfaces should be tested.
- Deep textures act as **stress concentrators** and may reduce fatigue life and impact strength, especially at the root of sharp grooves. [Inference] The size of this effect depends on material and geometry.
- Textures can trap **dirt, powder, or resin**, so cleanability should be considered for food-contact, medical, or hygienic parts. Regulatory suitability of printed parts is a separate and application-specific matter.

### Practical Example Workflows

**Name plate with raised, two-color text (FDM)**

1. Model a plate with a flat top face.
2. Create bold sans-serif text with a stroke width of at least about 1 mm [Inference] and extrude it 0.8 to 1.0 mm.
3. Export the plate and text as separate bodies, or plan a color change at the layer where text begins.
4. Slice with ironing enabled on the top surface of the plate and print.

**Grip texture on a handle (FDM or SLS)**

1. Model the handle and select the grip region with a mask.
2. Apply a diamond knurl or procedural dimple texture to the masked region with an amplitude of a few tenths of a millimeter [Inference].
3. Fade the texture to zero at the ends of the grip region.
4. Remesh to resolve the texture wavelength, repair, and export.
5. Print a short test patch to check the feel before printing the full part.

**Engraved logo filled with paint**

1. Vectorize the logo and simplify details below the process limit.
2. Cut the logo into the surface at a depth of roughly 0.5 to 1.0 mm [Inference].
3. Print with the engraved face upward to avoid supports and bridging.
4. Prime, fill the recess with paint, and wipe or lightly sand the surface to clean excess.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Text unreadable or blobby | Stroke or character too small, over-extrusion | Increase font size and boldness, calibrate flow, use a smaller nozzle |
| Engraved text filled in | Slot too narrow, bridging or ooze | Widen strokes, increase depth, tune retraction, reorient face upward |
| Raised text breaks off | Thin strokes, layer adhesion, sharp impact | Thicken strokes, add base fillet, use tougher material |
| Logo details missing | Features below resolution | Simplify artwork, enlarge, use finer process |
| Texture looks aliased or faceted | Mesh too coarse | Refine mesh, reduce decimation tolerance |
| Texture causes slicer errors | Self-intersections or non-manifold edges | Reduce amplitude, remesh, run repair |
| Texture invisible in print | Amplitude below layer height or nozzle resolution | Increase amplitude and wavelength |
| Text shows stair-stepping on curves | Low layer height relative to slope | Reduce layer height, reorient, use variable layer height |
| Color text bleeds | Material purge or tool change issues | Increase purge or use a flush-surface design with separate bodies |
| Huge file size | Dense displacement mesh | Adaptive refinement, decimation, 3MF compression |

**Conclusion**

Text, logos, and surface textures bridge visual design and manufacturing reality. Success depends on keeping feature size, stroke width, and depth within the resolution of the process, choosing orientation so the detailed face prints cleanly, and managing mesh density so texture is captured without producing unmanageable files. Vector sources, procedural and displacement methods, and slicer-based effects each have a role, and they are often combined. Because resolution, material, and machine behavior differ, every numeric range here is a starting point to be validated with test prints.

**Related Topics**

- Vectorization workflows for raster logos (Potrace, Inkscape tracing)
- Displacement mapping and height-map generation for 3D printing
- Procedural noise functions (Perlin, simplex, Voronoi, curl noise)
- Lithophanes and image-to-relief conversion
- Multi-color and multi-material printing workflows
- Slicer surface-quality features (fuzzy skin, ironing, variable layer height)
- Tactile and Braille design standards for printed parts
- Mesh refinement, decimation, and repair for textured models
- Implicit and field-based texture application
- Surface finishing and post-processing of printed parts