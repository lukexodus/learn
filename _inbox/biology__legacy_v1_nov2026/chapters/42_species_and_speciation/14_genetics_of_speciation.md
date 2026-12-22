## Genetics of Speciation


### Overview and Scope

The **genetics of speciation** is the study of the genetic changes that cause reproductive isolation to evolve between diverging populations. It asks how many genes are involved, how large their effects are, what molecular functions they have, which evolutionary forces fixed them, how they are arranged in the genome, and how they interact with gene flow.

**Reproductive isolation (RI)** is any barrier that reduces gene flow between populations. **Prezygotic barriers** act before fertilization (habitat, timing, mating behavior, mechanical and gametic incompatibility). **Postzygotic barriers** act after fertilization (hybrid inviability, hybrid sterility, and hybrid breakdown in later generations). **Intrinsic** isolation is independent of environment and arises from incompatible gene combinations. **Extrinsic** isolation depends on the environment, as when hybrids are poorly adapted to the parental habitats.

**Key Points**

- Speciation is rarely caused by one event. RI usually accumulates through many substitutions that interact through epistasis (gene–gene interaction) and, in some systems, through large-effect loci.
- Genes underlying RI fall into recurring functional classes: genome-defense and conflict genes, sex and meiosis genes, mating-signal genes, gamete-recognition genes, and ecological-adaptation genes.
- The genomic distribution of divergence is shaped by selection, recombination, gene flow, and chromosomal structure, and it must be interpreted with care.
- The field relies on crosses, quantitative trait locus (QTL) mapping, population genomics, hybrid-zone analysis, and functional genetics.

### Genetic Architecture of Reproductive Isolation

**Genetic architecture** is the number, effect sizes, dominance, epistasis, linkage, and genomic positions of the loci contributing to a trait. For RI, the main architectural questions are:

| Property | Question | Typical findings (variable across systems) |
| --- | --- | --- |
| Number of loci | Few genes or many? | Young pairs can have a few major loci. Older pairs and some Drosophila hybrid sterility often involve many loci [estimates vary by method and taxon]. |
| Effect size | Large or small? | Mixed. Major-effect loci exist alongside many small-effect loci. |
| Dominance | Recessive or dominant? | Many hybrid incompatibilities are recessive, which matters for Haldane's rule. |
| Epistasis | Single-gene or interacting? | Postzygotic incompatibilities are overwhelmingly interactions among loci. |
| Linkage | Are loci clustered? | Clustering in low-recombination regions (inversions, centromeres, sex chromosomes) helps barriers persist under gene flow. |
| Pleiotropy | Does one gene affect several barriers? | Pleiotropy can make speciation easier (see magic traits below). |

### The Dobzhansky–Muller Model

#### Concept

Bateson (1909), Dobzhansky (1937), and Muller (1942) independently described how two populations can diverge without either passing through a low-fitness state. Start with an ancestral population with genotype $aabb$ at two loci. After the populations separate:

1. Population 1 fixes a new allele $A$ at locus 1. $A$ has been tested only against $b$ and works well with it.
2. Population 2 fixes a new allele $B$ at locus 2. $B$ has been tested only against $a$ and works well with it.
3. An $F_1$ hybrid ($AaBb$) is the first genome in which $A$ and $B$ meet. If they interact badly, the hybrid has reduced fitness.

A **Dobzhansky–Muller incompatibility (DMI)** is such a negative epistatic interaction between alleles that arose in different lineages. Each substitution is neutral or beneficial in its own genetic background, so no fitness valley has to be crossed. This is the central explanation for intrinsic postzygotic isolation.

