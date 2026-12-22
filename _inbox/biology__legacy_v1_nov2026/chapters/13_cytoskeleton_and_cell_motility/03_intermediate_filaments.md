## Intermediate Filaments


Intermediate filaments (IFs) are a large family of rope-like, non-polarized protein polymers with a diameter of about 10 nm, intermediate between actin microfilaments (about 7–9 nm) and microtubules (about 25 nm). Unlike actin and tubulin, IF proteins are encoded by roughly 70 genes in humans, show strong tissue- and cell-type-specific expression, do not bind or hydrolyze nucleotides as part of their core assembly cycle, and are not tracks for the classical motor proteins in the way microtubules and actin are. Their principal roles are mechanical: IFs provide tensile strength, resilience, and strain-stiffening to cells and tissues, position organelles, organize signaling, and (in the case of nuclear lamins) structure the nucleus and chromatin.

**Key Points**

- All IF proteins share a tripartite domain organization: a variable N-terminal head, a conserved central α-helical rod domain (about 310 amino acids in most cytoplasmic IFs, divided into coils 1A, 1B, 2A, and 2B), and a variable C-terminal tail.
- Assembly is hierarchical and nucleotide-independent: monomer → parallel coiled-coil dimer → antiparallel, half-staggered tetramer → unit-length filament (ULF) → radial compaction and longitudinal annealing → mature 10 nm filament.
- Because tetramers are formed from two antiparallel dimers, the filament has **no structural polarity**, and there are no distinct plus and minus ends.
- IFs are classified into six sequence-homology types (I–VI) covering keratins, vimentin-like proteins, neurofilaments, lamins, and others.
- IFs are highly flexible (persistence length on the order of 1 µm or less) yet extensible and strain-stiffening, so they protect cells against large deformations and rupture.
- Dynamics are regulated mainly by **phosphorylation** (and other post-translational modifications), subunit exchange along the filament, severing/reannealing, and transport along microtubules and actin, rather than by nucleotide cycles.
- Mutations in IF genes cause more than 90 human diseases (for example epidermolysis bullosa simplex, laminopathies, desminopathies, and giant axonal neuropathy), mostly through dominant-negative effects on filament assembly.

---

### Classification of Intermediate Filament Proteins

IF proteins are grouped into six types on the basis of sequence similarity, gene structure, and assembly properties.

| Type | Members | Typical expression | Assembly |
| --- | --- | --- | --- |
| I (acidic keratins) | K9–K28 (K9–K20 epithelial; K31–K40 hair, with some in type I hair keratins) | Epithelia, hair, nails | Obligate heteropolymers with type II |
| II (basic/neutral keratins) | K1–K8, K71–K86 | Epithelia, hair, nails | Obligate heteropolymers with type I |
| III | Vimentin, desmin, GFAP, peripherin, syncoilin | Mesenchymal cells (vimentin); muscle (desmin); astrocytes (GFAP); peripheral neurons (peripherin) | Homopolymers or heteropolymers within type III |
| IV | Neurofilament subunits NF-L, NF-M, NF-H; α-internexin; nestin (sometimes placed in type VI); synemin | Neurons, neural progenitors, muscle | NF-L is required for assembly; NF-M and NF-H copolymerize with NF-L or α-internexin |
| V | Lamins A/C, B1, B2 | All nucleated cells (nuclear lamina) | Form dimers that polymerize head-to-tail into ~3.5 nm-thick-then-meshwork lamina filaments (about 10 nm filaments on the nuclear periphery) |
| VI | Nestin, filensin, phakinin (beaded filament proteins) | Neural stem cells, lens fiber cells | Lens beaded filaments contain filensin and phakinin |

Notes on the classification:

