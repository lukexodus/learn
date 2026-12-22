## Nuclear Architecture and Chromosome Territories


### Overview

**Nuclear architecture** is the spatial organization of the genome, nuclear bodies, and structural scaffolds inside the eukaryotic nucleus. The nucleus is not a well-mixed bag of chromatin. Each chromosome occupies a preferred, partly segregated volume called a **chromosome territory (CT)**, genes and regulatory elements are positioned non-randomly relative to nuclear landmarks, and membraneless compartments such as the nucleolus, speckles, and Cajal bodies concentrate specific machinery.

Two historical observations established the field:

- **Carl Rabl (1885)** described chromosomes that keep a polarized arrangement in interphase, with centromeres at one pole and telomeres at the opposite pole (the **Rabl configuration**).
- **Theodor Boveri (1909)** proposed that chromosomes retain individual identity in interphase, which he called chromosome territories. Direct evidence came from laser micro-irradiation studies in the 1980s (Cremer and colleagues) and from chromosome painting by fluorescence in situ hybridization (FISH) in the 1990s.

**Key Points**

- Each chromosome occupies a discrete territory, typically a few microns across, with limited intermixing between neighbors at the boundaries.
- Gene-rich, early-replicating chromosomes tend to sit toward the nuclear interior, and gene-poor, late-replicating chromosomes tend to sit toward the periphery (in many, but not all, cell types).
- Genome organization is hierarchical: territories, compartments (A/B), topologically associating domains (TADs), and chromatin loops.
- Organizing forces include loop extrusion (cohesin, condensin, CTCF), attachment to the nuclear lamina, nucleolar association, phase separation, and chromatin state-dependent self-association.
- Nuclear position correlates with gene activity, but position is a correlate and a contributor, not a simple on/off switch.
- Architecture is dynamic: loci move constrained distances on the timescale of seconds to minutes, and architecture is remodeled in mitosis, differentiation, senescence, and disease.

### Nuclear Components and Dimensions

| Component | Description | Typical scale |
| --- | --- | --- |
| **Nuclear envelope** | Double membrane with nuclear pore complexes (NPCs) | Mammalian nuclei about 5–15 µm in diameter |
| **Nuclear lamina** | Meshwork of lamins A/C, B1, B2 beneath the inner nuclear membrane | About 14–30 nm thick in mammalian cells |
| **Nuclear pore complexes** | About 120 MDa assemblies controlling transport; also interact with chromatin | Several thousand per nucleus |
| **Nucleolus** | Site of rDNA transcription and ribosome biogenesis | 1–5 µm, one to several per nucleus |
| **Nuclear speckles** | Interchromatin granule clusters enriched in splicing factors (SC35/SRRM2, SON) | 0.5–3 µm |
| **Cajal bodies** | Coilin-containing bodies for snRNP and snoRNP maturation | 0.2–2 µm |
| **PML bodies** | Protein assemblies with roles in stress response and SUMOylation | 0.2–1 µm |
| **Paraspeckles** | Built on *NEAT1* lncRNA | Variable |
| **Polycomb bodies** | Foci of PRC1 and PRC2-bound loci | Sub-micron |
| **Chromocenters (mouse)** | Clustered pericentromeric heterochromatin | About 1 µm |
| **Transcription factories / condensates** | Clusters of RNA polymerase II and co-activators | Tens to hundreds of nm |

A nuclear volume estimate for a spherical nucleus of radius $r$ is:

$$V = \frac{4}{3}\pi r^3$$

**Example**

For a nucleus with a 6 µm diameter ($r = 3\ \mu\text{m}$):

$$V = \frac{4}{3}\pi (3)^3 \approx 113\ \mu\text{m}^3$$

A human diploid genome of about 6.2 billion bp therefore occupies roughly 55 Mbp per µm³ on average, although local density varies strongly (heterochromatin is denser than euchromatin).

### Chromosome Territories

#### Definition and Evidence

A chromosome territory is the nuclear volume occupied by one chromosome in interphase. Evidence includes:

| Evidence | Observation |
| --- | --- |
| **Chromosome painting (FISH)** | Whole-chromosome probes label discrete, mostly non-overlapping domains |
| **Micro-irradiation** | Localized damage affects a limited set of chromosomes, consistent with compact territories |
| **Hi-C** | Intra-chromosomal contacts greatly exceed inter-chromosomal contacts (commonly by an order of magnitude or more at equivalent distances) |
| **Chromosome translocation frequencies** | Neighboring territories translocate more frequently than distant ones, which links architecture to cancer-associated translocations |
| **Live-cell imaging** | Territories keep their identity over interphase, with local movement but little large-scale rearrangement |

#### Territory Properties

- **Shape and size**: Territories are irregular, not smooth spheres. Their volume scales roughly with chromosome length (DNA content), though gene density and condensation also contribute.
- **Intermingling**: Territories contact each other at their surfaces, and fine chromatin fibers (loops) extend into the interchromosomal space. The degree of intermingling is debated, and super-resolution and Hi-C data indicate more intermingling than early FISH suggested. In some cell types, intermingling is substantial.
- **Interchromatin compartment (ICD)**: A model proposes a network of channels between and within territories that contains transcription and splicing machinery. The alternative **chromatin-lattice / "perichromatin" model** places most active transcription at the periphery of dense chromatin domains **[Unverified]** in regard to which model best captures all cell types.
- **Reproducibility**: Radial positions are probabilistic. In a population, a given chromosome has a preferred but not fixed address, and individual cells show variability.

#### Radial Positioning

| Feature | Interior bias | Peripheral bias |
| --- | --- | --- |
| Gene density | Gene-rich (for example, human chromosomes 17, 19, 22) | Gene-poor (for example, human chromosomes 18, Y) |
| Replication timing | Early | Late |
| Chromatin type | A compartment, euchromatin | B compartment, heterochromatin |

In human lymphocytes and fibroblasts, gene-poor chromosome 18 is typically more peripheral and gene-rich chromosome 19 is more central. In some cell types the correlation follows chromosome size rather than gene density (for example, in cells that are flat and discoid, such as fibroblasts, where larger chromosomes sit more peripherally). These tendencies are not universal.

#### Inverted Architecture

In rod photoreceptors of nocturnal mammals, the usual arrangement is inverted: heterochromatin forms a single central mass and euchromatin lies at the periphery. This is thought to make the nucleus behave as a lens that improves light transmission under low light conditions.

### Hierarchical Genome Organization

| Scale | Structure | Approximate size | Main determinants |
| --- | --- | --- | --- |
| Whole-chromosome | Chromosome territory | Tens of Mb to ~250 Mb | Polymer folding, compartmentalization, nuclear landmarks |
| Compartments | A (active, open) and B (inactive, compact) | Hundreds of kb to tens of Mb | Chromatin state-driven self-association |
| Sub-compartments | A1, A2, B1, B2, B3 and others | Variable | Histone marks, nuclear position (speckle, lamina, nucleolus) |
| **TADs** | Self-interacting domains | About 100 kb to 1 Mb in mammals | Loop extrusion by cohesin blocked at convergent CTCF sites |
| **Loops** | Enhancer–promoter and CTCF–CTCF loops | Tens of kb to ~1 Mb | CTCF, cohesin, transcription factors, mediator |
| **Nucleosome-scale** | Nucleosome clutches, fibers | 10–30 nm | Histone tails, linker histone, DNA sequence |

```mermaid
flowchart TD
    A["Nucleus"] --> B["Chromosome territories"]
    B --> C["A and B compartments"]
    C --> D["Topologically associating domains"]
    D --> E["Chromatin loops: CTCF-cohesin, enhancer-promoter"]
    E --> F["Nucleosome clutches and fibers"]
    A --> G["Nuclear landmarks"]
    G --> G1["Lamina: LADs"]
    G --> G2["Nucleolus: NADs"]
    G --> G3["Speckles: active gene-rich regions"]
    G --> G4["Pores: active genes and transport"]
```

### Mechanisms Shaping Nuclear Organization

#### Loop Extrusion

