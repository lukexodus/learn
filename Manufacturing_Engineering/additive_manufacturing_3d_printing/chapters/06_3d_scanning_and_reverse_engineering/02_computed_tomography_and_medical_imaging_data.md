## Computed Tomography and Medical Imaging Data


### Overview

Computed tomography (CT) reconstructs cross-sectional (tomographic) images of an object from many X-ray projections taken at different angles. In additive manufacturing (AM) it serves two roles:

1. **Medical imaging to physical part.** Clinical CT, cone-beam CT (CBCT), and sometimes MRI data become patient-specific anatomical models, surgical guides, implants, prostheses, and bioprinting scaffolds.
2. **Industrial reverse engineering and inspection.** Micro-CT and industrial CT digitize internal and external geometry, including features that optical scanners cannot reach. Typical uses are as-built versus CAD comparison, porosity analysis, and lattice verification.

Both roles share one pipeline: acquire volumetric data, reconstruct it, segment the region of interest, extract a surface mesh, repair and refine the mesh, and then print or design from it.

**Key Points**

- CT produces a 3D scalar field of X-ray attenuation, not a surface. A surface must be derived by segmentation and iso-surface extraction.
- Medical data is stored mainly as DICOM (Digital Imaging and Communications in Medicine). Research and processing workflows often convert it to NIfTI, NRRD, or MetaImage.
- Voxel size, slice thickness, reconstruction kernel, and artifacts bound the achievable geometric accuracy of a printed model.
- Patient data is regulated personal health information. Head CT volumes can be rendered into recognizable faces and must be treated as identifiable.

### Pipeline

```mermaid
flowchart TD
    A["Patient or Object Scan"] --> B["Raw Projections / Sinogram"]
    B --> C["Reconstruction: FBP or Iterative"]
    C --> D["DICOM Series / Volume"]
    D --> E["Preprocess: HU Conversion, Resample, Denoise"]
    E --> F["Segmentation: Threshold, Region Growing, AI"]
    F --> G["Label Map / Binary Mask"]
    G --> H["Surface Extraction: Marching Cubes"]
    H --> I["Mesh Repair, Smoothing, Decimation"]
    I --> J{"Design Step Needed?"}
    J -->|"Guide / Implant"| K["CAD: Boolean, Offset, Features"]
    J -->|"Anatomical Model"| L["Slice and Print Preparation"]
    K --> L
    L --> M["Print and Post-Process"]
    M --> N["Validation: Measure vs Source Data"]
```

### Physics of CT

#### X-ray Attenuation

For a monoenergetic beam through a homogeneous material, intensity follows the Beer–Lambert law:

$$I = I_0 e^{-\mu x}$$

where $I_0$ is the incident intensity, $\mu$ the linear attenuation coefficient, and $x$ the path length. For heterogeneous objects along a ray $L$:

$$p = -\ln\frac{I}{I_0} = \int_L \mu(s)\,ds$$

Each detector reading yields one line integral $p$ of the attenuation field. CT reconstruction inverts a large set of such line integrals.

#### Interaction Mechanisms

- **Photoelectric absorption** depends strongly on atomic number (roughly $Z^3$ to $Z^4$) and falls steeply with photon energy. It dominates contrast for bone, contrast agents, and metals at diagnostic energies.
- **Compton scattering** depends mainly on electron density and dominates at higher energies in soft tissue.
- **Polychromatic spectra.** Real tubes (typically 80–140 kVp for clinical CT) emit a spectrum. Low-energy photons are absorbed preferentially, so the beam "hardens" as it traverses the object. This causes beam-hardening artifacts.

#### Hounsfield Units

Clinical CT normalizes attenuation to the Hounsfield Unit (HU) scale, anchored to water and air:

$$HU = 1000 \times \frac{\mu - \mu_{water}}{\mu_{water} - \mu_{air}}$$

