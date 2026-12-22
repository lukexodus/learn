## Somatic and Germline Mutations


### Prerequisites

Each term below is defined briefly before the main content builds on it.

| Prerequisite | One-to-two-sentence refresher |
| --- | --- |
| **DNA structure and replication** | DNA is a double helix of two antiparallel strands, and DNA polymerases copy each strand during S phase. Each round of copying offers an opportunity for errors that can become mutations. |
| **Mutation** | A heritable change in the nucleotide sequence of DNA, such as a base substitution, an insertion or deletion (indel), or a larger structural change. "Heritable" here means passed to daughter cells at division. |
| **Mitosis and meiosis** | Mitosis produces two genetically identical diploid daughter cells and is the division used for growth and tissue maintenance. Meiosis produces four genetically distinct haploid gametes through one round of DNA replication and two rounds of division, with recombination between homologous chromosomes. |
| **Gametogenesis** | Gametes (sperm and eggs) develop from germline precursor cells. Spermatogenesis continues from puberty onward with ongoing stem cell division, whereas oogenesis begins before birth and arrests oocytes in meiotic prophase I until ovulation. |
| **Zygote and development** | Fertilization produces a single-celled zygote. Through repeated mitoses, the zygote gives rise to every cell in the body, including the next generation's germline. |
| **Alleles, dominance, and zygosity** | An allele is one version of a gene. Dominant alleles show their effect with one copy, recessive alleles need two copies, and heterozygous means the two copies differ. |

We need these first because the distinction between somatic and germline mutation depends entirely on **which cell lineage** a mutation occurs in, and that depends on the way mitosis, meiosis, and development route cells into either the body or the gametes.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| **Somatic cell** | Any cell of the body other than gametes and their precursors (e.g., skin, liver, neurons, blood). |
| **Germline** | The lineage of cells that give rise to gametes, including primordial germ cells, spermatogonia, oogonia, and the gametes themselves. |
| **Somatic mutation** | A mutation arising in a somatic cell. It can be passed to that cell's mitotic descendants but is not transmitted to offspring through the gametes. |
| **Germline mutation** | A mutation present in the germline (or in a gamete). It can be transmitted to offspring, and if transmitted, is then present in essentially every cell of the child. |
| **De novo mutation** | A mutation present in an individual but absent from both parents' somatic genomes. It typically arises in a parental gamete or early in the embryo. |
| **Constitutional (germline-derived) variant** | A variant present in all or nearly all cells of an individual, usually inherited or arising in the gamete or zygote. |
| **Mosaicism** | The presence of two or more genetically distinct cell populations in one individual that arose from a single zygote. |
| **Germline (gonadal) mosaicism** | Mosaicism confined to or including the germline, so that a parent without a detectable somatic variant can have multiple affected children. |
| **Clonal expansion** | Proliferation of a cell lineage descending from a single mutated cell. |

**Key Points**

- The classification depends on **where** the mutation occurs, not on the type of DNA change. A single-base substitution can be somatic in one person and germline in another.
- Somatic mutations are not inherited by offspring, but they can still be passed to many daughter cells within the same individual.
- A germline mutation, once transmitted, becomes a constitutional variant in the child. Germline status of a variant in a parent is the property that determines transmission risk.
- The distinction is based on the lineage, and in practice many mutations occur at an intermediate stage (early embryonic) and produce mosaicism that includes both somatic and germline tissue.

---

### The Weismann Barrier and Lineage Segregation

In animals, the germline is set aside early in development, and the somatic lineage does not normally contribute to gametes. This separation is called the **Weismann barrier** (after August Weismann).

```mermaid
flowchart TD
    Z["Zygote"] --> E["Early embryo cells"]
    E --> S["Somatic lineage: skin, liver, brain, blood, and so on"]
    E --> P["Primordial germ cells (set aside early)"]
    P --> G["Germline: spermatogonia and oogonia"]
    G --> M["Meiosis"]
    M --> GA["Gametes: sperm and eggs"]
    GA --> F["Fertilization: new zygote"]
    S -. "Mutations stay here" .-> X["Not passed to offspring"]
    G -. "Mutations here can be inherited" .-> F
```

