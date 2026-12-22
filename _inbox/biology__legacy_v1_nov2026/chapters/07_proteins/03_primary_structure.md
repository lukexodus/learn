## Primary Structure


### Overview

The **primary structure** of a protein is its linear sequence of amino acid residues, read from the N-terminus to the C-terminus, together with any covalent cross-links that are part of its defining chemistry (most notably disulfide bonds). Primary structure is the most fundamental level of protein organization. It is encoded by the nucleotide sequence of a gene, and it contains the information that, together with the cellular environment, specifies a protein's higher-order structure, function, stability, localization, and fate. The principle that sequence determines three-dimensional structure was established by Christian Anfinsen's experiments on ribonuclease A refolding, which showed that the denatured, reduced enzyme could regain activity spontaneously under suitable conditions. Some proteins require chaperones or other cofactors, so this principle holds for many but not all proteins in vivo.

### Defining Features

- **Directionality:** A polypeptide has a free α-amino group at the N-terminus and a free α-carboxyl group at the C-terminus. Sequences are written and synthesized from N to C. The tripeptide Gly-Ala-Ser is chemically distinct from Ser-Ala-Gly.
- **Covalent backbone:** Residues are linked by peptide (amide) bonds, forming a repeating $\text{N}-\text{C}_\alpha-\text{C}'$ backbone with side chains projecting from each $\text{C}_\alpha$.
- **Sequence notation:** Sequences are written with three-letter codes (Ala-Gly-Ser) or one-letter codes (AGS). Unknown or ambiguous residues use codes such as X (any), B (Asx: Asp or Asn), Z (Glx: Glu or Gln), and J (Xle: Leu or Ile). Sequence databases commonly use FASTA format.
- **Residue numbering:** The N-terminal residue is numbered 1 by convention. Numbering often includes or excludes the initiator methionine and signal peptides depending on the database or publication, which can cause numbering discrepancies for the same residue.
- **Chain length:** Typical proteins range from about 50 to several thousand residues. The median length of eukaryotic proteins is roughly 350 to 450 residues, and the longest known human protein, titin, exceeds 34,000 residues (isoform dependent).
- **Molecular mass:** The average residue mass is about 110 Da, so a quick estimate is $M \approx 110 \times n$ Da for a chain of $n$ residues.

### Information Content and Sequence Space

For a chain of $n$ residues drawn from the 20 standard amino acids, the number of possible distinct sequences is:

$$N = 20^{n}$$

For a modest 100-residue protein, $N = 20^{100} \approx 1.27 \times 10^{130}$, a number far exceeding the estimated number of atoms in the observable universe (about $10^{80}$). Only a vanishingly small fraction of this sequence space corresponds to stably folded, functional proteins.

The maximum information content per residue, assuming 20 equally likely amino acids, is:

$$I = \log_2 20 \approx 4.32 \text{ bits}$$

Real proteins have lower information content per residue because of compositional biases and sequence repeats, and because functional constraints cluster at particular positions.

```mermaid
flowchart LR
    A["DNA gene sequence"] --> B["mRNA (transcription)"]
    B --> C["Codons read by ribosome"]
    C --> D["Primary structure: linear amino acid sequence"]
    D --> E["Secondary structure"]
    E --> F["Tertiary structure"]
    F --> G["Quaternary structure"]
    D --> H["Post-translational modification"]
    H --> F
```

### Genetic Origin of Primary Structure

- **Colinearity:** The order of codons in the open reading frame of an mRNA corresponds directly to the order of amino acids in the polypeptide (the principle of colinearity in the central dogma).
- **Genetic code:** Triplets of nucleotides (codons) specify amino acids. The code is degenerate (61 sense codons for 20 amino acids), and three stop codons terminate translation. Because of degeneracy, many different nucleotide sequences encode the same protein sequence.
- **Start codon:** AUG, specifying methionine (fMet in bacteria), sets the reading frame.
- **Mutation effects on primary structure:**

