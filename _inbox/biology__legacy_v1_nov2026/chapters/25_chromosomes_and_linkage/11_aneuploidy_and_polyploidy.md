## Aneuploidy and Polyploidy


### Overview

Aneuploidy and polyploidy are the two principal classes of **chromosome number abnormalities** (numerical chromosomal aberrations). Both change the *number* of chromosomes in a cell rather than the *structure* of individual chromosomes.

- **Euploidy:** a chromosome number that is an exact multiple of the basic (monoploid) set. The monoploid number is written $x$, and the gametic (haploid) number is written $n$. In a diploid organism, $2n = 2x$. In humans, $x = n = 23$ and $2n = 46$.
- **Aneuploidy:** a chromosome number that is *not* an exact multiple of $x$, because one or a few chromosomes are gained or lost. Examples are $2n - 1$ (monosomy) and $2n + 1$ (trisomy).
- **Polyploidy:** a chromosome number with *more than two complete sets* of chromosomes, such as triploid ($3x$), tetraploid ($4x$), or higher.

Numerical abnormalities can be:

- **Constitutional (germline-derived):** present in essentially all cells of the individual, usually arising from meiotic or very early postzygotic errors.
- **Mosaic:** present in only some cells, usually arising from postzygotic mitotic errors.
- **Acquired (somatic):** present in a cell lineage such as a tumor, or in specialized tissues such as liver, where polyploidy is part of normal physiology.

**Key Points**

- Aneuploidy disturbs **gene dosage** for many genes at once and is generally more harmful than euploid changes. Most human aneuploidies are lethal in utero.
- Polyploidy preserves the *balance* between genes and is far better tolerated in plants than in animals.
- The main mechanism of aneuploidy is **nondisjunction**, the failure of homologous chromosomes or sister chromatids to separate.
- Polyploidy arises from whole-genome duplication by failed cell division, unreduced gametes, or multiple fertilization.
- Both phenomena are central to medical genetics, cancer biology, crop breeding, and evolution.

### Terminology Refresher

- **Homologous chromosomes:** the maternal and paternal copies of the same chromosome, which pair at meiosis I.
- **Sister chromatids:** the two identical DNA copies of a replicated chromosome, held together by cohesin until anaphase.
- **Cohesin:** the protein ring complex that holds sister chromatids together and is cleaved by separase at anaphase.
- **Kinetochore:** the protein structure on the centromere that attaches the chromosome to spindle microtubules.
- **Spindle assembly checkpoint (SAC):** a surveillance mechanism that delays anaphase until all kinetochores are correctly attached to the spindle.
- **Gamete (haploid, $n$):** a reproductive cell with one chromosome set.
- **Genome dosage balance:** the relative proportion of gene products encoded on different chromosomes.

### Classification of Ploidy States

```mermaid
flowchart TD
    N["Chromosome number variation"] --> EU["Euploidy: exact multiples of x"]
    N --> AN["Aneuploidy: gain or loss of individual chromosomes"]
    EU --> HAP["Monoploid or haploid: x"]
    EU --> DIP["Diploid: 2x"]
    EU --> POLY["Polyploidy: 3x, 4x, 5x, 6x and higher"]
    POLY --> AUTO["Autopolyploidy: one species contributes all sets"]
    POLY --> ALLO["Allopolyploidy: two or more species contribute sets"]
    AN --> MONO["Monosomy: 2n-1"]
    AN --> NULLI["Nullisomy: 2n-2"]
    AN --> TRI["Trisomy: 2n+1"]
    AN --> TETRA["Tetrasomy: 2n+2 same chromosome"]
    AN --> DBL["Double trisomy: 2n+1+1"]
```

| Term | Chromosome constitution | Symbol (diploid, $2n$) | Example |
| --- | --- | --- | --- |
| Monoploid / haploid | One set | $x$ or $n$ | Male honeybee (drone) |
| Diploid | Two sets | $2x$ | Most animals, humans (46) |
| Triploid | Three sets | $3x$ | Seedless banana, triploid human conceptus (69) |
| Tetraploid | Four sets | $4x$ | Potato, many *Xenopus* species |
| Hexaploid | Six sets | $6x$ | Bread wheat |
| Octoploid | Eight sets | $8x$ | Strawberry (cultivated) |
| Monosomy | One chromosome missing | $2n - 1$ | Turner syndrome (45,X) |
| Nullisomy | Both copies of a chromosome missing | $2n - 2$ | Viable only in polyploids (for example, wheat) |
| Trisomy | One extra chromosome | $2n + 1$ | Down syndrome (47,XX,+21) |
| Tetrasomy | Two extra copies of the same chromosome | $2n + 2$ | Pallister-Killian (mosaic tetrasomy 12p, isochromosome) |
| Double trisomy | Extra copies of two different chromosomes | $2n + 1 + 1$ | 48,XXY,+21 |