**Key Points**

- In most animals, including mammals, primordial germ cells are specified early in embryonic development, so somatic mutations occurring later in life in other tissues cannot reach the gametes.
- In many **plants** and some other organisms, the germline is not set aside early. Floral meristem cells arise from the same stem cell populations that make vegetative tissue, so a mutation in a shoot meristem cell can be passed to flowers and seeds. This is why **somatic mutations in plants can become heritable** and why "bud sports" (e.g., certain apple and citrus varieties) can be propagated.
- The separation is not absolute in practice. Mutations arising in early embryonic cells can be present in both somatic tissue and the germline.

---

### Comparing Somatic and Germline Mutations

| Feature | Somatic mutation | Germline mutation |
| --- | --- | --- |
| **Cell type affected** | Non-reproductive body cells | Germ cells, gametes, or precursors |
| **Passed to offspring?** | No | Yes, if the affected gamete forms a zygote |
| **Distribution in the individual** | Only in the mutated cell and its descendants (a clone), so patchy (mosaic) | If inherited or arising in the zygote, present in all cells; if arising later in the germline, only in some gametes |
| **Detectability** | Needs sampling of the affected tissue; may be below detection thresholds in bulk blood tests | Typically detectable in blood or any tissue if constitutional |
| **Typical consequences** | Cancer, age-related decline, somatic mosaic disorders | Inherited disease, genetic variation, evolution |
| **Evolutionary significance** | None through direct inheritance (in most animals) | Source of heritable variation for natural selection |
| **Selection acts on it** | Within-individual (cell-level) selection, such as clonal expansion | Individual-level natural selection on offspring |
| **Recurrence risk for siblings** | Not applicable | Possible, especially with germline mosaicism in a parent |

---

### Origins of Somatic Mutations

Somatic mutations accumulate throughout life from several sources.

1. **Replication errors.** Every division of a stem or progenitor cell carries a small chance of an uncorrected copying error. Tissues with high turnover (colon crypts, skin, blood) have many divisions.
2. **Endogenous damage.** Spontaneous deamination of cytosine (especially methylated CpG), depurination, and oxidative damage from reactive oxygen species produce lesions that can be fixed as mutations.
3. **Exogenous mutagens.** Ultraviolet light, tobacco carcinogens, aflatoxin, and ionizing radiation produce characteristic damage patterns.
4. **Failures of repair.** Inherited or acquired defects in mismatch repair, nucleotide excision repair, or homologous recombination raise the rate.
5. **Mobile elements and structural events.** Retrotransposition (e.g., LINE-1), chromosomal breakage, and aneuploidy from mitotic errors.

#### How much somatic mutation accumulates?

- Sequencing of single cells and of clonal expansions from normal human tissues shows that somatic single-nucleotide variants accumulate approximately linearly with age in many tissues, at roughly tens of mutations per genome per year, with tissue-specific rates (this is a summary of published estimates, which vary by tissue and method).
- Sun-exposed skin accumulates more, with UV-signature mutations.
- Normal tissues are mosaics. Studies of normal skin, esophagus, and blood have found many small clones carrying known cancer driver mutations (e.g., *NOTCH1*, *TP53*) in people without cancer, indicating that driver mutations alone are not sufficient for cancer in most cases.

**Worked Example: Estimating somatic burden by age**

Assume a tissue accumulates 20 somatic single-nucleotide mutations per genome per year, in a linear pattern. At age 60:

$$N = r \times t = 20 \times 60 = 1200$$

mutations per genome in that cell lineage. This illustrates the arithmetic only, since real rates differ among tissues, are not perfectly constant, and are higher in some mutagen-exposed tissues.

---

### Consequences of Somatic Mutations

#### Cancer

Cancer arises from somatic mutations that accumulate in growth-control genes (proto-oncogenes and tumor suppressors) within a single cell lineage, which is then selected for growth advantage.

