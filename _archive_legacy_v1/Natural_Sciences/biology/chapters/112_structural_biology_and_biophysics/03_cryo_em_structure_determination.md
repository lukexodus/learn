## Cryo EM Structure Determination


### Overview

Cryogenic electron microscopy (cryo-EM) is a structural biology technique that determines three-dimensional macromolecular structure by imaging rapidly frozen, vitrified biological samples using a transmission electron microscope, then computationally combining thousands to millions of individual particle images to reconstruct a three-dimensional density map. Advances in detector technology, sample preparation, and computational image processing have driven substantial growth in cryo-EM's resolution capability and adoption, particularly for large complexes, membrane proteins, and other targets historically resistant to crystallization.

### Core Physical and Methodological Basis

**Key Points**

- Samples are preserved in a thin layer of **vitreous ice** — water cooled so rapidly (typically via plunge-freezing in liquid ethane) that it solidifies in an amorphous, non-crystalline state, avoiding the formation of crystalline ice that would otherwise disrupt macromolecular structure and diffract electrons in ways that obscure the specimen signal.
- Vitrified samples are imaged using a transmission electron microscope, where a beam of high-energy electrons passes through the thin ice layer, and interactions between electrons and the specimen produce contrast in the resulting projection image.
- Because biological macromolecules are composed of light elements with weak inherent electron-scattering contrast, and because electron dose must be strictly limited to avoid radiation damage to the beam-sensitive specimen, individual raw particle images have very low signal-to-noise ratio — necessitating averaging across large numbers of particle images to achieve interpretable structural detail.

```mermaid
flowchart TD
    A[Purified macromolecule<br/>in solution] --> B[Plunge-freezing:<br/>vitreous ice formation]
    B --> C[Transmission electron<br/>microscope imaging]
    C --> D[Thousands to millions of<br/>low-SNR particle images]
    D --> E[Particle picking]
    E --> F[2D classification]
    F --> G[3D classification/refinement]
    G --> H[3D density map]
    H --> I[Atomic model building]
```

### Single-Particle Analysis (SPA) Workflow

**Key Points**

Single-particle analysis is the predominant cryo-EM approach for isolated macromolecules and complexes:

- **Particle picking**: Identification of individual particle projections within raw micrographs, performed via template-based, feature-based, or increasingly machine-learning-based automated picking algorithms.
- **2D classification**: Computational sorting of extracted particle images into class averages sharing similar orientation and conformation, which improves signal-to-noise through averaging and allows identification/removal of contaminants, damaged particles, or non-particle picks.
- **3D classification**: Sorting particles into discrete 3D structural classes, useful for resolving compositional or conformational heterogeneity within a sample (e.g., distinguishing different ligand-bound states or alternative complex assembly states present in the same preparation).
- **3D refinement**: Iterative alignment of particle orientations and reconstruction of a 3D density map, refining both estimated particle orientation parameters and the reconstructed map to maximize agreement with observed particle images.
- **Per-particle motion correction and CTF refinement**: Correction of beam-induced specimen motion during exposure and refinement of the contrast transfer function (CTF, describing microscope optical aberrations) parameters, both of which substantially improve achievable resolution in modern processing pipelines.

### Orientation Determination: The Projection-Slice Theorem

**Key Points**

- A fundamental theoretical basis for single-particle 3D reconstruction is the **projection-slice theorem**, which states that the 2D Fourier transform of a projection image of a 3D object corresponds to a central 2D slice through the 3D Fourier transform of that object, oriented perpendicular to the projection direction.
- Because particles in vitreous ice adopt effectively random orientations relative to the electron beam, a sufficiently large and orientation-diverse particle dataset provides 2D Fourier slices sampling the full 3D Fourier space of the object, from which the complete 3D structure can, in principle, be reconstructed.
- **Preferred orientation** — a bias in the distribution of particle orientations captured in a given dataset (e.g., due to particle interaction with the air-water interface during grid preparation) — can produce anisotropic resolution or reconstruction artifacts if severe, and is a recognized practical challenge requiring specific sample preparation or data collection strategies to mitigate.

```mermaid
flowchart LR
    A[3D object in real space] -->|Projection at angle theta| B[2D projection image]
    B -->|2D Fourier transform| C[Central slice through<br/>3D Fourier space<br/>at angle theta]
    D[Many projections at<br/>diverse angles] --> E[Full 3D Fourier space<br/>sampled]
    E -->|Inverse Fourier transform| F[3D density reconstruction]
```

### Resolution Determination and Map Quality Assessment

**Key Points**

- **Fourier Shell Correlation (FSC)**: The standard metric for estimating cryo-EM map resolution, calculated by comparing two independently reconstructed half-maps (from randomly split particle subsets) across concentric shells in Fourier space; the spatial frequency at which correlation drops below a defined threshold (commonly 0.143) is reported as the nominal "gold-standard" resolution.
- **Local resolution variation**: Because flexible or peripheral regions of a macromolecule typically align less precisely across particle images than rigid core regions, cryo-EM maps frequently exhibit substantial local resolution variation within a single reconstruction, meaning a single global resolution value can understate uncertainty in flexible regions.
- **Map sharpening and B-factor correction**: Computational post-processing procedures applied to counteract the resolution-dependent signal falloff inherent to the imaging and reconstruction process, improving visual interpretability of high-resolution features.

