## Photosynthetic Pigments

Photosynthetic pigments are the light-absorbing molecules that capture solar energy and start its conversion into chemical energy. Each pigment absorbs photons of particular wavelengths through an extended system of conjugated π electrons. Some pigments pass the excitation energy to neighbors, a few use it to drive charge separation, and others protect the photosynthetic machinery from excess light. This reference covers pigment chemistry, spectra, organization in pigment–protein complexes, energy transfer, photoprotection, distribution across organisms, biosynthesis, and analytical methods.

**Note:** Absorption maxima, pigment counts, and ratios below are representative values. They shift with solvent, protein environment, species, and growth conditions. Statements about system behavior may vary between organisms and experimental setups.

### Definition and Overview

A **photosynthetic pigment** is a colored molecule that absorbs visible or near-infrared light and participates in photosynthesis. Photosynthetic pigments fall into three chemical families:

- **Chlorophylls and bacteriochlorophylls:** cyclic tetrapyrroles that coordinate a central Mg²⁺ ion. They carry out light harvesting and all primary photochemistry.
- **Carotenoids:** C₄₀ isoprenoid polyenes (or close derivatives). They broaden the usable spectrum and provide photoprotection.
- **Phycobilins:** open-chain tetrapyrroles bound to proteins (phycobiliproteins). They are major antenna pigments in cyanobacteria and some algae.

Pigments serve three overlapping roles:

1. **Light harvesting:** absorbing photons and funneling the excitation energy to a reaction center.
2. **Photochemistry:** a few specialized chlorophylls in the reaction center convert excitation energy into charge separation.
3. **Photoprotection and structure:** quenching harmful excited states, dissipating excess energy as heat, and stabilizing protein complexes.

```mermaid
flowchart TD
    P["Photosynthetic pigments"]
    P --> C["Chlorophylls"]
    P --> CA["Carotenoids"]
    P --> PB["Phycobilins"]
    C --> OX["Oxygenic: Chl a, b, c, d, f"]
    C --> AN["Anoxygenic: BChl a, b, c, d, e, g"]
    CA --> CAR["Carotenes: beta-carotene, alpha-carotene, lycopene"]
    CA --> XAN["Xanthophylls: lutein, zeaxanthin, violaxanthin, neoxanthin, fucoxanthin, peridinin"]
    PB --> PBP["Phycocyanin, allophycocyanin, phycoerythrin, phycoerythrocyanin"]
```

### Light–Pigment Interaction Fundamentals

#### Photon Energy

A photon's energy depends on its wavelength $\lambda$:

$$E = \frac{hc}{\lambda}$$

with $h = 6.626 \times 10^{-34}$ J·s and $c = 3.00 \times 10^{8}$ m/s. Photosynthetically active radiation (PAR) spans roughly 400 to 700 nm. A pigment absorbs a photon efficiently only when the photon energy matches the energy gap between the ground state ($S_0$) and an excited singlet state.

#### Quantifying Absorption: Beer–Lambert Law

For a pigment in dilute solution, absorbance $A$ is:

$$A = \varepsilon\, c\, l$$

where $\varepsilon$ is the molar absorption coefficient (M⁻¹ cm⁻¹), $c$ the concentration, and $l$ the path length. Chlorophyll a has an $\varepsilon$ on the order of $10^{5}$ M⁻¹ cm⁻¹ at its red maximum. The exact value depends on the solvent. This is the basis for spectrophotometric pigment quantification.

#### Electronic Structure and Spectral Bands

- **Conjugation sets the color.** The more extensive the conjugated π system, the lower the energy of its lowest allowed transition, so absorption moves to longer wavelengths. A simple free-electron model of a linear polyene with $N$ π electrons in a box of length $L$ gives:

$$\Delta E = \frac{(N+1)\,h^{2}}{8\,m_e L^{2}}$$

This predicts the correct trend (longer chains absorb at longer wavelengths). It overestimates the wavelength for long polyenes because it ignores bond-length alternation.

- **Chlorophylls (Gouterman four-orbital model):** Two intense band systems arise from π→π* transitions. The **Soret (B) band** lies in the blue (about 400 to 460 nm) and the **Q bands** lie in the red. The lowest, **Q_y**, is the strongest in chlorins. Reducing one pyrrole ring (chlorin, as in chlorophyll a) intensifies and red-shifts Q_y relative to a porphyrin. Reducing two rings (bacteriochlorin, as in bacteriochlorophyll a) shifts it further into the near-infrared.
- **Carotenoids:** The strongly allowed transition is $S_0 \rightarrow S_2$ (blue-green region), which usually shows three vibronic peaks. The lowest excited state $S_1$ is optically "dark" for one-photon absorption, but it matters for energy transfer and quenching.

#### Environment Effects

Binding to proteins shifts and broadens the absorption bands of pigments (typically a few to tens of nm). The causes include:

- the ligand to Mg²⁺ (commonly a histidine side chain),
- hydrogen bonds to the ring V carbonyl,
- the local dielectric environment,
- macrocycle distortion,
- **excitonic coupling** between closely spaced pigments.

This is why chlorophyll a in a leaf absorbs differently from chlorophyll a in diethyl ether. It also lets one pigment species form a gradient of energy levels that funnels energy to the reaction center.

### Chlorophylls

#### Core Structure

A chlorophyll consists of:

- a **chlorin macrocycle** (four pyrrole-type rings, with ring D reduced) that coordinates a central Mg²⁺ by four nitrogens,
- an extra **isocyclic ring (ring V)** with a carbomethoxy group,
- a long hydrophobic **phytol tail** (a C₂₀ isoprenoid alcohol) esterified at the C17 propionate. The tail anchors the pigment in membrane proteins.

Chlorophyll a is $C_{55}H_{72}O_5N_4Mg$ (about 893.5 g/mol). Chlorophyll b is $C_{55}H_{70}O_6N_4Mg$ (about 907.5 g/mol), differing by a formyl group in place of a methyl group at C7.

#### Types of Chlorophyll

