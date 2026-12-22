## Alleles, Genotype and Phenotype

### Prerequisites

Check that you can explain each term below before continuing. Each is used throughout this topic.

| Term | Working definition |
| --- | --- |
| **DNA** | The molecule that stores hereditary information as a sequence of nucleotides (A, T, G, C). |
| **Gene** | A DNA segment that encodes a functional product, usually a protein or a functional RNA. |
| **Chromosome** | One continuous DNA molecule packaged with proteins. |
| **Locus** (plural: loci) | The physical position of a gene on a chromosome. |
| **Homologous chromosomes** | The two chromosomes of a pair in a diploid cell, one maternal and one paternal, carrying the same genes at the same loci. |
| **Diploid ($2n$) / Haploid ($n$)** | Two sets of chromosomes per cell / one set of chromosomes per cell. |
| **Gamete** | A haploid reproductive cell (sperm, egg, pollen, ovule). |
| **Protein** | A polymer of amino acids whose shape determines its function (for example, an enzyme). |
| **Trait** | A characteristic of an organism (for example, flower color). |
| **Mutation** | A heritable change in DNA sequence. |

We need these first because "allele" is defined relative to a gene, "genotype" is defined by which alleles sit at which loci on homologous chromosomes, and "phenotype" is the product of gene function.

---

### Concrete Starting Point: A Recipe Book

Imagine two copies of the same cookbook, one inherited from each parent.

- Each **recipe** corresponds to a **gene** (for example, the "flower color" recipe).
- The recipe appears on the **same page** in both books. That page number corresponds to the **locus**.
- The two copies of the recipe may differ slightly: one says "use purple dye," the other says "use no dye." Each version is an **allele**.
- The pair of versions you hold for a given recipe is your **genotype** for that gene.
- The dish that actually comes out of the kitchen is the **phenotype**.

The analogy has a limit. Real phenotypes depend not only on the recipes but also on the kitchen conditions (the environment) and on other recipes that interact (other genes). These complications are covered later.

---

### Core Definitions

#### Allele

An **allele** is one of the alternative forms of a gene found at a given locus. Alleles of a gene differ in DNA sequence, and these differences may or may not change the gene product.

- A diploid individual carries **two alleles** per autosomal gene, one on each homologous chromosome.
- A gamete carries **one allele** per gene.
- A population may contain **more than two alleles** of a gene, although any one diploid individual carries at most two.

**Notation conventions** (these vary between textbooks and organisms):

| Convention | Example | Meaning |
| --- | --- | --- |
| Upper-case / lower-case letter | $A$, $a$ | Dominant allele / recessive allele |
| Letter based on the trait | $P$, $p$ | $P$ = purple (dominant), $p$ = white (recessive) |
| Superscript notation | $I^A$, $I^B$, $i$ | Used for multiple alleles (ABO blood group) |
| Wild-type symbol (+) | $w^+$, $w$ | Common in *Drosophila* genetics; $+$ marks the wild-type allele |

#### Genotype

The **genotype** is the specific combination of alleles an individual carries, either for one gene of interest or for the whole genome.

| Genotype | Term | Meaning |
| --- | --- | --- |
| $PP$ | **Homozygous dominant** | Two copies of the dominant allele |
| $Pp$ | **Heterozygous** | One copy of each of two different alleles |
| $pp$ | **Homozygous recessive** | Two copies of the recessive allele |

**Related terms.**

| Term | Meaning |
| --- | --- |
| **Homozygote** | An individual with two identical alleles at a locus |
| **Heterozygote** (hybrid) | An individual with two different alleles at a locus |
| **Hemizygous** | Having only one copy of a gene (for example, X-linked genes in XY males) |
| **True-breeding (pure-breeding) line** | A line that produces offspring identical in phenotype to the parents when self-crossed or crossed within the line, usually because the line is homozygous |

#### Phenotype

The **phenotype** is the observable characteristic of an organism. It may be:

- **Morphological:** seed shape, flower color, height.
- **Physiological or biochemical:** enzyme activity, blood type, lactose tolerance.
- **Behavioral:** nest-building or courtship patterns.
- **Molecular:** presence of a protein band on a gel.