So water is 0 HU and air is approximately −1000 HU. HU values are scanner-, kVp-, and kernel-dependent, so thresholds are guidelines rather than constants.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" role="img" aria-label="Hounsfield Unit scale">
<rect x="0" y="0" width="800" height="270" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Hounsfield Unit Scale (svg_diagram)</text>
<rect x="58" y="100" width="72" height="30" fill="#9ecae1" stroke="#333333" />
<rect x="198" y="100" width="11" height="30" fill="#fdd49e" stroke="#333333" />
<rect x="223.6" y="100" width="10.8" height="30" fill="#fc9272" stroke="#333333" />
<rect x="238" y="100" width="36" height="30" fill="#d9d9d9" stroke="#333333" />
<rect x="310" y="100" width="252" height="30" fill="#525252" stroke="#333333" />
<rect x="652" y="100" width="108" height="30" fill="#bd0026" stroke="#333333" />
<line x1="40" y1="95" x2="40" y2="135" stroke="#333333" stroke-width="2" />
<line x1="220" y1="95" x2="220" y2="135" stroke="#333333" stroke-width="2" />
<line x1="40" y1="160" x2="760" y2="160" stroke="#111111" stroke-width="1.5" />
<line x1="40" y1="155" x2="40" y2="165" stroke="#111111" />
<line x1="220" y1="155" x2="220" y2="165" stroke="#111111" />
<line x1="400" y1="155" x2="400" y2="165" stroke="#111111" />
<line x1="580" y1="155" x2="580" y2="165" stroke="#111111" />
<line x1="760" y1="155" x2="760" y2="165" stroke="#111111" />
<text x="40" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">-1000</text>
<text x="220" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">0</text>
<text x="400" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1000</text>
<text x="580" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">2000</text>
<text x="760" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">3000 HU</text>
<text x="40" y="90" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Air</text>
<text x="94" y="90" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Lung</text>
<line x1="204" y1="100" x2="204" y2="66" stroke="#555555" />
<text x="204" y="60" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Fat</text>
<line x1="229" y1="100" x2="229" y2="46" stroke="#555555" />
<text x="236" y="44" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Soft tissue</text>
<line x1="220" y1="130" x2="220" y2="198" stroke="#555555" />
<text x="216" y="208" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">Water</text>
<line x1="256" y1="130" x2="256" y2="228" stroke="#555555" />
<text x="262" y="236" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Cancellous bone</text>
<text x="436" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#ffffff">Cortical bone</text>
<text x="760" y="90" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">Metal / implants</text>
<text x="400" y="260" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Approximate typical ranges; actual values vary with scanner, kVp, kernel, and patient.</text>
</svg>

**Typical HU Ranges (approximate; vary with scanner, kVp, and reconstruction kernel)**

| Material / Tissue | Approximate HU |
| --- | --- |
| Air | −1000 |
| Lung parenchyma | −900 to −500 |
| Fat | −120 to −60 |
| Water | 0 |
| Blood / soft tissue | +20 to +80 |
| Cancellous bone | +100 to +300 |
| Cortical bone | +500 to +1900 |
| Dense metal (implants) | > +2500; often saturates near the 12-bit upper limit of +3071 |

### Scanner Architectures and Modalities

#### CT Architectures

| Type | Geometry | Typical Use in AM Workflows |
| --- | --- | --- |
| Multidetector CT (MDCT) | Fan or narrow cone beam, rotating gantry, helical or axial scanning | Clinical bone and soft-tissue models |
| Cone-beam CT (CBCT) | Full cone beam, flat-panel detector, single rotation | Dental, maxillofacial, intraoperative C-arm |
| Micro-CT | Cone beam, microfocus source, sample rotation | Small specimens, scaffolds, AM part inspection (voxel roughly 1–100 µm) |
| Industrial CT | Higher kV or linear accelerator sources, turntable | Metal AM parts, assemblies, larger components |
| Dual-energy / spectral CT | Two spectra or energy-resolving detectors | Material discrimination, metal artifact reduction |
| Photon-counting CT | Energy-resolving direct-conversion detectors | Higher spatial resolution, spectral data (first clinical systems cleared in 2021) |

**Helical pitch** is defined as:

$$p = \frac{\text{table feed per rotation}}{\text{total collimation width}}$$

Higher pitch speeds up scanning but increases interpolation artifacts and effective slice broadening.

#### Other Imaging Modalities Used for Model Generation

- **MRI** gives excellent soft-tissue contrast but no HU calibration and weaker bone contrast. It is often segmented semi-manually and used for organs, tumors, vessels, and cartilage. Geometric distortion and bias fields must be considered.
- **CBCT** gray values are typically not calibrated to HU (device-dependent), so fixed HU thresholds are unreliable. Scan-specific thresholds are used instead.
- **3D ultrasound** and **PET/SPECT** are mostly used for registration or functional overlay. They are rarely the primary geometry source.
- **Multimodal fusion** registers CT (bone) with MRI (soft tissue) to build composite models.

### Image Reconstruction

#### Radon Transform and Sinograms

For a 2D attenuation map $f(x,y)$, the parallel-beam projection at angle $\theta$ and detector coordinate $s$ is the Radon transform:

$$p(\theta,s) = \iint f(x,y)\,\delta(x\cos\theta + y\sin\theta - s)\,dx\,dy$$

Stacking $p(\theta,s)$ over all angles yields the sinogram. A point in the object traces a sinusoid in it.

#### Fourier Slice Theorem

