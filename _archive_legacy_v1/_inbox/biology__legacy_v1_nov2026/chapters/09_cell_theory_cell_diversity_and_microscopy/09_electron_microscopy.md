## Electron Microscopy


### Overview

Electron microscopy (EM) forms images with a beam of accelerated electrons instead of visible light. Electrons at typical accelerating voltages have wavelengths of a few picometers, about five orders of magnitude shorter than visible light. This allows spatial resolution from a few nanometers in routine biological work down to the atomic scale for purified macromolecules.

Cell theory states that the cell is the basic structural and functional unit of life. EM extended that principle to the subcellular level. It revealed the universal trilaminar appearance of biological membranes, the double-membrane envelopes of the nucleus, mitochondria, and chloroplasts, the architecture of ribosomes, and the structural difference between prokaryotic and eukaryotic cells. It was also the first tool to show viruses as particles.

Two main families of instruments exist:

- **Transmission electron microscopy (TEM)** passes electrons through an ultrathin specimen and forms a two-dimensional (2D) projection image of internal structure.
- **Scanning electron microscopy (SEM)** rasters a focused beam over the surface and builds an image from signals emitted by the specimen, giving topographic detail with a large depth of field.

**Key Points**

- Electron wavelength depends on accelerating voltage, so higher voltage gives shorter wavelength.
- Practical resolution is limited by lens aberrations, specimen contrast, and radiation damage, not by wavelength.
- Electrons are strongly scattered by matter, so the specimen must be in a high-vacuum environment: dehydrated and stabilized, or frozen in a vitreous state.
- Biological material has weak intrinsic contrast, so it is either stained with heavy metals or imaged by phase contrast under cryogenic conditions.
- Cryo-electron microscopy (cryo-EM) preserves native hydrated structure and determines macromolecular structures at near-atomic resolution.

### Historical Development

| Year | Milestone |
| --- | --- |
| 1924 | Louis de Broglie proposes that matter has wave properties |
| 1926 | Hans Busch shows that a magnetic coil can focus an electron beam |
| 1931–1933 | Knoll and Ruska build the first electron microscopes; Ruska's 1933 instrument surpasses light microscope resolution |
| 1939 | Siemens produces the first commercial TEM |
| 1940s–1950s | Claude, Porter, Palade and colleagues apply TEM to cells and describe the endoplasmic reticulum, mitochondrial cristae, and ribosomes |
| 1953 | Porter and Blum design an ultramicrotome for routine thin sectioning |
| 1959 | Brenner and Horne introduce negative staining of viruses |
| 1961–1963 | Luft introduces epoxy embedding (1961); Sabatini and colleagues introduce glutaraldehyde fixation (1963); Reynolds introduces lead citrate staining (1963) |
| 1965 | First commercial SEM (Cambridge Instrument Company) |
| 1968 | DeRosier and Klug publish 3D reconstruction from EM projections |
| 1975 | Henderson and Unwin determine the bacteriorhodopsin structure at roughly 7 Å from 2D crystals |
| 1981–1984 | Dubochet and colleagues develop vitrification of aqueous specimens for EM |
| 1986 | Nobel Prize in Physics (in part) to Ernst Ruska for the electron microscope |
| 2004 | Denk and Horstmann introduce serial block-face SEM |
| 2012–2015 | Direct electron detectors drive the "resolution revolution" in single-particle cryo-EM |
| 2017 | Nobel Prize in Chemistry to Dubochet, Frank, and Henderson for cryo-EM |
| 2020 | Single-particle cryo-EM reaches roughly 1.2 Å for apoferritin, resolving individual atoms |

### Physical Principles

#### Electron Wavelength

A moving electron has a wavelength given by the de Broglie relation:

$$\lambda = \frac{h}{p}$$

where $h$ is Planck's constant and $p$ is the electron momentum. For an electron accelerated through potential $V$, the non-relativistic approximation is:

$$\lambda = \frac{h}{\sqrt{2m_0eV}} \approx \frac{1.226}{\sqrt{V}}\ \text{nm}$$

where $V$ is in volts, $m_0$ is the electron rest mass, and $e$ is the elementary charge. At the voltages used in TEM, electrons travel at a substantial fraction of the speed of light, so the relativistic form is required:

$$\lambda = \frac{h}{\sqrt{2m_0eV\left(1+\dfrac{eV}{2m_0c^2}\right)}}$$

| Accelerating Voltage | Relativistic Wavelength (pm) | Typical Use |
| --- | --- | --- |
| 1 kV | 38.76 | Low-voltage SEM of delicate surfaces |
| 5 kV | 17.30 | SEM of biological specimens |
| 30 kV | 6.98 | Conventional SEM (upper range) |
| 80–120 kV | 4.18–3.35 | Thin-section TEM, negative stain |
| 200 kV | 2.51 | Cryo-EM, cryo-ET, high-resolution TEM |
| 300 kV | 1.97 | High-end cryo-EM |

For comparison, green light at 550 nm has a wavelength of 550,000 pm.

#### Resolution Limits

The diffraction-limited resolution of a lens with collection semi-angle $\alpha$ (in radians) is approximately:

$$d_{diff} \approx \frac{0.61\lambda}{\alpha}$$

Electron lenses cannot use large angles because of aberrations, so $\alpha$ is typically on the order of $10^{-3}$ to $10^{-2}$ rad. Light microscope objectives accept angles with numerical aperture up to about 1.4. This is why EM resolution, although far better than light microscopy, is much worse than $\lambda$ itself.

