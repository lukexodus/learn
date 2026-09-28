## Complementation Testing


### Overview

**Complementation testing** (the *cis-trans test*, or **complementation analysis**) is a classical genetic assay used to determine whether two independently isolated recessive mutations that produce the same or similar phenotype lie in the **same gene** or in **different genes**. The test is performed by combining the two mutant alleles in a single diploid (or heterokaryon) organism and scoring whether the resulting **trans-heterozygote** shows the wild-type phenotype.

- If the hybrid is **wild-type**, the mutations **complement** each other, meaning they are in **different genes**. Each mutant genome supplies a functional copy of the gene that is defective in the other.
- If the hybrid is **mutant**, the mutations **fail to complement**, meaning they are most likely in the **same gene** (they are alleles of one another).

Complementation testing is an extension of Mendelian inheritance because it uses the recessive/dominant relationship between mutant and wild-type alleles, together with the principle of independent gene function, to define the **gene** as a functional unit. It was formalized by **Seymour Benzer** in the 1950s using the *rII* locus of bacteriophage T4, where he coined the term **cistron** for the functional unit defined by the cis-trans test.

**Key Points**

- The unit defined by complementation is the **complementation group** (cistron), a functional definition of a gene.
- The test applies to **recessive** mutations that produce a similar phenotype.
- A single complementation group typically corresponds to a single gene, but there are important exceptions (see Limitations).
- The number of complementation groups among a collection of mutants estimates the **minimum number of genes** required for the process under study.

---

### Conceptual Foundations

#### Recessive Mutations and Loss of Function

Most recessive mutations are **loss-of-function** alleles. A diploid with one wild-type allele and one loss-of-function allele usually has enough functional gene product to produce the wild-type phenotype (haplosufficiency). Complementation testing exploits this property.

#### The Logic of the Test

Consider two recessive mutations, $m_1$ and $m_2$, each producing the same mutant phenotype when homozygous. Construct a diploid carrying one chromosome with $m_1$ and the homologous chromosome with $m_2$.

**Case 1: Different genes** ($m_1$ in gene $A$, $m_2$ in gene $B$)

$$\frac{a^{-}\;B^{+}}{A^{+}\;b^{-}}$$

Each homolog is mutant at one gene but wild-type at the other. The cell has at least one functional copy of both $A$ and $B$. The phenotype is **wild-type** (complementation).

**Case 2: Same gene** ($m_1$ and $m_2$ both in gene $A$)

$$\frac{a_1^{-}}{a_2^{-}}$$

Neither homolog carries a functional copy of gene $A$. The phenotype is **mutant** (no complementation).

```mermaid
flowchart TD
    S["Two independent recessive mutants<br/>with the same phenotype"] --> X["Combine genomes in a single cell<br/>(mating, heterokaryon, or transgene)"]
    X --> T{"Phenotype of the<br/>trans-heterozygote?"}
    T -->|"Wild-type"| C["Complementation<br/>Mutations are in DIFFERENT genes"]
    T -->|"Mutant"| N["No complementation<br/>Mutations are in the SAME gene"]
```

#### Cis versus Trans Configuration

The name **cis-trans test** refers to the arrangement of the two mutations in a double heterozygote.

| Configuration | Genotype | Meaning |
| --- | --- | --- |
| **Cis** | $\dfrac{m_1\;m_2}{+\;+}$ | Both mutations on the same chromosome; the homolog is fully wild-type. Phenotype is wild-type for both same-gene and different-gene mutations. Serves as a control. |
| **Trans** | $\dfrac{m_1\;+}{+\;m_2}$ | Mutations on opposite chromosomes. Phenotype is wild-type if the mutations are in different genes, mutant if in the same gene. This is the diagnostic configuration. |

The **cis control** confirms that the mutations are recessive and that the difference observed in the trans arrangement reflects gene identity rather than dominance or a technical artifact.

---

### Step-by-Step Experimental Design

#### 1. Assemble the Mutant Collection

