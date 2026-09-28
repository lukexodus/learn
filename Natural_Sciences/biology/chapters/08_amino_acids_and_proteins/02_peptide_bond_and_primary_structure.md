## Peptide Bond and Primary Structure

### Peptide Bond Formation

A peptide bond is a covalent amide bond formed between the carboxyl group of one amino acid and the amino group of another, released with the loss of one water molecule (a condensation/dehydration reaction).

$$\text{Amino Acid}_1\text{-COOH} + \text{H}_2\text{N-Amino Acid}_2 \rightarrow \text{Amino Acid}_1\text{-CO-NH-Amino Acid}_2 + \text{H}_2\text{O}$$

**Key Points:**

- The reaction is catalyzed by the ribosome during translation, specifically by the peptidyl transferase activity of the large ribosomal subunit (an RNA-catalyzed, ribozyme-mediated reaction)
- In cells, peptide bond formation is thermodynamically driven by the use of activated amino acid substrates (aminoacyl-tRNAs), not by the simple reverse of hydrolysis
- The resulting chain of amino acids linked by peptide bonds is called a polypeptide; a short chain (conventionally fewer than ~50 residues) is often called a peptide, while longer chains are called proteins

### The Peptide Bond's Planar, Rigid Character

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 200" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Peptide Bond Structure (svg_diagram)</text>
<circle cx="100" cy="100" r="6" fill="black" />
<text x="80" y="130" font-size="10">Cα1</text>
<line x1="100" y1="100" x2="200" y2="100" stroke="black" stroke-width="2" />
<text x="140" y="90" font-size="10">C=O</text>
<line x1="200" y1="100" x2="280" y2="100" stroke="black" stroke-width="3" />
<text x="220" y="120" font-size="9">Peptide bond</text>
<text x="220" y="132" font-size="8">(partial double-bond character)</text>
<line x1="280" y1="100" x2="380" y2="100" stroke="black" stroke-width="2" />
<text x="300" y="90" font-size="10">N-H</text>
<circle cx="450" cy="100" r="6" fill="black" />
<text x="440" y="130" font-size="10">Cα2</text>
<line x1="380" y1="100" x2="450" y2="100" stroke="black" stroke-width="2" />
<rect x="180" y="80" width="120" height="40" fill="none" stroke="black" stroke-dasharray="3,3" />
<text x="185" y="70" font-size="9">Planar rigid unit (6 atoms coplanar)</text>

<text x="20" y="170" font-size="10">Restricted rotation around C-N bond due to resonance stabilization</text>

</svg>

**Key Points:**

- The C-N peptide bond exhibits partial double-bond character due to resonance delocalization between the carbonyl oxygen and the amide nitrogen lone pair, restricting free rotation around this bond
- This creates a rigid, planar unit comprising six atoms: Cα, C, O, N, H, and the next Cα, all lying approximately in one plane
- The peptide bond is predominantly found in the **trans configuration** (the two adjacent Cα atoms on opposite sides of the C-N bond), which is sterically favored, though cis configuration occurs more frequently at proline residues due to its distinct cyclic structure
- Rotation is still possible around the two bonds flanking each peptide unit — the N-Cα bond (phi, φ, angle) and the Cα-C bond (psi, ψ, angle) — and these two dihedral angles define the conformational possibilities of the polypeptide backbone (described by the Ramachandran plot)

### Primary Structure Defined

Primary structure refers to the linear sequence of amino acids in a polypeptide chain, connected by peptide bonds, read conventionally from the N-terminus (free amino group) to the C-terminus (free carboxyl group).

**Key Points:**

- The N-terminus is the first amino acid added during ribosomal synthesis; the C-terminus is the last
- By convention, amino acid sequences are always written and numbered starting from the N-terminus
- Primary structure is encoded directly by the nucleotide sequence of the corresponding gene via the genetic code (each three-nucleotide codon specifying one amino acid)

```mermaid
flowchart LR
    A[N-terminus - free NH3+] --> B[Amino Acid 1]
    B -->|Peptide Bond| C[Amino Acid 2]
    C -->|Peptide Bond| D[Amino Acid 3]
    D -->|Peptide Bond| E[...]
    E --> F[C-terminus - free COO-]
```

### The Polypeptide Backbone

