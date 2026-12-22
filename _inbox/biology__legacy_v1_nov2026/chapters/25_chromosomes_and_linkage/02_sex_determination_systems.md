## Sex Determination Systems


### Overview

**Sex determination** is the process by which the sex of an individual (male, female, hermaphrodite, or other reproductive state) is established. Mechanisms fall into two broad categories:

- **Genetic sex determination (GSD):** sex is set by the genotype inherited at fertilization, usually through specialized **sex chromosomes** or through allelic or ploidy differences.
- **Environmental sex determination (ESD):** sex is set by environmental cues during development, such as temperature, population density, or social context.

Sex determination is distinct from **sex differentiation**, the downstream developmental process by which the gonads and secondary sexual characteristics form once the sex-determining decision has been made. It is also distinct from **gender**, a social concept in humans.

Sex determination connects to the chromosome theory of inheritance because sex chromosomes were among the first chromosomes to be linked to a specific phenotype, and sex-linked inheritance patterns follow directly from sex chromosome behavior in meiosis.

**Key Points**

- Sex determination systems are diverse and have evolved repeatedly and independently across lineages.
- In many animals the heterogametic sex (producing two kinds of gametes with respect to sex chromosomes) is male (XY) or female (ZW), but other systems exist.
- Some systems depend on a **dominant sex-determining gene** (for example *SRY* in mammals), others on **dosage** (for example the X:A ratio in *Drosophila*), and others on **ploidy** (haplodiploidy) or **environment**.
- Sex chromosomes evolve from ordinary autosomes through suppression of recombination, followed by degeneration of the sex-limited chromosome.
- Dosage compensation equalizes expression of sex-linked genes between the sexes in many lineages, using different strategies.
- Values and timings cited below (gene counts, divergence times, temperature thresholds) are approximate and vary by species and study.

### Foundational Definitions

Each term is defined briefly so this section stands alone.

| Term | Definition |
| --- | --- |
| Sex chromosome | A chromosome that differs between the sexes and carries sex-determining genes (for example X, Y, Z, W) |
| Autosome | Any chromosome that is not a sex chromosome |
| Homogametic sex | The sex with two identical sex chromosomes (for example XX, ZZ), producing one gamete type with respect to sex chromosomes |
| Heterogametic sex | The sex with two different sex chromosomes (for example XY, ZW), or one (XO), producing two gamete types |
| Hemizygous | Having only one copy of a gene, as for X-linked genes in XY males |
| Pseudoautosomal region (PAR) | A region of the X and Y (or Z and W) that still recombines and behaves like an autosomal region |
| Male-specific region of the Y (MSY) | The non-recombining portion of the Y chromosome |
| Sex-determining gene | A gene whose presence, absence, or allelic state initiates the male or female developmental pathway |
| Dosage compensation | Mechanisms that equalize expression of sex-linked genes despite differences in gene copy number |
| Hermaphrodite | An individual with both male and female reproductive function (simultaneous or sequential) |
| Monoecious / dioecious | Plants with separate male and female flowers on one plant / on separate plants |
| Haplodiploidy | A system in which males develop from unfertilized (haploid) eggs and females from fertilized (diploid) eggs |
| Temperature-dependent sex determination (TSD) | Sex set by the temperature of egg incubation |
| Sex reversal | Development of a sex opposite to that predicted by sex chromosome genotype |
| Gonadal sex | Whether the gonad is a testis or an ovary |
| Karyotypic sex | The sex chromosome constitution (for example 46,XX or 46,XY) |

### Classification of Sex Determination Systems

```mermaid
flowchart TD
    A["Sex determination systems"] --> B["Genetic (GSD)"]
    A --> C["Environmental (ESD)"]
    A --> D["Combined or mixed"]

    B --> B1["Heterogametic male: XY, XO"]
    B --> B2["Heterogametic female: ZW, ZO"]
    B --> B3["Ploidy-based: haplodiploidy"]
    B --> B4["Multiple sex chromosomes: X1X2Y, XY1Y2"]
    B --> B5["Single-locus or allelic: complementary sex determination, plant dioecy"]
    B --> B6["Dosage: X to autosome ratio"]

    C --> C1["Temperature: TSD"]
    C --> C2["Social cues: sequential hermaphrodites"]
    C --> C3["Population density or other cues"]

    D --> D1["GSD with temperature override"]
    D --> D2["Sex chromosomes plus autosomal modifiers"]
```

| System | Heterogametic Sex | Typical Groups | Determining Principle |
| --- | --- | --- | --- |
| XX / XY | Male | Mammals, many insects, some fish, some amphibians, some plants | Presence of a Y-linked dominant gene (mammals) or X:A balance (*Drosophila*) |
| XX / XO | Male | Many orthopteran insects (such as grasshoppers), nematodes such as *C. elegans* | X:A ratio, or number of X chromosomes |
| ZZ / ZW | Female | Birds, most snakes, some lizards, butterflies and moths, some fish | W-linked gene or Z dosage (in birds, *DMRT1* dosage is a leading candidate) |
| ZZ / ZO | Female | Some moths, some Lepidoptera | Z dosage |
| Haplodiploidy | Male is haploid | Hymenoptera (bees, ants, wasps), some mites and beetles | Ploidy, often with *csd* gene in honeybees |
| Multiple sex chromosomes | Male or female | Some mammals (for example platypus, with a chain of sex chromosomes), some insects, fish, and amphibians | Combined chromosomal constitution |
| Temperature-dependent | Neither (no fixed system) | Many turtles, crocodilians, some lizards, some fish | Incubation temperature |
| Social or behavioral | Neither | Some fish (clownfish, wrasses) | Social rank or size triggers sex change |
| Plant dioecy | Either | Some plants with XY or ZW systems (for example *Silene latifolia*, papaya, *Asparagus*) | Sex chromosomes or sex-determining regions |