The 1D Fourier transform of a projection at angle $\theta$ equals a radial slice through the 2D Fourier transform of $f$ at the same angle. This justifies filtered back-projection.

#### Filtered Back-Projection (FBP)

$$f(x,y) = \int_0^{\pi} \left(p(\theta,\cdot) * h\right)(x\cos\theta + y\sin\theta)\,d\theta$$

where $h$ is the ramp filter (frequency response $|\omega|$), usually apodized by a window (Shepp–Logan, Hann, and others). The window defines the **reconstruction kernel**: sharp (bone) kernels preserve edges but amplify noise, while soft kernels smooth noise but blur edges.

For cone-beam geometries, the **FDK algorithm** (Feldkamp–Davis–Kress) is the standard approximate analytic method.

#### Iterative and Learning-Based Reconstruction

- **Statistical / model-based iterative reconstruction (MBIR)** models noise and system physics. It reduces dose and noise at the cost of compute time. Vendor implementations vary and behavior may differ between vendors.
- **Deep-learning reconstruction** uses trained networks for denoising or reconstruction. Texture and fine-detail fidelity can differ from FBP. For AM, always verify dimensional accuracy against phantoms or reference measurements.

#### Resolution and Noise

- Spatial resolution depends on focal spot size, detector pitch, geometric magnification, kernel, and voxel size.
- Rule of thumb: a feature must span roughly 2–3 voxels to be reliably resolved and segmented.
- Quantum noise scales roughly as $\sigma \propto 1/\sqrt{\text{dose}}$ and as $1/\sqrt{\text{slice thickness}}$. Thinner slices and lower dose both increase noise.

### Medical Imaging Data Formats

#### DICOM

DICOM is the universal standard for storing and transmitting medical images. Each file consists of a metadata header (data elements identified by `(group,element)` tags) and the pixel data (tag `(7FE0,0010)`).

**Hierarchy**



```
Patient
└── Study            (StudyInstanceUID  0020,000D)
    └── Series       (SeriesInstanceUID 0020,000E)
        └── Instance (SOPInstanceUID    0008,0018)  -> one slice (or one multi-frame file)
```

**Tags Critical for 3D Reconstruction**

| Tag | Name | Purpose |
| --- | --- | --- |
| (0008,0060) | Modality | `CT`, `MR`, and so on |
| (0020,0032) | ImagePositionPatient | Position of the first voxel (top-left) of the slice, in mm, patient coordinates |
| (0020,0037) | ImageOrientationPatient | Row and column direction cosines (6 values) |
| (0028,0030) | PixelSpacing | In-plane spacing: row spacing, then column spacing (mm) |
| (0018,0050) | SliceThickness | Nominal reconstructed thickness |
| (0018,0088) | SpacingBetweenSlices | Center-to-center spacing (may be absent) |
| (0028,1052) / (0028,1053) | RescaleIntercept / RescaleSlope | Convert stored values to HU |
| (0028,0100) / (0028,0101) / (0028,0103) | BitsAllocated / BitsStored / PixelRepresentation | Storage format and signedness |
| (0018,1120) | GantryDetectorTilt | Tilt angle (requires correction) |
| (0018,1210) | ConvolutionKernel | Reconstruction kernel name |
| (0018,0060) / (0018,1151) | KVP / XRayTubeCurrent | Acquisition parameters |
| (0002,0010) | TransferSyntaxUID | Encoding (uncompressed, JPEG, JPEG 2000, and others) |

**Conversion to HU**

$$HU = \text{StoredValue} \times \text{RescaleSlope} + \text{RescaleIntercept}$$

**Slice Ordering**

Do not rely on `InstanceNumber` or filename order. The robust method is to compute the slice normal as the cross product of the row and column direction cosines. Then sort slices by the dot product of `ImagePositionPatient` with that normal.

**Patient Coordinate System**

DICOM uses LPS+ (x increases toward the patient's Left, y toward Posterior, z toward Superior). Many tools (for example NIfTI-based software and 3D Slicer's display) use RAS+. Converting between them flips the sign of x and y. Incorrect handling can mirror a model, which is a patient-safety issue for laterality-sensitive guides and implants.

#### Common Volume and Mesh Formats

| Format | Extension | Notes |
| --- | --- | --- |
| DICOM | `.dcm` | Clinical source; one file per slice or enhanced multi-frame; full metadata |
| NIfTI | `.nii`, `.nii.gz` | Single-file volume with affine (sform/qform); common in neuroimaging and AI |
| NRRD | `.nrrd`, `.nhdr` | Flexible header; 3D Slicer native; stores space directions and origin |
| MetaImage | `.mha`, `.mhd` + `.raw` | ITK/SimpleITK native |
| TIFF stack | `.tif` | Frequent for micro-CT; spacing stored separately or in a sidecar |
| Vendor volumes | `.vgi`/`.vol`, others | Industrial CT software; often header plus raw binary |
| STL | `.stl` | Triangle soup, no units, no color; universal printer input |
| OBJ / PLY | `.obj`, `.ply` | Meshes with optional color or texture |
| 3MF | `.3mf` | Units, multi-material, color, and metadata; modern AM exchange format |
| DICOM Encapsulated STL/OBJ/MTL | `.dcm` | Allows meshes to be stored in PACS alongside source imaging |

