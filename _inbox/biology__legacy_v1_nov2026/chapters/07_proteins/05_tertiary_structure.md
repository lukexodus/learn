## Tertiary Structure


### Overview

**Tertiary structure** is the complete three-dimensional arrangement of all atoms in a single polypeptide chain, produced when secondary structure elements (α-helices, β-strands, turns, and loops), together with the side chains and any covalent cross-links, fold into a compact, specific global shape. Where secondary structure describes local backbone patterns stabilized by backbone hydrogen bonds, tertiary structure is dominated by interactions between **side chains** and between side chains and solvent, and it brings together residues that are distant in the primary sequence. The tertiary structure creates the binding pockets, catalytic sites, interaction surfaces, and allosteric networks that define protein function.

Two prerequisite concepts are worth restating briefly. **Secondary structure** refers to regular local backbone conformations (α-helices, β-sheets, turns) stabilized by N–H···O=C hydrogen bonds. **Primary structure** is the linear sequence of amino acid residues from N-terminus to C-terminus, including covalent cross-links such as disulfide bonds. Anfinsen's experiments on ribonuclease A showed that, for many proteins, the amino acid sequence contains the information needed to specify the native tertiary structure, which is generally the thermodynamically most stable conformation under physiological conditions. Some proteins need chaperones, cofactors, or covalent modifications, and some are intrinsically disordered, so this principle does not apply universally.

### Defining Features

