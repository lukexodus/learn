## Codominance

**Codominance** is a pattern of inheritance in which both alleles of a gene in a heterozygote are fully and simultaneously expressed, so the heterozygote shows the distinct phenotypic traits of both homozygotes at once. Neither allele masks, dilutes, or blends with the other. Each contributes its own detectable product or trait.

It is an extension of Mendel's rules. In classical **complete dominance**, the heterozygote is phenotypically indistinguishable from one of the homozygotes. Codominance does not violate the **law of segregation**, which states that the two alleles of a gene separate into different gametes during meiosis. Alleles still segregate and assort normally. What changes is the relationship between genotype and phenotype: each allele leaves its own visible or measurable signature in the heterozygote, so the genotypic and phenotypic ratios are identical.

### Definition and Core Concepts

- **Allele:** an alternative form of a gene at a given locus.
- **Genotype:** the allelic combination carried by an individual.
- **Phenotype:** the observable trait resulting from genotype and environment.
- **Complete dominance:** $AA$ and $Aa$ show the same phenotype.
- **Incomplete dominance:** $Aa$ shows a single intermediate phenotype between $AA$ and $aa$, for example pink from red and white flowers.
- **Codominance:** $Aa$ shows both the $AA$ phenotype and the $aa$ phenotype distinctly and simultaneously, with no blending.
- **Gene product:** the RNA or protein encoded by a gene. Codominance is most readily observed when the two alleles encode distinguishable products.

**Key Points**

- The heterozygote expresses both alleles fully, giving three distinguishable phenotypes from two alleles.
- Alleles remain discrete units that segregate normally in gametes.
- Whether an allele pair is classed as codominant depends on the level of phenotype examined (molecular, biochemical, cellular, or organismal).
- Codominance is common at the molecular level, where most alleles produce detectable, distinct products.

### Comparison of Dominance Relationships

| Feature | Complete dominance | Incomplete dominance | Codominance |
| --- | --- | --- | --- |
| Heterozygote phenotype | Same as one homozygote | Single intermediate phenotype | Both parental phenotypes expressed distinctly |
| Phenotypic classes from $Aa \times Aa$ | 2 | 3 | 3 |
| Phenotypic ratio from $Aa \times Aa$ | 3:1 | 1:2:1 | 1:2:1 |
| Genotype inferable from phenotype | Not for the dominant class | Yes | Yes |
| Classic example | Mendel's pea seed shape | Snapdragon flower color | Human MN blood group, ABO $I^A I^B$ |
| Typical explanation | One functional copy is sufficient | Dosage-sensitive product (haploinsufficiency) | Both alleles produce distinct, detectable products |
| Heterozygote appearance | Looks like dominant homozygote | Looks like a mixture or midpoint | Shows both traits side by side |

### Molecular Basis

Codominance arises when each allele in a heterozygote is transcribed and translated into a functional product, and the assay or phenotype can tell the two products apart.

#### Distinct Protein Products

If two alleles encode structurally different forms of a protein, the heterozygote makes both forms. They can be separated by gel electrophoresis, antibodies, or mass spectrometry. Examples include:

- **MN blood group:** the *GYPA* gene encodes glycophorin A, a red blood cell surface glycoprotein. The $L^M$ and $L^N$ alleles differ at two amino acid positions near the N-terminus, producing the M and N antigens. Heterozygotes carry both antigens on the same cells.
- **ABO blood group:** the *ABO* gene encodes a glycosyltransferase. The $I^A$ allele encodes an enzyme that adds N-acetylgalactosamine to the H antigen, and the $I^B$ allele encodes an enzyme that adds galactose. The $I^A I^B$ heterozygote makes both modifications on the same cell surface, giving type AB. The $i$ allele encodes a nonfunctional enzyme and is recessive to both.
- **Hemoglobin S:** the $\beta^A$ and $\beta^S$ alleles of the beta-globin gene (*HBB*) encode normal and sickle beta chains. Heterozygotes ($\beta^A \beta^S$, sickle cell trait) produce both chains in the same red cells. At the molecular level this is codominance, while at the organismal level the trait is mostly asymptomatic and at the cellular level it can be seen as incomplete dominance or recessive.
- **Serum proteins and isozymes:** alleles of enzymes such as alpha-1 antitrypsin (*SERPINA1*, with M, S, and Z variants) and many allozymes in population genetics studies produce bands that appear side by side in heterozygotes.
- **HLA genes:** each parent contributes a haplotype of the human leukocyte antigen loci, and both are expressed on the cell surface, so a person's cells display HLA proteins from both alleles. This is why HLA typing relies on codominant expression.