```mermaid
flowchart TD
    A["Ancestor: a a b b"] --> B["Lineage 1: allele A fixes, genotype A A b b"]
    A --> C["Lineage 2: allele B fixes, genotype a a B B"]
    B --> D["F1 hybrid: A a B b"]
    C --> D
    D --> E["A and B are brought together for the first time"]
    E --> F["Negative epistasis: reduced hybrid viability or fertility"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-labelledby="dm-title">
<title id="dm-title">Dobzhansky–Muller Incompatibility (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Dobzhansky–Muller Incompatibility (svg_diagram)</text>
<rect x="220" y="45" width="200" height="50" rx="6" fill="#eaf2f8" stroke="#1f4e79" stroke-width="2" />
<text x="320" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Ancestral population</text>
<text x="320" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">a a b b</text>
<line x1="270" y1="95" x2="150" y2="158" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="370" y1="95" x2="490" y2="158" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="160" width="220" height="60" rx="6" fill="#eafaf1" stroke="#1e8449" stroke-width="2" />
<text x="150" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Lineage 1: A A b b</text>
<text x="150" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">A fixes; tested only with b</text>
<rect x="380" y="160" width="220" height="60" rx="6" fill="#fef5e7" stroke="#b9770e" stroke-width="2" />
<text x="490" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Lineage 2: a a B B</text>
<text x="490" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">B fixes; tested only with a</text>
<line x1="150" y1="220" x2="270" y2="288" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="490" y1="220" x2="370" y2="288" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<rect x="220" y="290" width="200" height="50" rx="6" fill="#fdedec" stroke="#c0392b" stroke-width="2" />
<text x="320" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">F1 hybrid</text>
<text x="320" y="329" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">A a B b</text>
<text x="320" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">Alleles A and B have never co-occurred in one genome: reduced hybrid fitness</text>
</svg>

#### Properties and Predictions

- **Asymmetry**: incompatibilities often depend on the direction of the cross, because they can involve maternally inherited elements (mitochondria, chloroplasts, maternal-effect genes) or sex chromosomes. Reciprocal crosses can therefore differ in outcome.
- **Recessivity and dominance**: some DMIs are expressed only when the interacting alleles are homozygous or hemizygous, which becomes important in later hybrid generations and for the hemizygous sex.
- **Snowball effect**: the number of DMIs is expected to grow faster than linearly with divergence time (Orr, 1995). If lineage 1 has fixed $a_1$ substitutions and lineage 2 has fixed $a_2$ substitutions at different loci, and each cross-lineage pair has probability $p$ of being incompatible, then:

$$E[I] \approx p\,a_1 a_2$$

With $a_1 = a_2 = K/2$ for total divergence $K$, this gives $E[I] \approx pK^2/4$. The number of DMIs therefore increases roughly with the square of divergence, which means speciation can accelerate. If an incompatibility involves $n$ loci, the expected number grows roughly as $K^n$, so complex incompatibilities accumulate even faster (Orr, 1995). Because there are more ways for complex incompatibilities to arise, they can evolve even when each pairwise combination is rarely harmful. The simple formula is a model simplification. Real values depend on the genetic details of each system.

- **Probability of at least one DMI**: if incompatibilities are rare and independent, $P(\geq 1) \approx 1 - e^{-E[I]}$.
- **Ridges and holey landscapes**: Gavrilets (2004) pointed out that in high-dimensional genotype space, fit genotypes form connected networks. Populations can drift along these networks, and their separation yields incompatibilities, with no valley crossing.

#### Adaptive versus Neutral Origins

DMIs can arise from drift, from selection on each lineage's own substitutions, or from genetic conflict. Many known incompatibility genes show signatures of positive selection (elevated nonsynonymous divergence relative to synonymous divergence), which suggests that conflict and adaptation, and not only drift, supply many of the substitutions (Presgraves, 2010). Drift-driven divergence cannot be ruled out in specific cases.

### Haldane's Rule and the Large-X Effect

**Haldane's rule** (Haldane, 1922): when one sex is absent, rare, or sterile among the $F_1$ hybrids of two animal species, it is the heterogametic sex (XY males in mammals and flies, ZW females in birds and Lepidoptera). In *Drosophila*, for example, a cross of *D. melanogaster* females with *D. simulans* males produces viable but sterile hybrid females and inviable hybrid males. The rule holds across many animal groups, though exceptions occur.

The main explanations, which are not mutually exclusive, are:

1. **Dominance theory**: X-linked (or Z-linked) recessive incompatibility alleles are hemizygous and therefore exposed in the heterogametic sex but masked in the homogametic sex (Turelli & Orr, 1995).
2. **Faster-male theory**: genes expressed in the male germline, such as those involved in spermatogenesis, diverge faster than other genes, perhaps because of sexual selection and sperm competition. This predicts male sterility evolving first, regardless of which sex is heterogametic.
3. **Faster-X theory**: if beneficial mutations are often recessive, the X evolves faster than autosomes because recessive beneficial mutations on the X are exposed to selection in hemizygous males.
4. **Meiotic drive and sex-chromosome conflict**: selfish elements on sex chromosomes cause conflict that is unmasked in hybrids where suppressors do not match (Frank, 1991; Hurst & Pomiankowski, 1991).

The **large-X effect** is the disproportionate contribution of the X chromosome to hybrid incompatibility. In *Drosophila*, introgression mapping found a markedly higher density of hybrid male sterility factors on the X than on autosomes (Masly & Presgraves, 2007).

### Molecular Basis of Hybrid Incompatibility

Several functional themes recur in the incompatibility genes that have been cloned or mapped to a small interval.

1. **Genome defense and heterochromatin**: in *Drosophila*, *Hmr* (Hybrid male rescue) from *D. melanogaster* and *Lhr* (Lethal hybrid rescue) from *D. simulans* interact to cause hybrid male lethality (Brideau et al., 2006). Both encode heterochromatin-associated proteins, and both show evidence of adaptive evolution. These interactions are thought to involve divergence of repetitive satellite DNA, though details vary.
2. **Nuclear pore proteins**: *Nup96* and *Nup160* from *D. simulans* are incompatible with their *D. melanogaster* counterparts, and both genes show signatures of positive selection (Presgraves et al., 2003; Tang & Presgraves, 2009).
3. **Meiosis and recombination**: in house mice, the gene *Prdm9* (Hst1) encodes a histone methyltransferase with a zinc-finger array that specifies meiotic recombination hotspots. Divergent *Prdm9* alleles contribute to hybrid male sterility through failed chromosome pairing in some subspecies crosses (Mihola et al., 2009).
4. **Transcription factors and development**: *Odysseus-site homeobox* (*OdsH*) contributes to hybrid male sterility in *Drosophila* and evolves rapidly (Ting et al., 1998).
5. **Gene duplication, transposition, and reciprocal gene loss**: when lineages independently lose different copies of a duplicated gene, hybrids can lack all functional copies (Lynch & Force, 2000). This has been reported in yeasts (Scannell et al., 2006), and the transposition of the gene *JYalpha* to a new genomic location is associated with hybrid male sterility in *Drosophila* (Masly et al., 2006).
6. **Mito-nuclear incompatibility**: mitochondrial DNA evolves rapidly in animals, and the nuclear genes that encode proteins functioning with mitochondrial products must coevolve. In the copepod *Tigriopus californicus*, hybrid breakdown has been linked to mismatch between mitochondrial and nuclear genomes (Ellison & Burton, 2008).
7. **Plant immune genes**: in *Arabidopsis thaliana*, hybrid necrosis arises from incompatible interactions among immune-receptor (NLR) genes and their partners, which triggers an autoimmune response (Bomblies et al., 2007).
8. **Imprinting and endosperm balance**: genomic imprinting differences cause hybrid growth abnormalities in *Peromyscus* mice (Vrana et al., 2000). Endosperm development in plants is sensitive to dosage imbalance, which contributes to the "triploid block" in crosses between plants of different ploidy.
9. **Regulatory misexpression**: hybrids often show gene expression patterns outside the parental range, especially in the testis, consistent with divergence of *cis*-regulatory elements and the *trans* factors that read them.

#### Selected Genes and Loci

| Locus | Taxon | Barrier | Notes |
| --- | --- | --- | --- |
| *Hmr*, *Lhr* | *Drosophila melanogaster*, *D. simulans* | Hybrid male lethality | Heterochromatin-binding proteins, positive selection |
| *Nup96*, *Nup160* | *D. simulans*, *D. melanogaster* | Hybrid inviability | Nuclear pore complex components |
| *OdsH* | *D. simulans*, *D. mauritiana* | Hybrid male sterility | Homeobox gene, rapid evolution |
| *Overdrive* | *D. pseudoobscura* subspecies | Hybrid male sterility, segregation distortion | Phadnis & Orr (2009) |
| *Prdm9* | *Mus musculus* subspecies | Hybrid male sterility | Recombination hotspot specification |
| *S5* locus | *Oryza sativa* (indica × japonica) | Hybrid female sterility | Killer–protector system involving multiple linked genes (Chen et al., 2008) |
| *wtf* genes | *Schizosaccharomyces pombe* | Spore killing | Poison–antidote meiotic drivers (Nuckolls et al., 2017; Hu et al., 2017) |
| NLR genes | *Arabidopsis thaliana* | Hybrid necrosis | Autoimmunity (Bomblies et al., 2007) |
| *YUP* locus | *Mimulus lewisii*, *M. cardinalis* | Pollinator isolation | Flower-color locus changes pollinator visitation (Bradshaw & Schemske, 2003) |
| *optix*, *cortex*, *WntA* | *Heliconius* butterflies | Wing pattern, mate recognition | Pattern loci linked to preference loci (Merrill et al., 2019) |
| *Eda*, *Pitx1* | *Gasterosteus aculeatus* | Ecological divergence | Armor and pelvic reduction |
| Opsin genes (*LWS*, *SWS*) | Lake cichlids | Visual tuning, mate choice | Sensory drive (Seehausen et al., 2008) |
| *cifA*, *cifB* | *Wolbachia* in insects | Cytoplasmic incompatibility | Bacterial genes in the host (Beckmann et al., 2017; LePage et al., 2017) |

### Selfish Genetic Elements and Meiotic Drive

**Meiotic drive** is the distortion of Mendelian segregation so that one allele is transmitted to more than half of the functional gametes. Many drivers work as **poison–antidote** (killer–protector) systems: the driver produces a toxin that affects all gametes and an antidote that protects only the gametes inheriting the driver.

Suppressors of drive evolve within populations. When divergent populations hybridize, drivers can be unmasked because their matched suppressors are absent, which causes sterility or sex-ratio distortion. Examples include *Segregation Distorter* in *D. melanogaster*, the rice *S5* system, the yeast *wtf* genes, and *Overdrive* in *D. pseudoobscura*.

**Cytoplasmic incompatibility (CI)** is a related phenomenon. *Wolbachia* bacteria in insect cytoplasm modify sperm so that embryos die unless rescued by the same bacteria in the egg. In some insects, such as *Nasonia* wasps, CI differences between bacterial strains have been associated with reproductive barriers (Bordenstein et al., 2001). The role of CI in the origin of new species, as opposed to its maintenance later, is debated [Inference].

### Genetics of Prezygotic Isolation

#### Mating Signals and Preferences

Behavioral isolation requires divergence in a signal (song, pheromone, color) and in the preference for it. Examples:

- **Hawaiian *Laupala* crickets**: QTL for male song pulse rate and female preference for it map to overlapping genomic regions (Shaw & Lesnick, 2009), which supports tight genetic association between signal and preference.
- ***Heliconius* butterflies**: wing pattern loci such as *optix* are physically linked to loci affecting preference for those patterns (Merrill et al., 2019).
- **Cichlid fishes**: opsin variation tuned to light environments is associated with male color preferences and divergence by sensory drive (Seehausen et al., 2008).
- ***Drosophila*** cuticular hydrocarbons: variation in genes such as *desat2* affects pheromone composition and mate discrimination.

#### Gametic Isolation

Fertilization requires specific protein interactions between sperm and egg. Reproductive proteins such as abalone sperm lysin and its egg receptor VERL, and sea urchin bindin, evolve rapidly and often under positive selection, which can produce species-specific fertilization (Swanson & Vacquier, 2002). In plants, pollen–pistil interactions, including self-incompatibility systems, can cause unilateral incompatibility: a self-incompatible species rejects pollen of a self-compatible relative, while the reciprocal cross succeeds.

#### One-Allele and Two-Allele Mechanisms

Felsenstein (1981) distinguished mechanisms of assortative mating by their genetic requirements.

- **Two-allele mechanisms** need divergence at one locus for a trait and at another for the preference for it. Recombination breaks down the association between them when populations exchange genes, which opposes isolation.
- **One-allele mechanisms** need only a single allele that produces assortative behavior (for example, preferring one's own habitat, or a shift in breeding time). Recombination does not break this link, so speciation with gene flow is easier.

A **magic trait** is a trait under divergent natural selection that also affects mate choice or otherwise generates assortative mating, so one pleiotropic change produces both ecological divergence and isolation (Servedio et al., 2011). Wing patterns in *Heliconius* (mimicry and mate recognition) are a frequently cited example.

### Ecological Speciation and Local Adaptation

**Ecological speciation** is speciation in which RI evolves as a result of divergent natural selection between environments. Its genetics centers on loci under divergent selection.

- For a locus under divergent selection to persist against gene flow, selection typically needs to be stronger than migration. A rough rule from simple migration–selection models is $s > m$, where $s$ is the selection coefficient and $m$ is the migration rate.
- Architectures that cluster adaptive loci, such as large-effect loci and loci in inversions, are expected to be favored under gene flow because they resist swamping by recombination and migration (Yeaman & Whitlock, 2011).
- In threespine sticklebacks, large-effect loci such as *Eda* (lateral plate number) and *Pitx1* (pelvic spine reduction) underlie repeated freshwater adaptation and often reuse standing genetic variation present at low frequency in marine populations.

### Chromosomal Speciation

#### Inversions

An **inversion** is a chromosome segment with reversed orientation. In heterokaryotypes (individuals carrying one inverted and one standard copy), recombination within the inverted region is suppressed, so alleles inside an inversion are inherited together. This suppression can protect combinations of locally adapted alleles or incompatibility loci from being broken up by gene flow. Kirkpatrick and Barton (2006) showed that inversions capturing locally adapted alleles are favored when populations exchange migrants.

In *Drosophila pseudoobscura* and *D. persimilis*, genes causing hybrid sterility and some mating differences are concentrated in regions of inversion differences (Noor et al., 2001). Direct underdominance (reduced fitness of heterokaryotypes from meiotic errors) is generally considered a weak mechanism because it opposes the spread of the new rearrangement itself.

#### Fusions and Fissions

Robertsonian fusions, which join two acrocentric chromosomes at their centromeres, differ among populations of house mice and common shrews. Heterozygotes can have reduced fertility through meiotic nondisjunction, and narrow hybrid zones form between karyotypic races. The effect size varies by rearrangement.

#### Polyploidy

**Polyploidy** is whole-genome duplication. It can cause RI in a single generation, because a polyploid cross with its diploid parent yields triploid offspring that are usually sterile or inviable. **Autopolyploids** arise within a species. **Allopolyploids** arise from hybridization combined with genome doubling, which restores meiotic pairing of the combined genomes.

Polyploidy is common in plants. Wood et al. (2009) estimated that polyploidy accompanies about 15% of speciation events in flowering plants and about 31% in ferns [estimates depend on method]. Examples include bread wheat (*Triticum aestivum*, hexaploid), the oilseed crop *Brassica napus*, *Spartina anglica*, and the goatsbeards *Tragopogon mirus* and *T. miscellus*, which arose in North America within roughly the last century. Polyploidy is rarer in animals but occurs in some amphibians, such as the tetraploid gray treefrog *Hyla versicolor*. A new polyploid faces **minority cytotype exclusion**: because most of its matings are with the more common diploids and produce inviable offspring, it is disadvantaged unless it self-fertilizes, reproduces asexually, or otherwise matches with its own cytotype.

### Hybrid Speciation

**Homoploid hybrid speciation** is the formation of a new, reproductively isolated lineage by hybridization without a change in chromosome number. Schumer et al. (2014) proposed three criteria: (1) RI from both parental species, (2) evidence of hybrid ancestry in the genome, and (3) evidence that RI arose from hybridization itself.

Examples considered to meet some or all of these criteria include:

- **Wild sunflowers** (*Helianthus anomalus*, *H. deserticola*, *H. paradoxus*): hybrid species occupying extreme habitats, with ecological tolerance arising from transgressive segregation (hybrid offspring more extreme than either parent) (Rieseberg et al., 2003).
- ***Heliconius heurippa***: a butterfly with a wing pattern combining alleles from two parental species and assortative mating based on that pattern (Mavárez et al., 2006).
- **The Italian sparrow** (*Passer italiae*): a hybrid of the house sparrow and the Spanish sparrow (Hermansen et al., 2011; Elgvin et al., 2017).
- **Lake Victoria cichlids**: the radiation descends from hybridization between divergent riverine lineages, which may have provided variation for diversification (Meier et al., 2017).

How common homoploid hybrid speciation is remains debated. Introgression of limited genomic regions between species is more common than complete hybrid species.

### Speciation with Gene Flow

#### Scenarios

Populations may diverge in complete allopatry, with ongoing gene flow (parapatry or sympatry), or after a period of isolation followed by renewed contact (**secondary contact**). Which scenario applies must be inferred, and several are often hard to distinguish with genomic data alone.

#### Barrier Loci and Effective Migration

A locus under divergent selection or involved in an incompatibility acts as a **barrier locus**: foreign alleles at that locus are selected against. Neutral loci physically linked to it are also held back from introgression because they are inherited together with it. The effective migration rate at a linked neutral locus is reduced relative to the raw migration rate $m$ (Barton & Bengtsson, 1986). As a heuristic approximation, with selection coefficient $s$ against the foreign allele and recombination rate $r$ between the neutral and selected loci:

$$m_e \approx m\,\frac{r}{r+s}$$

Linked neutral alleles escape the barrier when recombination ($r$) outpaces selection ($s$). This approximation is a simplification, and the exact result depends on the model.

#### Coupling and Genome-Wide Congealing

When several barrier loci are present, they can reinforce each other. Linkage disequilibrium (non-random association between alleles at different loci) builds up among them, a process called **coupling**, which strengthens the total barrier more than the sum of single-locus effects (Barton & de Cara, 2009). Beyond a critical level of divergence, gene flow can drop sharply across the whole genome ("genome-wide congealing"; Feder et al., 2012). In this view, speciation progresses from islands of divergence to a genome-wide barrier. The speed and universality of this transition remain debated.

#### Genomic Landscape of Divergence

Divergence is rarely uniform. Regions of elevated relative divergence, called **genomic islands of differentiation**, can arise from several processes (Cruickshank & Hahn, 2014; Wolf & Ellegren, 2017):

1. **Barrier loci under divergent selection or incompatibility** in the face of gene flow.
2. **Reduced recombination** (inversions, centromeres) that extends the barrier effect to linked sites.
3. **Linked selection** (background selection and selective sweeps) reducing diversity in low-recombination regions, which raises relative divergence measures independent of gene flow.

The relative differentiation statistic $F_{ST}$ is defined from expected heterozygosity within subpopulations ($H_S$) and in the total population ($H_T$):

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

The absolute divergence statistic $d_{xy}$ is the mean pairwise difference between sequences drawn from different populations. For a biallelic site with allele frequencies $p_x$ and $p_y$ in two populations:

$$d_{xy} = p_x(1-p_y) + p_y(1-p_x)$$

Under strict isolation for $T$ generations with mutation rate $\mu$ per site per generation and ancestral diversity $\theta_{anc} = 4N_{anc}\mu$:

$$E[d_{xy}] = \theta_{anc} + 2\mu T$$

Because $F_{ST}$ depends on within-population diversity while $d_{xy}$ does not, the two are interpreted together. High $F_{ST}$ with ordinary or low $d_{xy}$ is consistent with linked selection reducing diversity. High $F_{ST}$ with elevated $d_{xy}$ is more consistent with a barrier to gene flow that has deepened coalescence times [Inference; interpretations depend on demographic history and sampling].

### Reinforcement

**Reinforcement** is the strengthening of prezygotic isolation in zones of overlap because hybrids have reduced fitness, so selection favors individuals that avoid mating with the other species. The signature is **reproductive character displacement**: stronger mate discrimination in sympatry than in allopatry, as seen in *Drosophila pseudoobscura* females (Noor, 1995).

Genetically, reinforcement requires that the alleles for discrimination remain associated with the alleles that make hybrids unfit despite recombination and gene flow. One-allele mechanisms, tight physical linkage, and preference loci in inversions or on sex chromosomes make reinforcement easier. How often reinforcement completes speciation in nature is debated.

### Genetic Distance and the Speciation Clock

Coyne and Orr (1989, 1997) compared sister species pairs of *Drosophila* and found that RI increases with genetic distance (Nei's $D$). Prezygotic isolation evolves faster between sympatric than between allopatric pairs, consistent with reinforcement and character displacement, while postzygotic isolation increases at similar rates in both. Estimates of the time required for strong RI vary among taxa, and similar analyses in other groups give different rates, so no universal speciation clock exists.

### Methods and Analysis

```mermaid
flowchart TD
    A["Phenotype of reproductive isolation: hybrid sterility, mate choice, ecological divergence"] --> B["Mapping: QTL, introgression lines, admixture mapping, genome scans"]
    B --> C["Fine-mapping to a candidate interval"]
    C --> D["Candidate genes and causal variants"]
    D --> E["Functional validation: transgenics, RNAi, CRISPR, rescue"]
    E --> F["Evolutionary analysis: selection tests, timing, gene flow"]
    F --> G["Assess contribution at the origin of isolation versus later accumulation"]
