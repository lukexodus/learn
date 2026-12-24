## Amino Acid Structure and Classification


### General Amino Acid Structure

Amino acids are the monomeric building blocks of proteins, sharing a common structural core while differing in their side chain (R group).

**Key Points:**

- A standard alpha-amino acid consists of a central carbon (the alpha carbon, Cα) bonded to four groups: an amino group (-NH₂), a carboxyl group (-COOH), a hydrogen atom (-H), and a variable side chain (-R)
- The R group determines the chemical identity, size, charge, and polarity of each of the 20 standard amino acids
- Glycine is the exception where the R group is simply a hydrogen atom, making it the only standard amino acid lacking a stereocenter at Cα

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 220" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Generic Amino Acid Structure (svg_diagram)</text>
<circle cx="250" cy="120" r="6" fill="black" />
<text x="255" y="115" font-size="10">Cα</text>
<line x1="250" y1="120" x2="150" y2="80" stroke="black" stroke-width="2" />
<text x="90" y="75" font-size="11">H2N (amino group)</text>
<line x1="250" y1="120" x2="350" y2="80" stroke="black" stroke-width="2" />
<text x="360" y="75" font-size="11">COOH (carboxyl group)</text>
<line x1="250" y1="120" x2="250" y2="60" stroke="black" stroke-width="2" />
<text x="260" y="50" font-size="10">H</text>
<line x1="250" y1="120" x2="250" y2="190" stroke="black" stroke-width="2" />
<text x="230" y="210" font-size="11">R (variable side chain)</text>
</svg>

### Zwitterionic Form

At physiological pH (~7.4), free amino acids exist predominantly as zwitterions — molecules bearing both a positive and negative charge simultaneously, with net charge depending on the R group.

$$\text{H}_2\text{N-CHR-COOH} \rightleftharpoons {}^{+}\text{H}_3\text{N-CHR-COO}^{-}$$

**Key Points:**

- The amino group is protonated to -NH₃⁺ (positively charged) and the carboxyl group is deprotonated to -COO⁻ (negatively charged)
- This zwitterionic character contributes to amino acids' high solubility in water and their crystalline solid state at room temperature
- The **isoelectric point (pI)** is the pH at which an amino acid carries no net charge (the zwitterion form dominates with equal positive and negative charge, or the neutral species is maximal for charged side chains)

### Stereochemistry

- All standard amino acids except glycine have a chiral (asymmetric) alpha carbon, bonded to four different groups, making them optically active
- Only **L-amino acids** (using the Fischer projection D/L convention, corresponding in most cases to S-configuration by Cahn-Ingold-Prelog rules) are incorporated into proteins by the ribosome
- D-amino acids occur biologically in some contexts (e.g., certain bacterial cell wall peptidoglycans, some peptide antibiotics) but are not used in standard ribosomal protein synthesis

### Classification by Side Chain Polarity

The 20 standard amino acids are commonly grouped into four broad categories based on R group chemistry, which determines their behavior in protein structure (surface exposure versus core burial, hydrogen bonding capacity, charge interactions).

```mermaid
flowchart TD
    A[20 Standard Amino Acids] --> B[Nonpolar/Hydrophobic]
    A --> C[Polar Uncharged]
    A --> D[Acidic - Negatively Charged]
    A --> E[Basic - Positively Charged]
    B --> B1[Glycine, Alanine, Valine, Leucine, Isoleucine, Proline, Phenylalanine, Methionine, Tryptophan]
    C --> C1[Serine, Threonine, Cysteine, Tyrosine, Asparagine, Glutamine]
    D --> D1[Aspartate, Glutamate]
    E --> E1[Lysine, Arginine, Histidine]
```

### Nonpolar (Hydrophobic) Amino Acids

| Amino Acid | 3-Letter | 1-Letter | Notable Feature |
| --- | --- | --- | --- |
| Glycine | Gly | G | Smallest; no stereocenter; high backbone flexibility |
| Alanine | Ala | A | Simple methyl side chain |
| Valine | Val | V | Branched-chain, beta-branched |
| Leucine | Leu | L | Branched-chain |
| Isoleucine | Ile | I | Branched-chain; second stereocenter |
| Proline | Pro | P | Cyclic side chain bonded back to backbone nitrogen; introduces structural rigidity |
| Phenylalanine | Phe | F | Aromatic ring, nonpolar |
| Methionine | Met | M | Contains sulfur (thioether); initiator amino acid (start codon) |
| Tryptophan | Trp | W | Largest side chain; indole ring, aromatic |

**Key Points:**

- Nonpolar amino acids are typically buried in the hydrophobic core of globular proteins, away from the aqueous environment
- Proline's cyclic structure, in which the side chain loops back to bond with the backbone amide nitrogen, restricts rotation around the N-Cα bond, often introducing kinks or breaks in alpha helices

### Polar Uncharged Amino Acids

| Amino Acid | 3-Letter | 1-Letter | Notable Feature |
| --- | --- | --- | --- |
| Serine | Ser | S | Hydroxyl group; phosphorylation site |
| Threonine | Thr | T | Hydroxyl group; phosphorylation site; beta-branched |
| Cysteine | Cys | C | Thiol (-SH) group; forms disulfide bonds |
| Tyrosine | Tyr | Y | Aromatic ring with hydroxyl; phosphorylation site |
| Asparagine | Asn | N | Amide side chain |
| Glutamine | Gln | Q | Amide side chain |