| Pigment | Distinguishing structural feature | Approx. main red band (solvent; in vivo) | Occurrence |
| --- | --- | --- | --- |
| Chlorophyll a | C7 methyl; C3 vinyl; C8 ethyl | ~662 nm in ether; ~670–700 nm in vivo | All oxygenic phototrophs (core pigment of reaction centers and antennas) |
| Chlorophyll b | C7 formyl | ~642 nm in ether; ~650 nm in vivo | Land plants, green algae, some prochlorophyte cyanobacteria |
| Chlorophyll c (c₁, c₂, c₃) | Fully unsaturated porphyrin (not a chlorin); acrylic acid side chain; no phytol | Soret ~440–460 nm; weak Q bands ~580–635 nm | Diatoms, brown algae, haptophytes, dinoflagellates, cryptophytes |
| Chlorophyll d | C3 formyl instead of vinyl | ~690–700 nm in solvent; ~710–740 nm in vivo | *Acaryochloris marina* |
| Chlorophyll f | C2 formyl | ~707 nm in methanol; extends toward ~750 nm in vivo | Some cyanobacteria grown in far-red light |
| Divinyl chlorophylls a and b | Vinyl at both C3 and C8 | Close to the standard forms | *Prochlorococcus* (marine) |

#### Special Roles of Chlorophyll a

In oxygenic photosynthesis, the reaction-center special pairs are made of chlorophyll a, and the chlorophyll a pool also provides most of the antenna. The exception is *Acaryochloris*, whose reaction centers are based largely on chlorophyll d. Accessory pigments (chlorophyll b, c, carotenoids, phycobilins) pass their excitation to chlorophyll a.

### Bacteriochlorophylls

Anoxygenic phototrophs use bacteriochlorophylls (BChl), which absorb further into the near-infrared.

| Pigment | Structural note | Approx. in vivo main band | Organisms |
| --- | --- | --- | --- |
| BChl a | Bacteriochlorin (rings B and D reduced); acetyl at C3 | ~800–890 nm (B800, B850, B875); reaction center P870 | Purple bacteria, green sulfur bacteria, many others |
| BChl b | Ethylidene at C8 | ~1020–1040 nm; reaction center P960 | Some purple bacteria (e.g., *Blastochloris viridis*) |
| BChl c, d, e | Chlorins with hydroxyethyl at C3; esterified with farnesol | ~710–750 nm in chlorosomes | Green sulfur bacteria and some green non-sulfur bacteria |
| BChl g | Bacteriochlorin related to BChl b; farnesyl ester | ~790 nm; reaction center P798 | Heliobacteria |

**Chlorosomes** are large antenna organelles that attach to the inner face of the plasma membrane. They contain self-assembled aggregates of BChl c, d, or e, which allows very efficient harvesting of dim light. Their pigment count is on the order of $10^{4}$ to $10^{5}$ molecules [approximate].

### Carotenoids

#### Structure and Classes

Carotenoids are tetraterpenoids (C₄₀) with a chain of alternating double bonds. Photosynthetic carotenoids typically have 9 to 11 conjugated C=C bonds. They fall into two groups:

- **Carotenes:** hydrocarbons (e.g., β-carotene, α-carotene, lycopene).
- **Xanthophylls:** oxygenated derivatives (e.g., lutein, zeaxanthin, violaxanthin, neoxanthin, fucoxanthin).

β-Carotene is $C_{40}H_{56}$ (about 536.9 g/mol).

| Carotenoid | Class | Conjugated C=C | Notes |
| --- | --- | --- | --- |
| β-Carotene | Carotene | 11 | Bound in reaction-center cores of both photosystems; triplet quenching |
| α-Carotene | Carotene | 10 | Present in some plants and algae |
| Lutein | Xanthophyll | 10 | Most abundant leaf xanthophyll; major light-harvesting complex II (LHCII) carotenoid; quenches triplet chlorophyll |
| Violaxanthin | Xanthophyll (two epoxides) | 9 | Xanthophyll-cycle precursor |
| Antheraxanthin | Xanthophyll (one epoxide) | 10 | Xanthophyll-cycle intermediate |
| Zeaxanthin | Xanthophyll | 11 | Accumulates under high light; involved in photoprotection |
| Neoxanthin | Xanthophyll (allene, epoxide) | ~9 plus an allene | Bound at a specific LHCII site |
| Fucoxanthin | Xanthophyll (allene, epoxide, conjugated carbonyl) | — | Main antenna carotenoid of diatoms and brown algae; absorbs broadly into the blue-green |
| Peridinin | C₃₇ norcarotenoid (lactone, allene, epoxide) | — | Antenna pigment of dinoflagellates |

Approximate absorption in organic solvent: β-carotene shows peaks near 425, 450, and 478 nm. Lutein peaks near 422, 445, and 474 nm. In vivo, peaks shift a few to tens of nm to the red, and fucoxanthin and peridinin broaden toward 500 to 550 nm because of protein interactions.

#### Functions

1. **Accessory light harvesting.** Carotenoids absorb blue-green light that chlorophylls absorb weakly. They transfer excitation to chlorophyll, mainly via the $S_2$ state and in some cases the $S_1$ state. Efficiencies are variable and depend on the carotenoid and the complex.
2. **Triplet quenching.** Carotenoids are in van der Waals contact with chlorophylls and take up energy from triplet chlorophyll by a short-range exchange (Dexter-type) process. Their own triplet energy is low enough to be dissipated as heat.
3. **Singlet-oxygen scavenging.** Carotenoids can quench singlet oxygen ($^{1}O_2$) directly.
4. **Non-photochemical quenching (NPQ).** Certain xanthophylls modulate the dissipation of excess excitation energy as heat.
5. **Structural role.** Carotenoids stabilize pigment–protein complexes. Some LHC assembly steps depend on them.

### Phycobilins

Phycobilins are linear (open-chain) tetrapyrroles attached by thioether bonds to cysteine residues of **phycobiliproteins**. They absorb in the green-orange region where chlorophyll absorbs weakly.

| Phycobiliprotein | Main chromophore(s) | Approx. absorption maximum | Color |
| --- | --- | --- | --- |
| Phycoerythrin (PE) | Phycoerythrobilin (PEB), sometimes phycourobilin (PUB) | ~495–570 nm | Red-pink |
| Phycoerythrocyanin (PEC) | Phycoviolobilin, phycocyanobilin | ~570–575 nm | Purple |
| Phycocyanin (PC) | Phycocyanobilin (PCB) | ~610–630 nm | Blue |
| Allophycocyanin (APC) | PCB | ~650–655 nm | Blue-green |