```

| Method | Purpose | Notes |
| --- | --- | --- |
| Crosses and QTL mapping | Locate loci affecting hybrid or mating phenotypes | Requires fertile hybrids and a genetic map. Resolution is limited by recombination. |
| Introgression and near-isogenic lines | Isolate the effect of a small region from one species in the other's background | Used extensively in *Drosophila* hybrid sterility mapping. |
| Genome scans ($F_{ST}$, $d_{xy}$, $\pi$, selection statistics) | Find divergent regions | Interpretation requires multiple statistics and demographic context. |
| Admixture mapping | Find loci under selection in natural hybrids by ancestry deviations | Powerful in hybrid zones and swordtail fish, where many candidate incompatibilities were identified (Schumer et al., 2014; Powell et al., 2020). |
| Cline analysis | Infer the strength of selection against hybrids from allele frequency transitions across a hybrid zone | See below. |
| ABBA–BABA ($D$) and related statistics | Detect introgression | Can be inflated by ancestral structure. Windowed statistics such as $f_d$ (Martin et al., 2015) localize introgression. |
| Demographic inference (site-frequency-spectrum or simulation-based methods) | Distinguish divergence histories, including gene flow | Model choice influences the conclusions. |
| Molecular evolution tests (dN/dS, McDonald–Kreitman) | Detect positive selection on candidate genes | Elevated dN/dS suggests but does not prove adaptive evolution. |
| Functional validation (transgenics, RNAi, CRISPR) | Confirm the causal gene and variant | Essential before calling a gene a "speciation gene". |

#### Hybrid-Zone Clines

A **cline** is a gradient in allele frequency across space. A sigmoid cline in allele frequency $p$ at distance $x$, with center $c$ and width $w$ (the reciprocal of the maximum slope), can be written as:

$$p(x) = \frac{1}{1+\exp\left(-\frac{4(x-c)}{w}\right)}$$

In a **tension zone**, cline width is set by the balance between dispersal and selection against hybrids, with $w$ proportional to $\sigma/\sqrt{s}$, where $\sigma$ is dispersal distance and $s$ is the selection coefficient. The proportionality constant depends on the model. Loci under stronger selection show narrower clines, and clines at barrier loci are often steeper than at neutral loci.

#### Introgression Test Statistic

For four taxa with relationship $(((P1,P2),P3),O)$, the ABBA–BABA statistic is:

$$D = \frac{N_{ABBA} - N_{BABA}}{N_{ABBA} + N_{BABA}}$$

Under incomplete lineage sorting alone, $D$ is expected to be near zero. A significant deviation suggests gene flow between $P3$ and either $P1$ or $P2$. Significance is usually assessed with a block jackknife.

### Worked Examples

#### Example 1: Snowball Accumulation of Incompatibilities

**Example**

```python
import numpy as np

