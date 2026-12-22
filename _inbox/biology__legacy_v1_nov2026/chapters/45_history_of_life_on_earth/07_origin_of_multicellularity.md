## Origin of Multicellularity


### Overview

Multicellularity is a biological organization in which cells of a single organism stay physically attached after division (or aggregate), coordinate their behavior, and often specialize in distinct functions. It is not a single event. Complex multicellularity evolved **independently many times** across the tree of life, in bacteria, archaea, and several eukaryotic lineages. Estimates suggest roughly 25 or more independent origins of some form of multicellularity, with a smaller number (about 5 to 7) producing "complex" forms with three-dimensional organization and extensive cell differentiation: animals, land plants, fungi, red algae, brown algae, and (in some definitions) certain green algae and other lineages.

**Key Points**

- Multicellularity evolved repeatedly, so there is no single "origin," but there are recurring mechanisms and constraints.
- The key transition is from **cells as individuals** to **cells as parts of a higher-level individual**. This is a **major evolutionary transition in individuality**, in which selection at the group level must outweigh selection among cells within the group.
- Two broad routes exist: **clonal** (daughter cells stay together after division) and **aggregative** (separate cells come together). Clonal multicellularity strongly limits within-group genetic conflict.
- Prerequisites include cell adhesion, intercellular communication, and the evolution of cooperation and **division of labor**.
- Many "toolkit" genes for animal multicellularity (adhesion, signaling, transcription factors) predate animals, as shown by unicellular relatives such as choanoflagellates, filastereans, and ichthyosporeans.
- Experimental evolution shows multicellular clusters can arise in tens to hundreds of generations under suitable selection, which makes the first steps look easier than once assumed.
- The fossil record contains candidate multicellular organisms from about 2.1 billion years ago (Ga) or earlier, but their interpretation is debated.

### Definitions and Levels of Complexity

| Term | Definition | Examples |
| --- | --- | --- |
| Unicellular | Single cell is the individual | *Escherichia coli*, *Saccharomyces cerevisiae* (mostly) |
| Colonial / facultative multicellular | Cells associate but retain independent viability; little or no differentiation | *Gonium*, snowflake yeast, choanoflagellate rosettes |
| Simple multicellular | Fixed group of attached cells, limited differentiation, often filamentous or sheet-like | *Anabaena* filaments, *Ulva* |
| Complex multicellular | Three-dimensional organization, multiple cell types, tissues, developmental programs | Animals, land plants, filamentous-to-fruiting-body fungi, brown algae |
| Obligate multicellular | Cannot complete the life cycle as a single cell outside a gamete or spore stage | Most animals and plants |

**Features of complex multicellularity.** Researchers commonly require: (1) cell-cell adhesion, (2) intercellular communication, (3) cell differentiation into multiple types with division of labor, (4) a developmental program that is reproducible across generations, and (5) a life cycle with a unicellular bottleneck (in most clonal forms).

### Why Multicellularity Might Be Favored

Proposed selective advantages (not mutually exclusive, and their importance varies by lineage):

| Hypothesized advantage | Mechanism |
| --- | --- |
| Predator resistance | Larger size can prevent ingestion by gape-limited or phagocytic predators |
| Improved feeding | Collective feeding currents (e.g., choanoflagellate rosettes), shared extracellular digestion |
| Division of labor | Specialization (e.g., germ-soma, nitrogen fixation vs photosynthesis) increases efficiency |
| Environmental buffering | Interior cells are protected from stress; shared extracellular matrix |
| Resource transport and storage | Larger bodies move nutrients across cells and store reserves |
| Dispersal and motility | Larger or coordinated groups can move faster or release propagules |
| Nutrient capture | Larger structures reach into new niches (e.g., fungal hyphae penetrating substrates) |

The costs include longer generation time, intra-organismal conflict (cheater cells), and the need for developmental regulation. Multicellularity persisted only when benefits exceeded these costs.

### Routes to Multicellularity

#### Clonal Route

Daughter cells remain attached after mitosis or binary fission. Because group members descend from a single cell, they are nearly genetically identical, which reduces conflict and increases relatedness $r$ among cells in the group. Most animals, plants, and algae follow this route.

#### Aggregative Route

