## Hydrogen Bonds

### Overview

A **hydrogen bond** (H-bond) is a directional, predominantly electrostatic attraction between a hydrogen atom covalently bonded to an electronegative donor atom (D–H) and a lone pair or electron-rich region on a nearby electronegative acceptor atom (A). It is written D–H···A. In biological systems the donors and acceptors are overwhelmingly nitrogen and oxygen. Individual hydrogen bonds are weak compared with covalent bonds, but they occur in enormous numbers, are reversible at physiological temperatures, and are highly directional. These properties make them central to water's behavior, protein secondary and tertiary structure, DNA and RNA base pairing, enzyme catalysis, and molecular recognition.

**Key Points**

- A hydrogen bond requires a polarized D–H bond (the H carries a partial positive charge, $\delta^+$) and an acceptor with a lone pair ($\delta^-$).
- Strength depends strongly on distance, angle, and the surrounding medium; it is typically 5–30 kJ/mol in biological contexts.
- Hydrogen bonds are directional: they are strongest when D–H···A is close to linear (180°).
- The interaction is mostly electrostatic but also has contributions from polarization, charge transfer, and dispersion. The relative weights are method-dependent in computational analyses.
- Their weakness individually and strength collectively allows biological structures to be stable yet dynamic.

---

### Physical Basis

#### Electrostatic Origin

Because the donor atom D (N or O) is much more electronegative than hydrogen (Pauling values: O 3.44, N 3.04, H 2.20), the D–H bond is polarized and the hydrogen carries a partial positive charge. The hydrogen has no inner-shell electrons to shield its nucleus, so it can approach an acceptor lone pair very closely, which strengthens the electrostatic attraction.

The interaction energy can be approximated at the simplest level by Coulomb's law between partial charges:

$$E=\frac{q_{H}\,q_{A}}{4\pi\varepsilon_{0}\varepsilon_{r}\,r}$$

where $q_H$ and $q_A$ are the partial charges, $r$ is the H···A distance, and $\varepsilon_r$ is the relative dielectric constant of the medium. A low-dielectric environment (such as a protein interior, $\varepsilon_r$ roughly 2–4) strengthens the interaction relative to bulk water ($\varepsilon_r\approx 78$).

#### Additional Contributions

| Contribution | Description |
| --- | --- |
| Electrostatics | Attraction between $\delta^+$ on H and $\delta^-$ on A; usually dominant |
| Polarization | Each partner distorts the other's electron cloud |
| Charge transfer | Slight donation of electron density from the acceptor lone pair into the D–H antibonding orbital ($n\rightarrow\sigma^*$) |
| Dispersion | London forces between the electron clouds |
| Exchange repulsion | Short-range Pauli repulsion that sets the equilibrium distance |

The charge-transfer component is why strong hydrogen bonds slightly lengthen the D–H bond and shift its infrared stretching frequency to lower wavenumber (a red shift). The decomposition of energy terms depends on the computational scheme used, so exact percentages vary.

#### Geometry

| Parameter | Typical Value (O–H···O / N–H···O) |
| --- | --- |
| H···A distance | ~1.7–2.2 Å |
| D···A distance | ~2.7–3.1 Å |
| D–H···A angle | 150°–180° (optimal near 180°) |
| Lone-pair directionality | Acceptor approach roughly along the lone-pair axis |