**Cohesin** and **CTCF** form loops and TADs. According to the loop extrusion model, a cohesin complex loaded onto chromatin reels DNA into a growing loop until it encounters CTCF bound in a convergent orientation (the pair of sites facing each other). Evidence includes single-molecule observation of loop extrusion by cohesin and condensin *in vitro*, and the loss of TADs and loops after acute degradation of cohesin or its loader NIPBL, while compartments are preserved or even strengthened. Loss of CTCF removes TAD boundaries while retaining compartments.

A simple estimate of extruded loop size is:

$$\ell \approx v\,\tau$$

where $v$ is the extrusion speed and $\tau$ is the residence time of cohesin on chromatin. With $v \approx 0.5\text{–}1$ kb/s *in vitro* and a residence time of several minutes *in vivo*, loops of the order of 100–300 kb are expected. These parameters vary by condition and are estimates.

#### Compartmentalization

Compartments form through preferential interaction among regions with similar chromatin states, which can be described as **microphase separation** of a block copolymer with differently "sticky" blocks. Contributors include HP1-mediated bridging in heterochromatin, Polycomb condensates, interactions with the lamina and nucleolus, and association of active regions with speckles. Compartmentalization is independent of loop extrusion, and extrusion tends to oppose it.

The **A/B compartment** signal is typically derived from the first eigenvector of the distance-normalized Hi-C correlation matrix. For a Hi-C contact matrix $M_{ij}$ with expected contacts $E(|i-j|)$:

$$O_{ij} = \frac{M_{ij}}{E(|i-j|)}$$

The Pearson correlation matrix of $O$ is computed, and its principal component's sign (oriented by gene density or GC content) assigns A (positive) or B (negative).

#### Nuclear Lamina and Lamina-Associated Domains (LADs)

- **LADs** are 0.1–10 Mb regions contacting the lamina, mapped by DamID or ChIP-seq of lamins. They are gene-poor, enriched for H3K9me2/3 and low in H3K4me3 and H3K27ac, and generally repressed.
- Tethering involves **lamin A/C**, **lamin B receptor (LBR)**, **emerin**, **LAP2β**, and **HDAC3** (via the LAP2β–emerin–HDAC3 axis), and H3K9me2 via G9a and CEC-4 in *C. elegans*. In conventional nuclei, either lamin A/C or LBR is sufficient to tether heterochromatin, and their sequential expression during differentiation shifts peripheral heterochromatin from LBR-dependent to lamin A/C-dependent anchoring.
- LADs are divided into **constitutive** (cLADs, shared across cell types) and **facultative** (fLADs, cell-type-specific). Genes that move from LAD to interior during differentiation are often activated.
- Disease link: laminopathies (for example, Hutchinson–Gilford progeria from progerin, a mutant lamin A) disrupt peripheral heterochromatin and nuclear stiffness.

#### Nucleolus and Nucleolus-Associated Domains (NADs)

Ribosomal DNA arrays on the short arms of human acrocentric chromosomes (13, 14, 15, 21, 22) organize **nucleolar organizer regions (NORs)**. Active rDNA repeats sit within the nucleolus, while silent repeats and surrounding heterochromatin associate with its periphery. NADs overlap substantially with LADs, with both being gene-poor and repressed, and some regions can switch between the two locations after mitosis. The nucleolus has a multilayer, phase-separated structure (fibrillar center, dense fibrillar component, granular component).

#### Nuclear Speckles

Speckles associate with highly active, gene-dense regions (the "speckle-associated domains"), especially a set of genes on chromosomes such as 17 and 19, shown by TSA-seq and SPRITE. Proximity to a speckle correlates with higher transcription and splicing efficiency, and it has been used to define an interior-oriented nuclear axis opposite to the lamina.

#### Nuclear Pores

NPC components (nucleoporins such as Nup98, Nup153, Nup93) bind chromatin, in some systems associating with active genes. In yeast, inducible genes (for example, *GAL1*) relocate to pores, which is associated with transcriptional memory. In metazoans, intranuclear nucleoporins also regulate gene expression, and their role in 3D genome organization is under investigation.

#### Phase Separation

Liquid–liquid phase separation (LLPS) and related condensation phenomena drive many nuclear bodies, including the nucleolus, speckles, HP1-rich heterochromatin, and transcriptional condensates formed by mediator and BRD4. The contribution of LLPS to genome organization *in vivo*, compared with polymer bridging and other interactions, remains a topic of active discussion **[Unverified]**.