Free-living cells come together in response to a signal, often starvation. Group members can be genetically unrelated, so cheaters are a bigger problem. Examples: the social amoeba *Dictyostelium discoideum*, myxobacteria (*Myxococcus xanthus*), and the ciliate *Sorogena stoianovitchae*.

| Feature | Clonal | Aggregative |
| --- | --- | --- |
| Group origin | Division without separation | Cell aggregation |
| Genetic relatedness | High | Variable, often lower |
| Cheater risk | Lower | Higher |
| Complexity achieved | Can reach very high | Generally modest (fruiting bodies) |
| Typical triggers | Developmental programs | Starvation or environmental cues |

```mermaid
flowchart TD
    A["Unicellular ancestor"] --> B{"How do cells associate?"}
    B -->|"Daughter cells stay attached"| C["Clonal multicellularity"]
    B -->|"Free cells aggregate"| D["Aggregative multicellularity"]
    C --> E["Cell adhesion and ECM"]
    D --> E
    E --> F["Cell-cell communication"]
    F --> G["Division of labor and differentiation"]
    G --> H["Developmental program and bottleneck"]
    H --> I["Complex multicellular organism"]
```

### Evolutionary Transitions in Individuality

**Definition.** A major transition in individuality occurs when formerly independent replicating units become parts of a larger unit that is itself a target of selection. Other examples: the origin of eukaryotic cells (endosymbiosis), chromosomes, and eusocial insect colonies.

**Conflict mediation.** For the transition to proceed, mechanisms must suppress selfish cell lineages (cheaters) that replicate at the group's expense. Common mechanisms:

- **Single-cell bottleneck** (zygote or spore stage), which resets genetic variation within the group
- **Germ-soma separation**, which sequesters reproduction to a subset of cells
- **Policing** (e.g., apoptosis, immune surveillance, anti-proliferative checkpoints)
- **High relatedness** from clonal development

**Hamilton's rule** gives the condition under which a costly cooperative trait is favored:

$$rb > c$$

where $r$ is relatedness between actor and recipient, $b$ is the fitness benefit to the recipient, and $c$ is the fitness cost to the actor. In clonal multicellular groups, $r$ approaches 1, so cooperation among cells is strongly favored even at high $c$ (for example, sterile somatic cells).

**Multilevel selection.** The change in the mean frequency $\bar{z}$ of a trait can be partitioned using the Price equation:

$$\Delta \bar{z} = \underbrace{\mathrm{Cov}(w_k, z_k)/\bar{w}}_{\text{between-group selection}} + \underbrace{E\left[\mathrm{Cov}_k(w_{ik}, z_{ik})\right]/\bar{w}}_{\text{within-group selection}}$$

Here $w$ is fitness, $z$ is the trait value, and $k$ indexes groups. A transition proceeds when the between-group term dominates the within-group term.

**Fitness decoupling and export.** A proposed framework suggests that as group-level fitness traits (like survival and reproduction) become specialized to different cells, cell-level and group-level fitness decouple, so selection acts on the group. This is a conceptual model and its generality is [Inference].

### Prerequisites: The Multicellularity Toolkit

#### Cell Adhesion

Cells must stick together and often build an **extracellular matrix (ECM)**.

| Lineage | Adhesion and ECM components |
| --- | --- |
| Animals | Cadherins, integrins, immunoglobulin superfamily CAMs, collagen, laminin, fibronectin-like proteins |
| Plants | Pectin-rich middle lamella, cellulose cell walls, plasmodesmata |
| Fungi | Chitin and glucan walls, adhesins (e.g., Flo proteins in yeast), septal pores |
| Volvocine algae | Glycoprotein ECM (e.g., *Volvox* ECM from VMP proteins) |
| Bacteria | Exopolysaccharide, amyloid fibers, adhesins, heterocyst envelope |

Several adhesion gene families (cadherins, integrins, tyrosine kinases) were already present in unicellular holozoans, including *Capsaspora owczarzaki* and *Monosiga brevicollis*, though often serving other functions.

#### Cell-Cell Communication

