## Evolution of Sex


**Key Points**

- Sex in the evolutionary sense is the mixing of genetic material from different individuals, followed by recombination. In eukaryotes this means **meiosis** plus **syngamy** (gamete fusion).
- Sex is evolutionarily puzzling because it carries large costs. The best known is the **twofold cost of sex**: a clonal (asexual) mutant that gives up sex can, under simple assumptions, double its relative representation every generation.
- No single explanation covers all cases. The main hypotheses fall into two families: **mutational** (Muller's ratchet, the deterministic mutation hypothesis) and **environmental or adaptive** (Fisher–Muller and Hill–Robertson effects, the Red Queen hypothesis, tangled bank, lottery models). Many biologists favor a **pluralist** view in which several mechanisms contribute.
- Sex and recombination alter the combinations of alleles, not the supply of new alleles. Mutation remains the ultimate source of new alleles.
- Sexual reproduction with meiosis was already present in the **last eukaryotic common ancestor (LECA)**. The *maintenance* of sex and the *origin* of sex are separate questions.
- Related evolutionary questions include the origin of **anisogamy** (large eggs and small sperm), **mating types**, the **1:1 sex ratio**, and the degeneration of non-recombining sex chromosomes.

### Definition and Scope

**Sex** (in evolutionary genetics) is any process that combines genetic material from two or more individuals into a new genome and shuffles it by recombination. In a typical eukaryote it is a cycle of two events:

1. **Meiosis**: a diploid ($2n$) cell undergoes one round of DNA replication and two divisions, producing haploid ($n$) cells whose chromosomes are recombined (by crossing over) and assorted (by independent assortment).
2. **Syngamy (fertilization)**: two haploid gametes fuse to restore the diploid state.

Sex is distinct from **reproduction**. Many organisms reproduce without sex (budding, fragmentation, parthenogenesis), and some processes mix genes without producing offspring, such as bacterial conjugation. Sex is also distinct from having **separate sexes** (males and females). Many sexual organisms are hermaphroditic or isogamous, with gametes of equal size.

| Term | Meaning |
| --- | --- |
| Amphimixis | Sexual reproduction with fusion of gametes from two parents |
| Outcrossing | Mating between genetically distinct individuals |
| Selfing | Fusion of gametes from the same individual (sexual, but low genetic mixing) |
| Parthenogenesis | Development of an egg without fertilization |
| Apomixis (ameiotic parthenogenesis) | Clonal reproduction in which meiosis is bypassed or replaced by a mitosis-like division, so offspring are genetically identical to the mother (barring mutation) |
| Automixis | Meiosis occurs, but diploidy is restored by fusion of products of the same meiosis, which reduces heterozygosity |
| Gynogenesis | A sperm triggers egg development but contributes no DNA (for example the Amazon molly *Poecilia formosa*) |
| Hybridogenesis | One parental genome is transmitted clonally and the other is replaced each generation by mating |
| Facultative sex | Organisms that alternate between asexual and sexual reproduction depending on conditions |
| Cyclical parthenogenesis | Several asexual generations followed by a sexual generation (aphids, *Daphnia*, many rotifers) |
| Obligate asexual | No sexual phase at all |

### Foundational Concepts

- **Allele**: an alternative form of a gene.
- **Recombination**: the production of offspring chromosomes with combinations of alleles that differ from those on either parental chromosome. Sources are crossing over within chromosomes and independent assortment between chromosomes.
- **Linkage disequilibrium (LD)**: a non-random association between alleles at different loci. Recombination reduces LD over time.
- **Epistasis**: the effect of an allele at one locus depends on the alleles at other loci. **Synergistic epistasis** means that harmful mutations together reduce fitness more than their separate effects multiply. **Antagonistic epistasis** means the opposite.
- **Selection coefficient ($s$)**: the proportional reduction in fitness caused by an allele.
- **Genomic deleterious mutation rate ($U$)**: the average number of new deleterious mutations per genome per generation.
- **Effective population size ($N_e$)**: the size of an idealized population that would experience the same amount of genetic drift as the real population.
- **Clone**: a lineage of genetically identical individuals in which genotypes are inherited as complete units without recombination.
- **Hill–Robertson interference**: in finite populations, selection at one locus reduces the efficacy of selection at linked loci, and recombination relieves this.
- **Clonal interference**: competition between lineages that each carry different beneficial mutations, so that mutations in different lineages cannot combine without recombination.

### The Paradox of Sex: Costs

#### The Twofold Cost of Sex

Consider a population of sexual females, each producing $c$ surviving offspring with a 1:1 sex ratio. A rare asexual mutant female produces $c$ offspring, all daughters that are also asexual. Assume males contribute only genes (no resources or care), mates are not limiting, and population growth is not density-limited.

- Number of asexual females in generation $t$: $A_t = A_0\, c^{\,t}$
- Number of sexual females in generation $t$: $S_t = S_0\,(c/2)^{t}$

$$\frac{A_t}{S_t} = \frac{A_0}{S_0}\, 2^{\,t}$$

So the asexual lineage's relative frequency doubles each generation, and it displaces the sexual lineage quickly unless sex confers an offsetting advantage of at least a factor of 2 in fitness. The result is sometimes called the **cost of males**. Maynard Smith (1971, 1978) and Williams (1975) popularized it.

| Generation $t$ | Ratio of asexual to sexual females $(A_0/S_0 = 1)$ |
| --- | --- |
| 0 | 1 |
| 1 | 2 |
| 2 | 4 |
| 3 | 8 |
| 5 | 32 |
| 10 | 1,024 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img">
<title>Twofold cost of sex (svg_diagram)</title>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Twofold Cost of Sex: Reproducing Females per Generation (svg_diagram)</text>

<text x="220" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Generation 0</text>

<text x="405" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Generation 1</text>

<text x="585" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Generation 2</text>

<text x="20" y="116" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Sexual</text>

<text x="20" y="134" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">lineage</text>

<circle cx="220" cy="120" r="14" fill="`#c0392b`" />

<text x="300" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="22" fill="`#666666`">→</text>

<circle cx="385" cy="120" r="14" fill="`#c0392b`" />

<circle cx="425" cy="120" r="14" fill="`#2471a3`" />

<text x="485" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="22" fill="`#666666`">→</text>

<circle cx="565" cy="120" r="14" fill="`#c0392b`" />

<circle cx="605" cy="120" r="14" fill="`#2471a3`" />

<text x="400" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Reproducing females: 1 → 1 → 1</text>

<line x1="20" y1="192" x2="740" y2="192" stroke="#bbbbbb" stroke-width="1" stroke-dasharray="6,4" />

<text x="20" y="246" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Asexual</text>

<text x="20" y="264" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">lineage</text>

<circle cx="220" cy="250" r="14" fill="`#c0392b`" />

<text x="300" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="22" fill="`#666666`">→</text>

<circle cx="385" cy="250" r="14" fill="`#c0392b`" />

<circle cx="425" cy="250" r="14" fill="`#c0392b`" />

<text x="485" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="22" fill="`#666666`">→</text>

<circle cx="535" cy="250" r="14" fill="`#c0392b`" />

<circle cx="575" cy="250" r="14" fill="`#c0392b`" />

<circle cx="615" cy="250" r="14" fill="`#c0392b`" />

<circle cx="655" cy="250" r="14" fill="`#c0392b`" />

<text x="400" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Reproducing females: 1 → 2 → 4</text>

<circle cx="240" cy="326" r="8" fill="#c0392b" />
<text x="256" y="331" font-family="Arial, sans-serif" font-size="12" fill="#222222">Female (reproduces)</text>
<circle cx="440" cy="326" r="8" fill="#2471a3" />
<text x="456" y="331" font-family="Arial, sans-serif" font-size="12" fill="#222222">Male (contributes genes only)</text>
<text x="380" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Assumes 2 surviving offspring per female, no density dependence, and males that provide no resources.</text>
</svg>

#### The Cost of Genome Dilution (Cost of Meiosis)

A sexual parent passes only half of its genome to each offspring, so its relatedness to each offspring is $r = 1/2$. A clonal parent passes on a full copy, so $r = 1$. This "cost of meiosis" is conceptually separate from the cost of males. When no males exist, as in isogamous organisms, the genome-dilution cost remains. In simultaneous hermaphrodites, the size of the cost depends on whether resources freed from male function could be redirected to female function.

#### Additional Costs

| Cost | Description |
| --- | --- |
| Mate finding and courtship | Time, energy, and risk spent locating and attracting partners |
| Sexually transmitted infection | Mating can transmit pathogens between partners |
| Predation and injury during mating | Exposure during courtship and copulation |
| Sexual selection and conflict | Elaborate traits and harmful mating interactions can reduce survival |
| Recombination load | Recombination can break up favorable, co-adapted allele combinations |
| Meiotic errors | Nondisjunction and ectopic recombination can produce aneuploid gametes or rearrangements |
| Spread of selfish elements | Sex can spread transposable elements and other parasitic DNA to new lineages (Hickey, 1982) |
| Gamete wastage | Large numbers of gametes never fertilize |

#### Factors That Reduce the Cost

- **Paternal investment**: if males contribute resources or care, a clonal female lacks that benefit.
- **Hermaphroditism**: no wasted male offspring in simultaneous hermaphrodites, though trade-offs apply.
- **Sperm dependence**: some clonal forms still need sperm from another species to trigger development (gynogenesis), so they remain tied to sexual relatives.
- **Facultative sex**: sex occurs only in some generations or only under stress, spreading the cost over time.

### Distribution of Reproductive Modes in Nature

- Most eukaryotes (animals, plants, fungi, many protists) reproduce sexually at least occasionally.
- Obligate asexual lineages are scattered across the tree of life, but most appear to be young, sitting near the tips of phylogenetic trees. This suggests asexual lineages often arise repeatedly and go extinct sooner than sexual relatives. [Inference] The pattern is often interpreted as evidence for a long-term disadvantage of asexuality, though it can also reflect high turnover among clones for other reasons.
- **Geographic parthenogenesis**: asexual forms often occupy higher latitudes, higher altitudes, islands, and recently disturbed habitats, while sexual relatives occupy ancestral or more stable ranges. Examples include apomictic dandelions (*Taraxacum*) in Europe and many invertebrates. Competing explanations include colonization advantages of clones (a single founder can start a population) and polyploidy and hybrid origin, which commonly accompany asexuality.
- **"Ancient asexual scandals"**: groups that appear to have persisted asexually for very long periods, such as bdelloid rotifers and darwinulid ostracods. Genomic studies of bdelloids report horizontal gene transfer and efficient DNA repair, and whether they undergo rare cryptic sex is debated.

| Example | Reproductive mode | Notes |
| --- | --- | --- |
| Humans, most vertebrates | Obligate sex | Separate sexes |
| *Potamopyrgus antipodarum* (New Zealand mud snail) | Sexual and asexual populations coexist | Classic system for testing the Red Queen hypothesis |
| *Daphnia*, aphids | Cyclical parthenogenesis | Sex often triggered by crowding, shortened day length, or other cues |
| Yeast (*Saccharomyces cerevisiae*) | Facultative sex | Meiosis and sporulation are induced by starvation conditions |
| *Chlamydomonas* | Facultative sex | Gametogenesis induced by nitrogen starvation |
| Amazon molly | Gynogenesis | Sperm-dependent clonal fish of hybrid origin |
| Whiptail lizards (*Aspidoscelis*) | Parthenogenesis (hybrid origin) | Several all-female species |
| Bdelloid rotifers | Apparent obligate asexuality | Long-lived lineage, debated cryptic sex |
| Bananas (Cavendish cultivar) | Clonal propagation by humans | Vulnerable to disease |

### Conceptual Framework for the Benefits of Sex

#### What Recombination Does Population-Genetically

Sex and recombination break apart associations between alleles (reduce LD) and create new combinations. They do not by themselves change allele frequencies. Their evolutionary value therefore depends on how selection acts on allele **combinations**.

**A baseline result.** Suppose each new deleterious mutation reduces fitness by a factor $(1-s)$ independently of other mutations (no epistasis), and $U$ is the genomic deleterious mutation rate. In an infinite population at mutation–selection balance, the mean fitness (the Haldane–Muller result) is

$$\bar{w} \approx e^{-U}$$

for both sexual and asexual populations. This is independent of $s$ and of the amount of recombination. Therefore, to explain sex through mutation, additional ingredients are needed: finite population size (drift) or epistasis.

#### Two Families of Explanations

| Family | Core idea | Hypotheses |
| --- | --- | --- |
| Mutational | Sex helps purge deleterious mutations or prevents their accumulation | Muller's ratchet; deterministic mutation hypothesis; DNA repair |
| Environmental or adaptive | Sex helps populations adapt to changing, spatially variable, or biotic environments | Fisher–Muller; Hill–Robertson and clonal interference; Red Queen; tangled bank; lottery and Elm–Oyster models |

```mermaid
flowchart TD
    A["Paradox: sex has a twofold cost and genome dilution"] --> B["What advantage can outweigh the cost?"]
    B --> C["Mutational hypotheses"]
    B --> D["Environmental and adaptive hypotheses"]
    C --> C1["Muller's ratchet: finite populations lose the least-loaded class"]
    C --> C2["Deterministic mutation hypothesis: synergistic epistasis, U above about 1"]
    C --> C3["DNA repair: recombination repairs double-strand breaks"]
    D --> D1["Fisher-Muller and Hill-Robertson: beneficial mutations combine"]
    D --> D2["Red Queen: coevolving parasites favor rare genotypes"]
    D --> D3["Tangled bank and lottery: variable niches and heterogeneous habitats"]
    C1 --> E["Pluralist view: several mechanisms may act together"]
    C2 --> E
    C3 --> E
    D1 --> E
    D2 --> E
    D3 --> E
```

### Mutational Hypotheses

#### Muller's Ratchet

In a finite asexual population, offspring can only have as many or more deleterious mutations than their parent (ignoring back mutation), because no recombination can reassemble a mutation-free genome from two mutated ones. The class of individuals carrying the fewest mutations can be lost by chance (genetic drift), and once lost it cannot be restored. The population's minimum mutation load therefore "clicks" upward irreversibly, like a ratchet. Muller (1964) proposed the idea, and Felsenstein (1974) analyzed it and named it.

For a haploid asexual population with population size $N$, genomic deleterious mutation rate $U$, and selection coefficient $s$ (multiplicative fitness), the number of individuals in the mutation-free class at mutation–selection balance is approximately (Haigh, 1978):

$$n_0 = N\, e^{-U/s}$$

- When $n_0$ is large, the least-loaded class is rarely lost and the ratchet turns very slowly.
- When $n_0$ is small (roughly of order one or fewer), the class is lost frequently and the ratchet turns rapidly.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img">
<title>Muller's ratchet (svg_diagram)</title>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Muller's Ratchet in an Asexual Population (svg_diagram)</text>

<text x="151" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Time t1</text>

<text x="151" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Class 0 present</text>

<text x="381" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Time t2</text>

<text x="381" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Class 0 lost (click 1)</text>

<text x="611" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Time t3</text>

<text x="611" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Class 1 lost (click 2)</text>

<line x1="60" y1="250" x2="245" y2="250" stroke="#555555" stroke-width="1.5" />
<rect x="70" y="236" width="26" height="14" fill="#c0392b" />
<rect x="104" y="204" width="26" height="46" fill="#c0392b" />
<rect x="138" y="188" width="26" height="62" fill="#c0392b" />
<rect x="172" y="210" width="26" height="40" fill="#c0392b" />
<rect x="206" y="234" width="26" height="16" fill="#c0392b" />
<text x="83" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">0</text>
<text x="117" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">1</text>
<text x="151" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">2</text>
<text x="185" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">3</text>
<text x="219" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">4</text>

<text x="265" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="28" fill="`#666666`">→</text>

<line x1="290" y1="250" x2="475" y2="250" stroke="#555555" stroke-width="1.5" />
<rect x="300" y="244" width="26" height="6" fill="none" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="313" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">lost</text>
<rect x="334" y="234" width="26" height="16" fill="#c0392b" />
<rect x="368" y="202" width="26" height="48" fill="#c0392b" />
<rect x="402" y="188" width="26" height="62" fill="#c0392b" />
<rect x="436" y="212" width="26" height="38" fill="#c0392b" />
<text x="313" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">0</text>
<text x="347" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">1</text>
<text x="381" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">2</text>
<text x="415" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">3</text>
<text x="449" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">4</text>

<text x="495" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="28" fill="`#666666`">→</text>

<line x1="520" y1="250" x2="705" y2="250" stroke="#555555" stroke-width="1.5" />
<rect x="530" y="244" width="26" height="6" fill="none" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="3,2" />
<rect x="564" y="244" width="26" height="6" fill="none" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="543" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">lost</text>
<text x="577" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">lost</text>
<rect x="598" y="232" width="26" height="18" fill="#c0392b" />
<rect x="632" y="200" width="26" height="50" fill="#c0392b" />
<rect x="666" y="188" width="26" height="62" fill="#c0392b" />
<text x="543" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">0</text>
<text x="577" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">1</text>
<text x="611" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">2</text>
<text x="645" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">3</text>
<text x="679" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">4</text>

<text x="380" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Deleterious mutations per genome (class); bar height = relative frequency</text>

<text x="380" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Without recombination, a lost class is not rebuilt except by rare back mutation, so the distribution drifts rightward.</text>

<text x="380" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Schematic only; not drawn from data.</text>

</svg>

**Predictions and evidence**

- Non-recombining genomes (mitochondrial DNA, Y chromosomes, small asexual populations) are expected to accumulate deleterious mutations. Y chromosome degeneration is consistent with this and with related processes (background selection, hitchhiking).
- Experiments with bottlenecked populations of *Salmonella typhimurium* (Andersson and Hughes, 1996) and the RNA bacteriophage $\varphi 6$ (Chao, 1990) showed fitness declines consistent with the ratchet.

**Limitations**

- The ratchet matters most in small populations or with high $U/s$. In large populations, $n_0$ is large and the ratchet is very slow. [Inference] The ratchet alone is therefore unlikely to explain sex in large, long-lived species.
- Compensatory and back mutations, as well as beneficial mutations, can slow or halt the ratchet.

#### Deterministic Mutation Hypothesis (Kondrashov)

Kondrashov (1982, 1988) showed that sex can be favored in infinite populations if two conditions hold:

1. A high genomic deleterious mutation rate, with $U$ above roughly 1 per genome per generation.
2. **Synergistic epistasis**, so that fitness declines faster than multiplicatively as mutations accumulate.

An example fitness function with $k$ mutations is:

$$w(k) = 1 - \alpha k - \tfrac{1}{2}\beta k^{2}, \qquad \beta > 0 \ (\text{synergistic epistasis})$$

Under synergistic epistasis, recombination generates offspring with extreme (both higher and lower) mutation numbers. Selection then removes many mutations at once through the high-load individuals, so the population carries fewer mutations than an asexual population in equilibrium. This benefit applies in each generation and so can compensate the twofold cost within a few generations.

**Evidence and criticism**

- Estimates of $U$ for humans and other species have varied greatly across studies. [Inference] Whether $U > 1$ applies in many species remains debated.
- Empirical measurements of epistasis between deleterious mutations have found synergistic, antagonistic, and mixed patterns depending on the organism and type of mutation, so the evidence is inconclusive.

#### DNA Repair Hypothesis

Meiotic recombination begins with programmed DNA double-strand breaks made by the enzyme **Spo11**, which are repaired using the homologous chromosome as a template. Proponents (for example Bernstein and colleagues) propose that sex originated and persists partly as a mechanism for repairing DNA damage.

**Criticism**: homologous recombination repair can operate without outcrossing, and asexual organisms (such as bdelloid rotifers) possess efficient repair pathways. [Inference] The hypothesis may better address the **origin** of meiotic recombination than the maintenance of outcrossing.

### Environmental and Adaptive Hypotheses

#### Fisher–Muller Hypothesis, Hill–Robertson Interference, and Clonal Interference

Fisher (1930) and Muller (1932) argued that sex speeds adaptation by bringing together beneficial mutations that arose in different individuals. In an asexual population, two beneficial mutations $A$ and $B$ that arise in separate lineages cannot be combined unless one lineage acquires the other mutation independently, which is slow. With recombination, the two combine into an $AB$ genotype in a single generation after the lineages meet.

Hill and Robertson (1966) generalized this: in finite populations, linked selected loci interfere with each other's response to selection (a reduction in effective population size at those loci), and recombination reduces this interference. **Clonal interference** is the version in large asexual populations where multiple beneficial lineages compete. Theory predicts that the rate of adaptation of a large asexual population increases only slowly (roughly logarithmically) with population size when clonal interference is strong, while a sexual population adapts faster. [Inference] This is a model prediction and its quantitative strength depends on mutation rates and effect sizes.

**Evidence**

- Experiments with *Chlamydomonas reinhardtii* (Colegrave, 2002) and yeast (Goddard et al., 2005; McDonald et al., 2016) found that sexual populations adapted faster than asexual ones under some conditions, especially in harsh or new environments.

**Limitations**

- The Fisher–Muller benefit depends on beneficial mutations arising frequently enough, and on the number of mutations competing. It is not necessarily an immediate individual-level advantage large enough to offset a twofold cost. [Inference] The size of the advantage needed over a few generations is the main quantitative challenge.

#### Red Queen Hypothesis

The name comes from Van Valen's (1973) evolutionary extension of the Red Queen in *Through the Looking-Glass*, who must keep running to stay in the same place. In host–parasite coevolution, parasites adapt to the most common host genotypes, so common genotypes are disfavored (negative frequency-dependent selection) and rare genotypes gain an advantage. Clonal hosts, whose genotypes are fixed, are easily tracked, whereas sexual hosts continually generate new genotypes. Jaenike (1978), Bell (1982), and Hamilton (1980) developed this into a hypothesis for the maintenance of sex.

In a matching-alleles-style model, the fitness of host genotype $i$ can be written:

$$w_i = 1 - \lambda\, q_i$$

where $\lambda$ is the virulence (reduction in host fitness when infected) and $q_i$ is the frequency of parasite genotypes able to infect host genotype $i$. Because parasites track the common host genotype with a lag, host and parasite genotype frequencies cycle over time.

**Evidence**

- In the New Zealand snail *Potamopyrgus antipodarum*, sexual individuals are more common where infection by trematode parasites (*Microphallus*) is common (Lively, 1987). Common clonal genotypes in a lake became more heavily infected over time (Dybdahl and Lively, 1998).
- In experimental populations of the nematode *Caenorhabditis elegans* coevolving with the bacterium *Serratia marcescens*, outcrossing increased and obligately selfing lines went extinct (Morran et al., 2011).

**Conditions and limitations**

- Models suggest that Red Queen dynamics can favor sex only under fairly restrictive conditions, such as strong virulence and strong genotype-specific interactions between hosts and parasites. [Inference] The generality across species remains debated.
- The hypothesis predicts where sex should be maintained (high-parasite environments) and fits the geographic patterns of some systems but not all.

#### Tangled Bank, Lottery, and Elm–Oyster Models

These **ecological** models hold that offspring variation helps in heterogeneous or crowded environments:

| Model | Core idea |
| --- | --- |
| Tangled bank (Ghiselin; Bell) | A diverse set of offspring uses a diverse set of resources and reduces competition among siblings, whereas clonal siblings compete for the same niche |
| Lottery model (Williams) | When environmental conditions at the offspring's destination are unpredictable, producing diverse offspring is like buying many different lottery tickets |
| Elm–Oyster model (Williams) | Parents in a stable environment (elm) produce clones, whereas parents in a varied or unpredictable environment (oyster, with larvae dispersing widely) benefit from diversity |

**Limitations**: Models need strong sibling competition and sharp niche differentiation. Experimental support is limited, and these models may apply best to specific organisms such as those with many small, dispersing offspring.

#### Weismann's Hypothesis

August Weismann (1889) argued that sex produces variation on which natural selection can act. This idea is intuitive, but a benefit to the **population** or **species** does not explain the individual-level cost on its own. Modern hypotheses seek individual-level advantages.

### Comparison of Hypotheses

| Hypothesis | Core mechanism | Key requirement | Main support | Main criticism |
| --- | --- | --- | --- | --- |
| Muller's ratchet | Loss of the least-loaded class in finite populations | Small $n_0 = Ne^{-U/s}$ | Non-recombining genomes (Y, mtDNA); microbial experiments | Weak in large populations |
| Deterministic mutation | Synergistic epistasis purges mutations | $U$ above about 1 and synergistic epistasis | Theory; some observations | Mixed epistasis data; uncertain $U$ |
| DNA repair | Recombination repairs breaks | None beyond repair need | Mechanism of meiotic recombination | Does not require outcrossing |
| Fisher–Muller / Hill–Robertson | Beneficial mutations combine; interference is relieved | Frequent beneficial mutations | Experimental evolution in yeast and algae | Strength of individual-level advantage |
| Red Queen | Parasites track common genotypes | Strong virulence, genotype-specific infection | Snail–trematode; *C. elegans* experiments | Restrictive conditions |
| Tangled bank / lottery | Diverse offspring in varied niches | Intense sibling competition | Limited | Hard to test; not general |

### Pluralism and Condition-Dependent Sex

West, Lively, and Read (1999) argued for a **pluralist approach** in which several mechanisms operate together, and combinations of mutation and selection pressures can favor sex even when each alone is insufficient. [Inference] Models that combine mutational and environmental forces can favor recombination under a wider range of parameters than either alone, though the relative weights in natural populations are unresolved.

**Condition-dependent (facultative) sex** can reduce costs and increase benefits:

- Yeast sporulate under starvation, and *Chlamydomonas* forms gametes under nitrogen starvation.
- *Daphnia* and aphids switch to sex in response to crowding or shorter days, and the sexual generation produces **resting eggs** that survive harsh conditions.
- Theory (for example Hadany and Otto, 2007) suggests that fitness-associated sex, where low-fitness individuals have higher rates of recombination or outcrossing, can be favored even with large costs.

**Modifier theory**: Genes that change recombination or sex rates ("modifiers") spread or decline depending on the LD they generate with selected loci. This framework connects the evolution of sex to population genetic constants such as selection, drift, and epistasis (see, for example, Otto and Lenormand, 2002).

### Experimental and Comparative Evidence

| Approach | Example | Interpretation |
| --- | --- | --- |
| Experimental evolution (adaptation) | Yeast populations with and without sex adapting to harsh conditions | Sex can increase the rate of adaptation (supports Fisher–Muller) |
| Experimental evolution (coevolution) | *C. elegans* with *Serratia* | Outcrossing favored under parasite pressure (supports Red Queen) |
| Mutation accumulation | Bottlenecked bacteria and phage | Fitness declines in asexual lineages (supports ratchet) |
| Comparative genomics | Asexual versus sexual lineages | Some asexual lineages show relaxed purifying selection, though other studies of asexual oribatid mites report efficient purifying selection, so results differ by lineage |
| Field studies | Snail populations across lakes | Sex correlates with parasite abundance |
| Phylogenetics | Asexual lineages at tips of trees | Asexuals tend to be short-lived on macroevolutionary timescales |
| Sex chromosome evolution | Degeneration of Y chromosomes | Consistent with Hill–Robertson effects and ratchet-like processes |

### Origin of Sex and Meiosis

The question of how sex **arose** differs from why it is **maintained**.

**Facts**

- Core meiosis-specific genes, such as *SPO11* and *DMC1* (a RecA/Rad51-family recombinase), and meiotic cohesin subunits such as REC8, are conserved across eukaryotes. They have also been found in protists once thought to be asexual, such as *Giardia* and *Trichomonas* (Ramesh et al., 2005; Malik et al., 2008). The standard inference is that LECA already had meiosis and sexual cycles.
- Prokaryotes exchange DNA by **conjugation**, **natural transformation**, and **transduction**. These are usually unidirectional, partial transfers of DNA and do not involve reciprocal whole-genome fusion and reduction, so they are not equivalent to eukaryotic sex.
- Some archaea (for example *Haloferax volcanii*) fuse cells and recombine their genomes.

**Hypotheses for the origin of sex** (all remain partly speculative):

| Hypothesis | Core idea |
| --- | --- |
| DNA repair | Recombination between homologs evolved to repair double-strand breaks, and fusion–reduction cycles followed |
| Stress-induced cell fusion | Fusion of cells under stress created transient diploids or polyploids that later needed to reduce ploidy by a division program, which became meiosis |
| Selfish genetic elements | Parasitic DNA (transposons, plasmids) spread through cell fusion and recombination, making sex a by-product of parasite spread (Hickey, 1982) |
| Mitosis-derived | Meiosis evolved from mitotic machinery through modifications such as homolog pairing, programmed breaks, mono-orientation of sister kinetochores, and protected centromeric cohesion |

[Speculation] Which scenario is correct, and whether a combination was involved, remains unresolved. Mitochondria-based hypotheses have also been proposed, but they are less widely accepted.

```mermaid
flowchart LR
    A["Prokaryote-like ancestors: horizontal gene transfer, partial recombination"] --> B["Proto-eukaryote: cell fusion and ploidy cycles under stress"]
    B --> C["Recombinase-based homolog repair gains pairing and crossover control"]
    C --> D["Reductional division: meiosis I and II"]
    D --> E["LECA with a sexual cycle: meiosis plus syngamy"]
    E --> F["Diversification: isogamy to anisogamy, mating types, sexes"]
    F --> G["Repeated transitions to asexuality and facultative sex"]
```

### Evolution of Anisogamy, Mating Types, and Sexes

#### Anisogamy

Ancestral eukaryotes probably had **isogamy**: gametes of equal size. Most animals and plants have **anisogamy**: large, nutrient-rich eggs and small, numerous sperm.

The **Parker–Baker–Smith (1972)** model assumes that each individual has a resource budget $M$ to invest in gametes of size $m$, so the number of gametes is $M/m$. Zygote survival increases with total zygote size (the sum of the two gamete sizes) in a saturating way. Two competing pressures act:

- Large gametes provision the zygote, improving survival.
- Small gametes allow many more gametes to be produced, increasing the chance of fusing with a partner.

This produces **disruptive selection**, where gametes evolve toward two types: large provisioning gametes (eggs) and small, numerous, searching gametes (sperm). Sperm competition reinforces the trend. [Inference] Real systems include additional factors such as gamete motility, density, and sperm competition, so the model is a simplified account.

#### Mating Types

Many isogamous organisms have two or more **mating types** that control which gametes can fuse. The **Hurst and Hamilton (1992)** hypothesis proposes that two mating types evolved to enforce uniparental inheritance of cytoplasmic genomes (mitochondria and chloroplasts), which reduces conflict between cytoplasmic genomes from different parents. [Inference] This is one of several competing explanations.

#### Sex Ratio

Fisher's principle explains why the sex ratio is usually close to 1:1. If males are rarer than females, a son has a higher expected number of offspring than a daughter (proportional to $1/m$ for a son versus $1/(1-m)$ for a daughter, where $m$ is the proportion of males). Parents producing the rarer sex have more grandchildren, so selection pushes the ratio toward equal investment in sons and daughters. Exceptions occur where local mate competition, environmental sex determination, or sex-ratio distorters apply.

### Sex Chromosome Evolution as a Consequence of Reduced Recombination

When a sex-determining locus arises on an autosome, selection often favors suppressing recombination around it so that sex-specific advantageous alleles stay linked to the sex-determining gene. As recombination stops, the Y (or W) chromosome becomes subject to ratchet-like processes, background selection, and hitchhiking (all forms of Hill–Robertson interference). Consequences include:

- Loss of functional genes on the non-recombining chromosome. The human Y retains only several dozen protein-coding genes, while the X carries hundreds.
- Accumulation of repetitive DNA.
- In some lineages, repeated turnover of sex-determining systems.

This provides a natural experiment that illustrates the long-term effects of the absence of recombination.

### Quantitative Summary

| Quantity | Expression | Meaning |
| --- | --- | --- |
| Relative growth of an asexual mutant | $A_t/S_t = (A_0/S_0)\,2^t$ | Twofold cost of males |
| Relatedness of a sexual parent to its offspring | $r = 1/2$ | Genome dilution |
| Mean fitness load, multiplicative mutations | $\bar{w} \approx e^{-U}$ | Haldane–Muller result, same for sexual and asexual in large populations |
| Mutation-free class size (asexual) | $n_0 = Ne^{-U/s}$ | Determines the speed of Muller's ratchet |
| Parker–Baker–Smith gamete number | $M/m$ | Size–number trade-off |
| Host fitness (matching-alleles Red Queen sketch) | $w_i = 1-\lambda q_i$ | Frequency-dependent selection |

**Example: Ratchet speed.** Compare $N = 10^4$ with $N = 10^6$, using $U = 0.1$ and $s = 0.01$, so that $U/s = 10$ and $e^{-10} \approx 4.5 \times 10^{-5}$.

- $N = 10^4$: $n_0 \approx 0.45$, so the best class is often absent and the ratchet turns frequently.
- $N = 10^6$: $n_0 \approx 45$, so the best class is rarely lost and the ratchet turns slowly.

### Simulation of Muller's Ratchet

The following Python sketch compares a finite asexual population and a sexual population with free recombination. Each genome has $L$ loci, each of which carries either the normal allele (0) or a deleterious allele (1), with multiplicative fitness $(1-s)^k$ for $k$ deleterious alleles. Mutations occur at rate $U/L$ per locus, and back mutation is excluded.

**Example**

```python
import numpy as np

def simulate(sexual, N=50, L=500, U=0.5, s=0.1, generations=300, seed=0):
    """Return arrays of minimum and mean mutation load per generation."""
    rng = np.random.default_rng(seed)
    u = U / L
    pop = np.zeros((N, L), dtype=np.uint8)   # 1 = deleterious allele
    min_load, mean_load = [], []
    for _ in range(generations):
        k = pop.sum(axis=1)
        w = (1 - s) ** k
        p = w / w.sum()
        parent1 = rng.choice(N, size=N, p=p)
        if sexual:
            parent2 = rng.choice(N, size=N, p=p)
            take_first = rng.integers(0, 2, size=(N, L)).astype(bool)  # free recombination
            pop = np.where(take_first, pop[parent1], pop[parent2])
        else:
            pop = pop[parent1].copy()
        mutated = rng.random((N, L)) < u
        pop = np.where(mutated, 1, pop).astype(np.uint8)
        loads = pop.sum(axis=1)
        min_load.append(loads.min())
        mean_load.append(loads.mean())
    return np.array(min_load), np.array(mean_load)

replicates = 5
for label, sexual in (("Asexual", False), ("Sexual ", True)):
    mins, means = [], []
    for seed in range(replicates):
        mn, me = simulate(sexual, seed=seed)
        mins.append(mn[-1])
        means.append(me[-1])
    print(f"{label}: final minimum load = {np.mean(mins):6.1f}, final mean load = {np.mean(means):6.1f}")
```

**Output** (illustrative; exact values depend on the random seed, NumPy version, and parameters)



```
Asexual: final minimum load =  (a large number that keeps growing with more generations)
Sexual : final minimum load =  (a small number near mutation-selection balance)
```

The expected qualitative pattern is that the asexual population's minimum load rises steadily (the ratchet clicks), while the sexual population's load stabilizes near the value expected at mutation–selection balance. With these parameters $n_0 = Ne^{-U/s} = 50e^{-5} \approx 0.34$, so the ratchet turns rapidly. Results vary with parameters, and larger $N$ slows the ratchet.

### Practice Problems

**Problem 1.** A population begins with 999 sexual females and 1 asexual female. Each female has 4 surviving offspring, with a 1:1 sex ratio among sexual offspring, and males are never limiting. After how many generations does the number of asexual females approximately equal the number of sexual females?

**Answer**: The ratio is $A_t/S_t = (1/999)\,2^t$. Setting this equal to 1 gives $2^t = 999$, so $t = \log_2 999 \approx 10$ generations.

**Problem 2.** For $N = 10^4$, $U = 0.1$, and $s = 0.01$, estimate the number of individuals in the mutation-free class and predict the behavior of the ratchet.

**Answer**: $n_0 = 10^4 e^{-10} \approx 0.45$. Because $n_0 < 1$, the class is frequently lost and the ratchet turns frequently.

**Problem 3.** A species has $U = 0.5$ deleterious mutations per genome per generation, with multiplicative effects and no epistasis. What is the equilibrium mean fitness of an infinite population, and does recombination change it?

**Answer**: $\bar{w} \approx e^{-0.5} \approx 0.61$. Recombination does not change the equilibrium mean fitness in an infinite population under these assumptions.

**Problem 4.** In a population, 30% of individuals are male. Should parents tend to produce more sons or more daughters, according to Fisher's principle?

**Answer**: A son's expected reproductive success is proportional to $1/0.30 \approx 3.3$, and a daughter's is proportional to $1/0.70 \approx 1.4$. Parents producing sons gain more grandchildren, so selection favors more sons until the ratio approaches 1:1 (assuming sons and daughters cost the same).

**Problem 5.** A snail species is mostly asexual in lakes with few parasites, but mostly sexual in lakes with many trematode parasites. Which hypothesis is most directly supported, and what additional observation would strengthen it?

**Answer**: The Red Queen hypothesis. Supporting observations would include common clonal genotypes becoming more heavily infected over time (time-lagged selection) and experimental coevolution showing a reduction in clonal fitness.

**Problem 6.** Why can't the claim "sex evolved because it benefits the species" alone explain the maintenance of sex?

**Answer**: A clonal mutant within a sexual population has a twofold short-term advantage at the individual level. Benefits that accrue only at the group or species level (such as long-term adaptability) arise slowly and are opposed by this individual-level selection, so an explanation must show an individual-level advantage large enough to outweigh the cost, or invoke selection among lineages with specific assumptions.

**Problem 7.** Why does the Y chromosome degenerate while the X does not?

**Answer**: The non-recombining portion of the Y cannot shuffle mutations (it is subject to Muller's ratchet, background selection, and hitchhiking). The X recombines in females, so deleterious mutations can be removed more efficiently.

### Common Misconceptions

- **"Sex evolved to generate variation for the species."** The standard problem is to find an individual-level advantage. Species-level benefit alone does not overcome the twofold cost.
- **"Sex creates new alleles."** Recombination creates new combinations. Mutation creates new alleles.
- **"Asexual organisms cannot evolve."** Asexual organisms evolve by mutation and selection. They tend to adapt more slowly under certain conditions, but many asexual species persist for long periods.
- **"The twofold cost applies equally to every organism."** The cost depends on male contribution, hermaphroditism, and whether resources can be reallocated.
- **"One hypothesis has been proven correct."** Several hypotheses have empirical support in different systems, and a pluralist view is common.
- **"Sex and reproduction are the same."** Many organisms reproduce without sex, and sex can occur without increasing offspring number.
- **"Origin and maintenance of sex are the same question."** A trait can arise for one reason and be maintained for others.
- **"Ancient asexual lineages disprove all theories."** Such lineages are rare, and hypotheses about cryptic sex, horizontal gene transfer, efficient repair, and special ecology remain active topics.

### Applications

- **Agriculture**: Clonally propagated crops such as the Cavendish banana have little genetic variation and are vulnerable to disease. Historical epidemics in clonal potato varieties illustrate the same principle. Breeders use sexual crosses to introduce resistance, and research on engineering **apomixis** aims to fix hybrid vigor in seed crops.
- **Medicine and public health**: Sexual stages of pathogens (for example, *Plasmodium* in mosquitoes) allow recombination that can combine drug-resistance and virulence alleles. Understanding recombination informs resistance management.
- **Conservation**: Small, clonal, or inbred populations may have limited adaptive potential and risk accumulating deleterious mutations.
- **Evolutionary computation**: Genetic algorithms use recombination (crossover) operators to combine partial solutions, an analog of the benefits discussed in the Fisher–Muller framework.
- **Experimental evolution**: Microbial systems allow direct tests of hypotheses by manipulating sex, population size, and parasite pressure.

**Conclusion**

Sex persists despite a twofold cost and genome dilution because recombination and outcrossing provide advantages that can outweigh these costs under many conditions. Mutational hypotheses (Muller's ratchet, the deterministic mutation hypothesis) emphasize purging of harmful mutations. Adaptive and ecological hypotheses (Fisher–Muller and Hill–Robertson effects, the Red Queen, tangled bank, lottery) emphasize adaptation to a changing or varied environment. Experimental evolution, field studies, and the evolution of non-recombining sex chromosomes support different hypotheses in different systems, and most researchers regard the explanation as pluralistic. The origin of sex, the evolution of anisogamy and mating types, and the evolution of sex ratios are related but separate questions with their own models.

**Related Topics**

- Twofold Cost of Sex and Genome Dilution
- Muller's Ratchet and Mutational Load
- Red Queen Hypothesis and Host–Parasite Coevolution
- Hill–Robertson Interference and Clonal Interference
- Deterministic Mutation Hypothesis and Epistasis
- Geographic Parthenogenesis
- Facultative Sex and Cyclical Parthenogenesis
- Origin of Meiosis and the Last Eukaryotic Common Ancestor
- Evolution of Anisogamy and Mating Types
- Fisher's Principle and Sex Ratio Evolution
- Sex Chromosome Evolution and Y Degeneration
- Linkage Disequilibrium and Recombination Modifiers