The following schematic compares chromosome complements for one hypothetical organism with a haploid number of $n = 3$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Chromosome Number Variants for n = 3 (svg_diagram)</title>
<text x="10" y="22" font-size="14" font-weight="bold" fill="currentColor">Chromosome Number Variants for n = 3 (svg_diagram)</text>
<text x="10" y="60" font-size="12" fill="currentColor">Diploid (2n = 6)</text>
<rect x="190" y="44" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="206" y="44" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="240" y="44" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="256" y="44" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="290" y="44" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<rect x="306" y="44" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<text x="10" y="112" font-size="12" fill="currentColor">Monosomy (2n - 1 = 5)</text>
<rect x="190" y="96" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="240" y="96" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="256" y="96" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="290" y="96" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<rect x="306" y="96" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<text x="10" y="164" font-size="12" fill="currentColor">Trisomy (2n + 1 = 7)</text>
<rect x="190" y="148" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="206" y="148" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="222" y="148" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="260" y="148" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="276" y="148" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="310" y="148" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<rect x="326" y="148" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<text x="10" y="216" font-size="12" fill="currentColor">Triploid (3n = 9)</text>
<rect x="190" y="200" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="206" y="200" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="222" y="200" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="260" y="200" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="276" y="200" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="292" y="200" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="330" y="200" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<rect x="346" y="200" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<rect x="362" y="200" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<text x="10" y="268" font-size="12" fill="currentColor">Tetraploid (4n = 12)</text>
<rect x="190" y="252" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="206" y="252" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="222" y="252" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="238" y="252" width="12" height="26" rx="5" fill="#ef9a9a" stroke="#444" />
<rect x="276" y="252" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="292" y="252" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="308" y="252" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="324" y="252" width="12" height="26" rx="5" fill="#90caf9" stroke="#444" />
<rect x="362" y="252" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<rect x="378" y="252" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<rect x="394" y="252" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<rect x="410" y="252" width="12" height="26" rx="5" fill="#a5d6a7" stroke="#444" />
<text x="10" y="310" font-size="11" fill="currentColor">Each color is one chromosome type; each bar is one chromosome copy.</text>
</svg>

### Aneuploidy

#### Types of Aneuploidy

- **Monosomy ($2n - 1$):** loss of one copy of a chromosome. In humans, autosomal monosomies are almost always lethal early in development. The only common viable monosomy is 45,X (Turner syndrome), and most 45,X conceptions are still lost spontaneously.
- **Nullisomy ($2n - 2$):** loss of both copies of a chromosome pair. It is lethal in diploids, but tolerated in some polyploids because of genetic redundancy (for example, nullisomic-tetrasomic stocks of wheat).
- **Trisomy ($2n + 1$):** one extra chromosome copy. Viable human autosomal trisomies at birth are trisomy 21, 18, and 13, and mosaic forms of some others.
- **Tetrasomy and pentasomy:** two or three extra copies of one chromosome. These occur mainly for sex chromosomes (for example, 48,XXXX; 49,XXXXY) and small chromosomes.
- **Partial aneuploidy:** gain or loss of part of a chromosome, usually from a structural rearrangement rather than whole-chromosome segregation errors.

#### Mechanisms: Nondisjunction

**Nondisjunction** is the failure of chromosomes to separate properly during cell division. Its outcomes depend on when it occurs.

```mermaid
flowchart TD
    ND["Nondisjunction"] --> M1["Meiosis I: homologs fail to separate"]
    ND --> M2["Meiosis II: sister chromatids fail to separate"]
    ND --> MIT["Postzygotic mitosis: sister chromatids fail to separate"]
    M1 --> M1O["All four gametes abnormal: two n+1 (with both homologs), two n-1"]
    M2 --> M2O["Two gametes normal, one n+1, one n-1"]
    MIT --> MITO["Mosaic individual: normal, trisomic and monosomic cell lines"]
```

| Stage of error | Gametes produced from one meiocyte | Notes |
| --- | --- | --- |
| Meiosis I nondisjunction | 2 gametes $n + 1$ (carrying both homologs, heterozygous for centromere-proximal markers), 2 gametes $n - 1$ | All four products are aneuploid |
| Meiosis II nondisjunction | 1 gamete $n + 1$ (two identical sister chromatids, homozygous for centromere-proximal markers), 1 gamete $n - 1$, 2 normal gametes | Half of the products are normal |
| Mitotic nondisjunction | Daughter cells $2n + 1$ and $2n - 1$ | Produces mosaicism; the monosomic cell line often dies |

Marker analysis can distinguish the stage of origin. Inheritance of both different parental homologs (heterozygosity at centromeric markers) points to meiosis I, while inheritance of two identical copies (homozygosity) points to meiosis II (ignoring crossovers, which can confound the analysis).

Related mechanisms:

- **Anaphase lag:** a chromosome lags in anaphase and is excluded from the daughter nucleus, giving monosomy (or mosaic monosomy). Many cases of 45,X are thought to arise this way, or from loss of a sex chromosome after fertilization.
- **Premature separation of sister chromatids (PSSC):** early loss of cohesion in meiosis I, so chromatids segregate at random.
- **Trisomy rescue:** a trisomic zygote loses one of the three chromosomes in an early mitosis, restoring a diploid state. If the lost chromosome is by chance from the parent that contributed the single copy, the remaining two copies come from one parent, producing **uniparental disomy (UPD)**.
- **Monosomy rescue and gamete complementation:** a monosomic zygote duplicates its single chromosome, or an $n + 1$ gamete combines with an $n - 1$ gamete, each producing UPD or a disomic state.

#### Molecular Causes of Meiotic Errors

- **Maternal age effect:** the risk of trisomy increases steeply with maternal age. Human oocytes begin meiosis in the fetal ovary, arrest in prophase I for decades, and complete meiosis I only at ovulation. Cohesin loss over time (age-related deterioration of the cohesion that holds bivalents together) and weakened chiasmata are leading explanations.
- **Altered recombination:** absent or very distal single crossovers leave bivalents prone to missegregation. Reduced recombination is associated with nondisjunction for chromosomes 21, 18, and X.
- **Spindle and kinetochore defects:** erroneous attachments (merotelic, syntelic), spindle instability in oocytes, and a relatively permissive SAC in human oocytes.
- **Environmental and genetic factors:** [Inference] some environmental exposures and genetic variants affecting recombination or cohesion modulate risk, but effect sizes are modest and not fully established.

