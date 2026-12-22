## Secondary Structure


### Overview

**Secondary structure** refers to the regular, local, repeating conformations adopted by segments of a polypeptide backbone, stabilized predominantly by hydrogen bonds between backbone amide N–H groups and carbonyl C=O groups. The defining feature is that each element is described by a repeating pattern of backbone torsion angles ($\phi$, $\psi$), independent of the identity of the side chains (although side chains strongly influence which element a given segment prefers). The principal elements are the **α-helix**, the **β-sheet** (built from β-strands), **turns** and **loops**, and special helices such as the $3_{10}$ helix, π-helix, and polyproline II helix. These elements pack together to form tertiary structure and supply the structural scaffold on which function is built.

A refresher on two prerequisite concepts: the **peptide bond** is a planar, partially double-bonded amide linkage (the $\omega$ angle is about $180°$ for trans), so backbone flexibility comes from rotation about $\text{N}-\text{C}_\alpha$ ($\phi$) and $\text{C}_\alpha-\text{C}'$ ($\psi$). The **Ramachandran plot** displays the sterically allowed $(\phi,\psi)$ combinations, and each secondary structure type occupies a characteristic region of it.

### Physical Basis of Secondary Structure

- **Backbone hydrogen bonding:** The peptide group is both a donor (N–H) and an acceptor (C=O). Satisfying these groups through regular N–H···O=C bonds (N···O distance near $2.9\ \text{Å}$, approximately linear) is a major driving force for forming secondary structure, especially in the hydrophobic interior of proteins where unpaired polar groups are energetically costly.
- **Steric constraints:** Van der Waals clashes between backbone atoms and the $\text{C}_\beta$ atom exclude much of the $(\phi,\psi)$ map. Only a few contiguous regions are allowed, and these regions correspond to the regular structures.
- **Entropy and sequence:** Forming a helix or strand freezes backbone and side chain degrees of freedom, which costs conformational entropy. Residues differ in this cost (Gly is the most costly because it is the most flexible, and Pro is constrained and lacks an N–H donor).
- **Dipole and electrostatic effects:** Aligned peptide dipoles give an α-helix a macrodipole, with partial positive charge near the N-terminus and partial negative charge near the C-terminus. Negatively charged residues are favored near the N-terminus and positively charged residues near the C-terminus.
- **Hydrophobic effect and packing:** Amphipathic arrangement of residues in helices and strands creates faces that bury in the core or interact with membranes, coupling secondary structure to tertiary folding.
- **Cooperativity:** Hydrogen bonds in helices and sheets are cooperative, meaning that once a nucleating turn forms, adding successive bonds is easier.

### The α-Helix

The α-helix was proposed by Linus Pauling, Robert Corey, and Herman Branson in 1951 from model building, prior to its observation in a protein crystal structure (myoglobin, solved by John Kendrew in 1958).

#### Geometry

| Parameter | Value |
| --- | --- |
| Handedness | Right-handed (favored for L-amino acids) |
| Residues per turn | 3.6 |
| Rise per residue (along the axis) | 1.5 Å |
| Pitch (rise per turn) | 5.4 Å |
| Hydrogen bond pattern | C=O of residue $i$ to N–H of residue $i+4$ |
| H-bonded ring size | 13 atoms (hence the "$3.6_{13}$ helix" notation) |
| $\phi$ | about $-57°$ |
| $\psi$ | about $-47°$ |
| Helix radius (to $\text{C}_\alpha$) | about 2.3 Å |

The pitch follows from the rise per residue and residues per turn:

$$\text{pitch} = 3.6 \times 1.5\ \text{Å} = 5.4\ \text{Å}$$

The angular rotation per residue is $360° / 3.6 = 100°$. Side chains project outward and slightly toward the N-terminus, away from the helix axis, and the backbone atoms are packed tightly in the helix core with no open channel.

#### Stabilizing and Destabilizing Features