- **Driver mutations** confer a selective growth advantage, while **passenger mutations** do not and are carried along.
- Cancer typically requires multiple sequential alterations. The number of driver events estimated for many common adult solid tumors is small (on the order of a few), though estimates are model-dependent.
- Because the mutations are somatic, cancer generally is not inherited. An inherited germline mutation in a cancer-predisposition gene can still raise risk, as described in the section on shared genes below.

#### Somatic mosaic disorders

Some conditions result from post-zygotic somatic mutations that affect only part of the body. Examples:

| Condition | Gene (typical) | Notes |
| --- | --- | --- |
| **McCune–Albright syndrome** | *GNAS* | Activating mutation, found only in mosaic form; a constitutional version is thought to be lethal in the embryo (this is the commonly accepted explanation) |
| **Proteus syndrome** | *AKT1* | Mosaic activating variant causing asymmetric overgrowth |
| **Sturge–Weber syndrome** | *GNAQ* | Mosaic variant associated with vascular malformations |
| **PIK3CA-related overgrowth spectrum** | *PIK3CA* | Mosaic activating variants causing segmental overgrowth |

**Key Points**

- Some mutations are tolerated only in mosaic form, because a constitutional (all-cell) version would disrupt development too severely.
- The **severity and extent** of a mosaic disorder depend on **when** during development the mutation occurred (earlier means more tissues affected) and **which lineage** carries it.

#### Clonal hematopoiesis

- With age, blood stem cells acquire mutations (commonly in genes such as *DNMT3A*, *TET2*, and *ASXL1*) that confer a growth advantage, leading to a blood cell population dominated by one clone.
- This is called **clonal hematopoiesis of indeterminate potential (CHIP)** when the variant allele fraction in blood is at least 2% in people without a diagnosed blood cancer.
- CHIP is associated with increased risk of hematologic malignancy and of cardiovascular disease, though most people with CHIP do not develop blood cancer.

#### Aging

- Accumulated somatic mutation is one of several proposed contributors to aging and age-related disease. Its relative importance compared with other mechanisms (epigenetic drift, telomere shortening, proteostasis loss) is still debated.

#### Neurological somatic variation

- Neurons are post-mitotic and do not divide, but somatic mutations still accumulate in them with age, through transcription-associated damage and repair errors. Some neurological disorders (e.g., certain focal cortical dysplasias caused by mosaic *MTOR*-pathway variants) are associated with mosaic variants arising in neural progenitors during development.

---

### Origins of Germline Mutations

Germline mutations arise during the production of gametes or in early embryonic development.

#### Sources in the germline

| Source | Description |
| --- | --- |
| **Replication errors in germline stem cells** | Dividing spermatogonial stem cells copy DNA repeatedly; a small error rate per division adds up. |
| **Damage-induced mutations** | Endogenous and exogenous DNA damage, which can be unrepaired or misrepaired in germ cells. Evidence suggests that damage-induced (not purely replication-driven) processes contribute substantially, especially to the maternal contribution. |
| **Meiotic errors** | Failure of chromosomes to separate correctly (nondisjunction) gives aneuploid gametes. Errors in meiotic recombination (e.g., non-allelic homologous recombination) cause structural variants. |
| **Post-zygotic early embryonic mutations** | Mutations in the first few cell divisions of the embryo, which can appear in both the soma and the germline. |

#### Sex and age differences

Human germline mutation is asymmetric between parents.

| Feature | Paternal germline | Maternal germline |
| --- | --- | --- |
| **Cell divisions before gamete formation** | Many, and continuing throughout adult life in spermatogonial stem cells | Fewer; oogonia divide before birth, and oocytes arrest in prophase I |
| **Typical contribution to de novo point mutations** | Larger (commonly reported as about three to four times maternal, with variation between studies) | Smaller |
| **Age effect on point mutations** | Strong increase with paternal age (on the order of 1 to 2 additional de novo mutations per year of age; values vary by study) | Weaker increase with maternal age |
| **Age effect on chromosome number errors** | Small | Large: the risk of meiotic nondisjunction (e.g., trisomy 21) rises sharply with maternal age |

