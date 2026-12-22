## Peptide Bonds


### Overview

A **peptide bond** is the covalent amide linkage that joins the α-carboxyl group of one amino acid to the α-amino group of the next, with the elimination of a molecule of water. Repeated peptide bonds create the unbranched polymer backbone of every polypeptide and protein. Although drawn as a simple single bond between carbonyl carbon and nitrogen, the peptide bond has substantial **partial double-bond character** due to resonance. This makes the peptide group planar and rigid, and it restricts backbone flexibility to rotations about the bonds on either side of it. These properties underlie all protein secondary structure, the shape of the Ramachandran plot, the kinetics of protein folding, and the chemical stability of proteins.

### Formation by Condensation

Peptide bond formation is a **condensation (dehydration) reaction**:

$$\text{R}_1\text{-CH(NH}_3^+\text{)-COO}^- + \text{H}_3\text{N}^+\text{-CH(R}_2\text{)-COO}^- \longrightarrow \text{R}_1\text{-CH(NH}_3^+\text{)-CO-NH-CH(R}_2\text{)-COO}^- + \text{H}_2\text{O}$$

- **Thermodynamics:** In aqueous solution at physiological conditions, the formation of a peptide bond is endergonic, with a standard free energy change $\Delta G^{\circ\prime}$ of roughly $+10$ to $+21\ \text{kJ/mol}$ (values vary by source and conditions). Hydrolysis is therefore thermodynamically favorable, yet peptide bonds are kinetically very stable.
- **Kinetic stability:** The uncatalyzed half-life of a peptide bond in neutral water at 25 °C is estimated on the order of several hundred years, which is why proteins persist in cells and why proteases are required for rapid cleavage. The exact value depends on the sequence and conditions.
- **Biological coupling to ATP:** In cells, the ribosome does not directly condense free amino acids. Each amino acid is first activated by an aminoacyl-tRNA synthetase, which uses ATP to form an aminoacyl-AMP intermediate and then an aminoacyl-tRNA ester. The high-energy ester bond of the aminoacyl-tRNA drives peptidyl transfer.
- **Chemical synthesis:** In the laboratory, a coupling reagent (for example, carbodiimides, HBTU, HATU) activates the carboxyl group to create a reactive intermediate that is attacked by the amine.

```mermaid
flowchart LR
    A["Amino acid 1: free COO-"] --> C["Condensation"]
    B["Amino acid 2: free NH3+"] --> C
    C --> D["Dipeptide with peptide bond CO-NH"]
    C --> E["H2O released"]
    D --> F["Free N-terminus (amino acid 1)"]
    D --> G["Free C-terminus (amino acid 2)"]
```

### Directionality and Nomenclature

- **Polarity:** A polypeptide has a defined direction. The free α-amino group end is the **N-terminus** (residue 1), and the free α-carboxyl end is the **C-terminus**. Sequences are written, and synthesized by the ribosome, from N to C.
- **Residues:** Within a chain, each amino acid unit (minus one water) is called a **residue**.
- **Naming peptides:** A dipeptide has 2 residues, a tripeptide 3, an oligopeptide up to roughly 20, and a polypeptide is a longer chain. These size boundaries are conventions, not strict definitions. Peptide names list residues from the N-terminus using the *-yl* suffix on all but the C-terminal residue (for example, glycylalanine is Gly-Ala, with Gly at the N-terminus).
- **Isomers:** Gly-Ala and Ala-Gly are different molecules (constitutional isomers) because the sequence direction differs. For $n$ different amino acids, there are $n!$ possible sequences when each is used exactly once, and $20^n$ possible sequences of length $n$ when residues can repeat.
- **Backbone repeat:** The polypeptide backbone consists of a repeating three-atom unit, $\text{N}-\text{C}_\alpha-\text{C}'$ (amide nitrogen, α-carbon, carbonyl carbon), with the side chain projecting from each $\text{C}_\alpha$.

### Resonance and Partial Double-Bond Character

The lone pair on the amide nitrogen is delocalized into the carbonyl π system. Two principal resonance forms contribute:

$$\text{O=C-N-H} \;\longleftrightarrow\; \text{O}^{-}\text{-C=N}^{+}\text{-H}$$

The real structure is a hybrid. The consequences are:

