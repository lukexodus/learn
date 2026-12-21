## Anatomical Models, Prototyping and Tooling Use Cases


### Overview

Material jetting is an additive manufacturing process in which inkjet-style print heads deposit droplets of build material (usually UV-curable photopolymers, or wax-like materials) onto a build platform. Each layer is cured or solidified before the next is applied. Because many nozzles can jet different materials in the same layer, a single print can combine rigid, flexible, transparent, colored, and support materials at fine resolution.

Three application families benefit most from this capability:

- **Anatomical models:** patient-specific or generic models that must look and feel like tissue, often with multiple colors and stiffnesses.
- **Prototyping:** appearance, form, fit, and limited-function models with injection-molded-like surface quality and color.
- **Tooling:** jigs, fixtures, master patterns, wax patterns, and short-run mold inserts.

Common platforms include Stratasys PolyJet systems, 3D Systems MultiJet Printing (MJP) systems, and Mimaki UV-curable full-color inkjet printers. Behavior, materials, and specifications vary by printer model, material version, and software release. Always confirm against the current manufacturer datasheet.

**Key Points**

- Voxel-level multi-material control is the defining reason material jetting is chosen for anatomy and appearance prototypes.
- Jetted photopolymers are generally not load-bearing, heat-resistant, or long-term UV-stable materials. Use cases should respect those limits.
- Tooling applications are strongest for fixtures, masters, and low-volume molding, not production-scale tooling.
- Clinical anatomical models carry a geometric error budget that spans imaging, segmentation, meshing, and printing, and they need validation before any patient-care use.

### Why Material Jetting Fits These Use Cases

| Capability | Typical characteristic (varies by system) | Use-case relevance |
| --- | --- | --- |
| Layer thickness | Roughly 14 to 55 µm depending on model and mode [Unverified] | Smooth surfaces, fine anatomical detail, small features |
| Multi-material per layer | Rigid, rubber-like, clear, and support in one job | Soft tissue with embedded bone, overmolded buttons |
| Digital materials | Blended droplets yield intermediate stiffness or color | Tunable Shore hardness, graded transitions |
| Full color and texture | Color-capable systems print textured, colored parts directly | Realistic organs, consumer product appearance models |
| Transparency | Clear photopolymers, polishable | Lenses, light pipes, vessels with visible flow |
| Soluble or removable support | Gel-like support removed by water jetting; soluble support on some systems | Internal channels, thin features, undercuts |
| No tooling or molds | Direct digital to part | One-off patient-specific parts, design iteration |

**Limits that shape use-case selection**

- Photopolymers can creep, yellow, and change properties with UV exposure, heat, and humidity [Inference: degree depends on material and storage].
- Rigid jetted photopolymers have a Young's modulus of roughly 1 to 3 GPa, far below cortical bone, so tactile realism for drilling or cutting is approximate.
- Heat deflection temperatures for common rigid materials are roughly 45 to 75 °C [Unverified: datasheet-dependent]. That restricts hot-environment testing and hot molding.
- Feedstock is among the more expensive in AM, and support and purge waste is significant [Inference].

### Anatomical Models

#### Clinical and Training Uses

| Use | Description | Material strategy |
| --- | --- | --- |
| Surgical planning | Patient-specific bone, tumor, and vessel models to rehearse approaches | Rigid colored parts, transparent shells over colored targets |
| Patient and family education | Handheld models that explain pathology | Color-coded structures |
| Surgical simulation and training | Models cut, sutured, or drilled for practice | Tissue-mimicking soft materials, bone-like rigid inserts |
| Device testing | Benchtop validation in anatomically accurate vessels, airways, or joints | Transparent and compliant materials |
| Dental and maxillofacial | Models with gingiva-like soft regions | Rigid teeth with soft gingiva mask |
| Medical imaging phantoms | Models with controlled geometry for imaging studies | Material-dependent contrast [Unverified] |