- Type I and II keratins together comprise about 54 genes, making keratins the largest IF subfamily. Keratin pairs are expressed in specific combinations (for example K5/K14 in basal keratinocytes, K1/K10 in suprabasal epidermis, K8/K18 in simple epithelia, and K6/K16/K17 in stress-activated or wound-activated epithelia).
- Lamins are the only IFs found in the nucleus of vertebrates. Their tail domain contains a nuclear localization signal and an Ig-like fold. Cytoplasmic IFs are absent from some invertebrate lineages, including *Drosophila melanogaster*, which has lamins but lacks cytoplasmic IFs, whereas *C. elegans* has several cytoplasmic IFs.
- The older, six-type scheme is a sequence-based convention. Some proteins (nestin, synemin) are placed differently in different reviews, so assignments should be checked against a current database such as HUGO Gene Nomenclature Committee (HGNC).

---

### Molecular Structure of an IF Monomer

#### Tripartite architecture

```mermaid
flowchart LR
    H["Head (N-terminal, non-helical, variable)"] --> C1A["Coil 1A"]
    C1A --> L1["Linker L1"]
    C1A --> C1B["Coil 1B"]
    C1B --> L12["Linker L12"]
    L12 --> C2A["Coil 2A"]
    C2A --> L2["Linker L2"]
    L2 --> C2B["Coil 2B"]
    C2B --> T["Tail (C-terminal, non-helical, variable)"]
```

- **Head domain:** non-α-helical, rich in Ser/Arg/Gly in many types. It is essential for filament assembly and is the main phosphorylation target regulating disassembly. In type III IFs it contains multiple sites for kinases such as PKA, PKC, Rho-kinase, Aurora B, and CDK1.
- **Rod domain:** the conserved central domain. Heptad repeats (abcdefg patterns with hydrophobic residues at positions a and d) drive formation of a left-handed coiled coil between two monomers. The rod comprises coils 1A, 1B, 2A, and 2B connected by short non-helical linkers (L1, L12, L2). Lamins have an additional 42-residue insert in coil 1B relative to cytoplasmic IFs.
- **Conserved end motifs:** the first and last roughly 15–20 residues of the rod (the helix initiation and termination motifs) are the most conserved parts of all IF proteins. They are hotspots for disease-causing mutations, such as the arginine residues of K14 and K5 (EBS), and the corresponding sites in vimentin, desmin, and lamins.
- **Tail domain:** variable in length and sequence. It affects filament diameter and lateral spacing (as in neurofilament side-arms formed by NF-M and NF-H tails), interactions with partners, and, in lamins, nuclear targeting and chromatin interactions.

#### Coiled-coil dimer

Two monomers align in **parallel** and in register to form a coiled-coil dimer about 45–50 nm long, rod-like with globular head and tail domains at either end. Dimers are the smallest soluble unit in physiological buffers (with the exception of lamins, which are dimers that polymerize directly head-to-tail).

---

### Hierarchical Assembly

#### Stages of assembly

For vimentin (the best-studied homopolymeric IF), in vitro assembly begins with tetramers in low-salt buffer and proceeds on raising ionic strength (for example addition of about 50–100 mM NaCl at pH 7.0–7.5, at 37 °C):

1. **Dimer:** parallel coiled coil.
2. **Tetramer (A11 mode):** two dimers associate laterally in an **antiparallel, half-staggered** arrangement, burying the 1B regions. The tetramer is about 60 nm long, with a symmetric, non-polar structure. Heteromeric tetramers are formed by keratin pairs.
3. **Unit-length filament (ULF):** within seconds to minutes, about eight tetramers associate laterally to give a ULF of roughly 60 nm in length and about 16–20 nm in diameter, containing about 32 monomers in cross-section (in a loose, wide-diameter state).
4. **Longitudinal annealing:** ULFs join end-to-end (head-to-tail contacts between tetramers) into extended, thick, loosely packed filaments.
5. **Radial compaction:** the filaments radially compact to about 10 nm in diameter, producing mature IFs. Compaction involves tail and head domain contacts and a loss of water; the final structure has a smaller number of monomers per cross-section than the ULF suggests in some models.