### XY Systems

#### Human and Mammalian XY System

In humans, females are $XX$ and males are $XY$. The sex-determining gene on the Y chromosome is ***SRY*** (sex-determining region Y), which encodes a transcription factor with an HMG (high mobility group) DNA-binding domain.

- ***SRY* presence** (in the bipotential gonad, around weeks 6–7 of gestation) triggers testis development.
- **SRY absence** allows ovary development.
- The gene was identified in the early 1990s through the study of XX males carrying a small piece of Y chromosome (with *SRY*) and XY females with *SRY* mutations.

**Cross showing the 1:1 sex ratio**

|  | $X$ (from mother) | $X$ (from mother) |
| --- | --- | --- |
| **$X$ (from father)** | $XX$ female | $XX$ female |
| **$Y$ (from father)** | $XY$ male | $XY$ male |

Every egg carries an $X$, while sperm carry either $X$ or $Y$ with equal probability. Each fertilization therefore gives:

$$\Pr(\text{female}) = \Pr(\text{male}) = \tfrac12$$

The father's gamete determines the sex of the offspring.

#### The Human Y Chromosome

| Feature | Description |
| --- | --- |
| Size | About 57 Mb in the reference assemblies (the complete telomere-to-telomere assembly is somewhat longer) [approximate] |
| Gene content | Tens of protein-coding genes (roughly 60–70 depending on the annotation), many in multi-copy families |
| PARs | PAR1 (about 2.7 Mb at the tip of the short arm) and PAR2 (about 0.33 Mb at the tip of the long arm) recombine with the X |
| MSY | The non-recombining region, containing *SRY*, *AZF* regions (spermatogenesis), and palindromic sequences |
| Recombination | Obligatory crossover in PAR1 ensures proper pairing and segregation of X and Y during male meiosis |

[Counts and sizes vary with assembly version and annotation.]

#### The Sex-Determining Cascade in Mammals

```mermaid
flowchart TD
    A["Bipotential gonad: both Wolffian and Müllerian ducts present"] --> B{"SRY expressed?"}
    B -->|"Yes (XY)"| C["SRY activates SOX9 (with SF1)"]
    C --> D["SOX9 positive feedback with FGF9 and PGD2"]
    D --> E["Sertoli cell differentiation, testis cords"]
    E --> F["Sertoli cells: anti-Müllerian hormone (AMH)"]
    E --> G["Leydig cells: testosterone and DHT"]
    F --> H["Müllerian ducts regress"]
    G --> I["Wolffian ducts develop; external genitalia masculinize"]
    B -->|"No (XX)"| J["WNT4, RSPO1, FOXL2 and beta-catenin signaling"]
    J --> K["SOX9 repressed; granulosa cell fate"]
    K --> L["Ovary develops; Müllerian ducts persist"]
```

**Key genes**

| Gene | Role |
| --- | --- |
| *SRY* | Y-linked trigger of male development in most mammals |
| *SF1* (*NR5A1*) | Required for gonad formation and for *SOX9* activation |
| *SOX9* | Master regulator of Sertoli cell differentiation. Duplications can cause XX sex reversal, and mutations cause campomelic dysplasia with XY sex reversal |
| *AMH* and *AMHR2* | Cause regression of the Müllerian ducts |
| *DMRT1* | Maintains testis identity in many vertebrates, and haploinsufficiency is associated with XY gonadal dysgenesis |
| *WNT4*, *RSPO1*, *FOXL2* | Promote and maintain ovarian development and repress testis genes |
| *SRD5A2* | Converts testosterone to dihydrotestosterone (DHT), which is needed for external male genital development |
| *AR* | Androgen receptor, required for response to androgens |

**Important concept.** Ovary development is not simply a "default" without active signaling. Active pathways (for example *WNT4*, *RSPO1*, *FOXL2*) repress the male pathway, and loss of these genes can cause partial or complete sex reversal. Sex determination is therefore a balance between antagonistic pathways.

#### Disorders of Sex Development Illustrating the Mechanism