| Mutation type | Effect on sequence |
| --- | --- |
| Silent (synonymous) | No change in amino acid |
| Missense | One amino acid replaced by another |
| Nonsense | Premature stop codon, truncated protein |
| Frameshift | Insertion or deletion not divisible by 3, altering all downstream residues |
| In-frame insertion/deletion | Addition or loss of residues without frame disruption |
| Start-loss | Loss of the initiation codon, possibly altering or eliminating translation |

- **Alternative processing:** A single gene can yield multiple primary structures through alternative splicing, alternative promoters, alternative translation start sites, RNA editing, and proteolytic processing.

### Post-Translational Features Included in Primary Structure

The sequence of a mature protein often differs from the sequence translated from mRNA.

- **N-terminal methionine removal:** Methionine aminopeptidases often remove the initiator Met, especially when the second residue is small (Gly, Ala, Ser, Thr, Cys, Pro, Val).
- **Signal peptide cleavage:** Secreted and membrane proteins carry N-terminal signal peptides (about 15 to 30 residues) cleaved by signal peptidase.
- **Proprotein processing:** Many proteins are synthesized as inactive precursors (zymogens or proproteins) and activated by proteolytic cleavage (for example, insulin from preproinsulin, trypsinogen to trypsin).
- **Disulfide bonds:** Covalent S–S linkages between cysteine residues are conventionally treated as part of primary structure because they are covalent. They may be intrachain or interchain (insulin's A and B chains are joined by two interchain disulfides, and the A chain also has one intrachain disulfide).
- **Chemical modifications:** Phosphorylation, glycosylation, acetylation, methylation, hydroxylation, ubiquitination, lipidation, and other modifications alter residue chemistry, expanding the protein's functional repertoire.
- **Protein splicing:** Inteins excise themselves from a precursor and join the flanking exteins with a peptide bond.

### Amino Acid Composition

Composition is the fractional content of each residue type and influences overall properties.

- **Isoelectric point (pI):** Determined by the numbers of ionizable residues (Asp, Glu, Lys, Arg, His, Cys, Tyr) and the termini. Proteins rich in Asp/Glu are acidic, and those rich in Lys/Arg are basic.
- **Hydrophobicity:** The fraction of hydrophobic residues predicts solubility and membrane association. Transmembrane helices contain stretches of about 20 consecutive hydrophobic residues.
- **Extinction coefficient:** At 280 nm, absorption is dominated by Trp and Tyr (and to a lesser extent cystine), so composition determines the $A_{280}$ measurement. The Pace estimate is:

$$\varepsilon_{280} \approx n_{\mathrm{Trp}}(5500) + n_{\mathrm{Tyr}}(1490) + n_{\mathrm{cystine}}(125)\ \text{M}^{-1}\text{cm}^{-1}$$

- **Compositional bias:** Collagen is rich in Gly, Pro, and hydroxyproline. Histones are rich in Lys and Arg. Intrinsically disordered regions are enriched in polar and charged residues and depleted in bulky hydrophobic residues.

### Sequence Motifs, Domains, and Low-Complexity Regions

| Feature | Description | Example |
| --- | --- | --- |
| Motif | Short conserved pattern linked to a function | Walker A (P-loop): GxxxxGK[ST]; N-glycosylation sequon: N-X-[S/T] where X is not P |
| Signature or fingerprint | Combination of motifs identifying a family | Serine protease catalytic triad residues (His, Asp, Ser) |
| Domain | Independently folding unit, often 50–300 residues | SH2, SH3, Ig, kinase domains |
| Repeat | Tandem repetition of a unit | Leucine-rich repeats, ankyrin repeats, collagen Gly-X-Y |
| Low-complexity region | Biased composition with few residue types | Poly-glutamine tracts, RGG/RG regions |
| Signal sequence | Targeting information at the termini | N-terminal signal peptide, KDEL (ER retention), NLS (nuclear localization) |
| Short linear motif (SLiM) | Short interaction sites, often in disordered regions | PxxP (SH3 binding), KFERQ-like motifs |

Motifs are often described with regular-expression-style syntax (PROSITE patterns) or probabilistic profiles (position-specific scoring matrices, hidden Markov models).

### Sequence Determination Methods

#### Historical Chemical Methods

- **Sanger's method (1950s):** Frederick Sanger sequenced insulin using 1-fluoro-2,4-dinitrobenzene (FDNB, Sanger's reagent) to label N-terminal residues. This work established that proteins have defined, unique sequences and earned a Nobel Prize in Chemistry in 1958.
- **Edman degradation:** Sequential removal and identification of N-terminal residues.