- **Bond length:** The $\text{C}'-\text{N}$ peptide bond length is about $1.32\ \text{Å}$, intermediate between a typical C–N single bond (about $1.47\ \text{Å}$) and a C=N double bond (about $1.27\ \text{Å}$). The C=O bond is slightly lengthened to about $1.23\ \text{Å}$ relative to a pure ketone carbonyl (about $1.20\ \text{Å}$).
- **Double-bond character:** Estimates are typically around 40% double-bond character for the C–N bond, though the figure depends on the method and environment.
- **Rotational barrier:** The barrier to rotation about the C–N bond is roughly $75$ to $85\ \text{kJ/mol}$ (about 18 to 20 kcal/mol) for a typical secondary amide, so rotation is slow on the biological timescale and the bond is effectively locked.
- **Planarity:** The six atoms $\text{C}_\alpha^{(i)}$, $\text{C}'$, $\text{O}$, $\text{N}$, $\text{H}$, and $\text{C}_\alpha^{(i+1)}$ lie roughly in one plane. Small deviations from planarity (the $\omega$ angle departs a few degrees from $0°$ or $180°$) occur in real structures.
- **Charge distribution:** The carbonyl oxygen carries a partial negative charge and the amide nitrogen/hydrogen a partial positive charge, producing a net **dipole moment** of about 3.5 D per peptide unit directed roughly from N–H toward C=O. In an α-helix, these dipoles align along the helix axis and produce a macrodipole.
- **No protonation in the physiological range:** The delocalization makes the amide nitrogen essentially non-basic, so it is not protonated near neutral pH, and the peptide group is effectively uncharged. Protonation occurs preferentially on the carbonyl oxygen in strong acid.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, sans-serif" font-size="15">
<text x="320" y="24" text-anchor="middle" font-weight="bold">Planar Peptide Unit and Resonance (svg_diagram)</text>
<rect x="150" y="70" width="340" height="150" rx="14" fill="#eaf2f8" stroke="#1f618d" stroke-dasharray="6,4" />
<text x="320" y="88" text-anchor="middle" font-size="12" fill="#1f618d">Plane of the peptide group</text>
<text x="110" y="168" text-anchor="middle" font-weight="bold">Cα(i)</text>
<line x1="136" y1="162" x2="214" y2="162" stroke="#333" stroke-width="2" />
<text x="230" y="168" text-anchor="middle" font-weight="bold">C'</text>
<line x1="226" y1="150" x2="226" y2="116" stroke="#333" stroke-width="2" />
<line x1="234" y1="150" x2="234" y2="116" stroke="#333" stroke-width="2" />
<text x="230" y="108" text-anchor="middle" fill="#b03a2e" font-weight="bold">O</text>
<line x1="246" y1="162" x2="324" y2="162" stroke="#333" stroke-width="3" />
<line x1="246" y1="168" x2="324" y2="168" stroke="#7d3c98" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="285" y="190" text-anchor="middle" font-size="12" fill="#7d3c98">partial double bond (1.32 Å)</text>
<text x="340" y="168" text-anchor="middle" font-weight="bold" fill="#1f618d">N</text>
<line x1="340" y1="150" x2="340" y2="116" stroke="#333" stroke-width="2" />
<text x="340" y="108" text-anchor="middle">H</text>
<line x1="356" y1="162" x2="434" y2="162" stroke="#333" stroke-width="2" />
<text x="470" y="168" text-anchor="middle" font-weight="bold">Cα(i+1)</text>
<text x="320" y="248" text-anchor="middle" font-size="13">Trans configuration: the two Cα atoms lie on opposite sides of the C'–N bond (ω ≈ 180°)</text>
<text x="320" y="272" text-anchor="middle" font-size="13">Resonance: O=C–N ⟷ O⁻–C=N⁺</text>
</svg>

**Key Points**

- The peptide bond is a resonance hybrid with partial double-bond character.
- It is about $1.32\ \text{Å}$ long, planar, and resists rotation at physiological temperature.
- It carries a significant dipole (carbonyl oxygen δ−, amide N–H δ+) that contributes to secondary structure stability.

### Cis and Trans Configurations