- **Compactness:** Globular proteins are densely packed, with a packing density (the fraction of volume occupied by atoms' van der Waals volumes) of about 0.70 to 0.78, comparable to crystals of small organic molecules and higher than that of liquids.
- **Size scaling:** The radius of gyration of compact globular proteins scales approximately as $R_g \approx 2.2\,N^{0.38}\ \text{Å}$, where $N$ is the number of residues. This is an empirical relationship, and the exact coefficients differ among datasets.
- **Hydrophobic core and polar surface:** Nonpolar side chains are predominantly buried in the interior, while charged and polar side chains are predominantly exposed to solvent.
- **Unique native state:** Under native conditions the protein populates a well-defined ensemble of closely related conformations, rather than a single rigid structure. Dynamics are essential for function.
- **Domains:** Larger chains are frequently organized into semi-independent folding units called domains.
- **Stability is marginal:** The free energy difference between the folded and unfolded states of a typical small protein is only about $20$ to $60\ \text{kJ/mol}$ ($5$ to $15\ \text{kcal/mol}$), equivalent to a few weak interactions, despite thousands of individual interactions contributing.

### Forces That Stabilize Tertiary Structure

| Interaction | Residues or groups involved | Approximate strength | Role |
| --- | --- | --- | --- |
| Hydrophobic effect | Ala, Val, Leu, Ile, Met, Phe, Trp, Pro | Entropic; about $0.1$ to $0.15\ \text{kcal/mol}$ per $\text{Å}^2$ of buried nonpolar surface (estimates vary) | Principal driving force for collapse and core formation |
| van der Waals (London dispersion) | All atoms, especially in tightly packed cores | Individually weak ($\sim 0.5$ to $1\ \text{kJ/mol}$ per contact), collectively large | Specific close packing and shape complementarity |
| Hydrogen bonds | Backbone and polar side chains (Ser, Thr, Tyr, Asn, Gln, His, Lys, Arg, Asp, Glu, Trp) | About $2$ to $20\ \text{kJ/mol}$ depending on environment | Specificity and satisfaction of buried polar groups |
| Ionic interactions (salt bridges) | Lys, Arg, His with Asp, Glu | Highly variable; a few kJ/mol on the surface, potentially larger when buried | Local stabilization, specificity; often modest net contribution |
| Cation–π and π–π interactions | Lys/Arg with Phe/Tyr/Trp; aromatic stacking | A few kJ/mol up to about $20\ \text{kJ/mol}$ | Packing and recognition |
| Disulfide bonds (covalent) | Cys–Cys | About $200$ to $250\ \text{kJ/mol}$ bond energy; stabilization of the folded state typically a few to about $15\ \text{kJ/mol}$ per bond | Cross-link stabilization, common in secreted and extracellular proteins |
| Metal coordination | His, Cys, Asp, Glu, Met | Variable | Structural zinc, iron–sulfur clusters, calcium sites |
| Other covalent cross-links | Lys–Lys (lysyl oxidase), isopeptide bonds | Strong | Extracellular matrix, bacterial pili |

#### The Hydrophobic Effect

When nonpolar groups are exposed to water, water molecules reorganize around them into more ordered arrangements, which reduces the entropy of the solvent. Burying nonpolar groups releases these ordered waters and increases the entropy of the solvent. The favorable solvent entropy gain is the dominant driving force for folding in most proteins, and the free energy change on transferring a nonpolar side chain from water to a nonpolar environment correlates roughly with the surface area removed from contact with water.

The overall folding free energy has several terms:

$$\Delta G_{\text{fold}} = \Delta H - T\Delta S$$

where $\Delta S$ includes a large unfavorable conformational entropy term (about $-T\Delta S_{\text{conf}} > 0$, because the chain loses freedom) that is offset by the favorable solvent entropy term and favorable enthalpic contributions from packing and hydrogen bonding. The net $\Delta G_{\text{fold}}$ is small and negative at physiological temperature for a stable protein, and the heat capacity change on folding, $\Delta C_p$, is large and negative, which gives the stability curve a parabolic dependence on temperature (and explains cold denaturation in some proteins).

$$\Delta G(T) = \Delta H_m\left(1 - \frac{T}{T_m}\right) + \Delta C_p\left(T - T_m - T\ln\frac{T}{T_m}\right)$$

Here $T_m$ is the melting temperature (the midpoint of thermal unfolding, where $\Delta G = 0$) and $\Delta H_m$ is the enthalpy change at $T_m$ (this is the Gibbs–Helmholtz form with constant $\Delta C_p$).

#### Packing and Core Design

- **Core residues:** The interior is enriched in Leu, Ile, Val, Phe, Met, and Ala, with Trp and Tyr often partially buried.
- **Tight packing:** Core side chains interlock like a jigsaw puzzle, rather than fit in a fluid-like arrangement. Cavities and overpacking destabilize the fold. Mutations such as Leu→Ala in the core typically destabilize by about $2$ to $5\ \text{kcal/mol}$ (variable).
- **Buried polar groups:** When buried, polar groups usually form hydrogen bonds to satisfy their donor and acceptor potential. Unsatisfied buried polar groups are strongly destabilizing.
- **Surface residues:** Surfaces are enriched in Lys, Arg, Glu, Asp, Gln, Asn, Ser, and Thr. Surface mutations are more often tolerated, but surface properties control solubility, aggregation, and interactions.
- **Solvent-accessible surface area (SASA):** The area of a protein accessible to a spherical probe (often radius $1.4\ \text{Å}$, approximating water) is used to estimate burial. Residue relative accessibility below about 20–25% is conventionally called buried.

### Levels of Organization Within Tertiary Structure

```mermaid
flowchart TD
    A["Polypeptide chain (primary structure)"] --> B["Secondary structure elements: helices, strands, turns"]
    B --> C["Supersecondary motifs: helix-turn-helix, beta-alpha-beta, Greek key"]
    C --> D["Domains: independently folding units"]
    D --> E["Tertiary structure: full fold of one chain"]
    E --> F["Quaternary structure: assembly of multiple chains"]
    A --> G["Hydrophobic collapse, side chain packing, disulfides, metal binding"]
    G --> E
```

#### Supersecondary Structures (Motifs)

Recurring combinations of a few secondary structure elements form building blocks of folds.

| Motif | Description | Example |
| --- | --- | --- |
| Helix–turn–helix | Two helices connected by a short turn; one serves as a DNA recognition helix | λ repressor, Cro |
| β–α–β | Two parallel strands connected by an α-helical crossover | Rossmann fold, TIM barrel |
| β-hairpin | Two antiparallel strands joined by a tight turn | WW domain |
| Greek key | Antiparallel strands connected in a meander-like topology | Immunoglobulin-like β-sandwiches |
| EF-hand | Helix–loop–helix binding $\text{Ca}^{2+}$ | Calmodulin |
| Four-helix bundle | Four helices packed in a roughly parallel or antiparallel arrangement | Ferritin, cytochrome b562 |

#### Domains

A **domain** is a compact, semi-independent structural unit, typically about 50 to 300 residues, that often folds independently and may carry out a specific function. Domains are the basic units of protein evolution, often being shuffled and recombined in different proteins. Chains may contain one domain or many, and domains are connected by flexible linkers or by extensive interfaces.

- **Multi-domain proteins:** For example, many kinases pair a catalytic domain with SH2 or SH3 regulatory domains, and immunoglobulins contain repeated Ig domains.
- **Domain swapping:** Segments or domains can exchange between two identical chains, forming intertwined dimers, which links tertiary and quaternary structure.
- **Interdomain interfaces and hinges:** Relative domain motions, often at hinge regions, provide the basis for enzyme catalysis, induced fit, and allostery (for example, hexokinase closes around glucose).

### Protein Fold Classification

Structures are categorized in hierarchical databases according to secondary structure content, topology, and evolutionary relationships.

| Database | Hierarchy |
| --- | --- |
| **CATH** | Class, Architecture, Topology (fold), Homologous superfamily |
| **SCOP / SCOP2** | Class, Fold, Superfamily, Family |
| **ECOD** | Evolutionary classification: Architecture, X-group, H-group, T-group, F-group |

#### Structural Classes

| Class | Description | Example |
| --- | --- | --- |
| All-α | Predominantly helices | Globins, four-helix bundles |
| All-β | Predominantly strands | Immunoglobulins, β-barrels (GFP, porins) |
| α/β | Alternating, mostly parallel strands and helices | TIM barrel, Rossmann fold, flavodoxin |
| α+β | Segregated helices and sheets | Lysozyme, ferredoxin-like folds |
| Small, irregular, or membrane | Stabilized by metals or disulfides, or lipid-embedded | Zinc fingers, β-barrel and α-helical membrane proteins |

#### Important Folds

- **Globin fold:** Eight α-helices (A through H) forming a pocket for heme. Myoglobin was the first protein structure solved by X-ray crystallography (Kendrew, 1958).
- **TIM (triosephosphate isomerase) barrel:** Eight parallel β-strands forming a barrel surrounded by eight helices, one of the most common enzyme folds.
- **Rossmann fold:** Alternating β–α–β units forming a parallel sheet that binds nucleotides (NAD(P)H, FAD).
- **Immunoglobulin fold:** A β-sandwich of two sheets with a Greek-key topology, usually with a conserved disulfide.
- **β-propeller:** Repeating four-stranded blades arranged radially around a central axis.
- **Ferredoxin-like fold:** βαββαβ topology.
- **Green fluorescent protein (GFP) β-barrel:** Eleven strands enclosing a central helix carrying the chromophore.
- **Leucine-rich repeat solenoid:** Curved repeats forming a horseshoe.

The total number of distinct folds is limited compared to the number of proteins. [Inference] The number of distinct topologies in nature is probably on the order of a few thousand, but estimates depend on the classification scheme and are still debated. Different sequences, often with low identity, can share the same fold, and some folds are very common ("superfolds").

### Protein Folding: How Tertiary Structure Forms

#### Levinthal's Paradox

A 100-residue chain with only 3 conformations per residue would have $3^{100} \approx 5 \times 10^{47}$ possible conformations. If sampled sequentially at $10^{13}$ per second, the search would take far longer than the age of the universe, yet proteins fold in milliseconds to seconds. Therefore, folding must follow guided pathways or a biased energy landscape rather than random search.

#### Energy Landscape and Folding Funnel

The modern view describes folding as movement down a **funnel-shaped energy landscape**, in which the number of accessible conformations narrows as the native state is approached. The landscape can be rough, with local minima corresponding to kinetically trapped or misfolded intermediates.

```mermaid
flowchart TD
    U["Unfolded ensemble: high entropy, high energy"] --> HC["Hydrophobic collapse: compact, partly structured"]
    HC --> MG["Molten globule: native-like secondary structure, fluctuating tertiary contacts"]
    MG --> TS["Transition state: partial native-like nucleus"]
    TS --> N["Native state: unique, compact, functional"]
    MG --> M["Misfolded or kinetically trapped intermediates"]
    M --> A["Aggregation: amyloid or amorphous"]
    M -->|"chaperones, unfolding, refolding"| U
```

#### Folding Models

| Model | Idea |
| --- | --- |
| Framework (diffusion–collision) | Secondary structure forms first, then elements assemble |
| Hydrophobic collapse | Rapid collapse driven by the hydrophobic effect, followed by rearrangement |
| Nucleation–condensation | A diffuse nucleus of secondary and tertiary contacts forms in the transition state and then condenses |
| Funnel (landscape) | Statistical description encompassing multiple pathways |

Real proteins use mixtures of these mechanisms, and which dominates depends on the protein and conditions.

#### Kinetic Models

Many small single-domain proteins fold in a **two-state** manner, with no populated intermediates:

$$U \underset{k_u}{\overset{k_f}{\rightleftharpoons}} N$$

The equilibrium constant is $K = k_f/k_u = [N]/[U]$ and the stability is:

$$\Delta G_{\text{fold}}^{\circ} = -RT \ln K$$

Larger proteins and multi-domain proteins commonly show populated intermediates ($U \rightleftharpoons I \rightleftharpoons N$). Folding rates of small two-state proteins correlate with **relative contact order** (the average sequence separation of residues in contact, divided by the chain length): proteins dominated by local contacts fold faster than those with many long-range contacts.

#### Chevron Plots and Denaturant Studies

The dependence of the observed folding and unfolding rates on denaturant concentration (urea or guanidinium chloride) forms a V-shaped "chevron" plot. A commonly used linear extrapolation model for equilibrium denaturation is:

$$\Delta G([D]) = \Delta G_{\text{H}_2\text{O}} - m[D]$$

where $[D]$ is the denaturant concentration, $\Delta G_{\text{H}_2\text{O}}$ is the free energy of unfolding in the absence of denaturant, and $m$ is a parameter related to the change in solvent-accessible surface area upon unfolding. At the midpoint, $[D]_{1/2} = \Delta G_{\text{H}_2\text{O}}/m$. The linear extrapolation is an empirical approximation that does not hold for every protein.

#### Molten Globule and Intermediates

The **molten globule** is a compact state with substantial native-like secondary structure but fluctuating, loosely packed side chains and a poorly defined tertiary structure. It has been observed as an equilibrium state for some proteins (for example, α-lactalbumin at low pH) and as a kinetic intermediate for others. Its exact structural characterization varies among systems.

#### Cellular Assistance

- **Molecular chaperones:** Hsp70 (DnaK) binds exposed hydrophobic segments and prevents aggregation using ATP-driven cycles. Chaperonins (GroEL/GroES in bacteria, TRiC/CCT in eukaryotes) provide an enclosed cavity for folding. Hsp90 assists late folding and maturation of many signaling proteins. Trigger factor acts co-translationally on bacterial nascent chains.
- **Foldases:** Protein disulfide isomerase (PDI) catalyzes disulfide formation and shuffling in the endoplasmic reticulum, and peptidyl-prolyl cis–trans isomerases (cyclophilins, FKBPs, parvulins) catalyze proline isomerization.
- **Co-translational folding:** Domains can begin to fold as they emerge from the ribosome exit tunnel, and translation rate can influence folding outcomes.
- **Quality control:** Misfolded proteins are targeted for degradation by the ubiquitin–proteasome system or autophagy, and the unfolded protein response senses ER stress.

### Disulfide Bonds and Redox Environment

- **Formation:** Two cysteine thiols are oxidized to a disulfide (cystine): $2\,\text{R-SH} \rightarrow \text{R-S-S-R} + 2\,\text{H}^+ + 2\,e^-$.
- **Location:** Disulfide bonds are abundant in secreted and extracellular proteins and in the endoplasmic reticulum, which is an oxidizing environment. The cytosol is reducing (high glutathione, thioredoxin systems), so stable structural disulfides are uncommon there.
- **Mispairing risk:** Proteins with many cysteines can form non-native disulfides, and PDI helps by catalyzing reshuffling.
- **Effect on stability:** Disulfide cross-links reduce the entropy of the unfolded state, thereby stabilizing the folded state.
- **Examples:** Ribonuclease A (four disulfides), insulin (three, including two interchain), lysozyme (four), and antibodies (intrachain disulfides in each domain, plus interchain bonds).

### Metal Ions, Cofactors, and Prosthetic Groups

Many tertiary structures depend on bound non-protein components.

| Component | Role in tertiary structure | Example |
| --- | --- | --- |
| $\text{Zn}^{2+}$ | Structural cross-link coordinated by Cys/His | Zinc fingers; alcohol dehydrogenase |
| $\text{Ca}^{2+}$ | Stabilizes loops and domains | Calmodulin, subtilisin |
| Heme | Hydrophobic pocket with an axial His ligand | Myoglobin, cytochromes |
| Iron–sulfur clusters | Coordinated by Cys | Ferredoxins |
| Flavins, NAD(P) | Bound in Rossmann-type folds | Dehydrogenases |

Removal of structural metals or cofactors (apo forms) can lower stability or alter the fold.

### Membrane Protein Tertiary Structure

Membrane proteins fold within or across the lipid bilayer, and their tertiary structures reflect the nonpolar environment.

- **α-Helical bundles:** Transmembrane helices of about 20 residues (spanning roughly $30\ \text{Å}$) satisfy backbone hydrogen bonds internally. Examples include G protein-coupled receptors (seven helices), ion channels, and transporters.
- **β-Barrels:** Found in the outer membranes of Gram-negative bacteria, mitochondria, and chloroplasts, with polar interiors that form pores (for example, porins) and nonpolar exteriors facing lipid.
- **Inverted polarity:** The exterior of a membrane protein is hydrophobic, and the interior or channel lining can be polar, opposite to soluble globular proteins.
- **Aromatic belts:** Trp and Tyr residues are enriched at the lipid–water interface, and charged residues (positive-inside rule in bacteria) influence topology.
- **Experimental challenges:** Membrane proteins are difficult to express, purify, and crystallize, so they are underrepresented in structure databases relative to their abundance in genomes. Lipidic cubic phase crystallization, nanodiscs, and cryo-EM have improved coverage.

### Intrinsically Disordered Regions and Dynamics

- **Intrinsically disordered proteins (IDPs) and regions (IDRs):** These lack a single stable tertiary structure under physiological conditions, yet they perform essential functions in signaling, regulation, and assembly. They are enriched in polar and charged residues and depleted in bulky hydrophobic residues. Some fold upon binding to their partners.
- **Conformational ensembles:** Even folded proteins sample multiple conformations on timescales from picoseconds (side chain motion) to milliseconds and beyond (domain motions, loop opening). Dynamics underlie allostery, catalysis, and ligand binding.
- **Conformational selection vs. induced fit:** Two limiting models describe how ligand binding relates to conformational change, and real systems may show features of both.
- **Fold-switching (metamorphic) proteins:** Some sequences interconvert between distinct folds (for example, lymphotactin and KaiB).

### Experimental Determination of Tertiary Structure

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| X-ray crystallography | Diffraction from protein crystals yields electron density maps | Atomic resolution, large and small proteins; most PDB entries | Requires crystals; crystal packing effects; phase problem |
| NMR spectroscopy | Nuclear spin interactions (NOEs, chemical shifts, residual dipolar couplings) | Solution state; dynamics; weak interactions | Size limit (typically below about $50$ kDa without special labeling) |
| Cryo-electron microscopy | Electron imaging of vitrified particles, followed by 3D reconstruction | Large complexes, membrane proteins, no crystals needed | Needs sufficient particle size and homogeneity; resolution varies |
| Small-angle X-ray scattering (SAXS) | Scattering by particles in solution | Overall shape, flexibility, in solution | Low resolution |
| Hydrogen–deuterium exchange MS | Rates of amide exchange | Dynamics, folding, interfaces | Peptide-level resolution |
| Cross-linking mass spectrometry | Chemical cross-linkers produce distance restraints | Architecture of complexes | Sparse restraints |
| FRET, EPR (DEER) | Distance measurements between labels | Conformational changes | Requires labeling |

**Resolution and quality metrics:** In crystallography, resolution is the smallest spacing resolved; roughly, better than $\sim 1.5\ \text{Å}$ is very high, $\sim 2$ to $3\ \text{Å}$ is typical, and worse than $\sim 3.5\ \text{Å}$ limits side chain detail. The R-factor and $R_{\text{free}}$ report agreement between the model and the data, with $R_{\text{free}}$ computed from a withheld test set, and validation tools such as MolProbity assess geometry and clashes.

**Structure file format:** Atomic coordinates are deposited in the Protein Data Bank (PDB) in PDB or mmCIF format. An atom record contains the atom name, residue name, chain, residue number, $x, y, z$ coordinates in ångströms, occupancy, and B-factor (a measure of positional uncertainty or mobility).

### Computational Structure Prediction

- **Homology (comparative) modeling:** A target is modeled using the structure of a related protein as a template (for example, SWISS-MODEL, MODELLER). It is reliable when sequence identity is high (above about 30 to 40%) and less reliable in the twilight zone.
- **Threading (fold recognition):** The sequence is fitted to a library of known folds.
- **Fragment assembly (ab initio):** Methods such as Rosetta assemble structures from short fragments guided by an energy function.
- **Coevolution and deep learning:** Residue pairs that mutate in a correlated way across homologs tend to be in contact. Deep learning systems such as AlphaFold2 and RoseTTAFold use multiple sequence alignments and neural networks to predict the 3D coordinates and confidence estimates (for example, pLDDT per residue and predicted aligned error between residues). Their accuracy for many single-domain proteins is close to that of experimental structures, and the AlphaFold Protein Structure Database provides predictions across many proteomes.
- **Limitations:** Prediction accuracy is lower for intrinsically disordered regions, orphan proteins with few homologs, alternative conformational states, the effects of point mutations on stability, and ligand-bound or cofactor-dependent conformations. Predicted models should be interpreted using the reported confidence measures.
- **Molecular dynamics (MD):** Physics-based simulation with force fields (for example, AMBER, CHARMM) explores flexibility and folding of small proteins, but is limited by timescale and force-field accuracy.

### Structure Quality and Analysis Metrics

**Root-mean-square deviation (RMSD)** quantifies the average distance between corresponding atoms (often $\text{C}_\alpha$) in two superimposed structures:

$$\text{RMSD} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} \left\lVert \mathbf{r}_i^{A} - \mathbf{r}_i^{B} \right\rVert^2}$$

