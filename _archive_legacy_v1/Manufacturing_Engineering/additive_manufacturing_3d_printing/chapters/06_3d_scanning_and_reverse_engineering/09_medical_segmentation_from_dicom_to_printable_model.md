## Medical Segmentation from DICOM to Printable Model


### Overview

Medical segmentation is the process of labeling voxels in a volumetric medical image (CT, CBCT, MRI) as belonging to a specific anatomical structure or pathology, and then converting that labeled region into a closed triangle mesh suitable for additive manufacturing (AM). The result may be an anatomical model for surgical planning or education, a surgical cutting or drilling guide, a phantom, or the geometric starting point for an implant design.

**Refresher: DICOM.** DICOM (Digital Imaging and Communications in Medicine) is the standard container for medical images and metadata. A CT or MRI series is usually stored as one file per slice, with tags giving pixel spacing, slice position, orientation, and intensity rescaling.

**Refresher: Hounsfield units (HU).** CT intensities are reported on the Hounsfield scale, a linear rescaling of X-ray attenuation in which water is about 0 HU and air about -1000 HU; $\mathrm{HU}=1000(\mu-\mu_{water})/(\mu_{water}-\mu_{air})$. Bone is typically hundreds of HU and above, soft tissue tens of HU.

**Key Points**

- The pipeline is: import and validate, preprocess, segment, refine the label map, extract and smooth a surface, repair and prepare the mesh, print, and verify.
- Segmentation is usually the largest source of operator-dependent geometric error in the chain; it must be documented and reviewed.
- Patient data is regulated personal data, and clinical use of printed models may carry device-regulation implications that depend on jurisdiction and intended use.

### End-to-End Workflow