Phenotype results from the interaction of **genotype** and **environment**, which can be summarized conceptually as:

$$P = G + E + (G \times E)$$

where $P$ is phenotype, $G$ is the genotypic contribution, $E$ is the environmental contribution, and $G \times E$ is the interaction between them. This is a conceptual model used in quantitative genetics. It is not a literal equation for every trait.

---

### Visual Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" role="img" aria-label="Alleles on homologous chromosomes producing a genotype and a phenotype">
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">From Alleles to Genotype to Phenotype (svg_diagram)</text>

<text x="150" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Alleles on homologs</text>

<text x="380" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Genotype</text>

<text x="610" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Phenotype</text>

<rect x="100" y="85" width="26" height="190" rx="13" fill="#e57373" stroke="#7f1d1d" stroke-width="1.5" />
<rect x="170" y="85" width="26" height="190" rx="13" fill="#64b5f6" stroke="#0d3c73" stroke-width="1.5" />
<rect x="96" y="172" width="34" height="14" rx="4" fill="#333333" />
<rect x="166" y="172" width="34" height="14" rx="4" fill="#333333" />
<rect x="100" y="120" width="26" height="8" fill="#fff59d" stroke="#555555" stroke-width="0.8" />
<rect x="170" y="120" width="26" height="8" fill="#fff59d" stroke="#555555" stroke-width="0.8" />
<text x="86" y="128" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#222222">P</text>
<text x="210" y="128" text-anchor="start" font-family="Arial, sans-serif" font-size="13" fill="#222222">p</text>
<text x="113" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Maternal</text>
<text x="183" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Paternal</text>
<text x="150" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Yellow band = same locus</text>
<line x1="235" y1="190" x2="305" y2="190" stroke="#555555" stroke-width="2" />
<polygon points="305,184 317,190 305,196" fill="#555555" />
<rect x="320" y="150" width="120" height="80" rx="10" fill="#f3f4f6" stroke="#555555" stroke-width="1.5" />
<text x="380" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="30" font-weight="bold" fill="#222222">Pp</text>
<text x="380" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">heterozygous</text>
<line x1="450" y1="190" x2="520" y2="190" stroke="#555555" stroke-width="2" />
<polygon points="520,184 532,190 520,196" fill="#555555" />
<text x="485" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">gene expression</text>
<text x="485" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">+ environment</text>
<circle cx="610" cy="185" r="42" fill="#b39ddb" stroke="#4a148c" stroke-width="1.5" />
<text x="610" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Purple</text>
<text x="610" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">flowers</text>

<text x="380" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Two different alleles (P, p) at one locus form the genotype Pp.</text>

<text x="380" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Because P is completely dominant, Pp and PP give the same phenotype.</text>

<text x="380" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Red = maternal chromosome, blue = paternal chromosome.</text>

</svg>

**Key Points**

- Alleles are versions of a gene; the genotype is the specific pair of alleles; the phenotype is the observable result.
- Two different genotypes ($PP$ and $Pp$) can produce the same phenotype, so phenotype does not reveal genotype uniquely.
- The genotype is inherited; the phenotype is produced by gene expression in an environmental context.

---

### How Alleles Arise and Differ

#### Origin of Alleles

New alleles arise by **mutation**. Common types of DNA sequence change:

| Mutation type | Description | Possible effect on the protein |
| --- | --- | --- |
| **Silent (synonymous) substitution** | A base change that does not change the amino acid | Usually none |
| **Missense substitution** | A base change that replaces one amino acid with another | Altered, reduced, or sometimes enhanced function |
| **Nonsense substitution** | A base change that creates a premature stop codon | Truncated protein, often nonfunctional |
| **Insertion or deletion (indel)** | Addition or loss of nucleotides | A shift in the reading frame (frameshift) if not a multiple of 3 |
| **Regulatory mutation** | Change in a promoter, enhancer, or other control region | Altered amount, timing, or location of expression |

#### Functional Classes of Alleles

Geneticists classify alleles by how their function compares with the common ("wild-type") allele. These categories are operational and depend on the assay used.