| Condition | Karyotype | Cause | Outcome |
| --- | --- | --- | --- |
| Swyer syndrome (complete gonadal dysgenesis) | 46,XY | *SRY* deletion or mutation, or mutations in other genes such as *NR5A1* | Female external phenotype, streak gonads |
| 46,XX testicular DSD (XX male) | 46,XX | *SRY* translocated to the X during paternal meiosis (an unequal exchange between X and Y), or *SOX9* duplication | Male phenotype, usually infertile |
| Androgen insensitivity syndrome (AIS) | 46,XY | *AR* mutations (X-linked) | Testes present, but cells do not respond to androgens. Complete AIS produces a female phenotype |
| 5-alpha-reductase 2 deficiency | 46,XY | *SRD5A2* mutations | Undervirilized genitalia at birth, with virilization at puberty in some individuals |
| Congenital adrenal hyperplasia (CAH) | 46,XX (classic) | Often *CYP21A2* deficiency leading to excess androgens | Virilization of external genitalia in genetically female individuals |
| Turner syndrome | 45,X | Monosomy for the X | Female phenotype, gonadal dysgenesis, short stature |
| Klinefelter syndrome | 47,XXY | Extra X | Male phenotype, hypogonadism, tall stature, often infertility |
| 47,XYY | 47,XYY | Extra Y | Male phenotype, often tall, usually fertile |
| 47,XXX | 47,XXX | Extra X | Female phenotype, often mild or no symptoms |

**Interpretation.** The Y chromosome (via *SRY*) is male-determining in humans, irrespective of the number of X chromosomes. Therefore 47,XXY individuals are male and 45,X individuals are female.

[Clinical descriptions are general summaries. Presentation varies among individuals, and terminology for these conditions continues to evolve in clinical practice.]

#### Sex Determination in Other Mammals

- **Monotremes (platypus).** The platypus has ten sex chromosomes (five X and five Y in a chain at meiosis), and it lacks *SRY*. A candidate sex-determining gene is *AMH*-related (an *AMHY* duplicate has been proposed) [candidate, still under study].
- **Marsupials.** They have an XY system with *SRY*, but with differences in some features of sex differentiation (for example the scrotum forms in front of the penis).
- **Some rodents.** A few species have lost the Y chromosome (for example the Ryukyu spiny rat *Tokudaia osimensis*, with XO in both sexes) or have unusual systems (for example the mole vole *Ellobius lutescens*, with XO in both sexes). In the spiny rat, a duplication of an enhancer near *Sox9* has been implicated in male development [reported in specific studies].

### XO Systems

In an XX/XO system, females are $XX$ and males are $XO$ (one X and no Y).

- Common in **orthopteran insects** such as grasshoppers and crickets, in cockroaches, and in some nematodes.
- In ***C. elegans***, the sexes are **XX hermaphrodites** and **XO males**. The X:A ratio determines the pathway: a ratio near 1.0 leads to hermaphrodite development, and a ratio near 0.5 leads to male development.

**Sex ratio from selfing in *C. elegans***

- A hermaphrodite ($XX$) can self-fertilize, producing almost entirely $XX$ hermaphrodite progeny.
- Rare **nondisjunction** of the X chromosome produces $XO$ males at a frequency of about 0.1% (approximate).
- Males can mate with hermaphrodites, producing about 50% male progeny.

| Mating | Offspring |
| --- | --- |
| $XX$ hermaphrodite × self | ~99.9% $XX$ hermaphrodites, ~0.1% $XO$ males |
| $XO$ male × $XX$ hermaphrodite | ~50% $XX$ (hermaphrodites), ~50% $XO$ (males) |

### *Drosophila*: X:A Ratio

In *Drosophila melanogaster*, sex is determined by the **ratio of X chromosomes to sets of autosomes** ($X:A$), and the **Y chromosome plays no role in determining sex** (although it is needed for male fertility).

| Karyotype | X chromosomes | Autosome sets (A) | $X:A$ | Sex |
| --- | --- | --- | --- | --- |
| $XX$ with $2A$ | 2 | 2 | 1.0 | Normal female |
| $XY$ with $2A$ | 1 | 2 | 0.5 | Normal male (fertile) |
| $XO$ with $2A$ | 1 | 2 | 0.5 | Sterile male |
| $XXY$ with $2A$ | 2 | 2 | 1.0 | Female (fertile) |
| $XXX$ with $2A$ | 3 | 2 | 1.5 | Metafemale (usually dies) |
| $XXX$ with $3A$ | 3 | 3 | 1.0 | Female (triploid) |
| $XX$ with $3A$ | 2 | 3 | 0.67 | Intersex |
| $X$ with $3A$ | 1 | 3 | 0.33 | Metamale (usually dies) |

$$\frac{X}{A} \ge 1.0 \Rightarrow \text{female}, \qquad \frac{X}{A} \le 0.5 \Rightarrow \text{male}, \qquad 0.5 < \frac{X}{A} < 1.0 \Rightarrow \text{intersex}$$

#### Molecular Mechanism in *Drosophila*

```mermaid
flowchart TD
    A["X:A ratio is about 1.0 (XX)"] --> B["Numerator elements on X (such as sisA, runt) in 2 copies"]
    B --> C["Sxl early promoter (SxlPe) activated"]
    C --> D["Sex-lethal (Sxl) protein produced"]
    D --> E["Sxl regulates splicing of its own transcript (positive feedback)"]
    D --> F["Sxl regulates splicing of transformer (tra)"]
    F --> G["Functional Tra with Tra2 promotes female-specific splicing of doublesex (dsx)"]
    G --> H["DsxF: female differentiation"]
    I["X:A ratio is about 0.5 (XY)"] --> J["Insufficient numerator signal"]
    J --> K["Sxl off"]
    K --> L["tra spliced in default (non-functional) form"]
    L --> M["Default dsx splicing gives DsxM: male differentiation"]
    D --> N["Sxl represses msl-2, blocking male dosage compensation in females"]
```