**Radius of gyration** describes compactness:

$$R_g = \sqrt{\frac{\sum_i m_i \left\lVert \mathbf{r}_i - \mathbf{r}_{\text{cm}} \right\rVert^2}{\sum_i m_i}}$$

Other measures include TM-score (a length-normalized score for fold similarity, with values above about 0.5 usually indicating the same fold), GDT_TS (global distance test), and contact maps. RMSD is sensitive to length and to flexible regions, so TM-score and GDT are often preferred for comparing models of different sizes.

### Tertiary Structure and Function

- **Enzyme active sites:** Residues distant in sequence converge in 3D space to form catalytic sites (for example, the Ser–His–Asp catalytic triad of serine proteases, formed from residues 57, 102, and 195 in chymotrypsin numbering).
- **Binding pockets:** Shape and chemical complementarity create ligand specificity, for example the heme pocket in myoglobin and the nucleotide-binding pocket in kinases.
- **Allostery:** A conformational change at one site is communicated through the tertiary structure to another distant site, as in hemoglobin (quaternary effects) and many regulatory enzymes.
- **Structure–activity relationships in drug design:** Structure-based drug design uses the 3D structure of a target to design ligands, for example HIV protease inhibitors and kinase inhibitors.
- **Evolutionary conservation:** Tertiary structure is generally more conserved than sequence, so homologous proteins with low sequence identity can share very similar folds.