| Class | Meaning |
| --- | --- |
| **Wild-type allele** | The allele most common in natural populations (or the standard laboratory reference), usually encoding the normal functional product |
| **Loss-of-function (null) allele** | Little or no gene function |
| **Hypomorphic allele** | Reduced function |
| **Hypermorphic allele** | Increased function |
| **Gain-of-function (neomorphic) allele** | A new function not shown by the wild-type allele |
| **Dominant-negative allele** | A product that interferes with the product of the normal allele |

#### Worked Example: Why a Recessive Allele Is Often Recessive

Consider an enzyme gene with a functional allele $E$ and a null allele $e$.

- $EE$ makes 100% of the normal amount of enzyme.
- $Ee$ makes about 50% of the normal amount (one working copy).
- $ee$ makes none.

In many cases, 50% of the enzyme is enough to produce a normal phenotype, so $Ee$ looks like $EE$ and $e$ appears recessive. This property is called **haplosufficiency**: one functional copy suffices. Where 50% is not enough, the gene is **haploinsufficient**, and the heterozygote shows an altered phenotype. The explanation that recessiveness often reflects haplosufficiency is a standard interpretation but does not apply to every gene.

---

### Dominance Relationships

Dominance describes how the alleles in a heterozygote relate to the phenotype. It is a property of the **phenotype** produced by an allele pair, not of the allele sequence alone, and it can depend on which phenotype is measured.

| Relationship | Heterozygote phenotype | Example |
| --- | --- | --- |
| **Complete dominance** | Same as the homozygous dominant | Pea flower color: $PP$ and $Pp$ are both purple |
| **Incomplete dominance** | Intermediate between the two homozygotes | Snapdragon flower color: red ($C^RC^R$) × white ($C^WC^W$) gives pink ($C^RC^W$) |
| **Codominance** | Both alleles fully expressed at the same time | Human MN blood group: $L^ML^N$ individuals have both M and N antigens |
| **Overdominance (heterozygote advantage)** | Heterozygote has higher fitness than either homozygote | Sickle-cell allele and malaria resistance (heterozygotes have a survival advantage in malaria-endemic regions) |

**Worked Example: Incomplete Dominance**

Cross two pink snapdragons: $C^RC^W \times C^RC^W$.

|  | $C^R$ | $C^W$ |
| --- | --- | --- |
| **$C^R$** | $C^RC^R$ (red) | $C^RC^W$ (pink) |
| **$C^W$** | $C^RC^W$ (pink) | $C^WC^W$ (white) |

- Genotypic ratio: 1 $C^RC^R$ : 2 $C^RC^W$ : 1 $C^WC^W$.
- Phenotypic ratio: 1 red : 2 pink : 1 white.

Here the genotypic and phenotypic ratios are identical (1:2:1) because each genotype has its own phenotype. Under complete dominance the phenotypic ratio would instead be 3:1.

**Worked Example: Dominance Depends on the Level Examined**

For the sickle-cell allele ($Hb^S$) of the beta-globin gene:

| Level examined | $Hb^AHb^S$ heterozygote |
| --- | --- |
| Hemoglobin molecules (protein) | Both normal hemoglobin A and sickle hemoglobin S are present (codominance) |
| Anemia (clinical) | Usually absent under normal conditions (the normal allele appears dominant) |
| Sickling of red cells | Can occur in low-oxygen conditions (the sickle allele shows some effect) |

One allele pair can therefore be described as dominant, recessive, or codominant depending on the phenotype considered.

---

### Multiple Alleles

A population can have **more than two alleles** for a gene, but each diploid individual still carries only two.

#### Example: ABO Blood Group

The gene encodes a glycosyltransferase that modifies a sugar on the surface of red blood cells. Three common alleles exist:

| Allele | Product | Dominance |
| --- | --- | --- |
| $I^A$ | Enzyme adding N-acetylgalactosamine (antigen A) | Codominant with $I^B$; dominant over $i$ |
| $I^B$ | Enzyme adding galactose (antigen B) | Codominant with $I^A$; dominant over $i$ |
| $i$ | No functional enzyme | Recessive |

