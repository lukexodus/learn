## Light Microscopy


Light microscopy (also called optical microscopy) uses visible light and a system of glass lenses to produce magnified images of specimens that are too small to be resolved by the naked eye. It is the foundational imaging method of cell biology, histology, microbiology, and pathology. The technique covers a family of methods, from the simple brightfield microscope used in school laboratories to advanced super-resolution systems that image single molecules inside living cells.

**Key Points**

- Light microscopes magnify using an objective lens and an eyepiece (ocular) lens in series.
- The practical limit of conventional light microscopy is resolution (about 200 nm laterally), not magnification.
- Resolution depends on wavelength ($\lambda$) and numerical aperture (NA), not on the number printed as "magnification."
- Most biological specimens are nearly transparent, so contrast-generating methods (staining, phase contrast, DIC, fluorescence) are essential.
- Proper illumination (Köhler illumination) is required to reach the resolution an objective is designed for.

---

### Historical Development

| Period | Contributor | Contribution |
| --- | --- | --- |
| 1590s | Zacharias Janssen (attributed) | Early compound microscope |
| 1665 | Robert Hooke | *Micrographia*; coined the term "cell" from cork observations |
| 1670s | Antonie van Leeuwenhoek | Single-lens microscopes (up to roughly 270x); first observations of bacteria, protozoa, and sperm cells |
| 1830s | Achromatic lenses (e.g., J. J. Lister) | Reduced chromatic and spherical aberration |
| 1873 | Ernst Abbe | Theory of image formation and the diffraction limit |
| 1893 | August Köhler | Köhler illumination |
| 1930s | Frits Zernike | Phase contrast microscopy (Nobel Prize in Physics, 1953) |
| 1950s | Georges Nomarski | Differential interference contrast (DIC) |
| 1957 | Marvin Minsky | Confocal microscope patent |
| 1990s | GFP and derivatives (Shimomura, Chalfie, Tsien; Nobel 2008) | Genetically encoded fluorescent labels for live cells |
| 2000s | Betzig, Hell, Moerner (Nobel Prize in Chemistry, 2014) | Super-resolution fluorescence microscopy |

---

### Anatomy of the Compound Light Microscope