| Mechanism | Example |
| --- | --- |
| Secreted signals and receptors | Notch, Wnt, Hedgehog (animals); auxin, cytokinin (plants); peptide pheromones (yeast) |
| Direct channels | Gap junctions (animals), plasmodesmata (plants), septal junctions (cyanobacteria), cytoplasmic bridges (Volvox) |
| Receptor tyrosine kinases | Greatly expanded in choanoflagellates and animals |
| Quorum sensing | Bacteria and some eukaryotic microbes coordinate behavior by density |

#### Differentiation and Gene Regulation

Cell types arise from distinct gene expression programs. Mechanisms include:

- Transcription factor families (e.g., homeobox, T-box, bHLH, SOX in animals; MADS-box and homeodomain in plants)
- Chromatin states and epigenetic memory (histone modifications, DNA methylation)
- Alternative splicing, non-coding RNAs, and temporal regulation of gene expression

Comparative genomics shows that unicellular holozoans use a **regulatory repertoire** of dynamic chromatin and long-range regulatory elements, which suggests that animal-style regulation had some precursors in unicellular ancestors (Sebé-Pedrós et al., 2016). The extent to which these were co-opted for development is under study.

#### Programmed Cell Death

Apoptosis and related processes likely helped suppress cheaters and sculpt tissues. Components of apoptotic pathways occur in many unicellular organisms, suggesting a pre-existing regulated death toolkit, though its original function is debated [Speculation].

### Case Studies

#### Animals (Metazoa)

Animals are monophyletic, and their closest unicellular relatives are **choanoflagellates**, followed by a group of unicellular holozoans (filastereans such as *Capsaspora*, ichthyosporeans, and corallochytreans). The sister group of all other animals is debated: sponges (Porifera) versus ctenophores (comb jellies). Studies using different datasets and models reach different conclusions, and the question remains unresolved. This matters because it affects inferences about whether the last common animal ancestor had a nervous system, muscles, or a gut.

**Choanoflagellate rosettes.** In *Salpingoeca rosetta*, a bacterium-derived sulfonolipid (rosette-inducing factor, RIF-1) triggers colony formation by clonal cell division with incomplete cytokinesis. This shows that a bacterial signal can induce a multicellular state in the closest relatives of animals. Mutants in a C-type lectin (*Rosetteless*) fail to form rosettes. This indicates adhesion and signaling genes, and an environmental cue, are enough to produce simple multicellular forms.

**Evolutionary timing.** Molecular clocks place the origin of crown-group animals in the Cryogenian to early Ediacaran (about 800 to 600 million years ago [Ma]), but estimates vary with methods and calibrations. The fossil record includes the Ediacaran biota (about 575 to 539 Ma) and the "Weng'an biota" (about 609 Ma), whose interpretation (as embryos, algae, or others) is debated. Sterane biomarkers possibly attributable to demosponges (24-isopropylcholestane) have been reported from Cryogenian rocks, but their sponge origin has been disputed.

#### Land Plants and Algae

Plants evolved multicellularity at least twice among green algae/streptophytes, with a major, complex transition on land. The closest living algal relatives of land plants are the **Zygnematophyceae** (conjugating green algae), according to multiple phylogenomic analyses, though some earlier trees favored Charophyceae or Coleochaetophyceae. Charophyte algae already possess plasmodesmata, apical growth, and phragmoplast-based cytokinesis in some lineages.

Key innovations in land-plant multicellularity include a three-dimensional body plan with apical meristems, a cuticle, stomata, vascular tissue, and alternation of generations with a multicellular diploid sporophyte.

#### Volvocine Algae

The volvocine green algae (order Volvocales) are a model system because they form a **natural size and complexity series** while remaining closely related:

| Genus | Cell number | Differentiation |
| --- | --- | --- |
| *Chlamydomonas reinhardtii* | 1 | None (unicellular) |
| *Gonium pectorale* | 4–16 | Flat sheet; little differentiation |
| *Pandorina* | 8–16 | Spherical; little differentiation |
| *Eudorina* | 16–32 | Some size differences between cells |
| *Pleodorina* | 32–128 | Partial germ-soma division |
| *Volvox carteri* | ~2000 somatic + ~16 germ | Full germ-soma separation |