The approximate risk of a Down syndrome live birth by maternal age (population-dependent estimates):

| Maternal age (years) | Approximate risk of trisomy 21 at birth |
| --- | --- |
| 20 | About 1 in 1,500 |
| 30 | About 1 in 900 |
| 35 | About 1 in 350 |
| 40 | About 1 in 100 |
| 45 | About 1 in 30 |

Over 90% of cases of autosomal trisomy have a maternal meiotic origin, mostly meiosis I for trisomy 21. For trisomy 21, about 5% are paternal in origin, and extra sex chromosomes in 47,XXY and 47,XYY have mixed or paternal contributions (47,XXY is about equally maternal and paternal in origin, while 47,XYY is necessarily paternal, from meiosis II nondisjunction).

#### Human Aneuploidy Syndromes

##### Autosomal Aneuploidies

| Condition | Karyotype | Approximate incidence at birth | Main features |
| --- | --- | --- | --- |
| Down syndrome | 47,XX or XY,+21 | About 1 in 700 | Intellectual disability, characteristic facies, congenital heart defects (about 40-50%), hypotonia, increased risk of leukemia and early-onset Alzheimer disease |
| Edwards syndrome | 47,+18 | About 1 in 5,000 | Severe growth restriction, clenched hands, heart defects, high early mortality |
| Patau syndrome | 47,+13 | About 1 in 10,000 | Holoprosencephaly, cleft lip and palate, polydactyly, high early mortality |

Other autosomal trisomies (for example, trisomy 8, 9, and 16) are mostly found as mosaics in live births or as common causes of first-trimester miscarriage. Trisomy 16 is the most common trisomy among miscarriages. Overall, an estimated 10 to 30% of recognized human conceptions carry chromosome abnormalities, and aneuploidy is responsible for roughly half of first-trimester pregnancy losses (estimates vary by study design and population).

**Why trisomy 21, 18, and 13 are viable.** These are the autosomes with relatively few protein-coding genes (chromosome 21 has about 200-300 genes, chromosome 18 about 270, chromosome 13 about 300). Larger and gene-richer autosomes cause much earlier lethality.

##### Sex Chromosome Aneuploidies

Sex chromosome aneuploidies are better tolerated than autosomal aneuploidies because of **X-chromosome inactivation (XCI)**, which silences all but one X chromosome in each somatic cell, and because the Y chromosome carries few genes.

| Condition | Karyotype | Approximate incidence | Main features |
| --- | --- | --- | --- |
| Turner syndrome | 45,X (and mosaics) | About 1 in 2,500 female births | Short stature, gonadal dysgenesis, webbed neck, cardiac (bicuspid aortic valve, coarctation) and renal anomalies; typically normal intelligence |
| Klinefelter syndrome | 47,XXY | About 1 in 600 male births | Tall stature, hypogonadism, reduced fertility, gynecomastia; often mild cognitive or language difficulties |
| Triple X syndrome | 47,XXX | About 1 in 1,000 female births | Often mild or no obvious features; tall stature, possible learning difficulties |
| Jacobs syndrome (XYY) | 47,XYY | About 1 in 1,000 male births | Tall stature, often normal phenotype, possible learning or behavioral difficulties |

The **Barr body** is the inactivated X chromosome seen as a dense chromatin body in interphase nuclei. The number of Barr bodies equals the number of X chromosomes minus one:

$$N_{\text{Barr}} = N_X - 1$$

Because XCI silences most but not all genes on the extra X (some genes in the pseudoautosomal regions and others escape inactivation), people with extra X chromosomes can still show phenotypic effects, and the *SHOX* gene is implicated in the stature phenotypes of Turner, Klinefelter, and triple X syndromes.

#### Gene Dosage Mechanisms of Aneuploid Phenotypes

1. **Dosage sensitivity:** a 50% increase (trisomy) or decrease (monosomy) in expression of dosage-sensitive genes disturbs development.
2. **Genome-wide transcriptional effects:** transcriptome studies of trisomy 21 report widespread gene expression changes beyond chromosome 21, including dysregulated expression domains across the genome.
3. **Gene-dosage imbalance hypothesis:** the idea that proteins in multiprotein complexes need stoichiometric balance, so changing the dosage of only some subunits is deleterious. This is also invoked to explain why aneuploidy is worse than polyploidy.
4. **Critical regions:** [Inference] for trisomy 21, some features map to a "Down syndrome critical region" on distal 21q, but the picture is thought to involve multiple regions plus genome-wide effects.
5. **Proteotoxic stress:** in yeast and mammalian cells, aneuploidy causes an excess of unbalanced proteins, which burdens proteostasis and slows proliferation (aneuploidy-associated stress responses).

#### Mosaicism and Uniparental Disomy

- **Mosaicism:** two or more cell lines with different karyotypes in the same individual, arising from postzygotic errors. Mosaic aneuploidy often produces a milder phenotype than full aneuploidy. **Confined placental mosaicism** is a situation in which the placenta contains an aneuploid cell line absent from the fetus.
- **Uniparental disomy:** inheritance of both copies of a chromosome from one parent. UPD matters when the chromosome carries imprinted genes (for example, chromosome 15, 11, 7, 14, and 6) or when it unmasks a recessive allele (isodisomy). Maternal UPD 15 causes Prader-Willi syndrome and paternal UPD 15 causes Angelman syndrome.

#### Aneuploidy in Other Organisms