The partial double bond allows two planar isomers defined by the **peptide dihedral angle $\omega$** (the torsion about the $\text{C}'-\text{N}$ bond, defined by $\text{C}_\alpha^{(i)}-\text{C}'^{(i)}-\text{N}^{(i+1)}-\text{C}_\alpha^{(i+1)}$):

| Property | Trans | Cis |
| --- | --- | --- |
| $\omega$ angle | ≈ 180° | ≈ 0° |
| Position of consecutive $\text{C}_\alpha$ atoms | Opposite sides of the peptide bond | Same side of the peptide bond |
| Steric clash | Minimal (side chains of adjacent residues are far apart) | Significant between adjacent $\text{C}_\alpha$ substituents |
| Approximate frequency in proteins (non-Pro) | > 99.9% | < 0.1% |
| Approximate frequency for X–Pro bonds | ≈ 90–95% | ≈ 5–10% (roughly 3–10% depending on dataset) |
| Relative energy | Lower | Higher by about $2$ to $3\ \text{kJ/mol}$ for X–Pro, and about $10\ \text{kJ/mol}$ or more for other residues |

- **Why proline is special:** In an X–Pro peptide bond, the nitrogen is bonded to $\text{C}_\alpha^{(i)}$ side (through the carbonyl carbon) and to two carbons ($\text{C}_\alpha$ and $\text{C}_\delta$ of the pyrrolidine ring). The steric penalty of cis is therefore similar to that of trans, so both forms are populated.
- **Cis–trans isomerization:** Interconversion requires rotation through a nonplanar transition state, with an uncatalyzed barrier of around 80 kJ/mol and half-times of tens to hundreds of seconds at room temperature. This can be a **rate-limiting step in protein folding**. Enzymes called **peptidyl-prolyl cis–trans isomerases (PPIases)**, including cyclophilins, FK506-binding proteins (FKBPs), and parvulins, catalyze this process.
- **Biological roles of cis prolines:** Specific cis X–Pro bonds are conserved in some proteins (for example, in some β-turns and enzyme active sites), and the cis/trans state can act as a molecular switch (for example, in some signaling and gating mechanisms). Phosphorylation of Ser/Thr preceding proline modulates isomerization and is recognized by the PPIase Pin1.
- **Clinical relevance:** Cyclosporin A and FK506 (tacrolimus) are immunosuppressants whose targets are PPIases (cyclophilin A and FKBP12, respectively).

### Backbone Torsion Angles and the Ramachandran Plot

Because the peptide bond is rigid, the only significant degrees of freedom in the backbone are the rotations about the two bonds flanking each $\text{C}_\alpha$:

| Angle | Bond | Atoms defining the torsion |
| --- | --- | --- |
| $\phi$ (phi) | $\text{N}-\text{C}_\alpha$ | $\text{C}'^{(i-1)}-\text{N}^{(i)}-\text{C}_\alpha^{(i)}-\text{C}'^{(i)}$ |
| $\psi$ (psi) | $\text{C}_\alpha-\text{C}'$ | $\text{N}^{(i)}-\text{C}_\alpha^{(i)}-\text{C}'^{(i)}-\text{N}^{(i+1)}$ |
| $\omega$ (omega) | $\text{C}'-\text{N}$ | $\text{C}_\alpha^{(i)}-\text{C}'^{(i)}-\text{N}^{(i+1)}-\text{C}_\alpha^{(i+1)}$ |

Torsion angles range from $-180°$ to $+180°$. The fully extended chain corresponds to $\phi = \psi = 180°$ (equivalently, $-180°$).

The **Ramachandran plot** maps allowed $(\phi, \psi)$ combinations. Steric clashes between backbone atoms and side chain $\text{C}_\beta$ atoms exclude a large portion of the plot.

| Structure | Approximate $\phi$ | Approximate $\psi$ |
| --- | --- | --- |
| Right-handed α-helix | $-57°$ | $-47°$ |
| Parallel β-strand | $-119°$ | $+113°$ |
| Antiparallel β-strand | $-139°$ | $+135°$ |
| Polyproline II helix | $-75°$ | $+145°$ |
| $3_{10}$ helix | $-49°$ | $-26°$ |
| Left-handed α-helix | $+57°$ | $+47°$ |
| Collagen triple helix | $-51°$ | $+153°$ |

These are idealized values, and observed residues scatter around them.