### Key Technological Developments Driving the "Resolution Revolution"

**Key Points**

- **Direct electron detectors**: Replacement of earlier film- and charge-coupled-device-based detection with direct electron detection cameras substantially improved detective quantum efficiency (signal detection sensitivity) and enabled movie-mode recording of individual exposures, which in turn enabled beam-induced motion correction.
- **Movie-mode motion correction**: Recording each exposure as a rapid series of frames rather than a single static image allows computational correction for specimen drift and beam-induced movement during exposure, substantially improving achievable resolution.
- **Improved computational algorithms**: Advances in maximum-likelihood-based classification and refinement algorithms, along with growth in computational processing capacity, have improved the capacity to resolve compositional and conformational heterogeneity and to achieve higher-resolution reconstructions from a given dataset.
- [Inference] These combined advances are widely credited in the structural biology community with substantially expanding the practical resolution range and application scope of cryo-EM since roughly the early-to-mid 2010s, sometimes referred to in the field as a "resolution revolution," though the pace and magnitude of continuing resolution improvement for any specific target class remains dependent on sample-specific factors (size, symmetry, flexibility) rather than instrumentation alone.

### Sample Preparation Considerations

**Key Points**

- **Grid preparation**: Purified sample is applied to a specialized EM grid (typically a metal mesh coated with a holey support film), blotted to remove excess liquid, and rapidly plunge-frozen; achieving a thin, even ice layer with well-distributed, non-aggregated particles is a critical and often empirically optimized step.
- **Air-water interface effects**: During the brief period before vitrification, particles frequently interact with the air-water interface, which can cause partial denaturation, preferred orientation, or particle aggregation for some samples — a recognized practical challenge motivating specialized grid supports, additives, or alternative freezing approaches for sensitive targets.
- **Sample heterogeneity**: Because cryo-EM reconstruction from a mixed population can, in principle, resolve compositional and conformational subpopulations via 3D classification, cryo-EM has particular utility for studying complexes captured in multiple functionally relevant states from a single preparation, distinct from crystallography's typical selection for a single, homogeneous crystallizable state.

### Cryo-Electron Tomography (Cryo-ET)

**Key Points**

- Distinct from single-particle analysis, cryo-electron tomography involves collecting a tilt series of images of the same sample region at varying tilt angles, computationally reconstructing a 3D tomogram of the imaged volume.
- Cryo-ET is particularly suited to studying macromolecular structure within its native cellular context (in situ structural biology) or structures not amenable to isolation and single-particle averaging, at typically lower resolution than optimized single-particle analysis of purified, isolated complexes.
- **Subtomogram averaging**: When multiple copies of the same structure are present within tomograms (e.g., repeated protein complexes in a cellular structure), individual subvolumes can be extracted, aligned, and averaged analogously to single-particle analysis, improving resolution beyond that of an individual tomogram.

### Comparison with X-ray Crystallography and NMR

**Key Points**

- **No crystallization requirement**: Cryo-EM's most widely cited practical advantage relative to crystallography is that it does not require the sample to form an ordered crystal lattice, substantially expanding tractable target classes, particularly large complexes, membrane proteins, and flexible or heterogeneous assemblies.
- **Sample quantity requirements**: Cryo-EM generally requires comparatively small sample quantities relative to crystallography's requirement for large-scale crystallization screening, though achieving adequate particle concentration and quality in vitreous ice remains a technically demanding optimization step.
- **Size range**: Cryo-EM single-particle analysis has historically been most effective for larger macromolecular complexes (where sufficient scattering signal per particle aids alignment), with continued technical development progressively extending capability toward smaller targets; very small proteins remain more challenging for cryo-EM than for crystallography or NMR in many cases.
- [Unverified] The relative resolution ceiling and practical size threshold dividing "cryo-EM-favorable" from "crystallography-favorable" targets continues to shift as both fields' methodologies advance, so specific numeric thresholds should be treated as approximate and subject to revision rather than fixed dividing lines.

**Conclusion**

Cryo-EM determines macromolecular structure by combining computational image analysis of large numbers of individual particle projections captured from vitrified, near-native-state samples, exploiting the projection-slice theorem to reconstruct 3D density from a diverse set of particle orientations. Technological advances in direct electron detection, motion correction, and computational classification algorithms have substantially expanded its resolution capability and target scope, particularly benefiting large complexes, membrane proteins, and conformationally or compositionally heterogeneous assemblies that are difficult or intractable for crystallization-dependent methods.

**Related Topics**

- Single-Particle Analysis Software Pipelines (e.g., RELION, cryoSPARC)
- Cryo-Electron Tomography and In Situ Structural Biology
- Fourier Shell Correlation and Resolution Metrics
- Direct Electron Detector Technology
- Membrane Protein Structural Biology Approaches
- Conformational Heterogeneity Resolution via 3D Classification