#### Allele-Specific Expression at the Cellular Level

In some cases, codominance appears as a patchwork of cells, with each cell expressing one allele. A well-known case is **X-chromosome inactivation** in female mammals. An X-linked heterozygote can show a mosaic in which different cells express different alleles, as in calico and tortoiseshell cats, where the orange (*O*) and non-orange (*o*) alleles of the X-linked *Orange* gene are expressed in different patches. Because each allele is active in a distinct cell lineage, this is sometimes described as codominant-like. It differs from true codominance in a single cell, where both alleles are active together. [Inference] Classification of mosaic expression as codominance varies among textbooks.

#### Codominance at the DNA Level

At the DNA level, almost all loci behave codominantly. A **codominant marker** is a molecular marker for which both alleles of a heterozygote can be detected simultaneously, so heterozygotes can be distinguished from both homozygotes. Examples include:

- **SSRs (microsatellites):** heterozygotes show two amplicon sizes on a gel.
- **SNPs:** genotyping calls detect both alleles.
- **RFLPs:** heterozygotes show the band patterns of both homozygotes combined.
- **Dominant markers** (such as RAPD and AFLP) detect presence versus absence of a band, and cannot reliably separate heterozygotes from dominant homozygotes.

```mermaid
flowchart LR
    A1["Allele IA"] --> E1["Enzyme A: adds N-acetylgalactosamine"]
    A2["Allele IB"] --> E2["Enzyme B: adds galactose"]
    E1 --> S1["IA IA: A antigen only (type A)"]
    E2 --> S2["IB IB: B antigen only (type B)"]
    E1 --> S3["IA IB: both enzymes active"]
    E2 --> S3
    S3 --> R["Both A and B antigens on the same cell (type AB)"]
```

### Classic Examples

| Organism | Trait | Genotype to phenotype |
| --- | --- | --- |
| Human | MN blood group | $L^M L^M$ type M; $L^M L^N$ type MN (both antigens); $L^N L^N$ type N |
| Human | ABO blood group | $I^A I^B$ type AB (both A and B antigens); $I^A I^A$ or $I^A i$ type A; $I^B I^B$ or $I^B i$ type B; $ii$ type O |
| Human | Hemoglobin variants | $\beta^A \beta^S$ produces both normal and sickle beta chains |
| Human | HLA genes | Both parental haplotypes are expressed on cell surfaces |
| Human | Alpha-1 antitrypsin | MZ heterozygotes produce both M and Z protein forms (Z is retained in liver cells, reducing serum levels) |
| Cattle | Roan coat color (Shorthorn) | $C^R C^R$ red; $C^R C^W$ roan (red and white hairs intermixed); $C^W C^W$ white |
| Chicken | Erminette (Fayoumi-type) plumage and other mixed-feather patterns | Black and white feathers intermixed in heterozygotes in some breeds |
| Horses | Roan coat | The roan allele (*Rn*) is dominant and homozygous lethal in some analyses, so classification varies |
| Camellia and other plants | Variegated flower patterns | Red and white patches in some cultivars. Mechanisms differ by cultivar. |
| Maize | Allozymes and protein markers | Heterozygotes display both isozyme bands |
| Rabbits and mice | Coat pigment and protein polymorphisms | Heterozygotes show both products on gels |

The roan coat in cattle is a standard textbook illustration of codominance, because red and white hairs are visibly present side by side, rather than blending into an intermediate color. The same pattern is sometimes described as incomplete dominance when the overall visual effect is considered. This shows how the label depends on the level of observation.

### Multiple Alleles and the ABO System

Codominance is often discussed together with **multiple alleles**, where a population has more than two alleles at a locus although any one diploid individual carries only two. The ABO blood group has three common alleles ($I^A$, $I^B$, $i$) and shows a mix of dominance relationships:

- $I^A$ and $I^B$ are **codominant** with each other.
- $I^A$ and $I^B$ are each **completely dominant** to $i$.

| Genotype | Phenotype (blood type) | Antigens on red cells | Antibodies in plasma |
| --- | --- | --- | --- |
| $I^A I^A$ or $I^A i$ | A | A | Anti-B |
| $I^B I^B$ or $I^B i$ | B | B | Anti-A |
| $I^A I^B$ | AB | A and B | None |
| $ii$ | O | None | Anti-A and anti-B |