A compound microscope forms the image in two stages. The objective lens creates a magnified real intermediate image, and the eyepiece magnifies that image again for the eye (or a camera).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 520" width="640" height="520" role="img">
<title>Compound Light Microscope Light Path (svg_diagram)</title>
<rect width="640" height="520" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Compound Light Microscope Light Path (svg_diagram)</text>
<ellipse cx="200" cy="60" rx="34" ry="14" fill="#e8f0fe" stroke="#333333" />
<rect x="170" y="90" width="60" height="34" fill="#dddddd" stroke="#333333" />
<line x1="140" y1="150" x2="260" y2="150" stroke="#555555" stroke-dasharray="6,4" />
<rect x="178" y="190" width="44" height="46" fill="#dddddd" stroke="#333333" />
<rect x="165" y="259" width="70" height="3" fill="#9ecbff" stroke="#333333" stroke-width="0.5" />
<ellipse cx="200" cy="264" rx="14" ry="3" fill="#7bc47f" stroke="#2e6b32" stroke-width="0.5" />
<rect x="130" y="266" width="140" height="8" fill="#cfe8ff" stroke="#333333" />
<rect x="172" y="310" width="56" height="26" fill="#dddddd" stroke="#333333" />
<rect x="176" y="364" width="48" height="10" fill="#bbbbbb" stroke="#333333" />
<ellipse cx="200" cy="404" rx="24" ry="8" fill="#e8f0fe" stroke="#333333" />
<rect x="170" y="436" width="60" height="34" fill="#fff3cd" stroke="#333333" />
<g stroke="#c77700" stroke-width="2" fill="none" marker-end="url(#arr)">
<line x1="200" y1="436" x2="200" y2="414" />
<line x1="200" y1="394" x2="200" y2="376" />
<line x1="200" y1="364" x2="200" y2="338" />
<line x1="180" y1="310" x2="198" y2="268" />
<line x1="220" y1="310" x2="202" y2="268" />
<line x1="190" y1="259" x2="182" y2="238" />
<line x1="210" y1="259" x2="218" y2="238" />
<line x1="200" y1="190" x2="200" y2="153" />
<line x1="200" y1="148" x2="200" y2="126" />
<line x1="200" y1="90" x2="200" y2="76" />
</g>
<g stroke="#999999" stroke-width="1">
<line x1="236" y1="60" x2="296" y2="60" />
<line x1="230" y1="107" x2="296" y2="107" />
<line x1="262" y1="150" x2="296" y2="150" />
<line x1="224" y1="213" x2="296" y2="213" />
<line x1="272" y1="270" x2="296" y2="270" />
<line x1="230" y1="323" x2="296" y2="323" />
<line x1="226" y1="369" x2="296" y2="369" />
<line x1="226" y1="404" x2="296" y2="404" />
<line x1="232" y1="453" x2="296" y2="453" />
</g>
<g font-family="sans-serif" font-size="13" fill="#111111">
<text x="300" y="64">Observer's eye (final image on retina)</text>
<text x="300" y="111">Eyepiece / ocular lens (e.g., 10x)</text>
<text x="300" y="154">Intermediate image plane (real, inverted)</text>
<text x="300" y="217">Objective lens (4x, 10x, 40x, 100x oil)</text>
<text x="300" y="274">Specimen, slide and coverslip on stage</text>
<text x="300" y="327">Condenser lens + aperture diaphragm</text>
<text x="300" y="373">Field diaphragm</text>
<text x="300" y="408">Collector lens</text>
<text x="300" y="457">Light source (LED or halogen)</text>
</g>
<text x="320" y="500" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Schematic: transmitted-light (brightfield) path, upright microscope</text>
</svg>

### Components and Functions

| Component | Function |
| --- | --- |
| Light source | Provides illumination (LED, halogen, or mercury/metal-halide for fluorescence) |
| Collector lens and field diaphragm | Gather light; the field diaphragm limits the illuminated area and reduces stray light |
| Condenser | Focuses light onto the specimen; its aperture diaphragm controls the cone angle of illumination (and thus contrast and effective NA) |
| Stage | Holds the slide; mechanical stage allows precise X–Y movement |
| Objective lens | Collects light from the specimen and forms the primary magnified image; the most important determinant of image quality |
| Nosepiece (turret) | Holds multiple objectives |
| Tube / tube lens | In infinity-corrected systems, the tube lens focuses the parallel beam from the objective to form the intermediate image |
| Eyepiece (ocular) | Magnifies the intermediate image (typically 10x); may contain a graticule |
| Focus knobs | Coarse and fine adjustment of the specimen–objective distance |
| Camera port / detector | Records digital images (CMOS or CCD sensors) |

---

### Optical Principles

#### Magnification

Total magnification is the product of the objective and eyepiece magnifications:

$$M_{total} = M_{objective} \times M_{eyepiece}$$

For the relationship between image size, actual size, and magnification, the standard formula is:

$$M = \frac{I}{A}$$

where $I$ is the size of the image (or drawing) and $A$ is the actual size of the object, both in the same units.

**Example**

A student draws a cell that measures 60 mm across on the page. The cell's actual diameter is 0.15 mm (150 µm).

$$M = \frac{60\ \text{mm}}{0.15\ \text{mm}} = 400\times$$

#### Numerical Aperture

The numerical aperture describes the light-gathering ability of an objective:

$$NA = n \sin\theta$$

where $n$ is the refractive index of the medium between the specimen and the objective front lens, and $\theta$ is the half-angle of the widest cone of light the objective can accept.