**Worked Example: Expected de novo mutations in a child**

Using an approximate human germline rate of $\mu \approx 1.2 \times 10^{-8}$ per base pair per generation and a diploid genome size of $G \approx 6.2 \times 10^{9}$ base pairs:

$$U = \mu \times G = (1.2 \times 10^{-8}) \times (6.2 \times 10^{9}) \approx 74$$

so roughly 70 new single-nucleotide mutations per child is expected on average. Trio sequencing studies report values in the range of about 50 to 80, depending on parental ages and methods.

Of those, only a very small number fall in protein-coding regions. The human exome is about 1 to 2% of the genome, so the expected number is roughly:

$$74 \times 0.015 \approx 1$$

about one coding de novo mutation per child, most of which are silent or have mild effects.

---

### Consequences of Germline Mutations

#### Heritable genetic disease

| Pattern | Description | Example |
| --- | --- | --- |
| **Autosomal dominant** | One mutated copy is sufficient to cause disease; many cases are de novo | Achondroplasia (*FGFR3*), Marfan syndrome (*FBN1*), neurofibromatosis type 1 (*NF1*) |
| **Autosomal recessive** | Two mutated copies needed; carriers are usually unaffected | Cystic fibrosis (*CFTR*), sickle cell disease (*HBB*), phenylketonuria (*PAH*) |
| **X-linked** | Gene on the X chromosome; males (with one X) are usually more severely affected | Duchenne muscular dystrophy (*DMD*), hemophilia A (*F8*) |
| **Mitochondrial** | Mutation in mitochondrial DNA, inherited through the maternal line | Leber hereditary optic neuropathy |

**Key Points**

- Many severe, early-onset dominant conditions arise from **de novo germline mutations** in unaffected parents.
- Achondroplasia shows a strong paternal-age effect, since the same *FGFR3* nucleotide change (c.1138G>A, or less commonly G>C) recurs in the majority of cases. This gives a **hotspot** effect, and the variant appears to be positively selected within the testis. This phenomenon, sometimes called "selfish spermatogonial selection," is well supported for several disorders, though its quantitative contribution to the population incidence is still under investigation.

#### Germline variation and evolution

- Germline mutations are the raw material of evolution. Most are neutral or mildly deleterious, and a small fraction is beneficial.
- Germline mutation, together with recombination, generates the genetic variation on which natural selection and genetic drift act.
- Germline mutation rate, population size, and selection together determine rates of molecular evolution (see the related topic on mutation rates).

#### Chromosomal aneuploidy

- Errors in meiosis generate gametes with an extra or missing chromosome. After fertilization, this leads to conditions such as Down syndrome (trisomy 21), Turner syndrome (45,X), or Klinefelter syndrome (47,XXY).
- Most aneuploidies are lethal in the embryo; trisomy 21 is among the few autosomal trisomies commonly compatible with live birth.

---

### Mosaicism: Between Somatic and Germline

The timing of a post-zygotic mutation determines which cells carry it.

```plaintext
Timing of mutation and its distribution (text only)

  Zygote ─► 2 cells ─► 4 cells ─► ... ─► embryo ─► fetus ─► adult
    │          │          │                │          │         │
    │          │          │                │          │         └─ Late somatic mutation:
    │          │          │                │          │            small clone in one tissue
    │          │          │                │          └─ Fetal mutation: one organ system
    │          │          │                └─ Mid-embryo mutation: large part of the body,
    │          │          │                   possibly germline too
    │          │          └─ Very early mutation: large fraction of all cells,
    │          │             soma AND germline
    │          └─ First division: about half of all cells
    └─ Pre-zygotic (in parent's gamete): constitutional in child (all cells)
```

#### Types of mosaicism

| Type | Distribution | Transmissible? |
| --- | --- | --- |
| **Somatic mosaicism** | Some somatic tissues only | No (germline not involved) |
| **Germline (gonadal) mosaicism** | Gonadal tissue carries the mutation; blood or other somatic tissue may not | Yes, with a risk equal to the fraction of mutated gametes |
| **Somatic and germline mosaicism** | Both | Yes, at a risk related to the proportion of mutated germ cells |

