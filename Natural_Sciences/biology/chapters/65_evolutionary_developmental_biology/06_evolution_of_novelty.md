## Evolution of Novelty


### Overview

**Evolutionary novelty** refers to the origin of new traits, structures, cell types, or body parts that are qualitatively distinct from anything in the ancestral lineage, as opposed to quantitative modification of existing features. The central question of the field is how such qualitatively new features arise from developmental systems that are built from conserved genes and interactions, and why some lineages produce them (an "innovation") more readily than others.

The literature has no single agreed definition. The most widely cited formulations include:

| Definition | Source | Emphasis |
| --- | --- | --- |
| A structure that is **neither homologous to any structure in the ancestral species nor serially homologous to any other structure** in the same organism | Mueller and Wagner (1991) | Homology-based, structural |
| A **new character state** that opens up a new adaptive zone or a new "ecological opportunity" (a "key innovation") | Mayr (1960), Simpson (1953) | Ecological and macroevolutionary consequence |
| The origin of a **new type of character identity**, produced by the evolution of a new developmental "character identity network" | Wagner (2014) | Gene regulatory network based |
| A qualitative change in the **phenotype-genotype map** that produces new phenotypic variation | Pigliucci; Hallgrimsson and colleagues | Variation-generating |

A key distinction is between **novelty** (the origin of a new structure or character type) and **innovation** (a novelty that has a lasting evolutionary or ecological consequence, such as enabling diversification). Many novelties are evolutionary dead ends, and not every innovation is structurally novel.

**Key Points**

- Novelty is defined in relation to **homology**: a trait is novel when it lacks a clear homologue in the ancestor.
- Novelties overwhelmingly arise from **existing genes and developmental modules**, not from newly invented genes, through **co-option**, **duplication and divergence**, **modification of regulatory networks**, and occasionally **de novo gene birth**.
- The difficulty of the problem is **variation, not selection**: selection explains why a novelty spreads, but not how the first variant arose in a system built for robust development.
- The concept is contested. Some authors argue that novelty is a matter of degree and that nearly all novelties are modifications of pre-existing structures, so a sharp category is not warranted.

---

### Foundational Concepts

#### Novelty, Homology, and Character Identity

Wagner's framework (2014, *Homology, Genes, and Evolutionary Innovation*) defines a **character** as a part of an organism that can vary independently and be individuated (such as the tetrapod forelimb, the beetle horn, or the insect wing). Its identity is maintained by a **character identity network (ChIN)**, a gene regulatory network that includes transcription factors and signaling interactions necessary for the character's developmental identity.

- **Homology** = continuity of the ChIN through descent.
- **Novelty** = origin of a new ChIN, typically by recruiting a set of regulatory interactions into a new developmental context.

#### Types of Novelty

| Type | Description | Example |
| --- | --- | --- |
| **Structural novelty** | New body part or organ | Turtle shell, beetle horns, insect wings, feathers |
| **Cell type novelty** | New differentiated cell type | Neural crest derivatives, cnidocytes, pancreatic β-cells |
| **Molecular novelty** | New protein function, pathway, or gene | Antifreeze glycoproteins, novel enzymes, de novo genes |
| **Physiological/metabolic novelty** | New biochemical capability | C4 photosynthesis, aerobic citrate use in *E. coli*, nitrogen fixation |
| **Behavioral novelty** | New behavior with heritable basis | Echolocation, eusociality |
| **Life-cycle novelty** | New developmental stage or mode | Metamorphosis, placental viviparity |

#### Key Innovation and Adaptive Radiation