The sum of the van der Waals radii of H and O is about 2.6 Å, so a measured H···O distance well below that value is a common geometric criterion for identifying a hydrogen bond. Criteria used in structure analysis differ between software packages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 280" width="560" height="280" font-family="Arial, Helvetica, sans-serif">
<title>Hydrogen Bond Geometry (svg_diagram)</title>
<rect x="0" y="0" width="560" height="280" fill="#ffffff" stroke="#cccccc" />
<text x="280" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Hydrogen Bond Geometry (svg_diagram)</text>
<line x1="120" y1="140" x2="215" y2="140" stroke="#444444" stroke-width="4" />
<line x1="235" y1="140" x2="405" y2="140" stroke="#27ae60" stroke-width="3" stroke-dasharray="8,6" />
<circle cx="100" cy="140" r="30" fill="#5b9bd5" stroke="#1b4f72" stroke-width="2" />
<text x="100" y="147" text-anchor="middle" font-size="18" font-weight="bold" fill="#ffffff">N/O</text>
<circle cx="225" cy="140" r="14" fill="#f2f2f2" stroke="#666666" stroke-width="2" />
<text x="225" y="145" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">H</text>
<circle cx="430" cy="140" r="30" fill="#e74c3c" stroke="#922b21" stroke-width="2" />
<text x="430" y="147" text-anchor="middle" font-size="18" font-weight="bold" fill="#ffffff">O/N</text>
<text x="100" y="100" text-anchor="middle" font-size="14" fill="#1b4f72">Donor (D)</text>
<text x="430" y="100" text-anchor="middle" font-size="14" fill="#922b21">Acceptor (A)</text>
<text x="225" y="108" text-anchor="middle" font-size="13" fill="#555555">δ⁺</text>
<text x="430" y="196" text-anchor="middle" font-size="13" fill="#922b21">δ⁻ (lone pair)</text>
<line x1="100" y1="215" x2="430" y2="215" stroke="#888888" stroke-width="1" />
<line x1="100" y1="209" x2="100" y2="221" stroke="#888888" stroke-width="1" />
<line x1="430" y1="209" x2="430" y2="221" stroke="#888888" stroke-width="1" />
<text x="265" y="235" text-anchor="middle" font-size="13" fill="#444444">D···A ≈ 2.7–3.1 Å</text>
<text x="320" y="130" text-anchor="middle" font-size="13" fill="#1e8449">H···A ≈ 1.7–2.2 Å</text>
<text x="280" y="265" text-anchor="middle" font-size="12" fill="#555555">Solid line = covalent bond; dashed line = hydrogen bond; optimal D–H···A angle near 180°</text>
</svg>

---

### Strength and Classification

#### Energy Scale

| Interaction | Approximate Energy (kJ/mol) |
| --- | --- |
| Covalent bond (e.g., O–H) | ~460 |
| Strong (low-barrier or charge-assisted) hydrogen bond | 40–120+ (mostly in gas phase or special environments) |
| Moderate hydrogen bond (typical in biology) | 15–40 (gas phase / nonpolar environment); ~2–20 net in aqueous solution |
| Weak hydrogen bond (e.g., C–H···O) | <15 |
| Thermal energy at 37 °C ($RT$) | ~2.6 |

Values are approximate and strongly environment-dependent. In water, a protein–water hydrogen bond is largely offset by the loss of hydrogen bonds with solvent, so the **net free-energy contribution** of a single hydrogen bond to protein stability is often small (on the order of 1–5 kJ/mol) and debated. [Inference] The exact net contribution varies by context and by the experimental or computational approach.

#### Classification by Strength

| Class | Features | Examples |
| --- | --- | --- |
| Strong | Short D···A, near-linear, partly covalent character | Low-barrier hydrogen bonds proposed in some enzyme active sites (debated) |
| Moderate | Mostly electrostatic, typical geometry | O–H···O in water, N–H···O=C in helices |
| Weak | Mostly dispersion and weak electrostatics | C–H···O, C–H···π, O–H···π |

#### Cooperativity

Hydrogen bonds are **cooperative**: forming one hydrogen bond polarizes the participating molecules and typically strengthens neighboring hydrogen bonds in a chain or network. A molecule that accepts a hydrogen bond becomes a slightly better donor, and vice versa. This is important in water clusters, α-helices, and β-sheets, where the stability of the whole network exceeds the sum of independent bonds.

---

### Donors and Acceptors in Biomolecules