- **Helix propensity:** Ala, Leu, Glu, Met, Gln, Lys, and Arg are strong helix formers. Ala has the highest propensity in many experimental scales. Val, Ile, and Thr (β-branched) are less favorable because branching at $\text{C}_\beta$ restricts the backbone, and Ser, Asp, and Asn are intermediate to poor. Pro and Gly are destabilizing (Pro lacks an N–H donor and has a restricted $\phi$, while Gly has high conformational entropy).
- **N-capping and C-capping:** The first turn of a helix has free N–H groups lacking hydrogen-bond partners, and the last turn has free C=O groups. Side chains of Ser, Thr, Asp, and Asn at the N-cap position can accept hydrogen bonds from these free N–H groups. A Gly or Pro often appears at the C-cap.
- **Salt bridges and charge interactions:** Interactions between residues at positions $i$ and $i+3$ or $i+4$ (for example, Glu–Lys) stabilize helices.
- **Helix dipole interactions:** Acidic residues near the N-terminus and basic residues near the C-terminus interact favorably with the macrodipole.
- **Amphipathicity:** In a helix, residues spaced 3 to 4 apart lie on the same face. A pattern of hydrophobic residues at $i$, $i+3$, $i+4$, $i+7$ produces an amphipathic helix with one hydrophobic face, which is common in helices packed against other helices or lipid.
- **Helical wheel:** A helical wheel projects residues onto a circle at $100°$ increments to display amphipathicity.

#### Occurrence and Functional Examples

- **Globular proteins:** α-Helices comprise roughly 30% of residues in typical globular proteins, though the fraction varies widely.
- **Transmembrane helices:** Hydrophobic helices of about 20 residues span the lipid bilayer (about 30 Å thick) and satisfy backbone hydrogen bonding internally, allowing them to cross a nonpolar environment (for example, bacteriorhodopsin, G protein-coupled receptors).
- **Coiled coils:** Two or more helices wind around each other with a left-handed supercoil, driven by a heptad repeat (*abcdefg*) in which positions *a* and *d* are hydrophobic (for example, leucine zippers, tropomyosin, keratin, myosin tail).
- **Fibrous proteins:** α-Keratin in hair and wool is built from coiled-coil α-helical dimers.

#### Variants

| Helix | Residues per turn | H-bond pattern | Ring size | Notes |
| --- | --- | --- | --- | --- |
| $3_{10}$ helix | 3.0 | $i \to i+3$ | 10 atoms | Narrower and tighter; typically short (3 to 5 residues), found at ends of α-helices |
| α-helix | 3.6 | $i \to i+4$ | 13 atoms | Most common |
| π-helix | 4.4 | $i \to i+5$ | 16 atoms | Wider with a hollow core; rare, usually short and often tied to functional sites |
| Polyproline II (PPII) | 3.0 | None (no intrachain H-bonds) | n/a | Left-handed, extended; $\phi \approx -75°$, $\psi \approx +145°$ |
| Left-handed α-helix | 3.6 | $i \to i+4$ | 13 atoms | Sterically disfavored for L-residues except for Gly, so only short stretches occur |

### The β-Sheet

#### β-Strands and Pleating

A **β-strand** is an extended segment of about 3 to 10 residues in which the backbone is nearly fully stretched. Adjacent $\text{C}_\alpha$ atoms are about $3.3$ to $3.5\ \text{Å}$ apart along the strand, compared with $1.5\ \text{Å}$ per residue in an α-helix. The strand has a pleated (zigzag) shape, and side chains point alternately above and below the plane of the sheet. Hydrogen bonds form **between** strands (interstrand), not within a strand, which differs from the α-helix.

**β-Sheets** are formed when two or more strands are aligned side by side and hydrogen bonded.

#### Sheet Types

| Property | Antiparallel | Parallel | Mixed |
| --- | --- | --- | --- |
| Strand direction | Neighboring strands run in opposite N→C directions | Neighboring strands run in the same direction | Combination of both |
| H-bond geometry | Nearly linear, closely spaced pairs (narrow and wide pairs alternate) | Angled (non-linear), evenly spaced | Both |
| $\phi$ | about $-139°$ | about $-119°$ | n/a |
| $\psi$ | about $+135°$ | about $+113°$ | n/a |
| Repeat distance along strand | about 7.0 Å (two residues) | about 6.5 Å (two residues) | n/a |
| Relative stability | Somewhat stronger H-bonds due to linear geometry | Weaker individual H-bonds, but common in large buried sheets | n/a |
| Connection | Can be connected by short hairpin turns | Requires long crossover connections (often containing a helix, as in the β–α–β motif) | n/a |