Some systems are marketed specifically for tissue-realistic anatomy. Stratasys's Digital Anatomy line uses tissue-mimicking materials such as TissueMatrix, GelMatrix, and BoneMatrix, together with dedicated software [Unverified: confirm current product names and properties]. Heart, vascular, and organ models printed this way can reproduce suturing feel and, in some cases, pulsatile flow through compliant vessels.

#### Image-to-Print Workflow

The pipeline runs from a volumetric medical image (a stack of DICOM slices from CT or MRI) to a segmented 3D surface. That surface is then converted to a printable mesh and assigned materials.

```mermaid
flowchart TD
    A["DICOM CT or MRI acquisition"] --> B["Import and verify voxel spacing"]
    B --> C["Segmentation: threshold, region growing, or AI-assisted"]
    C --> D["Manual mask cleanup"]
    D --> E["Surface mesh generation"]
    E --> F["Mesh repair, smoothing, wall thickening"]
    F --> G["Export STL, OBJ, 3MF, or VRML"]
    G --> H["Assign materials and colors per part"]
    H --> I["Print on material jetting system"]
    I --> J["Support removal and cleaning"]
    J --> K["Dimensional and tactile validation"]
    K --> L["Clinical, educational, or training use"]
```

Common software for the segmentation and meshing stages includes 3D Slicer and InVesalius (open source) and Materialise Mimics and Synopsys Simpleware (commercial). Printer-side job preparation uses the vendor's software, such as GrabCAD Print for PolyJet systems.

**Segmentation by Hounsfield Units**

CT intensity is expressed in Hounsfield units (HU). Approximate ranges are air near $-1000$ HU, fat around $-100$ HU, soft tissue around $+20$ to $+80$ HU, and cortical bone roughly $\geq 300$ HU. A simple bone mask is a threshold such as $HU \geq 300$. Real segmentation usually needs region growing, morphological operations, or manual correction because partial-volume effects blur boundaries.

#### Geometric Error Budget

The final model deviates from the patient's anatomy through several independent stages. If the error sources are treated as independent, a root-sum-square estimate is a common approximation:

$$\epsilon_{total} = \sqrt{\epsilon_{img}^2 + \epsilon_{seg}^2 + \epsilon_{mesh}^2 + \epsilon_{print}^2}$$

[Inference: independence is an assumption, and real errors can be correlated.]

| Stage | Dominant error source | Mitigation |
| --- | --- | --- |
| Imaging ($\epsilon_{img}$) | Slice thickness, voxel size, motion artifacts, metal artifacts | Thin-slice protocols, motion control |
| Segmentation ($\epsilon_{seg}$) | Threshold choice, partial-volume effect | Consistent thresholds, expert review |
| Meshing ($\epsilon_{mesh}$) | Smoothing shrinkage, decimation | Volume-preserving smoothing (e.g., Taubin), limit decimation |
| Printing ($\epsilon_{print}$) | Droplet spread, orientation, support contact, post-processing | Calibration, consistent orientation, validation prints |

Published studies commonly report mean deviations on the order of a few tenths of a millimeter for bone models relative to source meshes [Unverified: study- and system-dependent]. Smaller structures such as thin sinus walls, small vessels, and cartilage are more vulnerable than large bones.

#### Material Realism