#### Phycobilisome Antenna

In cyanobacteria, red algae, and glaucophytes, phycobiliproteins assemble into **phycobilisomes**, large antenna complexes attached to the stromal or cytoplasmic surface of the thylakoid membrane. Rods of PE and/or PC extend from an APC core. Linker proteins tune the spectral properties so that energy flows downhill:

$$\text{PE} \rightarrow \text{PC} \rightarrow \text{APC} \rightarrow \text{terminal emitters} \rightarrow \text{chlorophyll a in the photosystems}$$

A phycobilisome carries several hundred bilin chromophores. Cryptophyte algae hold phycobiliproteins within the thylakoid lumen instead of in phycobilisomes.

### Absorption Spectra and Action Spectra

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Schematic Absorption Spectra of Photosynthetic Pigments (svg_diagram)</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b5e20">Schematic Absorption Spectra of Photosynthetic Pigments (svg_diagram)</text>
<rect x="280" y="60" width="200" height="270" fill="#f1f8e9" />
<text x="380" y="76" text-anchor="middle" font-size="12" font-style="italic" fill="#558b2f">Green window: weak chlorophyll absorption</text>
<line x1="80" y1="330" x2="690" y2="330" stroke="#263238" stroke-width="2" />
<line x1="80" y1="60" x2="80" y2="330" stroke="#263238" stroke-width="2" />
<line x1="80" y1="330" x2="80" y2="337" stroke="#263238" stroke-width="1.5" />
<line x1="180" y1="330" x2="180" y2="337" stroke="#263238" stroke-width="1.5" />
<line x1="280" y1="330" x2="280" y2="337" stroke="#263238" stroke-width="1.5" />
<line x1="380" y1="330" x2="380" y2="337" stroke="#263238" stroke-width="1.5" />
<line x1="480" y1="330" x2="480" y2="337" stroke="#263238" stroke-width="1.5" />
<line x1="580" y1="330" x2="580" y2="337" stroke="#263238" stroke-width="1.5" />
<line x1="680" y1="330" x2="680" y2="337" stroke="#263238" stroke-width="1.5" />
<rect x="80" y="340" width="600" height="10" fill="url(#spectrumBar)" />
<text x="80" y="368" text-anchor="middle" font-size="12" fill="#263238">400</text>
<text x="180" y="368" text-anchor="middle" font-size="12" fill="#263238">450</text>
<text x="280" y="368" text-anchor="middle" font-size="12" fill="#263238">500</text>
<text x="380" y="368" text-anchor="middle" font-size="12" fill="#263238">550</text>
<text x="480" y="368" text-anchor="middle" font-size="12" fill="#263238">600</text>
<text x="580" y="368" text-anchor="middle" font-size="12" fill="#263238">650</text>
<text x="680" y="368" text-anchor="middle" font-size="12" fill="#263238">700</text>
<text x="380" y="388" text-anchor="middle" font-size="13" fill="#263238">Wavelength (nm)</text>
<text transform="rotate(-90 32 195)" x="32" y="195" text-anchor="middle" font-size="13" fill="#263238">Relative absorbance (arbitrary units)</text>
<path d="M80,250 C100,150 120,100 140,100 C165,100 185,230 215,300 C235,322 330,326 400,322 C430,310 445,305 470,310 C500,300 560,160 604,155 C620,158 632,250 650,310 C660,325 670,330 680,330" fill="none" stroke="#1b5e20" stroke-width="3" />
<path d="M80,290 C110,260 150,150 186,110 C210,105 225,190 250,280 C270,318 330,326 420,322 C450,315 480,300 500,295 C520,290 545,230 564,215 C580,220 595,265 610,312 C620,326 650,330 680,330" fill="none" stroke="#7cb342" stroke-width="3" />
<path d="M80,325 C105,312 128,250 148,200 C162,160 170,128 180,125 C190,122 198,140 208,146 C220,140 228,130 236,130 C256,134 280,250 308,312 C318,326 335,330 355,330 L680,330" fill="none" stroke="#ef6c00" stroke-width="3" />
<path d="M380,330 C430,328 470,300 495,200 C505,160 515,143 523,143 C535,145 548,200 560,270 C570,315 590,328 640,330" fill="none" stroke="#1565c0" stroke-width="3" stroke-dasharray="7 4" />
<text x="140" y="92" text-anchor="middle" font-size="12" fill="#1b5e20">Chl a ~430</text>
<text x="206" y="104" font-size="12" fill="#558b2f">Chl b ~453</text>
<text x="262" y="134" font-size="12" fill="#ef6c00">Carotenoids</text>
<text x="523" y="125" text-anchor="middle" font-size="12" fill="#1565c0">Phycocyanin ~620</text>
<text x="604" y="147" text-anchor="middle" font-size="12" fill="#1b5e20">Chl a ~662</text>
<line x1="100" y1="412" x2="130" y2="412" stroke="#1b5e20" stroke-width="3" />
<text x="138" y="416" font-size="12" fill="#263238">Chlorophyll a (~430, ~662 nm)</text>
<line x1="100" y1="434" x2="130" y2="434" stroke="#7cb342" stroke-width="3" />
<text x="138" y="438" font-size="12" fill="#263238">Chlorophyll b (~453, ~642 nm)</text>
<line x1="420" y1="412" x2="450" y2="412" stroke="#ef6c00" stroke-width="3" />
<text x="458" y="416" font-size="12" fill="#263238">Carotenoids (~420–500 nm)</text>
<line x1="420" y1="434" x2="450" y2="434" stroke="#1565c0" stroke-width="3" stroke-dasharray="7 4" />
<text x="458" y="438" font-size="12" fill="#263238">Phycocyanin (~620 nm, dashed)</text>
<text x="380" y="460" text-anchor="middle" font-size="11" fill="#455a64">Schematic only: peak positions refer to pigments in organic solvent; in vivo peaks shift. (svg_diagram)</text>
</svg>

#### Definitions