Isolate independent mutants with the same phenotype (for example, from a mutagenesis screen). Confirm that:

1. Each mutation is **recessive** (the heterozygote with wild-type is wild-type).
2. Each mutation is monogenic, segregating as a single Mendelian locus (a 1:1 or 3:1 ratio in appropriate crosses).
3. The mutants were **independently derived** so that repeated isolation of the same mutation is minimized.

#### 2. Construct the Trans-Heterozygotes

The method depends on the organism.

| Organism | Method for combining mutant genomes |
| --- | --- |
| **Bacteriophage T4** | Mixed infection of *E. coli* by two mutant phages |
| **Bacteria** | Merodiploid strains (F′ plasmid carrying one allele) |
| **Saccharomyces cerevisiae** | Mating of *MAT***a** mutant with *MAT*α mutant to form a diploid |
| **Neurospora and other fungi** | **Heterokaryon** formation by hyphal fusion |
| **Drosophila** | Crossing two homozygous or balanced mutant stocks; scoring F₁ |
| **C. elegans** | Crossing hermaphrodite mutant with mutant males; scoring cross progeny |
| **Arabidopsis** | Crossing two homozygous mutant plants; scoring F₁ |
| **Mammalian cells** | Cell fusion (hybrid cells) or co-transfection with rescue constructs |
| **Human cell lines** | Somatic cell hybrids formed by fusion of patient-derived fibroblasts |

#### 3. Score the Phenotype

Compare the F₁ hybrid to wild-type and to each parent. Define the scored phenotype quantitatively where possible (growth on minimal medium, enzyme activity, eye color, survival, and so on).

#### 4. Perform Pairwise Tests

For $n$ mutants, all pairwise crosses are required, producing $\binom{n}{2}$ combinations, plus self-crosses (each mutant with itself) as negative controls.

$$\text{Number of pairwise tests} = \frac{n(n-1)}{2}$$

**Example:** For $n = 8$ mutants, $\dfrac{8 \times 7}{2} = 28$ pairwise crosses.

#### 5. Build the Complementation Matrix and Assign Groups

Record results in a matrix. Mutants that fail to complement each other belong to the same group; mutants that complement belong to different groups.

**Example (hypothetical data):** Eight recessive mutants unable to synthesize a nutrient are crossed in all pairwise combinations. A "+" indicates complementation (wild-type growth on minimal medium) and a "–" indicates no complementation (no growth).

|  | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **1** | – | + | – | + | + | – | + | + |
| **2** | + | – | + | + | – | + | + | – |
| **3** | – | + | – | + | + | – | + | + |
| **4** | + | + | + | – | + | + | – | + |
| **5** | + | – | + | + | – | + | + | – |
| **6** | – | + | – | + | + | – | + | + |
| **7** | + | + | + | – | + | + | – | + |
| **8** | + | – | + | + | – | + | + | – |

**Analysis:**

- Mutants **1, 3, 6** fail to complement one another: **Complementation group A**.
- Mutants **2, 5, 8** fail to complement one another: **Complementation group B**.
- Mutants **4, 7** fail to complement one another: **Complementation group C**.
- Mutants from different groups complement.

**Conclusion (for the hypothetical data):** At least three genes are involved in the pathway under study.

---

### Worked Examples

#### Example 1: Yeast Adenine Auxotrophs

Four haploid *S. cerevisiae* strains (*ade-a*, *ade-b*, *ade-c*, *ade-d*) each require adenine for growth. Pairs of strains of opposite mating types are mated, and the diploids are plated on medium lacking adenine.

| Cross | Growth without adenine? | Interpretation |
| --- | --- | --- |
| *ade-a* × *ade-b* | Yes | Complementation; different genes |
| *ade-a* × *ade-c* | No | No complementation; same gene |
| *ade-a* × *ade-d* | Yes | Different genes |
| *ade-b* × *ade-c* | Yes | Different genes |
| *ade-b* × *ade-d* | No | Same gene |
| *ade-c* × *ade-d* | Yes | Different genes |