Matching tissue mechanics is the central challenge. The diagram below shows approximate Young's modulus ranges on a logarithmic scale.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="100%" role="img" aria-label="Approximate Young's modulus ranges of tissues and jetted materials on a log scale (svg_diagram)">
<title>Approximate Young's modulus ranges (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Approximate Young's modulus ranges (svg_diagram)</text>
<text x="10" y="70" font-size="12" fill="currentColor">Brain / liver</text>
<rect x="190" y="56" width="75" height="20" rx="3" fill="#4C9F70" fill-opacity="0.65" stroke="#4C9F70" />
<text x="10" y="110" font-size="12" fill="currentColor">Arterial wall</text>
<rect x="306" y="96" width="75" height="20" rx="3" fill="#C0504D" fill-opacity="0.65" stroke="#C0504D" />
<text x="10" y="150" font-size="12" fill="currentColor">Rubber-like resins</text>
<rect x="347" y="136" width="116" height="20" rx="3" fill="#E6A23C" fill-opacity="0.65" stroke="#E6A23C" />
<text x="10" y="190" font-size="12" fill="currentColor">Rigid resins</text>
<rect x="538" y="176" width="28" height="20" rx="3" fill="#4F81BD" fill-opacity="0.65" stroke="#4F81BD" />
<text x="10" y="230" font-size="12" fill="currentColor">Cortical bone</text>
<rect x="596" y="216" width="17" height="20" rx="3" fill="#7F7F7F" fill-opacity="0.65" stroke="#7F7F7F" />
<line x1="190" y1="256" x2="654" y2="256" stroke="currentColor" stroke-width="1.5" />
<line x1="190" y1="256" x2="190" y2="262" stroke="currentColor" />
<line x1="248" y1="256" x2="248" y2="260" stroke="currentColor" />
<line x1="306" y1="256" x2="306" y2="260" stroke="currentColor" />
<line x1="364" y1="256" x2="364" y2="262" stroke="currentColor" />
<line x1="422" y1="256" x2="422" y2="260" stroke="currentColor" />
<line x1="480" y1="256" x2="480" y2="260" stroke="currentColor" />
<line x1="538" y1="256" x2="538" y2="262" stroke="currentColor" />
<line x1="596" y1="256" x2="596" y2="260" stroke="currentColor" />
<line x1="654" y1="256" x2="654" y2="262" stroke="currentColor" />
<text x="190" y="278" text-anchor="middle" font-size="11" fill="currentColor">1 kPa</text>
<text x="364" y="278" text-anchor="middle" font-size="11" fill="currentColor">1 MPa</text>
<text x="538" y="278" text-anchor="middle" font-size="11" fill="currentColor">1 GPa</text>
<text x="654" y="278" text-anchor="middle" font-size="11" fill="currentColor">100 GPa</text>
<text x="422" y="302" text-anchor="middle" font-size="12" fill="currentColor">Young's modulus (log scale, approximate ranges)</text>
</svg>

The ranges are approximate and drawn from general literature and datasheet orders of magnitude, so they vary by tissue state, loading rate, and material. They show two practical consequences:

- Soft organs and vessels can be approximated with rubber-like jetted materials, which overlap the vessel-wall range better than the soft-organ range.
- Rigid jetted resins are roughly an order of magnitude softer than cortical bone, so bone models are good for geometry, fit, and visualization but only approximate drilling or cutting feel.

**Material classes commonly used**

| Class | Typical examples | Typical role |
| --- | --- | --- |
| Rigid opaque | Vero family | Bone-like parts, form and fit models, masters |
| Rigid transparent | VeroClear; MED610 (biocompatible clear, vendor-specified contact limits) | Visible internals, lenses, short-term-contact models |
| Rubber-like | Agilus30, Elastico-class materials | Soft tissue, gaskets, overmolded grips |
| Digital blends | Digital ABS, Shore A gradients | Intermediate stiffness, snap fits, tool inserts |
| High temperature | Vendor high-temperature photopolymers | Heated-flow testing, mold inserts |
| Wax-like | 3D Systems VisiJet M2 CAST-class materials | Investment casting patterns |
| Support | Gel-like (waterjet), soluble (system-dependent) | Overhangs, cavities |

#### Example: DICOM to STL

The script below loads a CT slice stack, thresholds bone, extracts a surface with marching cubes, corrects axis order, smooths the mesh, and exports an STL. It is a teaching sketch. Clinical use requires validated software and review.