The *Volvox* **regA** gene, a transcriptional repressor, suppresses reproductive functions in somatic cells. Its relatives in unicellular and less complex volvocines helped show how a germ-soma program could arise by regulatory change. Components such as cell-cycle regulators (e.g., the retinoblastoma pathway, with expansion of *RB* and cyclin genes) and ECM genes also changed during the transition. The relevance of each of these changes to the origin of larger body size is still under investigation.

#### Fungi

Fungi show multiple independent routes:

- **Hyphal growth** (filamentous multicellularity) with septa and, in many lineages, pores permitting cytoplasmic streaming
- **Complex fruiting bodies** (mushrooms) in Basidiomycota and Ascomycota, resulting from "complex multicellularity" that evolved several times
- **Yeast clusters** and pseudohyphae in lineages that are mostly unicellular

Transcriptome and genome analyses of mushroom-forming fungi show that the origin of fruiting bodies involved extensive gene duplication, co-option of existing genes (including cell wall remodeling enzymes and transcription factors), and lineage-specific innovations (Nagy et al., 2018; Merényi et al., 2023). The genes recruited differ among independent origins, which supports repeated convergent evolution.

#### Brown Algae and Other Eukaryotes

Brown algae (Phaeophyceae, within Stramenopiles) evolved complex multicellularity independently of animals, plants, and fungi, with tissues, a holdfast, and in kelps, phloem-like sieve elements. Red algae include simple filaments and large complex thalli. Other lineages with multicellular forms include ciliates (*Sorogena*), some amoebozoans, slime molds, and certain choanoflagellates.

#### Prokaryotes

| Group | Form | Differentiation |
| --- | --- | --- |
| Cyanobacteria (e.g., *Anabaena*, *Nostoc*) | Filaments | Heterocysts for nitrogen fixation, akinetes, hormogonia |
| Myxobacteria (*Myxococcus*) | Swarms, fruiting bodies | Spore-forming cells and cells that lyse |
| Actinobacteria (*Streptomyces*) | Mycelial colonies | Aerial hyphae and spores |
| Magnetotactic multicellular prokaryotes | Spherical consortia | Coordinated motility |
| *Candidatus* Thiomargarita and filamentous sulfur bacteria | Large cells or filaments | Varied |
| Archaea (e.g., *Haloferax*, some Methanosarcina) | Cell clusters, cable-like structures | Limited |

In *Anabaena*, nitrogen-fixing heterocysts appear about every 10 to 15 cells in a regulated pattern determined by the diffusible inhibitor peptide PatS and the transcription factor HetR. This is a clear example of **bacterial pattern formation** and division of labor that evolved independently from eukaryotic multicellularity.

### Experimental Evolution of Multicellularity

| Experiment | Organism | Selective pressure | Outcome |
| --- | --- | --- | --- |
| Boraas et al., 1998 | *Chlorella vulgaris* | Predation by a flagellate | Colony-forming *Chlorella* arose within about 100 generations |
| Ratcliff et al., 2012 | Yeast (*S. cerevisiae*) | Settling speed (selecting for larger groups) | "Snowflake yeast" clusters appeared quickly, with clonal growth and branching |
| Ratcliff et al., 2013 | Snowflake yeast | Continued selection | Division of labor arose through cell death patterns and larger clusters; heritable group-level traits |
| Herron et al., 2019 | *Chlamydomonas reinhardtii* | Predation by *Paramecium* | Multicellular, palmelloid-like clusters evolved |
| Bozdag et al., 2021 | *Chlamydomonas reinhardtii* | Settling selection | Multicellular clusters formed, with genetic bases investigated [Inference on generality] |
| Long-term yeast evolution (Bozdag et al., 2023) | Snowflake yeast | 3,000 days of selection | Macroscopic clusters (millimeter scale) emerged, with large increases in cell packing and size |

**Interpretation.** These experiments show that multicellular clusters can arise and be maintained by selection acting at the group level. Often the clusters appear by **simple mutations affecting cell separation or adhesion**. In snowflake yeast, loss of function of the transcription factor *ACE2* leads to incomplete daughter cell separation, so branching clusters form.

**Example**