| Medium | Refractive index ($n$) |
| --- | --- |
| Air | ~1.00 |
| Water | ~1.33 |
| Glycerol | ~1.47 |
| Immersion oil (standard) | ~1.515 |

Because $\sin\theta < 1$, an air objective cannot exceed NA = 1.0. Oil immersion objectives can reach NA of approximately 1.4–1.45 because the oil's refractive index matches that of glass, which reduces refraction losses at the glass–air interface.

#### Resolution

Resolution is the smallest distance between two points that can still be distinguished as separate. Two common formulations are:

$$d_{Rayleigh} = \frac{0.61\,\lambda}{NA}$$



$$d_{Abbe} = \frac{\lambda}{2\,NA}$$

where $\lambda$ is the wavelength of light. (The Rayleigh criterion applies to self-luminous point sources such as fluorescent spots; the Abbe formula describes the smallest resolvable periodic structure in a coherently illuminated specimen. In practice, values quoted for a given microscope depend on which criterion and which illumination condition are assumed, so figures vary between sources.)

**Example**

Green light ($\lambda = 550$ nm) with a 100x oil objective of NA = 1.4:

$$d_{Rayleigh} = \frac{0.61 \times 550\ \text{nm}}{1.4} \approx 240\ \text{nm}$$

Shorter wavelengths (blue, 450 nm) give better resolution than longer ones (red, 650 nm). Increasing the NA also improves resolution.

#### Typical Objective Characteristics

| Objective | Typical NA | Rayleigh resolution at 550 nm | Working distance (approx.) | Use |
| --- | --- | --- | --- | --- |
| 4x (scanning) | 0.10 | ~3.4 µm | Long (~15–30 mm) | Locating the specimen, tissue overview |
| 10x (low power) | 0.25 | ~1.3 µm | ~5–10 mm | Tissue architecture, large cells |
| 40x (high power) | 0.65 | ~0.52 µm | ~0.5–0.7 mm | Cell detail, nuclei |
| 100x oil | 1.25–1.40 | ~0.24–0.27 µm | ~0.1–0.2 mm | Bacteria, subcellular detail |

Exact NA and working distance values differ between manufacturers and objective classes.

#### Useful Magnification and Empty Magnification

The useful total magnification range is commonly given as:

$$500 \times NA \;\le\; M_{total} \;\le\; 1000 \times NA$$

Magnifying beyond $1000 \times NA$ produces **empty magnification**: a larger image with no additional detail, because the limit is set by diffraction.

**Example**

For NA = 1.4, the useful range is 700x to 1400x. A 100x objective with a 10x eyepiece (1000x) is within this range.

#### Field of View

$$FOV = \frac{FN}{M_{objective}}$$

where $FN$ is the eyepiece field number (commonly 18–22 mm).

**Example**

With $FN = 20$ mm and a 40x objective, $FOV = 20/40 = 0.5$ mm = 500 µm. This value is useful for estimating specimen sizes without a micrometer.

#### Depth of Field

Depth of field is the thickness of specimen that appears acceptably in focus simultaneously. A simplified wave-optics term is:

$$d_{field} \approx \frac{\lambda\, n}{NA^{2}}$$

Depth of field falls rapidly as NA increases, so high-power objectives show only a very thin optical slice, and focusing up and down is required to see a thicker specimen.

#### Aberrations and Objective Classes

| Aberration | Cause | Correction |
| --- | --- | --- |
| Chromatic aberration | Different wavelengths focus at different distances | Achromat (2 colours), Fluorite/semi-apochromat, Apochromat (3+ colours) |
| Spherical aberration | Peripheral rays focus differently from central rays | Lens design; correction collars; correct coverslip thickness |
| Field curvature | Flat specimen focuses on a curved surface | "Plan" objectives |
| Coma, astigmatism | Off-axis imaging defects | Higher-grade objective design |

**Reading an objective's markings**

A typical engraving such as `Plan Apo 100x/1.40 Oil ∞/0.17` indicates:

- `Plan Apo`: flat-field, apochromatic correction
- `100x`: magnification
- `1.40`: numerical aperture
- `Oil`: requires immersion oil
- `∞`: infinity-corrected optics
- `0.17`: designed for a coverslip thickness of 0.17 mm (No. 1.5)

---

### Köhler Illumination

Köhler illumination is a method of aligning and adjusting the illumination path so that the specimen is evenly lit, the light source's filament is not seen in the image, and the objective achieves its full resolving power.

**Procedure (transmitted-light microscope)**

1. Place a specimen on the stage and focus with the 10x objective.
2. Close the field diaphragm until its polygon edge is visible.
3. Raise or lower the condenser until the edges of the field diaphragm appear sharp.
4. Centre the diaphragm image using the condenser centring screws.
5. Open the field diaphragm until it just disappears beyond the edge of the field of view.
6. Adjust the condenser aperture diaphragm to roughly 70–80% of the objective's NA (view the objective back focal plane, or judge by balancing contrast and resolution).
7. Repeat steps 2–6 whenever the objective is changed.

**Effects of the aperture diaphragm**

- Too closed: high contrast, but reduced resolution and diffraction artefacts.
- Too open: maximum resolution, but low contrast and glare.

---

### Contrast Techniques

Cells are mostly water and have little intrinsic absorbance. They are **phase objects**: they slow light slightly, producing phase shifts but few amplitude changes. Contrast techniques convert these differences into visible intensity changes.

| Technique | Principle | Best for | Limitations |
| --- | --- | --- | --- |
| Brightfield | Absorbance of light by stained or pigmented structures | Stained sections, pigmented cells (e.g., chloroplasts) | Poor contrast for unstained living cells |
| Darkfield | Hollow cone of light; only scattered light enters the objective | Unstained small objects, bacteria, spirochaetes, flagella | Bright halo, requires clean slides, limited internal detail |
| Phase contrast | Converts phase shifts (~$\lambda/4$) into amplitude differences using a phase ring and annulus | Living, unstained cells in culture; organelle movement | Halo and shade-off artefacts; thick specimens problematic |
| DIC (Nomarski) | Polarised light split by prisms; contrast from refractive-index gradients | Thick living specimens, oocytes, embryos; pseudo-3D relief | Requires polarisation-compatible (non-birefringent) vessels |
| Polarised light | Birefringence rotates polarisation | Starch grains (Maltese cross), collagen, muscle sarcomeres, crystals | Only birefringent materials show contrast |
| Fluorescence | Excitation at one wavelength, emission at a longer one | Specific molecules, proteins, DNA, live-cell reporters | Photobleaching, phototoxicity, requires labelling |

#### Phase Contrast

A phase annulus in the condenser produces a hollow cone of light. A phase plate (ring) in the objective back focal plane retards the undiffracted (background) light by about a quarter wavelength relative to the diffracted light, so that the two interfere and convert phase differences into brightness differences. Positive phase contrast typically renders structures with higher refractive index darker.

#### Differential Interference Contrast

DIC splits polarised light into two slightly displaced beams (shear is typically less than the resolution limit) using a Wollaston or Nomarski prism. After passing through the specimen they are recombined, and optical-path-length gradients appear as relief-like shading. DIC offers shallow depth of field and good optical sectioning of thick transparent specimens.

#### Technique Selection

```mermaid
flowchart TD
    A["Specimen"] --> B{"Is the specimen stained or naturally pigmented?"}
    B -->|Yes| C["Brightfield"]
    B -->|No| D{"Are specific molecules or structures to be labelled?"}
    D -->|Yes| E["Fluorescence microscopy"]
    D -->|No| F{"Living and thin?"}
    F -->|Yes| G["Phase contrast"]
    F -->|"Living and thick"| H["DIC"]
    F -->|"Very small particles or bacteria"| I["Darkfield"]
    F -->|"Birefringent material"| J["Polarised light"]
    E --> K{"Is optical sectioning or 3D needed?"}
    K -->|Yes| L["Confocal, light-sheet, or two-photon"]
    K -->|No| M["Widefield epifluorescence"]
```