#### Polymer Physics Models

| Model | Idea | Key prediction |
| --- | --- | --- |
| **Fractal (crumpled) globule** | Chromatin folds hierarchically without knots | Contact probability $P(s)\propto s^{-1}$ at intermediate scales |
| **Equilibrium globule** | Fully equilibrated, dense polymer | $P(s)\propto s^{-3/2}$ |
| **Loop extrusion + compartment (block copolymer) models** | Active extrusion and interactions between similar states | Reproduce TADs, loops, and compartments together |
| **Strings and binders switch (SBS)** | Binders bridge specific loci | Reproduces domain formation |
| **Confined polymer / chromosome territory from decondensation** | Mitotic chromosomes decondense into territories without fully mixing because of entanglement and slow relaxation | Explains territory persistence from topological constraints |

A key point from polymer physics is that **chromosome territories can arise from kinetic constraints**: long chromosomes that exit mitosis in a compact state decondense and fail to equilibrate across a nucleus within a cell cycle, keeping their identity.

### Dynamics of Nuclear Organization

- **Locus mobility**: Chromatin loci undergo constrained, subdiffusive motion, with mean squared displacement $\text{MSD}(t) \propto t^{\alpha}$, $\alpha\approx 0.3\text{–}0.5$ in many mammalian cells, and radii of constraint of a few hundred nanometers over minutes.
- **Cell cycle**: Organization is dissolved in mitosis (TADs and compartments largely disappear as condensin organizes loops), then rebuilt in G1. LADs and NADs re-form after mitosis, with some stochasticity in which copy of a gene returns to the periphery.
- **Differentiation**: Genes and regions reposition (for example, loci moving away from the lamina upon activation), and compartments switch (A↔B) at a fraction of the genome.
- **Transcription**: Active transcription can lead to local decondensation and looping out from territories (for example, Hox clusters and the MHC locus), though the excursions are limited.
- **Senescence and aging**: Senescence-associated heterochromatin foci, lamin B1 loss, and lamina-detached domains change architecture.
- **Mechanical coupling**: The cytoskeleton connects to the lamina through the LINC complex (SUN and KASH proteins), so forces can alter chromatin organization and gene expression.

### Functional Consequences

| Process | Link to architecture |
| --- | --- |
| **Gene regulation** | Enhancer–promoter contacts within TADs, insulation at boundaries, repression at the lamina |
| **Replication timing** | Early replication in A compartments and interior, late replication in B compartments and periphery; replication domains correspond closely to TADs |
| **DNA repair and translocations** | Spatial proximity of chromosomes influences translocation partners (for example, *MYC* and *IGH* in Burkitt lymphoma, *BCR* and *ABL1*) |
| **Splicing and RNA processing** | Speckle proximity influences efficiency |
| **X-chromosome inactivation** | The inactive X forms a compact structure with lost TADs and two mega-domains |
| **Imprinting** | Allele-specific looping, for example at *H19/Igf2* |
| **Olfactory receptor choice** | Interchromosomal "hub" in olfactory neurons enables a single receptor allele to be expressed |
| **Immune receptor assembly** | V(D)J recombination depends on locus contraction and looping at antigen receptor loci |
| **Genome stability** | Heterochromatin clustering protects repeats; nuclear envelope rupture exposes DNA to damage in some contexts |

### Experimental Methods