### Disease Associated with Tertiary Structure

| Condition | Structural mechanism |
| --- | --- |
| Cystic fibrosis (ΔF508 CFTR) | Deletion of Phe508 impairs domain folding and assembly, causing ER retention and degradation |
| Sickle-cell disease | Glu6→Val creates a surface hydrophobic patch that promotes polymerization of deoxyhemoglobin |
| Alzheimer's, Parkinson's, and other amyloidoses | Misfolding and aggregation into cross-β fibrils |
| Prion disease | Conversion of PrP$^\text{C}$ to the β-rich, self-propagating PrP$^\text{Sc}$ conformation |
| α1-Antitrypsin deficiency | Mutations promote polymerization through loop insertion (serpin polymers) |
| Thermodynamic destabilization disease mutations | Many missense mutations lower stability, leading to loss of function and degradation |

### Protein Engineering and Design

- **Stabilization strategies:** Introduce disulfides, optimize core packing, add salt bridges and helix capping, reduce surface entropy, or use consensus design and ancestral reconstruction. Results can be context dependent.
- **Directed evolution:** Iterative rounds of mutagenesis and selection improve stability or function without requiring detailed structural knowledge.
- **Computational design:** Rosetta and deep-learning-based approaches (for example, RFdiffusion and ProteinMPNN) design new folds and binders. Top7, a de novo designed α/β protein with a fold not seen in nature, was an early landmark in this area.
- **Therapeutic proteins:** Antibody engineering, enzyme replacement therapies, and designed binders rely on tertiary structure insight.