- **Sex-lethal (*Sxl*)** is the master switch. Its early promoter is activated when the dose of X-linked "numerator" genes exceeds the autosomal "denominator" signals.
- Sxl protein controls splicing of **transformer (*tra*)**, which together with Tra2 directs female-specific splicing of **doublesex (*dsx*)**. Default splicing of *dsx* gives the male form.
- The same pathway controls **dosage compensation**. In females, Sxl blocks translation of *msl-2*, which prevents the male-specific lethal (MSL) complex from forming.
- In *Drosophila*, sex determination is largely **cell-autonomous**, so gynandromorphs (mosaics with male and female regions) can arise, for example from early loss of an X chromosome from one nucleus in an XX embryo.

### ZW Systems

In ZZ/ZW systems, **males are $ZZ$ (homogametic) and females are $ZW$ (heterogametic)**. The sex of the offspring is determined by the egg, which carries either $Z$ or $W$.

|  | $Z$ (from mother) | $W$ (from mother) |
| --- | --- | --- |
| **$Z$ (from father)** | $ZZ$ male | $ZW$ female |
| **$Z$ (from father)** | $ZZ$ male | $ZW$ female |

#### Birds

- Birds have ZZ males and ZW females. The avian W chromosome is small and gene-poor.
- A leading hypothesis is a **Z-dosage mechanism** with ***DMRT1*** on the Z chromosome. Two copies (ZZ) promote testis development, and one copy (ZW) allows ovary development. Experimental knockdown of *DMRT1* in ZZ chicken embryos causes feminization of the gonads [reported in specific studies]. The role of a possible W-linked gene (for example *FET1* or *HINTW*) remains unresolved.
- Some birds show **gynandromorphism**, such as chickens that are male on one side and female on the other, which suggests that avian sex determination can be partly cell-autonomous.

#### Lepidoptera and Others

- Butterflies and moths (Lepidoptera) are generally ZW, but the sex-determining gene differs from birds. In the silkworm *Bombyx mori*, a W-linked piRNA (*Fem*) acts as the feminizing factor [reported in specific studies].
- Many snakes and some lizards, and some fish and amphibians, have ZW systems.

#### Avian Sex Ratio Considerations

Because the female is heterogametic, the mother's meiosis determines the sex of each egg. Some birds show maternal control or bias in the sex ratio of offspring in response to condition, though the mechanisms and consistency of the effect are debated [contested].

### Haplodiploidy

In **haplodiploid** systems, **males develop from unfertilized eggs (haploid)** and **females develop from fertilized eggs (diploid)**.

| Feature | Description |
| --- | --- |
| Taxa | Hymenoptera (bees, ants, wasps), some thrips, mites, beetles, and scale insects |
| Male genotype | Haploid ($n$), produced from unfertilized eggs |
| Female genotype | Diploid ($2n$), produced from fertilized eggs |
| Sex control by mother | The queen can control the sex of each egg by choosing whether to release stored sperm |
| Males have no father | Sons have only a maternal genome and no paternal grandfather-to-grandson link through a father |

**Relatedness consequence.** Because males are haploid, a father passes his entire genome to his daughters. Full sisters share on average:

$$r_{\text{sisters}} = \tfrac12 \times \tfrac12 + \tfrac12 \times 1 = \tfrac34$$

where the father's contribution is identical (probability 1) and the mother's contribution is shared with probability $\tfrac12$. This high sister–sister relatedness is part of the traditional kin-selection explanation for the evolution of eusociality in Hymenoptera, although it is not the only factor and it is reduced when queens mate multiply [debated; relatedness alone does not explain eusociality].

#### Complementary Sex Determination in the Honeybee

In honeybees (*Apis mellifera*), sex is determined by a single locus, ***csd*** (complementary sex determiner).

| *csd* Genotype | Ploidy | Sex |
| --- | --- | --- |
| Hemizygous (one allele) | Haploid | Male |
| Heterozygous (two different alleles) | Diploid | Female |
| Homozygous (two identical alleles) | Diploid | **Diploid male**, usually eaten by workers or sterile |

**Inbreeding consequence.** If a queen mates with a male carrying a *csd* allele that matches one of hers, half of the diploid fertilized eggs will be homozygous at *csd* and become diploid males that are removed by workers, resulting in a patchy brood pattern. If the population has $k$ equally common *csd* alleles, the probability that a random fertilized egg is homozygous is approximately $\tfrac{1}{k}$.

$$\Pr(\text{diploid male} \mid k \text{ alleles}) \approx \frac{1}{k}$$

With about 10–20 or more alleles in large natural populations (approximate), the fraction is low, but it rises in small or inbred populations.

### Multiple Sex Chromosome Systems

Some species have more than one X or Y chromosome.

| System | Description | Example |
| --- | --- | --- |
| $X_1X_1X_2X_2 / X_1X_2Y$ | Males have two different X chromosomes and one Y | Some fish, insects, and spiders |
| $XX / XY_1Y_2$ | Males have one X and two Y chromosomes | Some fish and insects |
| Chain of sex chromosomes | Multiple X and Y chromosomes pair in a chain at meiosis | Platypus (5 X and 5 Y) |