**Worked Example: Recurrence risk with germline mosaicism**

A parent with no detectable variant in blood has one child with a severe autosomal dominant disease caused by a de novo variant. Later, a second child has the same condition with the same variant. This pattern suggests that the parent carries the variant in a fraction of their germ cells.

If, for illustration, 10% of the parent's gametes carry the variant, the chance of an affected child in each pregnancy is:

$$P = 0.10$$

compared with a near-zero baseline for a parent without mosaicism and with roughly 50% for a parent who carries a constitutional heterozygous dominant variant. The exact fraction cannot usually be determined directly from blood testing. It can sometimes be estimated by testing sperm or by inference from the number of affected children. Because of this uncertainty, genetic counselors typically quote an **empirical recurrence risk range** (often cited in the low single-digit percent range for de novo dominant conditions, although values depend on the specific disorder and evidence base).

**Key Points**

- A de novo variant in a child does not guarantee zero risk for future siblings.
- A parent with mosaicism may show no symptoms or only mild ones if the somatic fraction is small.
- Detection depends on sequencing depth. High-depth sequencing can detect low-level mosaicism that standard depth would miss.

---

### Shared Genes: Germline Predisposition and Somatic Cancer

The same gene can be mutated in the germline in some people and somatically in others, with different consequences.

| Gene | Germline mutation | Somatic mutation |
| --- | --- | --- |
| ***TP53*** | Li–Fraumeni syndrome (high lifetime risk of multiple cancers) | Mutated in a large fraction of sporadic cancers of many types |
| ***BRCA1/2*** | Hereditary breast and ovarian cancer syndrome | Sporadic tumors can carry somatic loss of function |
| ***APC*** | Familial adenomatous polyposis | Mutated in most sporadic colorectal cancers |
| ***RB1*** | Hereditary retinoblastoma | Somatic loss in sporadic retinoblastoma and other cancers |
| ***MLH1/MSH2*** | Lynch syndrome | Somatic loss (e.g., by promoter methylation) in sporadic mismatch-repair-deficient tumors |

#### Knudson's two-hit hypothesis

Alfred Knudson's analysis of retinoblastoma proposed that tumor suppressor genes require inactivation of **both** copies for loss of function.

- **Hereditary cases:** The first hit is a germline mutation present in every cell. Only one additional somatic "second hit" in a retinal cell is needed. This explains why hereditary retinoblastoma tends to appear early, often in both eyes, with multiple tumors.
- **Sporadic cases:** Both hits must occur somatically in the same cell. This makes cancer less likely and later in onset, typically unilateral and single.

```plaintext
Two-hit model (text only)

Hereditary:   [germline hit 1] ──► every cell is heterozygous
                                      │
                                      ▼ one somatic hit 2 in any one cell
                                   tumor (often early, multiple, bilateral)

Sporadic:     normal cell ──► somatic hit 1 ──► somatic hit 2 (same cell)
                                      │
                                      ▼ both hits needed, rare
                                   tumor (later, usually single, unilateral)
```

**Key Points**

- A person with a germline predisposition variant still develops cancer only after additional somatic events. The germline variant raises risk, but does not by itself make cancer inevitable (this is known as **incomplete penetrance** for many such syndromes).
- Loss of the remaining normal allele in a heterozygote is called **loss of heterozygosity (LOH)**.

---

### Detecting Somatic and Germline Variants

#### Distinguishing by allele fraction

In sequencing data, the **variant allele fraction (VAF)** is the fraction of sequencing reads supporting the variant at a position. It offers a first clue about the origin of a variant in a diploid, copy-neutral region.