- **Drosophila:** Bridges (1913-1916) used the discovery of X chromosome nondisjunction (producing XXY females and XO males) to provide the first experimental proof of the chromosome theory of inheritance. The "primary" and "secondary" nondisjunction distinction comes from this work.
- **Sex determination by X:autosome ratio:** in *Drosophila*, the ratio of X chromosomes to autosome sets determines sex. XXY flies are female, XO flies are sterile males, and 3X:2A "metafemales" are poorly viable.
- **Datura stramonium (Jimson weed):** Blakeslee (1920s) described a series of trisomic lines, each with a distinct capsule phenotype, corresponding to the 12 possible primary trisomics (n = 12).
- **Maize and wheat:** monosomic, trisomic, and nullisomic-tetrasomic series are used to assign genes to specific chromosomes. Sears' wheat aneuploid stocks are a classical example.
- **Yeast:** engineered aneuploid strains show proliferation defects and sensitivity to proteotoxic stress.
- **C. elegans:** the *him* (high incidence of males) mutants have elevated X chromosome nondisjunction, producing XO males.

#### Aneuploidy in Cancer

Most solid tumors and many hematologic cancers are aneuploid.

- **Chromosomal instability (CIN):** an ongoing high rate of chromosome gain and loss at mitosis. Causes include SAC defects, merotelic attachments, cohesion defects, centrosome amplification, and replication stress.
- **Dual role:** in normal cells, aneuploidy generally reduces fitness, but in tumors some gains and losses are selected because they increase copy number of oncogenes or reduce copy number of tumor suppressor genes.
- **Examples of recurrent arm- and chromosome-level changes:** gain of chromosome 7 in glioblastoma along with loss of chromosome 10; loss of 17p (including *TP53*) in many cancers; hyperdiploid and hypodiploid forms of acute lymphoblastic leukemia, which have different prognoses.
- **Whole-genome doubling (WGD):** an event, found in a large fraction of tumors (published estimates are of the order of 30 to 40% across cancer types), that is often followed by chromosome loss. WGD can buffer the effects of deleterious mutations.
- **Therapeutic relevance:** taxanes (microtubule stabilizers) cause mitotic arrest, and some therapies target aneuploidy tolerance. [Speculation] Exploiting aneuploidy-specific vulnerabilities is an active area of research and not an established treatment strategy.

### Polyploidy

#### Types of Polyploids

Polyploids are classified by the origin of their chromosome sets.

| Type | Origin | Meiotic pairing | Example |
| --- | --- | --- | --- |
| **Autopolyploid** | Duplication of the genome of a single species | Multivalents (quadrivalents in autotetraploids) with possible random pairing | Autotetraploid alfalfa, potato (cultivated, $4x$), watermelon (induced tetraploid) |
| **Allopolyploid** | Hybridization between different species, followed by genome doubling | Mostly bivalents, because each set pairs with its own homeologous partner | Bread wheat (6x), cotton (4x), canola (4x), tobacco (4x) |
| **Segmental allopolyploid** | Intermediate: partially differentiated genomes | Mix of bivalents and multivalents | Some ornamental species |

**Terms for pairing of related chromosomes:**

- **Homologous:** the same chromosome from the same ancestral set.
- **Homeologous:** partially similar chromosomes derived from a common ancestor but now in different subgenomes of an allopolyploid.

#### Mechanisms of Polyploid Formation

```mermaid
flowchart TD
    P["Formation of polyploids"] --> SOM["Somatic doubling"]
    P --> UG["Unreduced gametes"]
    P --> POLYSP["Polyspermy or polygyny"]
    SOM --> SOM1["Failed cytokinesis or endoreduplication"]
    SOM --> SOM2["Colchicine or oryzalin treatment"]
    UG --> UG1["First-division or second-division restitution in meiosis"]
    UG --> UG2["Fusion of unreduced gametes gives autotetraploid"]
    UG --> UG3["Triploid bridge: unreduced gamete plus normal gamete gives triploid"]
    POLYSP --> PS1["Two sperm fertilize one egg: triploid"]
    POLYSP --> PS2["Failure to extrude polar body: digynic triploid"]
```

1. **Somatic doubling:** mitotic nondisjunction of all chromosomes, failed cytokinesis, or **endoreduplication** (DNA replication without mitosis) doubles the chromosome number in a cell lineage. This can produce tetraploid sectors or whole plants.
2. **Unreduced (2n) gametes:** meiotic restitution (for example, failure of the first or second meiotic division, or abnormal spindle orientation) produces diploid gametes. Fusion of two unreduced gametes gives a tetraploid, and fusion of one unreduced with one reduced gamete gives a triploid. The "triploid bridge" is a route by which triploids can generate higher ploidy.
3. **Polyspermy and polygyny:** in animals, fertilization by two sperm (dispermy) or retention of a polar body (diploid egg fertilized by a haploid sperm) produces triploids.
4. **Induced polyploidy:** colchicine, oryzalin, or trifluralin disrupt microtubules and block spindle formation, and are used in plant breeding.

**Estimated frequency in nature:** it is commonly estimated that roughly 30 to 35% of living flowering plant species are recent polyploids, and that most angiosperms have undergone at least one polyploidization in their history (published values vary with method and definition).

#### Polyploidy in Plants