| Genotype | Phenotype (blood type) |
| --- | --- |
| $I^AI^A$ or $I^Ai$ | A |
| $I^BI^B$ or $I^Bi$ | B |
| $I^AI^B$ | AB |
| $ii$ | O |

**Number of possible genotypes for $m$ alleles** of one gene in a diploid:

$$\frac{m(m+1)}{2}$$

For $m = 3$ (ABO): $\frac{3 \times 4}{2} = 6$ genotypes, but only 4 phenotypes, because dominance collapses some genotypes into the same phenotype.

**Worked Example: ABO Cross**

A parent with genotype $I^Ai$ (type A) and a parent with genotype $I^Bi$ (type B) have children.

|  | $I^A$ | $i$ |
| --- | --- | --- |
| **$I^B$** | $I^AI^B$ (AB) | $I^Bi$ (B) |
| **$i$** | $I^Ai$ (A) | $ii$ (O) |

All four blood types are possible, each with probability $\frac{1}{4}$.

---

### Relating Genotype to Phenotype: Inference and Testing

#### Why Phenotype Does Not Reveal Genotype

Under complete dominance, a dominant phenotype may come from either a homozygous dominant or a heterozygous genotype. A recessive phenotype, in contrast, reveals the genotype (it must be homozygous recessive).

| Observed phenotype | Possible genotypes |
| --- | --- |
| Purple flowers | $PP$ or $Pp$ |
| White flowers | $pp$ only |

#### The Testcross

A **testcross** crosses an individual of dominant phenotype but unknown genotype with a homozygous recessive individual. The recessive parent contributes only recessive alleles, so the offspring phenotypes reveal the gametes of the unknown parent.

```mermaid
flowchart TD
    A["Purple-flowered plant<br/>genotype unknown: PP or Pp"] --> B["Cross with white-flowered plant (pp)"]
    B --> C{"Offspring phenotypes"}
    C -->|"All purple"| D["Unknown parent is PP<br/>(only P gametes)"]
    C -->|"About 1 purple : 1 white"| E["Unknown parent is Pp<br/>(P and p gametes)"]
```

| Unknown genotype | Gametes | Expected offspring from $\times\ pp$ |
| --- | --- | --- |
| $PP$ | all $P$ | 100% $Pp$ (purple) |
| $Pp$ | $\frac{1}{2}P$, $\frac{1}{2}p$ | 50% $Pp$ (purple), 50% $pp$ (white) |

A small number of offspring can mislead. If an unknown parent is $Pp$, the probability that $n$ offspring are all purple purely by chance is $\left(\frac{1}{2}\right)^n$. For $n = 5$ this is $\frac{1}{32} \approx 3.1\%$, so a larger sample gives more confidence.

#### Molecular Genotyping

Modern methods determine genotype directly from DNA, without relying on the phenotype:

| Method | Principle |
| --- | --- |
| **PCR followed by gel electrophoresis** | Amplifies the locus; alleles that differ in length give bands of different size |
| **Restriction fragment length polymorphism (RFLP)** | A sequence change creates or removes a restriction enzyme site, changing fragment sizes |
| **DNA sequencing (Sanger or next-generation)** | Reads the nucleotide sequence at the locus directly |
| **SNP arrays and allele-specific PCR** | Detect known single-nucleotide differences |

---

### Genotype and Phenotype Ratios

#### Monohybrid Cross

For $Pp \times Pp$ under complete dominance:

|  | $P$ | $p$ |
| --- | --- | --- |
| **$P$** | $PP$ | $Pp$ |
| **$p$** | $Pp$ | $pp$ |

| Ratio type | Result |
| --- | --- |
| Genotypic ratio | 1 $PP$ : 2 $Pp$ : 1 $pp$ |
| Phenotypic ratio | 3 purple : 1 white |

The **genotypic ratio** counts the genetic constitutions; the **phenotypic ratio** counts the observable classes. They are the same only when each genotype produces a distinct phenotype (as in incomplete dominance or codominance).

#### Common Single-Gene Crosses