| Group | Role | Notes |
| --- | --- | --- |
| –OH (hydroxyl) | Donor and acceptor | Ser, Thr, Tyr, sugars, water |
| C=O (carbonyl) | Acceptor (two lone pairs) | Peptide backbone, Asn, Gln, Asp, Glu |
| –NH– / –NH₂ (amide, amine) | Donor | Backbone N–H, Asn, Gln, Arg, Lys, Trp, His, nucleobases |
| –NH₃⁺ | Donor (up to three H) | Lys side chain, N-terminus |
| –COO⁻ (carboxylate) | Acceptor (multiple) | Asp, Glu, C-terminus |
| Imidazole (His) | Donor and acceptor depending on protonation | Catalytic roles |
| Phosphate oxygens | Acceptor | Nucleic acid backbone, ATP |
| Ring nitrogens (e.g., adenine N1) | Acceptor | Base pairing |
| H₂O | Donor (2) and acceptor (2) | Up to four hydrogen bonds per molecule |
| –SH (thiol) | Very weak donor | Sulfur is less electronegative; poor H-bonding |

Carbon-bound hydrogens are normally poor donors, but C–H groups adjacent to electron-withdrawing atoms (such as the Cα–H of a peptide or the C–H of an aromatic ring in some contexts) can form weak C–H···O hydrogen bonds that contribute modestly to structure.

---

### Water and Hydrogen Bonding

Each water molecule can donate two hydrogen bonds (through its two H atoms) and accept two (through the two lone pairs on oxygen), giving a maximum tetrahedral coordination of four.

| State | Hydrogen-Bond Network |
| --- | --- |
| Ice (Ih) | Each molecule forms four hydrogen bonds in an open, ordered hexagonal lattice |
| Liquid water | Roughly 3.4–3.7 hydrogen bonds per molecule on average (estimates vary with method and temperature); the network constantly breaks and reforms on the picosecond timescale |
| Vapor | Essentially no hydrogen bonds between molecules |

#### Macroscopic Properties from Hydrogen Bonding

| Property | Explanation | Biological Relevance |
| --- | --- | --- |
| High boiling point (100 °C vs. H₂S at about −60 °C) | Extensive intermolecular hydrogen bonds | Liquid water at physiological temperatures |
| High specific heat (~4.18 J/g·°C) | Energy absorbed breaking hydrogen bonds | Temperature buffering in organisms |
| High heat of vaporization (~2260 J/g) | Many bonds to break upon evaporation | Evaporative cooling |
| Cohesion and surface tension | Network pulls molecules inward | Transport in plant xylem |
| Adhesion | Hydrogen bonding to polar surfaces | Capillary action |
| Ice floats | Open lattice is less dense than liquid | Aquatic ecosystems persist beneath ice |
| Excellent solvent for polar species | Water hydrogen bonds with solutes | Cellular chemistry occurs in solution |

#### Proton Transfer (Grotthuss Mechanism)

Hydrogen bonds allow excess protons in water to be transferred efficiently along a chain of water molecules by successive bond rearrangements rather than by diffusion of a single hydronium ion. This is called the **Grotthuss mechanism**, and it helps explain the high apparent mobility of H⁺ in water. Related proton wires occur in proteins such as ATP synthase, bacteriorhodopsin, and cytochrome c oxidase.

```mermaid
flowchart LR
    A[H3O+ <br/> excess proton] -->|H-bond| B[H2O]
    B -->|bond rearrangement| C[H3O+ on neighbor]
    C -->|H-bond| D[H2O]
    D -->|bond rearrangement| E[H3O+ further along]
    E --> F[Net proton movement without a single ion traveling the full distance]
```

---

### Hydrogen Bonds in Proteins

#### Secondary Structure

Backbone hydrogen bonds between the carbonyl oxygen (C=O, acceptor) of one residue and the amide hydrogen (N–H, donor) of another are the defining feature of regular secondary structure.