The commonly quoted figure of about 32 monomers per cross-section in a mature filament is based on the ULF and on mass-per-length measurements by scanning transmission electron microscopy (STEM). Cryo-ET and cryo-EM work indicates that the cross-sectional organization of mature filaments can vary between types and conditions, so treat the exact number as approximate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 380" width="820" height="380" role="img">
<rect width="820" height="380" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Hierarchical Assembly of Intermediate Filaments (svg_diagram)</text>
<text x="70" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">1. Monomer</text>
<circle cx="70" cy="90" r="7" fill="#e4a853" stroke="#333333" />
<rect x="66" y="97" width="8" height="70" rx="3" fill="#4a7fc1" stroke="#333333" />
<circle cx="70" cy="174" r="7" fill="#9ec5e8" stroke="#333333" />
<text x="70" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">head-rod-tail</text>
<line x1="108" y1="130" x2="150" y2="130" stroke="#222222" stroke-width="2" marker-end="url(#arri)" />
<text x="230" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">2. Parallel dimer</text>
<circle cx="220" cy="90" r="7" fill="#e4a853" stroke="#333333" />
<circle cx="238" cy="90" r="7" fill="#e4a853" stroke="#333333" />
<rect x="216" y="97" width="8" height="70" rx="3" fill="#4a7fc1" stroke="#333333" />
<rect x="234" y="97" width="8" height="70" rx="3" fill="#4a7fc1" stroke="#333333" />
<circle cx="220" cy="174" r="7" fill="#9ec5e8" stroke="#333333" />
<circle cx="238" cy="174" r="7" fill="#9ec5e8" stroke="#333333" />
<text x="230" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">coiled coil ~45-50 nm</text>
<line x1="272" y1="130" x2="320" y2="130" stroke="#222222" stroke-width="2" marker-end="url(#arri)" />
<text x="420" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">3. Antiparallel tetramer</text>
<rect x="372" y="80" width="12" height="80" rx="4" fill="#4a7fc1" stroke="#333333" />
<rect x="388" y="80" width="12" height="80" rx="4" fill="#4a7fc1" stroke="#333333" />
<rect x="430" y="105" width="12" height="80" rx="4" fill="#e4a853" stroke="#333333" />
<rect x="446" y="105" width="12" height="80" rx="4" fill="#e4a853" stroke="#333333" />
<text x="420" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">half-staggered, non-polar (~60 nm)</text>
<line x1="490" y1="130" x2="540" y2="130" stroke="#222222" stroke-width="2" marker-end="url(#arri)" />
<text x="630" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">4. Unit-length filament</text>
<rect x="585" y="90" width="90" height="60" rx="30" fill="#c8dbf0" stroke="#333333" />
<text x="630" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">~8 tetramers</text>
<text x="630" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">~60 nm long</text>
<line x1="630" y1="185" x2="630" y2="235" stroke="#222222" stroke-width="2" marker-end="url(#arri)" />
<text x="420" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">5. Longitudinal annealing, then 6. Radial compaction</text>
<rect x="130" y="280" width="90" height="26" rx="13" fill="#c8dbf0" stroke="#333333" />
<rect x="226" y="280" width="90" height="26" rx="13" fill="#c8dbf0" stroke="#333333" />
<rect x="322" y="280" width="90" height="26" rx="13" fill="#c8dbf0" stroke="#333333" />
<rect x="418" y="280" width="90" height="26" rx="13" fill="#c8dbf0" stroke="#333333" />
<text x="650" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">wide, loose (~16-20 nm)</text>
<rect x="130" y="330" width="378" height="12" rx="6" fill="#4a7fc1" stroke="#333333" />
<text x="650" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">mature filament (~10 nm)</text>
</svg>

#### Keratin and lamin variations