STL (stereolithography) format stores a surface as a list of triangles with facet normals and defines no length units, so the unit (conventionally millimeters) must be agreed upon downstream.

#### Voxel Geometry Concepts

- **Voxel spacing** $(\Delta x,\Delta y,\Delta z)$ is typically anisotropic: in-plane around 0.3–0.9 mm, slice thickness around 0.5–5 mm.
- **Anisotropy** causes stair-stepping along $z$. Resampling to isotropic voxels (for example with B-spline or windowed-sinc interpolation) before segmentation can improve surface quality, but it does not add real information.
- **Field of view (FOV)** controls in-plane pixel size: $\Delta x = \text{FOV}/N$ for an $N\times N$ matrix.
- **Gantry tilt** produces sheared stacks and must be corrected by resampling.
- **Slice overlap and gaps** (SpacingBetweenSlices differing from SliceThickness) must be computed from actual positions.

### From CT Data to a Printable Model

#### Acquisition Recommendations for AM

- Prefer slice thickness of 1 mm or less for general bone models, and 0.625 mm or less for thin structures (orbital floor, inner ear, cranial sutures, fine vasculature).
- Use isotropic or near-isotropic reconstruction and a bone or sharp kernel for osseous anatomy.
- Reduce metal artifact with metal artifact reduction (MAR) algorithms or dual-energy reconstruction where available.
- Keep the patient immobile and the gantry tilt at zero.
- Export the full DICOM series without lossy compression whenever possible.

#### Windowing and Preprocessing

- **Window level / width** affects only display, not the underlying data. Segmentation must operate on HU values, not on windowed screenshots.
- Optional denoising uses median, anisotropic diffusion, non-local means, or Gaussian filtering. Over-smoothing shifts thin boundaries.
- Crop to the region of interest to reduce memory and processing time.

#### Segmentation

| Method | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Global thresholding | Voxels within an HU range are foreground | Fast, simple, good for bone | Fails with low density bone, partial volume, and metal artifacts |
| Otsu / multi-Otsu | Automatic threshold from histogram | Reproducible | Assumes bimodal histogram |
| Region growing | Expands from seed points by similarity | Isolates connected structures | Leaks through thin or low-contrast boundaries |
| Watershed | Floods gradient magnitude from markers | Separates touching structures | Over-segmentation without markers |
| Active contours / level sets | Evolving curves minimize energy | Smooth boundaries | Parameter-sensitive |
| Graph cut / random walker | Optimization on voxel graph | Handles weak edges | Needs user seeds |
| Atlas-based | Registers labeled atlas to patient | Works without strong contrast | Registration errors, anatomical variation |
| Deep learning (U-Net, nnU-Net, and others) | Trained networks predict labels | High automation, robust on common anatomy | Requires validation; failures on unusual anatomy or protocols |

**Practical notes**

- Bone presets in clinical software commonly start near 200–300 HU for the lower threshold. The correct value depends on scanner, kernel, bone density, and the desired boundary, so inspect and adjust it per case.
- Under the **half-maximum principle**, the boundary of an object is best placed at the iso-value midway between the two adjacent materials' HU values (for example, between cortical bone and surrounding soft tissue). Industrial metrology applies this as the ISO50 surface determination.
- **Partial volume effect.** A voxel containing both bone and soft tissue has an intermediate HU, so the threshold determines whether thin plates (orbital walls, scapula, cortical shells) appear thicker, thinner, or perforated.
- **Morphological operations** (opening, closing, fill-holes, island removal by size) clean masks. Keep kernel radii below the smallest feature size to avoid altering geometry.
- Open-source deep-learning tools can segment many anatomical structures from CT automatically (for example TotalSegmentator, which covers over 100 structures, and frameworks such as nnU-Net and MONAI). Their output must be reviewed by a qualified person before clinical use.

**Segmentation Accuracy Metrics**

Dice similarity coefficient:

$$DSC = \frac{2\,|A \cap B|}{|A| + |B|}$$

Hausdorff distance:

$$d_H(A,B) = \max\left\{\sup_{a\in A}\inf_{b\in B} d(a,b),\ \sup_{b\in B}\inf_{a\in A} d(a,b)\right\}$$