```python
import numpy as np

def simulate_group_selection(
    n_groups=200, group_size=20, generations=100,
    p_cheater=0.05, cheater_advantage=0.2, group_penalty=0.5,
    mutation=0.01, seed=0):
    """
    Toy multilevel selection model.
    Each group has a fraction of 'cheater' cells (reproduce faster within the group
    but reduce group productivity).
    Output: mean cheater fraction across groups per generation.
    """
    rng = np.random.default_rng(seed)
    freq = np.full(n_groups, p_cheater)
    history = []

    for g in range(generations):
        # Within-group selection: cheaters increase in frequency
        w_c = 1 + cheater_advantage
        w_n = 1.0
        mean_w = freq * w_c + (1 - freq) * w_n
        freq = freq * w_c / mean_w

        # Between-group selection: group fitness decreases with cheater fraction
        group_fitness = 1 - group_penalty * freq
        probs = group_fitness / group_fitness.sum()
        parents = rng.choice(n_groups, size=n_groups, p=probs)

        # Offspring groups restart via bottleneck: sample group_size founder cells
        new_freq = np.empty(n_groups)
        for i, p in enumerate(parents):
            founders = rng.random(group_size) < freq[p]
            new_freq[i] = founders.mean()
        # Mutation
        mut = rng.random(n_groups) < mutation
        new_freq[mut] = np.clip(new_freq[mut] + 0.05, 0, 1)
        freq = new_freq

        history.append(freq.mean())

    return history

for bottleneck in [1, 20]:
    h = simulate_group_selection(group_size=bottleneck, generations=100, seed=1)
    print(f"Founder cells per group = {bottleneck:>2}: final mean cheater fraction = {h[-1]:.3f}")
```

**Output**

The script uses random sampling, so exact numbers vary with parameters and the NumPy version. A typical qualitative result is that a very tight single-cell bottleneck gives more variation among groups, which strengthens between-group selection against cheaters, although the within-group advantage also pushes cheater frequency upward. This toy model is illustrative only and does not represent any real organism.

### Genomic and Developmental Mechanisms

**Gene duplication and co-option.** Gene families for adhesion (cadherins), signaling (receptor tyrosine kinases, Notch, Wnt), and transcription factors expanded in animals. Many of these expansions followed duplication events, including likely whole-genome duplications in vertebrates, though such duplications are not required for the origin of animal multicellularity itself.

**Novel genes.** Not all multicellularity genes were pre-existing. Studies find lineage-specific novel genes and new protein domain architectures, for example in *Volvox* ECM, mushroom-forming fungi, and animals (the Hedgehog-like and *Wnt* signaling components in particular).

**Regulatory evolution.** Changes in cis-regulatory elements and the 3D genome organization allow gene expression to vary by cell type. Unicellular holozoans use temporal regulation of gene expression to control different life-cycle stages, and animal cell types plausibly co-opted these temporal programs into spatial programs (the **temporal-to-spatial hypothesis**, Arendt, 2008; Sebé-Pedrós et al., 2016) [Inference].

**Cell-cycle control and size.** The shift from unicellular to multicellular often requires changes in cell-cycle regulation, for example in the *Chlamydomonas* **multiple fission** program and the expansion of the retinoblastoma pathway in *Volvox*. In snowflake yeast, the physical packing of cells is constrained by cell-wall and stress properties, so organism-level size evolves through changes in cell aspect ratio, which can reduce strain.

**Mechanical constraints.** Multicellular clusters face mechanical stress. In snowflake yeast, a simple geometric analysis shows that more elongated cells lower the packing stress and permit larger groups (Jacobeen et al., 2018). Physical scaling laws, including diffusion limits, restrict body size unless transport systems arise.

**Diffusion limit.** For a spherical organism of radius $R$ that consumes oxygen at rate $q$ per unit volume with diffusivity $D$ and surface concentration $C_0$, the steady-state maximum radius before the center becomes anoxic is approximately:

$$R_{max} = \sqrt{\frac{6 D C_0}{q}}$$

This shows that organisms larger than a limit determined by $D$, $C_0$, and $q$ need internal transport structures (such as vascular, circulatory, or tracheal systems) or must be thin, filamentous, or flat.

### Fossil and Geochemical Record