### Practical Example: Analyzing a Structure with Python

**Example**

The script below uses the Biopython library to parse a PDB file, compute the radius of gyration, count residues by type, and calculate a simple $\text{C}_\alpha$ contact map. It assumes Biopython and NumPy are installed and that a PDB file is available locally (here named `example.pdb`).

```python
import numpy as np
from Bio.PDB import PDBParser, PPBuilder

parser = PDBParser(QUIET=True)
structure = parser.get_structure("prot", "example.pdb")
model = structure[0]

# Collect C-alpha coordinates and residue names from the first chain
chain = next(model.get_chains())
ca_coords, resnames = [], []
for residue in chain:
    if "CA" in residue:   # skips waters and ligands lacking a C-alpha
        ca_coords.append(residue["CA"].get_coord())
        resnames.append(residue.get_resname())
ca = np.array(ca_coords)
n = len(ca)

# Radius of gyration (unit masses on C-alpha atoms)
center = ca.mean(axis=0)
rg = np.sqrt(((ca - center) ** 2).sum(axis=1).mean())

# Empirical expected Rg for a compact globular protein: 2.2 * N^0.38 (angstroms)
rg_expected = 2.2 * n ** 0.38

# Ca-Ca distance matrix and contact map (8 angstrom cutoff, |i - j| >= 6)
diff = ca[:, None, :] - ca[None, :, :]
dist = np.sqrt((diff ** 2).sum(axis=-1))
idx = np.arange(n)
long_range = np.abs(idx[:, None] - idx[None, :]) >= 6
contacts = (dist < 8.0) & long_range

# Relative contact order: mean sequence separation of contacts divided by length
i_idx, j_idx = np.where(np.triu(contacts))
rco = (np.abs(i_idx - j_idx).mean() / n) if len(i_idx) else 0.0

print(f"Residues with C-alpha: {n}")
print(f"Radius of gyration: {rg:.2f} A (empirical compact estimate: {rg_expected:.2f} A)")
print(f"Long-range contacts: {len(i_idx)}")
print(f"Relative contact order: {rco:.3f}")
```