rng = np.random.default_rng(1)
p = 0.001      # probability that a given derived-A x derived-B pair is incompatible
reps = 5000

print("K_total  pairs  expected  simulated_mean")
for K in [10, 20, 40, 80, 160]:
    a = b = K // 2          # substitutions fixed in each lineage
    pairs = a * b           # cross-lineage pairs of derived alleles
    sims = rng.binomial(pairs, p, size=reps)
    print(f"{K:7d} {pairs:6d} {pairs * p:9.3f} {sims.mean():15.3f}")
```

**Output**

The deterministic expected values are 0.025, 0.100, 0.400, 1.600, and 6.400 incompatibilities for $K = 10, 20, 40, 80, 160$. Simulated means will be close to these but not identical, and exact values depend on the seed and the numpy version. Doubling $K$ quadruples the expected number of DMIs. For $K = 80$, $E[I] = 1.6$, so $P(\geq 1) \approx 1-e^{-1.6} \approx 0.80$.

**Key Points**

- The model treats pairs as independent and assigns every pair the same $p$, which is a simplification.
- Real incompatibility probabilities vary by gene, and many incompatibilities also involve three or more loci.

#### Example 2: $F_{ST}$ and $d_{xy}$ from Allele Frequencies

**Example**

```python
import numpy as np