| Expected VAF | Interpretation |
| --- | --- |
| About 50% | Heterozygous constitutional (germline or early post-zygotic) variant |
| About 100% | Homozygous constitutional variant (or hemizygous, e.g., X-linked in males) |
| Substantially below 50% (e.g., 5 to 30%) | Possible mosaic or somatic variant, or a subclonal tumor mutation |
| Very low (below about 1 to 5%) | Possibly somatic mosaicism, or sequencing error; requires high-depth confirmation |

**Worked Example: Interpreting VAF**

A variant is seen in 38 of 100 reads at a position in a blood sample.

$$\text{VAF} = \frac{38}{100} = 0.38$$

This is lower than the 0.50 expected for a heterozygous constitutional variant, so mosaicism is possible. With only 100 reads, however, sampling variation is substantial. Under a binomial model with true VAF of 0.50, the standard deviation of the observed fraction is:

$$\sigma = \sqrt{\frac{p(1-p)}{n}} = \sqrt{\frac{0.5 \times 0.5}{100}} = 0.05$$

An observed 0.38 is about 2.4 standard deviations below 0.50, which is suggestive, but not conclusive. Higher depth or an independent method would give a firmer conclusion. (Other explanations, such as allelic bias in mapping, should also be considered.)

#### Matched tumor-normal sequencing

- A tumor sample is compared with a normal sample (usually blood) from the same person.
- Variants present in both are classed as germline (constitutional). Variants present only in the tumor are classed as somatic.
- A caveat: if the "normal" sample contains tumor cells or clonal hematopoiesis, some somatic variants can be misclassified.

#### Trio sequencing

- Sequencing of a child and both parents identifies **de novo** variants, which are present in the child but absent from both parents' blood.
- A caveat: a variant that appears de novo in blood could have been transmitted from a parent with germline mosaicism that is not detected in blood.

#### Single-cell and clonal sequencing

- Whole-genome sequencing of single cells, of clones grown from single cells, or of microdissected tissue structures (e.g., single colon crypts) allows direct measurement of the somatic mutations in one lineage, avoiding the dilution of bulk sampling.
- Duplex or error-corrected sequencing methods detect very low-frequency variants by reducing sequencing error.

```mermaid
flowchart TD
    A["Variant detected in sequencing data"] --> B{"Which samples carry it?"}
    B -->|"Child only, not in either parent"| C["De novo variant"]
    B -->|"Tumor only, not in matched normal"| D["Somatic tumor mutation"]
    B -->|"Tumor and matched normal"| E["Constitutional (germline) variant"]
    C --> F{"Seen in child's blood at about 50 percent VAF?"}
    F -->|"Yes"| G["Likely germline or very early post-zygotic"]
    F -->|"No, lower VAF"| H["Possible post-zygotic mosaicism"]
    D --> I["Check for clonal hematopoiesis contamination in the normal sample"]
```

---

### Mutational Processes and Rates: A Side-by-Side View

| Aspect | Somatic cells | Germline |
| --- | --- | --- |
| **Typical per-division mutation rate** | Varies by tissue; estimates are of a similar order of magnitude to germline | Roughly $10^{-10}$ to $10^{-9}$ per base pair per cell division (estimates vary) |
| **Number of divisions** | Very different by tissue (colon crypt stem cells divide often; neurons not at all in adulthood) | About 20 to 30 divisions by puberty for the male line, then about 23 divisions per year thereafter in spermatogonial stem cells (approximate figures commonly cited; they vary between estimates) |
| **Repair emphasis** | Variable; some tissues tolerate more damage | The germline is thought to have particularly effective maintenance, which is consistent with a lower per-division rate, though comparisons are difficult |
| **Fate of mutation** | Stays in the individual | Passes to the next generation if the gamete is used |
| **Selection** | Cell-level (clonal expansion of advantageous variants) | Organism-level (natural selection on offspring), plus possible selfish selection within the gonad |

**Key Points**

- Evolutionary theory predicts strong selection for **low germline mutation rates** relative to somatic ones, because deleterious germline mutations affect the fitness of offspring. Several lines of evidence are consistent with this, but exact comparisons between the germline and somatic per-division rates are still debated and depend on the cell types compared.
- Short-lived organisms are not subject to a strong force favoring somatic maintenance, which is one reason behind the "disposable soma" theory of aging. This theory is a hypothesis, and it is one of several explanations proposed.