- **Keratins** must form type I/type II heterodimers (obligate heteropolymers). Neither type forms filaments alone under physiological conditions. Keratin filaments assemble into bundles and networks anchored at desmosomes and hemidesmosomes, with the tonofilament bundles typical of epidermal keratinocytes.
- **Lamins** form dimers that associate head-to-tail into polar-appearing linear polymers, which are then laterally associated into the nuclear lamina, a meshwork about 14 nm thick at the inner nuclear membrane. Cryo-ET of mammalian nuclei shows lamin filaments approximately 3.5 nm in diameter organized as a meshwork, rather than the 10 nm morphology of cytoplasmic IFs. Reported numbers vary by cell type and preparation.
- **Neurofilaments** are obligate heteropolymers: NF-L plus NF-M or NF-H, or α-internexin. The long, charged C-terminal tails of NF-M and NF-H project laterally as side-arms and set interfilament spacing, which determines axonal caliber.

---

### Biophysical and Mechanical Properties

#### Comparison with actin and microtubules

| Property | Actin filament | Microtubule | Intermediate filament |
| --- | --- | --- | --- |
| Diameter | about 7–9 nm | about 25 nm | about 10 nm |
| Subunit | G-actin (about 42 kDa) | αβ-tubulin (about 100 kDa) | Coiled-coil dimers/tetramers (rod about 45–65 kDa) |
| Polarity | Polar | Polar | Apolar |
| Nucleotide | ATP | GTP | None required for assembly |
| Persistence length | about 10–17 µm | about 1–5 mm | about 0.3–1 µm (depends on type, ionic conditions) |
| Motor tracks | Myosins | Kinesins, dyneins | Not classical tracks; IFs are transported along microtubules and actin |
| Mechanical behavior | Stiff, breaks at low strain | Stiffest; buckles under compression | Flexible and extensible, strain-stiffening, high toughness |

#### Strain stiffening and extensibility

Single-filament and network rheology show that IFs can be stretched to several times their resting length (more than 200% strain in single-filament experiments in some reports) before breaking. The proposed mechanism is stepwise: initial elastic stretching of the filament, followed by unfolding of α-helices to β-sheet-like structures (an α→β transition), followed by stiffening and eventual rupture. [Inference] The relative contribution of α-helix unfolding versus sliding of subunits along one another appears to depend on filament type, hydration, and ionic conditions, and remains under investigation.

A simple, useful description of the network's behavior is its differential elastic modulus K, which rises with applied stress σ:

$$K = \frac{d\sigma}{d\gamma} \propto \sigma^{\beta}$$

where γ is the shear strain and β is a stiffening exponent. For many semiflexible biopolymer networks, β is predicted theoretically to be about 3/2 in entropic-stiffening regimes. Measured exponents for IF networks vary with crosslinking and ionic conditions.

**Example**

A vimentin network with K = 10 Pa at σ = 1 Pa that stiffens with β = 1 would give K ≈ 100 Pa at σ = 10 Pa. In an experiment, plotting log K against log σ and fitting the slope in the stiffening regime provides β. Real data usually show a crossover from a linear regime to a power-law regime.

#### Persistence length and mean-square end-to-end distance

For a semiflexible polymer with contour length L and persistence length $L_p$, the mean-square end-to-end distance in two dimensions is

$$\langle R^2 \rangle = 4 L_p L \left[1 - \frac{2L_p}{L}\left(1 - e^{-L/2L_p}\right)\right]$$

and in three dimensions

$$\langle R^2 \rangle = 2 L_p L \left[1 - \frac{L_p}{L}\left(1 - e^{-L/L_p}\right)\right]$$

**Example**

For a 3D filament with L = 2 µm and $L_p$ = 0.5 µm:

$$\langle R^2 \rangle = 2(0.5)(2)\left[1 - 0.25(1 - e^{-4})\right] \approx 2(1 - 0.25 \times 0.9817) \approx 1.509\ \mu\text{m}^2$$

so $\sqrt{\langle R^2 \rangle}$ is about 1.23 µm, noticeably shorter than the 2 µm contour length. This illustrates why IFs appear curved and wavy in micrographs.