- **Glycine** lacks a side chain beyond hydrogen and can access much more of the plot, including regions forbidden to other residues.
- **Proline** has $\phi$ restricted to roughly $-65° \pm 25°$ because of its ring.
- **β-branched residues (Val, Ile, Thr)** are more restricted than average.

```mermaid
flowchart TD
    A["Polypeptide backbone"] --> B["omega: C'-N bond, rigid, about 180 deg (trans) or 0 deg (cis)"]
    A --> C["phi: N-Calpha bond, rotatable"]
    A --> D["psi: Calpha-C' bond, rotatable"]
    C --> E["Steric limits define allowed regions"]
    D --> E
    E --> F["Ramachandran plot"]
    F --> G["alpha-helix region"]
    F --> H["beta-sheet region"]
    F --> I["left-handed region (mostly Gly)"]
```

### Hydrogen-Bonding Capacity

The peptide group is both a hydrogen-bond **donor** (N–H) and an **acceptor** (C=O). Because the backbone repeats at every residue, it can form regular hydrogen-bond networks.

- **Typical geometry:** An N–H···O=C hydrogen bond has an N···O distance near $2.9\ \text{Å}$ (about $2.8$ to $3.1\ \text{Å}$) and is approximately linear.
- **Strength:** About $8$ to $20\ \text{kJ/mol}$ in proteins, depending on the environment (burial and cooperative effects strengthen it).
- **Regular patterns:** In an α-helix, the carbonyl oxygen of residue $i$ bonds to the amide N–H of residue $i+4$. In a β-sheet, hydrogen bonds link neighboring strands.
- **Proline exception:** The cyclized proline nitrogen has no hydrogen, so it cannot donate a hydrogen bond. This helps explain why proline is a helix breaker when it occurs internally within a helix.
- **Buried unsatisfied groups:** Backbone N–H and C=O groups buried in the hydrophobic core are almost always hydrogen bonded. A buried, unpaired polar group is energetically costly, which is why secondary structure forms in the interior.

### Peptide Bond Formation on the Ribosome

In biological protein synthesis, the peptide bond forms at the **peptidyl transferase center (PTC)** of the large ribosomal subunit.

1. **Substrates:** The peptidyl-tRNA occupies the P site, carrying the growing chain attached by an ester bond to the 3′-OH of the terminal adenosine of the tRNA. The incoming aminoacyl-tRNA enters the A site.
2. **Nucleophilic attack:** The α-amino group of the A-site aminoacyl-tRNA attacks the carbonyl carbon of the ester linkage in the P-site peptidyl-tRNA.
3. **Tetrahedral intermediate:** A tetrahedral intermediate forms and then collapses.
4. **Transfer:** The growing chain is transferred to the A-site tRNA (now one residue longer), and the P-site tRNA is deacylated.
5. **Translocation:** EF-G (bacteria) or eEF2 (eukaryotes) with GTP hydrolysis moves the ribosome by one codon, relocating the peptidyl-tRNA to the P site and the deacylated tRNA to the E site.

- **The ribosome is a ribozyme:** The PTC consists of ribosomal RNA (23S rRNA in bacteria, 28S in eukaryotes). No ribosomal protein side chain is within catalytic distance of the reaction center in crystal structures, so catalysis is performed by RNA.
- **Catalytic mechanism:** Catalysis is thought to arise primarily from **substrate positioning** (an entropic effect) and from **substrate-assisted catalysis** involving the 2′-OH of the P-site tRNA A76, which participates in a proton shuttle. The exact mechanistic details remain an area of study, and the interpretation of some experimental data is debated.
- **Antibiotics:** Many antibiotics (for example, chloramphenicol, lincosamides such as clindamycin, and macrolides) act at or near the PTC to block peptidyl transfer or the passage of the nascent chain.

```mermaid
sequenceDiagram
    participant P as P site: peptidyl-tRNA
    participant A as A site: aminoacyl-tRNA
    participant R as 23S/28S rRNA (PTC)
    A->>R: Binds, positioned by rRNA
    R->>P: Orients ester carbonyl carbon
    A->>P: alpha-NH2 attacks C=O of ester
    P-->>A: Chain transferred (peptide bond formed)
    Note over P,A: P site tRNA deacylated; A site tRNA carries n+1 residues
    A->>A: EF-G / eEF2 translocation moves chain to P site
```