The $I^A I^B$ genotype shows **codominance** because both antigens are present. Transfusion compatibility depends on matching antigens and antibodies, so AB individuals lack anti-A and anti-B antibodies and are universal plasma-compatible recipients for red cells in the ABO system, while O individuals have no A or B antigens and are universal red cell donors in the ABO system (other blood group systems such as Rh must also be matched).

### Inheritance Patterns and Crosses

#### Monohybrid Cross

Notation uses a base letter with superscripts rather than uppercase and lowercase letters, because neither allele is dominant. For the MN blood group, let $L^M$ and $L^N$ be the two alleles.

**Example:** $L^M L^M \times L^N L^N$.

- Parental gametes: all $L^M$ from one parent, all $L^N$ from the other.
- F1: 100% $L^M L^N$, all type MN.

**Example:** F1 intercross, MN × MN ($L^M L^N \times L^M L^N$).

|  | $L^M$ | $L^N$ |
| --- | --- | --- |
| $L^M$ | $L^M L^M$ (M) | $L^M L^N$ (MN) |
| $L^N$ | $L^M L^N$ (MN) | $L^N L^N$ (N) |

- Genotypic ratio: 1 $L^M L^M$ : 2 $L^M L^N$ : 1 $L^N L^N$
- Phenotypic ratio: 1 M : 2 MN : 1 N

Because the phenotypic ratio equals the genotypic ratio, each genotype can be read directly from the phenotype.

#### Other Crosses

| Cross | Offspring genotypes | Offspring phenotypes |
| --- | --- | --- |
| M × M | All $L^M L^M$ | All M (true-breeding) |
| N × N | All $L^N L^N$ | All N (true-breeding) |
| M × MN | 1 $L^M L^M$ : 1 $L^M L^N$ | 1 M : 1 MN |
| N × MN | 1 $L^N L^N$ : 1 $L^M L^N$ | 1 N : 1 MN |
| MN × MN | 1 : 2 : 1 | 1 M : 2 MN : 1 N |
| M × N | All $L^M L^N$ | All MN |

The heterozygote does not breed true. An MN × MN cross always yields M and N offspring in addition to MN.

#### ABO Crosses

**Example:** Type AB ($I^A I^B$) × type O ($ii$).

- Gametes: $I^A$ or $I^B$ from the AB parent, $i$ from the O parent.
- Offspring: 1/2 $I^A i$ (type A), 1/2 $I^B i$ (type B). No child is AB or O.

**Example:** Type A ($I^A i$) × type B ($I^B i$).

|  | $I^B$ | $i$ |
| --- | --- | --- |
| $I^A$ | $I^A I^B$ (AB) | $I^A i$ (A) |
| $i$ | $I^B i$ (B) | $ii$ (O) |

- Phenotypic ratio: 1 AB : 1 A : 1 B : 1 O. This is the only parental combination in which all four blood types can appear in the children.

#### Dihybrid Cross

When one gene is codominant and the other completely dominant, the F2 phenotypic ratio is the product of 1:2:1 and 3:1.

**Example:** MN blood group ($L^M L^N$, codominant) and Rh factor ($D$ dominant to $d$). A $L^M L^N Dd \times L^M L^N Dd$ cross gives:

$$(1:2:1) \times (3:1) = 3:6:3:1:2:1$$

| Phenotype | Expected fraction |
| --- | --- |
| M, Rh-positive | 3/16 |
| MN, Rh-positive | 6/16 |
| N, Rh-positive | 3/16 |
| M, Rh-negative | 1/16 |
| MN, Rh-negative | 2/16 |
| N, Rh-negative | 1/16 |

This assumes the two genes assort independently. In humans, *GYPA* (MN) is on chromosome 4 and *RHD* (Rh) is on chromosome 1, so they are unlinked. When both genes are codominant, the F2 has nine phenotypic classes in a 1:2:1:2:4:2:1:2:1 ratio.

```mermaid
flowchart TD
    P["P: M (LM LM) x N (LN LN)"] --> F1["F1: all MN (LM LN)"]
    F1 -->|"intercross"| F2["F2 offspring"]
    F2 --> M["1/4 M (LM LM)"]
    F2 --> MN["1/2 MN (LM LN)"]
    F2 --> N["1/4 N (LN LN)"]
```

### Detection Methods

Codominance is detected by assays that can distinguish the two gene products or alleles.