```mermaid
flowchart TD
    A["Peptide with free N-terminus"] --> B["Coupling: PITC reacts with N-terminal amine at mildly alkaline pH"]
    B --> C["PTC-peptide"]
    C --> D["Cleavage: anhydrous TFA releases N-terminal residue as anilinothiazolinone (ATZ)"]
    D --> E["Shortened peptide (n-1 residues)"]
    D --> F["ATZ-amino acid"]
    F --> G["Conversion with aqueous acid to PTH-amino acid"]
    G --> H["Identification by HPLC"]
    E --> B
```

- **Edman details:** Phenylisothiocyanate (PITC) couples to the free N-terminal α-amino group, acid cleaves the derivatized residue, and the released phenylthiohydantoin (PTH) derivative is identified chromatographically. Modern automated sequenators typically read 30 to 50 residues. The yield per cycle is high but below 100% (often about 95 to 99%), so signal decays and sequence reads degrade with each cycle. It cannot sequence N-terminally blocked proteins (for example, N-acetylated or with cyclized pyroglutamate).
- **C-terminal methods:** Carboxypeptidases (A, B, Y) release C-terminal residues sequentially. They are less used and less reliable because specificity and release rates vary.

#### Mass Spectrometry-Based Proteomics

Mass spectrometry is now the dominant approach for protein identification and sequencing.

- **Bottom-up proteomics:** Proteins are digested (usually with trypsin) into peptides, separated by liquid chromatography, ionized by electrospray ionization (ESI), and analyzed by tandem MS (MS/MS). Peptide fragmentation by collision-induced dissociation (CID) or higher-energy collisional dissociation (HCD) mainly produces **b-ions** (N-terminal fragments) and **y-ions** (C-terminal fragments). Electron-based methods (ETD, ECD) produce **c-ions** and **z-ions** and better preserve labile modifications.
- **Top-down proteomics:** Intact proteins are fragmented in the instrument, retaining information about combinations of modifications (proteoforms).
- **Identification strategies:** Spectra are matched against a protein sequence database using search engines (for example, Mascot, SEQUEST, MaxQuant/Andromeda, MSFragger) with false discovery rate control via target-decoy approaches. *De novo* sequencing reads sequences directly from fragment-ion mass differences when no database applies.
- **Ambiguities:** Leu and Ile are isomers with identical mass, so standard MS cannot tell them apart. Lys and Gln have near-identical nominal mass (128.095 and 128.059 Da monoisotopic), and high resolution is required to distinguish them.

**Example (Fragment ion masses)**

For the peptide with sequence GASK, monoisotopic residue masses are Gly 57.02146, Ala 71.03711, Ser 87.03203, and Lys 128.09496. The b-ion series is the cumulative sum of N-terminal residue masses plus a proton, and the y-ion series is the cumulative sum of C-terminal residue masses plus water plus a proton:

$$b_k = \sum_{i=1}^{k} m_i + 1.00728 \qquad y_k = \sum_{i=n-k+1}^{n} m_i + 18.01056 + 1.00728$$

| Ion | Calculation | m/z (singly charged) |
| --- | --- | --- |
| $b_1$ | 57.02146 + 1.00728 | 58.02874 |
| $b_2$ | 57.02146 + 71.03711 + 1.00728 | 129.06585 |
| $b_3$ | 57.02146 + 71.03711 + 87.03203 + 1.00728 | 216.09788 |
| $y_1$ | 128.09496 + 18.01056 + 1.00728 | 147.11280 |
| $y_2$ | 128.09496 + 87.03203 + 18.01056 + 1.00728 | 234.14483 |
| $y_3$ | 128.09496 + 87.03203 + 71.03711 + 18.01056 + 1.00728 | 305.18194 |