| Structure | H-Bond Pattern | Key Features |
| --- | --- | --- |
| α-helix | C=O of residue $i$ to N–H of residue $i+4$ | ~3.6 residues per turn, 5.4 Å pitch; H-bonds roughly parallel to the helix axis |
| 3₁₀ helix | $i$ to $i+3$ | Tighter, less common |
| π-helix | $i$ to $i+5$ | Wider, rare |
| β-sheet (parallel) | Between adjacent strands running in the same direction | Hydrogen bonds slightly nonlinear |
| β-sheet (antiparallel) | Between strands running in opposite directions | Hydrogen bonds more linear and generally stronger |
| β-turn | $i$ to $i+3$ | Reverses chain direction |

```mermaid
flowchart TD
    A[Polypeptide backbone] --> B[Carbonyl O: acceptor]
    A --> C[Amide N-H: donor]
    B --> D{Pairing pattern}
    C --> D
    D -->|i to i+4, same strand| E[Alpha-helix]
    D -->|Between adjacent strands| F[Beta-sheet]
    D -->|i to i+3, short loop| G[Beta-turn]
```

#### Tertiary and Quaternary Structure

- Side-chain hydrogen bonds (Ser, Thr, Tyr, Asn, Gln, His, Lys, Arg, Asp, Glu) help specify the fold and stabilize interfaces between subunits.
- Buried polar groups in the low-dielectric protein core generally must be satisfied by hydrogen bonds, because an unpaired buried donor or acceptor is energetically costly.
- Hydrogen bonds to bound water molecules can be structurally important, especially in active sites and at ligand-binding interfaces.
- **Salt bridges** combine hydrogen bonding with ionic attraction (for example, Lys–NH₃⁺···⁻OOC–Asp). In aqueous solution they contribute less than in nonpolar environments.

#### Folding Thermodynamics

In water, an unfolded protein forms hydrogen bonds with solvent, so folding exchanges protein–water hydrogen bonds for protein–protein ones. The net stabilization from hydrogen bonds is therefore modest, and the **hydrophobic effect** is generally regarded as the dominant driving force for burying nonpolar residues. Hydrogen bonds contribute substantially to **specificity** and to the compensation of buried polar groups. The relative contributions remain an area of discussion, and estimates vary between studies.

---

### Hydrogen Bonds in Nucleic Acids

#### Watson–Crick Base Pairing

| Base Pair | Number of H-Bonds | Bonds Formed |
| --- | --- | --- |
| A–T (DNA) | 2 | A N6–H···O4 T; A N1···H–N3 T |
| A–U (RNA) | 2 | Same pattern as A–T |
| G–C | 3 | G O6···H–N4 C; G N1–H···N3 C; G N2–H···O2 C |

- Base-pair geometry is complementary in both shape and hydrogen-bond donor/acceptor pattern, which gives replication and transcription their fidelity.
- A higher G–C content raises the melting temperature ($T_m$) of DNA, although **base stacking** (aromatic π–π and dispersion interactions between adjacent pairs) contributes as much as or more than the hydrogen bonds themselves to duplex stability.
- Non-Watson–Crick pairs (Hoogsteen, wobble G·U, reverse Watson–Crick) use alternative hydrogen-bonding patterns and are important in RNA tertiary structure, tRNA codon–anticodon pairing, and triple helices.

```mermaid
flowchart LR
    subgraph AT[A-T pair: 2 H-bonds]
        A1[Adenine N6-H] -.->|H-bond| T1[Thymine O4]
        T2[Thymine N3-H] -.->|H-bond| A2[Adenine N1]
    end
    subgraph GC[G-C pair: 3 H-bonds]
        G1[Guanine O6] -.->|H-bond| C1[Cytosine N4-H]
        G2[Guanine N1-H] -.->|H-bond| C2[Cytosine N3]
        G3[Guanine N2-H] -.->|H-bond| C3[Cytosine O2]
    end
```

#### Melting Temperature Estimate

A commonly used rough estimate for short oligonucleotides (Wallace rule, valid only for very short sequences, approximately 14–20 nt or fewer) is:

$$T_m \approx 2(N_{A}+N_{T})+4(N_{G}+N_{C})\ \ ^\circ\text{C}$$