| Method | What it measures |
| --- | --- |
| **DNA FISH, chromosome painting, 3D-FISH** | Positions and territories of loci or whole chromosomes |
| **Super-resolution microscopy (STORM, PALM, SIM, STED)** | Nanoscale chromatin domains and CT boundaries |
| **Oligopaint and multiplexed FISH (for example, chromatin tracing, MERFISH-like imaging)** | 3D conformation of regions in single cells |
| **Live-cell imaging (CRISPR-dCas9, ANCHOR, LacO/TetO arrays)** | Locus dynamics and positions |
| **Hi-C, Micro-C, in situ Hi-C** | Genome-wide contact frequency maps |
| **Capture-C, 4C, 5C, HiChIP, PLAC-seq** | Targeted or protein-centered contacts |
| **GAM (genome architecture mapping), SPRITE, ChIA-Drop** | Ligation-free or multiway contacts, nuclear landmark proximity |
| **DamID, lamin ChIP-seq, CUT&RUN** | LADs |
| **TSA-seq** | Distance to speckles or other landmarks |
| **Electron microscopy tomography, ChromEMT** | Ultrastructure of chromatin |
| **Single-cell Hi-C, single-cell imaging** | Cell-to-cell variability |
| **Acute degradation (auxin-inducible degron, dTAG) of CTCF, cohesin, lamins** | Causal tests of mechanisms |
| **Polymer simulations (molecular dynamics, Monte Carlo)** | Test models against data |

**Example: A Simple Contact-Probability Analysis**

Hi-C contact probability as a function of genomic separation $s$ is often fit by a power law:

$$P(s) = C\,s^{-\gamma}$$

Taking logarithms gives a linear relationship, $\log P = \log C - \gamma \log s$, and the slope on a log–log plot estimates the exponent $\gamma$. The following script fits $\gamma$ from synthetic data.

```python
import numpy as np

rng = np.random.default_rng(1)

# Genomic separations from 100 kb to 10 Mb, in bp
s = np.logspace(5, 7, 25)

# Synthetic contact probability with true exponent 1.0 and 5% noise
true_gamma = 1.0
p = 1e3 * s ** (-true_gamma)
p *= rng.normal(1.0, 0.05, size=p.shape)

slope, intercept = np.polyfit(np.log(s), np.log(p), 1)
print(f"Estimated gamma = {-slope:.2f}")
```

**Output**



```
Estimated gamma = 1.00
```

The exact printed value can differ slightly (for example, 0.99 or 1.01) because of the noise realization. A value near 1 for intermediate distances is consistent with a fractal globule, whereas real data show scale-dependent exponents, with deviations from loop extrusion and compartments, so $\gamma$ should be fit over defined ranges and ideally in cell-type-matched data.

**Example: Compartment Assignment from a Matrix**

```python
import numpy as np

rng = np.random.default_rng(2)
n = 60

# Synthetic observed/expected matrix: two blocks (A and B) with checkerboard interactions
labels = np.array([1] * 30 + [-1] * 30)
oe = 1.0 + 0.4 * np.outer(labels, labels) + rng.normal(0, 0.05, (n, n))
oe = (oe + oe.T) / 2

corr = np.corrcoef(oe)
eigvals, eigvecs = np.linalg.eigh(corr)
pc1 = eigvecs[:, -1]

# Orient so that the first block is called A
if pc1[:30].mean() < 0:
    pc1 = -pc1

calls = np.where(pc1 > 0, "A", "B")
print("Bins 0-29 :", set(calls[:30]))
print("Bins 30-59:", set(calls[30:]))
```

**Output**



```
Bins 0-29 : {'A'}
Bins 30-59: {'B'}
```

Real compartment calling uses distance-normalized, balanced matrices, orientation by GC content or gene density, and often handles the centromere and chromosome arms separately.

### Architecture in Different Contexts

| Context | Features |
| --- | --- |
| **Yeast** | Rabl configuration, telomere clustering at the periphery, centromeres at the spindle pole body, nucleolus occupying the rDNA side |
| ***Drosophila*** | Strong somatic homolog pairing (transvection), Polycomb bodies, small TAD-like domains defined by insulator proteins and compartmental states |
| **Mammalian somatic cells** | CTs, A/B compartments, CTCF/cohesin TADs |
| **Mouse pluripotent and early embryo** | Zygotic genome shows weak TADs that mature over cleavage divisions |
| **Sperm** | Highly compacted by protamines, yet retaining some TAD and compartment features |
| **Plants** | TAD-like domains are less pronounced in *Arabidopsis*, with heterochromatic chromocenters and Rabl-like patterns in cereals |
| **Neutrophils** | Lobed nuclei, with specific chromatin organization; NETosis involves decondensation and histone citrullination |
| **Cancer cells** | Altered compartments, TAD boundary disruption, enhancer hijacking |