| Cross | Offspring genotypes | Offspring phenotypes (complete dominance) |
| --- | --- | --- |
| $PP \times PP$ | all $PP$ | all dominant |
| $PP \times pp$ | all $Pp$ | all dominant |
| $PP \times Pp$ | $\frac{1}{2}PP$, $\frac{1}{2}Pp$ | all dominant |
| $Pp \times Pp$ | $\frac{1}{4}PP$, $\frac{1}{2}Pp$, $\frac{1}{4}pp$ | $\frac{3}{4}$ dominant, $\frac{1}{4}$ recessive |
| $Pp \times pp$ | $\frac{1}{2}Pp$, $\frac{1}{2}pp$ | $\frac{1}{2}$ dominant, $\frac{1}{2}$ recessive |
| $pp \times pp$ | all $pp$ | all recessive |

#### Probability Rules for Genotypes

| Rule | Statement | Example |
| --- | --- | --- |
| **Product rule** | The probability of independent events occurring together is the product of their probabilities | $P(\text{both parents pass } p) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$ |
| **Sum rule** | The probability of either of two mutually exclusive outcomes is the sum of their probabilities | $P(Pp) = P(P \text{ from mother},\ p \text{ from father}) + P(p \text{ from mother},\ P \text{ from father}) = \frac{1}{4} + \frac{1}{4} = \frac{1}{2}$ |

**Worked Example: Conditional Probability.** Two heterozygous parents have a child with the dominant phenotype. What is the probability that the child is heterozygous?

- Dominant phenotype probability: $\frac{3}{4}$ (that is, $PP$ at $\frac{1}{4}$ plus $Pp$ at $\frac{2}{4}$).
- $P(Pp \mid \text{dominant}) = \frac{2/4}{3/4} = \frac{2}{3}$.

The answer is $\frac{2}{3}$, not $\frac{1}{2}$, because the recessive class has been excluded.

---

### Beyond Simple Dominance: Why Phenotype Is Not a Direct Readout

#### Penetrance and Expressivity

| Term | Definition | Example |
| --- | --- | --- |
| **Penetrance** | The proportion of individuals with a given genotype who show the associated phenotype | If 80% of carriers of a dominant allele show the trait, penetrance is 80% (incomplete penetrance) |
| **Expressivity** | The degree to which a phenotype is expressed in individuals who carry the genotype | Polydactyly in some families ranges from a small extra digit to a full extra finger |

$$\text{Penetrance} = \frac{\text{number of individuals with genotype showing the phenotype}}{\text{total number of individuals with the genotype}} \times 100\%$$

#### Environmental Effects

The environment can change phenotype without changing genotype.

| Example | Genotype constant, phenotype varies with |
| --- | --- |
| Himalayan rabbit coat color | Temperature: fur grows dark at cooler body extremities (ears, paws, nose) and white elsewhere; the underlying enzyme is temperature-sensitive |
| Hydrangea flower color | Soil acidity and aluminum availability affect pigment color |
| Human height | Nutrition during growth |
| Phenylketonuria (PKU) | Genotype $pp$ for phenylalanine hydroxylase deficiency leads to disease only if dietary phenylalanine is not restricted |

The PKU case shows that a harmful genotype does not always produce the harmful phenotype if the environment is managed.

#### Pleiotropy

**Pleiotropy** occurs when one gene affects multiple, apparently unrelated phenotypic traits.

- *Example:* The sickle-cell allele affects red cell shape, oxygen delivery, spleen function, and malaria resistance, all from one amino acid change in beta-globin.

#### Polygenic Inheritance

**Polygenic traits** are controlled by many genes, each with a small effect, and often also by the environment. They typically show **continuous variation** (a bell-shaped distribution) rather than discrete classes.

- *Examples:* Human height and skin color.
- With many contributing genes, genotype-to-phenotype mapping cannot be done by simple Punnett squares.

#### Epistasis

**Epistasis** is an interaction in which the alleles of one gene mask or modify the phenotypic effect of alleles at a different gene. It is distinct from dominance, which concerns alleles of the *same* gene.

- *Example:* In Labrador retrievers, the $E/e$ gene controls whether pigment is deposited in fur. A dog with genotype $ee$ is yellow regardless of its $B/b$ (black or brown) genotype.