```mermaid
flowchart TD
    A[DICOM series<br/>from PACS or export] --> B[Validate<br/>series UID, spacing, orientation, gaps]
    B --> C[De-identify and archive source]
    C --> D[Preprocess<br/>crop, resample, denoise]
    D --> E[Segment<br/>threshold / seeds / AI / manual]
    E --> F[Refine label map<br/>islands, holes, morphology]
    F --> G[Clinical or expert review]
    G -- revise --> E
    G -- approve --> H[Surface extraction<br/>marching cubes / flying edges]
    H --> I[Smooth and decimate<br/>quantify deviation]
    I --> J[Mesh repair<br/>manifold, thickness, scale check]
    J --> K[Design steps<br/>cut, guide, connectors, hollow]
    K --> L[Print, post-process]
    L --> M[Verify against model<br/>and source anatomy]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 130" width="700" height="130" font-family="sans-serif" font-size="12">
<text x="350" y="18" text-anchor="middle" font-weight="bold">Segmentation to Print Stages (svg_diagram)</text>
<rect x="8" y="45" width="92" height="50" rx="6" fill="#f0e8f8" stroke="#436" />
<text x="54" y="75" text-anchor="middle">DICOM</text>
<rect x="130" y="45" width="92" height="50" rx="6" fill="#f0e8f8" stroke="#436" />
<text x="176" y="75" text-anchor="middle">Segment</text>
<rect x="252" y="45" width="92" height="50" rx="6" fill="#f0e8f8" stroke="#436" />
<text x="298" y="75" text-anchor="middle">Label map</text>
<rect x="374" y="45" width="92" height="50" rx="6" fill="#f0e8f8" stroke="#436" />
<text x="420" y="75" text-anchor="middle">Surface</text>
<rect x="496" y="45" width="92" height="50" rx="6" fill="#f0e8f8" stroke="#436" />
<text x="542" y="75" text-anchor="middle">Mesh prep</text>
<rect x="618" y="45" width="76" height="50" rx="6" fill="#f0e8f8" stroke="#436" />
<text x="656" y="75" text-anchor="middle">Print</text>
<path d="M100 70 H130 M222 70 H252 M344 70 H374 M466 70 H496 M588 70 H618" stroke="#436" stroke-width="2" fill="none" />
</svg>

### Stage 1: Import and Validation

Before segmentation, confirm the dataset is suitable:

| Check | Why it matters | Typical action |
| --- | --- | --- |
| Single series (one SeriesInstanceUID) | Mixed series produce interleaved or duplicated slices | Select one series explicitly |
| Uniform slice spacing | Gaps or overlap distort z-scale | Compute spacing from ImagePositionPatient; resample if irregular |
| Gantry tilt | Skewed grid | Resample using the direction matrix |
| In-plane pixel spacing and slice thickness | Sets achievable resolution | Prefer thin slices (commonly 1 mm or less for bony anatomy; confirm with the clinical protocol) |
| Reconstruction kernel | Sharp kernels preserve bone edges but add noise | Prefer a bone/sharp kernel for bone, smoother for soft tissue |
| Contrast phase | Vessels and organs differ by phase | Confirm arterial/venous/non-contrast phase |
| Metal or motion artifacts | Corrupt surfaces near implants and fillings | Note affected regions for manual correction |
| Patient orientation and laterality | Mirror errors are critical | Verify with a landmark, orientation markers, or report |

**Coordinate systems.** DICOM patient coordinates use LPS (x toward patient left, y toward posterior, z toward superior); many neuroimaging and AI tools use RAS. Converting without care produces mirrored models.

### Stage 2: Preprocessing

- **Cropping** to a region of interest reduces memory and speeds segmentation.
- **Isotropic resampling** converts anisotropic voxels (for example 0.4 x 0.4 x 1.0 mm) to cubic voxels. Use linear or higher-order interpolation for the image and nearest-neighbor interpolation for label maps, so labels remain integers.
- **Denoising** (Gaussian, median, anisotropic diffusion, non-local means) reduces speckle; excessive smoothing blurs thin cortical bone.
- **Windowing** is a display operation and must not be confused with changing the data; segmentation should use the actual HU values.

### Stage 3: Segmentation Methods

| Method | Principle | Best suited for | Limitations |
| --- | --- | --- | --- |
| Global threshold | Select voxels within an intensity range | High-contrast bone, airway (air), contrast-filled vessels | Fails where structures share intensities (e.g., bone against contrast, tumor against organ) |
| Local / adaptive threshold | Threshold varies with neighborhood | Shading, beam-hardening variations | Parameter sensitive |
| Region growing / connected threshold | Expand from seeds while voxels satisfy criteria | Vessels, single connected structures | Leaks through thin or low-contrast boundaries |
| Watershed / Grow-from-seeds | Competing seeds partition the image using gradients | Separating touching structures (e.g., adjacent bones, joint surfaces) | Needs careful seed placement |
| Level sets / active contours | Evolving surface driven by image forces | Smooth organ boundaries | Slower; tuning required |
| Manual and semi-manual (paint, scissors, fill-between-slices) | Operator-defined | Cleanup, thin or ambiguous anatomy | Time-consuming; operator-dependent |
| Atlas / registration based | Warps a labeled template onto the patient | Low-contrast anatomy | Quality depends on registration |
| Deep learning (U-Net family, nnU-Net, MONAI-based models, TotalSegmentator) | Learned voxel classification | Multi-organ and bone segmentation at scale | Requires validation; may fail on atypical anatomy, pathology, implants, or unseen scanners |

#### Thresholding and Partial Volume

A voxel straddling a boundary has an intensity that blends both materials (the partial-volume effect). Placing the threshold midway between the two materials' typical intensities places the surface near the true boundary:

$$T\approx\frac{I_{A}+I_{B}}{2}$$

A higher threshold shrinks the segmented object, and a lower one inflates it. For bone, choosing a threshold using a profile across a thin cortex avoids systematically thinning or thickening it.

| Structure | Approximate HU range for initial threshold (scanner and patient dependent) |
| --- | --- |
| Cortical and dense bone | roughly 250 to 3000 |
| Cancellous bone and thin bone | lower thresholds (roughly 100 to 250) with more soft-tissue leakage |
| Contrast-enhanced vessels (CT angiography) | often 150 to 500, varying with contrast concentration and timing |
| Airway and lung lumen | below roughly -300 (air) |
| Soft-tissue organs | generally need seed, atlas, or AI methods, not threshold alone |

These ranges are starting points [Inference]; verify by inspecting the result in all three orthogonal views. CBCT (cone-beam CT) usually does not provide calibrated HU, so intensity thresholds must be chosen per scan.

#### Deep-Learning Segmentation

Pretrained models can segment many structures automatically. Typical practice:

1. Run the model on the volume (often converted to NIfTI).
2. Import the resulting label map into an editor.
3. Inspect and correct errors manually.
4. Record the model name, version, and settings.

Command-line invocation of one widely used open-source tool looks like this; options and output names vary by version, so check the installed documentation:

```bash
# [Version-dependent] example invocation
TotalSegmentator -i ct.nii.gz -o segmentations --roi_subset femur_left femur_right
```

Automated results are suggestions, not ground truth. Segmentation of pathology, implants, pediatric anatomy, and unusual acquisitions in particular needs expert review.

### Stage 4: Label Map Refinement

After the initial segmentation, apply:

- **Island removal:** keep the largest connected component(s) and delete noise and scanner table fragments.
- **Hole filling:** fill internal cavities that are artifacts (e.g., low-density trabecular regions inside a solid bone mask), but not true cavities such as sinuses or medullary canals unless they are to be printed solid.
- **Morphological operations:** closing (dilate then erode) joins small gaps; opening (erode then dilate) removes thin bridges; dilation or erosion by a margin adds or removes a controlled thickness.
- **Separation of touching structures:** split joints (e.g., femoral head and acetabulum) with seeds, cut planes, or logical subtraction.
- **Smoothing of labels:** median, Gaussian-on-binary-mask followed by re-thresholding, or joint smoothing across multiple labels to avoid gaps between adjacent structures.

Morphological operations change dimensions. A closing by $r$ voxels can bridge gaps of up to about $2r$ voxels, and any dilation/erosion pair should be paired so that net dimension change is understood.

### Example: Threshold-Based Bone Segmentation and Surface Extraction (Python)

```python
import numpy as np
import SimpleITK as sitk
import trimesh
from skimage import measure

