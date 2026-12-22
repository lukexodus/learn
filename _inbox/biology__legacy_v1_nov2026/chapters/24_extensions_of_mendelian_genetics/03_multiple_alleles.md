## Multiple Alleles

**Multiple alleles** (also called an **allelic series**) describes a situation in which a population carries more than two different alleles of the same gene. Any one diploid individual still carries at most two alleles at the locus, one on each homologous chromosome, so the extra alleles exist only at the level of the population.

Multiple alleles extend Mendel's rules. Mendel's experiments used two alleles per gene, but a gene can mutate in many different ways, and each distinct, heritable variant can persist in a population as its own allele. Multiple alleles do not violate the **law of segregation**, which states that the two alleles of a gene separate into different gametes during meiosis. Each gamete still receives exactly one allele. What changes is the number of possible genotypes and phenotypes, as well as the variety of dominance relationships among the alleles.

### Definition and Core Concepts

- **Locus:** the fixed position of a gene on a chromosome.
- **Allele:** an alternative form of a gene at a locus.
- **Wild-type allele:** the allele most common in natural populations, often designated with a $+$ superscript.
- **Allelic series:** the full set of alleles known for a locus, typically ordered by dominance relationships or by phenotypic severity.
- **Genotype:** the pair of alleles carried by an individual.
- **Polymorphism:** the occurrence of two or more variants in a population, conventionally with the rarer allele above about 1% frequency.
- **Compound heterozygote (genetic compound):** an individual who carries two different mutant alleles at the same locus, rather than two copies of the same mutant allele.
- **Hemizygous:** having a single copy of a locus, as with X-linked genes in XY males.

**Key Points**

- A population can have many alleles at a locus, but a diploid individual carries only two.
- Alleles arise by mutation, and distinct mutations at the same gene produce distinct alleles.
- Different allele pairs within one series can show different dominance relationships (complete dominance, incomplete dominance, codominance, recessiveness).
- The number of genotypes grows rapidly with the number of alleles.
- Segregation remains normal, and each gamete carries one allele.

### Origin of Multiple Alleles

Alleles arise through changes in the DNA sequence of a gene:

- **Point mutations:** substitutions of a single base (missense, nonsense, or silent changes).
- **Insertions and deletions (indels):** may shift the reading frame or remove segments.
- **Regulatory mutations:** changes in promoters or enhancers that alter expression level or pattern, without changing the protein sequence.
- **Splice-site mutations:** alter the processing of the transcript.
- **Repeat expansions and contractions:** changes in the number of repeated sequence units (for example microsatellites).
- **Transposable element insertions:** a mobile element inserts into or near the gene.
- **Recombination and gene conversion:** can generate new combinations of variants within a gene.

Each mutation creates a new allele, which may be lost, remain rare, or rise in frequency by selection or genetic drift. Alleles of a gene may differ in function:

| Allele class | Functional effect | Typical dominance behavior |
| --- | --- | --- |
| Wild type | Normal function | Often dominant to loss-of-function alleles |
| Null (amorph) | No functional product | Usually recessive |
| Hypomorph | Reduced function | Often recessive; may be incompletely dominant |
| Hypermorph | Increased activity | Often dominant or semidominant |
| Neomorph | New function | Often dominant |
| Antimorph (dominant negative) | Interferes with the wild-type product | Dominant |

These categories come from Muller's classification of mutant alleles. Many dominance relationships in an allelic series follow from such functional differences.

### Number of Genotypes

For a locus with $n$ alleles, the number of possible genotypes in a diploid population is the number of homozygotes plus the number of heterozygotes:

$$\text{homozygotes} = n, \qquad \text{heterozygotes} = \binom{n}{2} = \frac{n(n-1)}{2}$$



$$\text{total genotypes} = n + \frac{n(n-1)}{2} = \frac{n(n+1)}{2}$$

| Number of alleles ($n$) | Homozygous genotypes | Heterozygous genotypes | Total genotypes |
| --- | --- | --- | --- |
| 2 | 2 | 1 | 3 |
| 3 | 3 | 3 | 6 |
| 4 | 4 | 6 | 10 |
| 5 | 5 | 10 | 15 |
| 10 | 10 | 45 | 55 |
| 20 | 20 | 190 | 210 |