```python
import numpy as np

def rms_end_to_end_3d(L, Lp):
    """Worm-like chain, 3D: <R^2> = 2 Lp L [1 - (Lp/L)(1 - exp(-L/Lp))]"""
    r2 = 2 * Lp * L * (1 - (Lp / L) * (1 - np.exp(-L / Lp)))
    return np.sqrt(r2)

for L in (0.5, 1.0, 2.0, 5.0, 10.0):   # µm
    print(f"L = {L:5.1f} um -> rms R = {rms_end_to_end_3d(L, 0.5):.2f} um")
```

**Output**



```
L =   0.5 um -> rms R = 0.43 um
L =   1.0 um -> rms R = 0.77 um
L =   2.0 um -> rms R = 1.23 um
L =   5.0 um -> rms R = 2.12 um
L =  10.0 um -> rms R = 3.07 um
```

The rms end-to-end distance grows sub-linearly with contour length for filaments longer than $L_p$, as expected for a flexible polymer. These values apply to the idealized worm-like chain model with the stated persistence length and are approximate.

---

### Dynamics and Regulation

Although IF assembly does not depend on nucleotide hydrolysis, IF networks are far from static.

#### Subunit exchange and turnover

- **Subunit exchange:** soluble tetramers (and in some systems, dimers) can exchange with subunits within existing filaments. FRAP experiments show that the soluble pool in cells is small, with exchange occurring on timescales from minutes to hours depending on cell type and IF type.
- **Severing and reannealing:** filaments can break and rejoin end-to-end. This has been visualized in living cells (for example vimentin in fibroblasts) and in vitro.
- **Active transport:** short filaments, called squiggles, and particles are transported along microtubules by kinesin-1 and cytoplasmic dynein, and along actin by myosins. Mature filaments are moved or bundled by these motors, and by actin retrograde flow. Vimentin and keratin precursors show a characteristic assembly, transport, and turnover cycle, with new filament material forming in the cell periphery and moving inward (keratin, in epithelial cells).

#### Phosphorylation

Phosphorylation of head (and sometimes tail) domains, usually at serine or threonine residues, introduces negative charge, disrupts head-rod and head-head interactions, and shifts the assembly equilibrium toward soluble tetramers or smaller oligomers.

| IF protein | Kinases | Result |
| --- | --- | --- |
| Vimentin | CDK1, Aurora B, Rho-kinase, PKA, PKC, PAK, Plk1 | Disassembly at mitosis; cytokinetic furrow resolution; motility changes |
| GFAP | CDK1, Rho-kinase, Aurora B | Mitotic disassembly in astrocytes |
| Keratins (K8/K18) | p38, JNK, PKC, ERK, others | Reorganization under stress; solubilization; modulation of apoptosis and interactions with 14-3-3 proteins |
| Lamins | CDK1 (and PKC) | Phosphorylation of sites flanking the rod drives nuclear lamina disassembly at nuclear envelope breakdown |
| Neurofilaments | CDK5, ERK, GSK3β | Phosphorylation of NF-M and NF-H tail KSP repeats affects axonal transport and spacing |

Lamina disassembly during prophase and reassembly during telophase (in cells with open mitosis) is controlled by phosphorylation and dephosphorylation of lamins, together with removal of the nuclear envelope.

#### Other post-translational modifications

- **O-GlcNAcylation:** found on keratins (K8/K18), lamins, vimentin, and neurofilaments, influencing solubility, stress responses, and filament organization.
- **Sumoylation and ubiquitination:** vimentin and keratin turnover, and lamin A regulation.
- **Farnesylation of prelamin A:** lamin A is synthesized as a precursor with a C-terminal CaaX motif, which is farnesylated, then cleaved. In the final cleavage step, ZMPSTE24 removes the farnesylated tail to yield mature lamin A. Lamin B1/B2 remain permanently farnesylated.
- **Citrullination, transglutamination, and proteolysis:** caspase cleavage of keratins and lamins during apoptosis; calpains cleave neurofilaments and vimentin.
- **Acetylation, glycation, and oxidation:** influence assembly and mechanical response, with relevance to aging and disease. [Inference] The functional significance of many of these modifications for filament mechanics in vivo is not fully resolved.