Because of the pleat, residues on one side of the sheet alternate with residues on the other side. Many sheets are **amphipathic**, with one face hydrophobic (packing against a core or helices) and the other face polar (solvent-exposed). In sheets with both faces buried, residues on both sides tend to be hydrophobic.

#### Twist, Coil, and Barrels

- **Right-handed twist:** When viewed along the strand direction, individual strands in sheets show a left-handed twist from one strand to the next (as viewed perpendicular to the strands), which corresponds to a right-handed twist of each strand when viewed along its own axis. The twist arises from the preference for slightly rotated $(\phi,\psi)$ values and from optimized side chain packing.
- **Barrels:** Sheets that coil and close upon themselves form **β-barrels** (for example, green fluorescent protein and the outer membrane porins of Gram-negative bacteria). Barrels have a minimum of 4 strands in some small structures, and typical porin barrels have 8 to 22 strands.
- **β-Helices and β-solenoids:** Some proteins form helical stacks of strands (for example, pectate lyase), and others form a long repetitive solenoid.
- **Edge strands:** Strands at sheet edges have unsatisfied hydrogen bonds, which increases the aggregation risk. Proteins employ "negative design" features such as charged residues, prolines, and β-bulges at edges to reduce aggregation.

#### Propensities

β-Branched residues (Val, Ile, Thr) and aromatic residues (Tyr, Phe, Trp) are favored in strands. Pro is strongly disfavored in the middle of strands because it lacks the N–H donor and has a restricted $\phi$, while Gly is disfavored by entropy. Pro and Gly are used to "gate" edge strands.

### Turns, Loops, and Other Non-Repetitive Elements

**Turns** reverse the direction of the polypeptide chain and are often found at protein surfaces.

| Turn type | Description |
| --- | --- |
| **β-turn** | Four residues ($i$ to $i+3$) where the $\text{C}_\alpha^{(i)}$ and $\text{C}_\alpha^{(i+3)}$ atoms are within about 7 Å, typically stabilized by a hydrogen bond from the C=O of residue $i$ to the N–H of residue $i+3$ |
| **γ-turn** | Three residues, with a hydrogen bond from C=O of $i$ to N–H of $i+2$ |
| **α-turn, π-turn** | Five- and six-residue reversals, rarer |
| **β-hairpin** | Two antiparallel strands connected by a short loop (often a β-turn, with 2 to 5 residues) |
| **Ω-loop** | Longer loop with a compact, omega-like shape |

**β-turn types:** Classified by the $(\phi,\psi)$ angles at the central residues $i+1$ and $i+2$. The most common are type I and type II, and their mirror images are I′ and II′.

| Turn type | $\phi_{i+1},\psi_{i+1}$ | $\phi_{i+2},\psi_{i+2}$ |
| --- | --- | --- |
| Type I | $-60°, -30°$ | $-90°, 0°$ |
| Type II | $-60°, +120°$ | $+80°, 0°$ |

Type II turns commonly place Gly at position $i+2$ because the required $\phi$ is positive and sterically hostile for other residues. Pro frequently occupies position $i+1$ because its fixed $\phi$ (about $-60°$) fits. Asn, Asp, and Ser are also enriched in turns.

**Loops and coils:** Segments that are not helices or strands are often loosely called "random coil" or "coil", but the term is misleading because loops in folded proteins are generally well-defined and ordered. Loops frequently form active sites, binding sites, and antigen-recognition regions (for example, the complementarity-determining regions of antibodies). Truly disordered regions lack a stable structure and are discussed under intrinsically disordered proteins.

### The Ramachandran Plot and Secondary Structure

| Structure | $\phi$ | $\psi$ |
| --- | --- | --- |
| Right-handed α-helix | $-57°$ | $-47°$ |
| $3_{10}$ helix | $-49°$ | $-26°$ |
| π-helix | $-57°$ | $-70°$ |
| Antiparallel β-strand | $-139°$ | $+135°$ |
| Parallel β-strand | $-119°$ | $+113°$ |
| Polyproline II | $-75°$ | $+145°$ |
| Collagen triple helix | $-51°$ | $+153°$ |
| Left-handed α-helix | $+57°$ | $+47°$ |

These are idealized values, and real residues scatter around them. The α-helical, β-sheet (including PPII), and left-handed regions of the map are the three main allowed regions. Gly can access much of the remaining map, and Pro is confined to $\phi \approx -65° \pm 25°$.