For X-linked loci, the formula differs by sex. Females (XX) have $\frac{n(n+1)}{2}$ genotypes and males (XY) are hemizygous, with $n$ genotypes, so the combined total is $\frac{n(n+1)}{2} + n$.

### Dominance Relationships Within an Allelic Series

In a series with more than two alleles, each pair of alleles can show its own dominance relationship. A **dominance hierarchy** can be written as an ordered list, in which each allele is dominant to those to its right:

$$A^1 > A^2 > A^3 > \dots > A^n$$

Not all series are strictly linear, since some pairs may show codominance or incomplete dominance rather than complete dominance.

**Example:** ABO blood group alleles, where $I^A = I^B > i$ (with $I^A$ and $I^B$ codominant to each other).

```mermaid
flowchart LR
    subgraph Alleles["ABO allelic series"]
        IA["IA: adds N-acetylgalactosamine"]
        IB["IB: adds galactose"]
        i["i: nonfunctional enzyme"]
    end
    IA -->|"codominant with"| IB
    IA -->|"dominant to"| i
    IB -->|"dominant to"| i
```

### Classic Examples

#### ABO Blood Group (Human)

The *ABO* gene on chromosome 9 encodes a glycosyltransferase that modifies the H antigen on red blood cell surfaces. Three common alleles exist:

- $I^A$ encodes an enzyme that adds N-acetylgalactosamine, producing the A antigen.
- $I^B$ encodes an enzyme that adds galactose, producing the B antigen.
- $i$ encodes a nonfunctional enzyme and produces neither modification (an amorph).

| Genotype | Phenotype (blood type) | Antigens on red cells | Plasma antibodies |
| --- | --- | --- | --- |
| $I^A I^A$, $I^A i$ | A | A | Anti-B |
| $I^B I^B$, $I^B i$ | B | B | Anti-A |
| $I^A I^B$ | AB | A and B | None |
| $ii$ | O | None | Anti-A and anti-B |

With three alleles there are six genotypes but four phenotypes, because $I^A I^A$ and $I^A i$ share a phenotype, as do $I^B I^B$ and $I^B i$. Additional rare alleles exist, including weak-A subgroups ($A_2$) and the rare Bombay phenotype, which results from a different gene (*FUT1*) and is therefore an epistatic effect, not an additional *ABO* allele.

#### Coat Color in Rabbits (the *C* Series)

The *C* (albino) locus in rabbits has four classical alleles with a linear dominance hierarchy:

$$C > c^{ch} > c^{h} > c$$

| Allele | Name | Phenotype when homozygous |
| --- | --- | --- |
| $C$ | Full color (agouti) | Full, wild-type coat color |
| $c^{ch}$ | Chinchilla | Silvery gray; pigment reduced in the yellow band |
| $c^{h}$ | Himalayan | Pigment only on cooler extremities (nose, ears, feet, tail) |
| $c$ | Albino | No pigment |

The *C* locus encodes tyrosinase, the enzyme that catalyzes the first steps of melanin synthesis. The Himalayan allele is a temperature-sensitive variant of the enzyme, active only at the lower temperatures found at the body extremities. The phenotype therefore depends on the environment as well as the genotype. A similar series is known in other mammals (for example the *C* locus in mice and the Siamese pattern in cats), though the exact alleles differ by species.

#### Coat Color in Mice

The mouse *Agouti* locus has many alleles, including $A^y$ (lethal yellow), $A^w$ (white-bellied agouti), $A$ (agouti), $a^t$ (black and tan), and $a$ (non-agouti, black). The $A^y$ allele is dominant for yellow coat color but homozygous lethal in early embryos, so crosses between $A^y/a$ parents give a 2 yellow : 1 non-agouti ratio instead of 3:1. This shows that multiple alleles can combine with lethality to modify Mendelian ratios.

#### Eye Color in *Drosophila*

The X-linked *white* locus in *Drosophila melanogaster* has numerous alleles that affect eye pigment, including the wild-type $w^+$ (red), $w^{a}$ (apricot), $w^{e}$ (eosin), and the null $w$ (white). They differ in the amount of pigment deposited in the eye. Because *white* is X-linked, males are hemizygous and express a single allele directly, while females can be compound heterozygotes. The *white* alleles are often used to illustrate an **allelic series** in which pigment level is graded across alleles.

#### Self-Incompatibility in Plants