# 1. Load a single DICOM series
reader = sitk.ImageSeriesReader()
ids = reader.GetGDCMSeriesIDs("dicom_series")
files = reader.GetGDCMSeriesFileNames("dicom_series", ids[0])   # pick the intended series
reader.SetFileNames(files)
ct = sitk.Cast(reader.Execute(), sitk.sitkFloat32)               # carries spacing, origin, direction

# 2. Resample to isotropic voxels (linear for intensities)
def resample_iso(img, spacing=0.5, interp=sitk.sitkLinear, default=-1024.0):
    old_sp = np.array(img.GetSpacing())
    old_sz = np.array(img.GetSize())
    new_sp = [spacing] * 3
    new_sz = np.ceil(old_sz * old_sp / new_sp).astype(int).tolist()
    return sitk.Resample(img, new_sz, sitk.Transform(), interp,
                         img.GetOrigin(), new_sp, img.GetDirection(),
                         default, img.GetPixelID())

ct = resample_iso(ct, 0.5)

# 3. Threshold (example bone range, HU)
mask = sitk.BinaryThreshold(ct, lowerThreshold=250, upperThreshold=3000,
                            insideValue=1, outsideValue=0)

# 4. Refine: close small gaps, fill holes, keep largest component
mask = sitk.BinaryMorphologicalClosing(mask, [2, 2, 2])
mask = sitk.BinaryFillhole(mask)
cc = sitk.RelabelComponent(sitk.ConnectedComponent(mask), sortByObjectSize=True)
mask = cc == 1                                                   # largest component only

# 5. Smooth the mask (sigma in mm) for a sub-voxel boundary
soft = sitk.SmoothingRecursiveGaussian(sitk.Cast(mask, sitk.sitkFloat32), 0.6)
arr = sitk.GetArrayFromImage(soft)                               # shape (z, y, x)
arr = np.pad(arr, 1, mode="constant", constant_values=0.0)       # close the surface at borders
sp = np.array(ct.GetSpacing())[::-1]                             # (dz, dy, dx)

# 6. Marching cubes at the half level, in millimeters
verts, faces, _, _ = measure.marching_cubes(arr, level=0.5, spacing=tuple(sp))
verts -= sp                                                      # undo the 1-voxel pad offset

# 7. Convert (z,y,x) mm -> physical (LPS) coordinates using origin and direction
verts_xyz = verts[:, ::-1]
D = np.array(ct.GetDirection()).reshape(3, 3)
verts_phys = np.array(ct.GetOrigin()) + verts_xyz @ D.T
faces = faces[:, ::-1]                                           # axis reversal flips winding

# 8. Smooth with Taubin filtering (limits shrinkage), validate, export
mesh = trimesh.Trimesh(verts_phys, faces, process=True)
trimesh.smoothing.filter_taubin(mesh, lamb=0.5, nu=0.53, iterations=10)
mesh.fix_normals()