These systems usually arise by **fusion** between a sex chromosome and an autosome, or by **fission** of a sex chromosome.

### Environmental Sex Determination

#### Temperature-Dependent Sex Determination (TSD)

In TSD, the incubation temperature during a **thermosensitive window** in embryonic development determines sex. This is widespread in reptiles.

| Pattern | Description | Example |
| --- | --- | --- |
| Pattern Ia (MF) | Low temperatures give males, high temperatures give females | Many turtles, such as the red-eared slider (*Trachemys scripta*) |
| Pattern Ib (FM) | Low temperatures give females, high temperatures give males | Some lizards and the tuatara (*Sphenodon punctatus*) [pattern varies between studies] |
| Pattern II (FMF) | Females at both extremes, males at intermediate temperatures | Crocodilians, some turtles |

**Key features**

- The **pivotal temperature** is the constant incubation temperature that yields a 1:1 sex ratio. Its value is species-specific. In red-eared sliders, it is around 29–30 °C [approximate; varies by population].
- The **transitional range of temperatures** (TRT) is the narrow range of temperatures across which the sex ratio shifts from nearly all of one sex to nearly all of the other.
- Temperature acts through gene expression and epigenetic regulation. In the red-eared slider, the male-promoting gene *Kdm6b* (a histone demethylase) and the gene *Dmrt1* are involved, and temperature-sensitive regulation of *Cirbp* has been implicated [reported in specific studies; the full mechanism is still being clarified].
- TSD and GSD can coexist, and in some species high temperatures override the genotype and cause **sex reversal**. In the Australian bearded dragon (*Pogona vitticeps*), ZZ individuals incubated at high temperature develop as females, and these ZZ females can have a higher reproductive output than ZW females [reported in specific studies].

**Conservation relevance.** Climate warming may skew sex ratios in TSD species. Studies of green sea turtle populations (*Chelonia mydas*) on some Great Barrier Reef nesting beaches have reported strongly female-biased hatchlings [reported in specific studies; magnitude varies by site and year].

#### Social and Behavioral Sex Determination: Sequential Hermaphroditism

| Type | Direction | Example | Cue |
| --- | --- | --- | --- |
| Protandry | Male to female | Clownfish (*Amphiprion* species) | The largest individual in a group becomes the female. If she is removed, the dominant male changes sex |
| Protogyny | Female to male | Many wrasses (for example the bluehead wrasse), groupers | Loss of the dominant male triggers sex change in the largest female |
| Bidirectional | Either direction | Some gobies | Social and size conditions |

Such systems are explained by the **size-advantage model**: individuals should be the sex that benefits less from small size first and change to the sex that gains more from large size later.

#### Other Environmental Cues

- **Population density or parasites.** In some nematodes, crustaceans, and others, crowding or food limitation changes sex.
- **Bonellia viridis** (marine worm). Larvae that settle on a female become dwarf males, and larvae that settle alone become females [classic example; the chemical cue involves a female-derived factor].
- **Pheromones or chemicals in plants and fungi.** Some organisms switch sex under chemical or hormonal control.

### Sex Determination in Plants

Most flowering plants are hermaphroditic (bisexual flowers), but around 5–6% of species are **dioecious** (separate male and female plants) [approximate]. Dioecy has evolved many times.

| System | Example | Features |
| --- | --- | --- |
| XX / XY | White campion (*Silene latifolia*), spinach (in some analyses), *Rumex* | In *Silene*, the Y chromosome carries male-promoting and female-suppressing functions, and the Y has been partly degenerate |
| X:A ratio | *Rumex acetosa* | A ratio-based system with an unusual mix of sex chromosomes |
| ZZ / ZW | Woodland strawberry (*Fragaria vesca*, and some octoploids) | Female heterogamety |
| Young or incipient sex-determining regions | Papaya (*Carica papaya*), *Asparagus officinalis*, persimmon | Small, young sex chromosomes with limited degeneration |
| Monogenic control of sex | Several crop plants | Single loci or small genomic regions determine male or female function, and some include genes controlling stamen or carpel development |

Plants show a wide range of sex chromosome age and divergence, which makes them useful for studying **early stages of sex chromosome evolution**.

### Sex Chromosome Evolution

#### Origin and Degeneration

```mermaid
flowchart TD
    A["Ancestral autosome pair"] --> B["A new sex-determining gene arises on one homolog"]
    B --> C["Sexually antagonistic alleles accumulate near the sex-determining gene"]
    C --> D["Recombination suppression, often via inversions"]
    D --> E["Non-recombining region on proto-Y or proto-W"]
    E --> F["Muller's ratchet, background selection, genetic hitchhiking"]
    F --> G["Gene loss, accumulation of repeats and degeneration"]
    G --> H["Heteromorphic sex chromosomes: small gene-poor Y or W"]
    H --> I["Dosage compensation evolves in some lineages"]
    H --> J["Possible turnover: new sex-determining gene replaces the old"]
```

**Stages**