---

### Fluorescence Microscopy

#### Principle

A fluorophore absorbs a photon at an excitation wavelength, rises to an excited electronic state, loses some energy as heat, and emits a photon at a longer wavelength. The difference between excitation and emission peaks is the **Stokes shift**:

$$\Delta\lambda_{Stokes} = \lambda_{emission} - \lambda_{excitation}$$

Filters exploit this shift to separate the weak emitted light from the intense excitation light.

#### Epifluorescence Light Path

In epifluorescence, the same objective focuses the excitation light onto the specimen and collects the emitted light.

```mermaid
flowchart LR
    A["Light source"] --> B["Excitation filter"]
    B --> C["Dichroic mirror"]
    C --> D["Objective"]
    D --> E["Fluorescent specimen"]
    E --> F["Objective"]
    F --> G["Dichroic mirror (transmits emission)"]
    G --> H["Emission (barrier) filter"]
    H --> I["Eyepiece or camera"]
```

A **filter cube** typically combines the excitation filter, dichroic mirror, and emission filter into one matched set.

#### Common Fluorophores

| Fluorophore | Approx. excitation (nm) | Approx. emission (nm) | Typical target |
| --- | --- | --- | --- |
| DAPI | ~358 | ~461 | DNA (nucleus), blue |
| Hoechst 33342 | ~350 | ~461 | DNA in live cells |
| EGFP | ~488 | ~509 | Genetically fused protein tag, green |
| FITC / Alexa Fluor 488 | ~495 | ~519 | Antibody labels, green |
| TRITC / Alexa Fluor 555 | ~555 | ~580 | Antibody labels, orange-red |
| mCherry | ~587 | ~610 | Genetically encoded red tag |
| Chlorophyll (autofluorescence) | Blue/red light | ~680 (red) | Chloroplasts in plants and algae |

Peak values are approximate and depend on environment (pH, solvent, conjugation).

#### Labelling Strategies

- **Direct immunofluorescence:** a fluorophore-conjugated primary antibody binds the target antigen.
- **Indirect immunofluorescence:** an unlabelled primary antibody binds the target, then a fluorophore-conjugated secondary antibody binds the primary, amplifying the signal.
- **Fluorescent proteins (GFP and relatives):** a gene encoding the fluorescent protein is fused to the gene of interest, so the protein is labelled in living cells.
- **FISH (fluorescence in situ hybridisation):** fluorescent nucleic-acid probes hybridise to specific DNA or RNA sequences.
- **Organelle dyes:** MitoTracker (mitochondria), LysoTracker (acidic compartments), phalloidin conjugates (F-actin).

#### Practical Issues

- **Photobleaching:** irreversible loss of fluorescence under illumination; reduced by lower intensity, shorter exposures, and antifade mounting media.
- **Phototoxicity:** light-induced damage (often via reactive oxygen species) in live cells.
- **Autofluorescence:** natural fluorescence of tissue components, which can obscure weak signals.
- **Bleed-through (crosstalk):** emission from one dye detected in another channel; minimised by sequential imaging and careful filter selection.

---

### Advanced Light Microscopy