```python
from pathlib import Path

import numpy as np
import pydicom
import trimesh
from skimage import measure


def load_ct_volume(dicom_dir):
    slices = [pydicom.dcmread(p) for p in Path(dicom_dir).glob("*.dcm")]
    slices.sort(key=lambda s: float(s.ImagePositionPatient[2]))

    volume = np.stack([
        s.pixel_array.astype(np.float32) * float(getattr(s, "RescaleSlope", 1))
        + float(getattr(s, "RescaleIntercept", 0))
        for s in slices
    ])

    dz = abs(float(slices[1].ImagePositionPatient[2]) - float(slices[0].ImagePositionPatient[2]))
    dy, dx = (float(v) for v in slices[0].PixelSpacing)
    return volume, (dz, dy, dx)


def bone_mesh(volume, spacing, threshold_hu=300):
    mask = (volume >= threshold_hu).astype(np.uint8)
    verts, faces, _, _ = measure.marching_cubes(mask, level=0.5, spacing=spacing)

    # Volume axes are (z, y, x); reorder to (x, y, z).
    # Reversing columns is a reflection, so reverse face winding to keep normals outward.
    verts = verts[:, ::-1]
    faces = faces[:, ::-1]

    mesh = trimesh.Trimesh(vertices=verts, faces=faces, process=True)

    # Keep the largest connected component (removes small noise islands).
    parts = mesh.split(only_watertight=False)
    mesh = max(parts, key=lambda m: len(m.faces))

    trimesh.smoothing.filter_taubin(mesh, iterations=10)
    return mesh


if __name__ == "__main__":
    vol, spacing = load_ct_volume("ct_series")
    mesh = bone_mesh(vol, spacing, threshold_hu=300)
    print(f"Watertight: {mesh.is_watertight}")
    print(f"Volume (mm^3): {mesh.volume:.1f}")
    mesh.export("bone_model.stl")
```

**Output** (illustrative; values depend on the dataset)

```plaintext
Watertight: True
Volume (mm^3): 184230.5
```

**Practical notes**

- DICOM pixel spacing is in millimeters, so the exported STL is in millimeters. STL itself is unitless, so confirm the unit assumption in the printer software.
- Always verify laterality (left versus right) and orientation against the source image. Coordinate conventions differ between tools, and mirrored models are a recognized failure mode.
- Taubin smoothing resists shrinkage better than plain Laplacian smoothing. Behavior and parameters may vary by library version.
- For multi-material models, export each tissue as a separate watertight mesh and assign materials per part in the printer software (or use a multi-part format such as 3MF).

#### Regulatory, Quality, and Safety Considerations

- Regulatory frameworks differ by region. In the United States, the FDA has published guidance on additively manufactured medical devices and has discussed point-of-care printing. Whether a model counts as a medical device depends on intended use. Models used for diagnosis or as device components are treated very differently from educational models. Confirm requirements with your regulatory authority.
- Category III CPT codes for anatomic models and guides (the 0559T to 0562T range) exist in the United States [Unverified: verify current codes and coverage].
- Biocompatible photopolymers such as MED610 are specified for defined contact categories and durations. Do not extrapolate beyond the vendor's validation.
- Sterilization is material-specific. Many photopolymers can deform under steam autoclave conditions, so use only vendor-validated methods [Inference: failure depends on material and cycle].
- Printed models supplement, and do not replace, source imaging and clinical judgment.
- Use verification prints, calibration phantoms, or coordinate measurement to document accuracy per workflow.

#### Limitations

- Thin walls, small vessels, and fine trabecular structure may be lost to segmentation resolution and print resolution.
- Soft models are fragile, tear-prone, and can be tacky or degrade over time [Inference].
- Fully cleaning support from small internal lumens can be difficult and can damage thin features.
- Tissue-mimicking realism is approximate and varies by loading mode.

### Prototyping

#### Fidelity Levels

| Level | Goal | Why material jetting helps |
| --- | --- | --- |
| Concept or ideation | Rapid look and feel | Fast iteration without tooling |
| Appearance model | Show color, finish, and texture to stakeholders | Full color, smooth surfaces, transparency |
| Form and fit | Verify assembly and interfaces | Fine tolerances, multiple parts per build |
| Limited function | Test snap fits, buttons, seals, ergonomics | Rubber-like and rigid materials combined |
| Pre-production validation | Support design freeze | Close visual match to injection-molded parts |