- **Gigas effects:** polyploids often have larger cells, which can produce larger organs (leaves, flowers, fruits), though total plant size does not always increase.
- **Seedlessness:** triploid plants have mostly unbalanced gametes because three homologs cannot divide evenly, so they are sterile. This is used to produce seedless watermelon and banana.
- **Fertility:** even-ploid plants (4x, 6x) are typically more fertile than odd-ploid plants, but autopolyploids can show reduced fertility from multivalent formation.
- **Genome buffering and heterosis:** allopolyploids "fix" hybrid vigor, because each homeologous gene remains heterozygous across subgenomes.
- **Examples of crop polyploids:**

| Crop | Ploidy | Origin |
| --- | --- | --- |
| Bread wheat (*Triticum aestivum*) | $6x = 42$ (AABBDD) | Hybridization of tetraploid emmer wheat (AABB) with diploid goat grass *Aegilops tauschii* (DD) |
| Cultivated cotton (*Gossypium hirsutum*) | $4x = 52$ | Hybridization of Old World (A genome) and New World (D genome) species |
| Rapeseed / canola (*Brassica napus*) | $4x = 38$ | Hybridization of *B. rapa* and *B. oleracea* |
| Potato (*Solanum tuberosum*) | $4x = 48$ | Autotetraploid |
| Strawberry (*Fragaria × ananassa*) | $8x = 56$ | Allo-octoploid |
| Seedless watermelon | $3x = 33$ | Cross of tetraploid with diploid |
| Cultivated banana | Often $3x = 33$ | Hybrid triploids |

**Classic example: *Raphanobrassica*.** Karpechenko (1928) crossed radish (*Raphanus sativus*, $2n = 18$) with cabbage (*Brassica oleracea*, $2n = 18$). The $F_1$ hybrid had $2n = 18$ (9 radish and 9 cabbage chromosomes) and was sterile because its chromosomes had no homologous partners. A spontaneous doubling to $2n = 36$ restored fertility, producing a new synthetic allotetraploid species. The plant had a radish-like root on a cabbage-like leaf, which made it agriculturally useless, but the work demonstrated experimental speciation by allopolyploidy.

**Classic example: *Triticale*.** An artificial allopolyploid from wheat (*Triticum*) and rye (*Secale*), used as a grain and forage crop.

#### Polyploidy in Animals

Polyploidy is rare in animals with chromosomal sex determination, partly because sex chromosome dosage (the X:autosome ratio) is disrupted. It is more common in animals with parthenogenesis or hermaphroditism.

- **Amphibians and fishes:** polyploid species and lineages exist in frogs (*Xenopus*, *Odontophrynus*), salmonids (a whole-genome duplication in the common ancestor), goldfish, and carp.
- **Insects and other invertebrates:** polyploid parthenogenetic lineages exist (for example, some weevils and brine shrimp).
- **Haplodiploidy:** in the Hymenoptera, males are haploid and females diploid, which is a normal state, not an abnormality.
- **Mammals:** the red viscacha rat (*Tympanoctomys barrerae*) was proposed as a tetraploid mammal, but later genomic analysis questioned the original interpretation, and the case is contested [Unverified].

**Polyploidy in humans:**

- **Triploidy (69,XXX; 69,XXY; 69,XYY):** found in an estimated 1 to 2% of conceptions and about 10 to 20% of chromosomally abnormal miscarriages. Nearly all are lost before term, and survivors beyond birth are rare and short-lived.
  - **Diandric triploidy** (extra paternal set, from dispermy or fertilization by a diploid sperm) is associated with a large, cystic, partial molar placenta and relatively normal fetal growth that is usually nonviable.
  - **Digynic triploidy** (extra maternal set, from a diploid egg) is associated with a small placenta and severe asymmetric intrauterine growth restriction.
  - These differences reflect **genomic imprinting**: paternal genomes favor placental growth, and maternal genomes favor embryonic growth.
- **Tetraploidy (92,XXXX; 92,XXYY):** much rarer in live births and nearly always lethal, though mosaic 46/92 individuals are reported.
- **Complete hydatidiform mole:** a placental proliferation with a diploid paternal-only (androgenetic) genome, usually from fertilization of an empty egg by one sperm that duplicates (46,XX) or by two sperm. It is related to imprinting and not strictly polyploidy, but is often discussed with it.

#### Normal Somatic Polyploidy (Endopolyploidy)

Many differentiated tissues are polyploid as a normal part of physiology.

| Tissue or organism | Mechanism | Purpose |
| --- | --- | --- |
| Human hepatocytes | Cytokinesis failure, endoreduplication | Many hepatocytes are tetraploid or octoploid; supports metabolic capacity and stress resistance |
| Megakaryocytes | Endomitosis | Up to 64N or 128N; supports platelet production |
| Cardiomyocytes | Binucleation and polyploidization | Adaptation to growth and stress |
| *Drosophila* salivary gland | Endoreduplication, producing polytene chromosomes | Large cells with high gene expression; polytene chromosomes were central to early cytogenetic mapping |
| Plant tissues (for example, *Arabidopsis* trichomes) | Endoreduplication | Cell enlargement |
| Trophoblast giant cells (rodents) | Endoreduplication | Placental function |

#### Meiosis in Polyploids

The regularity of meiosis depends on how chromosomes pair.

```mermaid
flowchart TD
    ST["Polyploid meiosis"] --> ODD["Odd ploidy: 3x, 5x"]
    ST --> EVENA["Even ploidy, autopolyploid: 4x"]
    ST --> EVENB["Even ploidy, allopolyploid: 4x, 6x"]
    ODD --> ODDO["Unpaired chromosomes segregate unevenly: unbalanced gametes, sterility"]
    EVENA --> EVENAO["Quadrivalents form: 2:2 segregation yields balanced gametes, but 3:1 or lagging reduces fertility"]
    EVENB --> EVENBO["Preferential bivalent pairing of homologs: regular segregation, fertile"]
```