---

### Special Cases and Exceptions

#### Plants

- Plants do not segregate a germline early. Cells in the shoot apical meristem give rise to leaves, stems, and later to flowers and gametes.
- A somatic mutation in a meristem cell can therefore be transmitted through seeds, and can also be propagated vegetatively (cuttings, grafts).
- Many commercial fruit varieties (e.g., certain navel oranges, nectarines from peach lineages, pink grapefruits) originated as **bud sports**, which are somatic mutations in a meristem that produced a branch with a new phenotype.
- Large long-lived trees have a surprisingly low per-year somatic mutation rate in some studies, which suggests protective mechanisms (such as slow division of meristem stem cells), though this is an active research area.

#### Mitochondrial DNA

- Mitochondrial DNA (mtDNA) is present in many copies per cell, and mutations can coexist with normal copies, a state called **heteroplasmy**.
- Germline transmission of mtDNA is generally maternal. A bottleneck during oogenesis can shift the proportion of mutant mtDNA sharply between mother and child.
- Somatic mtDNA mutations accumulate with age and in some cancers.

#### Transmissible cancers

- A rare exception to the rule that somatic mutations are not inherited is the existence of **transmissible cancers**, where tumor cells themselves pass between individuals. Examples include canine transmissible venereal tumor and Tasmanian devil facial tumor disease. In these cases, the "somatic" cells of one animal live on in others as a parasitic clonal lineage, rather than being transmitted through gametes.

#### Epimutations

- Heritable changes in gene regulation without a DNA sequence change (such as aberrant promoter methylation) can sometimes be germline-transmitted in plants and in rare reported human cases. These are not sequence mutations, so they are classified separately (see the related topic on epigenetic mechanisms).

---

### Clinical and Ethical Considerations

| Setting | Relevance of somatic vs. germline |
| --- | --- |
| **Cancer genetic testing** | Tumor testing identifies somatic mutations that guide targeted therapy. Germline testing identifies inherited predisposition, which has implications for the patient and relatives. Some tumor-only tests incidentally reveal likely germline variants, which may prompt confirmatory germline testing. |
| **Prenatal and preconception counseling** | Knowledge of germline mosaicism affects recurrence risk estimates. |
| **Gene therapy** | **Somatic gene therapy** modifies cells of the patient (e.g., ex vivo editing of blood stem cells for sickle cell disease) and is not passed to offspring. **Germline editing** would alter embryos or gametes so that changes could be inherited; it is prohibited or tightly restricted in many jurisdictions, and raises ethical issues that remain the subject of ongoing international debate. |
| **Mitochondrial replacement** | Techniques to avoid transmitting severe mtDNA disease involve a germline-relevant procedure, and are regulated differently from country to country. |
| **Occupational and environmental exposure** | Somatic mutagenesis relates to cancer risk of the exposed person. Germline effects of exposure (heritable mutation) have been demonstrated clearly in experimental organisms. In humans, studies of children of atomic-bomb survivors have not found a clear increase in inherited disease, though the studies have limited statistical power. |

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Cancer mutations are always inherited." | Most cancers result from somatic mutations and are not inherited. Only a minority of cases involve an inherited predisposition. |
| "If a mutation is de novo, it must be somatic." | De novo means absent from the parents' somatic cells. A de novo variant in a child is typically germline in origin (arising in a parental gamete or in the zygote), and is constitutional in the child. |
| "A somatic mutation can never affect the next generation." | In most animals, somatic mutations are not transmitted through gametes. Exceptions include plants (meristem mutations), transmissible cancers, and early embryonic mosaic mutations that also involve the germline. |
| "A negative blood test for a variant in a parent means zero recurrence risk." | Germline mosaicism confined to the gonad may not appear in blood, so a small residual recurrence risk can remain. |
| "A germline predisposition mutation means a person will get cancer." | Penetrance is often incomplete, and additional somatic changes are required. |
| "Mutations in non-dividing cells like neurons cannot occur." | Mutations still accumulate in post-mitotic cells through damage and repair errors, though replication-driven mutations do not. |
| "Only sperm count matters for paternal-age effects." | The paternal-age effect involves accumulated mutations in spermatogonial stem cells, so it is related to the mutation content of sperm, not to sperm quantity. |