| Method | What it detects | Example use |
| --- | --- | --- |
| Hemagglutination with typing antisera | Surface antigens | ABO, MN, Rh typing |
| Gel electrophoresis of proteins (allozymes) | Charge or size differences between protein variants | Isozyme analysis in population genetics |
| Isoelectric focusing and HPLC | Variant hemoglobins | Newborn screening for $\beta^S$ and $\beta^C$ |
| PCR with sequence-specific primers | Known allele sequences | HLA and SNP genotyping |
| Microsatellite fragment analysis | Allele length differences | Paternity testing, mapping |
| Restriction digest (RFLP) | Presence or absence of cut sites | Diagnostic genotyping |
| DNA sequencing and SNP arrays | Direct allele identification | Genome-wide association studies |

### Quantitative Analysis

#### Chi-Square Test for a 1:2:1 Ratio

To test whether observed counts match the 1:2:1 expectation, use:

$$\chi^2 = \sum_{i=1}^{k}\frac{(O_i - E_i)^2}{E_i}$$

with $k-1$ degrees of freedom. For three phenotypic classes, df = 2, and the critical value at $\alpha = 0.05$ is 5.991.

**Worked example:** An F2 sample of 160 individuals from an MN × MN family study has 36 type M, 85 type MN, and 39 type N.

- Expected counts: M = 40, MN = 80, N = 40.
- $\chi^2 = \frac{(36-40)^2}{40} + \frac{(85-80)^2}{80} + \frac{(39-40)^2}{40} = 0.40 + 0.3125 + 0.025 = 0.7375$
- Since $0.7375 < 5.991$, the data are consistent with a 1:2:1 ratio ($p \approx 0.69$).

#### Allele Frequencies and Hardy–Weinberg Proportions

Because every genotype is identifiable by phenotype in a codominant system, allele frequencies can be counted directly. For two alleles, if the genotype counts are $n_{MM}$, $n_{MN}$, and $n_{NN}$ with $N$ total individuals:

$$p = f(L^M) = \frac{2n_{MM} + n_{MN}}{2N}, \qquad q = f(L^N) = \frac{2n_{NN} + n_{MN}}{2N}$$

with $p + q = 1$. Under **Hardy–Weinberg equilibrium** (random mating, no selection, no migration, no mutation, and a large population), the expected genotype frequencies are:

$$f(MM) = p^2, \qquad f(MN) = 2pq, \qquad f(NN) = q^2$$

**Worked example:** In a sample of 1,000 people, 290 are type M, 500 are type MN, and 210 are type N.

- $p = \frac{2(290) + 500}{2000} = \frac{1080}{2000} = 0.54$
- $q = 1 - 0.54 = 0.46$
- Expected counts: MM = $0.54^2 \times 1000 = 291.6$; MN = $2(0.54)(0.46) \times 1000 = 496.8$; NN = $0.46^2 \times 1000 = 211.6$.
- $\chi^2 = \frac{(290-291.6)^2}{291.6} + \frac{(500-496.8)^2}{496.8} + \frac{(210-211.6)^2}{211.6} \approx 0.009 + 0.021 + 0.012 = 0.042$
- With $1$ degree of freedom (3 classes, minus 1, minus 1 estimated parameter), this is far below the critical value of 3.841, so the sample is consistent with Hardy–Weinberg proportions.

Codominant loci are especially valuable for population genetics because, unlike with complete dominance, heterozygotes can be counted without inference from the recessive frequency.

For the three-allele ABO system, with allele frequencies $p$ ($I^A$), $q$ ($I^B$), and $r$ ($i$), where $p + q + r = 1$, the Hardy–Weinberg expectation is:

$$(p + q + r)^2 = p^2 + 2pr + q^2 + 2qr + 2pq + r^2$$

The terms are $I^A I^A$, $I^A i$, $I^B I^B$, $I^B i$, $I^A I^B$, and $ii$ respectively. Phenotype frequencies are the sums of the corresponding genotype classes: type A = $p^2 + 2pr$, type B = $q^2 + 2qr$, type AB = $2pq$, and type O = $r^2$.

### Code Examples

Library behavior and output formatting can vary slightly across versions.

**Example:** Enumerating crosses for the MN blood group.