| Method | Key idea | Typical benefit |
| --- | --- | --- |
| Confocal laser scanning | A pinhole rejects out-of-focus light | Optical sections, 3D reconstruction (Z-stacks) |
| Spinning-disk confocal | Many pinholes scan in parallel | Faster live-cell imaging, lower phototoxicity |
| Two-photon (multiphoton) | Excitation only at the focal point using near-infrared pulses | Deeper tissue imaging, reduced out-of-focus photodamage |
| TIRF (total internal reflection fluorescence) | Evanescent wave excites only about 100–200 nm near the coverslip | Membrane and surface events |
| Light-sheet (SPIM) | Thin sheet of light illuminates from the side | Gentle imaging of large living samples such as embryos |
| SIM (structured illumination) | Patterned light and computational reconstruction | About 2x resolution improvement (~100 nm) |
| STED | A depletion beam shrinks the effective fluorescent spot | Tens of nanometres resolution |
| PALM / STORM (single-molecule localisation) | Individual fluorophores are switched on sparsely and localised with high precision | Roughly 20 nm resolution |
| FRAP, FRET, FLIM | Quantitative fluorescence methods | Protein mobility, molecular interactions, local environment |

Super-resolution methods do not violate the laws of optics. They work around the conventional diffraction limit through nonlinear fluorophore behaviour or computational localisation.

---

### Specimen Preparation and Staining

#### Types of Preparation

| Preparation | Description | Example |
| --- | --- | --- |
| Wet mount | Living specimen in a drop of liquid under a coverslip | Pond water, onion epidermis, yeast |
| Smear | Thin film of cells spread and dried or fixed on the slide | Blood smear, bacterial smear |
| Squash | Tissue gently crushed to a monolayer | Root-tip squash for mitotic chromosomes |
| Sections | Thin slices cut by microtome or cryostat | Histological tissue sections |
| Cell culture | Live or fixed cells grown on coverslips or in dishes | HeLa cells, fibroblasts |

#### Histological Workflow (Paraffin Sections)

1. **Fixation:** preserves structure (e.g., formaldehyde/formalin, glutaraldehyde, ethanol-based fixatives).
2. **Dehydration:** graded ethanol series removes water.
3. **Clearing:** a solvent such as xylene replaces ethanol (and is miscible with paraffin).
4. **Embedding:** infiltration with molten paraffin wax and formation of a block.
5. **Sectioning:** microtome cuts sections, typically 3–10 µm thick.
6. **Mounting:** sections are floated onto slides.
7. **Staining:** after deparaffinisation and rehydration, stains are applied.
8. **Mounting medium and coverslip:** preserves the stained section for observation.

Frozen (cryo) sections use a cryostat and skip the embedding chemistry, which is useful for rapid diagnosis and for preserving enzyme activity or antigens.

#### Common Stains