1. **Autosomal pair.** An ordinary pair of chromosomes.
2. **Sex-determining locus emerges.** A mutation creates a new male-determining (or female-determining) allele.
3. **Recombination suppression.** Selection favors linkage between the sex-determining gene and nearby alleles that benefit one sex (**sexually antagonistic selection**), often through inversions. The non-recombining region can extend in steps called **evolutionary strata**.
4. **Degeneration.** Without recombination, the sex-limited chromosome (Y or W) accumulates deleterious mutations and repetitive DNA, and it loses functional genes through several processes:
   - **Muller's ratchet:** irreversible accumulation of deleterious mutations in a non-recombining lineage.
   - **Hill–Robertson interference** and **background selection:** weakened efficiency of selection due to linkage.
   - **Genetic hitchhiking:** deleterious alleles linked to a beneficial one are carried to higher frequency.
5. **Dosage compensation** may evolve to restore balance of expression between X-linked genes in the sexes.
6. **Possible loss or turnover.** In some lineages the degenerate Y or W is lost or replaced by a new sex-determining system (**sex chromosome turnover**), such as in many fish, frogs, and some lizards.

**Evolutionary strata in humans.** Comparisons of X and Y gene divergence reveal several regions, called strata, that stopped recombining at different times. The oldest stratum is estimated to have formed more than 150 million years ago, with the most recent stratum much younger [approximate; dates vary by study]. The Y chromosome has lost most of the ancestral genes it shared with the X, leaving roughly a few dozen to a few hundred ancestral genes depending on how they are counted.

**Heteromorphic and homomorphic sex chromosomes**

| Type | Description | Example |
| --- | --- | --- |
| Heteromorphic | X and Y (or Z and W) differ in size and gene content | Mammals, birds |
| Homomorphic | The sex chromosomes look alike and have only a small differentiated region | Many frogs (with frequent turnover), ratite birds (ostrich and emu have mostly recombining ZW), some fish and plants |

[Interpretation of the speed and extent of Y degeneration is debated, and some studies suggest the human Y has been relatively stable for tens of millions of years.]

### Dosage Compensation

When one sex has one copy of a chromosome and the other has two, gene dosage is unbalanced unless compensated. Different lineages use different strategies.

| Organism | Strategy | Mechanism |
| --- | --- | --- |
| Mammals | **X-chromosome inactivation (XCI)** in females | One X chromosome is silenced in each somatic cell, with silencing initiated by the long non-coding RNA ***XIST*** |
| *Drosophila* | **Hypertranscription of the male X** | The MSL complex (with the roX RNAs) increases transcription of the single male X by roughly two-fold |
| *C. elegans* | **Down-regulation of both X chromosomes in hermaphrodites** | The dosage compensation complex (related to condensin) reduces X transcription by about half in $XX$ individuals |
| Birds | **Incomplete dosage compensation** | Z-linked genes show partial compensation, varying by gene, with a male-biased expression of many Z genes |
| Platypus | Partial, locus-dependent | Patterns differ among sex chromosome regions |

#### X-Inactivation in Mammals

- **Random XCI** in the embryo proper: each cell silences either the maternal or the paternal X, and the choice is inherited by its descendants.
- ***XIST*** is expressed from the future inactive X and coats it in cis, recruiting silencing complexes including Polycomb proteins, which leads to heterochromatin formation.
- **Barr bodies** are the condensed inactive X visible in interphase nuclei of $XX$ cells. The number of Barr bodies equals the number of X chromosomes minus one.

$$\text{Barr bodies} = (\text{number of X chromosomes}) - 1$$

| Karyotype | Barr Bodies |
| --- | --- |
| 46,XX | 1 |
| 46,XY | 0 |
| 45,X | 0 |
| 47,XXY | 1 |
| 47,XXX | 2 |

- **Genes that escape XCI.** A fraction of X-linked genes (including those in PAR1 and many others) escape inactivation and are expressed from both X chromosomes. This helps explain some features of Turner syndrome and Klinefelter syndrome [the fraction of escapees is often cited as about 15–25% of human X-linked genes, varying by tissue and study].
- **Mosaicism.** Because XCI is random, heterozygous females are mosaics for X-linked alleles. Examples include calico and tortoiseshell cats (the orange locus on the X chromosome) and variable expression of X-linked disease in female carriers.
- **Imprinted XCI.** In mice (and some other mammals), the paternal X is preferentially inactivated in extraembryonic tissues. In marsupials, the paternal X is inactivated in all cells.

[Mechanistic details vary among species and cell types.]

### Quantitative Aspects

#### Sex Ratio and the Fisher Principle

In a population with an XY system, the primary sex ratio is expected to be about 1:1.

Fisher's argument explains why 1:1 is evolutionarily stable. If males were rarer than females, a parent producing sons would have more grandchildren on average, since each son would mate more often. Selection therefore favors the rarer sex until investment in the sexes is equal. In terms of fitness:

$$w_{\text{son}} \propto \frac{N_f}{N_m}, \qquad w_{\text{daughter}} \propto 1$$

where $N_f$ and $N_m$ are the numbers of females and males. Selection pushes $N_f/N_m$ toward 1 (when parental costs of sons and daughters are equal). Deviations (such as local mate competition in some wasps, with female-biased sex ratios) are predicted when the assumptions are violated.

**Local mate competition (Hamilton).** When related males compete with one another for mates (as in small isolated mating groups), selection favors a female-biased sex ratio. A commonly cited approximation for the evolutionarily stable proportion of sons is:

$$s^{*} = \frac{N - 1}{2N}$$

where $N$ is the number of foundress females contributing to a patch (assuming a basic model with haplodiploid parasitoid wasps). For $N = 1$, $s^{*} = 0$ (in practice, a few males are needed to fertilize the daughters, so a small positive fraction is seen). For large $N$, $s^{*} \to 0.5$. [This is a simplified model, and extensions apply with haplodiploidy and other assumptions.]

#### Expected Offspring Ratios for Sex-Linked Crosses

**X-linked recessive allele (XX/XY)**

| Cross | Daughters | Sons |
| --- | --- | --- |
| $X^{A}X^{a}$ (carrier mother) × $X^{A}Y$ | $\tfrac12$ $X^{A}X^{A}$, $\tfrac12$ $X^{A}X^{a}$ (all unaffected) | $\tfrac12$ $X^{A}Y$, $\tfrac12$ $X^{a}Y$ (affected) |
| $X^{a}X^{a}$ (affected mother) × $X^{A}Y$ | All $X^{A}X^{a}$ (carriers) | All $X^{a}Y$ (affected) |
| $X^{A}X^{A}$ × $X^{a}Y$ (affected father) | All $X^{A}X^{a}$ (carriers) | All $X^{A}Y$ (unaffected) |

**Z-linked recessive allele (ZZ/ZW)**

| Cross | Sons ($ZZ$) | Daughters ($ZW$) |
| --- | --- | --- |
| $Z^{a}W$ (affected female) × $Z^{A}Z^{A}$ (male) | All $Z^{A}Z^{a}$ (carriers) | All $Z^{A}W$ (unaffected) |
| $Z^{A}W$ (female) × $Z^{a}Z^{a}$ (affected male) | All $Z^{A}Z^{a}$ (carriers) | All $Z^{a}W$ (**affected**) |

The second ZW cross shows the **criss-cross pattern** in the opposite direction from XY: an affected father produces affected daughters and carrier sons. A classic example is the **barred plumage** locus (*B*) in chickens, which is Z-linked and dominant. A barred hen mated to a non-barred cock yields barred sons and non-barred daughters, which allows chicks to be sexed by feather pattern in sex-linked breeding lines.

#### Simulation: Sex Ratio from Different Systems

The code below simulates offspring sex from XY, ZW, haplodiploid, and *csd* systems.

**Code Example**

```python
import numpy as np

rng = np.random.default_rng(seed=11)
n = 100_000

# XY system: mother always gives X; father gives X or Y with equal probability
father_gamete = rng.choice(["X", "Y"], size=n)
xy_male_frac = np.mean(father_gamete == "Y")

# ZW system: father always gives Z; mother gives Z or W with equal probability
mother_gamete = rng.choice(["Z", "W"], size=n)
zw_female_frac = np.mean(mother_gamete == "W")

# Haplodiploid: queen fertilizes an egg with probability f (female), otherwise male
f = 0.75
fertilized = rng.random(n) < f
hd_male_frac = np.mean(~fertilized)

# Honeybee csd: k alleles equally common; queen is heterozygous; mate carries one allele
k = 15
queen = rng.choice(k, size=2, replace=False)
drone_alleles = rng.integers(0, k, size=n)           # drone allele from random mating
egg_alleles = rng.choice(queen, size=n)              # queen transmits one of her 2 alleles
diploid_male_frac = np.mean(egg_alleles == drone_alleles)

print(f"XY:  fraction male   = {xy_male_frac:.3f}")
print(f"ZW:  fraction female = {zw_female_frac:.3f}")
print(f"Haplodiploid (f=0.75): fraction male = {hd_male_frac:.3f}")
print(f"csd (k={k}): fraction of diploid zygotes that are homozygous = {diploid_male_frac:.3f}")
print(f"Expected 1/k approx = {1 / k:.3f}")
```

**Output**



```
XY:  fraction male   = 0.499
ZW:  fraction female = 0.501
Haplodiploid (f=0.75): fraction male = 0.250
csd (k=15): fraction of diploid zygotes that are homozygous = 0.067
Expected 1/k approx = 0.067
```

**Interpretation:** the XY and ZW systems give about 1:1 sex ratios, because the heterogametic parent produces the two gamete types with equal probability. In haplodiploidy, the sex ratio is set by the mother's control of fertilization. In the *csd* simulation, the homozygous fraction among fertilized eggs is about $1/k$ for a given queen, which supports the approximation given earlier. The queen's two alleles are fixed within a single run, but the expected homozygous fraction does not depend on which two alleles she carries when the drone allele distribution is uniform. Printed values vary with the random seed and software version.

### Experimental Approaches

| Approach | Principle | Use |
| --- | --- | --- |
| Karyotyping and banding | Visualize chromosome constitution | Identify heteromorphic sex chromosomes and aneuploidy |
| FISH and chromosome painting | Fluorescent probes locate specific sequences | Map sex-linked genes and identify sex chromosome regions |
| Genome sequencing, male versus female comparisons | Identify sequences or coverage differences between sexes | Find sex-linked regions (female-specific reads indicate W, male-specific reads indicate Y) |
| RAD-seq or GWAS for sex | Association of markers with sex | Detect sex-determining regions in non-model species |
| Gene knockout, knockdown, or transgenesis | Test the function of a candidate gene | Show *SRY* sufficiency (the *Sry* transgene converts XX mice to male), *DMRT1* function in birds |
| Temperature manipulation | Incubate eggs at controlled temperatures | Establish TSD pattern, pivotal temperature, and thermosensitive window |
| Gonadal histology and hormone assays | Assess gonadal sex and steroids | Distinguish gonadal sex from genetic sex |
| Cross designs with sex-linked markers | Follow inheritance of markers with sex | Determine whether the male or the female is heterogametic |