**Gamete frequencies in an autotetraploid.** Consider an autotetraploid with four homologs of a chromosome, labeled A1 A2 A3 A4. With **random chromosome segregation** (and no crossing over between the gene and centromere), each gamete receives two of the four chromosomes. The number of combinations is:

$$\binom{4}{2} = 6$$

For a genotype $AAaa$ (duplex), with two $A$ and two $a$ chromosomes, the expected gamete types are:

| Gamete | Number of combinations | Frequency |
| --- | --- | --- |
| $AA$ | 1 | $\frac{1}{6}$ |
| $Aa$ | 4 | $\frac{4}{6}$ |
| $aa$ | 1 | $\frac{1}{6}$ |

Selfing $AAaa$ produces a $aaaa$ (nulliplex) offspring with probability:

$$\left(\frac{1}{6}\right)^2 = \frac{1}{36}$$

So the phenotypic ratio of dominant to recessive in the progeny of a selfed duplex under random chromosome segregation is 35:1. This differs from the 3:1 ratio expected for a diploid heterozygote. If a gene is far from the centromere, double reduction and crossing over between the locus and centromere change the expected frequencies, so the 35:1 ratio is the idealized limit.

For comparison, the autotetraploid simplex ($Aaaa$) produces gametes $Aa$ ($\frac{3}{6}$) and $aa$ ($\frac{3}{6}$), and selfing gives a 3:1 ratio of dominant to recessive phenotype with $\frac{1}{4}$ nulliplex ($aaaa$) progeny, which is not the same as the simplex expectation in a diploid.

For an allopolyploid with fixed heterozygosity (for example, an allotetraploid with $A_1A_1a_2a_2$ where the two loci are on different subgenomes), **disomic inheritance** applies and ratios follow diploid Mendelian expectations for each subgenomic locus. This gives, for a duplicate-gene system with two independent dominant loci, a 15:1 ratio in the selfed progeny (assuming complete dominance and functional redundancy of the two homeologous loci).

**Preferential pairing:** a gene such as *Ph1* in wheat (on chromosome 5B) suppresses homeologous pairing, enforcing bivalent pairing of true homologs. Wheat plants lacking *Ph1* show homeologous pairing and can be used to introgress alien chromosome segments into wheat.

**Diploidization:** over evolutionary time, polyploid genomes tend to return to a diploid-like state through chromosome rearrangement, gene loss (fractionation), subfunctionalization, and divergence of duplicated chromosomes, until pairing is again strictly bivalent.

#### Genetic and Phenotypic Consequences of Polyploidy

- **Gene dosage balance preserved:** all genes are duplicated in proportion, so relative dosage stays similar, unlike aneuploidy.
- **Larger cell size and nuclear volume:** cell size generally increases with ploidy, producing a "nucleotypic" effect. The ratio of cell surface area to volume decreases.
- **Slower cell cycle and development:** polyploids often have longer cell cycles and delayed flowering in plants.
- **Genetic redundancy:** polyploids tolerate loss-of-function mutations in one gene copy better, and so can more readily accumulate novel variation.
- **Epigenetic and regulatory changes ("genome shock"):** newly formed allopolyploids often show rapid changes in gene expression, DNA methylation, transposon activity, and sometimes loss of DNA sequence. Expression bias in favor of one parental subgenome (genome dominance) is common.
- **Increased heterozygosity and heterosis:** allopolyploids retain fixed heterozygosity.
- **Environmental tolerance and invasiveness:** [Inference] polyploid plants are often reported to show wider ecological tolerance and greater invasiveness, but the correlation is not universal.

### Aneuploidy Versus Polyploidy

| Feature | Aneuploidy | Polyploidy |
| --- | --- | --- |
| Change in number | Gain or loss of individual chromosomes | Gain of complete chromosome sets |
| Main mechanism | Nondisjunction, anaphase lag | Genome doubling, unreduced gametes, polyspermy |
| Gene dosage balance | Disturbed (imbalanced) | Largely preserved |
| Tolerance in animals | Usually lethal; limited viable cases | Usually lethal in mammals; tolerated in some fishes and amphibians |
| Tolerance in plants | Often reduced fertility and vigor; some viable trisomics | Common and often beneficial |
| Fertility | Typically reduced | Even-ploid often fertile; odd-ploid usually sterile |
| Typical human outcome | Trisomy 21, Turner, Klinefelter syndromes | Triploidy lost as miscarriage; normal endopolyploid tissues |
| Role in cancer | Very common; drives CIN | Whole-genome doubling common and often precedes aneuploidy |
| Experimental uses | Gene mapping (wheat, *Datura*, maize) | Crop improvement, speciation studies |

### Worked Examples

#### Example 1: Gametes from Nondisjunction

A diploid organism has a heterozygous genotype $Aa$ at a locus close to the centromere on chromosome 1. Predict the gametes from a single meiocyte in each type of nondisjunction (ignoring crossing over).

- **Meiosis I nondisjunction:** both homologs stay together and go to one pole. The resulting gametes are $Aa$, $Aa$, (no chromosome 1), (no chromosome 1). All four gametes are abnormal.
- **Meiosis II nondisjunction (in the cell carrying $A$):** the two $A$ chromatids go to the same pole. The gametes are $AA$, (no chromosome 1), $a$, $a$. Two gametes are normal ($a$, $a$), one is disomic, and one is nullisomic.