**Grouping:** {*ade-a*, *ade-c*} form one group (gene 1), and {*ade-b*, *ade-d*} form another (gene 2). The strains define **two complementation groups**.

#### Example 2: Drosophila Eye Color

Two independently isolated white-eyed X-linked recessive mutants are crossed. In a cross between a homozygous mutant female of stock 1 and a hemizygous mutant male of stock 2:

- If daughters have **red eyes**, the mutations complement (two different genes).
- If daughters have **white eyes**, the mutations are alleles of the same gene (for example, *white*).

Because the mutants are X-linked and the X chromosome of the male is hemizygous, this design must ensure the female carries one mutant chromosome from each parent. Trans-heterozygous daughters are the diagnostic class.

#### Example 3: Benzer's *rII* Analysis of Bacteriophage T4

Benzer isolated numerous *rII* mutants of T4, which produce large plaques on *E. coli* B but cannot grow on *E. coli* K12(λ). In a mixed infection of K12(λ) by two *rII* mutants:

- If the phages **complement** (each supplies a functional product the other lacks), a productive infection occurs and plaques form.
- If they **fail to complement**, no productive growth occurs.

Benzer's cis-trans analysis divided the *rII* region into two complementation groups, **rIIA** and **rIIB**, which he named **cistrons**. Each cistron encodes a distinct polypeptide.

#### Example 4: Human Somatic Cell Hybrids (Fanconi Anemia)

Fibroblasts from different Fanconi anemia patients show hypersensitivity to DNA cross-linking agents (such as mitomycin C). When cells from two patients are fused:

- If the hybrid shows **normal resistance**, the patients carry mutations in different genes (complementation).
- If the hybrid remains sensitive, they carry mutations in the same gene.

This approach defined multiple **Fanconi anemia complementation groups** (FANCA, FANCC, FANCG, and others), which were later mapped to individual genes. Similar analyses classified **xeroderma pigmentosum** into complementation groups XP-A through XP-G, corresponding to distinct genes in nucleotide excision repair.

---

### Quantitative Considerations

#### Estimating the Number of Genes

The number of complementation groups is a lower bound for the number of genes involved in a phenotype. The **saturation** of a screen can be assessed by the frequency at which each group is hit:

- Genes hit multiple times (many alleles) indicate that the screen is approaching saturation for those genes.
- If many groups are represented by a single allele ("singletons"), the screen is probably far from saturation, and more genes remain undiscovered.

A Poisson model can estimate the expected number of genes missed. If the average number of alleles per gene is $\lambda$, the fraction of genes with zero alleles is:

$$P(0) = e^{-\lambda}$$

**Example:** If, on average, each gene has been hit 3 times ($\lambda = 3$), the expected fraction of genes not yet recovered is $e^{-3} \approx 0.05$ (about 5%). This assumes that all genes are equally mutable, which is rarely true [Inference: real genes differ in target size and mutability, so this estimate is idealized].

#### Complementation Groups versus Genes

Under ideal conditions:

$$\text{number of complementation groups} \leq \text{number of genes involved}$$

because genes with no recovered mutations, or with only nonrecessive mutations, are missed.

---

### Deviations and Limitations

Complementation testing has well-known caveats. Interpretation should always consider the following.

#### 1. Intragenic (Interallelic) Complementation

Two mutations in the **same gene** may sometimes complement each other, giving partial or full function. This is common when the gene product is a **multimeric protein** (homodimer or homo-oligomer) in which the two defective subunits can compensate for each other structurally, forming a mixed oligomer with residual activity. It is also seen when mutations affect different **domains** of a multidomain protein.

- Such complementation is typically **partial** and shows a non-uniform pattern in the matrix (for example, mutations in domain 1 complement mutations in domain 2 but not other domain 1 mutations).
- Intragenic complementation is best resolved by fine-structure mapping (recombination between mutations) or by DNA sequencing.