| Stain | Targets / Result | Application |
| --- | --- | --- |
| Haematoxylin and eosin (H&E) | Haematoxylin: basic structures such as nucleus (blue-purple); eosin: cytoplasm and extracellular proteins (pink) | General histology and pathology |
| Methylene blue | Nuclei and nucleic acids (blue) | Cheek cells, bacteria |
| Iodine (Lugol's) | Starch (blue-black) | Plant cells |
| Gram stain | Differentiates bacteria by cell wall: Gram-positive (purple), Gram-negative (pink) | Bacteriology |
| Ziehl–Neelsen | Acid-fast bacteria (red) | *Mycobacterium* |
| Giemsa | Blood parasites, chromosomes | Malaria smears, karyotyping |
| Feulgen | DNA (magenta) | Nuclear DNA quantification |
| Acetic orcein / carmine | Chromosomes | Root-tip squashes |
| Sudan dyes | Lipids | Fat in tissues |
| PAS (periodic acid–Schiff) | Polysaccharides, glycogen | Carbohydrate histochemistry |
| Neutral red, Janus green B | Vital stains (living cells) | Lysosomes; mitochondria |

**Types of staining**

- **Simple stain:** one dye (e.g., methylene blue).
- **Differential stain:** distinguishes cell types (e.g., Gram stain).
- **Vital stain:** used on living cells at low toxicity.
- **Counterstain:** a second contrasting dye (e.g., eosin after haematoxylin).

Some fixatives and stains are toxic, carcinogenic, or flammable. Follow local laboratory safety rules and safety data sheets.

---

### Measuring Specimens: Calibration

An eyepiece graticule (ocular micrometer) is a scale etched on a glass disc inside the eyepiece. Its divisions have no absolute length until calibrated against a **stage micrometer** (a slide with a ruled scale, commonly 0.01 mm = 10 µm per division) at each objective magnification.

**Procedure**

1. Place the stage micrometer on the stage and focus on its scale.
2. Align the zero marks of the two scales.
3. Find a second position where two lines coincide exactly.
4. Count divisions of each scale between the two coincident positions.
5. Compute the calibration factor.

$$\text{Calibration factor (µm per eyepiece unit)} = \frac{\text{stage micrometer length (µm)}}{\text{eyepiece units}}$$

**Example**

At 40x, 40 eyepiece units span 10 stage divisions (10 × 10 µm = 100 µm).

$$\text{Factor} = \frac{100\ \mu m}{40} = 2.5\ \mu m\ \text{per unit}$$

A cell that spans 12 eyepiece units is $12 \times 2.5 = 30\ \mu m$ long.

**Unit conversions**

$$1\ \text{mm} = 1000\ \mu m, \qquad 1\ \mu m = 1000\ nm$$

#### Typical Biological Sizes (for scale)

| Structure | Approximate size | Resolvable by light microscopy? |
| --- | --- | --- |
| Animal cell | 10–30 µm | Yes |
| Plant cell | 10–100 µm | Yes |
| Nucleus | 5–10 µm | Yes |
| Bacterium | 0.5–5 µm | Yes (shape; limited internal detail) |
| Mitochondrion | ~0.5–1 µm wide | Marginally |
| Ribosome | ~20–25 nm | No (requires electron microscopy or specialised methods) |
| Virus | ~20–300 nm | Generally no (conventional); individual particles can be detected as fluorescent spots but not resolved structurally |

---

### Operating Procedure

1. Carry the microscope with two hands (one on the arm, one under the base).
2. Turn on the light and set the lowest-power (scanning) objective into position.
3. Place the slide on the stage and secure it with the clips.
4. Using the coarse focus, bring the specimen into focus, then refine with the fine focus.
5. Set up Köhler illumination.
6. Centre the area of interest and move to a higher power. Only the fine focus should be needed on parfocal objectives.
7. For oil immersion: place one small drop of immersion oil on the coverslip, rotate the 100x objective into the oil, and focus with the fine focus only.
8. After use, lower the stage, return to the lowest-power objective, clean oil from the objective with lens tissue (and approved lens cleaner), switch off the lamp, and cover the instrument.

**Care and troubleshooting**

| Problem | Likely cause | Remedy |
| --- | --- | --- |
| Uneven or dark field | Misaligned condenser or incomplete Köhler adjustment | Re-centre and refocus the condenser |
| Dust or spots that rotate with the eyepiece | Dirty eyepiece | Clean the eyepiece lens |
| Dust fixed in the image regardless of movement | Dirty slide or objective | Clean the slide or objective |
| Blurry at 100x | Wrong coverslip thickness, missing or contaminated oil, air bubbles in oil | Use No. 1.5 coverslip; apply fresh oil; remove bubbles |
| Low contrast | Aperture diaphragm too open | Close the diaphragm partially |
| Poor resolution despite high magnification | Condenser too low or too closed; wrong objective | Re-adjust Köhler illumination |

---

### Scientific Drawings and Scale Bars

Good biological drawings follow these conventions:

- Use a sharp pencil and clear continuous lines; no shading.
- Draw in proportion; label with ruled, uncrossed label lines.
- Include a title, the specimen name, magnification, and the stain used.
- Include a scale bar (e.g., 10 µm) calculated from calibration, instead of or in addition to a magnification value. A scale bar remains correct if the image is resized.

---

### Software Example: Resolution and Calibration

**Example**

```python
def rayleigh_resolution_nm(wavelength_nm, na):
    return 0.61 * wavelength_nm / na

def abbe_resolution_nm(wavelength_nm, na):
    return wavelength_nm / (2 * na)

def calibration_factor_um(stage_length_um, eyepiece_units):
    return stage_length_um / eyepiece_units

objectives = {"4x": 0.10, "10x": 0.25, "40x": 0.65, "100x oil": 1.40}

for name, na in objectives.items():
    r = rayleigh_resolution_nm(550, na)
    a = abbe_resolution_nm(550, na)
    print(f"{name:9s} NA={na:4.2f}  Rayleigh={r:7.1f} nm  Abbe={a:7.1f} nm")

factor = calibration_factor_um(100, 40)
print(f"Calibration at 40x: {factor} um per eyepiece unit")
print(f"Cell length (12 units): {12 * factor} um")
```

**Output**



```
4x        NA=0.10  Rayleigh= 3355.0 nm  Abbe= 2750.0 nm
10x       NA=0.25  Rayleigh= 1342.0 nm  Abbe= 1100.0 nm
40x       NA=0.65  Rayleigh=  516.2 nm  Abbe=  423.1 nm
100x oil  NA=1.40  Rayleigh=  239.6 nm  Abbe=  196.4 nm
Calibration at 40x: 2.5 um per eyepiece unit
Cell length (12 units): 30.0 um
```

---

### Advantages, Limitations, and Comparison with Electron Microscopy

| Feature | Light microscopy | Electron microscopy |
| --- | --- | --- |
| Illumination | Visible light (~400–700 nm) | Electron beam (wavelength far shorter) |
| Best resolution | ~200 nm (conventional); ~20–100 nm with super-resolution | Sub-nanometre to ~1 nm range achievable |
| Living specimens | Yes (many techniques) | Generally no (vacuum, fixation; cryo-EM uses frozen-hydrated samples) |
| Colour | Natural or stain colours; multicolour fluorescence | Greyscale images (colour added artificially) |
| Specimen preparation | Simple to moderate | Complex, expensive |
| Cost and accessibility | Low to moderate | High |
| Typical use | Cells, tissues, dynamic processes | Ultrastructure, viruses, macromolecular complexes |

**Limitations of light microscopy**

- Diffraction sets the practical resolution limit near half the wavelength of light.
- Transparent specimens give poor contrast without staining or special optics.
- Fixation and staining can introduce **artefacts** (shrinkage, distortion, precipitates) and kill the cells.
- Thick specimens scatter light and produce out-of-focus blur.
- Fluorescence imaging can bleach labels and damage living cells.

---

### Common Misconceptions

- **"More magnification means more detail."** Detail is limited by resolution; magnification beyond the useful range is empty.
- **"Resolution and magnification are the same."** Magnification enlarges; resolution is the ability to distinguish two close points.
- **"Oil immersion just magnifies more."** Oil increases NA by matching refractive indices, improving resolution and light collection.
- **"Stains show the true living structure."** Many stains require fixation, which can alter or kill the specimen.
- **"Super-resolution breaks the laws of physics."** It circumvents the conventional diffraction limit by exploiting fluorophore photophysics and computation.

---

**Conclusion**

Light microscopy combines optics, specimen preparation, and contrast generation. The central quantities are magnification (set by objective and eyepiece), resolution (set by $\lambda$ and NA), and contrast (set by staining or optical methods). Mastery of Köhler illumination, objective selection, specimen preparation, and calibration allows reliable observation and measurement of cells and tissues, while advanced fluorescence and super-resolution methods extend the technique to dynamic, molecular-scale biology.

**Related Topics**

- Electron microscopy (transmission and scanning) and cryo-electron microscopy
- Cell theory and the historical development of microscopy
- Histology and tissue staining protocols
- Immunofluorescence and immunohistochemistry
- Fluorescent proteins and live-cell reporters
- Confocal, light-sheet, and super-resolution microscopy
- Image analysis and quantification (e.g., ImageJ/Fiji)
- Cell fractionation and organelle identification
- Microscopy artefacts and quality control