- The **absorption spectrum** plots how strongly a purified pigment, extract, or whole leaf absorbs each wavelength.
- The **action spectrum** plots how effective each wavelength is at driving photosynthesis (for example, O₂ evolved per unit incident photons).

The action spectrum is broader than the absorption spectrum of chlorophyll a alone, because accessory pigments pass their excitation to chlorophyll a. In 1882 T. W. Engelmann used motile, oxygen-seeking bacteria placed along a green alga filament lit with a spectrum. They clustered in the blue and red regions, which gave an early action spectrum.

#### Why Leaves Look Green

Chlorophylls absorb most strongly in the blue and red and less strongly in the green. A leaf scatters, reflects, and transmits more green light, so it looks green. Green light is still absorbed to a significant extent (a healthy leaf absorbs a large majority of incident PAR overall). It also penetrates deeper into leaf tissue than blue or red light, so it can drive photosynthesis in deeper cell layers.

#### In Vitro vs. In Vivo

- Peaks of pigments in organic solvent are at fixed positions, for example chlorophyll a at about 430 nm and 662 nm in diethyl ether.
- In vivo, pigment–protein interactions give a broadened, red-shifted collective spectrum. Some chlorophyll a forms absorb well to the red of 700 nm. The so-called "red forms" are especially prominent in photosystem I.

### Organization in Pigment–Protein Complexes

Pigments do not float free in membranes. They are held at defined distances and orientations by proteins, which controls energy transfer and prevents quenching by aggregation.

#### Antenna and Reaction Center

- **Antenna (light-harvesting) pigments:** Hundreds of pigment molecules per reaction center capture light and funnel excitation by resonance energy transfer. Typical higher-plant values are on the order of 200 to 300 chlorophylls per reaction center, depending on the photosystem and acclimation state.
- **Reaction center:** A special pair (or special arrangement) of chlorophylls, together with electron acceptors, converts excitation into a charge-separated state.

| Reaction center | Pigment | Approx. absorption of the primary donor |
| --- | --- | --- |
| PSII (oxygenic) | Chlorophyll a (P680) | ~680 nm |
| PSI (oxygenic) | Chlorophyll a / a′ (P700) | ~700 nm |
| Purple bacteria | BChl a (P870) or BChl b (P960) | ~870 nm or ~960 nm |
| Green sulfur bacteria | BChl a (P840) | ~840 nm |
| Heliobacteria | BChl g (P798) | ~798 nm |

P680⁺ is among the strongest known biological oxidants (about +1.2 V, approximate), which allows water oxidation. P700 is a milder oxidant (about +0.4 to +0.5 V, approximate).

#### Representative Pigment Content of Complexes

| Complex | Approximate pigment content |
| --- | --- |
| LHCII trimer (per monomer) | ~8 Chl a, ~6 Chl b, 4 carotenoids (2 lutein, 1 neoxanthin, 1 violaxanthin or zeaxanthin) |
| PSII core (per monomer, crystal structure of a cyanobacterial complex) | ~35 Chl a, 2 pheophytin a, ~11 β-carotene |
| PSI–LHCI (land plants) | ~150–170 chlorophylls, ~30–35 carotenoids |
| Cytochrome b₆f (per monomer) | 1 Chl a, 1 β-carotene |
| Purple bacterial LH2 ring | B800 and B850 BChl a rings plus carotenoids |
| Phycobilisome | Several hundred bilin chromophores |

Typical healthy leaves show a **chlorophyll a/b ratio** of about 3 (sun leaves often higher, shade leaves lower), and a total chlorophyll to carotenoid mass ratio of roughly 4 to 6 [approximate].

### Excitation Energy Transfer and Fates of Excited States

#### Excited-State Pathways

After a pigment absorbs a photon, the excited singlet state can follow several competing pathways.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 450" width="860" height="450" font-family="Arial, Helvetica, sans-serif">
<title>Pigment Excited-State Pathways (svg_diagram)</title>
<rect x="0" y="0" width="860" height="450" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b5e20">Pigment Excited-State Pathways (svg_diagram)</text>
<line x1="120" y1="100" x2="360" y2="100" stroke="#263238" stroke-width="3" />
<text x="112" y="104" text-anchor="end" font-size="13" fill="#263238">S2 (Soret)</text>
<line x1="120" y1="204" x2="360" y2="204" stroke="#263238" stroke-width="3" />
<text x="112" y="208" text-anchor="end" font-size="13" fill="#263238">S1 (Qy)</text>
<line x1="120" y1="380" x2="570" y2="380" stroke="#263238" stroke-width="3" />
<text x="112" y="384" text-anchor="end" font-size="13" fill="#263238">S0</text>
<line x1="450" y1="290" x2="570" y2="290" stroke="#263238" stroke-width="3" />
<text x="578" y="294" font-size="13" fill="#263238">T1</text>
<line x1="150" y1="376" x2="150" y2="104" stroke="#1565c0" stroke-width="2.5" marker-end="url(#mB)" />
<text transform="rotate(-90 142 240)" x="142" y="240" text-anchor="middle" font-size="12" fill="#1565c0">Absorption of blue photon</text>
<line x1="200" y1="376" x2="200" y2="208" stroke="#c62828" stroke-width="2.5" marker-end="url(#mR)" />
<text transform="rotate(-90 192 292)" x="192" y="292" text-anchor="middle" font-size="12" fill="#c62828">Absorption of red photon</text>
<line x1="250" y1="104" x2="250" y2="200" stroke="#546e7a" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#mK)" />
<text x="258" y="156" font-size="12" fill="#546e7a">IC, ~100 fs</text>
<line x1="290" y1="208" x2="290" y2="376" stroke="#d81b60" stroke-width="2.5" marker-end="url(#mP)" />
<text transform="rotate(-90 282 292)" x="282" y="292" text-anchor="middle" font-size="12" fill="#d81b60">Fluorescence (~680 nm)</text>
<line x1="335" y1="208" x2="335" y2="376" stroke="#546e7a" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#mK)" />
<text transform="rotate(-90 327 292)" x="327" y="292" text-anchor="middle" font-size="12" fill="#546e7a">Heat (non-radiative decay)</text>
<line x1="362" y1="210" x2="452" y2="286" stroke="#ef6c00" stroke-width="2.5" marker-end="url(#mO)" />
<text x="372" y="262" font-size="12" fill="#ef6c00">ISC</text>
<line x1="364" y1="196" x2="646" y2="196" stroke="#2e7d32" stroke-width="2.5" marker-end="url(#mG)" />
<text x="505" y="166" text-anchor="middle" font-size="12" fill="#2e7d32">Excitation energy transfer</text>
<text x="505" y="182" text-anchor="middle" font-size="12" fill="#2e7d32">(picoseconds)</text>
<rect x="650" y="168" width="190" height="56" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="745" y="192" text-anchor="middle" font-size="12" fill="#1b5e20">Reaction center:</text>
<text x="745" y="210" text-anchor="middle" font-size="12" fill="#1b5e20">charge separation</text>
<line x1="490" y1="294" x2="490" y2="376" stroke="#2e7d32" stroke-width="2.5" marker-end="url(#mG)" />
<line x1="540" y1="294" x2="540" y2="376" stroke="#c62828" stroke-width="2.5" marker-end="url(#mR)" />
<text x="582" y="326" font-size="12" fill="#c62828">Without quenching: ³Chl* + ³O₂ → ¹O₂</text>
<text x="582" y="342" font-size="12" fill="#c62828">(reactive singlet oxygen)</text>
<text x="582" y="362" font-size="12" fill="#2e7d32">Carotenoid quenches ³Chl*</text>
<text x="582" y="378" font-size="12" fill="#2e7d32">(triplet energy lost as heat)</text>
<text x="430" y="428" text-anchor="middle" font-size="11" fill="#455a64">Schematic, not to scale. IC = internal conversion; ISC = intersystem crossing. (svg_diagram)</text>
</svg>