```mermaid
flowchart TD
    A["Soluble tetramers / ULFs"] -->|"annealing + compaction"| B["Mature 10 nm filaments"]
    B -->|"severing, subunit exchange"| A
    B -->|"kinase phosphorylation (CDK1, Aurora B, PKC, ROCK)"| C["Disassembly: soluble oligomers"]
    C -->|"phosphatases (for example PP1, PP2A)"| A
    B -->|"transport by kinesin-1, dynein, myosin, actin flow"| D["Redistribution in cell"]
    D --> B
    B -->|"caspase cleavage (stress/apoptosis)"| E["Fragmentation"]
```

---

### Cellular Functions

#### Mechanical resilience and cell integrity

- **Epithelia:** keratin filaments anchor into desmosomes (cell–cell adhesion) and hemidesmosomes (cell–matrix adhesion, via integrin α6β4 and plectin), distributing mechanical stress across tissue.
- **Skin and hair:** K5/K14 in basal keratinocytes and K1/K10 in the suprabasal epidermis maintain barrier integrity. Hair and nail keratins are heavily crosslinked by disulfide bonds with keratin-associated proteins (KAPs), giving rigidity.
- **Muscle:** desmin links Z-discs, costameres, mitochondria, and the nuclear envelope, integrating sarcomere mechanics and organelle position.

#### Cell shape, migration, and organelle positioning

Vimentin forms a cage around the nucleus, mechanically protecting it and cooperating with actin and microtubules. It supports cell migration, polarization, and the resilience of cells moving through confined spaces. It also influences positioning of mitochondria, endoplasmic reticulum, and lysosomes. Cells lacking vimentin show reduced stiffness and altered migration, although animals lacking vimentin develop surprisingly normally under standard conditions, consistent with compensatory mechanisms.

#### Nuclear structure: the lamina

Lamins A/C and B-type lamins form the nuclear lamina underneath the inner nuclear membrane. Functions include:

- Nuclear shape, stiffness, and mechanical integrity.
- Anchoring of heterochromatin at the nuclear periphery via lamina-associated domains (LADs).
- Positioning nuclear pore complexes.
- Connection to the cytoskeleton through the LINC complex (SUN and KASH domain proteins), which transmits force from the cytoskeleton to the nucleus.
- Regulation of gene expression, DNA replication, and DNA repair. Lamin A/C levels scale with tissue stiffness, which has been proposed to tune nuclear mechanics to the tissue environment.

#### Neurons and axonal caliber

Neurofilaments are abundant in large myelinated axons, where they expand axonal diameter and thereby increase conduction velocity. Their phosphorylation-dependent side-arm interactions affect spacing, and accumulation of neurofilaments is a hallmark of several neurodegenerative conditions.

#### Signaling and stress responses

IFs function as scaffolds for signaling proteins. K8/K18 modulate apoptosis (for example through interactions with TNF receptor signaling and 14-3-3 proteins). Keratins and vimentin influence mTOR and Akt signaling, and GFAP participates in astrocyte reactivity. Small heat shock proteins such as αB-crystallin bind IFs, and chaperone-mediated protection of IFs is important in cardiac and skeletal muscle.

#### Specialized IFs

- **Lens fiber cells:** beaded filaments (filensin, phakinin) and vimentin contribute to lens transparency and cell architecture.
- **Nestin:** marks neural progenitors and is used as a progenitor marker.
- **Hair follicle and nail:** hard α-keratins form the cortex.

---

### Cross-talk with Actin and Microtubules