#### 2. Failure to Complement Between Different Genes (Non-Allelic Non-Complementation)

Mutations in **different genes** may fail to complement in the following situations:

- **Polar mutations** in an operon (a nonsense or insertion mutation in an upstream gene reduces expression of downstream genes in the same transcription unit). A single polar mutation can then appear to affect two genes.
- **Dominant negative or dominant mutations**, where the mutant product interferes with the wild-type product. Complementation testing assumes recessivity, so it is not valid for dominant alleles.
- **Synthetic (dosage-sensitive) interactions**, also called **second-site non-complementation**, where two heterozygous mutations in functionally related genes together produce a mutant phenotype because the combined reduction of both gene products falls below a threshold [Inference: this is common for genes encoding subunits of a complex or components of a rate-limiting pathway].
- **Regulatory mutations in cis** (such as promoter or enhancer mutations) that affect only the allele on the same chromosome cannot be complemented by the other allele in trans if the gene is **cis-acting**. This is the basis for the cis-trans distinction between a *cis-acting site* and a *trans-acting factor*.

#### 3. Complementation in a Different Cell Type or Tissue

If the gene function is cell-autonomous, complementation works within a single cell. If the phenotype is determined by non-autonomous effects (for example, a secreted factor), complementation may occur between different cells, and mosaic or heterokaryon experiments must be interpreted with care.

#### 4. Epigenetic and Transvection Effects

In *Drosophila*, **transvection** (pairing-dependent interactions between homologous chromosomes) can produce complementation or non-complementation that depends on chromosome pairing rather than gene identity alone. Rearrangements that disrupt somatic pairing can change complementation behavior.

#### 5. Large Deletions and Multigene Lesions

A deletion that removes more than one gene will fail to complement mutations in each of the affected genes. Such lesions appear to belong to multiple groups. This is a useful property for deficiency mapping (see below).

#### 6. Maternal Effect and Zygotic Complementation

For genes with **maternal effects**, the phenotype of the trans-heterozygote depends on the **maternal genotype**, not the zygote's. Complementation tests must be designed to distinguish maternal from zygotic contributions.

**Key Points**

- Complementation assumes **recessive**, **loss-of-function** alleles with **haplosufficiency**.
- Negative results (no complementation) strongly suggest the same gene, but positive results (complementation) in a multimeric or multidomain protein can be intragenic.
- Always validate group assignments with independent evidence such as mapping or sequencing.

---

### Relationship to Other Genetic Analyses

#### Complementation versus Recombination (Allelism Test)

- **Complementation test** asks whether two mutations affect the same **function**.
- **Recombination mapping** asks whether two mutations are at the same **physical locus** by measuring the frequency of wild-type recombinants.

For most genes, both approaches agree. In Benzer's work, recombination between two alleles of the same cistron produced wild-type recombinants at very low frequency, demonstrating that the gene has internal structure.

#### Deficiency (Deletion) Mapping

A **deficiency** (a chromosomal deletion) that uncovers a recessive mutation fails to complement it. A set of overlapping deficiencies can localize a mutation to a chromosomal interval, which is a standard approach in *Drosophila* and in other organisms with deletion collections.

#### Genetic Rescue by Transformation

In modern practice, a transgene or a cloned wild-type gene is introduced into a mutant strain. If the wild-type transgene restores the phenotype, the mutation lies in that gene. This "**rescue**" experiment is functionally analogous to complementation with a defined DNA fragment, and it is used to identify the gene responsible for a mutant phenotype.

#### Epistasis Analysis

Complementation testing identifies **which genes** are involved; epistasis analysis of double mutants identifies **how** they are ordered in a pathway. The two are used together in dissecting biological pathways.

```mermaid
flowchart LR
    M["Mutant screen<br/>same phenotype"] --> C["Complementation testing<br/>defines groups (genes)"]
    C --> E["Epistasis analysis<br/>orders genes in pathway"]
    C --> R["Recombination / mapping<br/>locates loci"]
    R --> G["Gene identification<br/>(sequencing, rescue)"]
    E --> G
```