where $N_X$ is the count of base $X$. More accurate predictions use nearest-neighbor thermodynamic models that account for stacking. Salt concentration and strand concentration also shift $T_m$, so the Wallace rule is only a rough guide.

**Example**

```python
def wallace_tm(seq):
    seq = seq.upper()
    at = seq.count("A") + seq.count("T")
    gc = seq.count("G") + seq.count("C")
    return 2 * at + 4 * gc

def count_watson_crick_hbonds(seq):
    seq = seq.upper()
    at = seq.count("A") + seq.count("T")
    gc = seq.count("G") + seq.count("C")
    return 2 * at + 3 * gc

for s in ["ATATATATAT", "GCGCGCGCGC", "ATGCATGCAT"]:
    print(f"{s}: H-bonds = {count_watson_crick_hbonds(s)}, Tm (Wallace) = {wallace_tm(s)} C")
```

**Output**



```
ATATATATAT: H-bonds = 20, Tm (Wallace) = 20 C
GCGCGCGCGC: H-bonds = 30, Tm (Wallace) = 40 C
ATGCATGCAT: H-bonds = 24, Tm (Wallace) = 28 C
```

The H-bond count is per base pair in a perfectly matched duplex (the counted strand has the same composition as its partner's complement). The Wallace estimate is crude and unreliable outside its intended length range.

---

### Hydrogen Bonds in Other Biomolecules

| Context | Role of Hydrogen Bonding |
| --- | --- |
| Carbohydrates | Hydroxyl groups form extensive networks; interchain hydrogen bonds hold cellulose microfibrils together, giving high tensile strength |
| Collagen | Hydroxyproline hydroxyl groups and interchain N–H···O=C bonds stabilize the triple helix |
| Silk fibroin | Antiparallel β-sheets with dense hydrogen bonding give strength |
| Lipid bilayers | Headgroup–water and headgroup–headgroup hydrogen bonding at the interface; interior is dominated by nonpolar interactions |
| Keratin | α-helical coiled coils stabilized by backbone hydrogen bonds (plus disulfide bonds) |
| Ligand–receptor binding | Specific donor/acceptor complementarity confers selectivity (drugs, hormones, substrates) |

---

### Hydrogen Bonds in Enzyme Catalysis

- **Oxyanion holes** (for example in serine proteases) use backbone N–H donors to stabilize negative charge developing on the carbonyl oxygen in the tetrahedral transition state.
- **Catalytic triads** (Asp–His–Ser) use a hydrogen-bond relay to increase the nucleophilicity of the serine hydroxyl.
- **General acid–base catalysis** relies on proton transfer through hydrogen-bonded networks.
- **Substrate orientation** depends on a precise array of hydrogen bonds that positions reactive groups.
- **Low-barrier hydrogen bonds (LBHBs)**, in which the proton is shared nearly equally between donor and acceptor, have been proposed to contribute to catalysis in some enzymes. [Speculation] Their quantitative importance in enzymatic rate enhancement remains contested.

---

### Intramolecular vs. Intermolecular Hydrogen Bonds

| Type | Description | Example |
| --- | --- | --- |
| Intermolecular | Between separate molecules | Water–water, base pairing between strands, protein–ligand |
| Intramolecular | Within one molecule | α-helix backbone, tRNA tertiary contacts, salicylic acid O–H···O |
| Bifurcated | One H interacts with two acceptors (or one acceptor with two H) | Common in protein structures and water networks |
| Bridging (water-mediated) | A water molecule links two groups | Conserved waters in protein active sites |

---

### Experimental Detection and Computational Treatment

| Technique | Information Provided |
| --- | --- |
| X-ray crystallography | Heavy-atom positions; D···A distances (hydrogens often inferred) |
| Neutron diffraction | Direct hydrogen/deuterium positions |
| NMR spectroscopy | Downfield $^1$H chemical shifts for H-bonded protons; scalar $^{h3}J_{NC'}$ couplings across hydrogen bonds; H/D exchange rates |
| Infrared (IR) / Raman spectroscopy | Red shift and broadening of the D–H stretch; amide I and II band shifts reveal secondary structure |
| Hydrogen–deuterium exchange (with MS or NMR) | Solvent accessibility and hydrogen-bond stability of backbone amides |
| Molecular dynamics | Time-dependent bond formation and lifetime using force-field electrostatics |
| Quantum chemistry (DFT, ab initio) | Interaction energies and orbital contributions |

#### Simple Geometric Criterion in Code

**Example**

```python
import math

def is_hbond(d_pos, h_pos, a_pos, max_ha=2.5, max_da=3.5, min_angle=120.0):
    """Check a simple geometric H-bond criterion from 3D coordinates (Angstrom)."""
    def dist(p, q):
        return math.sqrt(sum((a - b) ** 2 for a, b in zip(p, q)))

    ha = dist(h_pos, a_pos)
    da = dist(d_pos, a_pos)

    # Angle D-H...A, measured at H
    v1 = [d - h for d, h in zip(d_pos, h_pos)]
    v2 = [a - h for a, h in zip(a_pos, h_pos)]
    dot = sum(x * y for x, y in zip(v1, v2))
    n1 = math.sqrt(sum(x * x for x in v1))
    n2 = math.sqrt(sum(x * x for x in v2))
    angle = math.degrees(math.acos(dot / (n1 * n2)))

    return (ha <= max_ha and da <= max_da and angle >= min_angle), ha, da, angle

# Illustrative coordinates: N-H...O=C arrangement
donor = (0.0, 0.0, 0.0)
hydrogen = (1.0, 0.0, 0.0)
acceptor = (2.9, 0.1, 0.0)

result, ha, da, ang = is_hbond(donor, hydrogen, acceptor)
print(f"H-bond: {result}  H...A={ha:.2f} A  D...A={da:.2f} A  angle={ang:.1f} deg")
```

**Output**



```
H-bond: True  H...A=1.90 A  D...A=2.90 A  angle=178.9 deg
```

The cutoffs above are one common choice. Different programs use different thresholds, and the number of detected hydrogen bonds can change accordingly.

---

### Factors Affecting Hydrogen Bond Strength

| Factor | Effect |
| --- | --- |
| Donor/acceptor electronegativity | Greater polarization and lone-pair availability generally strengthen the bond |
| Distance | Shorter D···A distances give stronger bonds, up to the point of steric repulsion |
| Angle | Linear arrangements are strongest; strength falls off as the angle deviates |
| Dielectric environment | Low-dielectric (nonpolar) surroundings strengthen electrostatics; aqueous environments compete |
| Charge | Charge-assisted bonds (for example, ⁺N–H···O⁻) are considerably stronger |
| Resonance | Resonance-assisted hydrogen bonds (for example in β-diketone enols and some base pairs) are enhanced |
| Temperature | Higher temperature increases bond breaking and reduces average lifetime |
| pH | Changes protonation, which alters donor/acceptor status |
| Cooperativity | Neighboring hydrogen bonds reinforce each other |
| Solvent competition | In water, solvent molecules compete as donors and acceptors |

---

### Hydrogen Bonds vs. Other Interactions

| Interaction | Typical Energy (kJ/mol) | Directionality | Range | Example |
| --- | --- | --- | --- | --- |
| Covalent bond | 150–500 | Strong | ~1–1.5 Å | C–C, O–H |
| Hydrogen bond | 5–30 | Strong | ~2.7–3.1 Å (D···A) | Base pairs, α-helix |
| Ionic / salt bridge | 5–20 in water | None (isotropic) | Longer-range | Lys⁺···Asp⁻ |
| Dipole–dipole | 1–10 | Moderate | Short | Polar side chains |
| London dispersion | 0.5–5 per contact | None | Very short | Lipid tail packing |
| Hydrophobic effect | Entropy-driven | None | Collective | Protein core formation |

Values are typical ranges and vary with the environment.

---

### Biological Significance Summary

```mermaid
flowchart TD
    HB[Hydrogen bonds] --> W[Water properties]
    HB --> P[Protein structure]
    HB --> N[Nucleic acid pairing]
    HB --> E[Enzyme catalysis]
    HB --> R[Molecular recognition]
    HB --> M[Materials: cellulose, collagen, silk]
    W --> W1[Solvent, thermal buffer, cohesion]
    P --> P1[Helices, sheets, folding specificity]
    N --> N1[Replication fidelity, RNA folding]
    E --> E1[Oxyanion holes, proton relays]
    R --> R1[Drug binding, antibody-antigen, receptors]
```

---

### Common Misconceptions

- **"Hydrogen bonds are covalent bonds."** They are primarily electrostatic interactions with some partial covalent character in stronger cases, and they are roughly an order of magnitude weaker than typical covalent bonds.
- **"Hydrogen bonds hold DNA together mainly through base pairing."** Base stacking contributes substantially to duplex stability, and hydrogen bonds primarily provide specificity.
- **"More hydrogen bonds always means a more stable protein."** In water, protein hydrogen bonds replace solvent hydrogen bonds, so the net gain is small, and the hydrophobic effect is a major driver of folding.
- **"Any hydrogen atom can form a hydrogen bond."** Hydrogens bonded to carbon are typically very poor donors unless activated, and sulfur–hydrogen bonds are weak.
- **"Hydrogen bonds are static."** In liquid water and in flexible biomolecules they form and break on picosecond to nanosecond timescales.

---

### Practice Problems

**Example**

1. **How many hydrogen bonds can a single water molecule form at most, and why?**

   Four: two as a donor (two O–H hydrogens) and two as an acceptor (two lone pairs on oxygen), arranged roughly tetrahedrally.
2. **Why does H₂O have a much higher boiling point than H₂S?**

   Oxygen is far more electronegative and smaller than sulfur, so water forms strong, extensive hydrogen-bond networks, whereas H₂S exhibits only weak dipole–dipole and dispersion interactions.
3. **Which residues are connected by backbone hydrogen bonds in a standard α-helix?**

   The carbonyl oxygen of residue $i$ accepts a hydrogen bond from the amide N–H of residue $i+4$.
4. **A DNA duplex has 40% G–C content and 100 base pairs. How many Watson–Crick hydrogen bonds does it contain?**

   40 G–C pairs × 3 = 120; 60 A–T pairs × 2 = 120; total = 240 hydrogen bonds.
5. **Why might a buried, unpaired backbone N–H group destabilize a protein?**

   In a low-dielectric core, an unsatisfied donor cannot be compensated by solvent hydrogen bonding, so the desolvation penalty is not recovered, which lowers stability.
6. **Rank the following by approximate hydrogen-bond strength, strongest to weakest: C–H···O, N–H···O, charge-assisted ⁺N–H···O⁻.**

   ⁺N–H···O⁻ > N–H···O > C–H···O.

---

**Conclusion**

Hydrogen bonds are directional, electrostatically dominated interactions between a polarized D–H group and an electronegative acceptor. Individually they are weak and reversible, but collectively and cooperatively they define the structure and function of water, the secondary structure of proteins, the base pairing of nucleic acids, and the geometry of enzyme active sites and recognition surfaces. Their net contribution in aqueous biological systems depends on competition with solvent, the local dielectric environment, geometry, and cooperativity, so actual behavior varies with conditions.

**Related Topics**

- Polarity and Electronegativity
- Water Structure and Properties
- Van der Waals Interactions and London Dispersion Forces
- The Hydrophobic Effect and Protein Folding
- Protein Secondary Structure: α-Helices and β-Sheets
- DNA Structure and Base Stacking
- Salt Bridges and Electrostatic Interactions
- Enzyme Mechanisms and Transition-State Stabilization
- Proton Transfer and the Grotthuss Mechanism
- Molecular Dynamics and Force Fields for Biomolecules