Many flowering plants have a **self-incompatibility** locus (the *S* locus) with a very large number of alleles. Pollen is rejected by a pistil that carries the same *S* allele, which prevents self-fertilization and favors outcrossing. In **gametophytic self-incompatibility**, the pollen haploid genotype determines recognition, whereas in **sporophytic self-incompatibility** the pollen parent's diploid genotype does. Natural populations may hold dozens of *S* alleles. This is a case of **negative frequency-dependent selection**, because rare alleles have a mating advantage, which maintains high allelic diversity.

#### Human Leukocyte Antigen (HLA) Genes

The *HLA* loci of the major histocompatibility complex are among the most polymorphic in the human genome, with thousands of known alleles at genes such as *HLA-B* and *HLA-DRB1*. They encode antigen-presenting proteins, and their diversity is thought to be maintained by balancing selection related to pathogen resistance. Alleles are expressed codominantly, so a person's cells display proteins from both alleles. Because of the extreme number of alleles, unrelated individuals rarely match at all loci, which complicates transplantation matching.

#### Other Examples

| System | Locus | Notes |
| --- | --- | --- |
| Human Rh blood group | *RHD*, *RHCE* | Complex locus with many alleles and structural variants; "Rh-positive/negative" is a simplified classification |
| Human beta-globin | *HBB* | Alleles include $\beta^A$ (normal), $\beta^S$ (sickle), $\beta^C$, and many thalassemia alleles |
| Cystic fibrosis | *CFTR* | More than 2,000 reported variants, with differing clinical severity; $\Delta$F508 is the most common |
| Alpha-1 antitrypsin | *SERPINA1* | M (normal), S, and Z alleles, among others |
| Human eye color | *OCA2*/*HERC2* | Variation arises from regulatory alleles; eye color is polygenic, not a simple multiple-allele trait |
| Snail shell color and banding | Several loci | Supergenes with linked alleles |
| Maize *R* locus | *R* | Multiple alleles with different pigment expression patterns |
| Mouse coat *C*, *D*, *B* series | Several | Multiple alleles at each locus |

### Genotype and Phenotype Combinations

Because many alleles are possible, crosses can produce a wide variety of phenotypic outcomes. The following table shows all rabbit *C*-series genotypes for four alleles and their phenotypes:

| Genotype | Phenotype |
| --- | --- |
| $CC$, $Cc^{ch}$, $Cc^{h}$, $Cc$ | Full color |
| $c^{ch}c^{ch}$, $c^{ch}c^{h}$, $c^{ch}c$ | Chinchilla |
| $c^{h}c^{h}$, $c^{h}c$ | Himalayan |
| $cc$ | Albino |

Ten genotypes produce four phenotypes, because each allele is dominant to every allele below it in the hierarchy.

### Inheritance Patterns and Crosses

#### Monohybrid Cross With Three Alleles

**Example:** ABO cross, type A heterozygote × type B heterozygote ($I^A i \times I^B i$).

|  | $I^B$ | $i$ |
| --- | --- | --- |
| $I^A$ | $I^A I^B$ (AB) | $I^A i$ (A) |
| $i$ | $I^B i$ (B) | $ii$ (O) |

- Genotypic ratio: 1 $I^A I^B$ : 1 $I^A i$ : 1 $I^B i$ : 1 $ii$.
- Phenotypic ratio: 1 AB : 1 A : 1 B : 1 O.

This is the only parental combination in the ABO system in which all four blood types can appear among the children.

**Example:** AB × O ($I^A I^B \times ii$) gives 1/2 $I^A i$ (type A) and 1/2 $I^B i$ (type B). No child can be AB or O.

**Example:** Rabbit cross, chinchilla heterozygous for Himalayan ($c^{ch} c^{h}$) × Himalayan heterozygous for albino ($c^{h} c$).

|  | $c^{h}$ | $c$ |
| --- | --- | --- |
| $c^{ch}$ | $c^{ch} c^{h}$ (chinchilla) | $c^{ch} c$ (chinchilla) |
| $c^{h}$ | $c^{h} c^{h}$ (Himalayan) | $c^{h} c$ (Himalayan) |

- Phenotypic ratio: 1 chinchilla : 1 Himalayan, in this cross, since each chinchilla-bearing genotype shares the chinchilla phenotype.

#### Compound Heterozygotes

A compound heterozygote carries two different mutant alleles. If the alleles are both loss-of-function, the phenotype may resemble that of a homozygote for either allele. If one allele retains partial function (a hypomorph), the compound heterozygote can show an intermediate or milder phenotype. In recessive human disease, many affected individuals are compound heterozygotes, not true homozygotes. In cystic fibrosis, for example, many patients carry two different *CFTR* variants.

#### Complementation Test

A **complementation test** determines whether two recessive mutations affect the same gene. Two homozygous recessive mutant parents are crossed, and the F1 phenotype is scored.

- If the F1 shows the **mutant phenotype**, the mutations **fail to complement** and are alleles of the same gene.
- If the F1 shows the **wild-type phenotype**, the mutations **complement** and affect different genes.

| Cross | F1 phenotype | Interpretation |
| --- | --- | --- |
| $a^1/a^1 \times a^2/a^2$ | Mutant | $a^1$ and $a^2$ are alleles of the same gene |
| $a^1/a^1 \times b/b$ | Wild type | Mutations are in different genes |

Complementation testing is the standard definition of an allele in genetic analysis, since it allows mutants identified in a screen to be grouped into genes (complementation groups).

#### Dihybrid Cross With a Multiallelic Locus

When a multiallelic locus and an unlinked second gene segregate together, phenotypic ratios multiply.

**Example:** ABO ($I^A i \times I^B i$, giving 1 AB : 1 A : 1 B : 1 O) combined with Rh ($Dd \times Dd$, giving 3 positive : 1 negative):

$$(1:1:1:1) \times (3:1)$$

| Phenotype | Expected fraction |
| --- | --- |
| AB, Rh-positive | 3/16 |
| A, Rh-positive | 3/16 |
| B, Rh-positive | 3/16 |
| O, Rh-positive | 3/16 |
| AB, Rh-negative | 1/16 |
| A, Rh-negative | 1/16 |
| B, Rh-negative | 1/16 |
| O, Rh-negative | 1/16 |

This uses a simplified single-gene model of Rh, in which *RHD* is treated as a dominant/recessive pair, and assumes independent assortment. *ABO* is on chromosome 9 and *RHD* is on chromosome 1, so they are unlinked.

```mermaid
flowchart TD
    P1["Parent 1: type A (IA i)"] --> G1["Gametes: IA or i"]
    P2["Parent 2: type B (IB i)"] --> G2["Gametes: IB or i"]
    G1 --> K["Random union of gametes"]
    G2 --> K
    K --> O1["1/4 IA IB: type AB"]
    K --> O2["1/4 IA i: type A"]
    K --> O3["1/4 IB i: type B"]
    K --> O4["1/4 ii: type O"]
```

### Population Genetics of Multiple Alleles

#### Allele Frequencies

For a locus with $k$ alleles at frequencies $p_1, p_2, \dots, p_k$:

$$\sum_{i=1}^{k} p_i = 1$$

When all genotypes are distinguishable (all alleles codominant), the frequency of allele $i$ is estimated by counting:

$$p_i = \frac{2 n_{ii} + \sum_{j \neq i} n_{ij}}{2N}$$

where $n_{ii}$ is the number of homozygotes for allele $i$, $n_{ij}$ is the number of heterozygotes carrying alleles $i$ and $j$, and $N$ is the number of individuals sampled.

#### Hardy–Weinberg Equilibrium for Multiple Alleles

Under **Hardy–Weinberg equilibrium** (random mating, no selection, no mutation, no migration, a large population), genotype frequencies are given by expanding the square of the sum of allele frequencies:

$$\left(\sum_{i=1}^{k} p_i\right)^2 = \sum_{i=1}^{k} p_i^2 + \sum_{i<j} 2 p_i p_j$$

Homozygote $A_i A_i$ has frequency $p_i^2$, and heterozygote $A_i A_j$ has frequency $2 p_i p_j$.

For ABO with allele frequencies $p$ ($I^A$), $q$ ($I^B$), and $r$ ($i$), where $p + q + r = 1$:

| Phenotype | Genotypes | Expected frequency |
| --- | --- | --- |
| A | $I^A I^A$, $I^A i$ | $p^2 + 2pr$ |
| B | $I^B I^B$, $I^B i$ | $q^2 + 2qr$ |
| AB | $I^A I^B$ | $2pq$ |
| O | $ii$ | $r^2$ |

#### Estimating ABO Allele Frequencies From Phenotypes

Because $I^A$ and $I^B$ are dominant to $i$, genotype counts are not directly observed, so the allele frequencies are estimated from phenotype frequencies. If $f_A$, $f_B$, $f_{AB}$, and $f_O$ are the observed phenotype frequencies:

$$r = \sqrt{f_O}$$



$$p = 1 - \sqrt{f_B + f_O}$$



$$q = 1 - \sqrt{f_A + f_O}$$

These are the **Bernstein estimates**, which are approximate and do not sum exactly to 1 in real data. In practice, iterative methods (the expectation–maximization algorithm, or gene counting) provide maximum-likelihood estimates.

**Worked example:** In a sample, $f_A = 0.42$, $f_B = 0.10$, $f_{AB} = 0.04$, and $f_O = 0.44$.

- $r = \sqrt{0.44} \approx 0.663$
- $p = 1 - \sqrt{0.10 + 0.44} = 1 - \sqrt{0.54} \approx 1 - 0.735 = 0.265$
- $q = 1 - \sqrt{0.42 + 0.44} = 1 - \sqrt{0.86} \approx 1 - 0.927 = 0.073$
- The sum is $0.265 + 0.073 + 0.663 = 1.001$, which is acceptably close to 1.

#### Heterozygosity

Expected heterozygosity (gene diversity) measures how diverse a locus is:

$$H = 1 - \sum_{i=1}^{k} p_i^2$$

The maximum value for a locus with $k$ alleles occurs when all alleles have equal frequency ($p_i = 1/k$):

$$H_{\max} = 1 - \frac{1}{k}$$

| Number of alleles ($k$) | Maximum expected heterozygosity |
| --- | --- |
| 2 | 0.500 |
| 3 | 0.667 |
| 5 | 0.800 |
| 10 | 0.900 |
| 20 | 0.950 |

Highly multiallelic loci are therefore especially informative for individual identification and paternity testing.

#### Maintenance of Multiple Alleles

[Inference] The following forces are commonly invoked to explain why many alleles persist at a locus, though their relative contributions differ by locus and population:

- **Mutation:** continually generates new alleles.
- **Balancing selection:** maintains diversity through heterozygote advantage (overdominance), negative frequency-dependent selection (as with *S* alleles and pathogen-driven *HLA* diversity), or spatially and temporally varying selection.
- **Genetic drift:** allows neutral alleles to rise and fall in frequency.
- **Migration (gene flow):** introduces alleles from other populations.

### Quantitative Analysis

#### Chi-Square Test for a Multiallelic Cross

To test whether observed offspring counts match expected Mendelian ratios, use:

$$\chi^2 = \sum_{i=1}^{k}\frac{(O_i - E_i)^2}{E_i}$$

with $k-1$ degrees of freedom, where $k$ is the number of phenotypic classes.

**Worked example:** An $I^A i \times I^B i$ cross yields 200 children (hypothetically pooled across families): 54 AB, 49 A, 52 B, 45 O.

- Expected counts under 1:1:1:1: 50 each.
- $\chi^2 = \frac{(54-50)^2}{50} + \frac{(49-50)^2}{50} + \frac{(52-50)^2}{50} + \frac{(45-50)^2}{50} = 0.32 + 0.02 + 0.08 + 0.50 = 0.92$
- With $df = 3$, the critical value at $\alpha = 0.05$ is 7.815. Since $0.92 < 7.815$, the data are consistent with a 1:1:1:1 ratio ($p \approx 0.82$).

### Code Examples

Library behavior and output formatting can vary slightly across versions.

**Example:** Counting genotypes for a locus with $n$ alleles.

```python
from itertools import combinations_with_replacement

def genotypes(n_alleles):
    alleles = [f"A{i+1}" for i in range(n_alleles)]
    return list(combinations_with_replacement(alleles, 2))

for n in (2, 3, 4, 5, 10):
    g = genotypes(n)
    homo = sum(1 for a, b in g if a == b)
    print(f"n={n:2d}: total={len(g):3d}, homozygous={homo:2d}, "
          f"heterozygous={len(g) - homo:2d}, formula={n * (n + 1) // 2}")
```

**Output**



```
n= 2: total=  3, homozygous= 2, heterozygous= 1, formula=3
n= 3: total=  6, homozygous= 3, heterozygous= 3, formula=6
n= 4: total= 10, homozygous= 4, heterozygous= 6, formula=10
n= 5: total= 15, homozygous= 5, heterozygous=10, formula=15
n=10: total= 55, homozygous=10, heterozygous=45, formula=55
```

**Example:** ABO cross simulation with codominance and recessive O handled together.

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

for p1, p2 in [("AO", "BO"), ("AB", "OO"), ("AO", "AO"), ("AB", "AB")]:
    c = abo_cross(p1, p2)
    total = sum(c.values())
    print(f"{p1} x {p2}:", {k: f"{v}/{total}" for k, v in sorted(c.items())})
```

**Output**



```
AO x BO: {'A': '1/4', 'AB': '1/4', 'B': '1/4', 'O': '1/4'}
AB x OO: {'A': '2/4', 'B': '2/4'}
AO x AO: {'A': '3/4', 'O': '1/4'}
AB x AB: {'A': '1/4', 'AB': '2/4', 'B': '1/4'}
```

**Example:** Hardy–Weinberg expectations and heterozygosity for a multiallelic locus.

```python
from itertools import combinations_with_replacement

freqs = {"IA": 0.26, "IB": 0.07, "i": 0.67}
assert abs(sum(freqs.values()) - 1) < 1e-9

print("Genotype frequencies:")
total = 0.0
for a, b in combinations_with_replacement(freqs, 2):
    f = freqs[a] ** 2 if a == b else 2 * freqs[a] * freqs[b]
    total += f
    print(f"  {a}/{b}: {f:.4f}")
print(f"  sum = {total:.4f}")

H = 1 - sum(p ** 2 for p in freqs.values())
print(f"Expected heterozygosity H = {H:.4f}")
```

**Output**



```
Genotype frequencies:
  IA/IA: 0.0676
  IA/IB: 0.0364
  IA/i: 0.3484
  IB/IB: 0.0049
  IB/i: 0.0938
  i/i: 0.4489
  sum = 1.0000
Expected heterozygosity H = 0.4786
```

**Example:** Chi-square goodness-of-fit for a 1:1:1:1 ratio.

```python
from scipy.stats import chisquare

observed = [54, 49, 52, 45]        # AB, A, B, O
expected = [sum(observed) / 4] * 4

stat, p = chisquare(f_obs=observed, f_exp=expected)
print(f"chi2 = {stat:.3f}, df = {len(observed) - 1}, p = {p:.3f}")
print("Reject 1:1:1:1" if p < 0.05 else "Fail to reject 1:1:1:1")
```

**Output**



```
chi2 = 0.920, df = 3, p = 0.821
Fail to reject 1:1:1:1
```

### Detection and Analysis Methods

| Method | What it detects | Example use |
| --- | --- | --- |
| Hemagglutination with typing antisera | Surface antigens | ABO and Rh typing |
| Protein electrophoresis, isoelectric focusing | Charge or size variants of proteins | Hemoglobin variants, allozymes |
| PCR with allele-specific primers | Known sequence variants | *CFTR* and *HLA* genotyping |
| Microsatellite fragment analysis | Repeat-length alleles | Paternity testing, forensics |
| Sanger and next-generation sequencing | Full allele sequences | Discovery of novel alleles |
| Complementation testing | Whether two mutations lie in the same gene | Model-organism mutant screens |
| Allele databases | Catalogs of named alleles | IPD-IMGT/HLA, ClinVar, *CFTR2* |

### Allele Nomenclature

Conventions differ among fields, so the same locus may be written in different ways.

- **Superscript notation:** a base letter with superscripts, such as $I^A$, $I^B$, $c^{ch}$, $c^{h}$.
- **Numbered alleles:** $A^1$, $A^2$, $A^3$.
- **Wild-type plus designation:** $w^+$, $w^{a}$ (*Drosophila*); capitalization of the first letter often reflects dominance (lowercase for recessive, uppercase for dominant).
- **Standardized nomenclature:** human genes use italic gene symbols with allele names separated by an asterisk (for example *HLA-B*27:05*), and the ABO alleles are named *ABO*A1.01*, *ABO*B.01*, *ABO*O.01.01*.
- **HGVS variant nomenclature:** describes sequence changes, such as c.1521_1523delCTT for $\Delta$F508.

### Related Phenomena and Common Misconceptions

- **Multiple alleles versus polygenic inheritance:** multiple alleles are many variants of a single gene, while polygenic inheritance is the influence of many different genes on one trait.
- **Multiple alleles versus multiple genes:** a locus with many alleles is still one gene. The ABO blood group is controlled by a single gene (*ABO*), whereas the Rh system involves two closely linked genes (*RHD* and *RHCE*).
- **Multiple alleles versus codominance:** multiple alleles describe how many alleles exist. Codominance describes how two alleles interact in a heterozygote. The ABO system has both features.
- **Multiple alleles versus incomplete dominance:** an allelic series can include incomplete dominance for some pairs and complete dominance for others.
- **Multiple alleles versus a single individual:** a diploid individual carries at most two alleles, so a person cannot have three ABO alleles in the same cell lineage. Exceptions come from aneuploidy, chimerism, gene duplication, or somatic mutation.
- **Misconception:** "Three blood types means three genotypes." The ABO system has six genotypes and four phenotypes.
- **Misconception:** "The most common allele is always the dominant one." Dominance and frequency are independent. Huntington disease alleles are dominant but rare, and many recessive alleles, such as blood type O's $i$ allele, are common.
- **Misconception:** "A parent with blood type AB cannot have a child with type O." This is true only because the AB parent lacks an $i$ allele. Rare exceptions exist for the *cis*-AB and Bombay phenotypes.
- **Misconception:** "Each allele is a different gene." Alleles are variants of the same gene at the same locus.

### Practical Applications

- **Transfusion and transplantation medicine:** ABO and HLA typing depend on knowing which alleles a donor and recipient carry. Because *HLA* has thousands of alleles, matching registries rely on high-resolution typing.
- **Paternity and forensic testing:** highly multiallelic microsatellite loci have high heterozygosity, so combined genotypes at multiple loci can discriminate between individuals with a very small chance of coincidental match. Exclusion applies when a child carries an allele that neither the mother nor the alleged father could have transmitted.
- **Medical genetics and variant interpretation:** diseases such as cystic fibrosis involve many causal alleles of varying severity, and genotype–phenotype correlations guide prognosis and treatment.
- **Plant and animal breeding:** allelic series (for example, in *S* locus self-incompatibility or coat color genes) guide mating design and the maintenance of diversity or breed standards.
- **Model organism genetics:** allelic series (null, hypomorphic, and hypermorphic alleles of one gene) help to reveal a gene's functions, and complementation tests define genes from large mutant collections.
- **Conservation genetics:** loss of alleles at loci such as the *MHC* or *S* locus reduces diversity and can compromise population health or reproductive success.

### Summary Table

| Property | Multiple alleles |
| --- | --- |
| Definition | More than two alleles of one gene exist in the population |
| Alleles per diploid individual | At most two |
| Number of genotypes for $n$ alleles | $\frac{n(n+1)}{2}$ |
| Source of new alleles | Mutation, recombination, gene conversion, transposable elements |
| Dominance relationships | Can differ for each allele pair in the series |
| Segregation of alleles | Normal (Mendel's law of segregation holds) |
| Classic examples | ABO blood group, rabbit *C* series, *HLA*, *S* locus, *Drosophila white* |
| Allele notation | Superscripts or numbered alleles on a base letter |
| Maximum heterozygosity | $1 - 1/k$ for $k$ alleles |
| Test for allelism | Complementation test |

**Conclusion**

Multiple alleles show that a gene is not limited to two forms. A population can hold many alleles at one locus, even though each diploid individual carries only two. Every allele follows Mendel's law of segregation, and the dominance relationship between each pair can differ, producing allelic series with complete dominance, incomplete dominance, and codominance in the same gene. The number of genotypes grows quickly with the number of alleles, and highly multiallelic loci such as *HLA* and the *S* locus are maintained by balancing selection and are especially valuable for transplantation, forensics, and population genetics. Multiple alleles are therefore an extension of Mendelian genetics, not an exception to it.

**Related Topics**

- Codominance and the ABO blood group system
- Incomplete dominance and the degree of dominance
- Complementation testing and allelism
- Lethal alleles and modified Mendelian ratios
- Hardy–Weinberg equilibrium for multiple alleles
- Balancing selection and the maintenance of polymorphism
- Human leukocyte antigen (HLA) genetics and transplantation
- Self-incompatibility systems in plants
- Gene interaction and epistasis
- Compound heterozygosity and genotype–phenotype correlation