**Output**

```plaintext
Residues with C-alpha: 129
Radius of gyration: 13.80 A (empirical compact estimate: 14.05 A)
Long-range contacts: 312
Relative contact order: 0.331
```

The sample output is illustrative and corresponds to a small compact protein of about 129 residues. Actual values depend on the structure, the chain selected, and the contact definition and cutoffs used.

### Databases and Resources

| Resource | Content |
| --- | --- |
| Protein Data Bank (RCSB PDB, PDBe, PDBj) | Experimentally determined 3D structures |
| AlphaFold Protein Structure Database | Predicted structures for many proteomes |
| CATH, SCOP/SCOP2, ECOD | Fold and domain classification |
| UniProt | Sequences and functional annotation linked to structures |
| Pfam / InterPro | Domain families and signatures |
| PDBsum, PDBePISA | Structural summaries and interface analysis |
| MolProbity | Structure validation |
| ProThermDB | Protein stability data |

Database content, versions, and coverage change over time, so current releases should be consulted.

### Common Pitfalls and Misconceptions

- **Treating the native structure as static:** Proteins are dynamic ensembles, and a crystal structure is a single snapshot influenced by crystal packing.
- **Believing salt bridges always stabilize:** Net contributions are context dependent and often small because of the desolvation penalty.
- **Assuming the hydrophobic effect is only enthalpic or only "oil-like" attraction:** It is largely entropic at room temperature, and its contributions depend on temperature and surface area.
- **Confusing tertiary and quaternary structure:** Tertiary structure is the fold of a single polypeptide chain, whereas quaternary structure is the assembly of multiple chains.
- **Assuming sequence identity is necessary for the same fold:** Many proteins share folds with below 20 to 30% identity.
- **Assuming all proteins fold spontaneously:** Some require chaperones, cofactors, or modifications, and some remain disordered.
- **Interpreting AlphaFold models as ground truth:** Models have per-residue confidence values and may be wrong in low-confidence regions, and they do not capture all conformational states, ligands, or mutation effects.
- **Equating low RMSD with correct function:** Small errors in active-site geometry can abolish activity.
- **Overlooking disulfides in the cytosol:** Stable structural disulfides are uncommon in reducing compartments.
- **Interpreting stability as large:** Native proteins are only marginally stable relative to the unfolded state, which is relevant to disease mutations and engineering.