| Age | Fossil or evidence | Interpretation |
| --- | --- | --- |
| ~2.1 Ga | Francevillian biota (Gabon) | Possible colonial or multicellular organisms; debated biological affinity |
| ~1.9–1.6 Ga | *Grypania spiralis*, *Horodyskia* | Coiled or beaded macrofossils; affinity debated |
| ~1.6 Ga | Possible multicellular red algal-like fossils (Chitrakoot, India) | Disputed |
| ~1.05 Ga | *Bangiomorpha pubescens* | Red alga with differentiated cells and sexual reproduction; one of the earliest widely accepted complex multicellular eukaryotes |
| ~1.0 Ga | Ourasphaira (fungal-like fossils) | Possible early fungi; interpretation under study |
| ~0.8–0.7 Ga | Vase-shaped microfossils, probable early animals or protists | Debated |
| ~0.609 Ga | Weng'an biota (Doushantuo Formation) | Possible animal embryos or other eukaryotes; contested |
| ~0.575–0.539 Ga | Ediacaran biota (*Dickinsonia*, *Charnia*) | Large soft-bodied organisms; many are probably early animals, though some may be extinct lineages |
| ~0.541 Ga | Cambrian radiation | Rapid appearance of many animal body plans |
| ~0.47–0.43 Ga | Land plant spores | Early land plants |
| ~0.43–0.41 Ga | Earliest macrofossil fungi (e.g., *Prototaxites*) | Large organisms of debated identity, possibly fungal |

**Environmental context.** Oxygen levels rose in steps, including during the Neoproterozoic Oxygenation Event (about 800 to 550 Ma). Higher oxygen could have enabled larger bodies by allowing more efficient energy metabolism and relaxing diffusion limits. However, some evidence suggests animals could have arisen at low oxygen levels, so oxygen may have been permissive and not the sole trigger [Inference]. Other hypotheses link multicellularity to **Snowball Earth** glaciations (about 720 to 635 Ma), ecological escalation through predation, and nutrient availability (such as phosphorus). None has been conclusively confirmed.

### Models and Hypotheses for Origin

| Hypothesis | Core idea | Status |
| --- | --- | --- |
| Colonial theory (Haeckel) | Colonies of flagellated cells became integrated; supported by choanoflagellate-like cells in sponges | Widely favored for animals; many details revised |
| Syncytial theory | Multinucleate protists subdivided into cells | Less supported for animals; relevant to some other lineages |
| Symbiotic theory | Symbiosis among different unicellular organisms gave rise to animals | Weak support for animals; endosymbiosis explains organelles |
| Gene-first / toolkit-first | Genes for multicellularity existed in unicellular ancestors and were co-opted | Supported by comparative genomics |
| Ecology-first | Selection (predation, resource gradients) first, genetics later | Supported by experimental evolution |
| Sex-first / life cycle-first | Life-cycle changes drive group formation | Subject of ongoing modeling |

**Colonial theory and developmental stages.** The "blastaea" or "gastraea" ideas of Haeckel proposed that animals evolved from a hollow ball of flagellated cells. Modern versions, such as the **choanoblastaea** hypothesis, retain the idea of a spherical colony of choanoflagellate-like cells, but the details are [Speculation].

### Methods for Studying the Origin of Multicellularity

| Approach | Purpose |
| --- | --- |
| Comparative genomics and transcriptomics | Identify gene families and regulatory changes across unicellular and multicellular relatives |
| Phylogenomics | Establish relationships and test independence of origins |
| Molecular clocks | Date divergences with fossil calibrations |
| Experimental evolution | Observe the evolution of clusters and division of labor |
| Mathematical and computational modeling | Test conditions for cooperation, group selection, and developmental stability |
| Paleontology and geochemistry | Constrain timing and environment |
| Functional genetics (CRISPR, transgenics) | Test the role of candidate genes in non-model species such as *Capsaspora* and *Salpingoeca* |
| Single-cell sequencing and imaging | Resolve cell types and developmental trajectories in early-branching organisms |

**Example**