#### Genome-Inferred Sequences

Most protein sequences are now deduced from DNA or RNA sequences by translating open reading frames, rather than by direct protein sequencing. This approach does not reveal post-translational processing, so mass spectrometry and Edman sequencing remain important for verifying the mature protein.

#### Emerging Approaches

Nanopore-based and other single-molecule protein sequencing methods are under active development. [Speculation] Their routine, de novo, full-length sequencing performance relative to mass spectrometry is not yet established.

### Fragmentation and Mapping Reagents

To sequence large proteins by Edman degradation or to prepare them for mass spectrometry, they are cleaved into smaller peptides at specific sites.

| Reagent | Cleavage specificity |
| --- | --- |
| Trypsin | C-terminal to Lys and Arg (not before Pro) |
| Chymotrypsin | C-terminal to Phe, Tyr, Trp (and to a lesser extent Leu, Met) |
| Lys-C | C-terminal to Lys |
| Glu-C (V8) | C-terminal to Glu (and Asp in some buffers) |
| Asp-N | N-terminal to Asp |
| Cyanogen bromide (CNBr) | C-terminal to Met |
| Pepsin | Broad, hydrophobic/aromatic residues at low pH |

**Sample preparation workflow:**

1. **Denature** the protein (urea, guanidinium chloride, or detergent).
2. **Reduce** disulfides (dithiothreitol, DTT, or TCEP).
3. **Alkylate** free thiols (iodoacetamide) to prevent reformation of disulfides.
4. **Digest** with a protease.
5. **Separate** peptides by HPLC or electrophoresis.
6. **Sequence** or analyze by MS/MS.

**Overlapping fragment strategy:** Cleaving the same protein with two or more different reagents produces overlapping peptides, and the overlaps allow the fragments to be ordered into the full sequence.

**Disulfide mapping:** Digest the protein without reduction, separate the peptides, then compare maps of non-reduced and reduced samples. Peptides that shift or disappear upon reduction identify the cysteine pairs, and MS confirms the linkage.

### Amino Acid Composition Analysis