#### Excitation Energy Transfer

Between pigments in the antenna, excitation moves by resonance (Förster-type) transfer. The rate depends strongly on distance:

$$k_{DA} = \frac{1}{\tau_D}\left(\frac{R_0}{R}\right)^{6}$$

where $\tau_D$ is the donor excited-state lifetime in the absence of the acceptor, $R$ is the donor–acceptor distance, and $R_0$ is the characteristic distance at which transfer and decay are equally likely (typically a few nanometers for chlorophylls). Pigments in tightly coupled complexes, such as chlorophylls separated by about 1 nm in LHCII, behave as coupled (excitonic) systems rather than as isolated donors and acceptors.

Transfer is directed by energy: higher-energy pigments (chlorophyll b, carotenoids, PE) donate to lower-energy pigments (chlorophyll a, then the reaction-center special pair). Transfer between neighbors takes sub-picoseconds to a few picoseconds, and trapping at the reaction center takes tens of picoseconds in intact complexes [approximate].

```mermaid
flowchart LR
    PH["Photon"] --> ACC["Accessory pigments: Chl b, carotenoids, phycobilins"]
    PH --> CHA["Antenna Chl a"]
    ACC -->|"energy transfer"| CHA
    CHA -->|"energy transfer"| RC["Reaction center special Chl a: P680 or P700"]
    RC --> CS["Charge separation"]
    CHA -.->|"excess energy"| NPQ["Heat via NPQ"]
    CHA -.->|"minor"| FL["Fluorescence"]
```

#### Quantum Yields of Competing Pathways

The fates of an excited chlorophyll can be written as fractions that sum to one:

$$\Phi_P + \Phi_F + \Phi_D + \Phi_T = 1$$

where $\Phi_P$ is the yield of photochemistry, $\Phi_F$ of fluorescence, $\Phi_D$ of heat dissipation (including NPQ), and $\Phi_T$ of triplet formation. Under favorable conditions, with open reaction centers, photochemistry dominates, and fluorescence from leaves is only a small percentage of absorbed light. When photochemistry is saturated, the other channels (including fluorescence, heat, and triplets) increase.

For comparison, chlorophyll a in organic solvent has a fluorescence lifetime near 5 ns and a high fluorescence quantum yield (around 0.3) [approximate], so its fast quenching inside the photosynthetic apparatus is a sign of efficient energy transfer.

#### Chlorophyll Fluorescence as a Probe

Chlorophyll fluorescence is used to measure photosystem II function non-invasively. The maximum quantum efficiency of PSII photochemistry in a dark-adapted leaf is:

$$\frac{F_v}{F_m} = \frac{F_m - F_0}{F_m}$$

where $F_0$ is minimum fluorescence (open reaction centers) and $F_m$ is maximum fluorescence (closed reaction centers). Healthy leaves of many species show about 0.8 to 0.83, and lower values indicate stress or photoinhibition.

### Photoprotection

#### The Triplet and Singlet-Oxygen Problem

When excitation cannot be used quickly enough, chlorophyll can convert from the singlet state to a long-lived triplet state ($^{3}\text{Chl}^*$) by intersystem crossing. Triplet chlorophyll reacts with ground-state triplet oxygen:

$$^{3}\text{Chl}^* + {}^{3}O_2 \rightarrow {}^{1}O_2 + \text{Chl}$$

