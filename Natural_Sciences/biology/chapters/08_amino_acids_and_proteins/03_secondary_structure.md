## Secondary Structure


### Definition

Secondary structure refers to the local, regular folding patterns adopted by segments of a polypeptide backbone, stabilized primarily by hydrogen bonds between backbone amide (N-H) and carbonyl (C=O) groups, independent of side chain (R group) interactions.

**Key Points:**

- Secondary structure forms due to the constraints on rotation around the phi (φ) and psi (ψ) dihedral angles at each Cα, as introduced in Peptide Bond and Primary Structure
- The two most common and well-characterized secondary structure elements are the **alpha helix** and the **beta sheet**
- Regions lacking regular, repeating structure are termed loops, turns, or "random coil" (though such regions are not truly random and are often functionally important and conformationally specific)

### The Ramachandran Plot

The Ramachandran plot maps sterically allowed combinations of the phi and psi backbone dihedral angles, revealing which secondary structure conformations are physically feasible.

**Key Points:**

- Certain (φ, ψ) combinations cause steric clashes between backbone or side chain atoms and are disallowed
- Alpha helices and beta sheets each occupy distinct, well-defined regions of allowed (φ, ψ) space
- Glycine, lacking a bulky side chain, can access a wider range of (φ, ψ) angles than other residues; proline's cyclic side chain severely restricts its phi angle, limiting where it can be accommodated within regular secondary structure

```mermaid
flowchart TD
    A[Backbone phi/psi angles] --> B{Sterically Allowed Region?}
    B -->|Alpha helix region| C[Alpha Helix]
    B -->|Beta sheet region| D[Beta Sheet]
    B -->|Other allowed regions| E[Turns, Loops]
    B -->|Disallowed - steric clash| F[Not physically feasible]
```

### The Alpha Helix

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 300 300" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Alpha Helix (svg_diagram)</text>
<path d="M 100 260 Q 150 240 100 220 Q 50 200 100 180 Q 150 160 100 140 Q 50 120 100 100 Q 150 80 100 60" fill="none" stroke="black" stroke-width="2" />
<line x1="100" y1="260" x2="100" y2="180" stroke="black" stroke-width="1" stroke-dasharray="2,2" />
<text x="105" y="220" font-size="8">H-bond (i to i+4)</text>

<text x="20" y="280" font-size="9">Backbone C=O of residue i hydrogen-bonds to N-H of residue i+4</text>

<text x="20" y="40" font-size="9">Right-handed coil; ~3.6 residues per turn</text>

</svg>

**Key Points:**

- A right-handed coiled structure in which the backbone carbonyl oxygen of residue $i$ forms a hydrogen bond with the backbone amide hydrogen of residue $i+4$, four residues further along the chain
- Contains approximately 3.6 amino acid residues per full turn, with a rise of approximately 1.5 Å per residue along the helix axis
- Side chains (R groups) project outward from the helix axis, available for interaction with solvent or other molecules
- All backbone hydrogen bonds run parallel to the helix axis, and the pattern of hydrogen bonding creates a net dipole moment along the helix, with a partial positive charge at the N-terminal end and partial negative charge at the C-terminal end

### Amino Acid Preferences in Alpha Helices

| Category | Effect on Helix Formation |
| --- | --- |
| Alanine, Leucine, Glutamate, Methionine | Generally strong helix formers |
| Glycine | Destabilizing — excessive backbone flexibility disfavors the regular helical conformation |
| Proline | Strongly destabilizing/helix-breaking — its cyclic structure prevents the required N-H hydrogen bond donor and restricts phi angle rotation |
| Bulky or branched residues (e.g., Isoleucine, Valine near helix start) | Can be destabilizing due to steric clashes, context-dependent |

[Inference] These are general tendencies observed across many protein structures and captured in helix propensity scales (e.g., Chou-Fasman parameters); actual helix formation in a specific protein depends on the full local sequence and tertiary context, not amino acid identity alone.

### The Beta Sheet

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 240" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Beta Sheet - Antiparallel (svg_diagram)</text>

<polyline points="60,80 100,60 140,80 180,60 220,80 260,60 300,80" fill="none" stroke="black" stroke-width="2" />
<text x="310" y="85" font-size="9">Strand 1 (N to C, left to right)</text>

<polyline points="60,160 100,180 140,160 180,180 220,160 260,180 300,160" fill="none" stroke="black" stroke-width="2" />
<text x="310" y="165" font-size="9">Strand 2 (C to N, antiparallel)</text>

<line x1="100" y1="85" x2="100" y2="175" stroke="black" stroke-width="1" stroke-dasharray="3,3" />
<line x1="180" y1="85" x2="180" y2="175" stroke="black" stroke-width="1" stroke-dasharray="3,3" />
<line x1="260" y1="85" x2="260" y2="175" stroke="black" stroke-width="1" stroke-dasharray="3,3" />