DSC measures volumetric overlap. $d_H$ (and its 95th percentile variant) measures worst-case surface deviation, which matters more for fit-critical parts.

#### Surface Extraction with Marching Cubes

Marching cubes (Lorensen and Cline, 1987) visits each cube formed by 8 neighboring voxel centers. It classifies corners as inside or outside an iso-value $T$, which gives 256 cases that reduce to 15 unique configurations by symmetry. Surface vertices are placed on cube edges by linear interpolation:

$$\mathbf{v} = \mathbf{p}_1 + \frac{T - f_1}{f_2 - f_1}\,(\mathbf{p}_2 - \mathbf{p}_1)$$

where $f_1,f_2$ are the scalar values at edge endpoints $\mathbf{p}_1,\mathbf{p}_2$.

- Sub-voxel placement works on the raw grayscale volume. Extracting from a binary mask yields stair-stepped surfaces, so smoothing or Gaussian pre-blurring of the mask is typical.
- Variants include marching tetrahedra, dual contouring, and flying edges (a faster, parallel-friendly variant used in VTK).
- Pad the volume with background voxels before extraction so that structures touching the volume boundary produce closed surfaces.

#### Mesh Post-Processing

1. **Keep relevant components.** Remove floating fragments (noise islands, scanner table, headrest) by retaining the largest connected component(s).
2. **Smooth.** Prefer volume-preserving methods such as Taubin smoothing. Plain Laplacian smoothing shrinks the model.
3. **Decimate.** Quadric edge collapse reduces triangle count. Keep the geometric error tolerance below the voxel size.
4. **Repair.** Fix non-manifold edges, holes, self-intersections, inverted normals, and duplicate vertices so the mesh is watertight and manifold.
5. **Design operations.** Booleans, offsets (for implant thickness or guide clearance), hollowing, lattice infill, and connectors (modular sections for large models) are carried out in CAD or mesh-editing tools.
6. **Scale and units check.** Confirm the exported mesh is in millimeters and 1:1. Verify with a known anatomical or reference dimension.
7. **Printability analysis.** Check minimum wall thickness, support strategy, orientation, and build volume for the chosen process.

### Software Ecosystem

| Tool | Type | Notes |
| --- | --- | --- |
| 3D Slicer | Open source | DICOM import, Segment Editor, volume rendering, export to STL/OBJ; extensible |
| InVesalius | Open source | Designed for CT/MRI to 3D model workflows |
| ITK-SNAP | Open source | Semi-automatic and manual segmentation |
| Horos / OsiriX | Viewers | DICOM viewing and basic 3D reconstruction (usage restrictions vary by edition) |
| Fiji / ImageJ | Open source | Micro-CT and TIFF-stack analysis |
| Mimics, Simpleware, and similar | Commercial | Regulated-workflow tooling, advanced segmentation and design modules |
| MeshLab, Blender, Meshmixer-type tools | Mesh editing | Cleanup, sculpting, decimation, repair |
| VTK, ITK, SimpleITK | Libraries | Programmatic pipelines |
| pydicom, nibabel | Python | DICOM and NIfTI I/O |
| scikit-image, trimesh | Python | Marching cubes, mesh operations, STL export |

**Example: 3D Slicer Workflow**

1. Import the DICOM folder via the DICOM module, then load the CT series.
2. Open the Segment Editor and create a segment for the target anatomy.
3. Apply **Threshold** with an HU range (for example, lower bound near the cortical bone boundary and upper bound at the maximum).
4. Use **Islands** (keep largest island) and **Scissors** to remove the table, fixtures, or unrelated anatomy.
5. Apply **Smoothing** (median or closing) and **Hollow / Margin** only when the design requires it.
6. Show the result in 3D and inspect against the slice views for missed thin bone or over-thick walls.
7. Export via the Segmentations module (export to files) as STL, then import into a slicer for print preparation.

### Programmatic Example

**Example**

The following Python script loads a CT DICOM series, converts it to HU, thresholds bone, extracts a surface with marching cubes, cleans it, and exports an STL in millimeters.