Singlet oxygen ($^{1}O_2$, excitation energy of about 94 kJ/mol) is a damaging reactive oxygen species. It oxidizes lipids, proteins (notably PSII's D1 subunit), and pigments.

Carotenoids with long conjugation (roughly nine or more conjugated double bonds) have triplet states below the energy of singlet oxygen. They therefore quench both $^{3}\text{Chl}^*$ and $^{1}O_2$ and dissipate the energy as heat.

#### The Xanthophyll Cycle

In high light, the thylakoid lumen becomes acidic, which activates **violaxanthin de-epoxidase (VDE)** (activation as lumen pH falls to roughly 6 or below). VDE converts violaxanthin to antheraxanthin and then zeaxanthin using ascorbate. In low light, **zeaxanthin epoxidase (ZEP)** in the stroma reverses the cycle.

```mermaid
flowchart LR
    V["Violaxanthin: 9 conjugated C=C"] -->|"VDE: lumen, low pH, ascorbate"| A["Antheraxanthin"]
    A -->|"VDE"| Z["Zeaxanthin: 11 conjugated C=C"]
    Z -->|"ZEP: stroma, NADPH and O2"| A2["Antheraxanthin"]
    A2 -->|"ZEP"| V
```

Some species also operate a lutein epoxide cycle, and some algae use a diadinoxanthin–diatoxanthin cycle.

#### Non-Photochemical Quenching (NPQ)

NPQ is the regulated thermal dissipation of excess excitation energy in the antenna. Its fastest component, **qE**, depends on:

- the ΔpH across the thylakoid membrane,
- protonation of the **PsbS** protein (in plants),
- zeaxanthin accumulation, which enhances quenching.

qE relaxes within minutes when light drops. Slower components include zeaxanthin-dependent quenching (qZ) and photoinhibitory quenching (qI). The exact molecular mechanism of qE quenching (for example, whether quenching occurs through chlorophyll–carotenoid charge transfer, excitation energy transfer to a carotenoid $S_1$ state, or chlorophyll–chlorophyll interactions) is still debated [Unverified].

### Distribution Across Photosynthetic Organisms

| Group | Chlorophylls | Principal accessory pigments | Notes |
| --- | --- | --- | --- |
| Land plants, green algae | a, b | Lutein, β-carotene, violaxanthin, neoxanthin, zeaxanthin | LHCII and minor antenna proteins |
| Cyanobacteria | a (some f, d, divinyl) | Phycobilins, β-carotene, zeaxanthin, echinenone | Phycobilisomes |
| Red algae | a | Phycobilins, zeaxanthin | Phycobilisomes |
| Diatoms, brown algae, haptophytes | a, c | Fucoxanthin, diadinoxanthin | Fucoxanthin–chlorophyll proteins |
| Dinoflagellates | a, c₂ | Peridinin | Peridinin–chlorophyll protein |
| Cryptophytes | a, c₂ | Phycoerythrin or phycocyanin (lumenal), alloxanthin |  |
| *Prochlorococcus* | Divinyl a and b | α-Carotene, zeaxanthin | Marine picocyanobacterium |
| Purple bacteria | BChl a or b | Carotenoids (e.g., spheroidene) | LH1 and LH2 |
| Green sulfur bacteria | BChl a, c, d, or e | Chlorobactene, others | Chlorosomes |
| Heliobacteria | BChl g | Neurosporene-type carotenoids |  |

#### Pigment Fingerprints in Ecology

Because different phytoplankton groups carry characteristic pigments, high-performance liquid chromatography (HPLC) pigment profiles are used to estimate community composition (chemotaxonomy). Typical marker pigments include fucoxanthin (diatoms), peridinin (dinoflagellates), zeaxanthin (cyanobacteria), divinyl chlorophyll a (*Prochlorococcus*), alloxanthin (cryptophytes), and chlorophyll b (green algae).

### Acclimation and Chromatic Adaptation

- **Sun vs. shade:** Shade-grown leaves usually have more chlorophyll per reaction center, larger light-harvesting antenna, and a lower chlorophyll a/b ratio. Sun leaves have a higher a/b ratio and a larger xanthophyll-cycle pool.
- **Underwater light:** Water absorbs red light first, so deeper layers are dominated by blue and green light. Red algae and many cyanobacteria carry phycoerythrin and similar pigments to absorb in this region.
- **Complementary chromatic adaptation:** Some cyanobacteria change the ratio of PC to PE in their phycobilisomes depending on the color of ambient light (more PE in green light, more PC in red light).
- **Far-red light photosynthesis:** Some cyanobacteria remodel their photosystems and synthesize chlorophylls d and f to use far-red light that ordinary chlorophyll a absorbs poorly. The long-wavelength limit for oxygenic photosynthesis is not firmly established [Inference: it likely lies in the 750 nm region].

### Biosynthesis and Degradation

#### Chlorophyll Biosynthesis

```mermaid
flowchart TD
    GLU["Glutamate"] --> ALA["5-aminolevulinic acid, ALA"]
    ALA --> PBG["Porphobilinogen"]
    PBG --> PPIX["Protoporphyrin IX"]
    PPIX -->|"Mg-chelatase"| MGP["Mg-protoporphyrin IX"]
    MGP --> PCH["Protochlorophyllide"]
    PCH -->|"LPOR: light, or DPOR: light-independent"| CHLIDE["Chlorophyllide a"]
    CHLIDE -->|"Chlorophyll synthase + phytyl"| CHLA["Chlorophyll a"]
    CHLA -->|"CAO"| CHLB["Chlorophyll b"]
    PPIX -->|"Fe-chelatase"| HEME["Heme"]
    HEME --> BIL["Biliverdin IX alpha, then phycobilins"]
```

Key points:

- ALA is made from glutamate via glutamyl-tRNA (the C5 pathway) in plants, algae, and most bacteria.
- The branch point at protoporphyrin IX sends Mg²⁺ insertion toward chlorophyll and Fe²⁺ insertion toward heme.
- Angiosperms convert protochlorophyllide to chlorophyllide with a **light-dependent** enzyme (LPOR). This is why seedlings grown in darkness are yellow (etiolated). Gymnosperms, algae, and cyanobacteria also have a light-independent enzyme (DPOR).
- **Chlorophyll b** is made from chlorophyll a (or chlorophyllide a) by chlorophyllide a oxygenase (CAO). A reverse reaction (chlorophyll b reductase) exists as part of the "chlorophyll cycle."
- Intermediates such as protochlorophyllide are photosensitizers, so synthesis is tightly regulated to avoid accumulating free pigments in the light.

#### Carotenoid Biosynthesis

1. Isopentenyl diphosphate units from the plastidial MEP pathway form geranylgeranyl diphosphate (C₂₀).
2. Phytoene synthase joins two of these to form phytoene (C₄₀, colorless).
3. Desaturases and isomerases produce lycopene (red).
4. Cyclases produce β-carotene (two β rings) or α-carotene (one β and one ε ring).
5. Hydroxylases and epoxidases produce zeaxanthin, antheraxanthin, violaxanthin, neoxanthin, and (from α-carotene) lutein.

#### Chlorophyll Degradation and Autumn Color

During leaf senescence, chlorophyll is broken down in a regulated pathway:

- Chlorophyll b is converted to chlorophyll a.
- Magnesium is removed (by the SGR protein), giving pheophytin.
- The phytol tail is removed and the ring is opened, producing colorless, non-fluorescent catabolites that are stored in the vacuole.

As chlorophyll disappears, existing carotenoids become visible as yellow and orange colors. Red autumn colors in many species come from **anthocyanins**, which are newly synthesized in the vacuole and are not photosynthetic pigments.

Chlorophyll is also sensitive to acid, which replaces Mg²⁺ with hydrogen to give olive-brown pheophytin. This is why green vegetables turn olive when cooked with acid.

### Extraction and Analysis Methods

| Method | Principle | Typical use |
| --- | --- | --- |
| Solvent extraction (80% acetone, 95% ethanol, methanol, or DMF) | Disrupts membranes and dissolves pigments | Sample preparation |
| UV–Vis spectrophotometry | Absorbance at pigment-specific wavelengths | Chlorophyll a, b, and total carotenoids |
| Paper or thin-layer chromatography (TLC) | Differential partitioning between stationary and mobile phases | Qualitative separation and demonstrations |
| Reversed-phase HPLC with diode-array or fluorescence detection | High-resolution separation | Quantifying individual pigments (phytoplankton and leaf pigment profiling) |
| In situ chlorophyll meters (for example, SPAD, which uses transmittance at about 650 nm relative to a near-infrared reference) | Optical transmittance | Non-destructive relative chlorophyll estimates |
| Chlorophyll fluorescence | Re-emitted light from PSII | Photosynthetic efficiency, NPQ |
| Reflectance spectroscopy | Leaf or canopy reflectance indices | Remote sensing of pigment content |
| Fluorescence and absorption spectroscopy at 77 K | Resolves pigment pools in complexes | Characterizing photosystem I and II emission |
| Ultrafast (femtosecond to picosecond) spectroscopy | Time-resolved energy transfer | Mechanistic studies |

#### Spectrophotometric Quantification

For a pigment extract in 80% acetone, the Porra et al. (1989) equations give pigment concentrations in µg/mL from absorbance values measured with a 1 cm path length:

$$C_{a} = 12.25\,A_{663.6} - 2.55\,A_{646.6}$$



$$C_{b} = 20.31\,A_{646.6} - 4.91\,A_{663.6}$$



$$C_{a+b} = 17.76\,A_{646.6} + 7.34\,A_{663.6}$$

Equations from other authors (for example, Arnon 1949 or Lichtenthaler 1987) use slightly different coefficients and wavelengths. Coefficients are specific to the solvent, so they should not be mixed across solvents. Measurements need a spectrophotometer with narrow bandwidth, and the instrument's calibration influences accuracy.

Chlorophyll per unit fresh mass is then:

$$\text{Chl (mg g}^{-1}\text{ FW)} = \frac{C\,(\mu\text{g mL}^{-1}) \times V\,(\text{mL})}{m\,(\text{g}) \times 1000}$$

**Example**

Extract 0.100 g of fresh leaf in a final volume of 10.0 mL of 80% acetone, clarify by centrifugation, and read absorbances (hypothetical data) of 0.620 at 663.6 nm and 0.250 at 646.6 nm.

```python
A663, A646 = 0.620, 0.250   # absorbance in a 1 cm cuvette (hypothetical readings)
vol_mL, mass_g = 10.0, 0.100

chl_a = 12.25 * A663 - 2.55 * A646
chl_b = 20.31 * A646 - 4.91 * A663
total = 17.76 * A646 + 7.34 * A663

def to_mg_per_g(c):            # ug/mL x mL / g / 1000 -> mg/g FW
    return c * vol_mL / mass_g / 1000

print(f"Chl a:   {chl_a:.2f} ug/mL  -> {to_mg_per_g(chl_a):.3f} mg/g FW")
print(f"Chl b:   {chl_b:.2f} ug/mL  -> {to_mg_per_g(chl_b):.3f} mg/g FW")
print(f"Total:   {total:.2f} ug/mL  -> {to_mg_per_g(total):.3f} mg/g FW")
print(f"Chl a/b ratio: {chl_a / chl_b:.2f}")

# Photon energies at characteristic pigment wavelengths
h, c, N_A, eV = 6.62607015e-34, 2.99792458e8, 6.02214076e23, 1.602176634e-19
for lam in (430, 453, 478, 642, 662, 700, 770):
    E = h * c / (lam * 1e-9)
    print(f"{lam} nm: {E:.3e} J | {E / eV:.2f} eV | {E * N_A / 1000:.1f} kJ/mol")
```

**Output**

```text
Chl a:   6.96 ug/mL  -> 0.696 mg/g FW
Chl b:   2.03 ug/mL  -> 0.203 mg/g FW
Total:   8.99 ug/mL  -> 0.899 mg/g FW
Chl a/b ratio: 3.42
430 nm: 4.620e-19 J | 2.88 eV | 278.2 kJ/mol
453 nm: 4.385e-19 J | 2.74 eV | 264.1 kJ/mol
478 nm: 4.156e-19 J | 2.59 eV | 250.3 kJ/mol
642 nm: 3.094e-19 J | 1.93 eV | 186.3 kJ/mol
662 nm: 3.001e-19 J | 1.87 eV | 180.7 kJ/mol
700 nm: 2.838e-19 J | 1.77 eV | 170.9 kJ/mol
770 nm: 2.580e-19 J | 1.61 eV | 155.4 kJ/mol
```

**Interpretation:** The chlorophyll a/b ratio of about 3.4 is typical of a leaf grown in moderate to high light. The energy table shows why different pigments cover different regions: blue photons carry roughly 50% more energy than red ones, which is why internal conversion from the Soret state to $S_1$ is a necessary and rapid step in chlorophyll.

#### Chromatographic Separation of a Leaf Extract

The **retention factor** is:

$$R_f = \frac{d_{\text{pigment}}}{d_{\text{solvent front}}}$$

**Example**

**Materials:** fresh spinach leaves, 80% acetone or ethanol for extraction, silica TLC plate or chromatography paper, developing solvent (for example, petroleum ether and acetone, about 7:3), closed chamber, pencil.

**Procedure:**

1. Grind leaves with acetone and a pinch of sand or quartz. Filter or centrifuge the extract.
2. Apply the extract repeatedly as a narrow band about 1.5 cm above the bottom edge of the plate, drying between applications.
3. Place the plate in a chamber with 0.5 cm of solvent below the pigment line (do not let the solvent touch the line).
4. Remove the plate when the solvent front is near the top, mark the front immediately, and record pigment positions before the colors fade.

**Illustrative (hypothetical) results:**

| Pigment | Color | Illustrative $R_f$ |
| --- | --- | --- |
| β-Carotene | Yellow-orange | 0.95 |
| Pheophytin a (from Mg loss) | Olive-gray | 0.83 |
| Chlorophyll a | Blue-green | 0.65 |
| Chlorophyll b | Yellow-green | 0.55 |
| Xanthophylls (e.g., lutein, violaxanthin) | Yellow | 0.30–0.60 |

**Interpretation:** Nonpolar pigments (carotenes) travel furthest, while more polar pigments travel less. The relative order of xanthophylls and chlorophylls depends on the stationary phase and solvent system, so actual values differ between systems. Work with organic solvents should be done in a ventilated space.

### Applications

- **Remote sensing:** Chlorophyll absorbs red light strongly, while leaf structure reflects near-infrared strongly. The normalized difference vegetation index is:

$$\text{NDVI} = \frac{\rho_{\text{NIR}} - \rho_{\text{Red}}}{\rho_{\text{NIR}} + \rho_{\text{Red}}}$$

The sharp rise of reflectance near 700 to 750 nm (the "red edge") is also used to estimate chlorophyll content and plant stress.

- **Ocean color:** Satellite estimates of chlorophyll a concentration are used as a proxy for phytoplankton biomass.
- **Agriculture and plant phenotyping:** Chlorophyll meters and fluorescence measurements guide nitrogen management and stress screening.
- **Food and nutrition:** β-Carotene is a provitamin A. Lutein and zeaxanthin accumulate in the human macula. Chlorophyll derivatives and carotenoids are used as pigments in food and cosmetics.
- **Biotechnology:** Photosensitizing chlorin-type pigments are used in photodynamic therapy. Understanding antenna design informs work on artificial photosynthesis and on improving crop photosynthesis [research-stage].

### Common Misconceptions

- **"Chlorophyll reflects green light, so plants are green."** Chlorophyll absorbs mainly blue and red. Green looks dominant because it is absorbed less. Leaves still absorb a substantial share of green photons.
- **"Chlorophyll a is the only photosynthetic pigment."** Chlorophyll a is central, but chlorophyll b, c, d, f, carotenoids, and phycobilins all contribute to harvesting or protection.
- **"The absorption spectrum equals the action spectrum."** The action spectrum includes the contribution of accessory pigments and the efficiency of transfer to chlorophyll a.
- **"Pigments absorb at fixed wavelengths."** Peak positions depend on solvent, protein environment, and pigment–pigment coupling.
- **"Carotenoids only appear in autumn."** They are present throughout the growing season and are simply unmasked when chlorophyll breaks down.
- **"Anthocyanins are photosynthetic pigments."** They do not transfer energy to reaction centers, although they can screen light in some tissues.
- **"Red algae are red because chlorophyll is red."** They contain chlorophyll a and are colored mainly by phycoerythrin.
- **"All reaction centers use chlorophyll a."** Most oxygenic ones do, but *Acaryochloris* uses chlorophyll d, and anoxygenic bacteria use bacteriochlorophylls.

**Key Points**

- Photosynthetic pigments fall into three chemical classes: chlorophylls (including bacteriochlorophylls), carotenoids, and phycobilins.
- Chlorophylls are Mg-containing tetrapyrroles with a phytol tail. They absorb in the blue (Soret band) and red (Q_y band) and perform all primary photochemistry.
- Carotenoids absorb blue-green light, transfer energy to chlorophyll, quench triplet chlorophyll and singlet oxygen, and take part in NPQ through the xanthophyll cycle.
- Phycobilins absorb in the green-orange window and pass energy through phycobilisomes to chlorophyll a.
- Absorption depends on conjugation length, and protein binding shifts and broadens bands in vivo.
- Energy moves downhill in energy from accessory pigments to antenna chlorophyll a and then to the reaction-center special pair, usually in picoseconds.
- Excited states can be used for photochemistry, lost as fluorescence or heat, or converted to triplets. Photoprotective mechanisms keep triplet formation and singlet-oxygen damage low.
- Chlorophyll synthesis starts from glutamate and passes through protoporphyrin IX. Chlorophyll breakdown during senescence unmasks carotenoids.
- Pigment content is measured by spectrophotometry, chromatography (including HPLC), fluorescence, and reflectance.

**Conclusion**

Photosynthetic pigments tie together chemistry, physics, and ecology. A small set of molecular scaffolds (chlorin, polyene, and open-chain tetrapyrrole) is tuned by conjugation, substituents, and protein environment to cover most of the solar spectrum reaching organisms. Pigment organization in antenna complexes lets many pigments serve one reaction center efficiently, and carotenoids and regulated quenching keep the system from being damaged when light exceeds demand. Understanding pigment structure, spectra, and energy flow provides the basis for studying light harvesting, electron transport, photoprotection, and the adaptation of photosynthetic organisms to different light environments.

**Related Topics**

- Chlorophyll structure and the Gouterman four-orbital model
- Light-harvesting complexes (LHCII, LHCI, minor antenna proteins)
- Photosystem II and photosystem I reaction centers
- Förster and exciton energy transfer theory
- Non-photochemical quenching and PsbS
- Xanthophyll cycle and carotenoid photoprotection
- Phycobilisome structure and cyanobacterial chromatic adaptation
- Chlorosomes and anoxygenic photosynthesis
- Chlorophyll biosynthesis and tetrapyrrole regulation
- Chlorophyll degradation and leaf senescence
- Chlorophyll fluorescence imaging and $F_v/F_m$ measurement
- Pigment-based remote sensing (NDVI, red edge, ocean color)
- Far-red light photosynthesis (chlorophylls d and f)
- Photoinhibition and PSII repair