- **Plectin:** a giant crosslinker that binds IFs, actin, microtubules, and adhesion complexes (hemidesmosomes, focal adhesions, desmosomes, Z-discs). Plectin mutations cause EBS with muscular dystrophy, among other conditions.
- **Other cytolinkers:** BPAG1/dystonin and desmoplakin (linking keratins to desmosomes); spectraplakins (ACF7/MACF1) bridging actin and microtubules.
- **Motors and transport:** kinesin-1 and dynein transport IF precursors and filaments along microtubules, and myosin-driven actin flow carries IFs in the cell cortex.
- **Mutual dependency:** perturbing microtubules (for example, with nocodazole) causes vimentin and keratin networks to collapse or reorganize in many cell types, while loss of IFs alters microtubule organization, actin stress fiber architecture, and focal adhesion dynamics. [Inference] The causal direction of some of these effects likely varies between cell types.

---

### Experimental Methods

#### Biochemical preparation and in vitro assembly of vimentin

1. Express recombinant vimentin in *E. coli* as inclusion bodies.
2. Wash inclusion bodies and solubilize in 8 M urea.
3. Purify by ion-exchange chromatography (for example DEAE or CM) in urea and, if desired, a final size-exclusion step.
4. Stepwise dialyze into low-salt buffer (for example 2 mM sodium phosphate pH 7.5) to form tetramers.
5. Trigger assembly by adding salt (for example 50–100 mM NaCl in 2 mM phosphate, pH 7.0–7.5) and incubating at 37 °C for 1 h. Mature filaments appear over this time, and ULF intermediates appear within seconds.
6. Inspect by negative-stain TEM, and by STEM for mass per length.

#### Common techniques

- **Immunofluorescence with type-specific antibodies:** widely used in diagnostic pathology (cytokeratins for carcinomas, vimentin for mesenchymal tumors, GFAP for glial tumors, desmin for muscle tumors).
- **Live-cell imaging with fluorescent protein fusions:** FP-vimentin and FP-keratin reveal transport, squiggle movement, and turnover. Tagging can perturb assembly, so low expression or knock-in approaches are preferred.
- **FRAP, FLIP, and photoconversion:** measure exchange and mobility.
- **Atomic force microscopy and optical tweezers:** single-filament mechanics, including stretching and unfolding.
- **Rheology of reconstituted networks:** shear modulus, strain stiffening, and effects of ions and crosslinkers.
- **Electron microscopy, cryo-EM, and cryo-ET:** filament architecture and lamina structure. [Inference] High-resolution structures of full mature filaments for most IF types remain incomplete as of the most recent published data I am aware of, and details of subunit packing continue to be refined.
- **Crystallography of rod fragments:** structure of coiled-coil fragments and the coil 2B region, which guided models of the tetramer.
- **Genetics and cell models:** knockouts (vimentin, desmin, keratins), patient-derived cells, and CRISPR knock-ins.
- **Tools and inhibitors:** withaferin A and acrylamide perturb vimentin networks; FFA (faulty filament assembly compounds) and other reagents are sometimes used, though many have off-target effects. Farnesyltransferase inhibitors affect prelamin A processing.

---

### Diseases of Intermediate Filaments

Most IF diseases arise from **dominant-negative missense mutations**, particularly in the rod end motifs, which poison assembly of the heteropolymer.

| Gene(s) | Disease | Mechanism and tissue |
| --- | --- | --- |
| *KRT5*, *KRT14* | Epidermolysis bullosa simplex (EBS) | Basal keratinocyte fragility, cytolysis and blistering after minor trauma |
| *KRT1*, *KRT10* | Epidermolytic hyperkeratosis | Suprabasal keratin aggregation |
| *KRT8*, *KRT18* | Susceptibility to liver disease; Mallory–Denk bodies | Hepatocyte stress response and aggregation |
| *KRT6*, *KRT16*, *KRT17* | Pachyonychia congenita | Nail and palmoplantar defects |
| *DES* | Desminopathy | Skeletal and cardiac myopathy with desmin aggregates |
| *VIM* | Rare cataract and multisystem phenotypes in reported variants | Lens and other tissues |
| *GFAP* | Alexander disease | Astrocytic Rosenthal fibers, leukodystrophy |
| *NEFL*, *NEFH* | Charcot–Marie–Tooth disease (some forms), ALS-associated variants | Axonal transport and neurofilament aggregates |
| *LMNA* | Laminopathies: Emery–Dreifuss muscular dystrophy, dilated cardiomyopathy, limb-girdle dystrophy, familial partial lipodystrophy, Hutchinson–Gilford progeria syndrome (HGPS) | Nuclear fragility, altered chromatin organization and signaling |
| *LMNB1*, *LMNB2* | Leukodystrophy (LMNB1 duplication); neurodevelopmental syndromes | Dosage sensitivity in brain |
| *GAN* (gigaxonin) | Giant axonal neuropathy | Defect in ubiquitin-mediated degradation of IFs; neurofilament accumulation |