```python
import numpy as np
import pydicom
from pathlib import Path
from scipy import ndimage as ndi
from skimage import measure
import trimesh

def load_ct_series(folder):
    """Read a CT series, sort by slice position, return HU volume and spacing."""
    datasets = []
    for p in Path(folder).glob("*.dcm"):
        ds = pydicom.dcmread(p)
        if hasattr(ds, "ImagePositionPatient") and hasattr(ds, "PixelData"):
            datasets.append(ds)
    if not datasets:
        raise ValueError("No usable image slices found")

    iop = np.array(datasets[0].ImageOrientationPatient, dtype=float)
    normal = np.cross(iop[:3], iop[3:])
    datasets.sort(key=lambda d: float(np.dot(np.array(d.ImagePositionPatient, float), normal)))

    slices = []
    for d in datasets:
        arr = d.pixel_array.astype(np.float32)
        slope = float(getattr(d, "RescaleSlope", 1.0))
        intercept = float(getattr(d, "RescaleIntercept", 0.0))
        slices.append(arr * slope + intercept)
    volume = np.stack(slices, axis=0)  # shape (z, y, x), values in HU

    positions = np.array([np.dot(np.array(d.ImagePositionPatient, float), normal)
                          for d in datasets])
    dz = float(np.mean(np.abs(np.diff(positions)))) if len(positions) > 1 else float(datasets[0].SliceThickness)
    dy, dx = [float(v) for v in datasets[0].PixelSpacing]  # row spacing, column spacing
    return volume, (dz, dy, dx)

volume, spacing = load_ct_series("ct_series/")
print("Shape (z,y,x):", volume.shape, "Spacing (mm):", spacing)

# Threshold bone (value is scan-dependent; tune per dataset)
mask = volume >= 250

# Clean the mask: remove small islands, keep the largest component
labels, n = ndi.label(mask)
if n > 0:
    sizes = ndi.sum(mask, labels, index=range(1, n + 1))
    mask = labels == (1 + int(np.argmax(sizes)))
mask = ndi.binary_closing(mask, iterations=1)
mask = ndi.binary_fill_holes(mask)

# Pad so the surface closes at the volume border, soften the binary edge
padded = np.pad(mask.astype(np.float32), 1, mode="constant", constant_values=0)
padded = ndi.gaussian_filter(padded, sigma=0.8)

verts, faces, normals, _ = measure.marching_cubes(padded, level=0.5, spacing=spacing)

# (z,y,x) -> (x,y,z); this axis swap is a reflection, so flip face winding
mesh = trimesh.Trimesh(vertices=verts[:, ::-1], faces=faces[:, ::-1], process=True)

# Volume-preserving smoothing, then keep the largest connected piece
trimesh.smoothing.filter_taubin(mesh, iterations=15)
parts = mesh.split(only_watertight=False)
mesh = max(parts, key=lambda m: len(m.faces))

print("Watertight:", mesh.is_watertight, "| Volume (mm^3):", round(mesh.volume, 1))
mesh.export("bone_model.stl")
```

**Output**

Illustrative console output (values depend on the dataset):



```
Shape (z,y,x): (312, 512, 512) Spacing (mm): (0.625, 0.488, 0.488)
Watertight: True | Volume (mm^3): 412873.4
```

**Notes**

- The script does not undo gantry tilt and assumes a regular slice grid.
- The exported coordinates are relative to the padded array origin. Add the `ImagePositionPatient` origin, and handle LPS-to-RAS conversion, when the model must be registered to patient or tracking coordinates.
- Behavior of library functions (for example the `trimesh` smoothing API) may vary by version.

**Example: SimpleITK Alternative**

SimpleITK handles series sorting, spacing, origin, and direction automatically and preserves the geometric metadata.

```python
import SimpleITK as sitk

reader = sitk.ImageSeriesReader()
reader.SetFileNames(reader.GetGDCMSeriesFileNames("ct_series/"))
img = reader.Execute()                      # HU values, with spacing/origin/direction

bone = sitk.BinaryThreshold(img, lowerThreshold=250, upperThreshold=3071,
                            insideValue=1, outsideValue=0)
cc = sitk.RelabelComponent(sitk.ConnectedComponent(bone), sortByObjectSize=True)
bone = sitk.BinaryFillhole(cc == 1)
sitk.WriteImage(bone, "bone_mask.nrrd")     # keeps patient-space geometry
```

**Example: Basic DICOM De-identification**

```python
import pydicom

ds = pydicom.dcmread("slice.dcm")
for kw in ["PatientName", "PatientID", "PatientBirthDate", "PatientAddress",
           "ReferringPhysicianName", "InstitutionName", "AccessionNumber"]:
    if kw in ds:
        ds.data_element(kw).value = ""
ds.remove_private_tags()
ds.save_as("slice_deid.dcm")
```

This is a minimal illustration and is not sufficient on its own. A compliant workflow must also address UIDs, dates, burned-in pixel annotations, and re-identification risk from facial geometry (see Data Governance).

### Artifacts and Error Sources