If an $n+1$ gamete $Aa$ is fertilized by a normal gamete $a$, the zygote is a trisomic $Aaa$, which can be used to infer the stage of origin (heterozygous centromeric markers for meiosis I errors versus homozygous markers for meiosis II errors).

#### Example 2: Chromosome Counts in Aneuploid and Polyploid Forms

For an organism with $2n = 14$ (so $x = n = 7$):

| Condition | Formula | Chromosome number |
| --- | --- | --- |
| Monosomic | $2n - 1$ | 13 |
| Trisomic | $2n + 1$ | 15 |
| Double trisomic | $2n + 1 + 1$ | 16 |
| Nullisomic | $2n - 2$ | 12 |
| Triploid | $3x$ | 21 |
| Tetraploid | $4x$ | 28 |
| Pentaploid | $5x$ | 35 |
| Haploid | $x$ | 7 |

The number of possible distinct primary trisomics equals the haploid number. For $n = 7$ there are 7 different primary trisomic types.

#### Example 3: Probability of a Balanced Gamete in a Triploid

A triploid organism has three copies of each of $n$ chromosome types. Each trivalent segregates in a 2:1 pattern, with each of the three chromosomes randomly assigned. A gamete is balanced (either $x$ or $2x$, a complete set or exactly two sets) only if all $n$ chromosome types go to the same side, either all 1 copy or all 2 copies.

For one chromosome, the probability that a gamete receives exactly 1 copy is $\frac{1}{2}$, and exactly 2 copies is $\frac{1}{2}$ (considering only 2:1 segregation and gamete choice). The probability of receiving a perfect haploid set is $\left(\frac{1}{2}\right)^n$, and a perfect diploid set is also $\left(\frac{1}{2}\right)^n$, so the total probability of a euploid gamete is:

$$P = 2\left(\frac{1}{2}\right)^n = \left(\frac{1}{2}\right)^{n-1}$$

For $n = 3$, $P = \frac{1}{4}$. For $n = 11$ (as in watermelon), $P = \frac{1}{1024}$, which is why triploid watermelon is effectively seedless. For humans ($n = 23$), $P = 2^{-22}$, about $2.4 \times 10^{-7}$.

#### Example 4: Down Syndrome Risk Calculation by Mechanism

A woman carries a Robertsonian translocation 14;21. For a simple count of balanced and unbalanced gametes, the earlier classical result applies: of the six theoretical gamete types, one third of liveborn offspring would be expected to be trisomy 21 if only the viable outcomes are counted. Empirical risk is lower and depends on the carrier's sex. This is a **translocation** trisomy and is treated under chromosomal rearrangements, but is mentioned here because it produces aneuploidy by segregation of a rearranged chromosome.

#### Example 5: Computing Gamete Frequencies in an Autotetraploid

```python
from itertools import combinations
from collections import Counter

def gamete_frequencies(genotype: str):
    """Gamete frequencies for an autotetraploid under random
    chromosome segregation (no double reduction, no crossing over
    between the locus and the centromere).
    genotype: string of 4 alleles, e.g. 'AAaa'."""
    alleles = list(genotype)
    pairs = list(combinations(range(4), 2))   # 6 equally likely pairs
    counts = Counter(
        "".join(sorted(alleles[i] for i in pair)) for pair in pairs
    )
    total = len(pairs)
    return {g: c / total for g, c in counts.items()}

for gt in ["AAAa", "AAaa", "Aaaa"]:
    freqs = gamete_frequencies(gt)
    print(gt, {k: round(v, 3) for k, v in sorted(freqs.items())})

# Probability of a recessive (aaaa) progeny from selfing
freqs = gamete_frequencies("AAaa")
p_aaaa = freqs.get("aa", 0) ** 2
print("P(aaaa) from selfing AAaa =", round(p_aaaa, 4))
```

**Output**



```
AAAa {'AA': 0.5, 'Aa': 0.5}
AAaa {'AA': 0.167, 'Aa': 0.667, 'aa': 0.167}
Aaaa {'Aa': 0.5, 'aa': 0.5}
P(aaaa) from selfing AAaa = 0.0278
```

The value $0.0278 = \frac{1}{36}$ matches the idealized 35:1 phenotypic ratio. Real values differ when double reduction or crossing over between the locus and centromere occurs.

### Detection Methods

| Method | What it detects | Notes |
| --- | --- | --- |
| Karyotype (G-banding) | Aneuploidy, polyploidy, large structural changes | Requires dividing cells; counts chromosomes directly |
| FISH (interphase) | Copy number of specific chromosomes (for example, 13, 18, 21, X, Y) | Rapid prenatal screening on uncultured cells |
| QF-PCR | Copy number of short tandem repeat markers | Rapid aneuploidy diagnosis for common trisomies; also detects triploidy as three alleles or a 1:1:1 pattern |
| Chromosomal microarray (SNP array) | Copy-number changes, mosaicism, regions of homozygosity (UPD) | SNP arrays can detect triploidy and, in some cases, UPD, but not balanced changes |
| Next-generation sequencing (read depth) | Whole-chromosome gains and losses | Used in noninvasive prenatal testing (NIPT) and PGT-A |
| Flow cytometry | Total DNA content (ploidy level) | Standard for plant ploidy; also used on tumors |
| Chromosome counting (root-tip squashes) | Ploidy in plants | Classical approach |
| Stomatal guard-cell size and pollen size | Indirect indicators of plant ploidy | Quick screening; not definitive |

**Screening and diagnosis in pregnancy:**