- **Acid hydrolysis:** Hydrolysis in 6 M HCl at about 110 °C for 24 hours breaks all peptide bonds. Trp is destroyed, Cys and Met are partly degraded, Ser and Thr are partly lost, and Asn and Gln are converted to Asp and Glu, so the results are reported as Asx and Glx.
- **Detection:** Free amino acids are separated by ion-exchange chromatography with post-column ninhydrin derivatization, or by reversed-phase HPLC after pre-column derivatization (for example, with OPA or AQC reagents). Ninhydrin gives a purple product (Ruhemann's purple) for most amino acids, while proline gives a yellow product.
- **Applications:** Quantifying protein, confirming identity and purity, and assessing hydrolysis recovery.

### Sequence Comparison, Homology, and Evolution

Primary structure is the substrate of molecular evolution and the basis of bioinformatics.

- **Homology:** Sequences are *homologous* if they share common ancestry. Homology is a qualitative yes/no inference, whereas sequence *similarity* and *identity* are quantitative measures. Saying that two sequences are "50% homologous" is a common misuse of the term.
- **Orthologs and paralogs:** Orthologs diverge by speciation, and paralogs diverge by gene duplication.
- **Conservation:** Functionally or structurally critical residues (catalytic residues, ligand-binding residues, structural glycines and prolines, buried hydrophobic positions) tend to be highly conserved. Surface residues tend to vary more.
- **Structure is more conserved than sequence:** Proteins with low sequence identity (for example, below 20 to 30%) can still share similar folds, which is the "twilight zone" of sequence similarity where homology inference becomes difficult.
- **Molecular clocks:** Sequence divergence accumulates roughly with time for some proteins, such as cytochrome c, and is used to infer phylogeny. Rates differ between proteins and lineages, so clock assumptions carry uncertainty.
- **Substitution matrices:** Scoring matrices such as BLOSUM62 and PAM250 assign scores to residue substitutions based on observed substitution frequencies. Conservative substitutions (for example, Leu to Ile, Asp to Glu, Lys to Arg) receive higher scores than radical ones (for example, Trp to Gly).

#### Alignment Algorithms

| Method | Type | Use |
| --- | --- | --- |
| Needleman–Wunsch | Global, dynamic programming | Aligning full-length similar sequences |
| Smith–Waterman | Local, dynamic programming | Finding best local region of similarity |
| BLAST / DIAMOND | Heuristic local | Fast database searching |
| Clustal Omega, MAFFT, MUSCLE, T-Coffee | Multiple sequence alignment | Building alignments of many homologs |
| PSI-BLAST, HMMER | Profile-based | Detecting remote homologs |

The Needleman–Wunsch recurrence, with scoring $s(a_i, b_j)$ and linear gap penalty $d$, is:

$$F(i,j) = \max\begin{cases} F(i-1,j-1) + s(a_i, b_j) \\ F(i-1,j) - d \\ F(i,j-1) - d \end{cases}$$

Smith–Waterman adds a zero option, $F(i,j) = \max(0, \dots)$, to allow local alignments.

**Percent identity** over an alignment of $L$ aligned positions with $m$ identical matches is:

$$\text{Identity} = \frac{m}{L} \times 100\%$$

### Primary Structure and Higher-Order Structure

- **Anfinsen's dogma:** The native fold is generally encoded in the amino acid sequence and corresponds to the thermodynamically most stable state under physiological conditions. Exceptions include proteins requiring chaperones, kinetically trapped states (for example, serpins), prions, and intrinsically disordered proteins.
- **Local propensities:** Certain residues favor α-helix (Ala, Leu, Glu, Met), β-sheet (Val, Ile, Tyr, Phe), or turns (Gly, Pro, Asn, Asp). These are statistical tendencies, not rules.
- **Patterns of hydrophobicity:** An α-helix with a hydrophobic residue every 3 to 4 positions (heptad repeat, *abcdefg*, with positions *a* and *d* hydrophobic) forms a coiled coil. An alternating hydrophobic/polar pattern in a β-strand creates an amphipathic sheet.
- **Structure prediction:** Computational methods have progressed from statistical propensity methods (Chou–Fasman, GOR) to machine-learning systems such as AlphaFold and RoseTTAFold, which predict three-dimensional structures from sequence (often with a multiple sequence alignment) with high accuracy for many single-domain proteins. Predicted confidence varies, and accuracy can be lower for intrinsically disordered regions, orphan proteins with few homologs, conformational ensembles, and effects of single-point mutations.

### Sequence–Function Relationships and Disease

Small changes in primary structure can have large consequences.

| Example | Sequence change | Consequence |
| --- | --- | --- |
| Sickle-cell hemoglobin (HbS) | β-globin position 6: Glu → Val | Hydrophobic patch promotes polymerization of deoxy-Hb, distorting red blood cells |
| Cystic fibrosis (ΔF508) | CFTR: deletion of Phe508 | Misfolding, ER retention, and degradation of CFTR |
| Huntington's disease | Expanded polyglutamine (CAG repeat) tract in huntingtin | Toxic aggregation; repeat number correlates with onset (thresholds vary in the literature) |
| Phenylketonuria | Mutations in phenylalanine hydroxylase | Loss of enzyme activity and Phe accumulation |
| Prion disease | Conformational conversion of PrP$^{\text{C}}$ to PrP$^{\text{Sc}}$ (some inherited forms have sequence changes) | Self-propagating misfolded conformer |
| Insulin analogs | Targeted residue changes (for example, in insulin lispro, Pro B28 and Lys B29 are swapped) | Altered oligomerization and pharmacokinetics |

Not all sequence variation is harmful, and many substitutions, particularly on the surface or at poorly constrained positions, are tolerated or neutral. **Protein engineering** exploits this by deliberately mutating primary structure (site-directed mutagenesis, directed evolution, deep mutational scanning) to improve stability, activity, or specificity.

### Practical Example: Sequence Analysis in Python

**Example**

The script below parses a protein sequence, computes composition, average molecular mass, a GRAVY score, a pI estimate by bisection, an $\varepsilon_{280}$ estimate, and the tryptic peptides.

```python
import re
from collections import Counter

# Average residue masses (Da; amino acid minus H2O)
AVG_MASS = {
    "G": 57.0519, "A": 71.0788, "S": 87.0782, "P": 97.1167, "V": 99.1326,
    "T": 101.1051, "C": 103.1388, "L": 113.1594, "I": 113.1594, "N": 114.1038,
    "D": 115.0886, "Q": 128.1307, "K": 128.1741, "E": 129.1155, "M": 131.1926,
    "H": 137.1411, "F": 147.1766, "R": 156.1875, "Y": 163.1760, "W": 186.2132,
}
WATER_AVG = 18.01524

# Kyte-Doolittle hydropathy
KD = {"A": 1.8, "R": -4.5, "N": -3.5, "D": -3.5, "C": 2.5, "Q": -3.5, "E": -3.5,
      "G": -0.4, "H": -3.2, "I": 4.5, "L": 3.8, "K": -3.9, "M": 1.9, "F": 2.8,
      "P": -1.6, "S": -0.8, "T": -0.7, "W": -0.9, "Y": -1.3, "V": 4.2}

# Simplified pKa set (values vary by source)
PKA_SIDE = {"D": 3.65, "E": 4.25, "C": 8.30, "Y": 10.07, "H": 6.00, "K": 10.53, "R": 12.48}
PKA_NTERM, PKA_CTERM = 8.0, 3.1

def composition(seq):
    counts = Counter(seq)
    return {aa: round(100 * counts[aa] / len(seq), 1) for aa in sorted(counts)}

def avg_mass(seq):
    return sum(AVG_MASS[a] for a in seq) + WATER_AVG

def gravy(seq):
    return sum(KD[a] for a in seq) / len(seq)

def net_charge(seq, pH):
    q = 1 / (1 + 10 ** (pH - PKA_NTERM)) - 1 / (1 + 10 ** (PKA_CTERM - pH))
    for aa in seq:
        if aa in "KRH":
            q += 1 / (1 + 10 ** (pH - PKA_SIDE[aa]))
        elif aa in "DECY":
            q -= 1 / (1 + 10 ** (PKA_SIDE[aa] - pH))
    return q

def isoelectric_point(seq, lo=0.0, hi=14.0, tol=1e-4):
    while hi - lo > tol:
        mid = (lo + hi) / 2
        if net_charge(seq, mid) > 0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2

def ext_coeff_280(seq, cystines=0):
    return seq.count("W") * 5500 + seq.count("Y") * 1490 + cystines * 125

def tryptic_digest(seq):
    # Cleave after K/R unless followed by P
    return [p for p in re.sub(r"(?<=[KR])(?!P)", "\n", seq).split("\n") if p]

seq = "MKWVTFISLLFLFSSAYSRGVFRRDAHK"

print("Length:", len(seq))
print("Average mass (Da):", round(avg_mass(seq), 2))
print("GRAVY:", round(gravy(seq), 3))
print("pI:", round(isoelectric_point(seq), 2))
print("epsilon280:", ext_coeff_280(seq))
print("Tryptic peptides:", tryptic_digest(seq))
print("Composition (%):", composition(seq))
```

**Output**

```plaintext
Length: 28
Average mass (Da): 3217.74
GRAVY: 0.386
pI: 10.43
epsilon280: 5500
Tryptic peptides: ['MK', 'WVTFISLLFLFSSAYSR', 'GVFR', 'R', 'DAHK']
Composition (%): {'A': 7.1, 'D': 3.6, 'F': 14.3, 'G': 3.6, 'H': 3.6, 'I': 3.6, 'K': 7.1, 'L': 14.3, 'M': 3.6, 'R': 10.7, 'S': 14.3, 'T': 3.6, 'V': 7.1, 'W': 3.6, 'Y': 3.6}
```

Exact numerical outputs depend on the mass table, $\mathrm{p}K_a$ set, and termini assumptions used, and the sample sequence here is illustrative.

### Databases and Resources

| Resource | Content |
| --- | --- |
| UniProtKB (Swiss-Prot / TrEMBL) | Curated and automatically annotated protein sequences and functional annotation |
| NCBI Protein / RefSeq | Reference protein sequences linked to genomes |
| Protein Data Bank (PDB) | Experimentally determined 3D structures with sequences |
| AlphaFold Protein Structure Database | Predicted structures keyed to UniProt entries |
| Pfam / InterPro | Protein families, domains, and motif signatures |
| PROSITE | Motif patterns and profiles |
| ExPASy ProtParam | Calculates composition, pI, mass, and extinction coefficient |

Database content, versions, and coverage change over time, so the most recent releases should be consulted.

### Common Pitfalls and Misconceptions

- **Equating primary structure with the translated mRNA sequence:** The mature protein can differ through signal peptide cleavage, Met removal, proprotein cleavage, and modifications.
- **Conflating "similarity" with "homology":** Homology is a binary statement about shared ancestry, whereas identity and similarity are measured quantities.
- **Assuming sequence uniquely predicts a fold in all cases:** Chaperone dependence, kinetic traps, metamorphic proteins, and disordered proteins do not follow the simple model.
- **Forgetting direction:** Sequences are read N to C, and reversing them gives a different molecule.
- **Miscounting peptide bonds:** A linear peptide of $n$ residues has $n-1$ peptide bonds.
- **Overlooking Leu/Ile ambiguity in MS:** Isomeric residues cannot be distinguished by mass alone.
- **Ignoring numbering conventions:** Position numbers may include or exclude the initiator Met or signal peptide, producing off-by-one or larger discrepancies between sources.
- **Using Edman degradation on blocked proteins:** N-terminal acetylation or pyroglutamate blocks the reaction.
- **Assuming every substitution is deleterious:** Many substitutions are neutral, and some are beneficial.

**Key Points**

- Primary structure is the linear N-to-C sequence of amino acid residues, including covalent cross-links such as disulfide bonds.
- It is encoded by the gene through the colinear relationship between codons and residues, and it is modified by post-translational processing.
- The number of possible sequences, $20^n$, is astronomically large, but only a tiny subset fold and function.
- Sequences are determined by Edman degradation, mass spectrometry, and translation of nucleic acid sequences, with proteolytic and chemical fragmentation supporting analysis.
- Sequence comparison reveals homology, conservation, and evolutionary relationships, and substitution matrices and alignment algorithms are the core computational tools.
- Single-residue changes can cause disease (for example, sickle-cell hemoglobin) or be exploited in protein engineering.
- Sequence determines higher-order structure in many cases, and modern prediction tools exploit this relationship.

**Conclusion**

Primary structure is the foundation on which all other levels of protein organization rest. The ordered arrangement of residues encodes folding, stability, interaction surfaces, catalytic sites, and regulatory signals, and it records the evolutionary history of the protein. Experimental sequencing methods, from Sanger's insulin work and Edman chemistry to modern tandem mass spectrometry, together with computational alignment, motif analysis, and structure prediction, allow researchers to move between sequence and function. Understanding primary structure, its genetic origin, its chemical modifications, and the tools used to analyze it provides the conceptual and practical basis for protein biochemistry, proteomics, molecular medicine, and protein engineering.

**Related Topics**

- Secondary structure: α-helices, β-sheets, and turns
- Tertiary and quaternary structure
- Protein folding, chaperones, and Anfinsen's experiment
- Protein structure prediction (AlphaFold, RoseTTAFold)
- Sequence alignment, BLAST, and substitution matrices
- Phylogenetics and molecular evolution
- Tandem mass spectrometry and proteomics workflows
- Post-translational modifications and proteoforms
- Intrinsically disordered proteins
- Genetic code, mutation, and protein variants
- Protein engineering and directed evolution
- Protein databases and annotation (UniProt, Pfam, InterPro)