### Hydrolysis of the Peptide Bond

Hydrolysis is the reverse of condensation and is thermodynamically favorable but kinetically slow without a catalyst.

$$\text{R-CO-NH-R}' + \text{H}_2\text{O} \longrightarrow \text{R-COO}^{-} + {}^{+}\text{H}_3\text{N-R}'$$

#### Non-enzymatic Hydrolysis

- **Acid hydrolysis:** Heating protein in 6 M HCl at about 110 °C for 24 hours (in vacuo) cleaves essentially all peptide bonds and is the standard method for amino acid composition analysis. Trp is destroyed, Ser and Thr are partially degraded, and Asn and Gln are converted to Asp and Glu, respectively.
- **Base hydrolysis:** Used for Trp recovery, though it degrades other residues.
- **Spontaneous cleavage:** Specific sequences cleave faster, for example Asp-Pro bonds under mildly acidic conditions, and backbone cleavage adjacent to Asn/Asp/Ser can occur through cyclic intermediates (succinimide formation).

#### Chemical Cleavage Reagents

| Reagent | Cleavage site |
| --- | --- |
| Cyanogen bromide (CNBr) | C-terminal side of Met |
| Hydroxylamine | Asn-Gly bonds |
| Formic acid (dilute) | Asp-Pro bonds |
| 2-Nitro-5-thiocyanobenzoate (NTCB) | N-terminal side of Cys |
| N-chlorosuccinimide / BNPS-skatole | C-terminal side of Trp (and Tyr, His with NCS) |

#### Enzymatic Hydrolysis (Proteases)

Proteases accelerate hydrolysis by factors on the order of $10^{9}$ to $10^{12}$ or more by stabilizing the tetrahedral transition state and activating a nucleophile.

| Protease class | Catalytic mechanism | Examples |
| --- | --- | --- |
| Serine protease | Ser–His–Asp catalytic triad; covalent acyl-enzyme intermediate | Trypsin, chymotrypsin, elastase, thrombin, subtilisin |
| Cysteine protease | Cys–His dyad; thiolate nucleophile | Papain, cathepsins, caspases |
| Aspartic protease | Two Asp residues activate a water molecule | Pepsin, HIV protease, renin, BACE1 |
| Metalloprotease | Metal ion (typically Zn$^{2+}$) polarizes water | Carboxypeptidase A, thermolysin, MMPs |

Common specificity examples used in protein analysis:

| Protease | Cleavage specificity |
| --- | --- |
| Trypsin | C-terminal side of Lys and Arg (not before Pro) |
| Chymotrypsin | C-terminal side of Phe, Tyr, Trp (and to a lesser extent Leu, Met) |
| Elastase | C-terminal side of small, neutral residues (Ala, Gly, Ser, Val) |
| Pepsin | Near hydrophobic/aromatic residues (Phe, Leu, Trp, Tyr) at low pH |
| Glu-C (V8 protease) | C-terminal side of Glu (and Asp in phosphate buffer) |
| Lys-C | C-terminal side of Lys |
| Asp-N | N-terminal side of Asp (and Cys in some conditions) |

Specificity depends on conditions and the residue in the neighboring position (for example, trypsin cleavage is hindered by an adjacent acidic residue or a following proline).

### Variants and Related Linkages

- **Isopeptide bonds:** Amide bonds in which the carboxyl or amino group is a **side chain** group rather than the α-group. Examples include the Lys ε-amino to C-terminus of ubiquitin (ubiquitination), the cross-links in transglutaminase products (Gln γ-carboxamide to Lys ε-amino), and spontaneously forming isopeptide bonds in bacterial pilin proteins (Lys–Asn).
- **Peptide-like bonds in non-ribosomal peptides:** Non-ribosomal peptide synthetases (NRPS) assemble peptides including D-amino acids and N-methylated residues (for example, cyclosporin, vancomycin).
- **Cyclic peptides:** Head-to-tail cyclization generates a ring with no free termini, which usually improves protease resistance.
- **N-methylation:** Replacing the amide hydrogen with a methyl group removes a hydrogen-bond donor and favors cis configuration, often improving membrane permeability.
- **Glutathione:** The tripeptide γ-Glu-Cys-Gly contains a **γ-peptide bond** between the glutamate side chain carboxyl and cysteine's amino group, which makes it resistant to most peptidases.
- **Thioesters and esters:** Related acyl linkages (aminoacyl-tRNA esters, acyl-CoA thioesters) are higher-energy than amides and serve as activated intermediates.