- **Maternal serum screening and nuchal translucency:** estimate risk for trisomy 21, 18, and 13.
- **Noninvasive prenatal testing (NIPT) (cell-free DNA):** analysis of fetal DNA in maternal plasma by counting reads per chromosome. High sensitivity for trisomy 21 (above 99% in studies) with a low false-positive rate in average-risk populations, but it is a screening test. Positive results need confirmation by amniocentesis or chorionic villus sampling because of confined placental mosaicism and other sources of false positives (for example, maternal copy-number variants or undetected maternal malignancy).
- **Preimplantation genetic testing for aneuploidy (PGT-A):** biopsies from embryos for testing. Because embryos can be mosaic and biopsies sample only a few trophectoderm cells, interpretation and clinical benefit are debated.

**Key quantitative relationship in read-depth methods.** For a chromosome with fraction $f$ of total reads in a euploid reference, a fetal trisomy with fetal DNA fraction $\phi$ in cell-free DNA increases the expected fraction approximately to:

$$f' = f\left(1 + \frac{\phi}{2}\right)$$

For example, with $\phi = 0.10$, the expected increase in chromosome 21 read fraction is about 5%. This small shift needs very high read counts and robust statistical thresholds (such as z-scores) to detect reliably.

### Evolutionary and Agricultural Significance

- **Whole-genome duplication (WGD) in evolutionary history:** two rounds of WGD (the 2R hypothesis) are proposed to have occurred early in vertebrate evolution, and a teleost-specific third round occurred in the ray-finned fish lineage. Most flowering plants and yeast (*Saccharomyces*) show ancient WGD signatures.
- **Speciation:** polyploidy can produce instant reproductive isolation, because triploid hybrids between a tetraploid and its diploid progenitor are largely sterile (a "triploid block"). Examples include recently formed allopolyploid species such as *Tragopogon miscellus* and *Spartina anglica* (a fertile allopolyploid that arose in the late 1800s in England after the introduction of American *Spartina alterniflora*).
- **Crop domestication:** polyploid crops are common, and polyploidization is a standard breeding method (for example, induced tetraploid rye, seedless watermelon, triticale).
- **Experimental aneuploid series:** monosomic, trisomic, and nullisomic stocks assign genes to chromosomes and chromosome arms, for example telocentric and ditelosomic lines in wheat.

### Dosage Compensation and Aneuploidy Tolerance

Organisms with chromosomal sex determination have evolved mechanisms that buffer sex chromosome dosage differences. These explain why sex chromosome aneuploidy is milder than autosomal aneuploidy.

| Organism | Compensation mechanism |
| --- | --- |
| Mammals | Random X chromosome inactivation in females, mediated by the long noncoding RNA *XIST* |
| *Drosophila* | Roughly twofold upregulation of the single male X, mediated by the MSL complex (male-specific lethal) |
| *C. elegans* | Downregulation of both X chromosomes in hermaphrodites by about half, using a condensin-like complex |

Autosomes have no equivalent global compensation system, which is a major reason autosomal aneuploidy usually produces severe phenotypes.

### Common Misconceptions and Pitfalls

**Key Points**

- Aneuploidy does not mean "extra chromosomes" only: monosomy (loss) is also aneuploidy, and a cell with $3n$ chromosomes is polyploid, not aneuploid.
- A cell with 92 chromosomes is polyploid (tetraploid), but a cell with 47 chromosomes is aneuploid. The test is whether the number is an exact multiple of $x$.
- Nondisjunction in meiosis I and meiosis II produces different gamete outputs: meiosis I affects all four products, while meiosis II affects only half.
- The maternal age effect applies mainly to meiotic nondisjunction in oocytes. The risk of paternal-origin aneuploidy does not rise as steeply with paternal age.
- Polyploidy is not rare in humans overall, because many normal tissues contain polyploid cells. What is rare in humans is *constitutional* polyploidy in a viable individual.
- Odd-ploid plants are not always sterile: apomixis (asexual seed production) allows some triploids to reproduce.
- In an autotetraploid, a 35:1 ratio is the idealized outcome of random chromosome segregation. It is not a universal property, and double reduction and linkage to the centromere alter the ratio.
- A normal NIPT result does not exclude all chromosomal abnormalities, and a positive result is a screening finding that needs diagnostic confirmation.

**Conclusion**

Aneuploidy and polyploidy are numerical chromosome abnormalities that differ mainly in the effect on gene dosage balance. Aneuploidy, arising mainly from nondisjunction and related errors in meiosis and mitosis, upsets the relative dosage of hundreds of genes and is a leading cause of miscarriage, congenital disorders, and cancer progression. Polyploidy, arising from genome doubling through unreduced gametes, polyspermy, or somatic duplication, keeps genes in proportion and is a major engine of plant evolution, speciation, and crop improvement, while also existing as a normal feature of specialized animal tissues. Understanding the mechanisms of segregation, the effect of ploidy on meiotic pairing and gamete frequencies, and the methods for detecting numerical changes connects classical chromosomal genetics with prenatal diagnosis, cancer cytogenetics, and plant breeding.

**Related Topics**

- Chromosomal rearrangements (deletions, duplications, inversions, translocations)
- Meiosis, cohesin, and the spindle assembly checkpoint
- Sex chromosomes and X-chromosome inactivation
- Genomic imprinting and uniparental disomy
- Dosage compensation mechanisms
- Gene mapping using aneuploid and polyploid stocks
- Chromosomal instability and whole-genome doubling in cancer
- Prenatal screening, NIPT, and preimplantation genetic testing
- Polyploid speciation and genome evolution
- Plant breeding with induced polyploidy
- Endoreduplication and endopolyploidy in development
- Apomixis and parthenogenesis