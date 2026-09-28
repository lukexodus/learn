## Photosynthetic Pigments and Absorption Spectra

### Overview

Photosynthetic pigments are the light-absorbing molecules that capture photons and initiate the photochemical events of the light-dependent reactions. Each pigment class possesses a distinct molecular structure conferring a characteristic absorption spectrum, and their combined, complementary absorption profiles allow photosynthetic organisms to harvest a broader range of the visible light spectrum than any single pigment could capture alone. Understanding pigment structure-function relationships also explains why photosynthetic organisms are colored as they are — the colors observed reflect wavelengths reflected or transmitted, not absorbed.

### Fundamental Principles of Light Absorption

- Visible light spans approximately 400-700 nm, the range referred to as **photosynthetically active radiation (PAR)**
- A pigment's **absorption spectrum** describes the amount of light absorbed as a function of wavelength; an **action spectrum** describes the rate of photosynthesis (measurable as $O_2$ evolution or $CO_2$ fixation) as a function of wavelength
- The close correspondence between the absorption spectrum of chlorophyll and the action spectrum of photosynthesis (first classically demonstrated by T.W. Engelmann's experiment using filamentous algae and aerotactic bacteria) provided early direct evidence that chlorophyll absorption drives photosynthetic activity
- When a pigment absorbs a photon, an electron is excited from a ground-state to a higher-energy orbital; this excited state is unstable and can lose its energy via several competing pathways: heat dissipation, fluorescence (re-emission as a lower-energy photon), resonance energy transfer to a neighboring pigment, or (the productively relevant pathway) photochemistry — transfer of the excited electron to a nearby electron acceptor molecule

### Chlorophylls

#### Structural Features

- All chlorophylls share a **porphyrin ring** (a cyclic tetrapyrrole) with a central coordinated **magnesium ion**, structurally analogous to the iron-centered heme group found in hemoglobin and cytochromes, reflecting a shared evolutionary/biosynthetic origin (the tetrapyrrole biosynthetic pathway)
- A long hydrophobic **phytol tail** anchors the molecule within the thylakoid membrane
- Differences among chlorophyll types arise from variation in side-chain substituents on the porphyrin ring, which shift the absorption spectrum

#### Chlorophyll a

- The universal, essential pigment in all oxygenic phototrophs; directly participates in the photochemical charge-separation event at both photosystem reaction centers (P680 in PSII, P700 in PSI)
- Absorption maxima: approximately 430 nm (blue) and 662 nm (red), with minimal absorption in the green wavelength range (~500-600 nm)
- The unabsorbed, reflected/transmitted green light is responsible for the green appearance of most photosynthetic tissue

#### Chlorophyll b

- Found in plants and green algae; differs from chlorophyll a by a single substituent (a formyl group replacing a methyl group on one pyrrole ring)
- Absorption maxima shifted relative to chlorophyll a: approximately 453 nm and 642 nm, broadening the overall absorption range when both pigments are present together in light-harvesting antenna complexes
- Functions as an accessory pigment, transferring absorbed excitation energy to chlorophyll a via resonance energy transfer rather than participating directly in photochemistry itself

#### Other Chlorophyll Variants

- **Chlorophyll c**: found in some algal lineages (e.g., diatoms, dinoflagellates, brown algae), structurally distinct in lacking the phytol tail
- **Chlorophyll d and f**: found in certain cyanobacteria, notable for extending absorption further into the far-red/near-infrared range, allowing photosynthesis under light-limited or spectrally shifted conditions (e.g., beneath other photosynthetic organisms that have already absorbed shorter wavelengths)
- **[Unverified]** The precise ecological distribution and ecological significance of chlorophyll d/f-containing organisms is an area of ongoing characterization and not exhaustively covered here

### Carotenoids

- Linear or cyclic polyene (conjugated double-bond) hydrocarbon pigments, structurally unrelated to the porphyrin-based chlorophylls
- Absorb strongly in the blue-green wavelength range (~450-500 nm), a spectral region where chlorophyll absorption is comparatively weaker, contributing to a more complete overall absorption profile
- Two major functional roles:
  - **Light-harvesting**: absorbed energy transferred to chlorophyll a via resonance energy transfer, extending the effective action spectrum
  - **Photoprotection**: carotenoids quench potentially damaging excited triplet-state chlorophyll and singlet oxygen molecules that can form under excess light conditions, preventing photooxidative membrane and pigment damage — a critical protective function under high-irradiance stress
- Carotenoids are responsible for the orange/yellow coloration revealed in deciduous leaves during autumn senescence, when chlorophyll (less structurally stable and continuously turned over) degrades faster than the more stable carotenoid pool, unmasking the previously chlorophyll-dominated color

### Phycobilins

- Open-chain (linear) tetrapyrrole pigments, structurally distinct from both chlorophylls (cyclic tetrapyrrole) and carotenoids (polyene)
- Covalently attached to specific proteins, forming **phycobiliproteins**, organized into large antenna structures called **phycobilisomes** that attach to the stromal/cytoplasmic face of the thylakoid membrane
- Found in cyanobacteria and red algae; absorb strongly in the green-yellow-orange wavelength range (~500-650 nm), a region poorly captured by chlorophylls, making them particularly advantageous in aquatic environments where blue and red light are preferentially attenuated with depth, leaving green light as the dominant remaining spectral component
- Major phycobiliprotein types include **phycoerythrin** (absorbs green light most strongly, appears red/pink) and **phycocyanin** (absorbs red-orange light, appears blue) — the classic examples cited for illustrating structure-color relationships in this pigment class

### Diagram: Composite Absorption Spectra of Major Pigment Classes (svg_diagram)

```plaintext
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
  <text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="var(--text-color, #1a1a1a)">Relative Absorption vs. Wavelength (svg_diagram)</text>
  <line x1="70" y1="370" x2="650" y2="370" stroke="var(--text-color, #333)" stroke-width="2" />
  <line x1="70" y1="60" x2="70" y2="370" stroke="var(--text-color, #333)" stroke-width="2" />
  <text x="360" y="405" text-anchor="middle" font-size="13" fill="var(--text-color, #333)">Wavelength (nm)</text>
  <text x="30" y="220" text-anchor="middle" font-size="13" fill="var(--text-color, #333)" transform="rotate(-90 30 220)">Relative Absorption</text>
  <text x="90" y="390" font-size="11" fill="var(--text-color, #333)">400</text>
  <text x="220" y="390" font-size="11" fill="var(--text-color, #333)">500</text>
  <text x="350" y="390" font-size="11" fill="var(--text-color, #333)">600</text>
  <text x="480" y="390" font-size="11" fill="var(--text-color, #333)">650</text>
  <text x="600" y="390" font-size="11" fill="var(--text-color, #333)">700</text>

  <path d="M 90,180 Q 100,80 110,80 Q 125,180 160,340 Q 250,365 400,360 Q 460,340 480,120 Q 490,90 500,90 Q 510,300 540,355 Q 600,365 640,365" fill="none" stroke="#2e7d32" stroke-width="2.5" />
  <text x="560" y="100" font-size="11" fill="#2e7d32">Chlorophyll a</text>

  <path d="M 90,200 Q 105,110 118,110 Q 140,220 170,345 Q 260,360 380,355 Q 430,330 455,150 Q 465,130 475,130 Q 495,290 520,350 Q 600,363 640,364" fill="none" stroke="#66bb6a" stroke-width="2.5" />
  <text x="150" y="250" font-size="11" fill="#66bb6a">Chlorophyll b</text>

  <path d="M 90,340 Q 130,140 175,130 Q 220,160 260,300 Q 400,365 640,368" fill="none" stroke="#f57f17" stroke-width="2.5" />
  <text x="180" y="150" font-size="11" fill="#f57f17">Carotenoids</text>

  <path d="M 90,368 Q 200,368 280,360 Q 350,200 400,150 Q 450,180 500,300 Q 560,360 640,367" fill="none" stroke="#8e24aa" stroke-width="2.5" />
  <text x="380" y="140" font-size="11" fill="#8e24aa">Phycoerythrin</text>
</svg>
```

### Absorption, Reflection, and Perceived Color

- Perceived pigment color corresponds to the wavelengths that are **reflected or transmitted**, not absorbed — chlorophyll appears green because it absorbs strongly in the blue and red regions while reflecting/transmitting green light
- This principle extends to all pigment classes: phycoerythrin absorbs green light and therefore appears reddish/pink; phycocyanin absorbs red-orange light and appears blue
- **[Inference]** The commonly stated explanation that plants are "green because chlorophyll doesn't use green light efficiently" is a reasonable first-order summary, though the full explanation for why land plants have not evolved more complete visible-spectrum absorption (potential trade-offs involving photoprotection, quantum efficiency, or evolutionary/historical constraint) remains a topic of some scientific discussion rather than a single settled consensus explanation

### Light-Harvesting Complexes and the Antenna Effect

- Individual pigment molecules are not distributed randomly but are organized into structured **light-harvesting complexes (LHCs)**, protein-pigment assemblies surrounding each photosystem reaction center
- The vast majority of pigment molecules within an LHC function purely as **antenna pigments**, absorbing photons and funneling the resulting excitation energy via resonance energy transfer (a non-radiative, distance- and orientation-dependent process) toward the single specialized reaction-center chlorophyll a pair (P680 or P700) where actual photochemistry (charge separation) occurs
- This "funnel" architecture dramatically increases the effective photon capture cross-section of each reaction center well beyond what a single chlorophyll molecule could achieve alone, since a large surrounding antenna array feeds a relatively small number of reaction centers

### Comparative Table: Major Pigment Classes

| Pigment Class | Structural Basis | Primary Absorption Range | Organisms | Primary Role |
| --- | --- | --- | --- | --- |
| Chlorophyll a | Cyclic tetrapyrrole, Mg-centered | ~430, 662 nm | All oxygenic phototrophs | Reaction center photochemistry + antenna |
| Chlorophyll b | Cyclic tetrapyrrole, Mg-centered | ~453, 642 nm | Plants, green algae | Antenna only |
| Carotenoids | Linear/cyclic polyene | ~450-500 nm | Nearly universal among phototrophs | Antenna + photoprotection |
| Phycobilins | Open-chain tetrapyrrole | ~500-650 nm | Cyanobacteria, red algae | Antenna, adapted to aquatic light environments |

### Worked Example: Predicting Pigment Composition from Habitat Light Quality

**Example**

An algal species is found growing at significant depth in clear ocean water, a habitat in which blue and red wavelengths have been substantially attenuated by the overlying water column, leaving green light as the dominant remaining component of the available light spectrum.

Prediction: Given that chlorophyll a and b absorb poorly in the green range, an organism relying solely on these pigments would be light-limited at this depth. The presence of accessory pigments with strong green-wavelength absorption — phycobilins (particularly phycoerythrin) organized into phycobilisome antenna complexes — would be predicted and is consistent with the known pigment composition of red algae, which characteristically inhabit deeper marine photic zones than green algae, directly illustrating the adaptive matching between accessory pigment absorption range and ambient light spectral quality.

### Conclusion

Photosynthetic pigments span three structurally distinct classes — chlorophylls, carotenoids, and phycobilins — whose complementary absorption spectra collectively allow photosynthetic organisms to harvest a broad swath of the visible spectrum despite no single pigment absorbing efficiently across the entire range. Organized into light-harvesting antenna complexes surrounding a small number of specialized reaction-center chlorophylls, this pigment diversity reflects both fundamental photophysical constraints (porphyrin versus polyene versus open-chain tetrapyrrole absorption properties) and adaptive tuning to the specific light environments different photosynthetic lineages occupy.

**Related Topics**

- Light-harvesting complex structure and resonance energy transfer mechanisms
- Photosystem II and Photosystem I reaction center architecture (P680, P700)
- Photoprotection mechanisms and non-photochemical quenching
- Chromatic adaptation in cyanobacteria and phycobilisome remodeling
- Tetrapyrrole biosynthesis pathway (shared with heme biosynthesis)
- Action spectrum experiments and Engelmann's historical algae experiment
- Autumn leaf senescence and carotenoid unmasking