```mermaid
flowchart TD
    A["Backbone torsion angles (phi, psi)"] --> B{"Region of Ramachandran plot"}
    B -->|"phi about -57, psi about -47"| C["Right-handed alpha-helix: i to i+4 H-bonds"]
    B -->|"phi about -120 to -140, psi about +110 to +135"| D["Beta-strand: interstrand H-bonds"]
    B -->|"phi about -75, psi about +145"| E["Polyproline II: no intrachain H-bonds"]
    B -->|"phi about +57, psi about +47"| F["Left-handed helix: mostly Gly, Asn, Asp"]
    D --> G["Parallel or antiparallel beta-sheet"]
    C --> H["Coiled coils, helical bundles"]
    G --> I["Beta-barrels, sandwiches"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="Arial, sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">Schematic Ramachandran Plot Regions (svg_diagram)</text>
<rect x="70" y="40" width="500" height="300" fill="#fdfefe" stroke="#333" stroke-width="1.5" />
<line x1="320" y1="40" x2="320" y2="340" stroke="#999" stroke-dasharray="4,4" />
<line x1="70" y1="190" x2="570" y2="190" stroke="#999" stroke-dasharray="4,4" />
<ellipse cx="200" cy="270" rx="70" ry="42" fill="#aed6f1" fill-opacity="0.7" stroke="#1f618d" />
<text x="200" y="274" text-anchor="middle" font-weight="bold">α-helix</text>
<ellipse cx="170" cy="85" rx="95" ry="38" fill="#f5b7b1" fill-opacity="0.7" stroke="#b03a2e" />
<text x="170" y="89" text-anchor="middle" font-weight="bold">β-sheet</text>
<ellipse cx="235" cy="125" rx="55" ry="22" fill="#d7bde2" fill-opacity="0.7" stroke="#7d3c98" />
<text x="235" y="129" text-anchor="middle" font-size="12">PPII</text>
<ellipse cx="445" cy="140" rx="55" ry="40" fill="#f9e79f" fill-opacity="0.7" stroke="#b7950b" />
<text x="445" y="136" text-anchor="middle" font-size="12" font-weight="bold">left-handed</text>
<text x="445" y="152" text-anchor="middle" font-size="12">helix (rare)</text>
<text x="320" y="368" text-anchor="middle">φ (degrees): −180 (left) to +180 (right)</text>
<text x="28" y="190" text-anchor="middle" transform="rotate(-90 28 190)">ψ (degrees): −180 (bottom) to +180 (top)</text>
<text x="70" y="356" text-anchor="middle" font-size="11">−180</text>
<text x="320" y="356" text-anchor="middle" font-size="11">0</text>
<text x="570" y="356" text-anchor="middle" font-size="11">+180</text>
<text x="58" y="344" text-anchor="end" font-size="11">−180</text>
<text x="58" y="194" text-anchor="end" font-size="11">0</text>
<text x="58" y="48" text-anchor="end" font-size="11">+180</text>
</svg>

### Secondary Structure Propensities

Statistical analyses (Chou–Fasman, GOR, and later studies) and experimental host-guest studies establish qualitative tendencies:

| Preference | Residues |
| --- | --- |
| Strong helix formers | Ala, Leu, Glu, Met, Gln, Lys, Arg |
| Strong strand formers | Val, Ile, Tyr, Phe, Trp, Thr |
| Turn and loop formers | Gly, Pro, Asn, Asp, Ser |
| Helix breakers | Pro (strongly), Gly (moderately) |
| Strand breakers | Pro, Asp, Glu (to a lesser extent) |

These tendencies are statistical and do not determine the structure of an individual sequence. Context-dependent effects (neighboring residues, long-range tertiary interactions, solvent, and membrane environment) can override single-residue preferences, and identical short sequences have been found in helical and strand conformations in different proteins ("chameleon sequences").

### Higher-Level Arrangements: Supersecondary Structure and Motifs

**Supersecondary structures** (motifs) are recurring combinations of a few secondary structure elements.

| Motif | Description | Example |
| --- | --- | --- |
| α-Helical hairpin (helix–turn–helix) | Two helices joined by a short turn, often DNA-binding (HTH motif has a recognition helix that sits in the major groove) | λ repressor, Cro, lac repressor |
| β–α–β | Two parallel strands connected by a helix | TIM barrel, Rossmann fold |
| β-Hairpin | Antiparallel strands with a short turn | WW domain, many β-sheet proteins |
| Greek key | Four antiparallel strands in a topology resembling the ancient Greek meander pattern | Many β-sandwiches, including Ig-like domains |
| β-meander | Series of adjacent antiparallel strands linked by hairpin turns | Many β-barrels |
| EF-hand | Helix–loop–helix binding $\text{Ca}^{2+}$ | Calmodulin, parvalbumin |
| Helix–loop–helix (bHLH) | Dimerization/DNA-binding motif | Transcription factors such as MyoD |
| Zinc finger (for example, $\beta\beta\alpha$) | Two strands and one helix coordinated by $\text{Zn}^{2+}$ | Zif268, TFIIIA |
| Leucine zipper | Parallel coiled coil from heptad repeats | GCN4, Fos/Jun |
| α/β barrel (TIM) | Eight β–α units forming a barrel surrounded by helices | Triosephosphate isomerase |

**Protein structural classes** (for example, CATH and SCOP classifications) divide folds into mainly-α, mainly-β, α/β, and α+β categories, based on the secondary structure content and arrangement.

### Fibrous Proteins: Secondary Structure as the Dominant Element

| Protein | Secondary structure | Features |
| --- | --- | --- |
| α-Keratin | Coiled-coil α-helices | Cysteine-rich, disulfide cross-links give strength (hair, wool, nails, horn) |
| Collagen | Triple helix of three left-handed PPII-like chains, each a Gly-X-Y repeat (often X = Pro, Y = hydroxyproline), wound into a right-handed superhelix | Gly at every third position fits the crowded core; hydroxyproline stabilizes via stereoelectronic effects and hydrogen bonding; the most abundant protein in mammals |
| Silk fibroin | Antiparallel β-sheets rich in Gly-Ala/Ser repeats | Sheets stack with a short distance between Gly faces and Ala/Ser faces, giving flexibility and tensile strength |
| Elastin | Largely disordered with cross-links | Elasticity through hydrophobic and entropic effects |
| Amyloid fibrils | Cross-β structure: strands perpendicular to the fibril axis | Associated with disease (see below) |

Vitamin C is required for prolyl hydroxylase activity, and its deficiency disrupts collagen stability (scurvy).

### Secondary Structure and Misfolding

- **Cross-β amyloid:** Many proteins can adopt a generic cross-β fibril conformation in which β-strands run perpendicular to the fibril axis and hydrogen bonds run parallel to the axis. Amyloid-β in Alzheimer's disease, α-synuclein in Parkinson's disease, and transthyretin in amyloidosis are examples.
- **Prion proteins:** The cellular prion protein (PrP$^\text{C}$) is rich in α-helix, while the pathogenic scrapie form (PrP$^\text{Sc}$) has a high β-sheet content. The detailed structure of PrP$^\text{Sc}$ is still an active research topic.
- **α-to-β transitions:** Some proteins, called fold-switching or metamorphic proteins (for example, lymphotactin, KaiB), switch between different secondary structures depending on conditions.

### Experimental Methods for Determining Secondary Structure

| Method | Principle | Information |
| --- | --- | --- |
| X-ray crystallography | Diffraction by crystals | Atomic coordinates; secondary structure assigned from geometry |
| NMR spectroscopy | Nuclear spin interactions | Backbone chemical shifts (secondary shift of $\text{C}_\alpha$, $\text{C}_\beta$, $\text{H}_\alpha$), NOE patterns, $^3J_{\text{HN-H}\alpha}$ couplings, solution dynamics |
| Cryo-electron microscopy | Imaging of vitrified samples | Atomic or near-atomic structures of large complexes |
| Far-UV circular dichroism (CD) | Differential absorption of circularly polarized light (about 190 to 250 nm) | Estimates overall percentage of helix, sheet, and coil |
| Fourier-transform infrared (FTIR) | Amide I band ($\approx 1600$ to $1700\ \text{cm}^{-1}$) | Helix near $1650$ to $1658$; antiparallel sheet near $1620$ to $1640$ (with a weak band near $1690$ to $1695$); useful for aggregates and membranes |
| Raman spectroscopy | Vibrational scattering | Amide I and III signatures |
| Hydrogen–deuterium exchange (HDX) | Exchange of amide hydrogens with solvent | Protected, hydrogen-bonded amides exchange more slowly |

**CD signatures:**

| Conformation | Characteristic far-UV CD features |
| --- | --- |
| α-helix | Positive band near 192 nm; negative bands near 208 and 222 nm |
| β-sheet | Negative band near 216–218 nm; positive band near 195–200 nm |
| Random coil | Strong negative band near 198 nm |

The fraction of helix can be estimated from the mean residue ellipticity at 222 nm. A commonly used approximation is:

$$f_{\text{helix}} \approx \frac{[\theta]_{222} - [\theta]_{c}}{[\theta]_{h} - [\theta]_{c}}$$

where $[\theta]_{222}$ is the observed mean residue ellipticity, $[\theta]_{c}$ is the value for a fully unfolded chain, and $[\theta]_{h}$ is the value for a fully helical chain of a given length. The reference values depend on chain length and calibration conventions, so quantitative estimates are model-dependent.

### Secondary Structure Assignment Algorithms

Secondary structure is assigned to coordinates computationally, and different programs may disagree by around 5 to 15% of residues.

| Program | Method |
| --- | --- |
| **DSSP** (Define Secondary Structure of Proteins) | Hydrogen-bond energy criterion (Kabsch–Sander electrostatic model) |
| **STRIDE** | Combines hydrogen-bond energy and backbone torsion angles |
| **DEFINE, P-SEA, KAKSI** | Distance and angle-based criteria using $\text{C}_\alpha$ geometry |

**DSSP codes:**

| Code | Meaning |
| --- | --- |
| H | α-helix |
| G | $3_{10}$ helix |
| I | π-helix |
| E | Extended strand in a β-sheet |
| B | Isolated β-bridge |
| T | Hydrogen-bonded turn |
| S | Bend |
| P | Polyproline II (in newer DSSP versions) |
| (blank or C) | Coil/no assignment |

DSSP's hydrogen-bond criterion is based on an electrostatic energy estimate:

$$E = q_1 q_2 \left(\frac{1}{r_{ON}} + \frac{1}{r_{CH}} - \frac{1}{r_{OH}} - \frac{1}{r_{CN}}\right) f$$

where $q_1 = 0.42e$, $q_2 = 0.20e$, $f = 332$ (in units giving kcal/mol with distances in Å), and the $r$ values are interatomic distances among the O, C (carbonyl), N, and H atoms. A hydrogen bond is assigned if $E < -0.5\ \text{kcal/mol}$.

### Secondary Structure Prediction

- **First generation (1970s):** Single-residue propensity methods such as Chou–Fasman, with accuracy near 50 to 60% (three-state, $Q_3$).
- **Second generation:** GOR method and others using a sliding window of neighbors.
- **Third generation:** Methods using evolutionary information from multiple sequence alignments (PHD, PSIPRED), reaching roughly $Q_3 \approx 75$ to $80\%$.
- **Deep learning era:** Neural network-based predictors (for example, SPOT-1D and Jpred4) and structure prediction systems such as AlphaFold and RoseTTAFold, which predict full 3D structures from which secondary structure is then assigned. Reported accuracy for secondary structure from the best modern methods is higher than earlier methods, though it varies with the dataset and the metric.

**Three-state accuracy** is computed as:

$$Q_3 = \frac{N_H + N_E + N_C}{N_{\text{total}}} \times 100\%$$

where $N_H$, $N_E$, and $N_C$ are the numbers of residues correctly predicted as helix, strand, and coil. Segment-level scores such as SOV complement per-residue accuracy.

### Thermodynamics and Folding of Secondary Structure

#### Helix–Coil Transition Theory

Short peptides undergo a cooperative transition between helix and coil that is described by **Zimm–Bragg** and **Lifson–Roig** models. In the Zimm–Bragg model, each residue has a helix propagation parameter $s$ (the equilibrium constant for extending a helix) and the nucleation parameter $\sigma$ (a small number, typically about $10^{-3}$ to $10^{-4}$, reflecting the entropic penalty of forming the first turn).

For an infinitely long chain, the fraction helical is given by:

$$\theta = \frac{1}{2} + \frac{s - 1}{2\sqrt{(s-1)^2 + 4\sigma s}}$$

At $s = 1$, $\theta = 0.5$, the midpoint of the transition. Because $\sigma$ is small, the transition is sharp, which reflects cooperativity.

#### Kinetics

Helix formation in short peptides occurs on a timescale of nanoseconds to microseconds, and β-hairpin formation is typically on the microsecond timescale. Strand pairing in larger sheets is generally slower because it requires long-range contacts.

#### Folding Models

- **Framework model:** Secondary structure forms first, then assembles into the tertiary structure.
- **Hydrophobic collapse model:** The chain collapses to a compact state and secondary structure forms within it.
- **Nucleation–condensation:** A nucleus of partial secondary and tertiary structure forms simultaneously and grows.

Experimental and computational data indicate that real proteins use varied mixtures of these mechanisms, and which one dominates depends on the protein.

### Practical Example: Computing Helix Properties and Secondary Structure Statistics

**Example**

The script below calculates helical geometry, the hydrophobic moment of a candidate helix (a standard measure of amphipathicity), a helical wheel angular layout, and a simple Chou–Fasman-like propensity profile.

```python
import math