---

### Interpreting the Complementation Matrix: Practical Guidelines

1. **Define the phenotype quantitatively**, with clear thresholds for "wild-type" versus "mutant."
2. **Include controls:** wild-type × mutant (should be wild-type if the mutation is recessive), mutant × itself (should be mutant), and, where possible, a reciprocal cross to detect parent-of-origin or maternal effects.
3. **Check for partial complementation.** Intermediate phenotypes may indicate intragenic complementation or hypomorphic alleles.
4. **Use reciprocal crosses** to rule out sex-linked or cytoplasmic effects.
5. **Test in the appropriate genetic background.** Modifier loci can alter apparent complementation.
6. **Confirm groups by mapping or sequencing** once complementation groups are defined.

**Output (illustrative summary of a completed analysis):**

| Complementation group | Mutants | Corresponding gene (after mapping) |
| --- | --- | --- |
| A | 1, 3, 6 | Gene *A* |
| B | 2, 5, 8 | Gene *B* |
| C | 4, 7 | Gene *C* |

---

### Complementation in Modern Genetics

#### Genome-Scale Applications

- **Yeast deletion collections** allow complementation by mating a query mutant to a systematic set of gene deletion strains. Failure to complement identifies the affected gene directly.
- **Pooled screens and CRISPR-based tests** can assess whether a candidate gene disruption fails to complement a known allele (allelism testing with engineered alleles).
- **Human genetics:** Complementation of patient cell lines with a wild-type cDNA is a standard functional validation step in identifying disease genes, including in DNA-repair disorders.

#### Cis-Acting versus Trans-Acting Elements

Complementation tests distinguish whether a regulatory mutation acts **in cis** (affecting only the linked gene copy) or **in trans** (diffusible product affecting both copies). For example, in the *lac* operon:

- Mutations in the repressor gene *lacI* (trans-acting) can be complemented by a wild-type *lacI* on an F′ plasmid.
- Mutations in the operator *lacO^c* (cis-acting) affect only the operon on the same DNA molecule and cannot be complemented in trans.

This distinction was central to Jacob and Monod's model of gene regulation.

---

### Common Pitfalls

- **Assuming complementation implies different genes without considering intragenic complementation** in multimeric proteins.
- **Applying the test to dominant or gain-of-function alleles**, for which the logic does not hold.
- **Ignoring polarity** in operons, which can generate apparent non-complementation between neighboring genes.
- **Insufficient controls**, leading to misclassification caused by leaky phenotypes, background mutations, or incomplete penetrance.
- **Failure to confirm that mutants are independently derived**, which may produce spurious groups of clonal duplicates.
- **Over-interpreting a single "–" result**, when experimental noise, aneuploidy, or heterokaryon incompatibility could account for the failure.

---

### Conclusion

Complementation testing is a foundational method for defining genes functionally. By combining two recessive mutations in a trans-heterozygote and scoring the phenotype, geneticists sort mutants into **complementation groups** that approximate individual genes, estimate the number of genes underlying a biological process, and lay the groundwork for mapping, epistasis analysis, and molecular cloning. Although intragenic complementation, polarity, dominant alleles, and dosage-sensitive interactions can complicate interpretation, careful controls and complementary approaches make the test one of the most robust tools in classical and modern genetics.

---

### Related Topics

- Benzer's fine-structure analysis and the cistron concept
- Intragenic (interallelic) complementation and protein oligomerization
- Epistasis and gene interaction analysis
- Synthetic lethality and second-site non-complementation
- Deficiency mapping and chromosomal rearrangements
- Cis-acting versus trans-acting regulatory elements (the *lac* operon)
- Transvection and pairing-dependent gene regulation
- Genetic rescue with transgenes and cDNA
- Saturation mutagenesis and forward genetic screens
- Complementation groups in human DNA-repair disorders (Fanconi anemia, xeroderma pigmentosum)