---

### Checkpoint Questions

**Check your understanding before moving on.**

1. A mutation arises in a liver cell of an adult. Can it be passed to the person's children? Explain.

   *Answer:* No. Liver cells are somatic cells, and in animals the germline is segregated early, so a mutation in a liver cell does not enter the gametes. It can be passed on only to that cell's mitotic descendants within the same person.
2. Why does the risk of Down syndrome rise sharply with maternal age, while the number of de novo point mutations in a child rises more strongly with paternal age?

   *Answer:* Down syndrome usually results from meiotic nondisjunction in oocytes, which remain arrested in prophase I for decades, and the risk of chromosome segregation errors increases with oocyte age. Point mutations arise mostly from replication errors, which accumulate with the many divisions of spermatogonial stem cells during a man's life.
3. A healthy couple has two children with the same severe autosomal dominant condition, and both parents test negative for the variant in blood. What is the most likely explanation?

   *Answer:* Germline mosaicism in one parent, in which a fraction of that parent's gametes carry the variant even though it is not detectable in blood. (Other possibilities, such as non-paternity or a testing limitation, should be excluded.)
4. In a blood sample, a variant has a VAF of about 0.5 in a copy-neutral region. What does this suggest, and what would you consider if the VAF were 0.08?

   *Answer:* A VAF of about 0.5 suggests a heterozygous constitutional variant. A VAF of 0.08 suggests mosaicism, a subclonal somatic variant (for example, clonal hematopoiesis), or an artifact, which would need confirmation by deeper or independent sequencing.
5. Using Knudson's two-hit hypothesis, why does hereditary retinoblastoma usually appear earlier and more often in both eyes than sporadic retinoblastoma?

   *Answer:* In hereditary cases, every retinal cell already carries the first hit, so only one additional somatic hit is needed in any of many cells. In sporadic cases, both hits must occur in the same cell, which is much less likely.
6. Why can a somatic mutation in a plant be inherited more readily than in a mammal?

   *Answer:* Plants do not set aside a germline early, so meristem cells that produce vegetative tissue can also give rise to flowers and gametes. A mutation in such a cell can reach the seeds.

---

**Conclusion**

Somatic mutations arise in non-reproductive body cells and are confined to the individual, where they can produce cancer, mosaic disorders, clonal expansions in normal tissue, and contribute to aging. Germline mutations arise in gametes or their precursors and can be passed to offspring, serving as both a cause of inherited disease and the raw material of evolution. The distinction depends on cell lineage and timing, so mutations arising in the early embryo can produce mosaicism that includes both somatic and germline tissue. Germline mutation shows strong paternal-age effects for point mutations and maternal-age effects for chromosome number errors. The same genes can be altered in either lineage with different consequences, as shown by Knudson's two-hit model. Variant allele fraction, matched tumor-normal comparison, and trio sequencing help distinguish origins, and exceptions such as plants, transmissible cancers, and mitochondrial heteroplasmy show that the somatic and germline categories, while central to genetics, are shaped by the biology of each organism.

**Related Topics**

- Mutation rates and their measurement
- Mutagens and carcinogens
- Types of mutations and their effects on protein function
- Oncogenes, tumor suppressor genes, and the multistage model of cancer
- DNA repair pathways (BER, NER, MMR, HR, NHEJ)
- Meiosis, recombination, and nondisjunction
- Chromosomal abnormalities and aneuploidy
- Mitochondrial genetics and heteroplasmy
- Clonal hematopoiesis and somatic evolution in normal tissues
- Mosaicism and genetic counseling
- Gene therapy and genome editing (somatic versus germline)
- Epigenetic inheritance and epimutations