Notes:

- **HGPS** is most often caused by a splicing-activating *LMNA* point mutation (c.1824C>T, p.G608G) that deletes 50 amino acids and leaves a permanently farnesylated truncated prelamin A called progerin, which is toxic to the nucleus. Farnesyltransferase inhibitors such as lonafarnib have been used therapeutically in HGPS and showed modest improvements in clinical outcomes.
- **Biomarkers and diagnostics:** IF type is used in tumor classification. Neurofilament light chain (NfL) in cerebrospinal fluid and blood is a widely used biomarker of neuroaxonal injury.
- **Genotype–phenotype relationships** are complex, with phenotypes varying between mutations, and modifier genes and environmental factors contributing. Treat the table above as representative, not exhaustive.

---

### Common Pitfalls

- IFs are **not polar** and are not nucleotide-driven polymers. Do not use the terms "plus end" and "minus end" for the filament itself.
- IFs are not "just static scaffolds." They undergo exchange, severing, annealing, and transport, and respond to stress through post-translational modifications.
- Keratins are **obligate heteropolymers**. Expressing a single keratin type does not generate normal filaments.
- Lamins do not simply form 10 nm filaments like the cytoplasmic IFs; the lamina is a distinct meshwork with different filament morphology in cryo-ET.
- The commonly cited numbers (32 monomers per cross-section, diameter, persistence length, extensibility) are approximate, differ among IF types, and depend on buffer, hydration, and method.
- Antibodies against "keratin" or "vimentin" can cross-react among family members; use validated reagents.
- Overexpressed FP-tagged IF proteins and some small-molecule inhibitors (withaferin A, acrylamide) can perturb non-IF targets or network organization, so use controls.
- Loss-of-function and dominant-negative alleles can have different phenotypes. Knockout phenotypes may be mild because of redundancy, while point mutations that disrupt assembly can be severe.

**Conclusion**

Intermediate filaments are nonpolar, nucleotide-independent, hierarchically assembled polymers built from coiled-coil dimers of a large, tissue-specific protein family. Their flexibility, extensibility, and strain-stiffening make them the cytoskeleton's primary mechanical safeguard, protecting cells and nuclei from rupture, while regulated phosphorylation, subunit exchange, and cytolinker connections let networks reorganize in response to division, migration, and stress. Because assembly depends on precise coiled-coil interactions, mutations in IF genes frequently cause dominant-negative disease in skin, muscle, nervous system, and nucleus.

**Related Topics**

- Keratin biology, desmosomes, and hemidesmosomes
- Vimentin in migration, EMT, and nuclear protection
- Nuclear lamina, LINC complex, and nuclear mechanotransduction
- Laminopathies and progeria
- Neurofilaments, axonal caliber, and neurodegeneration biomarkers
- Plectin and cytolinker proteins
- Coiled-coil structure and heptad repeat prediction
- Cytoskeletal crosstalk among actin, microtubules, and intermediate filaments
- Polymer physics: worm-like chains and strain-stiffening networks
- Post-translational regulation of cytoskeletal proteins
- Desmin and muscle architecture
- Tumor diagnostics using IF immunohistochemistry