| Artifact / Error | Cause | Effect on Model | Mitigation |
| --- | --- | --- | --- |
| Beam hardening (cupping, dark bands) | Polychromatic spectrum | HU shifts, thickness errors | Beam-hardening correction, filtration, dual-energy, calibration |
| Metal artifacts (streaks, voids) | Photon starvation, scatter near implants or fillings | Missing or false geometry near dental work or implants | MAR algorithms, higher kVp, dual-energy, manual repair |
| Partial volume | Voxel straddles two materials | Thin structures vanish or thicken | Thinner slices, sub-voxel iso-surface, careful thresholding |
| Motion | Patient movement during scan | Doubled edges, blur | Faster scan, immobilization, repeat scan |
| Ring artifacts | Detector miscalibration | Circular rings in axial slices | Detector recalibration, ring-correction filters |
| Stair-step | Anisotropic voxels or binary extraction | Visible ridges on printed surface | Thin or isotropic reconstruction, smoothing, grayscale iso-surface |
| Gantry tilt | Angled acquisition | Sheared stack | Resample with tilt correction |
| Scatter and noise | Low dose, large patients | Texture, threshold sensitivity | Dose optimization, denoising, iterative reconstruction |
| Calibration drift | Scanner and voxel-size error (industrial CT) | Systematic scale error | Reference artifacts (ball bars, spheres) and periodic verification |

**Accuracy Expectations**

- The total dimensional error of a printed model accumulates from imaging (voxel size, artifacts), segmentation (threshold and operator choices), mesh processing (smoothing and decimation), and the printing process (shrinkage, layer height, calibration).
- [Inference] Sub-millimeter agreement between the printed model and the source anatomy is commonly reported in the literature for thin-slice protocols with careful processing. Actual accuracy depends on anatomy, scanner, software, printer, and material, and must be verified for each application.
- Verification methods include caliper measurement of landmark distances, scanning the printed part and computing surface deviation (colormap or RMS) against the original mesh, and comparing a printed phantom with known geometry.

### Industrial Micro-CT and Reverse Engineering

In reverse engineering and AM quality control, CT is used for internal features, assemblies, and defect analysis that surface scanners cannot access.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" role="img" aria-label="Cone-beam micro-CT geometry">
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Cone-Beam Micro-CT Geometry (svg_diagram)</text>
<circle cx="60" cy="150" r="5" fill="#bd0026" />
<text x="60" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">X-ray source</text>
<line x1="60" y1="150" x2="700" y2="40" stroke="#e6550d" stroke-width="1.5" />
<line x1="60" y1="150" x2="700" y2="260" stroke="#e6550d" stroke-width="1.5" />
<line x1="60" y1="150" x2="700" y2="150" stroke="#999999" stroke-dasharray="4 4" />
<circle cx="250" cy="150" r="28" fill="#9ecae1" stroke="#333333" stroke-width="2" />
<text x="250" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Object (rotates)</text>
<line x1="700" y1="40" x2="700" y2="260" stroke="#111111" stroke-width="6" />
<text x="700" y="30" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Flat-panel detector</text>
<line x1="60" y1="300" x2="250" y2="300" stroke="#111111" stroke-width="1.5" />
<line x1="60" y1="294" x2="60" y2="306" stroke="#111111" />
<line x1="250" y1="294" x2="250" y2="306" stroke="#111111" />
<text x="155" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">SOD</text>
<line x1="60" y1="325" x2="700" y2="325" stroke="#111111" stroke-width="1.5" />
<line x1="60" y1="319" x2="60" y2="331" stroke="#111111" />
<line x1="700" y1="319" x2="700" y2="331" stroke="#111111" />
<text x="380" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">SDD</text>
<text x="480" y="255" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">M = SDD / SOD</text>
<text x="480" y="275" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">voxel size = p / M</text>
</svg>

**Geometric Magnification**

$$M = \frac{\text{SDD}}{\text{SOD}}, \qquad \text{voxel size} \approx \frac{p}{M}$$

where SOD is the source-to-object distance, SDD is the source-to-detector distance, and $p$ is the detector pixel pitch. Moving the object closer to the source raises magnification and shrinks the voxel size, but the field of view shrinks and focal-spot blur grows. The object must fit inside the cone at every rotation angle.

**Industrial Workflow**

1. **Fixture and orient** the part to minimize the longest X-ray path and avoid highly absorbing orientations (for example a flat plate edge-on versus face-on).
2. **Select** kV, current, filter (copper, aluminum, or tin), exposure time, and projection count. The angular sampling should roughly match the detector width in pixels for high-quality reconstruction.
3. **Calibrate** voxel size with reference artifacts and correct detector defects (dark, flat-field).
4. **Reconstruct** (FDK or iterative) and correct beam hardening and ring artifacts.
5. **Surface determination** by global or local adaptive iso-surface (ISO50) to produce a mesh or point cloud.
6. **Analyze** with CAD comparison (color deviation maps), wall thickness, porosity and void analysis, GD&T extraction, and lattice strut measurement.
7. **Export** for re-modeling (STEP/feature reconstruction), simulation (FEA mesh), or direct reprint.