- The repeating sequence of N-Cα-C atoms, connected by peptide bonds, forms the invariant "backbone" of the polypeptide, while the R groups project outward from each Cα
- The backbone is identical in chemical connectivity for every protein; it is the specific sequence and identity of R groups that gives each protein its unique chemical and structural properties
- Backbone amide (N-H) and carbonyl (C=O) groups are available for hydrogen bonding, which underlies the formation of secondary structure elements (alpha helices, beta sheets)

### Directionality and Its Functional Significance

**Key Points:**

- Because peptide bond formation always proceeds by adding the incoming amino acid's amino group to the growing chain's C-terminal carboxyl group, polypeptide synthesis has an inherent directionality: N-terminus to C-terminus
- This directionality matches the 5' to 3' reading direction of mRNA during translation
- The N-terminus and C-terminus often carry distinct functional significance — for example, N-terminal signal sequences can direct protein trafficking to specific cellular compartments, and C-terminal sequences can serve as recognition motifs for protein-protein interactions or degradation signals

### Determining Primary Structure

| Method | Approach |
| --- | --- |
| Edman degradation | Sequential chemical removal and identification of N-terminal residues, one at a time |
| Mass spectrometry | Fragmentation of peptides and analysis of mass-to-charge ratios to infer sequence (e.g., tandem MS/MS) |
| DNA sequencing + genetic code translation | Inferring amino acid sequence indirectly from the corresponding gene's nucleotide sequence |

**Example:**

Frederick Sanger's determination of the complete amino acid sequence of insulin (1950s), using chemical sequencing methods including what became known as Sanger's reagent for N-terminal labeling, was a landmark demonstration that proteins have a precise, defined primary structure rather than a random or variable composition.

### Why Primary Structure Matters: Sequence Determines Function

**Key Points:**

- The primary structure ultimately dictates a protein's higher-order structure (secondary, tertiary, and quaternary), because the pattern of hydrophobic, polar, charged, and structurally special (Gly, Pro, Cys) residues determines how the chain folds and which interactions stabilize the folded state
- This principle was central to Christian Anfinsen's work on ribonuclease, demonstrating that a denatured protein could spontaneously refold to its native, functional conformation, indicating that primary structure alone contains the information necessary to specify the final folded structure under appropriate conditions
- A single amino acid substitution in primary structure can have profound functional consequences

**Example:**

Sickle cell disease results from a single amino acid substitution in the beta-globin chain of hemoglobin: glutamate (a negatively charged, polar residue) at position 6 is replaced by valine (a nonpolar, hydrophobic residue). This single substitution creates a hydrophobic patch on the hemoglobin surface that promotes polymerization of deoxygenated hemoglobin into rigid fibers, distorting red blood cell shape.

### Peptide Bond Hydrolysis

- Peptide bonds can be hydrolyzed (reverse of formation), breaking the polypeptide chain, though the peptide bond is kinetically quite stable and resistant to spontaneous, uncatalyzed hydrolysis under physiological conditions
- Enzymatic hydrolysis is carried out by proteases (peptidases), which are classified by their catalytic mechanism (e.g., serine proteases, cysteine proteases, aspartic proteases, metalloproteases) and by their site of cleavage (endopeptidases cleave internal bonds; exopeptidases remove terminal residues)
- [Inference] The kinetic stability of the peptide bond despite being thermodynamically favorable to hydrolyze is generally attributed to its resonance-stabilized, planar structure, which presents a high activation energy barrier for uncatalyzed hydrolysis

### Comparison: Primary Structure vs. Higher-Order Structure

| Structural Level | Definition | Stabilizing Interactions |
| --- | --- | --- |
| Primary | Linear amino acid sequence | Covalent peptide bonds |
| Secondary | Local folding patterns (alpha helix, beta sheet) | Backbone hydrogen bonding |
| Tertiary | Overall 3D shape of a single polypeptide | Side chain interactions (hydrophobic, ionic, H-bonds, disulfide bonds) |
| Quaternary | Assembly of multiple polypeptide subunits | Same non-covalent/covalent interactions as tertiary, between subunits |

**Related Topics:**

- Protein Secondary Structure: Alpha Helices and Beta Sheets
- Ramachandran Plot and Backbone Dihedral Angles
- Protein Sequencing Techniques (Edman Degradation, Mass Spectrometry)
- Anfinsen's Experiment and Protein Folding Thermodynamics
- Sickle Cell Disease and Hemoglobin Structure-Function
- Protease Classification and Catalytic Mechanisms