**Key Points:**

- Polar uncharged side chains can participate in hydrogen bonding, frequently found at protein surfaces interacting with water, though also present in the interior when hydrogen-bonded to other polar groups
- Cysteine's thiol group can form a covalent disulfide bond (-S-S-) with another cysteine residue, contributing significantly to tertiary and quaternary protein structure stability
- Serine, threonine, and tyrosine are common sites of post-translational phosphorylation, a key regulatory mechanism in cell signaling

### Acidic (Negatively Charged) Amino Acids

| Amino Acid | 3-Letter | 1-Letter | Side Chain Group |
| --- | --- | --- | --- |
| Aspartate (Aspartic acid) | Asp | D | Carboxylic acid (-COOH → -COO⁻) |
| Glutamate (Glutamic acid) | Glu | E | Carboxylic acid (-COOH → -COO⁻) |

**Key Points:**

- Side chain carboxyl groups are deprotonated (negatively charged) at physiological pH
- Frequently located at protein surfaces, participating in ionic interactions, metal ion coordination, and enzyme catalytic sites (e.g., as general acid/base catalysts)

### Basic (Positively Charged) Amino Acids

| Amino Acid | 3-Letter | 1-Letter | Side Chain Group |
| --- | --- | --- | --- |
| Lysine | Lys | K | Primary amine (-NH₃⁺ at physiological pH) |
| Arginine | Arg | R | Guanidinium group (strongly basic) |
| Histidine | His | H | Imidazole ring |

**Key Points:**

- Lysine and arginine side chains are positively charged at physiological pH; arginine's guanidinium group has a notably high pKa, keeping it protonated across nearly all physiological conditions
- Histidine's imidazole side chain has a pKa near physiological pH (~6.0, though it varies by local protein environment), meaning it can be protonated or deprotonated within the physiological range — a property frequently exploited in enzyme active sites for acid-base catalysis (e.g., in the catalytic triad of serine proteases)

### Aromatic Amino Acids (Cross-Cutting Category)

Phenylalanine, tyrosine, and tryptophan share aromatic ring structures and are often grouped together functionally despite differing polarity classifications (Phe is nonpolar, Tyr is polar due to its hydroxyl, Trp is nonpolar but has some polar character from its indole nitrogen).

- All three absorb ultraviolet light around 280 nm, the basis for common protein concentration determination via UV spectrophotometry (tryptophan contributes most strongly)
- Frequently involved in protein-protein interaction interfaces and can participate in specialized interactions like pi-stacking

### Special-Case Amino Acids

- **Glycine:** smallest side chain (single H), no chirality, provides exceptional backbone flexibility — important in tight turns and in regions requiring close packing (e.g., collagen's triple helix)
- **Proline:** unique cyclic (secondary amine/imino acid) structure restricts backbone conformational freedom, commonly found at the start of alpha helices or within beta turns
- **Cysteine:** distinguished by its capacity for disulfide bond formation, critical for stabilizing extracellular and secreted protein structures

### Essential vs. Nonessential Amino Acids (Nutritional Classification)

Separate from structural/chemical classification, amino acids are also categorized nutritionally based on whether the human body can synthesize them.

| Category | Definition | Examples |
| --- | --- | --- |
| Essential | Cannot be synthesized by the body; must be obtained from diet | Histidine, Isoleucine, Leucine, Lysine, Methionine, Phenylalanine, Threonine, Tryptophan, Valine |
| Nonessential | Can be synthesized endogenously from metabolic intermediates | Alanine, Asparagine, Aspartate, Glutamate, Serine |
| Conditionally essential | Normally nonessential, but required from diet under specific physiological conditions (e.g., illness, rapid growth) | Arginine, Cysteine, Glutamine, Glycine, Proline, Tyrosine |

**Key Points:**

- [Unverified] Precise classification of "conditionally essential" amino acids can vary somewhat between nutritional science sources depending on the physiological context considered
- This nutritional classification is independent of the structural (polarity-based) classification described above — an amino acid's essentiality relates to biosynthetic capability, not chemical properties

### Comparison Summary Table

| Classification Basis | Categories | Determines |
| --- | --- | --- |
| Side chain chemistry | Nonpolar, Polar uncharged, Acidic, Basic | Protein folding, surface/core distribution, reactivity |
| Nutritional origin | Essential, Nonessential, Conditionally essential | Dietary requirement |
| Aromaticity | Aromatic vs. non-aromatic | UV absorbance, pi-stacking interactions |
| Structural role | Standard vs. special-case (Gly, Pro, Cys) | Backbone flexibility, disulfide bond formation |

**Related Topics:**

- Peptide Bond Formation and Protein Primary Structure
- Protein Secondary Structure (Alpha Helix, Beta Sheet)
- Protein Folding and Tertiary Structure Stabilization
- Post-Translational Modifications (Phosphorylation, Disulfide Bonds)
- Enzyme Active Site Chemistry and Catalytic Residues
- Amino Acid Titration Curves and Isoelectric Point Calculation