Two aberrations dominate. The spherical aberration blur scales as $C_s\alpha^3$, where $C_s$ is the spherical aberration coefficient. The chromatic aberration blur scales as $C_c\alpha\dfrac{\Delta E}{E_0}$, where $C_c$ is the chromatic aberration coefficient and $\Delta E/E_0$ is the relative energy spread of the electrons. Round magnetic lenses always have positive $C_s$ and $C_c$ (Scherzer's theorem), so improving resolution requires either aberration correctors built from multipole elements or computational correction.

Commonly cited estimates of the best point resolution balancing diffraction against spherical aberration are:

$$d_{min} \approx 0.91\left(C_s\lambda^3\right)^{1/4} \qquad\qquad d_{Scherzer} \approx 0.66\,C_s^{1/4}\lambda^{3/4}$$

Because resolution scales with the fourth root of $C_s$, large reductions in $C_s$ give modest gains. Shorter wavelength also helps, but only as $\lambda^{3/4}$.

Practical resolution on biological specimens is usually worse than these instrument limits. Contrast, radiation damage, specimen preparation, and specimen movement dominate:

| Approach | Typical Practical Resolution (approximate) |
| --- | --- |
| Stained resin thin sections | ~2 nm |
| Negative stain TEM | ~2 nm, limited by stain grain and flattening |
| Conventional SEM of coated biological specimens | a few nm |
| Electron tomography of plastic sections | ~3–5 nm |
| Cryo-ET with subtomogram averaging | sub-nanometer in favorable cases |
| Single-particle cryo-EM | ~1.2–4 Å, depending on specimen |

These values vary by specimen, instrument, and protocol.

#### Electron–Specimen Interactions

When the primary beam strikes a specimen, several processes occur:

| Interaction or Signal | Origin | Used For |
| --- | --- | --- |
| Unscattered (transmitted) electrons | Electrons passing without deflection | Bright-field TEM image |
| Elastically scattered electrons | Deflection by atomic nuclei with little energy loss | Diffraction, dark-field imaging, phase contrast |
| Inelastically scattered electrons | Energy transfer to specimen electrons | Electron energy-loss spectroscopy (EELS), energy-filtered imaging; also the main cause of radiation damage |
| Secondary electrons (SE) | Loosely bound electrons ejected from the specimen (energy below about 50 eV) | SEM topography |
| Backscattered electrons (BSE) | Primary electrons scattered back out of the specimen | SEM atomic-number (Z) contrast |
| Characteristic X-rays | Inner-shell ionization followed by relaxation | Energy-dispersive X-ray spectroscopy (EDS) elemental analysis |
| Auger electrons | Alternative relaxation to X-ray emission | Surface analysis (rare in biology) |
| Cathodoluminescence | Light emission excited by the beam | Specialized imaging |

In TEM, a specimen must be thin enough that most electrons pass through with only single scattering events. The intensity of unscattered electrons follows approximately:

$$I = I_0\,e^{-t/\Lambda}$$

where $t$ is the specimen thickness and $\Lambda$ is the mean free path for scattering. Thicker specimens cause multiple scattering and loss of interpretable detail. For conventional TEM at 80–120 kV, sections are typically 50–100 nm thick. Vitreous ice samples in cryo-EM are typically tens to a few hundred nanometers thick, depending on the experiment.

#### Vacuum and Radiation Damage

- **Vacuum**: Gas molecules scatter electrons, oxidize filaments, and deposit contamination. The column is held under high vacuum, and water in specimens must be removed, replaced, or immobilized as vitreous ice.
- **Radiation damage**: Inelastic scattering breaks chemical bonds, generates free radicals, and causes mass loss. Electron dose is expressed in electrons per square ångström ($e^-/\text{Å}^2$). Cryogenic temperature reduces the apparent effects of damage but does not eliminate it. Low-dose procedures are essential for beam-sensitive specimens.

### Instrument Components

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 500" width="640" height="500" role="img" aria-label="(svg_diagram) TEM column schematic">
<title>(svg_diagram) TEM Column Schematic</title>
<rect width="640" height="500" fill="#ffffff" />
<text x="20" y="24" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">(svg_diagram) TEM Column Schematic</text>
<rect x="150" y="40" width="100" height="36" fill="#e8f0fd" stroke="#1f5fbf" />
<text x="200" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Electron gun</text>
<text x="275" y="62" font-family="Arial, sans-serif" font-size="11" fill="#333333">Source: W, LaB₆, Schottky or cold FEG; 80–300 kV</text>
<line x1="200" y1="76" x2="200" y2="438" stroke="#1f5fbf" stroke-width="2" marker-end="url(#tm)" />
<ellipse cx="200" cy="110" rx="50" ry="8" fill="none" stroke="#555555" stroke-width="1.5" />
<text x="275" y="114" font-family="Arial, sans-serif" font-size="11" fill="#333333">Condenser lens 1 (spot size)</text>
<ellipse cx="200" cy="148" rx="50" ry="8" fill="none" stroke="#555555" stroke-width="1.5" />
<text x="275" y="152" font-family="Arial, sans-serif" font-size="11" fill="#333333">Condenser lens 2 (illumination intensity)</text>
<rect x="140" y="179" width="46" height="6" fill="#444444" />
<rect x="214" y="179" width="46" height="6" fill="#444444" />
<text x="275" y="186" font-family="Arial, sans-serif" font-size="11" fill="#333333">Condenser aperture</text>
<rect x="165" y="219" width="70" height="6" fill="#f6f3e8" stroke="#999999" />
<text x="275" y="226" font-family="Arial, sans-serif" font-size="11" fill="#333333">Specimen on grid (thin, typically under 100 nm)</text>
<ellipse cx="200" cy="258" rx="50" ry="8" fill="none" stroke="#555555" stroke-width="1.5" />
<text x="275" y="262" font-family="Arial, sans-serif" font-size="11" fill="#333333">Objective lens (forms first image)</text>
<rect x="140" y="289" width="46" height="6" fill="#444444" />
<rect x="214" y="289" width="46" height="6" fill="#444444" />
<text x="275" y="296" font-family="Arial, sans-serif" font-size="11" fill="#333333">Objective aperture (back focal plane; contrast)</text>
<rect x="140" y="323" width="46" height="6" fill="#444444" />
<rect x="214" y="323" width="46" height="6" fill="#444444" />
<text x="275" y="330" font-family="Arial, sans-serif" font-size="11" fill="#333333">Selected-area aperture (image plane)</text>
<ellipse cx="200" cy="362" rx="50" ry="8" fill="none" stroke="#555555" stroke-width="1.5" />
<text x="275" y="366" font-family="Arial, sans-serif" font-size="11" fill="#333333">Intermediate lens (image or diffraction mode)</text>
<ellipse cx="200" cy="398" rx="50" ry="8" fill="none" stroke="#555555" stroke-width="1.5" />
<text x="275" y="402" font-family="Arial, sans-serif" font-size="11" fill="#333333">Projector lens (final magnification)</text>
<rect x="130" y="440" width="140" height="16" fill="#fde8e8" stroke="#b33333" />
<text x="275" y="452" font-family="Arial, sans-serif" font-size="11" fill="#333333">Screen / camera / direct electron detector</text>
<text x="20" y="484" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Column vacuum typically ≤10⁻⁵ Pa; field-emission guns need lower pressure. Values vary by instrument.</text>
</svg>

#### Electron Sources

| Source | Mechanism | Relative Brightness (approximate) | Energy Spread (approximate) | Notes |
| --- | --- | --- | --- | --- |
| Tungsten hairpin | Thermionic emission at about 2800 K | 1× (baseline) | ~2–3 eV | Inexpensive, robust, modest vacuum needs |
| LaB₆ or CeB₆ crystal | Thermionic emission at about 1900 K | ~10× | ~1–2 eV | Brighter, longer life, needs better vacuum |
| Schottky field emission gun (FEG) | Thermally assisted field emission | ~10²–10³× | ~0.3–1 eV | Stable, bright, widely used in modern cryo-EM |
| Cold field emission gun | Field emission at room temperature | Highest | ~0.3–0.5 eV | Ultra-high vacuum; tip requires periodic flashing |

Higher brightness and lower energy spread improve spatial coherence and reduce chromatic aberration effects. Values are order-of-magnitude comparisons and vary by manufacturer.

#### Electromagnetic Lenses, Apertures, and Correction

- **Electromagnetic lenses** are coils of wire inside iron pole pieces. Lens strength is adjusted by changing the current, and the focal length changes with it. Image rotation can occur when magnification is changed.
- **Apertures** limit the beam angle. The objective aperture in the back focal plane removes widely scattered electrons and creates amplitude contrast. The selected-area aperture restricts diffraction to a region of interest.
- **Stigmators** are multipole elements that correct astigmatism, a direction-dependent focus error.
- **Aberration correctors** use multipole elements to reduce $C_s$ (and sometimes $C_c$) at the cost of added complexity and alignment effort.
- **Energy filters** use a magnetic prism and slit to remove inelastically scattered electrons, improving contrast in thick or ice-embedded specimens.

#### Detectors

| Detector | Used In | Signal | Notes |
| --- | --- | --- | --- |
| Fluorescent screen | TEM | Transmitted electrons converted to visible light | Direct viewing and focusing |
| Scintillator-coupled CCD or CMOS camera | TEM | Electrons converted to light, then to charge | Common legacy approach; blurring from scintillator |
| Direct electron detector (DED) | TEM, cryo-EM, cryo-ET | Direct electron registration on a pixel sensor | High detective quantum efficiency (DQE), fast movie frames, counting modes; central to the resolution revolution |
| Everhart–Thornley detector | SEM | Secondary electrons | Topographic contrast |
| In-lens (through-the-lens) detector | Field-emission SEM | Secondary electrons from the specimen surface | High resolution at low voltage |
| BSE detector (solid-state or scintillator) | SEM | Backscattered electrons | Compositional (Z) contrast |
| Silicon drift detector (EDS) | SEM, TEM, STEM | X-rays | Elemental mapping |
| Annular detectors (HAADF, BF) | STEM | Scattered or unscattered electrons | Z-contrast and thick-specimen imaging |
| EELS spectrometer | TEM, STEM | Electron energy loss | Chemical and elemental information |

### Transmission Electron Microscopy

#### Contrast Mechanisms

Three mechanisms generate TEM contrast:

1. **Mass-thickness (amplitude) contrast**: Regions that are thicker or contain heavier atoms scatter more electrons outside the objective aperture and appear darker. Biological material consists mainly of light atoms (C, H, N, O), so stains containing heavy atoms (osmium, uranium, lead) are used to generate contrast.
2. **Diffraction contrast**: In crystalline specimens, electrons satisfying the Bragg condition are diffracted out of the transmitted beam. Bragg's law is:

$$2d\sin\theta = n\lambda$$

where $d$ is the lattice spacing and $\theta$ is the glancing angle. For electrons, $\lambda$ is so small that $\theta$ is tiny, so diffraction patterns can be recorded with the beam nearly parallel to lattice planes.

3. **Phase contrast**: Weakly scattering specimens (such as unstained biological macromolecules in ice) shift the phase of the electron wave. The microscope converts these phase differences into intensity differences using defocus and lens aberrations. This is the dominant contrast mechanism in cryo-EM.

**Bright-field imaging** uses the unscattered and weakly scattered electrons passing through the objective aperture. **Dark-field imaging** uses scattered electrons only, so features appear bright on a dark background. **Selected-area electron diffraction** (SAED) records the diffraction pattern from a chosen specimen region.

#### Contrast Transfer Function

The microscope does not transfer all spatial frequencies equally. For a weak phase object, the image Fourier transform is modulated by the **contrast transfer function** (CTF). A simplified form, neglecting amplitude contrast and envelope functions, is:

$$\text{CTF}(k) = -\sin\chi(k) \qquad\qquad \chi(k) = \pi\lambda\,\Delta f\,k^2 - \frac{\pi}{2}C_s\lambda^3k^4$$

where $k$ is the spatial frequency, $\Delta f$ is the defocus, $\lambda$ is the electron wavelength, and $C_s$ is the spherical aberration coefficient. Sign conventions for defocus differ among software packages. The CTF oscillates, producing concentric **Thon rings** in the power spectrum of an image. Spatial frequencies at CTF zero crossings are not transferred, so images are recorded at several defocus values and the CTF is measured and corrected computationally. Underfocus values of roughly 1–3 µm are common in cryo-EM because they enhance low-resolution contrast. Phase plates are devices that add an artificial phase shift and increase low-frequency contrast without large defocus.

#### Conventional Resin-Embedded Sample Preparation

Chemical fixation, dehydration, resin embedding, and ultrathin sectioning are the traditional route to cellular ultrastructure.

| Step | Typical Reagents and Conditions | Purpose |
| --- | --- | --- |
| Primary fixation | 2–2.5% glutaraldehyde, often with paraformaldehyde, in buffer (cacodylate or phosphate, pH about 7.2–7.4), 1–2 h or overnight at 4 °C | Crosslinks proteins and preserves structure; tissue pieces should be small (about 1 mm or less) for penetration |
| Buffer rinse | Same buffer | Remove excess aldehyde |
| Post-fixation | ~1% osmium tetroxide (OsO₄) in buffer, ~1 h | Stabilizes and stains lipids; adds electron density |
| *En bloc* staining (optional) | 0.5–2% aqueous uranyl acetate | Additional contrast and membrane preservation |
| Dehydration | Graded ethanol or acetone series (about 30% to 100%) | Remove water |
| Infiltration | Gradual replacement with epoxy resin (such as Epon-type) or acrylic resin (such as LR White or Lowicryl) | Replace solvent with embedding medium |
| Polymerization | Heat (about 60 °C, 24–48 h) or UV (acrylic resins at low temperature) | Harden the block |
| Ultramicrotomy | Diamond or glass knife, sections about 50–100 nm thick | Produce sections thin enough for electron transmission |
| Section collection | Floated on water and picked up on 3.05 mm metal grids | Support sections in the microscope |
| Post-staining | Uranyl acetate followed by lead citrate | Enhance contrast of proteins, nucleic acids, and membranes |
| Imaging | 80–120 kV TEM | Record ultrastructure |

Exact times, concentrations, and reagents depend on the specimen type and should be optimized empirically. Section thickness is often estimated from interference colors on the water surface, with silver-to-gold colors corresponding roughly to 60–150 nm.

#### Negative Staining

Negative staining rapidly characterizes purified viruses, protein complexes, filaments, and membrane vesicles.

1. Apply a few microliters of sample to a glow-discharged, carbon-coated grid.
2. Blot away excess liquid.
3. Apply a heavy-metal stain solution (for example, uranyl acetate or formate, or phosphotungstic acid).
4. Blot and air-dry.

The stain forms a dense layer around the particle and fills accessible crevices, so the particle appears light against a dark background. Typical resolution is about 2 nm. Limitations include specimen flattening, stain heterogeneity, and drying artifacts.

#### Immunogold Labeling

Colloidal gold particles (commonly 5, 10, or 15 nm) conjugated to antibodies or protein A localize proteins in the EM image.

- **Pre-embedding labeling** applies antibodies before embedding and requires permeabilization, which may harm ultrastructure.
- **Post-embedding labeling** labels sections of resin-embedded or Tokuyasu cryo-sectioned material. Acrylic resins such as LR White and Lowicryl preserve antigenicity better than epoxy.
- Gold particles of different sizes allow double labeling.
- The label can lie tens of nanometers from the actual epitope because the antibody layers add distance.

#### Cryo-Immobilization for Cells and Tissue

Chemical fixation is slow and can distort structure. Physical fixation by rapid freezing preserves cellular organization in a more native state.

- **High-pressure freezing (HPF)** vitrifies samples up to about 200 µm thick by freezing under roughly 2000 bar, which suppresses ice crystal formation.
- **Freeze substitution** replaces ice with organic solvent containing fixatives (such as OsO₄ or uranyl acetate in acetone) at about −90 °C. The sample is then embedded in resin at low temperature.
- **Cryo-electron microscopy of vitreous sections (CEMOVIS)** cuts frozen-hydrated vitreous samples with a cryo-ultramicrotome, which can introduce compression artifacts.
- **Freeze-fracture and freeze-etching replicas**: Frozen cells are fractured, which often splits the membrane bilayer between its leaflets. The exposed surface is shadowed with platinum and carbon, and the replica is imaged by TEM. Intramembrane particles, such as membrane protein complexes, appear on the fracture faces.

### Cryo-Electron Microscopy

Cryo-EM images specimens in a frozen-hydrated, vitreous state, without staining or dehydration.

#### Vitrification

A small volume of sample on a glow-discharged grid is blotted to a thin film and plunged into liquid ethane or an ethane–propane mixture cooled by liquid nitrogen. The cooling is fast enough that water forms amorphous (vitreous) ice rather than crystalline ice. Crystalline ice diffracts electrons strongly and can destroy structure. Common grids are perforated carbon or gold films (holey supports), which let particles be imaged in ice-filled holes.

#### Single-Particle Analysis

Single-particle analysis (SPA) reconstructs a 3D density map of a macromolecular complex from hundreds of thousands of 2D projections of randomly oriented copies.

```mermaid
flowchart TD
    A["Purify macromolecular complex"] --> B["Apply sample to glow-discharged grid"]
    B --> C["Blot and plunge-freeze in liquid ethane"]
    C --> D["Screen grids for ice thickness and particle distribution"]
    D --> E["Collect low-dose movies"]
    E --> F["Motion correction and dose weighting"]
    F --> G["CTF estimation"]
    G --> H["Particle picking and extraction"]
    H --> I["2D classification"]
    I --> J["Initial 3D model"]
    J --> K["3D classification and refinement"]
    K --> L{"FSC at 0.143 and map quality acceptable?"}
    L -->|No| H
    L -->|Yes| M["Model building and validation"]
```

**Key quantities:**

- **Total dose** in cryo-EM SPA is commonly in the range of tens of $e^-/\text{Å}^2$, fractionated into movie frames so that early, less-damaged frames contribute more to high-resolution information.
- **Nyquist limit**: The best achievable resolution cannot be better than twice the pixel size:

$$d_{Nyquist} = 2 \times \text{pixel size}$$

- **Fourier shell correlation (FSC)** measures the agreement of two independently refined half-maps as a function of spatial frequency $k$:

$$\text{FSC}(k) = \frac{\sum_{k_i \in k} F_1(k_i)\,F_2^{*}(k_i)}{\sqrt{\sum_{k_i \in k}\lvert F_1(k_i)\rvert^2\,\sum_{k_i \in k}\lvert F_2(k_i)\rvert^2}}$$

where $F_1$ and $F_2$ are the Fourier transforms of the two half-maps and the asterisk denotes the complex conjugate. The reported resolution is commonly the spatial frequency at which FSC falls to 0.143 for gold-standard half-map comparison.

**Limitations**: Very small proteins (below roughly 50 kDa) are difficult without scaffolds or binders, and this limit continues to shift. Preferred orientation, the air–water interface, conformational heterogeneity, and beam-induced motion can all degrade maps.

#### Electron Tomography and Cryo-Electron Tomography

In electron tomography (ET), the specimen is tilted through a range of angles (often about ±60°, in steps of 2–3°) and a projection image is recorded at each angle. A 3D volume, a tomogram, is computed by back-projection or related algorithms. Because tilting is limited, a **missing wedge** of information leads to anisotropic resolution and elongation along the beam direction.

**Cryo-electron tomography (cryo-ET)** images vitrified cells or organelles. Because electron transparency requires thin specimens, thick cells are often thinned by **cryo-focused ion beam (cryo-FIB) milling**, which produces lamellae roughly 100–200 nm thick. **Subtomogram averaging** aligns and averages many copies of the same structure extracted from tomograms, improving resolution to sub-nanometer levels in favorable cases. Total dose across a tilt series is typically on the order of 100 $e^-/\text{Å}^2$ or more.

#### Related Cryo-EM Modes

- **Helical reconstruction** exploits the repeating symmetry of filaments (actin, microtubules, flagella, amyloid fibrils).
- **Electron crystallography** uses 2D protein crystals in membranes.
- **Microcrystal electron diffraction (MicroED)** collects diffraction from nanocrystals too small for X-ray crystallography.

### Scanning Electron Microscopy

#### Principle

A fine electron probe is focused onto the specimen surface and scanned in a raster pattern. A detector records a signal at each position, and the intensity is displayed at the matching position on a monitor or digital image. Magnification is the ratio of the displayed image size to the scanned region size:

$$M = \frac{L_{display}}{L_{scan}}$$

Magnification is therefore set by reducing the scan area. SEM images have a large depth of field, which gives the characteristic three-dimensional appearance of surfaces.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="(svg_diagram) SEM interaction volume and signals">
<title>(svg_diagram) SEM Interaction Volume and Emitted Signals</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="20" y="24" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">(svg_diagram) SEM Interaction Volume and Signals</text>
<rect x="40" y="120" width="320" height="240" fill="#f6f3e8" stroke="#999999" />
<text x="50" y="350" font-family="Arial, sans-serif" font-size="11" fill="#333333">Specimen</text>
<path d="M200,120 C140,135 110,210 140,265 C160,305 240,305 260,265 C290,210 260,135 200,120 Z" fill="#f9d9a8" fill-opacity="0.6" stroke="#d9822b" stroke-width="1.5" />
<text x="200" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Interaction volume</text>
<line x1="200" y1="45" x2="200" y2="118" stroke="#1f5fbf" stroke-width="3" marker-end="url(#sb)" />
<text x="215" y="62" font-family="Arial, sans-serif" font-size="11" fill="#333333">Primary electron beam (typically 1–30 kV)</text>
<line x1="192" y1="121" x2="162" y2="86" stroke="#2e8b57" stroke-width="2" marker-end="url(#sg)" />
<line x1="208" y1="121" x2="238" y2="86" stroke="#2e8b57" stroke-width="2" marker-end="url(#sg)" />
<line x1="160" y1="170" x2="100" y2="100" stroke="#1f5fbf" stroke-width="2" marker-end="url(#sk)" />
<line x1="240" y1="170" x2="300" y2="100" stroke="#1f5fbf" stroke-width="2" marker-end="url(#sk)" />
<line x1="210" y1="215" x2="335" y2="102" stroke="#7d3c98" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#sx)" />
<line x1="380" y1="150" x2="400" y2="150" stroke="#2e8b57" stroke-width="2" />
<text x="408" y="154" font-family="Arial, sans-serif" font-size="11" fill="#333333">Secondary electrons (topography)</text>
<line x1="380" y1="175" x2="400" y2="175" stroke="#1f5fbf" stroke-width="2" />
<text x="408" y="179" font-family="Arial, sans-serif" font-size="11" fill="#333333">Backscattered electrons (Z contrast)</text>
<line x1="380" y1="200" x2="400" y2="200" stroke="#7d3c98" stroke-width="2" stroke-dasharray="5 3" />
<text x="408" y="204" font-family="Arial, sans-serif" font-size="11" fill="#333333">Characteristic X-rays (elemental)</text>
<text x="20" y="385" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Higher beam energy enlarges the volume; higher atomic number shrinks it.</text>
</svg>

An empirical estimate of the total electron range, used to approximate the depth of the interaction volume, is the Kanaya–Okayama range:

$$R_{KO} = \frac{0.0276\,A\,E_0^{1.67}}{Z^{0.889}\,\rho}\ \ \mu\text{m}$$

where $A$ is the atomic weight in g/mol, $E_0$ is the beam energy in keV, $Z$ is the atomic number, and $\rho$ is the density in g/cm³. The signal that actually forms the image comes from a much smaller region: secondary electrons escape only from a thin surface layer, typically a few nanometers to tens of nanometers depending on the material.

#### SEM Sample Preparation for Biological Specimens

| Step | Typical Reagents and Conditions | Purpose |
| --- | --- | --- |
| Fixation | Glutaraldehyde, often followed by OsO₄ | Preserve surface structure |
| Dehydration | Graded ethanol series | Remove water |
| Drying | Critical point drying with liquid CO₂ (critical point about 31 °C and 7.4 MPa), or chemical drying with hexamethyldisilazane (HMDS) | Avoid surface tension collapse during air drying |
| Mounting | Carbon tape or conductive paint on aluminum stubs | Provide electrical contact |
| Conductive coating | Sputter coating with gold, gold–palladium, platinum, or chromium, typically a few nanometers to about 20 nm thick | Prevent charging and improve secondary electron yield |

Non-conductive specimens accumulate charge under the beam, causing bright streaks, image drift, and distortion. Alternatives to heavy coating include low accelerating voltage, conductive stains (such as the osmium–thiocarbohydrazide–osmium, or OTO, method), and variable-pressure or environmental SEM.

#### SEM Variants

- **Field-emission SEM (FE-SEM)** uses a high-brightness source for improved resolution at low voltage.
- **Variable-pressure and environmental SEM (ESEM)** introduce a controlled gas pressure (tens to a few thousand pascals) around the specimen, which dissipates charge and permits imaging of moist or uncoated samples with reduced resolution.
- **Cryo-SEM** images frozen-hydrated specimens, often with partial sublimation (etching) of surface ice and a thin metal coat.
- **Backscattered-electron imaging** provides atomic number contrast, used with heavy-metal labels such as colloidal gold or stained resin blocks.
- **SEM with EDS** maps elemental composition, for example calcium and phosphorus in bone mineral.

### Volume Electron Microscopy

Many biological questions require 3D ultrastructure across large volumes, such as complete cells, tissue neighborhoods, or neural circuits. Volume EM methods automate serial imaging:

| Method | Principle | Typical Strength |
| --- | --- | --- |
| Serial-section TEM | Collect many ultrathin sections and image each | Fine in-plane resolution; labor intensive; historically used for the complete wiring diagram of the *C. elegans* nervous system |
| Serial block-face SEM (SBF-SEM) | An ultramicrotome inside the SEM chamber removes a thin slice, then the block face is imaged | Automated, large volumes; axial resolution set by slice thickness (often tens of nanometers) |
| Focused ion beam SEM (FIB-SEM) | An ion beam mills thin layers (a few nanometers) and the SEM images each face | Near-isotropic voxels at nanometer scale; smaller volumes |
| Array tomography / automated tape-collecting ultramicrotomy | Serial sections collected on tape or wafers, then imaged by SEM | Preserves sections for re-imaging and correlative labeling |

Large-scale connectomics projects use these approaches to reconstruct neurons and synapses from nanometer-resolution image volumes. Image volumes can reach terabytes to petabytes, so segmentation commonly relies on machine learning.

### Scanning Transmission Electron Microscopy and Analytical Methods

In **scanning transmission electron microscopy (STEM)**, a focused probe is scanned across a thin specimen, and transmitted electrons are collected by annular detectors. High-angle annular dark-field (HAADF) imaging produces contrast related to atomic number, and thicker sections can be imaged than in conventional TEM. STEM is often combined with:

- **EDS**, which maps elements by their characteristic X-rays (for example, iron in ferritin cores or phosphorus in nucleic acid-rich regions).
- **EELS**, which measures energy lost by electrons and identifies elements and bonding environments.

### Correlative Light and Electron Microscopy

Correlative light and electron microscopy (CLEM) combines the molecular specificity and live-imaging capability of fluorescence microscopy with the ultrastructural resolution of EM. A rare event or fluorescently labeled structure is located in the light microscope, then the same region is found in the electron microscope using fiducial markers, grid coordinates, or integrated instruments.

Genetically encoded EM tags support this approach:

- **APEX2** is an engineered peroxidase that polymerizes diaminobenzidine (DAB) into an osmiophilic deposit visible in EM.
- **miniSOG** is a light-activated protein that generates singlet oxygen, which also drives local DAB polymerization.

**Cryo-CLEM** performs fluorescence imaging on vitrified specimens to guide cryo-FIB milling and cryo-ET.

### Comparison of Microscopy Modalities

| Property | Light Microscopy | TEM | SEM |
| --- | --- | --- | --- |
| Illumination | Visible light, ~400–700 nm | Electrons, picometer wavelength | Electrons, picometer wavelength |
| Lenses | Glass | Electromagnetic | Electromagnetic |
| Information | Internal structure of thin or optically sectioned specimens | 2D projections of internal structure | Surface topography and composition |
| Typical practical resolution | ~200 nm (diffraction-limited); super-resolution below this | ~Å to a few nm depending on specimen | ~1–5 nm for coated biological specimens |
| Live specimens | Yes | No | No (except specialized low-vacuum modes with limits) |
| Specimen thickness | Thick, with optical sectioning | Typically 50–200 nm (up to a few hundred nm in cryo-EM) | Bulk, limited by chamber size |
| Contrast | Absorption, phase, fluorescence | Mass-thickness, diffraction, phase | Secondary and backscattered electron yield |
| Magnification range | Up to ~1000–1500× | Up to ~10⁶× or more | About 10× to ~10⁶× |

### Ultrastructure Revealed by Electron Microscopy

| Structure | Typical Modality | Approximate Dimension | Observation |
| --- | --- | --- | --- |
| Lipid bilayer / plasma membrane | Thin-section TEM | ~7–10 nm thick | Trilaminar appearance: two dark leaflets around a lighter core after OsO₄ staining |
| Ribosomes | Thin-section TEM, cryo-EM | ~20 nm (bacterial 70S) to ~25–30 nm (eukaryotic 80S) | Particles free in cytoplasm or on rough endoplasmic reticulum |
| Actin filaments | Negative stain, cryo-ET | ~7 nm diameter | Helical filaments |
| Intermediate filaments | Negative stain, thin section | ~10 nm diameter | Rope-like filaments |
| Microtubules | Thin-section TEM, cryo-ET | ~25 nm outer diameter | Hollow tubes, typically 13 protofilaments |
| Nuclear envelope and pores | TEM, cryo-ET, freeze-fracture | Pores ~100–120 nm outer diameter | Double membrane with pore complexes |
| Mitochondria | Thin-section TEM, SBF-SEM, cryo-ET | ~0.5–1 µm wide | Double membrane, inner membrane folds (cristae) |
| Chloroplasts | Thin-section TEM | Several µm | Thylakoid membranes stacked into grana |
| Bacterial cell envelope | Thin-section TEM, cryo-EM | ~tens of nm thick | Inner membrane, peptidoglycan layer, outer membrane in Gram-negative cells |
| Cilium or flagellum (eukaryotic) | Cross-sectional TEM | ~0.25 µm diameter | "9+2" microtubule arrangement |
| Microvilli and cell surface | SEM | ~80–100 nm diameter (microvilli) | Surface projections, cell shape, adjacent cell contacts |
| Viruses | Negative stain, cryo-EM | ~20–300 nm (larger for giant viruses) | Capsid symmetry, envelope, spikes |

EM supports cell theory in two ways. It shows that all cells share a common membrane architecture, and it shows that prokaryotic cells lack a membrane-bound nucleus and the internal membrane-bound organelles seen in eukaryotes. EM also visualizes viruses, which are non-cellular particles that depend on host cells for replication.

### Artifacts and Troubleshooting

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Fixation artifacts (shrinkage, swelling, extraction) | Slow penetration, wrong osmolarity or buffer, harsh dehydration | Small tissue pieces, appropriate buffer osmolarity, HPF with freeze substitution |
| Knife marks, chatter, compression | Dull or damaged knife; section cutting dynamics | Fresh diamond knife, proper cutting speed, mild heat or solvent vapor to flatten sections |
| Stain precipitate | Lead citrate reacts with CO₂ to form lead carbonate | Use CO₂-free conditions, fresh solutions, thorough rinsing |
| Section folds and wrinkles | Poor flattening or pickup | Flatten with solvent vapor; use appropriate support films |
| Radiation damage and bubbling | Excess beam dose | Low-dose techniques, lower beam intensity, cryogenic conditions |
| Carbon contamination | Hydrocarbons migrating to the beam spot | Clean specimen holders, plasma cleaning, cold traps |
| Charging (SEM) | Insulating specimen | Conductive coating, lower kV, variable-pressure mode |
| Crystalline ice | Slow freezing or warming | Fast plunge or HPF, keep specimens below devitrification temperature, clean transfer |
| Ice contamination | Frost on grid during handling | Careful transfer in liquid nitrogen, clean workflow |
| Astigmatism and drift | Poor stigmator alignment, thermal or stage instability | Correct astigmatism, allow the stage to equilibrate, use drift correction |
| Beam-induced specimen motion | Charging and mechanical strain in ice | Movie-mode acquisition with motion correction, appropriate grids |
| Preferred orientation | Particle interaction with air–water interface | Add detergents, use different grid types, tilt data collection |
| Negative stain flattening or uneven stain | Drying forces; wrong stain concentration | Optimize stain and blotting, try alternative stains |

Essential controls include checking that fixed structures match known morphology, using unlabeled and secondary-only controls for immunogold, and verifying cryo-EM maps with independent half-map comparisons.

### Image Analysis and Quantification

#### Calibration and Measurement

- Pixel size (nanometers or ångströms per pixel) must be calibrated against a known standard, such as a replica grating or a specimen with known periodicity (for example, catalase crystals, tobacco mosaic virus, or apoferritin).
- Feature size equals the measured length in pixels multiplied by the calibrated pixel size.
- Always include scale bars and record the acceleration voltage, nominal magnification, and pixel size in metadata.

#### Stereology

Quantitative morphometry of EM sections relies on stereological relationships that infer 3D quantities from 2D sections. Two basic relationships are:

$$V_V = P_P \qquad\qquad S_V = 2P_L$$

where $V_V$ is the volume fraction of a structure, $P_P$ is the fraction of test points that fall on that structure, $S_V$ is the surface area per unit volume, and $P_L$ is the number of test-line intersections with the boundary per unit line length. These estimates require unbiased random or systematic sampling and correct accounting for section thickness.

#### Software

IMOD and related tools handle tomography, while RELION, cryoSPARC, and EMAN2 cover cryo-EM image processing. Fiji/ImageJ is widely used for general image measurement, and segmentation and volume visualization often use dedicated packages. The Electron Microscopy Data Bank (EMDB) and Protein Data Bank (PDB) archive maps and atomic models.

### Worked Examples

**Example**

#### Example 1: Electron Wavelength and Scherzer Point Resolution

The following Python code computes the electron wavelength with and without the relativistic correction and estimates the Scherzer point resolution for $C_s = 1.0$ mm.

```python
import math

H = 6.62607015e-34        # Planck constant (J s)
M0 = 9.1093837015e-31     # electron rest mass (kg)
E = 1.602176634e-19       # elementary charge (C)
C = 299792458.0           # speed of light (m/s)

def wavelength_pm(kv, relativistic=True):
    v = kv * 1e3
    correction = 1 + E * v / (2 * M0 * C**2) if relativistic else 1.0
    lam_m = H / math.sqrt(2 * M0 * E * v * correction)
    return lam_m * 1e12

def scherzer_nm(kv, cs_mm):
    lam = wavelength_pm(kv) * 1e-12     # m
    cs = cs_mm * 1e-3                   # m
    return 0.66 * (cs ** 0.25) * (lam ** 0.75) * 1e9

print(" Voltage  Non-relativistic  Relativistic")
for kv in (1, 5, 30, 80, 100, 120, 200, 300):
    print(f"{kv:>5} kV {wavelength_pm(kv, False):>9.2f} pm {wavelength_pm(kv):>9.2f} pm")

print("\nScherzer point resolution (Cs = 1.0 mm)")
for kv in (100, 200, 300):
    print(f"{kv:>5} kV  {scherzer_nm(kv, 1.0):.3f} nm")
```

**Output**



```
 Voltage  Non-relativistic  Relativistic
    1 kV     38.78 pm     38.76 pm
    5 kV     17.34 pm     17.30 pm
   30 kV      7.08 pm      6.98 pm
   80 kV      4.34 pm      4.18 pm
  100 kV      3.88 pm      3.70 pm
  120 kV      3.54 pm      3.35 pm
  200 kV      2.74 pm      2.51 pm
  300 kV      2.24 pm      1.97 pm

Scherzer point resolution (Cs = 1.0 mm)
  100 kV  0.313 nm
  200 kV  0.234 nm
  300 kV  0.195 nm
```

The relativistic correction becomes significant above roughly 30 kV, reaching about 12% at 300 kV. These instrument-limited values are not what is achieved on biological specimens, where contrast, dose, and specimen quality set the practical resolution. Computed values are estimates from standard formulas, and instrument specifications vary.

**Example**

#### Example 2: Cryo-EM Data Collection Planning

This calculation relates pixel size, dose, and exposure time for a counting-mode direct electron detector.

```python
pixel_size_A = 0.83        # Å per pixel at the specimen
total_dose = 50.0          # e-/Å^2 over the whole exposure
n_frames = 40              # movie frames
dose_rate = 8.0            # e-/pixel/s at the detector

nyquist_A = 2 * pixel_size_A
dose_per_pixel = total_dose * pixel_size_A**2
exposure_s = dose_per_pixel / dose_rate
dose_per_frame = total_dose / n_frames

print(f"Pixel size             : {pixel_size_A:.2f} Å/px")
print(f"Nyquist resolution     : {nyquist_A:.2f} Å")
print(f"Dose per pixel         : {dose_per_pixel:.2f} e-/px")
print(f"Exposure time          : {exposure_s:.2f} s")
print(f"Dose per frame         : {dose_per_frame:.3f} e-/Å²")
```

**Output**



```
Pixel size             : 0.83 Å/px
Nyquist resolution     : 1.66 Å
Dose per pixel         : 34.44 e-/px
Exposure time          : 4.31 s
Dose per frame         : 1.250 e-/Å²
```

The values illustrate the trade-off: a smaller pixel size raises the theoretical Nyquist limit but reduces the field of view and the number of particles per image. The dose rate and exposure time ignore detector dead time and calibration offsets, which differ among instruments.

**Example**

#### Example 3: Kanaya–Okayama Electron Range

```python
def ko_range_um(a, z, rho, e_kev):
    return 0.0276 * a * e_kev**1.67 / (z**0.889 * rho)

materials = {
    "Carbon (rho = 2.0)": (12.011, 6, 2.0),
    "Gold (rho = 19.32)": (196.97, 79, 19.32),
}
for name, (a, z, rho) in materials.items():
    for e in (10, 20):
        print(f"{name:<20} {e:>2} keV  {ko_range_um(a, z, rho, e):.2f} um")
```

**Output**



```
Carbon (rho = 2.0)   10 keV  1.58 um
Carbon (rho = 2.0)   20 keV  5.02 um
Gold (rho = 19.32)   10 keV  0.27 um
Gold (rho = 19.32)   20 keV  0.86 um
```

Raising the beam energy or lowering the atomic number and density enlarges the interaction volume. The carbon value is a rough stand-in for light-element biological material, since real specimens vary in composition and density. This is why low accelerating voltages are used to image delicate surface detail on biological specimens, and why heavy-metal coatings confine the signal to the surface layer. The Kanaya–Okayama range estimates total electron penetration, not the depth from which secondary electrons escape.

**Example**

#### Example 4: Thin-Section TEM of Cultured Mammalian Cells

*Goal:* visualize mitochondria, endoplasmic reticulum, nucleus, and plasma membrane ultrastructure.

| Stage | Protocol Summary |
| --- | --- |
| Fixation | Cells in monolayer fixed with 2.5% glutaraldehyde in 0.1 M buffer, 1 h at room temperature |
| Post-fixation | 1% OsO₄ for 1 h on ice |
| Contrast | *En bloc* 1% uranyl acetate, 1 h |
| Dehydration and embedding | Ethanol series, then epoxy resin infiltration and polymerization at 60 °C |
| Sectioning | 70 nm sections on 200–300 mesh grids |
| Post-staining | Uranyl acetate then lead citrate |
| Imaging | 80–120 kV TEM; magnifications of about 5,000–50,000× |

**Output**

Expected images show a nucleus bounded by a double membrane with occasional pores and dense heterochromatin. Mitochondria appear as oval profiles with a double membrane and internal cristae, and the endoplasmic reticulum appears as flattened cisternae, studded with ribosomes where rough. The plasma membrane appears as a thin double line. Exact appearance varies with cell type, plane of section, and preservation quality.

**Example**

#### Example 5: SEM of Bacterial Biofilm or Cell Surface

*Goal:* reveal cell shape, surface projections, and arrangement of cells on a surface.

1. Grow cells on a glass or silicon coverslip.
2. Fix with 2.5% glutaraldehyde, then post-fix with OsO₄.
3. Dehydrate in a graded ethanol series and critical-point dry with liquid CO₂.
4. Mount on a stub with carbon tape and apply a conductive coat a few nanometers thick.
5. Image at about 2–5 kV with the secondary electron detector.

**Output**

Expected images show individual cells with clear three-dimensional shape, such as rods or cocci, with extracellular matrix strands connecting neighboring cells in a biofilm. Eukaryotic cells would show surface features such as microvilli, ruffles, or cilia. Drying artifacts can cause shrinkage or collapse of delicate structures, and results depend on the quality of fixation and drying.

### Experimental Design and Modality Selection

```mermaid
flowchart TD
    A["Biological question"] --> B{"Need surface topography?"}
    B -->|Yes| C["SEM: fixed, dried and coated, or cryo-SEM"]
    B -->|No| D{"Need internal ultrastructure?"}
    D -->|"Purified particles only"| L["Negative-stain TEM for quick checks"]
    D -->|Yes| E{"Need native hydrated state or near-atomic detail?"}
    E -->|Yes| F{"Purified macromolecules or intact cells?"}
    F -->|Purified| G["Cryo-EM single-particle analysis or MicroED"]
    F -->|"Intact cells"| H["Cryo-FIB milling plus cryo-ET"]
    E -->|No| I{"Large 3D volume needed?"}
    I -->|Yes| J["Volume EM: SBF-SEM, FIB-SEM, array tomography"]
    I -->|No| K["Resin thin-section TEM with immunogold if needed"]
```

### Safety Considerations

- Electron microscopes operate at high voltage and produce X-rays. Instruments are shielded and interlocked, and these protections must not be bypassed.
- Osmium tetroxide is volatile and toxic and must be handled in a fume hood. Uranyl acetate is chemically toxic and radiologically hazardous (depleted uranium) and requires designated handling and disposal. Alternative contrast agents exist.
- Glutaraldehyde is a sensitizer and irritant. Cacodylate buffers contain arsenic and require appropriate disposal.
- Liquid nitrogen poses cold-burn and asphyxiation risks. Liquid ethane is flammable and must be used with strict protocols.
- Critical point dryers and high-pressure freezers operate at high pressure and require training and maintenance.

### Best Practices

- Select the modality based on the biological question, whether surface or interior, native or fixed, and bulk volume or atomic detail.
- Match fixation and preparation to the feature of interest, and validate structure against known morphology.
- Keep electron dose as low as the experiment allows for beam-sensitive specimens.
- Calibrate magnification and record pixel size, voltage, and dose in the image metadata.
- Include appropriate controls, such as immunolabeling specificity controls and independent half-maps in cryo-EM.
- Report resolution using standard criteria, such as FSC at 0.143 for gold-standard half-map comparison.
- Deposit maps and models in public archives (EMDB, PDB) and archive raw data with metadata.

**Key Points**

- Electron wavelength is thousands of times shorter than that of visible light, but aberrations, contrast, and radiation damage determine practical resolution.
- TEM reveals internal ultrastructure through thin specimens, and SEM reveals surface topography with a large depth of field.
- Biological specimens need stabilization (chemical fixation or vitrification) and either heavy-metal contrast or phase-contrast imaging.
- Cryo-EM and cryo-ET preserve native hydrated structure and have transformed structural and cellular biology.
- Volume EM and CLEM link nanometer-scale structure with large-scale tissue organization and molecular identity.
- Artifacts are common, so controls, correct calibration, and careful interpretation are essential.

**Conclusion**

Electron microscopy opened the cell's interior and surface to direct observation at nanometer and atomic scales. It established the common architecture of membranes, the organelles of eukaryotes, the simpler organization of bacteria, and the particulate nature of viruses. Understanding wavelength, lens aberrations, contrast mechanisms, specimen preparation, and image analysis allows researchers to choose the right method, avoid artifacts, and interpret ultrastructure reliably.

**Related Topics**

- Cryo-electron tomography and subtomogram averaging workflows
- Single-particle cryo-EM image processing and model building
- Cryo-FIB milling and lamella preparation
- Correlative light and electron microscopy (CLEM)
- Volume EM and connectomics
- Contrast transfer function theory and phase plates
- Electron diffraction and MicroED
- Energy-filtered TEM, EDS, and EELS
- Ultrastructure of organelles and the cell envelope
- Stereology and quantitative morphometry