def hudson_components(p1, p2, n1, n2):
    """Per-site numerator and denominator of Hudson's FST estimator.
    The denominator is also the per-site dxy for a biallelic SNP."""
    p1, p2 = np.asarray(p1, float), np.asarray(p2, float)
    num = (p1 - p2) ** 2 - p1 * (1 - p1) / (n1 - 1) - p2 * (1 - p2) / (n2 - 1)
    den = p1 * (1 - p2) + p2 * (1 - p1)
    return num, den

p1 = [0.10, 0.50, 0.90, 0.05]
p2 = [0.10, 0.50, 0.10, 0.95]
num, den = hudson_components(p1, p2, n1=20, n2=20)

print("per-SNP FST:", np.round(num / den, 3))
print("genome-wide FST (ratio of sums):", round(num.sum() / den.sum(), 3))
print("mean dxy per SNP:", round(den.mean(), 3))
```

**Output**

Approximately: per-SNP $F_{ST}$ values of $-0.053, -0.053, 0.769, 0.89$; genome-wide $F_{ST} \approx 0.582$; mean $d_{xy} \approx 0.601$. Small negative per-site values arise from the sample-size bias correction and are expected, which is why genome-wide values are computed as a ratio of sums. Printed formatting may vary by numpy version.

#### Example 3: Interpreting an ABBA–BABA Result

**Example**

Suppose a genome scan finds $N_{ABBA} = 1200$ and $N_{BABA} = 800$ sites:

$$D = \frac{1200 - 800}{1200 + 800} = 0.20$$

A positive $D$ indicates an excess of sites where $P2$ and $P3$ share the derived allele, consistent with gene flow between them. A block jackknife standard error would be used to compute a Z-score. A Z-score above 3 is a commonly used threshold for significance, but the choice of threshold is conventional.

### Common Misconceptions

1. **"A speciation gene is the single cause of a species split."** Genes that contribute to RI are usually part of an accumulated set. A gene identified today may have evolved after the split, not at its origin (Nosil & Schluter, 2011).
2. **"Each DMI substitution is harmful."** Each substitution is neutral or favorable in its own background. Only the combination is harmful.
3. **"Genomic islands are speciation genes."** Islands can also arise from linked selection and low recombination, with no barrier to gene flow.
4. **"Haldane's rule is a universal law."** It is a strong general pattern with known exceptions, and several explanations contribute.
5. **"Postzygotic isolation requires many generations."** Polyploidy and strong single-locus incompatibilities can produce RI in a few generations.
6. **"Reinforcement is proven to be common."** Evidence for character displacement is substantial, but its role in completing speciation is debated.
7. **"Speciation with gene flow is impossible."** Theory and data show that divergent selection, linkage, inversions, and one-allele mechanisms can maintain isolation despite gene flow, though strict allopatry remains the simplest route.

### Limits and Caveats

- **Taxonomic bias**: the best-characterized incompatibility genes come from *Drosophila*, mice, yeasts, rice, *Arabidopsis*, and a few other model systems. Generalization to other taxa is uncertain.
- **Timing problem**: loci mapped in older species pairs may have evolved after RI was established, so they may not reflect what initiated speciation.
- **Hybrid viability bias**: crosses that produce no fertile hybrids prevent genetic mapping, which skews results toward younger or leakier barriers.
- **Context dependence**: some incompatibilities depend on environment, temperature, or genetic background, so findings in the laboratory may not predict natural hybrid fitness.
- **Inference uncertainty**: demographic inference of gene-flow history depends on the model and on data quality, and conclusions should be presented with the supporting evidence and alternatives.

### Study Questions

1. Why does the Dobzhansky–Muller model avoid the problem of crossing a fitness valley, and how does the snowball effect follow from it?
2. How would you distinguish a barrier-locus island of divergence from a linked-selection island using $F_{ST}$ and $d_{xy}$?
3. Why is a one-allele mechanism of assortative mating easier to establish than a two-allele mechanism under gene flow?
4. What evidence would you need to show that a mapped hybrid sterility gene contributed to the origin of a species pair?

**Conclusion**

The genetics of speciation connects population genetics, molecular biology, and genomics. Intrinsic postzygotic isolation is explained by Dobzhansky–Muller incompatibilities, which accumulate as epistatic interactions among lineage-specific substitutions, are shaped by sex chromosomes (Haldane's rule, the large-X effect), and often involve genes in conflict, such as meiotic drivers, heterochromatin proteins, and mito-nuclear partners. Prezygotic isolation depends on signal–preference genetics, gamete-recognition proteins, and magic traits, whose evolution under gene flow is favored by linkage and one-allele mechanisms. Chromosomal rearrangements, polyploidy, and hybridization provide additional routes. Modern genomic approaches reveal how barrier loci, recombination, and linked selection together shape the heterogeneous landscape of divergence, but they require careful interpretation and functional validation.

**Related Topics**

- Reproductive isolating mechanisms (prezygotic and postzygotic barriers)
- Hybrid zones and cline theory
- Reinforcement and reproductive character displacement
- Ecological speciation and divergent selection
- Meiotic drive and selfish genetic elements
- Sex chromosome evolution and Haldane's rule
- Chromosomal rearrangements and supergenes
- Polyploid and hybrid speciation
- Introgression, admixture, and phylogenomic discordance
- Population genomic statistics ($F_{ST}$, $d_{xy}$, $D$, $f_d$)
- Demographic inference and speciation with gene flow
- Mito-nuclear coevolution and cytoplasmic incompatibility