**AM-Specific Applications**

- Porosity, lack-of-fusion voids, and inclusions in metal powder bed fusion parts.
- Internal channel clearance (cooling channels, powder removal verification).
- Lattice strut diameter and as-built versus designed geometry.
- Assembly and print-in-place mechanism verification.
- Residual powder detection in enclosed cavities.

Relevant standards include ISO 10360-11 (acceptance and reverification tests for CT-based coordinate measuring systems) and ASTM E1441 (guide for computed tomography imaging). Verify the current edition of each before use.

### Data Governance, Safety, and Regulation

- **Privacy.** DICOM headers contain patient identifiers. De-identification should follow the DICOM Standard's confidentiality profiles (PS3.15, Annex E) and applicable laws such as HIPAA, GDPR, or national data-protection statutes.
- **Facial identifiability.** CT or MRI of the head can be volume-rendered into a recognizable face. Apply defacing for shared research data and secure storage for clinical models.
- **Burned-in annotations.** Some images carry names or IDs in the pixel data itself. Header scrubbing does not remove them.
- **Radiation dose.** Follow the ALARA principle (as low as reasonably achievable). Do not request additional or high-dose scans solely to improve a print model, and use existing diagnostic data when sufficient.
- **Clinical use of printed models.** Regulatory expectations vary by jurisdiction. In the United States, the FDA has published guidance on additive-manufactured medical devices and a discussion paper on point-of-care 3D printing. Quality management, segmentation validation, traceability, and clinician approval are generally expected for patient-specific devices. This is a general orientation and is not legal or regulatory advice.
- **Laterality and identity checks.** Label printed models and guides with an orientation marker, verify left/right and anatomical orientation against the source imaging, and maintain a traceable link between the case ID, the DICOM series UID, and the exported model.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Sorting slices by filename or InstanceNumber | Scrambled or reversed volume | Sort by projection of ImagePositionPatient onto slice normal |
| Ignoring RescaleSlope and RescaleIntercept | Wrong HU, failed thresholds | Always apply the modality transform |
| Using display window screenshots as data | Lost dynamic range | Segment from HU volume |
| Assuming isotropic voxels | Distorted or stretched geometry | Carry spacing through every step |
| LPS/RAS confusion | Mirrored model | Verify with anatomical landmarks and laterality markers |
| Fixed HU threshold on CBCT | Inconsistent bone surface | Scan-specific thresholds, calibration phantoms |
| Over-smoothing or over-decimating | Lost thin structures, dimensional error | Limit smoothing, set decimation tolerance below voxel size |
| STL unit mismatch | Part printed at 1/25.4 or 25.4 times intended scale | Standardize on mm, verify bounding box |
| Non-manifold or open meshes | Slicer failures, missing layers | Repair and verify watertightness |
| No validation of the printed part | Undetected geometric error | Caliper checks or scan-based deviation analysis |

### Practice Exercises

1. Load a public CT series and plot the histogram of HU values. Identify the air, soft-tissue, and bone peaks.
2. Segment the same bone at three different thresholds. Compare mesh volume and measure wall thickness at a thin region to quantify threshold sensitivity.
3. Resample an anisotropic series to isotropic voxels and compare the stair-step appearance of the extracted surfaces.
4. Export a mesh in STL and 3MF. Confirm units and bounding box dimensions in a slicer.
5. Scan a calibration object (for example a printed gauge with known features) in a micro-CT system and compute the deviation between the measured mesh and the CAD model.

**Conclusion**

CT and medical imaging data become physical parts only after a chain of decisions: acquisition parameters, reconstruction kernel, coordinate and unit handling, segmentation thresholds, surface extraction, and mesh refinement. Each decision adds a measurable geometric uncertainty. Reliable results come from understanding the underlying physics (attenuation and HU), the data structures (DICOM geometry and orientation), and the validation methods that confirm the final part matches its source.

**Related Topics**

- DICOM networking (PACS, DICOMweb) and conformance statements
- Deep-learning segmentation for CT (nnU-Net, TotalSegmentator, MONAI) and validation protocols
- Image registration and multimodal fusion (CT/MRI)
- Marching cubes variants, dual contouring, and mesh generation for FEA
- Metal artifact reduction and spectral/photon-counting CT
- Surface-deviation analysis and GD&T from CT data
- Patient-specific implant and surgical guide design
- Bioprinting scaffolds and tissue-engineering from imaging data
- Regulatory frameworks for point-of-care 3D printing
- Porosity and defect analysis of metal AM parts using micro-CT