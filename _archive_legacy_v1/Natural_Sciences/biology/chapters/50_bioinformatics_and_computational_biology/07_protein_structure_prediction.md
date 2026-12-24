## Protein Structure Prediction


### Overview

Protein structure prediction is the computational task of determining a protein's three-dimensional structure from its amino acid sequence. This problem is central to computational biology because a protein's function is largely determined by its folded shape, and experimental structure determination (X-ray crystallography, NMR, cryo-EM) is slow, expensive, and not always feasible.

### The Levels of Protein Structure

- **Primary structure**: linear sequence of amino acids linked by peptide bonds
- **Secondary structure**: local folding patterns such as $\alpha$-helices and $\beta$-sheets, stabilized by hydrogen bonds along the backbone
- **Tertiary structure**: overall 3D shape of a single polypeptide chain, driven by hydrophobic collapse, disulfide bonds, and side-chain packing
- **Quaternary structure**: assembly of multiple polypeptide chains (subunits) into a functional complex

### The Protein Folding Problem

**Key Points**

- Anfinsen's dogma states that a protein's native structure is determined solely by its amino acid sequence, given the correct physiological conditions.
- Levinthal's paradox highlights the computational challenge: the number of possible conformations for even a small protein is astronomically large, yet real proteins fold in microseconds to seconds, implying folding is guided by an energy landscape rather than exhaustive search.
- The prediction problem is to map:

$$\text{sequence } S = (a_1, a_2, \dots, a_n) \rightarrow \text{3D coordinates } \{x_i, y_i, z_i\}_{i=1}^{n}$$

### Traditional Computational Approaches

#### 1. Homology (Comparative) Modeling

Uses a known structure of a homologous protein (a template) as a scaffold.

- Identify template via sequence alignment (e.g., BLAST, HHblits) against structures in the Protein Data Bank (PDB)
- Align target sequence to template structure
- Build backbone coordinates from template, then model side chains and loops
- Refine with energy minimization
- Accuracy depends heavily on sequence identity to template: >50% identity generally yields high-quality models; below ~30% ("twilight zone") results degrade sharply

#### 2. Threading (Fold Recognition)

Used when no close homolog exists but the target may adopt a known fold.

- Sequence is "threaded" through a library of known folds
- A scoring function (statistical potential) evaluates compatibility between sequence and each candidate fold
- Best-scoring fold is selected as the structural template

#### 3. Ab Initio (De Novo) Prediction

Predicts structure from physical principles alone, without a template, used when no homologous structure exists.

