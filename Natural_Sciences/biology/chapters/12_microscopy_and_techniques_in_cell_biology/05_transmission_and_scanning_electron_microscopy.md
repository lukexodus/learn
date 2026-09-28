## Transmission and Scanning Electron Microscopy

### Overview

Transmission electron microscopy (TEM) and scanning electron microscopy (SEM) are the two principal forms of electron microscopy, both using beams of accelerated electrons rather than visible light to image specimens. Because electrons have much shorter wavelengths than visible light, electron microscopy achieves dramatically higher resolution than any form of light microscopy, enabling visualization of subcellular ultrastructure — membranes, organelle internal architecture, macromolecular complexes — far beyond the diffraction limit of optical systems. TEM and SEM differ fundamentally in how the electron beam interacts with the specimen and in the type of structural information each provides.

### Physical Basis: Why Electron Microscopy Achieves Higher Resolution

**Key Points**

- Resolution in any form of microscopy is fundamentally limited by the wavelength of the imaging radiation used, per the same underlying diffraction principle governing light microscopy.
- Electrons accelerated through a strong electric field have a wavelength far shorter than visible light, governed by the de Broglie relationship.

$$\lambda = \frac{h}{p} = \frac{h}{\sqrt{2m_eeV}}$$

where $\lambda$ is the electron wavelength, $h$ is Planck's constant, $m_e$ is electron mass, $e$ is elementary charge, and $V$ is the accelerating voltage. At typical TEM accelerating voltages (e.g., $100\ kV$), the theoretical electron wavelength is on the order of a few picometers — orders of magnitude shorter than the ~$500\ nm$ wavelength of visible light — which is why electron microscopy can, in principle, achieve vastly superior resolution.

[Inference] While the theoretical wavelength-based resolution limit for electrons is extremely small, practical achievable resolution in real instruments is constrained by lens aberrations and instrumental factors well above this theoretical limit; practical TEM resolution in biological specimens is typically in the range of a few angstroms to a few nanometers depending on specimen preparation and instrument quality, rather than approaching the picometer-scale theoretical wavelength limit directly.

### Transmission Electron Microscopy (TEM)

**Key Points**

- TEM operates conceptually similarly to bright field light microscopy, but with an electron beam that passes through an extremely thin specimen, and electromagnetic lenses replacing glass lenses.
- Image contrast arises from differential electron scattering: denser regions of the specimen (often enhanced with heavy-metal staining) scatter more electrons, producing darker areas in the resulting image, while less dense regions allow more electrons through, appearing brighter.
- TEM provides high-resolution images of internal ultrastructure — membranes, organelles, macromolecular assemblies — making it the primary electron microscopy method for studying detailed internal cellular architecture.

#### TEM Optical Path and Components

1. **Electron gun** — generates a beam of electrons (via thermionic or field emission)
2. **Condenser lenses (electromagnetic)** — focus the electron beam onto the specimen
3. **Specimen** — must be extremely thin (typically $50$–$100\ nm$) to allow electron transmission, since electrons are readily absorbed or scattered by thicker material
4. **Objective lens (electromagnetic)** — forms the initial magnified image from transmitted electrons
5. **Projector lenses** — further magnify the image
6. **Detector** — a fluorescent screen (for direct viewing) or, in modern instruments, a digital camera (CCD or direct electron detector)

The entire electron path must be maintained under high vacuum, since electrons would otherwise scatter off air molecules before reaching the specimen or detector.

```mermaid
flowchart TD
    A["Electron gun"] --> B["Condenser lenses (focus beam)"]
    B --> C["Ultra-thin specimen (50-100 nm)"]
    C --> D["Electrons transmitted through specimen (scattering varies by density)"]
    D --> E["Objective lens (electromagnetic)"]
    E --> F["Projector lenses (magnify further)"]
    F --> G["Fluorescent screen / digital detector"]
```

#### Specimen Preparation for TEM

Because TEM requires extremely thin specimens and operates under high vacuum, specimen preparation is extensive and can introduce artifacts if not carefully controlled:

1. **Fixation** — chemical cross-linking (e.g., glutaraldehyde, osmium tetroxide) preserves cellular structure and halts degradation.
2. **Dehydration** — removal of water via a graded series of increasing ethanol or acetone concentrations, since water is incompatible with both resin embedding and the high vacuum of the microscope.
3. **Embedding** — infiltration with a resin (e.g., epoxy resin) that polymerizes into a hard block, providing mechanical support for ultra-thin sectioning.
4. **Ultrathin sectioning** — using a diamond knife on an ultramicrotome to cut sections thin enough ($50$–$100\ nm$) for electron transmission.
5. **Staining** — heavy metal stains (e.g., uranyl acetate, lead citrate) bind differentially to cellular components based on density and chemical composition, enhancing contrast since these stains scatter electrons more strongly than the organic material of the specimen itself.

**Example**

TEM is the standard method for visualizing the double-membrane structure of mitochondria and chloroplasts, internal cristae architecture of mitochondria, and thylakoid membrane stacking within chloroplasts — details consistent with, and historically contributing evidentiary support to, endosymbiotic theory.

### Scanning Electron Microscopy (SEM)

**Key Points**

- SEM operates by scanning a focused electron beam across the surface of a specimen and detecting electrons that are reflected or emitted from the surface, rather than transmitted through the specimen.
- SEM produces detailed three-dimensional-appearing images of specimen surface topography, in contrast to TEM's cross-sectional internal ultrastructure.
- SEM typically requires the specimen to be electrically conductive (or coated with a thin conductive layer, e.g., gold or platinum) to prevent charge buildup that would distort the image.

#### SEM Optical Path and Components

1. **Electron gun** — generates the primary electron beam
2. **Scanning coils** — deflect the beam in a raster pattern across the specimen surface
3. **Objective lens** — focuses the beam to a fine spot on the specimen surface
4. **Specimen** — coated with a thin conductive layer (for non-conductive biological specimens) and mounted on a stub
5. **Detectors** — most commonly a secondary electron detector (for topographic surface detail) and/or a backscattered electron detector (for compositional/density contrast)

#### Signal Generation in SEM

When the primary electron beam strikes the specimen surface, several types of signals are generated, the two most commonly used for imaging being:

- **Secondary electrons**: low-energy electrons ejected from atoms near the specimen surface, highly sensitive to surface topography; the primary signal used for standard high-resolution surface imaging.
- **Backscattered electrons**: higher-energy primary beam electrons reflected back from deeper within the specimen, with yield dependent on atomic number (heavier elements backscatter more strongly), providing compositional/density contrast information.

```mermaid
flowchart TD
    A["Electron gun"] --> B["Scanning coils: raster beam across specimen surface"]
    B --> C["Specimen surface (conductive coating)"]
    C --> D["Secondary electrons emitted (topography)"]
    C --> E["Backscattered electrons reflected (composition/density)"]
    D --> F["Secondary electron detector"]
    E --> G["Backscattered electron detector"]
    F --> H["Point-by-point image reconstruction: 3D-appearing surface image"]
    G --> H
```

#### Specimen Preparation for SEM

1. **Fixation and dehydration** — similar chemical fixation as TEM, followed by dehydration.
2. **Critical point drying** — replaces the dehydrating solvent with liquid carbon dioxide, which is then brought through its critical point to transition to gas without crossing a liquid-gas interface, avoiding the surface tension damage that direct air-drying would cause to delicate surface structures.
3. **Sputter coating** — a thin conductive metal layer (commonly gold, gold-palladium, or platinum) is deposited on the specimen surface to prevent electrical charge accumulation during imaging.

**Example**

SEM is commonly used to visualize the surface topography of structures such as pollen grains, insect exoskeletons, or the ciliated surface of respiratory epithelial cells, producing images with a characteristic three-dimensional visual quality due to the topographic sensitivity of secondary electron detection.

### Comparative Diagram: TEM vs. SEM Electron Paths

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" font-family="Arial, sans-serif">
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold">TEM vs. SEM Electron Path (svg_diagram)</text>

<text x="180" y="45" text-anchor="middle" font-size="12" font-weight="bold">TEM: Transmission</text>

<circle cx="180" cy="70" r="8" fill="#333" />

<line x1="180" y1="78" x2="180" y2="120" stroke="#333" stroke-width="2" />