```python
from collections import Counter
from itertools import product

PHENOTYPE = {"MM": "M", "MN": "MN", "NN": "N"}

def cross(parent1, parent2):
    """Each parent is a 2-character genotype, e.g. 'MN'. Returns genotype counts."""
    counts = Counter()
    for a, b in product(parent1, parent2):
        genotype = "".join(sorted((a, b)))   # 'M' sorts before 'N'
        counts[genotype] += 1
    return counts

for p1, p2 in [("MM", "NN"), ("MN", "MN"), ("MM", "MN")]:
    c = cross(p1, p2)
    total = sum(c.values())
    print(f"{p1} x {p2}")
    for g in ("MM", "MN", "NN"):
        if c[g]:
            print(f"  {g} (type {PHENOTYPE[g]}): {c[g]}/{total}")
```

**Output**



```
MM x NN
  MN (type MN): 4/4
MN x MN
  MM (type M): 1/4
  MN (type MN): 2/4
  NN (type N): 1/4
MM x MN
  MM (type M): 2/4
  MN (type MN): 2/4
```

**Example:** ABO offspring from two parents, with codominance and recessive-O handled together.

```python
from collections import Counter
from itertools import product

def phenotype(genotype):
    alleles = set(genotype)
    if alleles == {"A", "B"}:
        return "AB"
    if "A" in alleles:
        return "A"
    if "B" in alleles:
        return "B"
    return "O"

def abo_cross(parent1, parent2):
    counts = Counter()
    for a, b in product(parent1, parent2):
        counts[phenotype(a + b)] += 1
    return counts

for p1, p2 in [("AB", "ii".replace("i", "O")), ("AO", "BO"), ("AB", "AB")]:
    c = abo_cross(p1, p2)
    total = sum(c.values())
    print(f"{p1} x {p2}:", {k: f"{v}/{total}" for k, v in sorted(c.items())})
```

**Output**



```
AB x OO: {'A': '2/4', 'B': '2/4'}
AO x BO: {'A': '1/4', 'AB': '1/4', 'B': '1/4', 'O': '1/4'}
AB x AB: {'A': '1/4', 'AB': '2/4', 'B': '1/4'}
```

**Example:** Allele frequency estimation, Hardy–Weinberg expectations, and chi-square test.

```python
from scipy.stats import chi2

observed = {"MM": 290, "MN": 500, "NN": 210}
N = sum(observed.values())

p = (2 * observed["MM"] + observed["MN"]) / (2 * N)
q = 1 - p
expected = {"MM": p**2 * N, "MN": 2 * p * q * N, "NN": q**2 * N}

stat = sum((observed[g] - expected[g]) ** 2 / expected[g] for g in observed)
df = 1   # 3 classes - 1 - 1 estimated allele frequency
pval = chi2.sf(stat, df)

print(f"p(M) = {p:.3f}, q(N) = {q:.3f}")
for g in observed:
    print(f"{g}: observed {observed[g]}, expected {expected[g]:.1f}")
print(f"chi2 = {stat:.3f}, df = {df}, p = {pval:.3f}")
```

**Output**



```
p(M) = 0.540, q(N) = 0.460
MM: observed 290, expected 291.6
MN: observed 500, expected 496.8
NN: observed 210, expected 211.6
chi2 = 0.042, df = 1, p = 0.838
```

### Levels of Analysis: Why Dominance Is Context-Dependent

Whether an allele pair is called completely dominant, incompletely dominant, or codominant depends on which phenotype is measured.

| Level | Sickle cell example | Classification |
| --- | --- | --- |
| Organismal | Carriers ($\beta^A \beta^S$) are generally healthy | Recessive (the disease is recessive) |
| Cellular | Red cells of carriers can sickle under low oxygen but rarely do in normal conditions | Incomplete dominance or intermediate |
| Molecular | Both normal and sickle hemoglobin chains are produced | Codominant |

The same allele pair can therefore be classified differently depending on the scale of analysis. Dominance is a property of the **phenotype assayed**, not an intrinsic property of the allele itself.

### Related Phenomena and Common Misconceptions