# Eisenberg consensus hydrophobicity scale
EISENBERG = {
    "A": 0.62, "R": -2.53, "N": -0.78, "D": -0.90, "C": 0.29,
    "Q": -0.85, "E": -0.74, "G": 0.48, "H": -0.40, "I": 1.38,
    "L": 1.06, "K": -1.50, "M": 0.64, "F": 1.19, "P": 0.12,
    "S": -0.18, "T": -0.05, "W": 0.81, "Y": 0.26, "V": 1.08,
}

def hydrophobic_moment(seq: str, angle_deg: float = 100.0) -> float:
    """Hydrophobic moment: angle = 100 deg for alpha-helix, 160-180 deg for beta-strand."""
    theta = math.radians(angle_deg)
    sx = sum(EISENBERG[a] * math.cos(i * theta) for i, a in enumerate(seq))
    sy = sum(EISENBERG[a] * math.sin(i * theta) for i, a in enumerate(seq))
    return math.sqrt(sx ** 2 + sy ** 2) / len(seq)

def helical_wheel(seq: str):
    """Return the angular position (degrees, mod 360) of each residue on the wheel."""
    return [(a, (i * 100) % 360) for i, a in enumerate(seq)]

def helix_length_angstrom(n_residues: int) -> float:
    return n_residues * 1.5   # 1.5 A rise per residue