### Disease Relevance

- **TAD boundary disruption and enhancer hijacking**: Deletions, inversions, or duplications altering CTCF sites can move enhancers into contact with proto-oncogenes or developmental genes. Examples include limb malformations from disruption at the *SHH* and *EPHA4*/*WNT6* loci, and activation of *IRS4*, *TAL1*, *MYC*, and *GFI1* in cancers.
- **Cohesinopathies**: Mutations in *NIPBL*, *SMC1A*, *SMC3*, *RAD21*, and *HDAC8* cause Cornelia de Lange syndrome and related disorders, with altered looping and gene expression.
- **Laminopathies**: Mutations in *LMNA* (progeria, Emery–Dreifuss muscular dystrophy, dilated cardiomyopathy, lipodystrophy) disturb lamina–chromatin interactions and nuclear mechanics.
- **ICF syndrome and other chromatin disorders**: Hypomethylation at pericentromeric repeats alters heterochromatin positioning.
- **Chromosomal translocations**: Proximity of partner loci in the nucleus contributes to recurrent translocations.
- **Aging and senescence**: Changes in lamin B1, LAD organization, and heterochromatin foci.
- **Infection**: Some viruses (for example, herpesviruses, HIV) reposition host chromatin or integrate near specific nuclear locations, and viral genomes can be tethered to PML bodies or speckles.
- **Nuclear mechanics and migration**: Nuclear envelope rupture during confined migration can cause DNA damage in cancer cells.

### Common Misconceptions

- **"Chromosomes are randomly tangled spaghetti in the nucleus."** Chromosomes occupy preferred territories with limited, but nonzero, intermingling.
- **"Territories are rigid, sharply bounded compartments."** Their boundaries are irregular, intermingling occurs, and local loops extend beyond the territory surface.
- **"Interior means active and periphery means silent."** The correlations are strong on average, but there are active genes at the periphery and silent genes inside, and position is one among several regulatory inputs.
- **"TADs are static structures."** They are dynamic, partly stochastic features in single cells, produced by ongoing extrusion rather than permanent loops, and population-average Hi-C maps overstate stability.
- **"Compartments and TADs arise from the same mechanism."** Compartments reflect state-dependent self-association, whereas TADs reflect cohesin-mediated extrusion with CTCF boundaries, and they respond differently to cohesin or CTCF loss.
- **"Phase separation explains all nuclear organization."** It is one proposed contributing mechanism, and its quantitative role *in vivo* is still being determined.
- **"Architecture is the same in all cell types and species."** Cell-type, developmental, and species differences (for example, Rabl vs territory-based, inverted nuclei) are substantial.
- **"Hi-C shows the 3D structure of a single nucleus."** Hi-C reports population-averaged contact frequencies. Single-cell imaging and single-cell Hi-C are needed to see individual conformations.

**Conclusion**

Nuclear architecture integrates multiple levels of organization: chromosome territories, A/B compartments, TADs, and loops, together with positioning relative to the lamina, nucleolus, speckles, and pores. Loop extrusion by cohesin and CTCF, chromatin-state-driven compartmentalization, and anchoring to nuclear structures shape this organization, and it influences transcription, replication timing, DNA repair, and genome stability. It is dynamic across the cell cycle, development, and disease, and its disruption causes developmental disorders and cancer. Important open questions include the real extent of territory intermingling, the contribution of phase separation, the relationship between structure and function at the single-cell level, and the causal role of position in gene regulation.

**Related Topics**

- Chromatin compaction and higher-order folding
- Euchromatin and heterochromatin
- Topologically associating domains and CTCF
- Cohesin, condensin, and loop extrusion
- A/B compartments and Hi-C analysis
- Lamina-associated domains and nuclear lamins
- Nucleolus and rDNA organization
- Nuclear speckles and RNA processing
- Phase separation and biomolecular condensates
- X-chromosome inactivation and the inactive X structure
- Replication timing and replication domains
- Polymer models of chromatin
- Enhancer–promoter communication
- Chromosome translocations and 3D genome in cancer
- Super-resolution imaging and chromatin tracing
- Nuclear mechanics and the LINC complex