- **Codominance versus incomplete dominance:** in codominance, both alleles are expressed distinctly and simultaneously (AB blood type has both A and B antigens). In incomplete dominance, one intermediate phenotype results from reduced or partial product.
- **Codominance versus blending:** blending would permanently mix the parental traits. In codominance, each parental trait or product remains detectable, and parental phenotypes reappear in the F2 as separate classes.
- **Codominance versus overdominance:** in overdominance (heterozygote advantage), the heterozygote has a higher fitness or phenotypic value than either homozygote. In codominance, the heterozygote simply shows both phenotypes and may or may not have a fitness advantage.
- **Codominance versus mosaicism:** a mosaic organism has genetically different cell populations, while in a codominant heterozygote every cell has the same genotype. X-inactivation mosaics show cell-by-cell allele-specific expression.
- **Codominance versus incomplete penetrance:** penetrance is the proportion of individuals with a genotype who show any phenotype. It is a separate concept from the simultaneous expression of two alleles.
- **Codominance versus multiple alleles:** multiple alleles describe the number of alleles in a population. Codominance describes the relationship between two alleles in a heterozygote. The ABO system has both features.
- **Misconception:** "AB blood type is a blend of A and B." AB cells carry both A and B antigens separately, with each type of enzyme modification present.
- **Misconception:** "Codominance means both alleles are expressed equally in every case." Allele-specific expression levels can differ, and the two products need not be present in equal amounts. What defines codominance is that both are detectably expressed.
- **Misconception:** "A single gene can only show one type of dominance." A single locus can show different dominance relationships at different phenotypic levels, and different allele pairs of the same multi-allelic gene can differ.

### Environmental and Genetic Background Effects

[Inference] Because codominance is observed through gene products, the relative amounts of the two products can be influenced by regulatory variation (such as cis-regulatory differences between alleles), developmental stage, and tissue. Modifier genes can change how strongly one allele is expressed. In practice, assays that detect both products often yield clear results, but quantitative differences in band intensity or antigen density between alleles are common and do not negate codominance.

### Practical Applications

- **Transfusion and transplantation medicine:** ABO and HLA typing depend on codominant expression of antigens, and matching reduces the risk of transfusion reactions and graft rejection.
- **Forensics and paternity testing:** codominant markers such as short tandem repeats (STRs) allow both alleles at a locus to be scored, so exclusion and likelihood calculations can use full genotypes. A child must carry one allele from each parent at every locus, which allows exclusion when this fails.
- **Genetic counseling and carrier screening:** hemoglobin variants and alpha-1 antitrypsin genotypes can be detected directly in heterozygotes, allowing carrier status to be identified from protein or DNA assays.
- **Plant and animal breeding:** codominant molecular markers let breeders distinguish heterozygotes from homozygotes in marker-assisted selection and linkage mapping, so a single generation of data is more informative than with dominant markers.
- **Population genetics:** allele frequencies are counted directly from genotype counts, supporting tests of Hardy–Weinberg equilibrium, estimates of heterozygosity, and measures of population differentiation.
- **Genetic mapping:** codominant markers give F2 genotype classes in a 1:2:1 ratio, which allows recombination frequency to be estimated from the full F2 population.

### Summary Table

| Property | Codominance |
| --- | --- |
| Heterozygote phenotype | Both parental phenotypes or products expressed distinctly |
| Number of phenotypic classes (monohybrid F2) | 3 |
| F2 phenotypic ratio | 1:2:1 |
| F2 genotypic ratio | 1:2:1 |
| Heterozygote breeds true | No |
| Underlying mechanism (commonly) | Each allele produces a distinct, detectable product |
| Segregation of alleles | Normal (Mendel's law of segregation holds) |
| Allele notation | Superscripts on a base letter (for example $L^M$, $L^N$, $I^A$, $I^B$) |
| Classic examples | MN blood group, ABO type AB, roan cattle, HLA expression |
| Useful for | Genotype scoring, paternity testing, population genetics, mapping |

**Conclusion**

Codominance shows that heterozygotes can display both allelic products at once, instead of one allele masking the other or the two blending into an intermediate. The F2 phenotypic ratio of 1:2:1 matches the genotypic ratio because every genotype yields a distinct phenotype. Alleles remain discrete and segregate according to Mendel's first law, so codominance is an extension of Mendelian genetics rather than an exception to it. Its molecular basis is the expression of two distinguishable gene products, and the term used for a given allele pair depends on the level of phenotype examined. Codominant loci and markers are particularly useful in medicine, forensics, breeding, and population genetics because heterozygotes can be identified directly.

**Related Topics**

- Incomplete dominance and the degree of dominance
- Multiple alleles and allelic series
- The ABO and Rh blood group systems
- Human leukocyte antigen (HLA) genetics and transplantation
- Hardy–Weinberg equilibrium and allele frequency estimation
- Codominant molecular markers (SSR, SNP, RFLP)
- X-chromosome inactivation and mosaic expression
- Overdominance and heterozygote advantage
- Gene interaction and epistasis
- Chi-square testing of genetic ratios