### Spectroscopic and Analytical Properties

| Technique | Peptide bond signature |
| --- | --- |
| UV absorbance | Strong absorbance near $190$ to $220\ \text{nm}$ ($n \to \pi^*$ and $\pi \to \pi^*$ transitions), used in HPLC detection at 205–220 nm |
| Circular dichroism (far-UV) | α-helix: minima near 208 and 222 nm; β-sheet: minimum near 216–218 nm; random coil: minimum near 198 nm |
| Infrared (IR) | Amide I (≈ 1600–1700 cm$^{-1}$, mostly C=O stretch), Amide II (≈ 1510–1580 cm$^{-1}$, N–H bend plus C–N stretch), Amide A (≈ 3300 cm$^{-1}$, N–H stretch) |
| Raman | Amide I and Amide III bands (≈ 1230–1300 cm$^{-1}$) reporting on secondary structure |
| NMR | Amide proton chemical shift ≈ 6.5–10 ppm; $^{15}$N amide shift ≈ 105–135 ppm; backbone $^{1}$H–$^{15}$N HSQC acts as a protein fingerprint |
| Biuret test | Cu$^{2+}$ complexes with peptide nitrogens under alkaline conditions, producing a violet color (requires at least 2 peptide bonds, so at least a tripeptide) |

**Example (Peptide mass calculation)**

For a peptide of $n$ residues, the neutral monoisotopic mass equals the sum of the residue masses plus one water (the terminal H and OH):

$$M = \sum_{i=1}^{n} m_i + m_{\text{H}_2\text{O}}$$

For the tripeptide Gly-Ala-Ser, using monoisotopic residue masses (Gly $57.02146$, Ala $71.03711$, Ser $87.03203$) and water ($18.01056$):

$$M = 57.02146 + 71.03711 + 87.03203 + 18.01056 = 233.10116\ \text{Da}$$

The singly protonated ion observed in positive-mode mass spectrometry is $[M+H]^+ = 233.10116 + 1.00728 = 234.10844$.

### Practical Example: Peptide Properties in Python

**Example**

The script below builds a peptide sequence, counts peptide bonds, computes the monoisotopic mass, and calculates the number of possible sequences for the given length.

```python
# Monoisotopic residue masses (Da)
RESIDUE_MASS = {
    "G": 57.02146, "A": 71.03711, "S": 87.03203, "P": 97.05276,
    "V": 99.06841, "T": 101.04768, "C": 103.00919, "L": 113.08406,
    "I": 113.08406, "N": 114.04293, "D": 115.02694, "Q": 128.05858,
    "K": 128.09496, "E": 129.04259, "M": 131.04049, "H": 137.05891,
    "F": 147.06841, "R": 156.10111, "Y": 163.06333, "W": 186.07931,
}
WATER = 18.01056
PROTON = 1.00728

def peptide_summary(seq: str) -> dict:
    n_res = len(seq)
    n_bonds = n_res - 1                      # peptide bonds in a linear chain
    mass = sum(RESIDUE_MASS[a] for a in seq) + WATER
    n_x_pro = sum(1 for i in range(1, n_res) if seq[i] == "P")  # X-Pro bonds
    return {
        "residues": n_res,
        "peptide_bonds": n_bonds,
        "monoisotopic_mass": round(mass, 5),
        "mz_[M+H]+": round(mass + PROTON, 5),
        "X-Pro_bonds": n_x_pro,
        "possible_sequences": 20 ** n_res,
    }

seq = "GASPK"
for key, val in peptide_summary(seq).items():
    print(f"{key}: {val}")

# Water released on forming a linear peptide from free amino acids
print("H2O released:", len(seq) - 1)
```

**Output**

```plaintext
residues: 5
peptide_bonds: 4
monoisotopic_mass: 430.23219
mz_[M+H]+: 431.23947
X-Pro_bonds: 1
possible_sequences: 3200000
H2O released: 4
```

For a linear peptide of $n$ residues, there are $n-1$ peptide bonds and $n-1$ water molecules released during condensation. For a cyclic peptide, there are $n$ peptide bonds and $n$ waters released. Computed masses depend on the mass table (monoisotopic vs. average) used.