A **key innovation** is a trait whose origin is associated with increased diversification rates in the lineage that bears it (for example, pharyngeal jaws in cichlids, nectar spurs in columbines, or the flowering plant's carpel). Testing the claim requires phylogenetic comparative methods that compare diversification rates between clades with and without the trait while accounting for confounders. [Inference] Many reported key innovations have not been rigorously tested, and causal relationships between innovation and diversification are often uncertain.

---

### The Problem of Novelty

#### Why Novelty Is Hard

1. **Robustness**: Developmental systems are buffered, so small mutations usually do not produce qualitatively new phenotypes.
2. **Integration and constraint**: Developmental modules are interdependent, and changes often have pleiotropic costs.
3. **Adaptive valley**: Intermediate forms of a complex structure might not be functional or selectively advantageous ("What good is half a wing?").
4. **Origin of variation**: A new trait must be produced by a genetic and developmental change, and selection cannot act on a trait that does not yet exist.

#### Proposed Resolutions

| Principle | Explanation |
| --- | --- |
| **Functional shift (pre-adaptation / exaptation)** | Intermediates were functional for a different purpose (Gould and Vrba, 1982) |
| **Gradual accumulation of small changes** | Continuous variation in developmental parameters can produce large phenotypic differences through threshold effects |
| **Modularity and reuse** | Existing modules can be redeployed without inventing new genes |
| **Developmental plasticity and genetic assimilation** | Environmentally induced variants can be stabilized genetically |
| **Facilitated variation (Gerhart and Kirschner)** | Conserved core processes and weak regulatory linkages make phenotypic variation more likely to be viable |
| **Neutral networks and cryptic variation** | Accumulation of neutral variation increases the range of accessible phenotypes |

```mermaid
flowchart TD
    A[Ancestral developmental system] --> B[Source of variation]
    B --> B1[Gene duplication and divergence]
    B --> B2[Regulatory rewiring and co-option]
    B --> B3[Horizontal gene transfer and symbiosis]
    B --> B4[De novo gene birth]
    B --> B5[Developmental plasticity and genetic assimilation]
    B1 --> C[New developmental variant]
    B2 --> C
    B3 --> C
    B4 --> C
    B5 --> C
    C --> D[Selection acts on function]
    D --> E[Refinement and integration]
    E --> F[New character identity network: novelty]
    F --> G[Ecological opportunity: possible key innovation and radiation]
```

---

### Mechanisms Generating Novelty

#### 1. Gene Duplication and Divergence

Duplicated genes provide raw material: one copy retains the original function while the other can acquire new functions (neofunctionalization) or partition the ancestral functions (subfunctionalization).

| Example | Novelty |
| --- | --- |
| **Vertebrate Hox, Pax, Sox, and Fox family expansion** | Increased regulatory capacity for elaboration of vertebrate body plans |
| **Opsin duplications** | Trichromatic color vision in primates |
| **Globin duplications** | Hemoglobin with cooperative oxygen binding |
| **Pancreatic ribonuclease duplication in leaf-eating monkeys** | Digestive RNase adapted to a low-pH foregut environment |
| **Antifreeze glycoprotein (AFGP) in Antarctic notothenioid fish** | Arose from a trypsinogen-like gene (through partial de novo origin) |

The duplication-divergence-amplification process is discussed in more detail in the context of protein function evolution; here it is a source of genetic novelty that feeds developmental novelty.

#### 2. Co-option (Recruitment)

**Co-option** is the deployment of an existing gene, network, or module in a new developmental context. It is arguably the most common source of morphological novelty.

**Mechanisms of co-option:**

- **Enhancer evolution**: A new enhancer (or a modified existing one) drives expression of a regulatory gene in a new tissue.
- **Recruitment of an upstream regulator**: A transcription factor is expressed in a new domain and brings its downstream targets along.
- **Network plug-in**: A pre-wired subcircuit (for example, an appendage-outgrowth or pigmentation module) is connected to a new input.

**Example: Butterfly Eyespots**

Eyespots on the wings of nymphalid butterflies (for example, *Bicyclus anynana*) involve expression of genes such as *Distal-less*, *engrailed*, *Notch*, *spalt*, and *hedgehog*, several of which function in appendage patterning and wing-margin formation elsewhere. This is consistent with co-option of a pre-existing signaling and patterning network to form a new pattern element. [Inference] The exact ancestral network that was co-opted, and whether it was appendage-patterning, wing-margin, or another network, remains under investigation.

**Example: Beetle Horns**

Head and thoracic horns in scarab beetles (*Onthophagus* and others) are outgrowths that appear to use genes from appendage-patterning networks (for example, *Dll*, *dac*, *homothorax*), with thoracic horns involving genes associated with wing development. Horn development is also strongly regulated by nutrition and hormonal signaling (insulin/IGF and juvenile hormone), linking novelty with developmental plasticity. [Inference] Horns are considered evolutionary novelties by some authors but arguably serial-homologue-derived by others, which highlights the definitional ambiguity.

**Example: Vertebrate Cranial Neural Crest**

The **neural crest** is a vertebrate-specific cell population that gives rise to cranial skeleton, pigment cells, and peripheral neurons. Its gene regulatory network (including *Snail*, *FoxD3*, *Sox9/10*, *Twist*, and *AP-2*) shows components present in non-vertebrate chordates and other animals, suggesting assembly of the neural crest network by **co-option and rewiring** of pre-existing regulators (for example, those of the neural plate border). Amphioxus and tunicates have cells with partial neural-crest-like properties (for example, migratory pigment cells in ascidians, as reported in some studies). [Inference] The degree of neural crest novelty versus elaboration of ancestral programs is discussed.

#### 3. Regulatory Rewiring

Changes in cis-regulatory elements and network connections can generate new expression patterns and thus new structures:

- **Enhancer gain**: New binding sites created by mutation in non-coding sequence.
- **Enhancer co-option from transposable elements**: TE-derived enhancers, promoters, and insulators contribute to novel regulatory functions (for example, in mammalian placental gene regulation, and in the evolution of the interferon response and pregnancy-associated genes).
- **Changes in transcription factor-target relationships**: New downstream targets recruited into the TF's regulon.

**Example: Mammalian Pregnancy**

Studies of the evolution of the endometrial stromal cell transcriptome indicate that **TE-derived regulatory elements** contributed to the origin of genes expressed at the maternal-fetal interface and to the evolution of pregnancy-associated regulation in eutherian mammals. The role of endogenous retrovirus-derived genes (for example, *syncytin*) in placenta formation is also an example of **molecular domestication**. [Inference] The extent to which TEs drove the origin of pregnancy as opposed to modifying an already-emerging system is under debate.

#### 4. Horizontal Gene Transfer and Symbiosis

| Mechanism | Example |
| --- | --- |
| **Endosymbiosis** | Mitochondria and plastids, giving eukaryotes aerobic respiration and photosynthesis |
| **Horizontal gene transfer (HGT)** | Acquisition of genes for plant cell wall degradation in beetles and nematodes; carotenoid biosynthesis genes in aphids and spider mites (reported in genomic studies) |
| **Symbiont-derived traits** | Nutritional symbionts (for example, *Buchnera* in aphids) extending diet; bioluminescence in squid-*Vibrio* associations |
| **Kleptoplasty** | Retention of functional plastids from ingested algae in sacoglossan sea slugs (the degree to which gene transfer supports long-term function is debated) |

#### 5. De Novo Gene Origination

Novel genes can arise from previously non-coding DNA through mutation that creates open reading frames, promoters, and splice sites, forming **proto-genes**. Fraction and functional significance of de novo genes are debated, but examples include:

- Yeast *BSC4* (roles in DNA repair under nutrient limitation in some studies).
- Mammalian and primate-specific genes with roles in brain development (for example, reported de novo genes and human-specific duplications such as *NOTCH2NL*, which derive from duplication rather than de novo origin and impact cortical progenitor behavior).
- Antifreeze protein genes in Arctic cod (*Boreogadus saida*, *Gadus*), which arose de novo from noncoding sequence, in contrast to the duplication-derived antifreeze in Antarctic notothenioids.

#### 6. Developmental Plasticity and Genetic Assimilation

The **plasticity-first hypothesis** (West-Eberhard, 2003) proposes that novel phenotypes often first arise as environmentally induced variants (phenotypic accommodation) and are later stabilized genetically. Mechanisms include:

- **Genetic accommodation**: Selection on the regulation and threshold of the plastic response.
- **Genetic assimilation** (Waddington): A trait that was environmentally induced becomes constitutively expressed after selection.

**Example: Waddington's Crossveinless Wing**

Waddington's experiments on *Drosophila* showed that heat-shock-induced crossveinless wing phenotypes could, after selection over several generations, appear without the heat shock. [Inference] Interpretations invoking Hsp90-buffered cryptic variation (Rutherford and Lindquist) link this to release of accumulated variation under stress, and the generality of plasticity-led evolution in nature continues to be tested.

**Example: Spadefoot Toad Tadpole Morphs**

Spadefoot toad (*Spea*) tadpoles show diet-induced omnivore and carnivore morphs, and the carnivore morph has evolved genetic predisposition in some populations, consistent with plasticity-first evolution. [Inference] The importance of plasticity-first processes in generating novelty is an active area of research.

#### 7. Developmental Bias and Facilitated Variation

Developmental systems generate variation non-randomly. **Developmental bias** refers to the tendency of a developmental system to produce some phenotypes more readily than others. Bias can facilitate the repeated evolution of similar novelties (for example, repeated origin of digit reduction, wing patterns, or lateral-plate reduction in stickleback).

| Concept | Meaning |
| --- | --- |
| **Facilitated variation** | Conserved core processes with weak regulatory linkage allow many viable phenotypic variants from few genetic changes |
| **Exploratory processes** | Microtubule dynamics, angiogenesis, and neural wiring adapt flexibly to new conditions without genetic reprogramming |
| **Threshold traits** | Continuous underlying variables produce discrete phenotypes above a threshold |

---

### Case Studies of Novelty

#### The Turtle Shell

The turtle shell is a classic example of a complex evolutionary novelty, combining a dorsal carapace and ventral plastron. Fossil evidence (for example, *Eunotosaurus*, *Odontochelys semitestacea*, *Pappochelys*, and *Eorhynchochelys*) documents stages in shell evolution:

| Fossil | Feature |
| --- | --- |
| ***Eunotosaurus africanus*** | Broadened ribs, reduced intercostal muscles (proposed as an early stage) |
| ***Pappochelys rosinae*** | Broad ribs and gastralia forming a proto-plastron |
| ***Odontochelys semitestacea*** | Fully formed plastron, incomplete carapace (only neural plates and broadened ribs), and teeth |
| ***Proganochelys*** | More complete shell with carapace and plastron |

Developmentally, the carapace forms by a distinctive process: the ribs grow laterally into the dermis rather than ventrally, forming a **carapacial ridge** (CR) that redirects rib growth, with the ribs positioned dorsal to the scapula (the shoulder girdle lies inside the rib cage, an unusual arrangement). The carapacial ridge expresses genes such as *Fgf10*, *Fgf8*, *Lef1*, and *Wnt* pathway components. [Inference] The proposed developmental scenario involves recruitment of appendage-patterning signaling (FGF and Wnt) into the dorsal body wall, but the specific evolutionary sequence and the role of regulatory versus other changes continue to be studied.

#### Feathers

Feathers are a novelty of theropod dinosaurs and birds, with fossil evidence indicating that filamentous integumentary structures preceded modern flight feathers.

| Stage (Prum and Brush, developmental model) | Description |
| --- | --- |
| **Stage I** | Origin of the hollow cylinder (follicle) and undifferentiated collar |
| **Stage II** | Barb ridges forming a tuft of unbranched barbs |
| **Stage III** | Helical growth of barb ridges and formation of a rachis (central shaft), giving a pennaceous form |
| **Stage IV / V** | Differentiation of barbules and closed pennaceous vane; asymmetric vane |

The model proposes a **developmental** sequence in which each new stage arose from a novel developmental mechanism, and it was proposed to correspond, in part, to the fossil sequence of feather types. Feather developmental genes (for example, *Shh*, *Bmp*, *Wnt/β-catenin*, *Notch*, and keratin genes of the beta-keratin family) are co-opted from general skin appendage development. [Inference] The correspondence between developmental stages and the fossil record is debated, and the original function of feathers (insulation, display, or others) is not settled.

#### Insect Wings

The origin of insect wings (discussed also in the context of appendage evolution) is an example of debate about novelty versus modification: the **dual-origin** model argues that wing tissue combines dorsal (tergal) and lateral (pleural, possibly leg-exite-derived) contributions, which would make the wing a composite of pre-existing tissues that acquired a new developmental identity.

#### Cell Type Novelties: Nematocysts and Pancreatic Beta Cells

- **Cnidocytes (stinging cells)** are a defining novelty of cnidarians, and their development involves genes such as *Nematostella* *NvSox*, *NvPaxA*, and *Hes/Notch* signaling in patterning cnidocyte differentiation, linked to neurogenic programs. [Inference] Their evolutionary origin is proposed to involve neural cell types and secretory programs.
- **Pancreatic beta cells** produce insulin and are found in vertebrates; insulin-producing cells with different developmental origins exist in invertebrates (for example, neuroendocrine insulin-producing cells in *Drosophila*), which raises the question of the origin and homology of cell types.

**Sister cell type model (Arendt):** New cell types can arise through **duplication and divergence of cell-type regulatory programs**, analogous to gene duplication. Cell types are defined by **core regulatory complexes (CoRCs)** of transcription factors, and evolutionary divergence occurs when a cell type splits into sister types with partially shared and partially distinct CoRCs. Single-cell RNA-seq studies across animals now provide data to test cell type homology hypotheses.

#### C4 Photosynthesis

C4 photosynthesis is a physiological novelty that evolved independently more than 60 times in angiosperms, mostly by **recruitment of pre-existing genes** (for example, carbonic anhydrase, PEP carboxylase, NADP-malic enzyme) into new expression patterns (mesophyll and bundle sheath cells) and by changes in leaf anatomy. Many independent origins support the idea that the path to C4 is evolutionarily accessible from ancestors with precursor traits (for example, enlarged bundle sheath cells, C2 photosynthesis). [Inference] The role of preconditions and the ordering of trait acquisition are actively studied, and the "enabling" traits are debated.

#### Aerobic Citrate Use in *E. coli* (Long-Term Evolution Experiment)

In Richard Lenski's Long-Term Evolution Experiment (LTEE), one of twelve populations evolved the ability to use citrate aerobically after about 31,500 generations. Analysis showed three phases:

1. **Potentiation**: Earlier mutations (historical contingency) made the innovation more likely.
2. **Actualization**: A mutation that placed the *citT* transporter under the control of a promoter active in aerobic conditions (a gene duplication that created a new regulatory arrangement).
3. **Refinement**: Later mutations improved citrate use.

The system is a laboratory demonstration of **historical contingency**, **duplication-mediated regulatory novelty**, and the stepwise nature of innovation. Replaying the experiment from frozen samples showed that some earlier generations had higher probability of evolving the trait, consistent with potentiation.

---

### Evolvability and the Conditions Favoring Novelty

**Evolvability** is the capacity of a lineage to generate heritable, adaptive phenotypic variation.

| Factor | Effect on Novelty |
| --- | --- |
| **Modularity** | Semi-independent modules can be modified or redeployed without disrupting the whole |
| **Robustness / neutrality** | Neutral networks accumulate cryptic variation, expanding the range of accessible phenotypes |
| **Weak regulatory linkage** | Facilitates recombination of regulatory connections |
| **Pleiotropy** | High pleiotropy constrains coding change and favors cis-regulatory routes |
| **Gene and genome duplication** | Provide redundant material for divergence |
| **Standing genetic variation** | Provides raw material for rapid response |
| **Developmental plasticity** | May reveal or select for new phenotypes |
| **Ecological opportunity** | Unoccupied niches promote diversification after novelty appears |
| **Population structure and size** | Affect the fixation of new variants |

#### Fitness Landscape View

The evolution of a novelty can be modeled as a walk on a fitness landscape in which novelty requires crossing a fitness valley or traversing a **neutral network** to reach a new region of phenotype space. In a simple model, the rate at which a population crosses a valley of depth $s$ (deleterious intermediate) via stochastic tunneling depends on the mutation rate $\mu$ and population size $N$:

$$\text{rate} \propto N \mu^{2} \frac{1}{s}$$

for a two-step pathway where the first mutation is deleterious with selection coefficient $s$ and the second restores fitness. [Inference] This is a simplified approximation, valid for a limited parameter range; the actual dynamics depend on recombination, epistasis, population structure, and the topology of the genotype network.

---

### Detecting and Testing Novelty

| Approach | Purpose |
| --- | --- |
| **Phylogenetic character mapping** | Reconstruct the origin of a trait on a phylogeny and determine whether it lacks an ancestral homologue |
| **Fossil record and CT imaging** | Document intermediate stages and anatomical transitions |
| **Comparative developmental genetics** | Compare gene expression and function of the trait across species (in situ hybridization, single-cell RNA-seq) |
| **Comparative genomics** | Identify lineage-specific genes, duplications, HGT, and regulatory elements |
| **Regulatory genomics (ATAC-seq, ChIP-seq, Hi-C)** | Identify enhancers active in the novel structure |
| **Functional genomics (CRISPR/Cas9, RNAi)** | Test necessity and sufficiency of candidate genes and enhancers |
| **Ancestral sequence reconstruction** | Test the properties of ancestral proteins and regulatory elements |
| **Experimental evolution** | Observe the origin of novelties in real time (for example, the LTEE) |
| **Cell-type phylogenetics with single-cell data** | Infer cell type homology and divergence |
| **Comparative diversification analysis** | Test the association of key innovations with diversification rates (BiSSE, HiSSE, and related models) |

#### Example: Testing a Key Innovation's Effect on Diversification (Conceptual, R)

```r
library(diversitree)

# tree: time-calibrated phylogeny; states: vector of 0/1 trait states named by tip
lik <- make.bisse(tree, states)
p0  <- starting.point.bisse(tree)
fit_full <- find.mle(lik, p0)                       # speciation and extinction can differ by state

lik_null <- constrain(lik, lambda1 ~ lambda0, mu1 ~ mu0)  # no trait effect on diversification
fit_null <- find.mle(lik_null, p0[argnames(lik_null)])

anova(fit_null, full = fit_full)
```

**Output**

The `anova` call compares the constrained model (no difference in speciation or extinction between trait states) to the full model using a likelihood-ratio test. A significantly better fit of the full model suggests state-dependent diversification, but conclusions require caution: BiSSE-type models are sensitive to tree size and shape, can show high false-positive rates under some conditions (especially with one or few origins of the trait), and hidden-state models (for example, HiSSE) are used to account for unmeasured factors. Package functions and defaults may vary by version.

#### Example: Identifying Lineage-Specific Genes (Sketch)

```bash
# 1. Cluster proteomes from many species into orthologous groups
orthofinder -f proteomes/ -t 8 -a 4

# 2. Extract orthogroups present only in the focal lineage
python filter_lineage_specific.py Orthogroups.tsv focal_species.txt > lineage_specific_OGs.tsv

# 3. Check for homology in non-coding sequence of outgroups (potential de novo origin)
tblastn -query lineage_specific_proteins.faa -db outgroup_genome -evalue 1e-3 -outfmt 6 > tblastn_hits.tsv
```

**Output**

The workflow yields orthogroups restricted to the focal lineage and a list of hits in outgroup genomic sequence. A lineage-specific gene with a syntenic non-coding match in outgroups is a candidate for de novo origin, whereas a gene with distant homologues may reflect rapid divergence or annotation gaps. Absence of detectable homology does not prove de novo origin, because rapidly evolving genes can lose detectable similarity; validation requires synteny analysis, expression data, and functional assays. Tool defaults and options may vary.

---

### Illustration: Routes to Evolutionary Novelty

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 350" role="img" aria-label="Major routes generating evolutionary novelty converge on a new character identity network">
<title>Routes to Evolutionary Novelty (svg_diagram)</title>
<rect width="680" height="350" fill="#ffffff" stroke="#cccccc" />
<text x="340" y="24" text-anchor="middle" font-family="Arial" font-size="15" font-weight="bold">Routes to Evolutionary Novelty (svg_diagram)</text>

<rect x="30" y="55" width="170" height="36" fill="#e8f0fe" stroke="#333" />
<text x="115" y="78" text-anchor="middle" font-family="Arial" font-size="12">Gene duplication + divergence</text>
<rect x="30" y="105" width="170" height="36" fill="#e8f0fe" stroke="#333" />
<text x="115" y="128" text-anchor="middle" font-family="Arial" font-size="12">Co-option of modules</text>
<rect x="30" y="155" width="170" height="36" fill="#e8f0fe" stroke="#333" />
<text x="115" y="178" text-anchor="middle" font-family="Arial" font-size="12">Regulatory rewiring / TE enhancers</text>
<rect x="30" y="205" width="170" height="36" fill="#e8f0fe" stroke="#333" />
<text x="115" y="228" text-anchor="middle" font-family="Arial" font-size="12">HGT and symbiosis</text>
<rect x="30" y="255" width="170" height="36" fill="#e8f0fe" stroke="#333" />
<text x="115" y="278" text-anchor="middle" font-family="Arial" font-size="12">De novo genes, plasticity-first</text>

<line x1="200" y1="73" x2="330" y2="170" stroke="#666" stroke-width="2" />
<line x1="200" y1="123" x2="330" y2="170" stroke="#666" stroke-width="2" />
<line x1="200" y1="173" x2="330" y2="173" stroke="#666" stroke-width="2" />
<line x1="200" y1="223" x2="330" y2="176" stroke="#666" stroke-width="2" />
<line x1="200" y1="273" x2="330" y2="180" stroke="#666" stroke-width="2" />

<rect x="330" y="135" width="150" height="80" fill="#fde2c0" stroke="#333" stroke-width="2" />
<text x="405" y="165" text-anchor="middle" font-family="Arial" font-size="12" font-weight="bold">New variant</text>
<text x="405" y="183" text-anchor="middle" font-family="Arial" font-size="12">+ selection on</text>
<text x="405" y="199" text-anchor="middle" font-family="Arial" font-size="12">function</text>

<line x1="480" y1="175" x2="540" y2="175" stroke="#333" stroke-width="3" />
<polygon points="540,168 556,175 540,182" fill="#333" />

<rect x="556" y="125" width="110" height="100" fill="#cfe8cb" stroke="#333" stroke-width="2" />
<text x="611" y="155" text-anchor="middle" font-family="Arial" font-size="12" font-weight="bold">Novelty</text>
<text x="611" y="173" text-anchor="middle" font-family="Arial" font-size="11">new character</text>
<text x="611" y="189" text-anchor="middle" font-family="Arial" font-size="11">identity network</text>
<text x="611" y="207" text-anchor="middle" font-family="Arial" font-size="11">(possible key innovation)</text>

<text x="340" y="325" text-anchor="middle" font-family="Arial" font-size="12">Multiple sources of variation feed a common outcome: a new, individuated, heritable character.</text>

</svg>

---

### Debates and Open Questions

- **Is novelty a meaningful category?** Critics argue that because every structure derives from a pre-existing one, novelty is a matter of degree and that sharp categorization can be arbitrary. Proponents argue that a distinct explanatory framework is needed for the origin of characters, as opposed to their variation.
- **Genetic versus developmental explanation.** Some emphasize new genes and mutations of large effect, whereas others emphasize reorganization of existing regulatory networks. Evidence supports both in different cases, with regulatory reorganization and co-option being more frequently documented for morphological novelties.
- **Plasticity-first evolution.** Whether environmentally induced variants commonly precede genetic change and how often genetic assimilation occurs in nature are debated.
- **Role of neutral and cryptic variation.** The degree to which accumulated cryptic variation contributes to novelty is uncertain.
- **Macroevolution vs. microevolution.** The extent to which novelty and major transitions require processes beyond those studied in populations (for example, hierarchical or macroevolutionary mechanisms) is contested; many evolutionary biologists hold that population-genetic processes are sufficient given developmental constraints and long timescales.
- **Cell type evolution.** Criteria for cell type homology and the mechanisms of cell type origination are areas of active development with single-cell data.
- **Ecological context.** Whether novelties cause diversification or are recruited after ecological opportunity arises (or both) is difficult to resolve, since historical contingency and extinction complicate inference.

---

### Common Pitfalls and Caveats

- **Novelty claims depend on homology assessments.** If the ancestral homologue is later identified, a "novelty" may be reclassified as a modification.
- **Correlation of expression with function.** Shared expression of toolkit genes in a novel structure does not prove co-option of a specific network without functional evidence.
- **"Key innovation" causality.** Association between a trait and high diversity does not prove that the trait caused diversification; confounding traits and biogeographic factors are common.
- **Missing intermediates.** Absence of intermediate fossils may reflect preservation bias, not saltational origin.
- **Selection versus origin of variation.** Explanations that address only selective advantage do not answer how the variants first arose.
- **Terminology drift.** The words "innovation," "novelty," "exaptation," and "co-option" are used inconsistently, so definitions should be specified.
- **Just-so stories.** Adaptive scenarios for the origin of a structure require tests and should be treated as hypotheses.

Results described here may vary by lineage, trait, and analytical approach.

---

**Conclusion**

Evolutionary novelty arises when existing genetic and developmental resources are reorganized into new, individuated characters. The major routes include gene duplication and divergence, co-option of regulatory modules, regulatory rewiring (including transposable element-derived elements), horizontal gene transfer and symbiosis, de novo gene origin, and plasticity-mediated changes that are later stabilized. Case studies such as the turtle shell, feathers, butterfly eyespots, C4 photosynthesis, and the *E. coli* citrate innovation show that novelty commonly emerges through stepwise changes involving potentiating events, functional shifts, and refinement. Conceptual debates about definitions, the role of plasticity, and the link between innovation and diversification remain active, and rigorous inference depends on phylogenetic context, functional tests, and careful treatment of homology.

**Related Topics**

- Co-option and Deep Homology
- Regulatory Change and Morphological Evolution
- Developmental Toolkit Genes
- Gene Duplication and Neofunctionalization
- De Novo Gene Origination
- Exaptation and Functional Shift
- Developmental Plasticity and Genetic Assimilation
- Evolvability, Robustness, and Modularity
- Key Innovations and Adaptive Radiation
- Cell Type Evolution and Single-Cell Comparative Approaches
- Historical Contingency and Experimental Evolution