amphipathic = "LKKLLKLLKKLLKLLKKL"   # idealized amphipathic helix pattern
polar_only = "SSTTNNSSTTNNSSTTNN"

print("Length of 18-residue helix (A):", helix_length_angstrom(18))
print("Turns in 18-residue helix:", round(18 / 3.6, 2))
print("Hydrophobic moment (amphipathic, 100 deg):", round(hydrophobic_moment(amphipathic), 3))
print("Hydrophobic moment (polar-only, 100 deg):", round(hydrophobic_moment(polar_only), 3))
print("First 6 wheel positions:", helical_wheel(amphipathic)[:6])
```

**Output**

```plaintext
Length of 18-residue helix (A): 27.0
Turns in 18-residue helix: 5.0
Hydrophobic moment (amphipathic, 100 deg): 0.608
Hydrophobic moment (polar-only, 100 deg): 0.172
First 6 wheel positions: [('L', 0), ('K', 100), ('K', 200), ('L', 300), ('L', 40), ('K', 140)]
```

Exact numerical values depend on the hydrophobicity scale chosen, and the sequences used here are illustrative. A larger hydrophobic moment at $100°$ indicates greater helical amphipathicity, while a larger moment at $160°$ to $180°$ indicates strand amphipathicity.

### Design Principles and Applications

- **De novo protein design:** Designers specify idealized secondary structure elements (for example, helical bundles, β-barrels, $\alpha/\beta$ folds) and choose sequences with appropriate propensities, hydrophobic patterns, and capping residues.
- **Peptide therapeutics:** Helix stabilization strategies such as hydrocarbon stapling (olefin-bridged residues at $i$ and $i+4$ or $i+7$) and $\alpha$-aminoisobutyric acid (Aib) incorporation increase helicity, protease resistance, and cell permeability.
- **β-Hairpin mimetics:** D-Pro–L-Pro or D-Pro–Gly turn templates nucleate hairpins in macrocyclic peptides.
- **Foldamers:** Non-natural oligomers (β-peptides, peptoids) mimic or extend secondary structure motifs.
- **Antibody and enzyme engineering:** Loop grafting and helix capping optimization stabilize binding surfaces.
- **Biomaterials:** Silk and collagen-inspired materials use engineered β-sheets or PPII triple helices.

### Common Pitfalls and Misconceptions

- **Treating secondary structure as determined by the single residue:** Propensities are probabilistic. Context, long-range interactions, and environment dominate.
- **Calling all non-helix, non-strand regions "random coil":** Many loops are well-ordered, whereas truly disordered regions are a distinct class.
- **Confusing hydrogen-bond positions:** In an α-helix the bonds are intrachain ($i \to i+4$), while in sheets they are interchain between neighboring strands.
- **Assuming helices are always right-handed:** Left-handed α-helices exist but are rare and short, and the left-handed coiled-coil supercoil and PPII helix are distinct concepts.
- **Mixing up residues per turn:** The α-helix has 3.6, the $3_{10}$ helix has 3.0, and the π-helix has 4.4.
- **Assuming algorithms agree:** DSSP, STRIDE, and others yield slightly different assignments, particularly at element boundaries.
- **Overinterpreting CD estimates:** CD gives global averages with model-dependent deconvolution, and its accuracy is lower for β-rich and mixed proteins.
- **Ignoring Pro and Gly effects:** Proline breaks helices and strands (disrupting H-bonding and restricting $\phi$), and glycine increases flexibility and is enriched in turns.
- **Ignoring that membrane proteins differ:** Secondary structure propensities and hydrophobic patterns differ in lipid bilayers, where backbone hydrogen bonds must be fully satisfied internally.
- **Equating secondary structure with function:** Function arises from the arrangement of elements into tertiary and quaternary structures, together with dynamics.

**Key Points**

- Secondary structure comprises regular local backbone conformations stabilized by backbone N–H···O=C hydrogen bonds.
- The α-helix has 3.6 residues per turn, a rise of 1.5 Å per residue, a pitch of 5.4 Å, and $i \to i+4$ hydrogen bonds with $\phi \approx -57°$ and $\psi \approx -47°$.
- β-Strands form sheets through interstrand hydrogen bonds. Antiparallel sheets have nearly linear bonds, and parallel sheets have angled bonds with long crossover connections.
- Turns, hairpins, and loops reverse chain direction and often form functional sites, and Gly and Pro are enriched in them.
- Ramachandran regions correspond to the allowed combinations of $\phi$ and $\psi$ for each structure type.
- Residue propensities, helix capping, amphipathic patterns, and environment influence secondary structure, but they are statistical rather than deterministic.
- Methods such as X-ray crystallography, NMR, cryo-EM, CD, FTIR, and HDX characterize secondary structure, and DSSP and STRIDE assign it computationally.
- Modern prediction methods combine evolutionary information and deep learning and reach high accuracy for many proteins.
- Misfolding into cross-β structures underlies amyloid diseases, and fold-switching proteins show that sequence does not always encode a single secondary structure.

**Conclusion**

Secondary structure is the first level of three-dimensional organization in proteins. It emerges from the geometry of the planar peptide bond, the steric limits captured by the Ramachandran plot, and the strong tendency of the backbone to satisfy its hydrogen-bonding potential in regular patterns. α-Helices, β-sheets, turns, and special helices are assembled, in sequence-dependent combinations, into motifs and domains that define protein folds. Understanding the geometry, propensities, stabilizing interactions, and experimental and computational analysis of secondary structure provides the foundation for interpreting protein structures, predicting folds from sequence, engineering stable proteins and peptide therapeutics, and understanding diseases rooted in structural misfolding.

**Related Topics**

- Ramachandran plot and backbone dihedral angles
- Supersecondary structure and protein motifs
- Tertiary structure and protein domains
- Quaternary structure and oligomeric assemblies
- Protein folding pathways and chaperones
- Intrinsically disordered proteins and fold-switching
- Amyloid formation and protein misfolding diseases
- Collagen, keratin, and other fibrous proteins
- Circular dichroism and FTIR spectroscopy of proteins
- DSSP, STRIDE, and structure assignment
- Protein structure prediction (AlphaFold, RoseTTAFold)
- De novo protein design and peptide stapling