#### Workflow for Determining the Sex-Determination System of a New Species

```mermaid
flowchart TD
    A["New species: determine the sex determination system"] --> B["Raise offspring at several controlled temperatures"]
    B --> C{"Does sex ratio change with temperature?"}
    C -->|"Yes, strongly"| D["Suspect temperature-dependent sex determination"]
    C -->|"No"| E["Karyotype males and females"]
    E --> F{"Visible heteromorphic sex chromosomes?"}
    F -->|"Yes"| G["Identify heterogametic sex: XY or ZW"]
    F -->|"No"| H["Sequence males and females and compare coverage and SNPs"]
    H --> I{"Sex-specific or sex-linked region?"}
    I -->|"Yes"| J["Homomorphic or young sex chromosomes"]
    I -->|"No"| K["Test haplodiploidy, polygenic, or social determination"]
    D --> L["Check for genotype and temperature interaction (sex reversal)"]
    G --> M["Test candidate genes and dosage compensation"]
    J --> M
```

### Common Pitfalls

- **Treating the XY system as universal.** Birds, butterflies, many reptiles, and others use ZW or other systems, and many species use environmental cues.
- **Confusing sex determination with sex differentiation.** The initial trigger (such as *SRY*) differs from the downstream hormonal and anatomical differentiation.
- **Assuming that the Y chromosome determines sex in every organism.** In *Drosophila* and *C. elegans*, the X:A ratio determines sex, and the Y is not male-determining.
- **Saying that the "default" sex is female.** In mammals, ovarian development requires active signaling that suppresses the male pathway.
- **Mixing up the heterogametic sex.** Males are heterogametic in XY and XO systems, while females are heterogametic in ZW and ZO systems.
- **Assuming genotypic sex always equals phenotypic sex.** Disorders of sex development, hormone-related effects, and temperature overrides can cause discordance.
- **Using the term "sex-linked" loosely.** It refers to genes on the sex chromosomes, and "sex-limited" and "sex-influenced" refer to traits whose expression depends on sex but whose genes may be autosomal.
- **Ignoring the pseudoautosomal regions.** Genes in PARs show autosome-like inheritance despite being on the sex chromosomes.
- **Counting Barr bodies incorrectly.** The number is the number of X chromosomes minus one.
- **Generalizing from model species.** Mechanisms and gene roles vary, even within vertebrates.

**Key Points**

- Sex can be determined by a Y-linked or W-linked gene, by dosage (X:A ratio or Z dosage), by ploidy (haplodiploidy), by a single locus (*csd*), or by the environment.
- In mammals, *SRY* triggers *SOX9* and testis development, while pathways involving *WNT4*, *RSPO1*, and *FOXL2* promote the ovary and repress *SOX9*.
- In *Drosophila*, the X:A ratio controls *Sxl*, which regulates *tra* and *dsx* splicing and also the dosage compensation pathway.
- In birds and Lepidoptera, females are the heterogametic sex (ZW), and *DMRT1* dosage is a leading candidate for avian sex determination.
- Sex chromosomes evolve through recombination suppression and degeneration, and some lineages show frequent turnover or homomorphic sex chromosomes.
- Dosage compensation takes different forms: X inactivation in mammals, male X hypertranscription in *Drosophila*, and X down-regulation in *C. elegans*.
- TSD is common in reptiles and shows several patterns, with climate-warming consequences for sex ratios.
- Sex-linked inheritance follows sex chromosome transmission, and ZW systems show the criss-cross pattern in the opposite direction from XY systems.

**Conclusion**

Sex determination systems show that the control of sex has evolved many times, using sex-determining genes on specialized chromosomes, dosage of chromosomes or genes, ploidy, and environmental cues. The unifying principle for genetic systems is that a primary signal acts on a bipotential gonad through a regulatory cascade, with differences among lineages in the trigger and the genes involved. Because the sex-determining region of a chromosome often stops recombining, sex chromosomes provide a model for chromosome evolution, linkage, and dosage compensation. Understanding these mechanisms is needed to interpret sex-linked inheritance, chromosomal disorders, sex ratio evolution, and the vulnerability of environmentally sex-determined species to climate change.

**Related Topics**

- Sex-linked inheritance and pedigree analysis
- X-chromosome inactivation and *XIST* regulation
- Disorders of sex development and sex chromosome aneuploidy
- Evolution of sex chromosomes and recombination suppression
- Haplodiploidy, kin selection, and eusociality
- Temperature-dependent sex determination and climate change
- Gonad development and sex differentiation in vertebrates
- Dosage compensation mechanisms across taxa
- Sex ratio theory: Fisher's principle and local mate competition
- Hermaphroditism and sequential sex change in fish
- Plant sex chromosomes and the evolution of dioecy