| Interaction | Allelic relationship |
| --- | --- |
| **Dominance** | Between alleles of the **same** gene |
| **Epistasis** | Between alleles of **different** genes |

#### Genetic Background and Modifier Genes

Other genes in the genome ("modifiers") can strengthen or weaken the effect of a given genotype, which is one reason the same mutation can produce different phenotypes in different individuals. The specific modifiers are usually unknown for any one trait.

---

### Comparison Table: Allele, Genotype, Phenotype

| Feature | Allele | Genotype | Phenotype |
| --- | --- | --- | --- |
| Level | A single version of one gene | Combination of alleles carried | Observable characteristic |
| Example | $P$ | $Pp$ | Purple flowers |
| Number per diploid individual (per autosomal gene) | 2 (may be identical or different) | 1 (the pair) | 1 (the resulting trait) |
| Passed to offspring? | Yes, one allele per gamete | No (it is re-formed at fertilization) | No (it is produced anew each generation) |
| Determined by | DNA sequence | Alleles inherited from both parents | Genotype, environment, and their interaction |
| Studied by | Sequencing, mutation analysis | Genotyping, testcrosses, pedigrees | Observation, measurement, biochemical assays |

---

### Special Case: Genotypes for Sex-Linked Genes

For genes on the X chromosome, the genotype notation includes the chromosome.

| Individual | Notation for an X-linked gene | Description |
| --- | --- | --- |
| Female | $X^AX^A$, $X^AX^a$, $X^aX^a$ | Two alleles; can be homozygous or heterozygous |
| Male (XY) | $X^AY$ or $X^aY$ | **Hemizygous**: only one allele; a single recessive allele is expressed |

**Worked Example: Red-Green Color Blindness (X-Linked Recessive)**

A carrier female ($X^CX^c$) and a normal male ($X^CY$) have children.

|  | $X^C$ | $Y$ |
| --- | --- | --- |
| **$X^C$** | $X^CX^C$ (normal female) | $X^CY$ (normal male) |
| **$X^c$** | $X^CX^c$ (carrier female) | $X^cY$ (color-blind male) |

- Daughters: all have normal vision; half are carriers.
- Sons: half are color-blind, half are normal.
- Hemizygosity explains why X-linked recessive traits are more frequent in males.

---

### Worked Practice Problems

**Problem 1: Identifying terms.** A pea plant has genotype $Yy$ and yellow seeds. Identify the alleles, the genotype, and the phenotype.

*Solution:*

- Alleles: $Y$ (yellow) and $y$ (green).
- Genotype: $Yy$ (heterozygous).
- Phenotype: yellow seeds.

**Problem 2: Number of genotypes.** A gene has 4 alleles in a population. How many different diploid genotypes are possible?

*Solution:*

$$\frac{m(m+1)}{2} = \frac{4 \times 5}{2} = 10$$

(4 homozygous genotypes and 6 heterozygous genotypes.)

**Problem 3: Phenotype from genotype.** In snapdragons, red ($C^RC^R$) × white ($C^WC^W$) yields pink offspring. What are the genotypic and phenotypic ratios for a pink × pink cross?

*Solution:* Genotypic ratio 1 $C^RC^R$ : 2 $C^RC^W$ : 1 $C^WC^W$. Phenotypic ratio 1 red : 2 pink : 1 white.

**Problem 4: Unknown genotype.** A tall pea plant ($T$ dominant) is testcrossed with a dwarf plant. Of 40 offspring, 21 are tall and 19 are dwarf. What is the genotype of the tall parent?

*Solution:* The approximately 1:1 ratio indicates that the tall parent produced two gamete types ($T$ and $t$), so its genotype is $Tt$.

**Problem 5: ABO inheritance.** A man with blood type O and a woman with blood type AB have a child. What blood types are possible, and with what probability?

*Solution:* The man is $ii$; the woman is $I^AI^B$.

|  | $I^A$ | $I^B$ |
| --- | --- | --- |
| **$i$** | $I^Ai$ (A) | $I^Bi$ (B) |
| **$i$** | $I^Ai$ (A) | $I^Bi$ (B) |