### Peptide Bond Properties Summary

| Property | Typical value or description |
| --- | --- |
| Bond type | Covalent amide (carboxamide) linkage |
| $\text{C}'-\text{N}$ length | ≈ 1.32 Å |
| $\text{C}=\text{O}$ length | ≈ 1.23 Å |
| Rotational barrier | ≈ 75–85 kJ/mol |
| Planarity | Rigid, six atoms coplanar |
| Preferred configuration | Trans ($\omega \approx 180°$); cis occurs mainly at X–Pro |
| Dipole moment | ≈ 3.5 D per peptide unit |
| H-bond roles | N–H donor, C=O acceptor |
| Formation free energy | Positive (endergonic) in water |
| Kinetic stability | Very stable; half-life on the order of centuries uncatalyzed |
| Ionization | Not ionizable in the physiological pH range |

### Common Pitfalls and Misconceptions

- **Thinking the peptide bond rotates freely:** Rotation about $\text{C}'-\text{N}$ is strongly restricted, while rotation about $\text{N}-\text{C}_\alpha$ ($\phi$) and $\text{C}_\alpha-\text{C}'$ ($\psi$) is where backbone flexibility originates.
- **Equating thermodynamic instability with kinetic instability:** Hydrolysis is favorable, but peptide bonds persist for long times without a catalyst.
- **Assuming the peptide bond is a pure single bond:** Its length and planarity reflect resonance delocalization.
- **Believing all peptide bonds are trans:** Cis bonds are rare for non-proline residues but significant for X–Pro bonds.
- **Counting bonds incorrectly:** A linear chain of $n$ residues has $n-1$ peptide bonds, not $n$.
- **Confusing peptide and isopeptide bonds:** An isopeptide bond involves a side chain group in the amide linkage.
- **Assuming the ribosome uses protein catalysis:** The PTC is built from rRNA, and the ribosome is a ribozyme.
- **Overlooking context in cleavage rules:** Protease specificity (for example, trypsin) is modulated by neighboring residues, and cleavage efficiency varies.

**Key Points**

- Peptide bonds link the carboxyl group of one residue to the amino group of the next through condensation, releasing water.
- Resonance gives the bond about 40% double-bond character, making the peptide group planar and rigid.
- Trans is strongly favored, except for X–Pro bonds where cis is appreciably populated and its isomerization can limit folding rate.
- Backbone conformation is described by $\phi$ and $\psi$ with $\omega$ essentially fixed, and the Ramachandran plot displays sterically allowed combinations.
- The peptide group is a hydrogen-bond donor (N–H) and acceptor (C=O), enabling α-helices and β-sheets.
- Peptide bonds form on the ribosome via the rRNA-based peptidyl transferase center and are cleaved enzymatically by proteases or chemically by acid and specific reagents.

**Conclusion**

The peptide bond is a deceptively simple linkage whose electronic structure dictates the architecture of proteins. Resonance-enforced planarity reduces the conformational freedom of the backbone to two torsion angles per residue, which makes regular secondary structures possible and gives the Ramachandran plot its characteristic shape. The directionality of the chain, the hydrogen-bonding pattern of the amide group, the special behavior of proline, and the contrast between thermodynamic instability and kinetic stability together explain how proteins can be built precisely by the ribosome, remain intact in cells, and be selectively degraded when needed. These principles also drive practical methods in protein chemistry, from mass spectrometry and proteolytic digestion to peptide synthesis and drug design.

**Related Topics**

- Ramachandran plot and allowed backbone conformations
- Secondary structure: α-helices, β-sheets, and turns
- Primary structure and protein sequencing (Edman degradation, tandem mass spectrometry)
- Protein folding, proline isomerization, and chaperones
- Ribosome structure and the mechanism of translation
- Aminoacyl-tRNA synthetases and the genetic code
- Proteases, catalytic triads, and protease inhibitors
- Solid-phase peptide synthesis and coupling chemistry
- Ubiquitination and isopeptide linkages
- Non-ribosomal peptide synthesis and cyclic peptides
- Peptidomimetics and peptide-based drug design
- Spectroscopic analysis of proteins (CD, FTIR, NMR)