#### Distinct Prototyping Advantages

- **Multi-material in one build:** soft-touch grips, rubber seals, and rigid housings can be printed together, which avoids separate molding and assembly for early prototypes.
- **Color and texture:** color-capable systems can map colors and textures onto parts for realistic product appearance without painting.
- **Transparency:** clear parts for lenses, light pipes, and fluid paths can be polished or clear-coated to improve optical clarity [Inference: achievable clarity depends on material and finishing].
- **Assembly in place:** moving assemblies printed together can be separated by support material, which suits hinges and captured parts.
- **Surface quality:** the thin layers and glossy finish options reduce the finishing needed compared with many other AM processes.

#### Surface Finish Modes

Many PolyJet-class systems offer a **glossy** and a **matte** finish mode. Glossy leaves upward-facing surfaces uncovered by support, giving a smooth finish on those faces. Matte covers the whole part with support, giving uniform texture and often better protection for fine features. The choice affects appearance, accuracy near surfaces, and support removal effort. Exact behavior varies by system.

#### Design Guidelines

The values below are representative starting points only [Unverified: confirm against the printer's design guide].

| Parameter | Typical guidance | Reason |
| --- | --- | --- |
| Minimum wall thickness | Roughly 0.6 to 1.0 mm for rigid features | Prevents breakage during cleaning |
| Minimum soft-feature thickness | Thicker than rigid features | Soft parts tear during support removal |
| Clearance for moving parts | Roughly 0.2 to 0.5 mm per side, depending on process | Allows support removal between surfaces |
| Closed cavities | Add drain or access holes | Support trapped inside cannot be removed otherwise |
| Embossed text | Height and width in the range of about 0.5 mm or greater | Legibility after cleaning |
| Orientation | Place critical surfaces consistently, mind print-head travel axes | Slight anisotropy and surface differences by direction [Inference] |

#### Example: Handheld Device Appearance Prototype

A consumer handheld device with a rigid housing, a soft-touch grip, a clear window, and colored branding can be prepared as a multi-part job.

| Part | Material assignment | Finish | Notes |
| --- | --- | --- | --- |
| Housing | Rigid opaque, colored | Glossy | Check wall thickness over bosses |
| Grip overmold | Rubber-like, mid Shore A | Matte | Keep sufficient thickness to avoid tearing |
| Display window | Clear rigid | Glossy, then polish | Orient the optical face upward to reduce support contact |
| Button caps | Rubber-like blended with rigid | Matte | Verify tactile feel against target |
| Logo | Color-mapped texture | Matte | Confirm color profile before printing |

**Workflow**

1. Export each component as a separate mesh, or as a multi-part file carrying color and material.
2. Assign materials and finish modes in the printer software and orient each part.
3. Run a test print of the most critical interface (such as a snap fit) before the full set.
4. Remove support with water jetting, rinse soluble support if applicable, and finish clear parts as needed.
5. Evaluate fit, feel, and color, then feed findings back to CAD.

### Tooling

#### Tooling Categories

| Category | Description | Typical limits |
| --- | --- | --- |
| Jigs, fixtures, and gauges | Assembly aids, checking gauges, holding fixtures | Low load, moderate temperature |
| Soft-contact fixtures | Rigid body with rubber-like contact surfaces that avoid marring | Wear on soft surfaces |
| Master patterns | Patterns for silicone molds and vacuum casting | Surface finish transfers to cast parts |
| Wax-like patterns | Burn-out patterns for investment casting | Needs material validated for clean burn-out |
| Short-run injection mold inserts | Jetted inserts in a metal mold base | Low pressure, low melt temperature, short life |
| Thermoforming molds | Low-temperature forming tools | Material heat and loading limits |
| Overmolding and prototype tooling | Tools for prototype-scale shot counts | Thermal and mechanical limits apply |

#### Fixtures, Gauges, and Soft Contact

Because rigid and rubber-like materials can be combined in one build, a fixture can hold a part with rigid locators and compliant contact pads in a single print. Typical uses are assembly aids, go/no-go gauges, end-of-arm tooling, and inspection holders. The design focus is stiffness under clamping load, wear of soft pads, and chemical or thermal exposure in the workplace.

#### Master Patterns for Casting

Surface quality transfers from master to cast part. Thin layers and glossy surfaces reduce the finishing required. Because jetted photopolymers can inhibit cure in some platinum-cure silicones, cure inhibition is a known risk in some materials [Unverified: material-pair dependent]. Test a small sample, and if needed apply a barrier coating or post-cure the master as the silicone supplier recommends.

#### Wax-Like Patterns for Investment Casting

Wax-like materials printed on MJP-class systems can serve as patterns for jewelry and small precision castings. The pattern is melted or burned out of a ceramic shell. Material choice, support strategy, and burn-out schedule must follow the vendor's validated process for ash-free results.

#### Injection Mold Inserts

Jetted high-temperature or engineering-like photopolymers can serve as inserts in a metal mold frame for prototype or bridge production. Practical constraints:

- **Low thermal conductivity:** polymers conduct heat poorly (on the order of 0.2 W/m·K [Unverified]), so cooling is slow and the mold wall warms during cycling.
- **Limited temperature and pressure:** low-melt-temperature resins and low injection pressures are favored. Polyolefins and TPEs are commonly discussed candidates [Unverified: depends on the insert material and geometry].
- **Short tool life:** wear, erosion, and thermal damage limit shot counts to a small range. Vendors have reported figures from a few tens to roughly a hundred shots for suitable conditions [Unverified: highly condition-dependent].
- **Design adaptations:** generous draft (often 1 to 2° or more), thick insert sections supported by a metal frame, careful gating, venting, and gentle ejection.

**Approximate cooling time** for a slab-like part uses the classical one-dimensional conduction estimate:

$$t_c = \frac{h^2}{\pi^2 \alpha}\ln\left[\frac{4}{\pi}\cdot\frac{T_m - T_w}{T_e - T_w}\right]$$

where $h$ is the part thickness, $\alpha$ is the polymer's thermal diffusivity, $T_m$ is the melt temperature, $T_w$ is the mold wall temperature, and $T_e$ is the target ejection temperature at the part centerline. The formula assumes a constant wall temperature. Polymer inserts insulate and warm during cycling, so real cycle times are typically longer [Inference].

**Example: Cooling Time Estimate**

```python
import math


def cooling_time_s(h_mm, alpha_mm2_s, t_melt, t_wall, t_eject):
    ratio = (4 / math.pi) * (t_melt - t_wall) / (t_eject - t_wall)
    return (h_mm ** 2) / (math.pi ** 2 * alpha_mm2_s) * math.log(ratio)


# Representative polypropylene-like case (illustrative values)
t = cooling_time_s(h_mm=2.0, alpha_mm2_s=0.08, t_melt=220, t_wall=40, t_eject=100)
print(f"Estimated cooling time: {t:.2f} s")
```

**Output**

```plaintext
Estimated cooling time: 6.79 s
```

The result is an idealized lower bound for a metal-like wall temperature. With an insulating jetted insert, plan on a longer cycle and monitor wall temperature.

#### Tooling Decision Flow

```mermaid
flowchart TD
    A["Need a tool, fixture, or mold"] --> B{"Part quantity"}
    B -->|"1 to 10"| C["Direct jetted fixture or gauge"]
    B -->|"10 to a few hundred"| D{"Process type"}
    D -->|"Cast elastomer or resin"| E["Jetted master pattern plus silicone mold"]
    D -->|"Injection molding"| F{"Low melt temperature and low pressure?"}
    F -->|"Yes"| G["Jetted mold insert in metal frame"]
    F -->|"No"| H["Machined aluminum or steel tool"]
    B -->|"Thousands or more"| H
    A --> I{"Metal casting needed?"}
    I -->|"Yes"| J["Wax-like jetted pattern for investment casting"]
```

#### Tooling Risks and Mitigations

| Risk | Cause | Mitigation |
| --- | --- | --- |
| Insert cracking | Brittle photopolymer under clamp or injection load | Metal frame support, thicker sections, lower pressure |
| Heat distortion | Wall temperature exceeds heat deflection temperature | Low-melt resins, longer cooling, temperature monitoring |
| Silicone cure inhibition | Residual uncured resin or photoinitiators | Thorough cleaning, barrier coating, test coupons |
| Surface wear | Abrasive fillers, repeated ejection | Unfilled resins, polish, accept short life |
| Dimensional drift | Moisture, UV, and aging in photopolymer [Inference] | Store protected, re-measure before use |

### Comparison with Other Processes

| Criterion | Material jetting | Vat photopolymerization | Material extrusion | Powder bed fusion (polymer) |
| --- | --- | --- | --- | --- |
| Surface finish | Very smooth, glossy or matte options | Very smooth | Visible layer lines | Grainy, matte |
| Multi-material and color | Strong, within a single build | Limited | Limited, multi-extruder | Limited |
| Soft-rigid combinations | Yes, voxel-level blends | Limited | Possible, multi-head | Limited |
| Mechanical durability | Moderate to low, aging-sensitive | Moderate | Moderate to good | Good |
| Material cost | High | Moderate to high | Low to moderate | Moderate |
| Typical strength | Appearance, anatomy, fixtures, masters | High-detail parts, masters | Functional prototypes, jigs | Functional parts, end use |

Rankings are generalizations and vary by machine and material.

### Quality and Safety Practices

- **Calibration:** run nozzle checks and alignment routines per the manufacturer, since clogged nozzles produce visible defects and dimensional errors.
- **Material handling:** uncured photopolymers can be skin sensitizers. Use gloves and follow the safety data sheet.
- **Support waste:** dispose of support and cleaning waste according to local regulations.
- **Storage:** keep cartridges within shelf life and away from light and heat. Store finished parts away from heat and UV.
- **Documentation:** for anatomical and tooling work, record software versions, material lots, parameters, and validation measurements.

### Common Failure Modes

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Missing fine features | Wall thinner than the process minimum | Thicken, or accept the feature as non-printable |
| Torn soft features | Aggressive support removal | Thicken, reorient, gentler removal |
| Clouded transparent part | Support residue or surface texture | Glossy mode, polish, clear coat |
| Warped part after heat exposure | Exceeded heat deflection temperature | Redesign for lower temperature or change material |
| Mirrored anatomical model | Axis or orientation error in the pipeline | Verify against source image landmarks |
| Fit problems in assemblies | Insufficient clearance or support lock | Increase clearance, add access holes |

**Conclusion**

Material jetting suits anatomical models, appearance and fit prototypes, and short-run tooling because it combines fine detail, color, and rigid-to-soft material gradients in one build. Its limits are material durability, heat resistance, and cost, so it works best for high-value, low-volume, appearance-critical, or patient-specific work. For clinical use, the geometric error budget and the validation and regulatory requirements matter as much as the printer.

**Related Topics**

- Digital materials and voxel-level material blending
- Support removal strategies and post-processing for jetted parts
- DICOM segmentation techniques and AI-assisted segmentation
- Mesh repair, smoothing, and volume-preserving filters
- Point-of-care 3D printing and medical device regulation
- Biocompatible photopolymers and sterilization compatibility
- Silicone molding and vacuum casting from jetted masters
- Investment casting with wax-like patterns
- Rapid injection molding tooling and mold design for short runs
- Nanoparticle jetting for metal and ceramic parts
- Dimensional accuracy, calibration, and metrology of AM parts
- Process comparison for prototyping (vat photopolymerization, extrusion, powder bed fusion)