<rect x="150" y="120" width="60" height="10" fill="`#94a3b8`" />

<text x="220" y="128" font-size="9">Thin specimen</text>

<line x1="160" y1="130" x2="150" y2="200" stroke="`#dc2626`" stroke-width="1.5" />

<line x1="180" y1="130" x2="180" y2="200" stroke="`#16a34a`" stroke-width="1.5" />

<line x1="200" y1="130" x2="210" y2="200" stroke="`#dc2626`" stroke-width="1.5" />

<rect x="130" y="200" width="100" height="15" fill="`#1f2937`" />

<text x="180" y="230" text-anchor="middle" font-size="9">Detector below (transmitted electrons)</text>

<text x="580" y="45" text-anchor="middle" font-size="12" font-weight="bold">SEM: Surface Scanning</text>

<circle cx="580" cy="70" r="8" fill="#333" />

<line x1="580" y1="78" x2="580" y2="150" stroke="#333" stroke-width="2" />

<path d="M550,150 Q580,130 610,150 Q580,170 550,150" fill="`#94a3b8`" />

<text x="580" y="185" text-anchor="middle" font-size="9">Specimen surface</text>

<line x1="580" y1="150" x2="650" y2="110" stroke="`#2563eb`" stroke-width="1.5" />

<rect x="650" y="95" width="15" height="15" fill="`#1f2937`" />

<text x="657" y="90" text-anchor="middle" font-size="9">Detector (side, secondary e-)</text>

</svg>

### Comparative Summary

| Feature | TEM | SEM |
| --- | --- | --- |
| Electron interaction | Transmitted through specimen | Reflected/emitted from surface |
| Information provided | Internal ultrastructure (cross-section) | Surface topography (3D appearance) |
| Specimen thickness | Extremely thin (50-100 nm) required | Can image intact surfaces of larger specimens |
| Typical specimen preparation | Fixation, dehydration, resin embedding, ultrathin sectioning, staining | Fixation, dehydration, critical point drying, conductive coating |
| Resolution | Generally higher, suited to molecular/organelle-level internal detail | Generally somewhat lower than TEM, but excellent for surface detail |
| Typical output appearance | Flat, grayscale cross-sectional image | Grayscale image with strong 3D topographic appearance |

### Limitations and Practical Considerations

**Key Points**

- Both TEM and SEM require extensive specimen preparation (fixation, dehydration) that can introduce structural artifacts (e.g., shrinkage, membrane distortion) if not carefully controlled and validated.
- Both techniques generally require the specimen to be non-living (fixed, dehydrated, and imaged under vacuum), precluding live dynamic observation — a major distinction from fluorescence-based light microscopy techniques.
- Cryo-electron microscopy (cryo-EM), a related but distinct approach, addresses some preparation-artifact concerns by rapidly freezing specimens in vitreous (non-crystalline) ice rather than using chemical fixation and dehydration, better preserving near-native structural states; this is generally treated as a related but separate methodology.

[Unverified] The specific magnitude of preparation-induced artifacts (e.g., percentage shrinkage) varies considerably depending on specimen type, fixation protocol, and preparation technique, and is not reducible to a single generalizable figure across all specimen types.

### Conclusion

Transmission and scanning electron microscopy both exploit the short wavelength of accelerated electrons to achieve resolution far beyond the capability of light microscopy, but they answer fundamentally different structural questions: TEM reveals internal ultrastructure by imaging electrons transmitted through ultra-thin sections, while SEM reveals surface topography by detecting electrons reflected or emitted from a specimen's exterior. Together, they have been essential tools for establishing much of the detailed understanding of subcellular architecture — membrane structure, organelle internal organization, and macromolecular assembly — that underlies modern cell biology.

**Related Topics**

- Cryo-electron microscopy (cryo-EM) and single-particle reconstruction
- Specimen fixation and preparation artifacts
- Endosymbiotic theory (TEM evidence for mitochondrial/chloroplast membrane structure)
- Ultramicrotomy and thin-sectioning techniques
- Immunogold labeling for electron microscopy
- Comparison of electron vs. light microscopy resolution limits
- Freeze-fracture electron microscopy