- Relies on a force field/energy function combining bonded terms (bond lengths, angles, torsions) and non-bonded terms (van der Waals, electrostatics, solvation)
- Searches conformational space via molecular dynamics, Monte Carlo sampling, or fragment assembly (e.g., Rosetta's fragment-based approach)
- Computationally expensive; historically limited to small proteins (<150 residues)

### The Deep Learning Revolution

#### AlphaFold2 (DeepMind, 2020)

AlphaFold2 achieved unprecedented accuracy in CASP14 (Critical Assessment of Structure Prediction), effectively solving the single-chain structure prediction problem for many protein families. [Inference: exact accuracy figures and claims of the problem being "solved" are widely cited but nuanced — performance is lower for shallow multiple sequence alignments, disordered regions, and novel folds without evolutionary information.]

**Architecture components:**

1. **Input featurization**
   - Multiple Sequence Alignment (MSA): homologous sequences searched from large databases, providing co-evolutionary signal
   - Template search: optional structural templates from PDB
2. **Evoformer block** (core innovation)
   - Processes MSA representation and pairwise residue-residue representation jointly
   - Uses attention mechanisms (row-wise and column-wise self-attention over the MSA) to exchange information between sequence and pair representations
   - Iterated 48 times, progressively refining evolutionary and geometric signals
3. **Structure module**
   - Converts the final representation directly into 3D atomic coordinates using an "Invariant Point Attention" (IPA) mechanism
   - Operates in a rotation/translation-equivariant frame per residue (each residue treated as a local reference frame)
   - Outputs backbone and side-chain torsion angles
4. **Recycling**
   - The entire network output is fed back as input for additional refinement passes
5. **Confidence metrics**
   - **pLDDT** (predicted Local Distance Difference Test): per-residue confidence score, 0–100
   - **PAE** (Predicted Aligned Error): confidence in relative position/orientation between residue pairs, useful for assessing domain-domain and multi-chain accuracy

```mermaid
flowchart TD
    A[Input Sequence] --> B[MSA Search]
    A --> C[Template Search]
    B --> D[Evoformer Block x48]
    C --> D
    D --> E[Pair Representation]
    D --> F[MSA Representation]
    E --> G[Structure Module]
    F --> G
    G --> H[Invariant Point Attention]
    H --> I[3D Coordinates]
    I --> J{Recycle}
    J -->|Refine| D
    J -->|Final| K[Predicted Structure + pLDDT/PAE]
```

#### Notable Successors and Alternatives

- **AlphaFold-Multimer**: extension for predicting protein-protein complex structures
- **RoseTTAFold** (Baker Lab): independently developed three-track neural network (sequence, distance, coordinate tracks) with comparable accuracy, fully open-source
- **ESMFold** (Meta AI): uses a large protein language model (ESM-2) instead of MSA search, enabling much faster single-sequence prediction at some accuracy cost, especially useful for orphan proteins lacking homologs
- **OpenFold**: open-source, trainable reimplementation of AlphaFold2's architecture

[Unverified: specific benchmark numbers and relative rankings between these tools change frequently as new versions are released; consult current CASP results and tool documentation for up-to-date comparisons.]

### Evaluation Metrics

- **RMSD (Root Mean Square Deviation)**: measures average atomic displacement between predicted and true structures after optimal superposition

$$\text{RMSD} = \sqrt{\frac{1}{n}\sum_{i=1}^{n} \lVert \mathbf{r}_i^{pred} - \mathbf{r}_i^{true} \rVert^2}$$

- **GDT-TS (Global Distance Test - Total Score)**: fraction of residues within distance thresholds (1, 2, 4, 8 Å) after superposition; used as the primary CASP ranking metric, more robust to local outliers than RMSD
- **TM-score**: length-independent structural similarity score, ranges 0–1, with >0.5 generally indicating the same fold

### Practical Example: Using AlphaFold2 (ColabFold)

```python
# Simplified conceptual workflow using ColabFold (MMseqs2-based MSA + AlphaFold2)
from colabfold.batch import get_queries, run
from colabfold.download import download_alphafold_params

queries, is_complex = get_queries("input_sequence.fasta")
download_alphafold_params(model_type="AlphaFold2-ptm")

run(
    queries=queries,
    result_dir="output/",
    use_templates=True,
    num_recycles=3,
    model_type="AlphaFold2-ptm"
)
# Output includes .pdb structure files and per-residue pLDDT scores
```

**Output**

- `.pdb` files containing predicted atomic coordinates
- pLDDT scores embedded in the B-factor column for visualization (e.g., in PyMOL or ChimeraX)
- PAE matrix as a heatmap, indicating pairwise positional confidence

### Structure Visualization (Conceptual Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Confidence-Colored Structure Model (svg_diagram)</text>
<path d="M 60 220 Q 120 100 200 150 Q 260 190 320 100 Q 380 40 440 120 Q 500 180 560 140" stroke="#1a9850" stroke-width="8" fill="none" stroke-linecap="round" />
<path d="M 60 220 Q 120 100 200 150" stroke="#0050a0" stroke-width="8" fill="none" stroke-linecap="round" />
<path d="M 440 120 Q 500 180 560 140" stroke="#d73027" stroke-width="8" fill="none" stroke-linecap="round" />
<text x="60" y="250" font-size="12" fill="#0050a0">Very High (pLDDT &gt; 90)</text>
<text x="240" y="250" font-size="12" fill="#1a9850">Confident (70-90)</text>
<text x="440" y="250" font-size="12" fill="#d73027">Low (&lt; 50)</text>
<text x="320" y="280" text-anchor="middle" font-size="11" fill="#555">Color reflects per-residue prediction confidence, not chemical property</text>
</svg>

### Limitations and Open Challenges

- **Disordered regions**: intrinsically disordered proteins lack a single fixed structure; current predictors output low-confidence regions rather than meaningful ensembles
- **Conformational dynamics**: most methods predict a single static structure, not the ensemble of conformations a protein may adopt (relevant to allostery and function)
- **Novel folds and orphan proteins**: performance degrades for sequences with few or no evolutionary relatives (shallow MSA)
- **Protein-ligand and protein-protein interactions**: predicting complexes, especially with small molecules, remains less mature than single-chain prediction, though tools like AlphaFold3 and RoseTTAFold All-Atom target this gap [Unverified: capabilities and accuracy of the newest multi-modal structure prediction tools are an active research area and specific claims should be checked against current literature]
- **Mutational effects**: predicting how point mutations affect structure/stability is not a primary strength of models trained mainly on wild-type sequences

### Applications

- Drug discovery: structure-based virtual screening and binding site identification
- Enzyme engineering: rational design of active sites
- Understanding disease mechanisms: structural basis of pathogenic mutations
- Vaccine design: structure-based antigen design

**Related Topics**

- Multiple Sequence Alignment and Co-evolution Analysis
- Molecular Dynamics Simulation
- Protein-Protein Docking
- Protein Language Models (ESM, ProtBERT)
- CASP (Critical Assessment of Structure Prediction) Methodology
- Cryo-EM Structure Determination
- Intrinsically Disordered Protein Analysis
- Structure-Based Drug Design