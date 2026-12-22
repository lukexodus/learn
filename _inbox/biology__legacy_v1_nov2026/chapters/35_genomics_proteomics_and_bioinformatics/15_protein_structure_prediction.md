## Protein Structure Prediction


### Overview

**Protein structure prediction** is the computational problem of determining the three-dimensional arrangement of a protein's atoms from its amino acid sequence (and, in some methods, from additional information such as evolutionary relatives, known structures, ligands or experimental restraints). A predicted structure is a **model**, a hypothesis about the native conformation, and not a measurement.

The problem matters because structure determines function, interactions and druggability, while sequence data grow far faster than experimental structures. UniProt holds hundreds of millions of sequences, and the Protein Data Bank (PDB) holds a little over 200,000 experimentally determined entries (counts grow continuously).

The 2024 Nobel Prize in Chemistry recognized this field. Demis Hassabis and John Jumper were honored for protein structure prediction (AlphaFold), and David Baker for computational protein design.

**Key Points**

- The central empirical insight is that **evolution leaves a record of structure in sequences**. Related sequences (homologs) fold similarly, and positions that touch in 3D tend to co-vary across a protein family.
- Modern accurate predictors (AlphaFold2 and successors) are **deep neural networks** trained on PDB structures. They combine a multiple sequence alignment (MSA), optional templates, and an iterative geometry-aware architecture.
- Prediction methods fall into three broad families: **template-based** (use a known homolog's structure), **template-free / ab initio** (build from physical or statistical principles), and **deep-learning co-folding** (learn the sequence-to-structure mapping end to end).
- Every prediction should come with **confidence estimates** (pLDDT, PAE, pTM/ipTM). Using a model without checking them is the most common error.
- Current tools predict mostly a **single static conformation**. They do not reliably predict dynamics, folding pathways, stability changes from point mutations, or conformational ensembles.

---

### Prerequisites

**We need these first because** every later concept (what is being predicted, how accuracy is scored, why alignments carry information) is built from them.

#### Amino acids, peptide bonds and the backbone

- A protein is a linear chain of amino acid **residues** joined by **peptide bonds**. Each residue has a backbone (N, Cα, C, O atoms) and a side chain attached to the **Cα** (alpha carbon). Cβ is the first side-chain carbon (glycine has none).
- The peptide bond has partial double-bond character, so the **ω (omega)** angle is nearly planar, almost always *trans* (about 180°). *Cis* peptide bonds occur mainly before proline.
- Backbone flexibility is concentrated in two dihedral angles per residue, **φ (phi)** (C–N–Cα–C) and **ψ (psi)** (N–Cα–C–N). Side chains add **χ (chi)** angles.
- Consecutive Cα atoms are about 3.8 Å apart (an Ångström, Å, is 0.1 nm).

#### Ramachandran plot and secondary structure

Steric clashes forbid most (φ, ψ) combinations. The allowed regions on a **Ramachandran plot** correspond to recurring local shapes called **secondary structure**:

| Element | Approximate (φ, ψ) | Geometry | Stabilized by |
| --- | --- | --- | --- |
| **α-helix** | (−57°, −47°) | 3.6 residues per turn, 1.5 Å rise per residue, pitch about 5.4 Å | Backbone C=O(i) to N–H(i+4) hydrogen bonds |
| **β-strand** | (−120°, +130°) | Extended, about 3.3 Å rise per residue | Hydrogen bonds between neighboring strands (β-sheet) |
| **Loops / coil** | Varied | Irregular connections | Mixed |

Secondary structure is assigned from 3D coordinates by algorithms such as **DSSP** (eight states, often collapsed into three: helix H, strand E, coil C).

#### Levels of protein structure

- **Primary:** the sequence.
- **Secondary:** local helices, strands, turns.
- **Tertiary:** the full fold of one chain, including packing of secondary elements into **domains** (semi-independent folding units).
- **Quaternary:** assembly of multiple chains (subunits) into a complex.

#### Anfinsen's hypothesis and Levinthal's paradox

- **Anfinsen's hypothesis** (from ribonuclease refolding experiments) states that, for many small proteins, the native structure is determined by the sequence alone and corresponds to the **thermodynamically most stable** state under physiological conditions. This is the conceptual license for predicting structure from sequence.
- **Levinthal's paradox:** the conformational space is astronomically large, yet proteins fold in milliseconds to seconds. The resolution is that folding is guided down a funnel-shaped **energy landscape**, so a random search is not needed.

**Example: why brute force fails.** Suppose each of 100 residues can take only 3 backbone conformations:

$$3^{100} \approx 5\times10^{47} \text{ conformations}$$

Sampling $10^{13}$ conformations per second would take about $5\times10^{34}$ s, versus roughly $4\times10^{17}$ s for the age of the universe. Exhaustive search is impossible, so any practical method needs strong constraints or learned guidance.

#### Experimental structure methods

| Method | Principle | Typical strengths | Typical limitations |
| --- | --- | --- | --- |
| **X-ray crystallography** | Diffraction from crystals | Atomic resolution, most PDB entries historically | Needs crystals, crystal-packing artifacts |
| **Cryo-electron microscopy (cryo-EM)** | Imaging of flash-frozen particles, 3D reconstruction | Large complexes, no crystals | Resolution varies, flexible regions blurred |
| **NMR spectroscopy** | Nuclear spin interactions in solution | Dynamics, small proteins, disordered regions | Size limit, ensemble interpretation |

These supply the training and benchmark structures, and they remain the ground truth that predictions are judged against.

#### Multiple sequence alignments and homology

- **Homologs** are sequences descended from a common ancestor. A **multiple sequence alignment (MSA)** lines up many homologs so that each column corresponds to the same structural position.
- **Sequence identity** is the fraction of aligned positions with identical residues. Structure is conserved far more than sequence: proteins with 25–30% identity can have nearly identical folds.
- A **profile** or **hidden Markov model (HMM)** summarizes an MSA as position-specific residue frequencies, enabling much more sensitive homolog detection than pairwise comparison (PSI-BLAST, HHblits, jackhmmer, MMseqs2).

#### Measuring structural difference: RMSD

Given $N$ equivalent atoms and the distance $d_i$ between atom $i$ in two superimposed structures:

$$\text{RMSD}=\sqrt{\frac{1}{N}\sum_{i=1}^{N} d_i^{2}}$$

RMSD is computed after optimal rigid-body superposition (translation and rotation, commonly via the Kabsch algorithm). Because squares are averaged, a few badly placed atoms dominate it, which motivates the other metrics presented later.

---

### The Problem Types

| Task | Input | Output |
| --- | --- | --- |
| **Secondary structure prediction** | Sequence | Helix/strand/coil label per residue |
| **Contact / distance prediction** | Sequence + MSA | Probability that residue pairs are close in 3D |
| **Tertiary structure prediction** | Sequence (+ MSA, templates) | 3D coordinates of one chain |
| **Complex (quaternary) prediction** | Several sequences | Coordinates of an assembly, interface geometry |
| **All-atom co-folding** | Sequences of proteins, nucleic acids, ligands, ions, modified residues | Coordinates of the whole assembly |
| **Structure quality assessment** | A model | Estimated accuracy (global and per residue) |
| **Inverse folding / design** | A backbone | Sequences that fold into it |

---

### A Brief Timeline

| Period | Development |
| --- | --- |
| 1960s–70s | Anfinsen's refolding experiments. Chou–Fasman residue propensities for secondary structure |
| 1990s | **CASP** (Critical Assessment of protein Structure Prediction) begins in 1994 as a blind, community benchmark. Fragment assembly (Rosetta), threading, homology modeling matured |
| 2000s | Neural-network secondary structure predictors (PSIPRED). Profile-profile alignment (HHsearch) |
| 2011–2016 | **Direct coupling analysis** and related methods turn coevolution into residue contact predictions |
| 2018 | AlphaFold (first version) wins CASP13 using deep-learning distance prediction |
| 2020 | **AlphaFold2** at CASP14 reaches accuracy that organizers considered competitive with experiment for many single-domain targets |
| 2021 | RoseTTAFold. AlphaFold2 paper and open code. **AlphaFold Protein Structure Database** launched (EMBL-EBI) |
| 2022–2023 | Database expanded to hundreds of millions of predictions. **ESMFold** predicts from a protein language model without an MSA. AlphaFold-Multimer and ColabFold broaden access |
| 2024 | **AlphaFold 3** (diffusion-based all-atom co-folding), RoseTTAFold All-Atom, Chai-1, Boltz-1. Nobel Prize in Chemistry |
| 2025 onward | Further open reproductions and extensions (for example Boltz-2, Protenix, OpenFold3). [Unverified] Tool versions, capabilities and licensing change quickly, so verify against current documentation |

---

### Secondary Structure Prediction

This is the simplest sub-problem and a good first model of how sequence encodes structure.

1. **Propensity methods (Chou–Fasman, GOR):** each amino acid has a statistical tendency toward helix, strand or coil (for example Ala, Leu, Glu favor helices, Val and Ile favor strands, Pro and Gly disfavor helices). Predictions slide a window across the sequence. Accuracy was only about 55–65% three-state accuracy ($Q_3$).
2. **Profile-based neural networks (PSIPRED, JPred):** use an MSA-derived profile as input, so evolutionary conservation patterns inform each position. Accuracy rose to roughly 80%.
3. **Deep learning (protein language model embeddings and convolutional/recurrent/transformer models):** pushes $Q_3$ into the mid-80s on typical benchmarks. [Unverified] Exact figures depend on the benchmark set and redundancy filtering.

$$Q_3=\frac{\text{number of residues with correct H/E/C label}}{\text{total residues}}\times100\%$$

**Why a ceiling exists:** secondary structure also depends on long-range tertiary context, and the same short segment can adopt different structures in different proteins (chameleon sequences).

---

### Template-Based Modeling (Homology Modeling)

If a homolog of known structure (a **template**) exists, the fold of the target can be inferred from it. This is the oldest dependable approach and remains useful, especially when a close template is available.

#### Workflow

1. **Template identification:** search structure databases with BLAST, PSI-BLAST, or profile-HMM tools (HHsearch, HHblits).
2. **Target-template alignment:** the quality of this alignment is the dominant source of error, so profile-profile and structure-aware alignments are preferred.
3. **Backbone construction:** copy coordinates for aligned residues.
4. **Loop modeling:** insertions and deletions are rebuilt by database search or conformational sampling (for example cyclic coordinate descent, kinematic closure).
5. **Side-chain placement:** choose rotamers from libraries (Dunbrack) with packing algorithms (SCWRL4, Rosetta).
6. **Refinement:** energy minimization, restrained molecular dynamics or Monte Carlo.
7. **Validation:** stereochemistry and statistical quality checks.

MODELLER builds models by satisfying **spatial restraints** derived from the alignment. SWISS-MODEL automates the pipeline. Rosetta comparative modeling combines it with its energy function.

#### How accuracy depends on sequence identity

| Target-template identity | Typical situation |
| --- | --- |
| About 50% or more | Fold and core usually accurate. Errors mainly in loops and side chains |
| About 30–50% | Fold generally correct, alignment errors begin to matter |
| About 20–30% (**twilight zone**) | Alignment becomes unreliable and models can be wrong in core regions |
| Below about 20% | Detecting a homolog at all requires remote-homology methods |

[Inference] These bands are rules of thumb. Real accuracy also depends on alignment length, structural divergence between family members, and the method used.

#### Fold recognition (threading)

When no clear homolog is detectable by sequence, **threading** asks whether the sequence is compatible with a known fold. The target is placed onto each library fold, and the match is scored using environment-aware preferences (residue burial, secondary structure agreement, pair potentials) and profile-based alignment.

---

### Template-Free and Fragment-Assembly Methods

Without a template, early methods used **fragment assembly**. Short fragments (typically 3 and 9 residues) of known structures are chosen to match the local sequence and predicted secondary structure, then assembled by **Monte Carlo** sampling of the whole chain.

A proposed move is accepted by the **Metropolis criterion**:

$$P_{\text{accept}}=\min\!\left(1,\;e^{-\Delta E/kT}\right)$$

where $\Delta E$ is the energy change and $kT$ is a temperature-like control parameter. Lower-energy moves are always accepted and higher-energy moves sometimes accepted, which lets the search escape local minima.

Typical Rosetta-style pipeline:

1. Generate fragment libraries from the sequence profile and predicted secondary structure.
2. Run many independent assembly trajectories on a simplified (centroid) representation, producing thousands of **decoys** (candidate models).
3. Add side chains and refine at all-atom level.
4. **Cluster** decoys and choose the centers of the largest, lowest-energy clusters.

I-TASSER combines threading fragments with assembly and refinement.

#### Energy functions

| Type | Idea | Example |
| --- | --- | --- |
| **Physics-based** | Sum of bonded and non-bonded terms (van der Waals, electrostatics, solvation, hydrogen bonds) | Molecular mechanics force fields (AMBER, CHARMM) |
| **Knowledge-based (statistical)** | Derive potentials from the observed distribution of features in known structures | Rosetta score terms, DOPE |
| **Hybrid** | Mix of both | Rosetta energy function |

**Boltzmann inversion** is the standard statistical-potential idea: if a feature (for example a distance $r$ between two residue types) is observed in native structures with probability $P_{\text{obs}}(r)$ and expected with $P_{\text{ref}}(r)$ in a reference state:

$$E(r)=-k_BT\,\ln\frac{P_{\text{obs}}(r)}{P_{\text{ref}}(r)}$$

Frequently observed arrangements get low (favorable) energy.

**Limits:** these methods work well for small proteins (roughly below 100–150 residues) and degrade rapidly with length, because conformational sampling and energy-function errors both grow.

---

### Coevolution: The Bridge to Deep Learning

#### The idea

If two residues contact each other in 3D, a mutation at one is often compensated by a mutation at the other to preserve the interaction. Across an MSA of a protein family, such pairs of columns **co-vary**.

**Example: a toy MSA.** Four aligned sequences, looking at two columns $i$ and $j$:

| Sequence | Column $i$ | Column $j$ |
| --- | --- | --- |
| 1 | A | K |
| 2 | A | K |
| 3 | D | E |
| 4 | D | E |

Whenever column $i$ is A, column $j$ is K, and whenever it is D, column $j$ is E. The **mutual information** (MI) between the columns, with $f_{ij}(a,b)$ the pair frequency and $f_i(a)$ the single-column frequency:

$$\text{MI}(i,j)=\sum_{a,b} f_{ij}(a,b)\,\ln\frac{f_{ij}(a,b)}{f_i(a)\,f_j(b)}$$

Here the observed pairs are (A,K) and (D,E), each with $f_{ij}=0.5$, and every single-column frequency is 0.5. The sum has two terms of $0.5\ln(0.5/0.25)$, giving $\text{MI}=\ln 2\approx0.693$ nats. If the columns were independent (all four combinations equally common), every ratio would be 1 and $\text{MI}=0$.

#### From correlation to contacts

MI alone confuses **direct** coupling with **indirect** (transitive) coupling: if A contacts B and B contacts C, then A and C also correlate. **Direct coupling analysis (DCA)** fits a global statistical model (a **Potts model**) to the MSA so that indirect correlations are explained away:

$$P(\sigma_1,\dots,\sigma_L)=\frac{1}{Z}\exp\!\Big(\sum_{i}h_i(\sigma_i)+\sum_{i<j}J_{ij}(\sigma_i,\sigma_j)\Big)$$

where $\sigma_i$ is the residue at position $i$, $h_i$ are single-site fields, $J_{ij}$ are pairwise couplings, and $Z$ is a normalizing constant. Large $J_{ij}$ values indicate probable contacts. Implementations include EVfold, plmDCA, GREMLIN and CCMpred.

#### Practical requirements

- Accuracy depends strongly on **MSA depth and diversity**. A common summary measure is the effective number of sequences, $N_{\text{eff}}$, which down-weights near-duplicate sequences (for example by clustering at 80% identity):

$$N_{\text{eff}}=\sum_{s=1}^{M}\frac{1}{m_s}$$

where $m_s$ is the number of sequences that are at least 80% identical to sequence $s$ (including itself).

- [Inference] Contact-based predictions usually need MSAs with hundreds to thousands of effective sequences to be precise for a typical protein length, and families with shallow MSAs (orphan proteins, many viral and de novo proteins) are harder.

**Contact definition:** two residues are commonly called in contact if their Cβ atoms (Cα for glycine) are within 8 Å.

**Deep learning step:** convolutional neural networks (for example RaptorX, trRosetta) took the MSA (and DCA features) and predicted a full **distance distribution** and inter-residue orientations, then used gradient-based minimization to build 3D models. This directly preceded AlphaFold.

---

### Deep Learning End-to-End: AlphaFold2

#### Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" role="img" aria-label="AlphaFold2 pipeline schematic">
<rect width="900" height="260" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">AlphaFold2-Style Prediction Pipeline (svg_diagram)</text>
<rect x="20" y="80" width="125" height="60" rx="8" fill="#e8f1fb" stroke="#444444" />
<text x="82" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Target sequence</text>
<text x="82" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">amino acid string</text>
<rect x="167" y="80" width="125" height="60" rx="8" fill="#fdf1e0" stroke="#444444" />
<text x="229" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Database search</text>
<text x="229" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">MSA and templates</text>
<rect x="314" y="80" width="125" height="60" rx="8" fill="#e9f6ec" stroke="#444444" />
<text x="376" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Embeddings</text>
<text x="376" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">MSA and pair features</text>
<rect x="461" y="80" width="125" height="60" rx="8" fill="#efe9fb" stroke="#444444" />
<text x="523" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Evoformer</text>
<text x="523" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">48 blocks</text>
<rect x="608" y="80" width="125" height="60" rx="8" fill="#fbe9e9" stroke="#444444" />
<text x="670" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Structure module</text>
<text x="670" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">IPA, 8 layers</text>
<rect x="755" y="80" width="125" height="60" rx="8" fill="#eeeeee" stroke="#444444" />
<text x="817" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Outputs</text>
<text x="817" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">xyz, pLDDT, PAE</text>
<line x1="145" y1="110" x2="165" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#ah)" />
<line x1="292" y1="110" x2="312" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#ah)" />
<line x1="439" y1="110" x2="459" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#ah)" />
<line x1="586" y1="110" x2="606" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#ah)" />
<line x1="733" y1="110" x2="753" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#ah)" />
<path d="M817,140 L817,192 L376,192 L376,142" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#ah)" />
<text x="596" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">Recycling: outputs are fed back as inputs (default 3 extra passes)</text>
<text x="450" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Schematic only. Block counts follow the published AlphaFold2 description and may differ in other implementations.</text>
</svg>

#### Inputs

- **MSA**, built from large sequence databases (UniRef90, MGnify, BFD/Uniclust30 in the original release) with jackhmmer or HHblits.
- **Templates** (optional) from structure databases, searched with HHsearch.
- **Pair features** (initially template-derived and positional encodings).

#### Evoformer: the core reasoning module

The network keeps two coupled representations and repeatedly updates both:

- An **MSA representation** with shape (number of sequences × number of residues × channels), which captures evolutionary information per sequence per position.
- A **pair representation** with shape (residues × residues × channels), which holds what the network believes about each residue pair (distance, orientation, contact).

Key operations:

| Operation | Purpose |
| --- | --- |
| **Row-wise attention with pair bias** | Lets the pair representation influence which MSA positions attend to each other |
| **Column-wise attention** | Exchanges information between sequences at the same position |
| **Outer product mean** | Converts MSA information into pair updates (coevolution-like signal) |
| **Triangle multiplicative updates** (outgoing/incoming edges) | Enforce consistency among three residues $i,j,k$: if $i$ is near $j$ and $j$ near $k$, then $i$-$k$ distance is constrained |
| **Triangle self-attention** (starting/ending node) | Same consistency idea via attention |

The triangle operations encode the geometric **triangle inequality**, $d_{ik}\le d_{ij}+d_{jk}$, as an inductive bias, making the pair representation behave like a consistent distance matrix.

#### Structure module

- Represents each residue as a **rigid frame** (a rotation and a translation), and predicts side-chain torsion angles.
- **Invariant Point Attention (IPA)** is attention that uses 3D points in the local frames and is invariant to global rotations and translations of the whole structure, which is a core symmetry of the problem.
- Iteratively refines frames over several layers, starting from a trivial initialization with all frames at the origin.

#### Recycling

The predicted structure and updated representations are fed back as additional input and the network is run again (three recycling iterations by default in the original code). This provides iterative refinement within a single prediction.

#### Training signals

| Loss component | Role |
| --- | --- |
| **FAPE** (frame-aligned point error) | Main structural loss. Measures atom position error in each residue's local frame, so it is sensitive to local geometry and chirality |
| **Distogram head** | Auxiliary prediction of binned pairwise distances (bins spanning roughly 2–22 Å) |
| **Masked MSA loss** | BERT-like objective: predict masked MSA entries, forcing the network to learn evolutionary patterns |
| **Confidence heads** | Learn to predict pLDDT and other accuracy estimates |
| **Stereochemical violation penalties** | Encourage valid bond lengths and angles |

FAPE averages (a clamped version of) the distance between predicted and true atom positions, each expressed in the frame of residue $i$:

$$\text{FAPE}=\frac{1}{N_{\text{frames}}N_{\text{atoms}}}\sum_{i,j}\min\!\Big(\big\lVert T_i^{-1}x_j-T_i^{-1,\text{true}}x_j^{\text{true}}\big\rVert,\;d_{\text{clamp}}\Big)\Big/Z$$

where $T_i$ is the frame of residue $i$, $x_j$ an atom position, $d_{\text{clamp}}$ (10 Å in the original) limits the influence of large errors, and $Z$ is a length scale.

AlphaFold2 was also trained with **self-distillation**: a first model predicted structures for many sequences without experimental structures, and high-confidence predictions were added to the training set.

#### Reported performance

At CASP14, DeepMind reported a median backbone (Cα) accuracy of about 0.96 Å RMSD at 95% residue coverage, and a median all-atom accuracy of about 1.5 Å, compared with roughly 2.8 Å backbone for the next best method. This is the origin of the statement that accuracy was often "comparable to experiment" for single-domain proteins with good MSAs.

#### Compute

Memory scales with the square of sequence length (for the pair representation) and the triangle attention scales cubically in time, so very long proteins and large complexes can exceed GPU memory. Typical prediction times range from seconds or minutes for small proteins to much longer for thousands of residues. [Unverified] Exact timings depend on GPU, implementation and MSA size.

---

### Protein Language Models and Fast Predictors

**Protein language models (pLMs)** such as ESM-2 are trained on hundreds of millions of sequences with a masked-residue objective, so their internal representations encode evolutionary and structural information without an explicit MSA.

- **ESMFold** attaches a folding head to a pLM and predicts from a **single sequence**. It is much faster than MSA-based pipelines and was used to predict hundreds of millions of metagenomic protein structures (ESM Atlas).
- **OmegaFold** and similar models follow the same single-sequence strategy.
- **Trade-off:** single-sequence predictors are typically less accurate than MSA-based AlphaFold2 where deep MSAs exist, but they can be competitive for some orphan sequences and are suited to very large-scale screening.

---

### Predicting Complexes

Many proteins function only as assemblies.

- **AlphaFold-Multimer** adapts AlphaFold2 to multiple chains, using an MSA built per chain and, where possible, a **paired MSA** (sequences from the same species or genomic neighborhood) to expose inter-chain coevolution.
- **Stoichiometry must be supplied by the user** (how many copies of each chain). The model does not decide it.
- **ColabFold** (MMseqs2-based MSA generation) greatly speeds up the search stage and made AlphaFold2 and Multimer widely accessible.
- Interface confidence is read from **ipTM** and related scores (described under confidence metrics).
- **Hard cases:** antibody-antigen pairs, weak or transient interactions, interfaces lacking coevolution signal, and large assemblies. Success rates vary with these properties.
- **Interaction screening:** running predictions for many protein pairs and filtering by interface confidence is used to propose interactions (for example proteome-scale interaction maps), but false positives and false negatives remain, so hits need experimental validation.

---

### All-Atom Co-Folding: AlphaFold 3 and Related Models

AlphaFold 3 (published 2024) extends prediction to **proteins, nucleic acids (DNA, RNA), small-molecule ligands, ions and chemically modified residues** in one framework.

#### Main architectural differences (as described in the publication)

| Feature | AlphaFold2 | AlphaFold 3 |
| --- | --- | --- |
| Trunk | Evoformer, heavy MSA processing | **Pairformer** (MSA processing reduced to a smaller module) |
| Coordinate generation | Structure module with residue frames and torsions | **Diffusion module** operating on raw atom coordinates |
| Chemical scope | Standard protein residues | Proteins, nucleic acids, ligands, ions, modified residues |
| Output | One deterministic structure | Generative: multiple samples can be drawn |

**Diffusion in one paragraph.** A diffusion model is trained on noised coordinates. During training, noise of scale $\sigma_t$ is added to true coordinates $\mathbf{x}_0$:

$$\mathbf{x}_t=\mathbf{x}_0+\sigma_t\,\boldsymbol{\epsilon},\qquad \boldsymbol{\epsilon}\sim\mathcal{N}(\mathbf{0},\mathbf{I})$$

and the network learns to predict the denoised coordinates, conditioned on the trunk's representations. At inference, the network starts from random noise and iteratively denoises to a structure. Because it works directly on atoms, it does not need special handling for each molecule type. Because it is generative, repeated sampling gives a distribution of plausible structures, and the developers added measures to limit invented structure ("hallucination") in disordered regions.

#### Reported capabilities

The developers reported improved protein-ligand pose accuracy relative to classical docking tools on the PoseBusters benchmark, and improved protein-nucleic acid and antibody-antigen predictions relative to earlier tools. [Unverified] Independent evaluations suggest performance is weaker for ligands and pockets dissimilar to training data, so generalization claims should be checked on the specific system.

#### Access and open alternatives

- AlphaFold 3 was first offered through the **AlphaFold Server** (limited, non-commercial). Code and weights were later released for academic use under restrictive terms. [Unverified] Current license terms, quotas and supported features may have changed.
- Open or more permissively licensed models in the same family include **Boltz-1** and **Boltz-2** (Boltz-2 additionally reports binding-affinity estimation), **Chai-1**, **Protenix**, **HelixFold3**, **RoseTTAFold All-Atom** and **OpenFold3**. [Unverified] Feature sets, benchmarks and licenses are version-dependent, so consult current documentation.

---

### Confidence Metrics

Never interpret a predicted structure without these.

#### pLDDT (predicted local distance difference test)

A per-residue score from 0 to 100 estimating how well the local environment of a residue agrees with the (unknown) true structure. It is a prediction of **lDDT-Cα**, which measures the fraction of local interatomic distances preserved, averaged over distance tolerances:

$$\text{lDDT}=\frac{1}{4}\sum_{t\in\{0.5,\,1,\,2,\,4\}\text{ Å}}\frac{\text{number of distances within tolerance } t}{\text{number of distances considered}}$$

Distances are considered only for pairs within an inclusion radius (about 15 Å) in the reference structure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 170" width="760" height="170" role="img" aria-label="pLDDT confidence scale">
<rect width="760" height="170" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">pLDDT Confidence Bands (svg_diagram)</text>
<rect x="80" y="55" width="300" height="40" fill="#ff7d45" stroke="#333333" />
<rect x="380" y="55" width="120" height="40" fill="#ffdb13" stroke="#333333" />
<rect x="500" y="55" width="120" height="40" fill="#65cbf3" stroke="#333333" />
<rect x="620" y="55" width="60" height="40" fill="#0053d6" stroke="#333333" />
<text x="230" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Very low</text>
<text x="440" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Low</text>
<text x="560" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Confident</text>
<text x="650" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#ffffff">Very high</text>
<text x="80" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="380" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">50</text>
<text x="500" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">70</text>
<text x="620" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">90</text>
<text x="680" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">100</text>
<text x="380" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Colors follow the convention used in the AlphaFold Protein Structure Database.</text>
</svg>

| pLDDT | Band | Typical interpretation |
| --- | --- | --- |
| Above 90 | Very high | Backbone and often side chains reliable |
| 70–90 | Confident | Backbone usually reliable, side chains less so |
| 50–70 | Low | Treat with caution |
| Below 50 | Very low | Often intrinsically disordered or unpredictable |

[Inference] Very low pLDDT frequently correlates with intrinsic disorder, but it can also reflect a lack of evolutionary information, or a region that folds only upon binding a partner.

#### PAE (predicted aligned error)

A residues × residues matrix. Entry $(i,j)$ is the expected position error (in Å) of residue $j$ if the predicted and true structures were aligned on residue $i$. It reveals **relative domain placement**:

- Low PAE between two domains means their relative orientation is confidently predicted.
- High PAE between domains with each domain having high pLDDT means each domain is probably well folded but their arrangement is uncertain (for example a flexible linker).

pLDDT is local and cannot reveal this, so both must be inspected.

#### pTM and ipTM

- **pTM** is the predicted TM-score of the whole model, a global accuracy estimate. Values above about 0.5 suggest the overall fold may be correct.
- **ipTM** (interface pTM) estimates the accuracy of the relative positions of chains in a complex.
- For AlphaFold-Multimer, models are commonly ranked by $0.8\times\text{ipTM}+0.2\times\text{pTM}$.
- A commonly quoted guideline for AlphaFold 3-style outputs: ipTM above 0.8 indicates a confident prediction, below 0.6 indicates a likely failed prediction, and 0.6–0.8 is a gray zone. [Unverified] These are heuristics that vary by system, so treat them as screening thresholds, not guarantees.
- Because ipTM is influenced by chain length and disordered regions, interface-focused scores (for example ipSAE and pDockQ-type metrics) are also used by researchers. [Unverified] Their adoption and recommended thresholds are still evolving.

#### Self-assessment by consistency

Run several seeds or models. If independent predictions agree, confidence rises. If they disagree strongly, the model may be uncertain or the protein may have multiple states.

---

### Evaluating Prediction Accuracy

| Metric | What it measures | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **RMSD** | Average atom distance after superposition | Simple, intuitive | Dominated by outliers, depends on length, penalizes domain shifts |
| **GDT_TS** (global distance test) | Mean percentage of Cα atoms within 1, 2, 4 and 8 Å of the reference | Robust to local errors | Superposition-dependent |
| **GDT_HA** (high accuracy) | Same with stricter thresholds (0.5, 1, 2, 4 Å) | Sensitive to fine accuracy |  |
| **TM-score** | Length-normalized similarity in $(0,1]$ | Length-independent, fold-level meaning | Less sensitive to local detail |
| **lDDT** | Fraction of local distances preserved | **Superposition-free**, handles multi-domain proteins and flexibility | Local focus |
| **DockQ** | Quality of a protein-protein interface | Standard for docking and complexes | Needs a reference complex |
| **MolProbity / clashscore** | Stereochemistry of a model (no reference needed) | Detects physically unrealistic models | Does not measure correctness |

**TM-score** is defined, for a target of length $L$ and aligned residue distances $d_i$, as:

$$\text{TM-score}=\frac{1}{L}\sum_{i=1}^{L_{\text{aligned}}}\frac{1}{1+\left(d_i/d_0\right)^{2}},\qquad d_0=1.24\,\sqrt[3]{L-15}-1.8$$

Scores near 0.17 correspond to random structure pairs, and scores above about 0.5 generally indicate the same fold.

**Example (worked): RMSD versus GDT_TS.** Five residues have distances 0.5, 1.0, 1.5, 3.0 and 9.0 Å after superposition.

- $\text{RMSD}=\sqrt{(0.25+1+2.25+9+81)/5}=\sqrt{18.7}\approx4.32$ Å. The single 9 Å outlier dominates.
- Within 1 Å: 2/5 = 40%. Within 2 Å: 3/5 = 60%. Within 4 Å: 4/5 = 80%. Within 8 Å: 4/5 = 80%.
- $\text{GDT\_TS}=(40+60+80+80)/4=65$.

The model is largely correct with one badly misplaced residue, which GDT_TS shows more fairly than RMSD.

**Example (worked): TM-score normalization.** For $L=100$, $d_0=1.24\sqrt[3]{85}-1.8\approx3.65$ Å. A residue at 3.65 Å contributes 0.5 to the sum, one at 1 Å contributes about 0.93, and one at 10 Å about 0.12. If 80 residues sit at 1 Å and 20 at 10 Å, the score is $(80\times0.930+20\times0.118)/100\approx0.768$.

**Benchmarks:** **CASP** is a blind biennial community assessment, and **CAMEO** provides continuous weekly evaluation on newly released PDB structures. [Unverified] The organizational and funding status of CASP editions may change, so check current announcements.

---

### Choosing an Approach

```mermaid
flowchart TD
    A["Goal: model a protein or assembly"] --> B{"Complex, ligand, nucleic acid or modified residue?"}
    B -->|Yes| C["All-atom co-folding model, for example AlphaFold 3-class tools"]
    B -->|No, single chain or protein complex| D{"Close homolog structure known, identity above about 50 percent?"}
    D -->|Yes| E["Homology modeling or AlphaFold with templates"]
    D -->|No| F{"Deep MSA available?"}
    F -->|Yes| G["AlphaFold2-type prediction, for example ColabFold"]
    F -->|No, orphan or designed protein| H["Single-sequence pLM predictor, or MSA-based with caution"]
    C --> I["Inspect pLDDT, PAE, ipTM, compare seeds"]
    E --> I
    G --> I
    H --> I
    I --> J{"Confidence adequate?"}
    J -->|Yes| K["Validate stereochemistry, use model for hypotheses"]
    J -->|No| L["Treat as uncertain, seek experimental data or alternative methods"]
```

---

### Common Software and Resources

| Tool / resource | Type | Notes |
| --- | --- | --- |
| **AlphaFold2 / AlphaFold-Multimer** | MSA + template deep learning | Open code. Widely used reference implementation |
| **ColabFold** | AlphaFold2 with MMseqs2 MSAs | Fast, accessible, notebooks and local install |
| **OpenFold** | Trainable AlphaFold2 reproduction | Open training code |
| **RoseTTAFold, RoseTTAFold2, RoseTTAFold All-Atom** | Three-track deep learning and extensions | Baker lab |
| **ESMFold, OmegaFold** | Single-sequence pLM predictors | Fast, no MSA |
| **AlphaFold 3, Boltz-1/2, Chai-1, Protenix, HelixFold3, OpenFold3** | All-atom co-folding | Licenses, access and features vary |
| **Rosetta** | Fragment assembly, comparative modeling, design | Physics and statistics based |
| **I-TASSER, QUARK** | Threading and assembly servers | Hybrid pipelines |
| **MODELLER, SWISS-MODEL** | Homology modeling | Restraint-based and automated |
| **HH-suite, MMseqs2, jackhmmer** | MSA and homology search | Core of input generation |
| **AlphaFold Protein Structure Database (EMBL-EBI)** | Precomputed predictions | Over 200 million models, version and coverage change |
| **ESM Metagenomic Atlas** | Precomputed ESMFold models | Hundreds of millions of metagenomic proteins |
| **PDB, RCSB, PDBe, PDBj** | Experimental structures | Ground truth and templates |
| **Foldseek** | Structure similarity search | Search large model databases by 3D similarity |
| **DSSP, MolProbity, ProSA, QMEAN, VoroMQA** | Assignment and quality assessment | Validation |
| **ChimeraX, PyMOL, Mol*** | Visualization | Color by pLDDT, view PAE |

*Versions, defaults and licenses change. Confirm against current documentation.*

---

### Practical Workflow

1. **Prepare the sequence.** Decide the exact construct (remove or keep signal peptides and tags deliberately). Note which regions are known or suspected to be disordered.
2. **Choose the tool** using the decision guide above (single chain vs complex, ligands, speed vs accuracy).
3. **Build the MSA** (MMseqs2, jackhmmer, HHblits) and check its depth and diversity. Shallow MSAs predict lower reliability.
4. **Predict multiple models or seeds** (commonly five models, optionally many seeds).
5. **Inspect confidence:** per-residue pLDDT, the PAE matrix, pTM and ipTM. Compare models for agreement.
6. **Handle low-confidence regions:** do not over-interpret them. For downstream use (docking, molecular replacement) trim or down-weight them.
7. **Check stereochemistry** (Ramachandran distribution, clashes, rotamers). Commonly cited quality expectations for good models are a very high Ramachandran-favored fraction (about 98% or more) and few outliers.
8. **Relax if needed** (restrained energy minimization), which fixes small clashes but does not fix wrong folds.
9. **Interpret biologically.** Ask whether the model agrees with known mutational, crosslinking, cryo-EM, SAXS or other data.
10. **Report** the tool, version, database snapshot dates, MSA settings, seeds, recycle counts and confidence values.

---

### Using Predicted Structures with Experimental Data

- **Molecular replacement in X-ray crystallography:** predicted models serve as search models. Low-confidence regions are usually trimmed, and B-factor-like confidence weighting is applied (tools such as Phenix `process_predicted_model` and CCP4 workflows address this).
- **Cryo-EM model building:** predicted chains are fitted into density maps and rebuilt.
- **NMR, SAXS, crosslinking mass spectrometry, HDX-MS:** serve as validation or as restraints for refinement.
- **Integrative modeling:** predicted components are assembled into larger complexes using experimental restraints.

A predicted structure that disagrees with experimental data should lose, not win, the argument.

---

### Limitations

| Limitation | Explanation | Consequence |
| --- | --- | --- |
| **Single conformation** | Outputs usually represent one state | Misses alternative states (open/closed, active/inactive), fold-switching, allostery |
| **Dynamics and folding** | Predicts end state, not pathway or kinetics | Cannot answer folding-rate or flexibility questions directly |
| **Disordered regions** | Appear as low-confidence spaghetti | Not a real structure. Ensemble methods or NMR are needed |
| **Shallow MSAs** | Weak evolutionary signal | Orphan, de novo, viral or fast-evolving proteins less accurate |
| **Mutation effects** | Models trained on native sequences | Point-mutation effects on stability and function are not reliably predicted by a structure prediction alone. Specialized predictors (stability, variant-effect models) are used instead |
| **Ligands, metals, cofactors, PTMs** | Absent in AlphaFold2. Present but uneven in all-atom models | Binding pockets may be wrong or missing, ligand poses need validation |
| **Complexes** | Stoichiometry must be supplied, weak interfaces are hard | Antibody-antigen and transient interactions less reliable |
| **Training-data bias** | Learned from known PDB structures and sequence databases | Reduced generalization to novel folds or chemistry, [Inference] possible memorization effects for near-duplicates |
| **Environment** | Typically ignores pH, membrane, crowding, partners unless modeled | Membrane proteins and context-dependent folds need care |
| **Side-chain and hydrogen detail** | Less accurate than backbone | Not suited for precise mechanistic or energetic claims without refinement |

**Sampling multiple states.** Researchers probe alternative conformations by subsampling or clustering the MSA, reducing MSA depth, changing seeds, or applying dropout at inference. [Inference] These strategies sometimes recover alternative states but are not systematically reliable, and the physical relevance of the sampled models must be validated.

---

### Related Task: Protein Design and Inverse Folding

Structure prediction maps **sequence to structure**. **Design** reverses the mapping.

- **Inverse folding models** (for example ProteinMPNN) take a backbone and propose sequences predicted to fold into it.
- **Generative backbone models** (for example RFdiffusion) create new backbones, often conditioned on a target such as a binding site.
- A common loop: generate backbone, design sequence, **predict the structure of the designed sequence**, and keep designs whose predictions match the intended backbone with high confidence (a self-consistency filter), then test experimentally.

Predicted-structure agreement correlates with experimental success but does not guarantee it, so wet-lab validation is required.

---

### Applications

- **Genome-scale structural annotation:** structural models for entire proteomes and metagenomes, supporting function inference through structure search (Foldseek) when sequence similarity is undetectable.
- **Structural biology acceleration:** molecular replacement, model building and validation.
- **Drug discovery:** target analysis, pocket identification, virtual screening on models. [Inference] Docking onto predicted structures is less reliable than onto experimental holo structures, especially for induced-fit sites, so results need confirmation.
- **Variant interpretation:** structural context supports interpretation of disease mutations (for example AlphaMissense uses AlphaFold-derived structural information among its inputs).
- **Protein-protein interaction discovery:** complex prediction and screening for interaction partners.
- **Protein engineering and synthetic biology:** enzyme redesign, binder and antibody design.
- **Evolutionary and comparative biology:** fold-level comparison beyond sequence-detectable homology.

---

### Python Example: Accuracy Metrics, Coevolution Signal and Confidence Summaries

The script uses only NumPy and the standard library to reproduce the worked examples: RMSD, GDT_TS, TM-score, Kabsch superposition, mutual information between alignment columns, and pLDDT band counts. It is a teaching illustration, not a substitute for validated tools (for example TM-align, LGA, lddt, DockQ).

```python
import math
from collections import Counter
import numpy as np


def rmsd_from_distances(d):
    d = np.asarray(d, dtype=float)
    return float(np.sqrt(np.mean(d ** 2)))


def gdt_ts(d, thresholds=(1, 2, 4, 8)):
    d = np.asarray(d, dtype=float)
    return float(np.mean([np.mean(d <= t) * 100 for t in thresholds]))


def tm_d0(L):
    return 1.24 * (L - 15) ** (1 / 3) - 1.8


def tm_score(d, L):
    d = np.asarray(d, dtype=float)
    d0 = tm_d0(L)
    return float(np.sum(1.0 / (1.0 + (d / d0) ** 2)) / L)


def kabsch_rmsd(P, Q):
    """RMSD after optimal rotation and translation (Kabsch algorithm)."""
    P = P - P.mean(axis=0)
    Q = Q - Q.mean(axis=0)
    H = P.T @ Q
    U, S, Vt = np.linalg.svd(H)
    d = np.sign(np.linalg.det(Vt.T @ U.T))
    D = np.diag([1.0, 1.0, d])
    R = Vt.T @ D @ U.T
    P_rot = P @ R.T
    return float(np.sqrt(((P_rot - Q) ** 2).sum(axis=1).mean()))


def mutual_information(col_i, col_j):
    n = len(col_i)
    fi, fj = Counter(col_i), Counter(col_j)
    fij = Counter(zip(col_i, col_j))
    mi = 0.0
    for (a, b), c in fij.items():
        p = c / n
        mi += p * math.log(p / ((fi[a] / n) * (fj[b] / n)))
    return mi


def plddt_bins(scores):
    bins = {"very_high (>90)": 0, "confident (70-90)": 0,
            "low (50-70)": 0, "very_low (<50)": 0}
    for s in scores:
        if s > 90:
            bins["very_high (>90)"] += 1
        elif s >= 70:
            bins["confident (70-90)"] += 1
        elif s >= 50:
            bins["low (50-70)"] += 1
        else:
            bins["very_low (<50)"] += 1
    return bins


def plddt_from_pdb(path):
    """Read per-residue pLDDT from the B-factor column of CA atoms in a predicted PDB file."""
    scores = []
    with open(path) as fh:
        for line in fh:
            if line.startswith("ATOM") and line[12:16].strip() == "CA":
                scores.append(float(line[60:66]))
    return scores


if __name__ == "__main__":
    d = [0.5, 1.0, 1.5, 3.0, 9.0]
    print("RMSD (A):", round(rmsd_from_distances(d), 3))
    print("GDT_TS:", round(gdt_ts(d), 1))

    L = 100
    dist = [1.0] * 80 + [10.0] * 20
    print("d0 (L=100):", round(tm_d0(L), 3))
    print("TM-score:", round(tm_score(dist, L), 3))

    P = np.array([[0, 0, 0], [1, 0, 0], [0, 2, 0], [0, 0, 3], [1, 1, 1]], dtype=float)
    Q = np.column_stack([-P[:, 1], P[:, 0], P[:, 2]]) + np.array([5.0, -2.0, 1.0])
    print("Kabsch RMSD after rigid motion:", round(kabsch_rmsd(P, Q), 3))

    print("MI correlated columns (nats):", round(mutual_information("AADD", "KKEE"), 3))
    print("MI independent columns (nats):", round(mutual_information("AADD", "KEKE"), 3))

    scores = [95, 92, 88, 76, 65, 55, 45, 30, 97, 91]
    print("pLDDT bins:", plddt_bins(scores))
    print("Mean pLDDT:", round(float(np.mean(scores)), 1))
```

**Output**

```text
RMSD (A): 4.324
GDT_TS: 65.0
d0 (L=100): 3.652
TM-score: 0.768
Kabsch RMSD after rigid motion: 0.0
MI correlated columns (nats): 0.693
MI independent columns (nats): 0.0
pLDDT bins: {'very_high (>90)': 4, 'confident (70-90)': 2, 'low (50-70)': 2, 'very_low (<50)': 2}
Mean pLDDT: 73.4
```

The Kabsch result is 0.0 because the second point set is the first one rotated and translated, so optimal superposition removes all difference. Note also that a mean pLDDT of 73.4 hides a bimodal profile (two very low-confidence residues), which is why per-residue inspection matters.

---

### Common Pitfalls

1. **Treating a prediction as an experimental structure.** It is a model with a confidence estimate, not a measurement.
2. **Ignoring pLDDT.** Low-confidence regions are not reliable structure and should not be used for mechanistic arguments.
3. **Reading only pLDDT and skipping PAE.** Well-folded domains can still be placed incorrectly relative to each other.
4. **Equating high confidence with biological truth.** A confident model can still be a wrong state or miss ligand-induced rearrangement.
5. **Using mean pLDDT alone.** A good average can hide disordered tails or flexible linkers.
6. **Over-trusting complexes** without checking ipTM, interface PAE and sampling consistency, and without validating the stoichiometry.
7. **Using models to predict mutation effects** from the structure alone. Stability and function changes need dedicated methods and experiments.
8. **Docking ligands into apo predictions** as if they were holo structures.
9. **Comparing with RMSD only.** Use GDT_TS, TM-score and lDDT to avoid outlier and domain-shift distortions.
10. **Ignoring MSA depth** and failing to recognize that orphan proteins are harder.
11. **Not reporting versions, database snapshots, seeds and settings,** which prevents reproduction.
12. **Over-reading relaxed side chains and hydrogen-bond networks** in low-resolution-equivalent models.
13. **Assuming one prediction represents all conformations,** especially for flexible, switching or regulated proteins.

---

### Self-Check Questions

Use these to verify understanding before advancing. Answers follow.

1. Why does Anfinsen's hypothesis justify predicting structure from sequence, and what does Levinthal's paradox say about how it must be done?
2. Roughly how long would it take to sample $3^{100}$ conformations at $10^{13}$ per second?
3. Why is homology modeling unreliable when target-template identity falls to about 20–30%?
4. Two protein domains each have pLDDT above 90, but the PAE between them is high. What does this indicate?
5. Five residues have post-superposition distances of 0.8, 1.5, 3.5, 6.0 and 12.0 Å. Compute GDT_TS.
6. Why is mutual information a poor contact predictor compared with direct coupling analysis?
7. A loop region of a model has pLDDT around 35. What may and may not be concluded?

**Answers**

1. Anfinsen's hypothesis says the native structure is encoded in the sequence (it is the lowest free-energy state for many proteins), so sequence-to-structure prediction is in principle possible. Levinthal's paradox shows that exhaustive search is impossible, so methods need guidance (funnel-shaped landscapes, evolutionary constraints, learned potentials).
2. $5\times10^{47}/10^{13}\approx5\times10^{34}$ seconds, vastly more than the age of the universe (about $4\times10^{17}$ s).
3. In the twilight zone the sequence alignment between target and template contains many errors, and the structure copied from the template then places residues incorrectly. Divergence of the actual structures also increases.
4. Each domain is probably well predicted internally, but their relative orientation is uncertain (for example a flexible linker or multiple possible arrangements).
5. Within 1 Å: 1/5 = 20%. Within 2 Å: 2/5 = 40%. Within 4 Å: 3/5 = 60%. Within 8 Å: 4/5 = 80%. $\text{GDT\_TS}=(20+40+60+80)/4=50$.
6. MI also reports indirect correlations (A contacts B, B contacts C, so A and C correlate). DCA fits a global model so that indirect effects are explained away and the remaining direct couplings better reflect true contacts.
7. The region's structure is not reliably predicted. It may be intrinsically disordered, lack evolutionary information, or fold conditionally (for example on binding). It cannot be concluded that the displayed conformation is real, and it should not support mechanistic claims.

---

### Conclusion

Protein structure prediction evolved from residue propensity tables and template copying through fragment assembly and coevolution analysis to end-to-end deep networks that integrate evolutionary and geometric reasoning. AlphaFold2 and its successors now provide models for many proteins with accuracy comparable to experiment in favorable cases, and all-atom co-folding models extend this to complexes, nucleic acids and ligands. Responsible use depends on interpreting confidence metrics (pLDDT, PAE, pTM, ipTM), knowing the limits (single conformations, disorder, shallow MSAs, ligand and mutation effects), validating against experimental data, and documenting methods and versions. Predicted structures are best treated as high-quality, testable hypotheses.

**Related Topics**

- Multiple sequence alignment and profile HMMs
- Protein language models and embeddings
- Molecular dynamics and conformational ensembles
- Protein-ligand docking and virtual screening
- Protein design, inverse folding and generative backbone models
- Intrinsically disordered proteins
- Structural bioinformatics databases and structure similarity search
- Cryo-EM model building and integrative structural modeling
- Variant effect prediction and protein stability (ΔΔG) prediction
- RNA and nucleic acid structure prediction