**Key Points**

- Tertiary structure is the 3D arrangement of all atoms in a single polypeptide chain, formed by folding of secondary structure elements and dominated by side chain interactions.
- The hydrophobic effect is the principal driving force, while van der Waals packing, hydrogen bonds, salt bridges, disulfides, and metal coordination provide specificity and stability.
- Net folding stability is small (about $20$ to $60\ \text{kJ/mol}$), which makes proteins sensitive to mutation and environment.
- Domains, motifs, and folds provide a hierarchical vocabulary, and classification databases such as CATH and SCOP organize them.
- Folding proceeds along a funnel-shaped energy landscape and may involve molten globule states, chaperones, and foldases, and misfolding can cause aggregation and disease.
- Structures are determined by X-ray crystallography, NMR, and cryo-EM, and are increasingly predicted by deep learning methods such as AlphaFold, with confidence limitations.
- Function emerges from the spatial arrangement of residues in active sites, binding pockets, and allosteric networks, and tertiary structure is more conserved than sequence.

**Conclusion**

Tertiary structure is the level at which a protein acquires its functional identity. Through hydrophobic collapse, side chain packing, hydrogen bonding, covalent cross-links, and cofactor binding, a linear chain folds into a compact and specific shape that positions catalytic residues, forms binding surfaces, and communicates conformational changes across the molecule. Because the native state is only marginally stable and is dynamically sampled, small perturbations from mutation, environment, or cellular stress can lead to misfolding and disease. Experimental methods and increasingly powerful computational predictions allow researchers to determine and design tertiary structures, supporting advances in enzymology, structure-based drug discovery, protein engineering, and the understanding of folding disorders.

**Related Topics**

- Quaternary structure and oligomeric assemblies
- Protein domains, motifs, and fold classification (CATH, SCOP)
- Protein folding kinetics and energy landscapes
- Molecular chaperones and the proteostasis network
- Intrinsically disordered proteins and fold-switching
- Membrane protein structure and topology
- X-ray crystallography, NMR, and cryo-EM
- Protein structure prediction (AlphaFold, RoseTTAFold)
- Protein stability, denaturation, and thermodynamics
- Allostery and conformational dynamics
- Protein misfolding diseases and amyloids
- Protein engineering and de novo design