voxel_volume = float(mask_vox := sitk.GetArrayFromImage(mask).sum()) * float(np.prod(sp))
print("watertight:", mesh.is_watertight)
print("mesh volume (mm^3):", round(mesh.volume, 1), "| voxel volume (mm^3):", round(voxel_volume, 1))
print("extents (mm):", mesh.extents.round(1).tolist())
mesh.export("bone.stl")
```

**Output** (illustrative; values depend on the dataset)



```
watertight: True
mesh volume (mm^3): <value> | voxel volume (mm^3): <similar value>
extents (mm): [<x>, <y>, <z>]
```

**Key Points**

- Comparing mesh volume against the voxel-count volume ($V=N\,\Delta x\,\Delta y\,\Delta z$) is a quick check that smoothing and surface extraction have not significantly shrunk or inflated the model; small differences are expected from sub-voxel boundaries.
- STL files have no units; the mesh here is in millimeters in LPS patient coordinates. Some printing software expects the model to be recentered near the origin.
- API names and behavior of SimpleITK, scikit-image, and trimesh vary by version; verify against installed documentation.

### Surface Extraction and Smoothing

**Marching cubes** (or the similar flying-edges algorithm) places triangles on the isosurface of a scalar field by classifying voxel corners relative to an isovalue. Binary masks give stair-stepped surfaces, so common practice is to smooth the mask or use the grayscale volume with the isovalue set near the boundary intensity.

**Mesh smoothing.** Plain Laplacian smoothing moves each vertex toward the average of its neighbors:

$$\mathbf{x}_i'=\mathbf{x}_i+\lambda\,L(\mathbf{x}_i)$$

and causes shrinkage. **Taubin smoothing** alternates a shrinking step ($\lambda>0$) and an inflating step ($\mu<-\lambda$), with pass-band frequency

$$k_{PB}=\frac{1}{\lambda}+\frac{1}{\mu}$$

commonly chosen around 0.1, preserving volume better. Excessive smoothing removes thin features (cortical bone, small vessels, foramina), so deviation from the unsmoothed isosurface should be measured.

**Decimation** by quadric edge collapse reduces triangle count with a bounded geometric error; set the target error below the intended accuracy.

### Anatomy-Specific Considerations

| Anatomy | Typical approach | Notes |
| --- | --- | --- |
| Skull, facial bones, mandible | Threshold, then separate teeth, cervical vertebrae, and artifacts | Thin walls (orbital floor, sinus walls) may vanish or perforate; dental metal causes streaks |
| Long bones, pelvis | Threshold plus seed-based separation of joints | Joint spaces are narrow; separation often needs manual work |
| Spine | Grow-from-seeds per vertebra | Intervertebral discs and osteoporotic bone have low contrast |
| Vessels (CT angiography) | Contrast-range threshold, region growing, vesselness filters | Calcifications and stents differ in intensity; small branches fall below voxel resolution |
| Airway | Air threshold with seed in the trachea | Wall is thin; model often represents the lumen as a hollow tube or inverse mold |
| Solid organs and tumors | AI/atlas segmentation with expert review | Contrast phase and pathology change appearance; boundaries are ambiguous |
| Dental (CBCT) | Per-scan thresholds, tooth separation | Scatter and metal artifacts; HU not calibrated |
| MRI-based structures | Seed, atlas, or AI methods | Intensities are not standardized and do not map to density; inhomogeneity (bias field) correction is typically needed |

### Interactive Tooling

3D Slicer's Segment Editor provides threshold, grow-from-seeds, paint, scissors, islands, smoothing, margin, hollow, logical operators, and mask-volume effects, and exports segmentations as closed-surface models. Other tools include InVesalius, ITK-SNAP, MONAI-based frameworks, and commercial packages used in regulated clinical workflows (feature sets and certifications vary by product and version).

### Mesh Preparation for Printing

- **Repair:** remove non-manifold edges, self-intersections, and floating fragments; close holes.
- **Wall thickness analysis:** thin anatomy may be thinner than the printable minimum (about one nozzle width or a process-dependent resin/powder limit). Decide explicitly whether to thicken (changes geometry) or preserve anatomical thickness.
- **Hollowing and drainage:** hollow large solids to save material; add drain holes for resin and powder removal.
- **Splitting:** divide large models along planes and add alignment pins or keyed joints; consider clearances.
- **Surgical guides and cutting jigs:** created by offsetting the segmented surface inward or outward, adding thickness and drill sleeves with CAD operations; clearance and fit tolerances matter.
- **Multi-material or multi-color:** export each label as a separate mesh or a 3MF with assigned materials (bone, vessels, tumor, organ).
- **Orientation and supports:** place diagnostically critical surfaces away from support contact; consider layer-line direction relative to fine anatomical detail.
- **Material and sterility:** biocompatibility, sterilization compatibility, and material properties depend on the process and are product- and regulation-specific.

### Validation and Quality Assurance

#### Segmentation Agreement Metrics

For a segmentation $A$ compared with a reference $B$:

$$\text{Dice}=\frac{2|A\cap B|}{|A|+|B|}, \qquad \text{IoU}=\frac{|A\cap B|}{|A\cup B|}$$

The **Hausdorff distance** is the maximum distance from a point in one surface to the nearest point in the other:

$$d_H(A,B)=\max\left\{\sup_{a\in A}\inf_{b\in B}\|a-b\|,\ \sup_{b\in B}\inf_{a\in A}\|a-b\|\right\}$$

and the 95th-percentile version (HD95) reduces sensitivity to outliers. High Dice does not guarantee small boundary error on thin structures, so surface-distance metrics are reported alongside overlap metrics.

#### Error Budget

The geometric error of the final printed model combines contributions that, if independent, add approximately in quadrature:

$$\sigma_{total}=\sqrt{\sigma_{scan}^2+\sigma_{seg}^2+\sigma_{mesh}^2+\sigma_{print}^2}$$

Reported accuracies for patient-specific models vary widely among studies, scanners, and methods, so [Unverified] any literature value should not be assumed for a given workflow; validate with a phantom of known dimensions or by measuring the printed model against the source images.

#### QA Checklist

- Series and patient identity confirmed; laterality verified.
- Thresholds, tools, and software versions recorded.
- Segmentation reviewed in axial, coronal, and sagittal views by a qualified person.
- Mesh volume and key measurements compared against image-based measurements.
- Smoothing/decimation deviation measured.
- Printed model measured (calipers or scanning) and compared with the digital model.

### Data Governance, Privacy, and Regulation

- **De-identification:** remove patient name, ID, birth date, accession numbers, and burned-in annotations from DICOM before sharing or storing outside the clinical system. A 3D rendering of the head or face can itself be identifying, so defacing may be considered depending on policy [Inference].
- **Privacy law:** frameworks such as HIPAA and GDPR, plus institutional policy, govern storage, transfer, and use.
- **Regulatory status:** whether a printed model, guide, or implant is regulated as a medical device depends on jurisdiction, intended use, and whether it is made in a hospital or by an external manufacturer. Guidance evolves, so confirm current requirements with the relevant regulator and the institution's quality system.
- **Traceability:** record source series UID, software versions, segmentation parameters, reviewer, and approval.
- **Intended-use limits:** models for education and planning are different from models used to guide intraoperative decisions; verification rigor should reflect the risk.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Mixing LPS and RAS | Mirrored (left/right swapped) anatomy | Check laterality against a landmark |
| Assuming SliceThickness equals slice spacing | Wrong z-scale | Compute spacing from slice positions |
| One global threshold for everything | Missing thin bone or inflated dense regions | Inspect in 3 views; use local methods and manual correction |
| Interpolating label maps with linear interpolation | Non-integer or corrupted labels | Use nearest-neighbor for labels |
| Over-smoothing | Lost foramina, thin walls, small vessels | Measure deviation; limit iterations |
| Accepting AI output without review | Undetected failures on atypical cases | Expert review and documented correction |
| Ignoring metal artifacts | Spurious surfaces or holes | Manual correction, artifact-reduction reconstructions, or note limitation |
| Missing surface closure at volume edges | Open mesh, slicer errors | Pad volume before surface extraction or cap cuts |
| Sharing raw DICOM | Privacy breach | De-identify first |
| Skipping physical verification | Unknown accuracy | Measure printed model against digital model |

**Conclusion**

Converting DICOM data into a printable anatomical model is a controlled chain of decisions: validate and orient the data, choose a segmentation method suited to the tissue and contrast, refine and review the label map, extract and smooth a surface without losing clinically relevant detail, and verify the result against measurements. The technical choices (threshold, smoothing, thickening) directly alter geometry, so they must be recorded and justified. Tool behavior, accuracy figures, and regulatory expectations vary by software version, scanner, and jurisdiction.

**Related Topics**

- Computed tomography physics, reconstruction kernels, and artifacts
- MRI segmentation and bias-field correction
- Deep-learning segmentation: training, validation, and failure analysis
- Image registration and multi-modal fusion (CT/MRI, pre-/post-operative)
- Surgical guide and patient-specific implant design in CAD
- Mesh repair, remeshing, and Boolean operations on anatomical meshes
- Multi-material and color printing of anatomical models
- Medical 3D printing quality systems, validation, and regulatory pathways