```bash
# Illustrative comparative-genomics workflow for adhesion gene families
# (software options and versions may vary)

# 1. Build or obtain a profile HMM for a domain of interest (e.g., cadherin repeat)
hmmbuild cadherin.hmm cadherin_seed.sto

# 2. Search proteomes of unicellular and multicellular species
for f in proteomes/*.faa; do
  base=$(basename ''$f" .faa)
  hmmsearch --cpu 4 --domtblout "results/${base}.domtbl'' cadherin.hmm ''$f" > /dev/null
done

# 3. Count significant hits per species (e-value < 1e-5) from domain table output
for f in results/*.domtbl; do
  base=$(basename ''$f" .domtbl)
  n=$(grep -v '^#' ''$f" | awk '$7 < 1e-5' | wc -l)
  echo -e "${base}\t${n}"
done > cadherin_counts.tsv

# 4. Infer orthogroups across species and map presence/absence onto a species tree
orthofinder -f proteomes -t 8 -a 4
```

Gene presence alone does not prove similar function, so follow-up experiments or expression analysis are needed.

### Summary Comparison of Independent Origins

| Lineage | Route | Differentiation | Approx. origin (uncertain) | Key mechanisms |
| --- | --- | --- | --- | --- |
| Animals | Clonal | Many cell types | ~800–600 Ma | Cadherins, integrins, Wnt/Notch, expanded TF families |
| Land plants (and streptophyte algae) | Clonal | Many cell types | Streptophyte algae earlier; land plants ~500–470 Ma | Plasmodesmata, cell walls, auxin, apical meristems |
| Fungi (complex forms) | Clonal (hyphal, fruiting bodies) | Several tissue-like types | Multiple origins; fruiting bodies in the last ~500 Ma [Inference] | Chitin and glucan wall remodeling, hydrophobins, transcription factors |
| Red algae | Clonal | Some cell types | ≥1.05 Ga | Pit connections, ECM |
| Brown algae | Clonal | Several cell types | ~200–450 Ma [Inference] | Alginate ECM, plasmodesmata-like channels |
| Volvocine algae | Clonal | Germ-soma in *Volvox* | ~200 Ma [Inference] | ECM, cell-cycle regulation, *regA* |
| Cyanobacteria | Clonal filaments | Heterocysts | >2 Ga [Inference] | HetR, PatS, septal junctions |
| Myxobacteria / *Dictyostelium* | Aggregative | Spore vs stalk | Varied | Signal-based aggregation, kin discrimination |

### Common Misconceptions

- **"Multicellularity evolved once."** It evolved many times independently, with different genes and mechanisms.
- **"Multicellular organisms are more evolved or advanced."** Unicellular organisms are equally modern products of evolution and often dominate ecosystems by biomass and diversity (especially microbes).
- **"Multicellularity is always an advantage."** It is favored only in particular ecological contexts, and many lineages have reverted to unicellularity, for example some yeast-like fungi and certain parasites.
- **"Multicellularity requires entirely new genes."** Many components were pre-existing and co-opted from unicellular ancestors.
- **"Colonies and multicellular organisms are the same."** Colonies may lack obligate integration, differentiation, and a heritable group-level life cycle.
- **"Clonal and aggregative multicellularity yield equally complex organisms."** Complex multicellularity has so far arisen almost exclusively through the clonal route.

**Conclusion**

Multicellularity arose repeatedly because simple mechanisms (incomplete cell separation, adhesion, and shared extracellular matrices) can produce multicellular groups quickly, and ecological pressures such as predation or resource gradients can favor them. Complex multicellularity requires additional steps that stabilize the group as an individual: suppression of cheaters through clonal development and bottlenecks, cell communication, differentiation, and regulated development. Comparative genomics, experimental evolution, and the fossil record together support a view of gradual, repeated, and lineage-specific origins that often co-opted ancient genes. Open questions include the sister group of animals, the timing and environmental drivers of early multicellular life, and why complex multicellularity has been far less common than simple forms.

**Related Topics**

- Evolutionary transitions in individuality and multilevel selection theory
- Choanoflagellates and unicellular relatives of animals
- Cell adhesion molecules and the extracellular matrix
- Germ-soma differentiation and the evolution of aging
- Developmental gene regulatory networks and the origin of animal body plans
- The Ediacaran biota and the Cambrian explosion
- Origin and evolution of land plants
- Fungal fruiting body evolution
- Cancer as a breakdown of multicellular cooperation
- Experimental evolution of cooperation and cheating
- Great Oxidation and Neoproterozoic oxygenation events