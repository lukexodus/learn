## Nondisjunction

**Key Points**

- Nondisjunction is the failure of homologous chromosomes or sister chromatids to separate properly during cell division, producing daughter cells with an abnormal number of chromosomes.
- It can occur in meiosis I, meiosis II, or mitosis, and each stage produces a distinct pattern of abnormal gametes or cells.
- Gametes with an extra or missing chromosome lead, after fertilization, to **aneuploidy**: trisomy ($2n+1$) or monosomy ($2n-1$).
- Most autosomal aneuploidies are lethal in early development. Viable examples in humans include trisomy 21 (Down syndrome), trisomy 18, trisomy 13, and sex chromosome aneuploidies such as 45,X and 47,XXY.
- The risk of meiotic nondisjunction in humans increases with maternal age, with errors arising predominantly in oogenesis.

### Definition and Scope

**Nondisjunction** is the failure of paired chromosomes (homologs in meiosis I) or sister chromatids (in meiosis II and mitosis) to disjoin, meaning both members of a pair move to the same pole instead of opposite poles. The result is that one daughter cell receives an extra copy and the other lacks a copy.

**Aneuploidy** is the condition of having a chromosome number that is not an exact multiple of the haploid number $n$. It differs from **euploidy** (complete chromosome sets, such as $2n$) and from **polyploidy** (more than two complete sets, such as $3n$ or $4n$).

| Term | Chromosome count (diploid organism) | Example in humans |
| --- | --- | --- |
| Euploid (disomic) | $2n = 46$ | Typical karyotype |
| Trisomy | $2n + 1 = 47$ | Trisomy 21 |
| Monosomy | $2n - 1 = 45$ | Turner syndrome (45,X) |
| Tetrasomy | $2n + 2$ (same chromosome four times) | 48,XXXX |
| Nullisomy | $2n - 2$ (both copies of one chromosome absent) | Generally lethal |

### Foundational Concepts

- **Homologous chromosomes**: a pair of chromosomes of the same type, one from each parent, carrying the same genes in the same order.
- **Sister chromatids**: the two identical copies of a replicated chromosome, joined at the centromere and by cohesin protein complexes.
- **Disjunction**: the normal separation of homologs (anaphase I) or sister chromatids (anaphase II and mitotic anaphase) to opposite poles.
- **Chiasma**: the physical connection between homologs formed at the site of a crossover. Chiasmata hold bivalents together until anaphase I and are needed for proper tension on the spindle.
- **Cohesin**: a protein complex that holds sister chromatids together. Arm cohesion is released at anaphase I, while centromeric cohesion is protected (by shugoshin, SGO) until anaphase II.
- **Spindle assembly checkpoint (SAC)**: a surveillance mechanism that delays anaphase until all kinetochores are correctly attached to spindle microtubules.

### Normal Chromosome Segregation (Reference)

In normal meiosis, one diploid cell undergoes DNA replication and two divisions to yield four haploid cells.

1. **Meiosis I** (reductional division): homologous chromosomes separate. Each daughter cell is haploid but each chromosome still consists of two sister chromatids.
2. **Meiosis II** (equational division): sister chromatids separate, yielding four haploid cells, each with one chromatid-derived chromosome per type.

```mermaid
flowchart TD
    A["Diploid cell 2n, DNA replicated"] --> B["Meiosis I: homologs separate"]
    B --> C["Two haploid cells, each with duplicated chromosomes"]
    C --> D["Meiosis II: sister chromatids separate"]
    D --> E["Four haploid gametes, n each"]
```

### Types of Nondisjunction

#### Nondisjunction in Meiosis I

Both homologs of a pair move to the same pole at anaphase I. After meiosis II proceeds normally, the outcome for the affected chromosome is:

- Two gametes with $n+1$ (each carries **both homologs**, so is heterozygous for the chromosome's parental origin in the absence of crossing over)
- Two gametes with $n-1$ (nullisomic for that chromosome)

#### Nondisjunction in Meiosis II

Meiosis I is normal, but in one of the two daughter cells the sister chromatids fail to separate at anaphase II. The outcome for the affected chromosome is:

- One gamete with $n+1$ (carries **two identical sister chromatids**, apart from crossover-derived differences)
- One gamete with $n-1$
- Two normal gametes with $n$

#### Nondisjunction in Mitosis

Failure of sister chromatids to separate in a mitotic division produces two daughter cells with $2n+1$ and $2n-1$. If this occurs in an early embryonic cell, the individual becomes a **mosaic**, having cell lines with different chromosome counts. Mitotic nondisjunction in somatic cells is also frequent in cancers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img">
<title>Nondisjunction outcomes (svg_diagram)</title>
<rect width="760" height="470" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Gamete Outcomes of Normal Meiosis versus Nondisjunction (svg_diagram)</text>

<text x="125" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Normal meiosis</text>

<text x="380" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Nondisjunction in meiosis I</text>

<text x="635" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Nondisjunction in meiosis II</text>

<text x="125" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Parent cell</text>

<rect x="112" y="92" width="12" height="36" rx="5" fill="`#c0392b`" />

<rect x="128" y="92" width="12" height="36" rx="5" fill="`#2471a3`" />

<text x="380" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Parent cell</text>

<rect x="367" y="92" width="12" height="36" rx="5" fill="`#c0392b`" />

<rect x="383" y="92" width="12" height="36" rx="5" fill="`#2471a3`" />

<text x="635" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Parent cell</text>

<rect x="622" y="92" width="12" height="36" rx="5" fill="`#c0392b`" />

<rect x="638" y="92" width="12" height="36" rx="5" fill="`#2471a3`" />

<text x="125" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">After meiosis I</text>

<rect x="75" y="170" width="12" height="36" rx="5" fill="`#c0392b`" />

<rect x="165" y="170" width="12" height="36" rx="5" fill="`#2471a3`" />

<text x="380" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">After meiosis I (homologs fail to separate)</text>

<rect x="325" y="170" width="12" height="36" rx="5" fill="`#c0392b`" />

<rect x="341" y="170" width="12" height="36" rx="5" fill="`#2471a3`" />

<text x="440" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">(no chromosome)</text>

<text x="635" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">After meiosis I (normal)</text>

<rect x="585" y="170" width="12" height="36" rx="5" fill="`#c0392b`" />

<rect x="675" y="170" width="12" height="36" rx="5" fill="`#2471a3`" />

<text x="125" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Gametes after meiosis II</text>

<rect x="55" y="262" width="12" height="36" rx="5" fill="`#c0392b`" />

<rect x="95" y="262" width="12" height="36" rx="5" fill="`#c0392b`" />

<rect x="145" y="262" width="12" height="36" rx="5" fill="`#2471a3`" />

<rect x="185" y="262" width="12" height="36" rx="5" fill="`#2471a3`" />

<text x="125" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1e8449`">4 gametes: n, n, n, n</text>

<rect x="300" y="262" width="12" height="36" rx="5" fill="#c0392b" />
<rect x="316" y="262" width="12" height="36" rx="5" fill="#2471a3" />
<rect x="345" y="262" width="12" height="36" rx="5" fill="#c0392b" />
<rect x="361" y="262" width="12" height="36" rx="5" fill="#2471a3" />
<text x="380" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">2 gametes n+1, 2 gametes n-1</text>
<rect x="565" y="262" width="12" height="36" rx="5" fill="#c0392b" />
<rect x="581" y="262" width="12" height="36" rx="5" fill="#c0392b" />
<rect x="655" y="262" width="12" height="36" rx="5" fill="#2471a3" />
<rect x="705" y="262" width="12" height="36" rx="5" fill="#2471a3" />
<text x="635" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">1 gamete n+1, 1 gamete n-1, 2 gametes n</text>
<rect x="190" y="400" width="14" height="14" fill="#c0392b" />
<text x="210" y="412" font-family="Arial, sans-serif" font-size="12" fill="#222222">Maternal-origin homolog</text>
<rect x="400" y="400" width="14" height="14" fill="#2471a3" />
<text x="420" y="412" font-family="Arial, sans-serif" font-size="12" fill="#222222">Paternal-origin homolog</text>
<text x="380" y="446" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Simplified: one chromosome pair, sister chromatids and crossing over not drawn individually.</text>
</svg>

```mermaid
flowchart TD
    A["Diploid cell, one chromosome pair"] --> B{"Meiosis I: do homologs separate?"}
    B -->|"Yes"| C["Two cells, each with one homolog"]
    B -->|"No: nondisjunction I"| D["One cell with both homologs, one cell with none"]
    C --> E{"Meiosis II: do sister chromatids separate?"}
    E -->|"Yes in both cells"| F["Four normal gametes, n"]
    E -->|"No in one cell: nondisjunction II"| G["Two normal n, one n+1, one n-1"]
    D --> H["Meiosis II proceeds normally"]
    H --> I["Two gametes n+1, two gametes n-1"]
```

#### Comparison of Nondisjunction Types

| Feature | Meiosis I | Meiosis II | Mitosis |
| --- | --- | --- | --- |
| Chromosomes that fail to separate | Homologs | Sister chromatids | Sister chromatids |
| Normal gametes produced | 0 of 4 | 2 of 4 | Not applicable |
| Abnormal gametes ($n+1$) | 2 | 1 | Not applicable |
| Abnormal gametes ($n-1$) | 2 | 1 | Not applicable |
| Product of fertilization with $n+1$ gamete | Trisomy with both parental homologs (heterozygous in the centromeric region) | Trisomy with two copies of one parental chromatid (homozygous in the centromeric region, ignoring crossovers) | Mosaicism |

### Molecular and Cellular Mechanisms

Nondisjunction can arise from several defects, and the relative contribution of each differs by chromosome, sex, and organism.

1. **Absent or reduced crossovers**: In meiosis I, chiasmata hold homologs together. A bivalent with no crossover (achiasmate) or with a crossover located very close to the centromere or telomere is more likely to missegregate. In human trisomy 21 of maternal origin, reduced recombination has been documented.
2. **Premature loss of cohesion**: Gradual deterioration of cohesin over time is thought to contribute to the maternal age effect. Oocytes arrested in prophase I from fetal life may lose cohesin before the divisions occur, allowing homologs or sister chromatids to separate prematurely and segregate at random (called **premature separation of sister chromatids**, PSSC).
3. **Spindle and kinetochore defects**: Merotelic attachments (one kinetochore attached to both poles) or syntelic attachments (both sister kinetochores attached to the same pole) can cause lagging or misdirected chromosomes.
4. **Checkpoint weakness**: The SAC in mammalian oocytes is comparatively permissive, so a few misaligned chromosomes may not prevent anaphase onset.
5. **Cohesin protection failure**: Mis-localization or loss of shugoshin can cause centromeric cohesion to be lost at anaphase I, producing premature sister chromatid separation.

[Inference] The relative contributions of cohesin loss, crossover placement, and spindle factors to age-related aneuploidy in human oocytes are still being investigated, and different studies attribute different weights to each mechanism.

### Aneuploidy: Consequences

Aneuploidy alters gene dosage for every gene on the affected chromosome. Because many gene products function in balanced stoichiometric ratios, dosage imbalance disrupts development and cell physiology.

**Fates of aneuploid conceptions in humans**

- A large share of early spontaneous miscarriages carry a chromosomal abnormality. Estimates are often cited at roughly half of first-trimester losses, though precise values vary among studies.
- Monosomy for an autosome is almost always lethal very early in development.
- Trisomies are usually lethal but a few, involving small chromosomes with fewer genes, can survive to birth.
- Sex chromosome aneuploidies are better tolerated because of X-chromosome inactivation (silencing of extra X chromosomes) and the small gene content of the Y chromosome.

### Autosomal Aneuploidies in Humans

| Syndrome | Karyotype | Approximate incidence at birth | Key features |
| --- | --- | --- | --- |
| Down syndrome | 47,XX,+21 or 47,XY,+21 | About 1 in 700 | Intellectual disability of variable degree, characteristic facial features, hypotonia, congenital heart defects, increased risk of leukemia and early-onset Alzheimer disease |
| Edwards syndrome | 47,+18 | About 1 in 5,000 to 1 in 6,000 | Severe intellectual disability, clenched hands, heart and kidney defects, very high early mortality |
| Patau syndrome | 47,+13 | About 1 in 10,000 to 1 in 16,000 | Severe central nervous system malformations, cleft lip and palate, polydactyly, very high early mortality |

Incidence figures are approximate and vary by population, screening practices, and reporting method.

Chromosomes 13, 18, and 21 are among the smallest autosomes and carry relatively few genes (chromosome 21 is the smallest human autosome), which is generally given as the reason trisomy for these chromosomes can be survived.

#### Down Syndrome Genetic Subtypes

| Subtype | Approximate share of cases | Mechanism |
| --- | --- | --- |
| Free (standard) trisomy 21 | About 95% | Meiotic nondisjunction, most often maternal meiosis I |
| Robertsonian translocation | About 3 to 4% | Long arm of chromosome 21 attached to another acrocentric chromosome (commonly 14); can be inherited from a balanced carrier parent |
| Mosaic Down syndrome | About 1 to 2% | Post-zygotic (mitotic) nondisjunction producing both normal and trisomic cell lines |

### Sex Chromosome Aneuploidies in Humans

| Karyotype | Name | Approximate incidence | Common features |
| --- | --- | --- | --- |
| 45,X | Turner syndrome | About 1 in 2,000 to 1 in 2,500 female births | Short stature, gonadal dysgenesis, webbed neck, heart defects; typical intelligence |
| 47,XXY | Klinefelter syndrome | About 1 in 500 to 1 in 1,000 male births | Tall stature, small testes, reduced fertility, variable learning difficulties |
| 47,XXX | Triple X syndrome | About 1 in 1,000 female births | Often mild or no obvious features; tall stature, possible learning difficulties |
| 47,XYY | XYY syndrome | About 1 in 1,000 male births | Tall stature, often mild learning or behavioral differences |
| 45,Y | (no viable embryo) | Not observed in live births | Lethal, as the X chromosome carries essential genes |

**Example: Origin of 47,XXY by meiotic nondisjunction**

- Nondisjunction of X chromosomes in oogenesis gives an egg with XX; fertilization by a Y-bearing sperm gives XXY.
- Nondisjunction of X and Y in meiosis I of spermatogenesis gives an XY sperm; fertilization of a normal egg (X) gives XXY.

**Example: Origin of 45,X**

- A sperm lacking a sex chromosome (nullisomic, $n-1$) fertilizing a normal X egg, or an egg lacking an X chromosome fertilized by an X-bearing sperm, gives 45,X. A substantial fraction of 45,X cases arise from paternal sex chromosome loss.

### Parent-of-Origin and Age Effects

#### Maternal Age Effect

In humans, the incidence of trisomy rises sharply with maternal age, particularly after about 35 years. Illustrative approximate risks of a Down syndrome pregnancy at term are shown below; published values differ among sources.

| Maternal age (years) | Approximate risk of Down syndrome at birth |
| --- | --- |
| 20 | About 1 in 1,500 |
| 30 | About 1 in 900 |
| 35 | About 1 in 350 |
| 40 | About 1 in 100 |
| 45 | About 1 in 30 |

The age effect is generally explained by the fact that oocytes begin meiosis in fetal life and remain arrested in prophase I (dictyate stage) for years to decades, during which cohesion and spindle-related functions deteriorate. [Inference] Paternal age appears to play a much smaller role in autosomal trisomy, though some sex chromosome aneuploidies show paternal contributions.

#### Parent-of-Origin Statistics

- Roughly 90% of trisomy 21 cases are of maternal origin, and most of those arise in maternal meiosis I.
- Trisomy 18 is also predominantly of maternal origin.
- Many 45,X and 47,XYY cases have a paternal origin.

### Detecting and Quantifying Nondisjunction

#### Karyotyping

A **karyotype** is an ordered display of chromosomes from a dividing cell arrested at metaphase. It identifies numerical abnormalities directly by counting.

**Example: Interpretation of a karyotype string**

- `46,XX`: normal female
- `47,XY,+21`: male with trisomy 21
- `45,X`: Turner syndrome
- `mos 47,XX,+21[12]/46,XX[8]`: mosaic female with 12 trisomic cells and 8 normal cells analyzed

#### Fluorescence In Situ Hybridization (FISH)

Fluorescent probes complementary to chromosome-specific sequences are hybridized to interphase or metaphase cells. The number of fluorescent signals per nucleus indicates the number of copies of the targeted chromosome. This method is rapid and does not require dividing cells.

#### Prenatal and Preimplantation Screening

| Method | Sample | What it detects | Diagnostic or screening |
| --- | --- | --- | --- |
| Cell-free DNA (cfDNA) screening | Maternal blood | Elevated risk of trisomies 21, 18, 13 and sex chromosome aneuploidies | Screening |
| Maternal serum markers and nuchal translucency ultrasound | Maternal blood and ultrasound | Risk estimation | Screening |
| Chorionic villus sampling (CVS) | Placental tissue | Fetal karyotype | Diagnostic |
| Amniocentesis | Amniotic fluid | Fetal karyotype | Diagnostic |
| Preimplantation genetic testing for aneuploidy (PGT-A) | Embryo biopsy | Chromosome counts in IVF embryos | Testing during IVF |

Screening tests estimate probability and require diagnostic confirmation of positive results. Performance values (sensitivity, false-positive rate) depend on the test, platform, and population.

#### Genetic Marker Analysis

Polymorphic DNA markers (such as microsatellites or single nucleotide polymorphisms) near the centromere can reveal whether an extra chromosome carries two different parental homologs (consistent with meiosis I error) or two identical copies (consistent with meiosis II error, absent crossing over).

### Quantitative Treatment

**Expected gamete proportions from a single nondisjunction event**

For a given chromosome pair in a single meiocyte:

$$\text{Meiosis I error: } 0\% \text{ normal},\ 50\% \ (n+1),\ 50\% \ (n-1)$$



$$\text{Meiosis II error (one daughter cell): } 50\% \text{ normal},\ 25\% \ (n+1),\ 25\% \ (n-1)$$

**Zygote outcome after fertilization with a normal gamete**

Fertilization of an $n+1$ gamete with a normal $n$ gamete gives $2n+1$ (trisomy). Fertilization of an $n-1$ gamete with a normal $n$ gamete gives $2n-1$ (monosomy).

**Probability that a gamete is aneuploid for at least one of 23 chromosomes**

If each chromosome has an independent per-chromosome probability $p$ of being missegregated in a given meiosis, then the probability that a gamete carries no error is:

$$P(\text{euploid}) = (1-p)^{23}$$

and the probability of at least one aneuploidy is:

$$P(\text{aneuploid}) = 1 - (1-p)^{23}$$

For example, if $p = 0.01$, then $P(\text{aneuploid}) = 1 - 0.99^{23} \approx 0.206$ (about 21%). This is a simplified model; real error rates vary widely by chromosome and age, and independence between chromosomes is an assumption.

**Example: Probability calculation for a trisomy 21 offspring**

If the probability of an $n+1$ gamete for chromosome 21 from a given parent is $q$, and the other parent contributes a normal gamete, the probability of a trisomic zygote is $q \times 1 = q$. If both parents have chance $q_1$ and $q_2$ of producing an $n+1$ gamete, then:

- Trisomy (one extra copy): $q_1(1-q_2) + q_2(1-q_1)$
- Tetrasomy (both gametes extra): $q_1 q_2$

### Nondisjunction in Model Organisms and Genetics Experiments

**Calvin Bridges' experiment (1913–1916)** provided classic evidence for the chromosome theory of inheritance using nondisjunction of the X chromosome in *Drosophila melanogaster*.

- Crossing a white-eyed female ($X^wX^w$) with a red-eyed male ($X^+Y$) is expected to produce red-eyed daughters and white-eyed sons.
- Bridges observed rare exceptional offspring: white-eyed females and red-eyed males.
- He explained them by nondisjunction of the X chromosomes in the female, producing $X^wX^w$ and nullo-X eggs. Fertilization gave $X^wX^wY$ (white-eyed, fertile female) and $X^+0$ (red-eyed, sterile male).
- Cytological examination confirmed the predicted chromosome constitutions. This result linked a specific gene (*white*) to a specific chromosome (X).

| Egg type | Sperm type | Zygote | Phenotype in *Drosophila* |
| --- | --- | --- | --- |
| $X^wX^w$ | $X^+$ | $X^wX^wX^+$ | Usually dies (metafemale) |
| $X^wX^w$ | $Y$ | $X^wX^wY$ | White-eyed female |
| Nullo-X (no X) | $X^+$ | $X^+0$ | Red-eyed, sterile male |
| Nullo-X (no X) | $Y$ | $0Y$ | Dies |

In *Drosophila*, a 45,X-like individual ($X0$) develops as a sterile male, whereas in humans 45,X develops as a female. This shows that sex determination mechanisms differ among species (X-to-autosome ratio in flies versus presence of the SRY gene on the Y in mammals).

### Nondisjunction in Plants and Other Organisms

- **Trisomics in *Datura stramonium* (Jimson weed)**: Blakeslee's work in the early 20th century identified twelve distinct trisomic types, each with distinct capsule morphology, one for each chromosome.
- **Aneuploidy in plants** is often better tolerated than in animals, especially in polyploid species, because extra or missing chromosomes can be buffered by redundant gene copies.
- **Yeast** (*Saccharomyces cerevisiae*) is widely used to study the molecular control of segregation, including cohesin, kinetochore, and checkpoint mutants.

### Mitotic Nondisjunction, Mosaicism, and Cancer

- **Mosaicism**: Post-zygotic mitotic nondisjunction creates individuals with two or more cell populations. The severity depends on timing (earlier events affect more cells), tissues involved, and which cell lines survive.
- **Confined placental mosaicism**: the abnormal cell line is restricted to the placenta while the fetus is chromosomally normal, which can cause discordant prenatal test results.
- **Cancer**: Most solid tumors are aneuploid. Chromosomal instability (CIN), a continuing high rate of chromosome missegregation, is a hallmark of many cancers. [Inference] Aneuploidy is likely to contribute to tumor evolution by altering gene dosage of oncogenes and tumor suppressors, although it is also known to be detrimental to proliferation in many contexts, so its net effect is context dependent.

### Uniparental Disomy and Trisomy Rescue

**Uniparental disomy (UPD)** is the inheritance of both copies of a chromosome from a single parent. One route is **trisomy rescue**: a trisomic zygote loses one of its three copies, restoring a diploid count. If the lost chromosome was from the parent who contributed only one copy, the remaining two are from the same parent.

- If the two retained chromosomes are the two different homologs of one parent (heterodisomy), the origin is typically meiosis I nondisjunction followed by rescue.
- If they are two copies of the same homolog (isodisomy), the origin is typically meiosis II nondisjunction followed by rescue.
- UPD can cause disease through **genomic imprinting** (parent-of-origin-specific gene expression) or by unmasking recessive alleles. Examples include Prader-Willi syndrome (maternal UPD 15) and Angelman syndrome (paternal UPD 15).

### Chromosome Structure Changes Related to Nondisjunction

Nondisjunction is a *numerical* chromosome abnormality. It should be distinguished from *structural* abnormalities (deletions, duplications, inversions, translocations), although the two can be linked. For example, a balanced Robertsonian translocation carrier is phenotypically normal, but because of segregation patterns at meiosis I, may produce gametes that are unbalanced, leading to trisomy or monosomy.

| Feature | Numerical (nondisjunction) | Structural (rearrangement) |
| --- | --- | --- |
| Primary cause | Failed separation | Chromosome breakage and rejoining |
| Typical result | Aneuploidy | Deletion, duplication, inversion, translocation |
| Example | Trisomy 21 (free) | Cri du chat (5p deletion) |

### Practice Problems

**Problem 1.** A cell with $2n = 6$ undergoes meiosis. Nondisjunction of one homologous pair occurs in meiosis I. What chromosome numbers do the four resulting gametes have?

**Answer**: Two gametes with $n+1 = 4$ chromosomes and two gametes with $n-1 = 2$ chromosomes.

**Problem 2.** An individual with $2n = 46$ is heterozygous for a centromere-proximal marker, with alleles $A$ and $a$ on the two homologs of chromosome 21. A trisomic child is $AAa$ and the crossover rate near the centromere is negligible. Which division most likely failed?

**Answer**: Meiosis I, since the child received two different homologs from the parent ($A$ and $a$) plus a normal copy from the other parent. A meiosis II error would give two identical copies ($AA$ or $aa$) from that parent.

**Problem 3.** A woman with Turner syndrome (45,X) and a man with a normal karyotype are considered. Which parent's gamete lacked a sex chromosome in a case where the paternal X is absent?

**Answer**: The sperm lacked a sex chromosome (nullisomic, no X or Y), and fertilized an egg carrying a maternal X.

**Problem 4.** In a *Drosophila* cross of $X^wX^w \times X^+Y$, a female with white eyes appears. Give one genotype that explains this and the type of event involved.

**Answer**: $X^wX^wY$, produced by nondisjunction in the mother giving an $X^wX^w$ egg fertilized by a Y sperm.

**Problem 5.** If $p = 0.005$ per chromosome for an independent missegregation probability, what is the approximate probability that a human gamete (23 chromosomes) carries at least one aneuploid chromosome?

**Answer**: $1 - (1 - 0.005)^{23} = 1 - 0.995^{23} \approx 1 - 0.891 = 0.109$ (about 11%).

**Problem 6.** A pregnant woman has a positive cell-free DNA screening result for trisomy 21. Is this sufficient to diagnose Down syndrome?

**Answer**: No. cfDNA screening estimates risk and can produce false positives. Diagnosis requires an invasive test such as CVS or amniocentesis with karyotype analysis.

### Common Misconceptions

- **"Nondisjunction means a chromosome is lost during replication."** Nondisjunction occurs at the separation step (anaphase), after DNA has already been replicated correctly.
- **"Down syndrome is inherited in most cases."** Most cases of trisomy 21 are caused by a sporadic nondisjunction event and are not inherited, though the Robertsonian translocation form can be inherited.
- **"Only the mother's age matters."** Maternal age is the dominant risk factor for autosomal trisomy, but paternal factors contribute to some aneuploidies, and every age group can be affected.
- **"A meiosis II error produces four abnormal gametes."** A single meiosis II error in one cell produces two abnormal and two normal gametes. Only a meiosis I error makes all four gametes abnormal for that chromosome.
- **"Aneuploidy and polyploidy are the same."** Aneuploidy affects individual chromosomes, whereas polyploidy involves complete extra chromosome sets.

### Clinical and Ethical Considerations

- Genetic counseling interprets recurrence risk, which for free trisomy 21 is generally low (often cited as about 1% or the age-related risk, whichever is higher) but is substantially higher when a parent carries a balanced translocation.
- Prenatal testing involves personal decisions, and counseling is intended to support informed, non-directive choices.
- Aneuploidy testing in IVF embryos (PGT-A) is a topic of continuing scientific and ethical debate, including questions about accuracy and mosaicism interpretation.

**Conclusion**

Nondisjunction is the failure of homologs or sister chromatids to separate, and it is the primary cause of aneuploidy. Errors in meiosis I yield four abnormal gametes, whereas errors in meiosis II yield two abnormal and two normal gametes, and mitotic errors produce mosaic individuals. Defects in crossover formation, cohesion maintenance, and spindle checkpoint control underlie these errors, with oocyte aging being the strongest known risk factor in humans. The consequences range from early embryonic lethality to viable syndromes such as trisomy 21, and detection relies on karyotyping, FISH, molecular markers, and prenatal or preimplantation screening.

**Related Topics**

- Aneuploidy and Polyploidy
- Karyotyping and Chromosome Analysis
- Cohesin and Shugoshin in Chromosome Segregation
- Spindle Assembly Checkpoint
- Crossing Over and Chiasmata
- Down Syndrome and Other Trisomies
- Sex Chromosome Aneuploidies
- Robertsonian Translocations
- Uniparental Disomy and Genomic Imprinting
- Chromosomal Instability in Cancer
- Prenatal Genetic Screening and Diagnosis
- Bridges' Nondisjunction Experiment and the Chromosome Theory of Inheritance