<text x="20" y="220" font-size="9">Interstrand hydrogen bonds link adjacent extended strands into a pleated sheet</text>

</svg>

**Key Points:**

- Formed by two or more extended polypeptide segments (beta strands) lying alongside one another, connected by interstrand backbone hydrogen bonds (rather than the intrastrand bonding seen in alpha helices)
- Produces a characteristic pleated appearance, as adjacent Cα atoms alternate slightly above and below the plane of the sheet, with side chains projecting alternately above and below the sheet plane
- Individual strands are typically extended and relatively straight, in contrast to the tightly coiled alpha helix

### Parallel vs. Antiparallel Beta Sheets

| Property | Parallel Sheet | Antiparallel Sheet |
| --- | --- | --- |
| Strand orientation | Adjacent strands run in the same N-to-C direction | Adjacent strands run in opposite N-to-C directions |
| Hydrogen bond geometry | Bent, less linear/optimal hydrogen bonds | Straighter, more linear hydrogen bonds |
| General stability | Considered somewhat less stable than antiparallel | Considered somewhat more stable, [Unverified: exact relative stability differences depend on specific sequence and structural context] |
| Connecting element (between strands) | Longer crossover loop required | Can be connected by a short, tight beta turn |

### Beta Turns

- Short, compact structural elements (typically 4 residues) that reverse the direction of the polypeptide chain, commonly connecting antiparallel beta strands
- Frequently stabilized by a hydrogen bond between the carbonyl of residue $i$ and the amide hydrogen of residue $i+3$
- Glycine and proline are commonly found within beta turns: glycine's flexibility accommodates the tight turn geometry, and proline's restricted phi angle is compatible with certain turn positions

### Supersecondary Structure (Structural Motifs)

Combinations of secondary structure elements connected in specific, recurring spatial arrangements are termed supersecondary structures or motifs, representing an organizational level between secondary and tertiary structure.

| Motif | Composition |
| --- | --- |
| Beta-alpha-beta | Two parallel beta strands connected by an alpha helix |
| Beta hairpin | Two antiparallel beta strands connected by a short turn |
| Helix-turn-helix | Two alpha helices connected by a short turn, common in DNA-binding proteins |
| Coiled-coil | Two or more alpha helices wound around each other, stabilized by hydrophobic interface interactions |

**Example:**

The helix-turn-helix motif is a recurring structural feature in many transcription factor proteins, where one helix (the "recognition helix") inserts into the DNA major groove to make sequence-specific contacts with bases, while the second helix stabilizes the overall motif against the DNA backbone.

### Fibrous Protein Examples of Secondary Structure

- **Alpha-keratin:** structural protein of hair, nails, and skin, composed largely of alpha-helical coiled-coil structures
- **Collagen:** forms a distinct triple helix (structurally different from the standard alpha helix), stabilized by a high content of glycine (required at every third position due to steric constraints in the tight triple helix packing) and proline/hydroxyproline
- **Fibroin (silk protein):** composed largely of antiparallel beta sheet structure, contributing to silk's tensile strength and relative inextensibility

### Secondary Structure Prediction and Determination

| Method | Approach |
| --- | --- |
| X-ray crystallography | Direct experimental determination of atomic positions, including backbone conformation |
| NMR spectroscopy | Solution-based experimental structure determination, effective for smaller proteins |
| Circular dichroism (CD) spectroscopy | Spectroscopic method estimating overall secondary structure content (percent helix/sheet) based on characteristic absorption patterns |
| Computational prediction (e.g., Chou-Fasman, GOR methods, modern deep-learning approaches) | Sequence-based prediction of likely secondary structure elements |

[Inference] Modern computational structure prediction methods have substantially advanced beyond classical statistical approaches like Chou-Fasman; specific current tools and their comparative accuracy are best verified against up-to-date bioinformatics resources rather than general biochemistry coursework.

### Comparison: Alpha Helix vs. Beta Sheet

| Property | Alpha Helix | Beta Sheet |
| --- | --- | --- |
| Hydrogen bonding pattern | Intrastrand (i to i+4) | Interstrand (between adjacent strands) |
| Overall shape | Tightly coiled cylinder | Extended, pleated planar arrangement |
| Residues per turn/repeat unit | ~3.6 residues per turn | N/A (extended conformation) |
| Common structural role | Membrane-spanning segments, coiled-coils, DNA-binding motifs | Structural cores, beta barrels, antibody domains |

**Related Topics:**

- Tertiary Structure and Protein Folding
- Fibrous vs. Globular Proteins
- Collagen Triple Helix Structure and Connective Tissue
- Protein Structure Determination Techniques (X-ray, NMR, Cryo-EM)
- Chaperone-Assisted Protein Folding
- Protein Structure Prediction and Computational Modeling