The child has type A with probability $\frac{1}{2}$ and type B with probability $\frac{1}{2}$. Type O and type AB are not possible.

**Problem 6: Penetrance.** In a family, 12 people carry a dominant disease allele, and 9 of them show the disease. What is the penetrance?

*Solution:*

$$\frac{9}{12} \times 100\% = 75\%$$

**Problem 7: Conditional probability.** Two carriers of a recessive disease allele ($Aa \times Aa$) have an unaffected child. What is the probability that the child is a carrier?

*Solution:* Unaffected children are $AA$ (probability $\frac{1}{4}$) or $Aa$ (probability $\frac{2}{4}$).

$$P(Aa \mid \text{unaffected}) = \frac{2/4}{3/4} = \frac{2}{3}$$



---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Allele and gene mean the same thing." | A gene is a locus that encodes a product; alleles are the alternative versions of that gene. |
| "Dominant alleles are more common or stronger." | Dominance describes the phenotype of a heterozygote. A dominant allele can be rare (for example, the allele for Huntington's disease), and a recessive allele can be common. |
| "Genotype determines phenotype completely." | Phenotype also depends on environment, other genes, and chance; penetrance and expressivity can vary. |
| "Two people with the same phenotype have the same genotype." | Under dominance, $AA$ and $Aa$ give the same phenotype. |
| "An individual can carry more than two alleles of a gene because the population has many." | A diploid individual carries at most two alleles per autosomal gene, even if the population has dozens. |
| "Recessive alleles are harmful or defective." | A recessive allele is simply one that is masked in the heterozygote; many are neutral or beneficial in some contexts. |
| "A heterozygous genotype always produces an intermediate phenotype." | Only under incomplete dominance; under complete dominance the heterozygote resembles the dominant homozygote. |
| "The phenotype is passed to the offspring." | Alleles are passed on; the offspring's phenotype is produced anew from the inherited genotype and the environment. |
| "Homozygous means dominant." | Homozygous means two identical alleles; these can be both dominant or both recessive. |

---

### Comprehension Checkpoints

Try each question before reading the answers.

1. What is the difference between a gene and an allele?
2. Why can two individuals with the same phenotype have different genotypes?
3. How many genotypes are possible for a gene with 5 alleles in a diploid species?
4. How does a testcross reveal the genotype of an individual with the dominant phenotype?
5. Give two reasons why the same genotype may produce different phenotypes in different individuals.

**Answers:**

1. A gene is a DNA segment (at a locus) that encodes a product; alleles are the alternative sequence versions of that gene.
2. Under complete dominance, homozygous dominant and heterozygous individuals show the same phenotype.
3. $\frac{5 \times 6}{2} = 15$ genotypes.
4. The homozygous recessive tester provides only recessive alleles, so the offspring phenotypes reflect the gametes of the unknown parent: all dominant offspring indicate a homozygous parent, and a roughly 1:1 ratio indicates a heterozygous parent.
5. Examples include environmental effects (temperature, nutrition), modifier genes or epistasis, incomplete penetrance, and variable expressivity.

---

### Conclusion

An allele is a specific version of a gene; the genotype is the particular combination of alleles an individual carries at one or more loci; and the phenotype is the observable result of gene expression in a given environment. The relationship between genotype and phenotype is shaped by dominance relationships (complete dominance, incomplete dominance, codominance), multiple alleles in populations, and complicating factors such as penetrance, expressivity, pleiotropy, polygenic inheritance, epistasis, and the environment. Testcrosses, pedigree analysis, and direct DNA genotyping are the standard ways to infer or determine genotype, and the product and sum rules of probability allow predictions of genotypic and phenotypic ratios.

---

**Next Steps**

- Law of Segregation and monohybrid crosses
- Law of Independent Assortment and dihybrid crosses
- Incomplete dominance, codominance, and multiple alleles in depth
- Epistasis and other gene interactions
- Pedigree analysis and probability in human genetics
- Sex-linked inheritance
- Penetrance, expressivity, and gene-environment interaction
- Quantitative traits and polygenic inheritance
- Molecular basis of dominance and mutation