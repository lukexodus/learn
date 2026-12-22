## Incomplete Dominance

**Incomplete dominance** (also called **semidominance** or **partial dominance**) is a pattern of inheritance in which the heterozygote displays a phenotype that is intermediate between the two homozygous phenotypes. Neither allele fully masks the other, so the heterozygous phenotype is distinguishable from both homozygotes.

It is one of several extensions of Mendel's rules. In Mendel's classical **complete dominance**, the heterozygote is phenotypically indistinguishable from the dominant homozygote. Incomplete dominance does not violate the **law of segregation**, which states that the two alleles of a gene separate into different gametes during meiosis. Alleles still segregate and assort normally. What changes is the relationship between genotype and phenotype, so that the genotypic ratio and the phenotypic ratio become identical.

### Definition and Core Concepts

- **Allele:** an alternative form of a gene at a given locus.
- **Genotype:** the allelic combination carried by an individual.
- **Phenotype:** the observable trait that results from genotype and environment.
- **Complete dominance:** $AA$ and $Aa$ show the same phenotype.
- **Incomplete dominance:** $Aa$ shows a phenotype between $AA$ and $aa$.
- **Codominance:** $Aa$ shows both parental phenotypes simultaneously and distinctly (for example, the human ABO $I^A I^B$ blood type). In incomplete dominance the heterozygote shows a blended or intermediate value of a single trait.
- **Blending inheritance (historical):** a discredited 19th-century hypothesis that parental traits mix irreversibly in offspring. Incomplete dominance is not blending inheritance, because the parental alleles are recovered unchanged in later generations.

**Key Points**

- The heterozygote phenotype is intermediate, and the three genotypes give three distinct phenotypes.
- Alleles remain discrete particles and segregate in gametes, so parental phenotypes reappear in the F2.
- Classification of dominance depends on the level of phenotype examined (see the section on levels of analysis).

### Comparison of Dominance Relationships

| Feature | Complete dominance | Incomplete dominance | Codominance |
| --- | --- | --- | --- |
| Heterozygote phenotype | Same as one homozygote | Intermediate | Both parental phenotypes expressed |
| Phenotypic classes from $Aa \times Aa$ | 2 | 3 | 3 |
| Phenotypic ratio from $Aa \times Aa$ | 3:1 | 1:2:1 | 1:2:1 |
| Genotype recoverable from phenotype | Not always (dominant class is ambiguous) | Yes | Yes |
| Classic example | Mendel's pea seed shape | Snapdragon flower color | Human MN and ABO blood groups |
| Typical molecular explanation | One functional copy sufficient | One functional copy insufficient (haploinsufficiency) | Both alleles produce distinct, detectable products |

### Molecular Basis

Incomplete dominance arises from how gene products relate to the phenotype. Several mechanisms are common.

#### Dosage-Dependent Gene Expression

Many genes encode proteins whose output scales with the number of functional copies. In a heterozygote with one functional and one nonfunctional allele, only about half the normal amount of product is made. If the phenotype is sensitive to product amount, the heterozygote shows an intermediate state. This is called **haploinsufficiency**, a situation where one functional copy is not enough to produce the normal phenotype.

If $P$ denotes the amount of functional product and $n$ the number of functional alleles, then in the simplest additive model:

$$P \propto n, \qquad n \in \{0, 1, 2\}$$

so the heterozygote ($n=1$) produces roughly half the product of the wild-type homozygote ($n=2$).

#### Threshold and Saturation Effects

Dominance depends on the relationship between product level and phenotype.

- If the relationship is **saturating** (a single functional copy yields enough product to reach the plateau), the allele appears completely recessive.
- If the relationship is **roughly linear** across the range of 0, 50%, and 100% product, the heterozygote is intermediate (incomplete dominance).

Metabolic control theory is often invoked to explain why most loss-of-function alleles are recessive: flux through a pathway is typically insensitive to a twofold change in the activity of a single enzyme. Incomplete dominance arises in the cases where the phenotype is directly sensitive to dosage.

#### Pigment and Structural Examples at the Molecular Level

- **Snapdragon flower color:** the red-flowered allele produces a functional pigment-synthesis enzyme, while the white allele is nonfunctional. The heterozygote makes less pigment, so flowers appear pink. [Inference] The exact enzyme and mutation vary by cultivar and are not described uniformly in the literature.
- **Familial hypercholesterolemia (human):** loss-of-function alleles of the low-density lipoprotein receptor gene (*LDLR*) cause elevated blood cholesterol. Heterozygotes have about half the normal number of functional receptors and moderately elevated LDL cholesterol, while homozygotes have severely elevated levels and early-onset cardiovascular disease.
- **Tay–Sachs disease (human):** heterozygous carriers have intermediate hexosaminidase A enzyme activity (roughly half of normal) but are clinically healthy. The disease is recessive at the organismal level but incompletely dominant at the biochemical level.

```mermaid
flowchart LR
    A["Allele R: functional enzyme"] --> P1["RR: full enzyme amount"]
    B["Allele r: nonfunctional"] --> P3["rr: no enzyme"]
    A --> P2["Rr: about half the enzyme"]
    B --> P2
    P1 --> F1["Full red pigment: red flower"]
    P2 --> F2["Reduced pigment: pink flower"]
    P3 --> F3["No pigment: white flower"]
```

### Classic Examples

| Organism | Trait | Genotype → Phenotype |
| --- | --- | --- |
| Snapdragon (*Antirrhinum majus*) | Flower color | $C^R C^R$ red; $C^R C^W$ pink; $C^W C^W$ white |
| Four o'clock plant (*Mirabilis jalapa*) | Flower color (Correns' studies) | Red, pink, white in the same pattern |
| Andalusian chicken | Feather color | Black × splashed white → blue-gray heterozygotes |
| Human | Hair texture | Curly, wavy, straight (approximate; a polygenic trait in reality) |
| Human | Familial hypercholesterolemia | Normal, moderately elevated, severely elevated LDL |
| Human | Tay–Sachs enzyme activity | Normal, intermediate (carrier), absent |
| Horses | Cream coat dilution | Chestnut, palomino (one cream allele), cremello (two cream alleles) |
| Cattle | Roan coat in some breeds | Red, roan, white. Often described as codominance because both red and white hairs coexist. |
| Mice | *Dilute* and other coat-color alleles | Variable. Depends on the allele and background. |

The classification of some of these examples depends on the definition used. Roan coat in cattle is frequently cited as codominance because individual red and white hairs are visible, while the overall visual effect resembles an intermediate. This illustrates that the label depends on the level of observation.

### Inheritance Patterns and Crosses

#### Monohybrid Cross

Using the snapdragon flower color gene, let $C^R$ be the red allele and $C^W$ the white allele. Notation uses a base letter with superscripts rather than uppercase and lowercase, because neither allele is dominant.

**Example:** Red ($C^R C^R$) × white ($C^W C^W$).

- Parental gametes: all $C^R$ from the red parent, all $C^W$ from the white parent.
- F1: 100% $C^R C^W$, all pink.

**Example:** F1 intercross, pink × pink ($C^R C^W \times C^R C^W$).

|  | $C^R$ | $C^W$ |
| --- | --- | --- |
| $C^R$ | $C^R C^R$ (red) | $C^R C^W$ (pink) |
| $C^W$ | $C^R C^W$ (pink) | $C^W C^W$ (white) |

- Genotypic ratio: 1 $C^R C^R$ : 2 $C^R C^W$ : 1 $C^W C^W$
- Phenotypic ratio: 1 red : 2 pink : 1 white

Because the phenotypic ratio equals the genotypic ratio, each genotype can be inferred directly from the phenotype.

#### Other Crosses

| Cross | Offspring genotypes | Offspring phenotypes |
| --- | --- | --- |
| Red × red | All $C^R C^R$ | All red (true-breeding) |
| White × white | All $C^W C^W$ | All white (true-breeding) |
| Red × pink | 1 $C^R C^R$ : 1 $C^R C^W$ | 1 red : 1 pink |
| White × pink | 1 $C^W C^W$ : 1 $C^R C^W$ | 1 white : 1 pink |
| Pink × pink | 1 : 2 : 1 | 1 red : 2 pink : 1 white |
| Red × white | All $C^R C^W$ | All pink |

#### Pink Is Not True-Breeding

Pink plants never breed true. A pink × pink cross always yields red and white offspring in addition to pink, because the heterozygote must be maintained by crossing homozygotes. This is a practical consequence for breeders who want to maintain intermediate phenotypes.

#### Dihybrid Cross

When one gene shows incomplete dominance and the other shows complete dominance, the phenotypic ratio is a combination of 1:2:1 and 3:1.

**Example:** Snapdragon flower color ($C^R/C^W$, incomplete dominance) and a hypothetical tall ($T$, dominant) versus short ($t$) plant. A $C^R C^W Tt \times C^R C^W Tt$ cross gives:

$$(1:2:1) \times (3:1) = 3:6:3:1:2:1$$

| Phenotype | Expected fraction |
| --- | --- |
| Red, tall | 3/16 |
| Pink, tall | 6/16 |
| White, tall | 3/16 |
| Red, short | 1/16 |
| Pink, short | 2/16 |
| White, short | 1/16 |

This assumes the two genes are unlinked and assort independently. When both genes show incomplete dominance, the F2 produces nine phenotypic classes in a 1:2:1:2:4:2:1:2:1 ratio.

#### Testcross

A **testcross** crosses an individual of unknown genotype with a homozygous recessive. In incomplete dominance, the phenotype already reveals the genotype, so a testcross is generally unnecessary for the incompletely dominant gene. It remains useful when other genes in the cross are completely dominant.

```mermaid
flowchart TD
    P["P: Red (CR CR) x White (CW CW)"] --> F1["F1: all Pink (CR CW)"]
    F1 -->|"self or intercross"| F2["F2 offspring"]
    F2 --> R["1/4 Red (CR CR)"]
    F2 --> K["1/2 Pink (CR CW)"]
    F2 --> W["1/4 White (CW CW)"]
```

### Quantitative Analysis

#### Expected Ratios and Chi-Square Test

To test whether observed counts match the 1:2:1 expectation, the chi-square statistic is used:

$$\chi^2 = \sum_{i=1}^{k}\frac{(O_i - E_i)^2}{E_i}$$

with $k-1$ degrees of freedom. For three phenotypic classes, df = 2 and the critical value at $\alpha = 0.05$ is 5.991.

**Example:** An F2 population of 200 plants yields 44 red, 105 pink, and 51 white.

- Expected counts under 1:2:1: red 50, pink 100, white 50.
- $\chi^2 = \frac{(44-50)^2}{50} + \frac{(105-100)^2}{100} + \frac{(51-50)^2}{50} = 0.72 + 0.25 + 0.02 = 0.99$
- Since $0.99 < 5.991$, the data are consistent with a 1:2:1 ratio ($p \approx 0.61$).

A comparison with the 3:1 expectation reveals why the distinction matters. If the same data were tested as complete dominance, the pooled "dominant" class would not be distinguishable by eye, and the hypothesis would be rejected because pink and red are visibly different. Incomplete dominance is therefore often detected first as a failure of the 3:1 ratio, with a 1:2:1 ratio emerging as the better fit.

#### Quantifying the Degree of Dominance

For a quantitative trait with homozygote means $\mu_{AA}$ and $\mu_{aa}$ and heterozygote mean $\mu_{Aa}$, define:

$$a = \frac{\mu_{AA} - \mu_{aa}}{2}, \qquad d = \mu_{Aa} - \frac{\mu_{AA} + \mu_{aa}}{2}$$

where $a$ is the **additive effect** and $d$ is the **dominance deviation**. The **degree of dominance** is:

$$\frac{d}{a}$$

| $d/a$ | Interpretation |
| --- | --- |
| $0$ | Purely additive (perfect intermediacy), a midpoint heterozygote |
| $0 < d/a < 1$ | Partial (incomplete) dominance toward the $A$ allele |
| $1$ | Complete dominance of $A$ |
| $> 1$ | Overdominance (heterozygote exceeds the better homozygote) |
| $-1 < d/a < 0$ | Partial dominance toward the $a$ allele |

Incomplete dominance spans the case of strict additivity ($d/a = 0$) and values between 0 and ±1. The term semidominance is sometimes reserved for values near 0.

**Worked example:** Suppose pigment content is 100 units in $C^R C^R$, 0 in $C^W C^W$, and 50 in the heterozygote. Then $a = 50$, $d = 50 - 50 = 0$, and $d/a = 0$, so the heterozygote sits exactly at the midpoint.

If the heterozygote had 75 units, then $d = 25$ and $d/a = 0.5$, which indicates partial dominance toward the red allele.

### Code Examples

Library and output formatting can vary slightly across versions.

**Example:** Enumerating a cross with incomplete dominance.

```python
from collections import Counter
from itertools import product

PHENOTYPE = {"RR": "red", "RW": "pink", "WW": "white"}

def cross(parent1, parent2):
    """parent = two-character genotype, e.g. 'RW'. Returns genotype counts."""
    counts = Counter()
    for a, b in product(parent1, parent2):
        genotype = "".join(sorted((a, b), reverse=True))  # 'R' before 'W'
        counts[genotype] += 1
    return counts

for p1, p2 in [("RR", "WW"), ("RW", "RW"), ("RR", "RW")]:
    c = cross(p1, p2)
    total = sum(c.values())
    print(f"{p1} x {p2}")
    for g in ("RR", "RW", "WW"):
        if c[g]:
            print(f"  {g} ({PHENOTYPE[g]}): {c[g]}/{total}")
```

**Output**



```
RR x WW
  RW (pink): 4/4
RW x RW
  RR (red): 1/4
  RW (pink): 2/4
  WW (white): 1/4
RR x RW
  RR (red): 2/4
  RW (pink): 2/4
```

**Example:** Chi-square goodness-of-fit for a 1:2:1 ratio.

```python
from scipy.stats import chisquare

observed = [44, 105, 51]          # red, pink, white
total = sum(observed)
expected = [total * 0.25, total * 0.50, total * 0.25]

stat, p = chisquare(f_obs=observed, f_exp=expected)
print(f"chi2 = {stat:.3f}, df = 2, p = {p:.3f}")
print("Reject 1:2:1" if p < 0.05 else "Fail to reject 1:2:1")
```

**Output**



```
chi2 = 0.990, df = 2, p = 0.610
Fail to reject 1:2:1
```

**Example:** Simulating segregation and the F2 ratio.

```python
import random
from collections import Counter

random.seed(42)  # reproducible; results vary with the seed and sample size

def gamete(genotype):
    return random.choice(genotype)

def make_offspring(p1, p2):
    return "".join(sorted(gamete(p1) + gamete(p2), reverse=True))

n = 10_000
f2 = Counter(make_offspring("RW", "RW") for _ in range(n))
for g in ("RR", "RW", "WW"):
    print(f"{g}: {f2[g] / n:.3f}")
```

**Output**

Exact counts vary with the random seed and library implementation. A typical run produces proportions close to the expected values:



```
RR: 0.25x
RW: 0.50x
WW: 0.24x
```

### Levels of Analysis: Why Dominance Is Context-Dependent

Whether an allele appears completely or incompletely dominant depends on the phenotype that is measured.

| Level | Tay–Sachs example | Observation |
| --- | --- | --- |
| Organismal (clinical) | Carriers are healthy | Recessive |
| Biochemical | Carriers have about half the hexosaminidase A activity | Incomplete dominance (intermediate) |
| Molecular | Carriers have one functional and one mutant allele transcribed | Alleles are codominant at the DNA/RNA level |

The same allele pair can therefore be classified as recessive, incompletely dominant, or codominant depending on the scale of analysis. Dominance is a property of the **phenotype assayed**, not an intrinsic property of the allele itself.

### Related Phenomena and Common Misconceptions

- **Incomplete dominance versus codominance:** in codominance, both alleles are expressed distinctly and simultaneously (for example, AB blood type has both A and B antigens). In incomplete dominance, a single intermediate phenotype appears.
- **Incomplete dominance versus blending:** blending would permanently mix the traits. Here the red and white phenotypes reappear unchanged in the F2.
- **Incomplete dominance versus incomplete penetrance:** penetrance is the proportion of individuals with a given genotype who show any phenotype at all. It is a separate concept from the intermediate expression of the phenotype in heterozygotes.
- **Incomplete dominance versus variable expressivity:** expressivity is the degree to which a phenotype is expressed among individuals with the same genotype. Heterozygote intermediacy is a consistent genotype-level effect, whereas expressivity varies among individuals with the same genotype.
- **Incomplete dominance versus overdominance:** in overdominance (heterozygote advantage), the heterozygote lies outside the range of the two homozygotes. Incomplete dominance lies within the range.
- **Incomplete dominance versus polygenic inheritance:** continuous variation caused by many genes can mimic blending, but each gene still follows Mendelian segregation. A single gene with incomplete dominance yields three discrete classes.
- **Misconception:** "The heterozygote is always exactly halfway." Strict midpoint intermediacy ($d/a = 0$) is the idealized case. Real heterozygotes can lie anywhere between the homozygous means, and environment and genetic background affect the result.
- **Misconception:** "Pink flowers are a mixture of red and white pigments." The pink phenotype comes from lower red pigment concentration, not from mixing red and white.

### Environmental and Genetic Background Effects

[Inference] Because the heterozygous phenotype depends on gene product levels, it can be sensitive to temperature, developmental stage, and **modifier genes** (other loci that change how strongly an allele is expressed). In several plant systems, flower pigmentation is affected by temperature and light, so the apparent degree of dominance can shift between growth conditions. Observed ratios in a laboratory or field setting can therefore deviate from the idealized 1:2:1 and should be tested statistically.

### Practical Applications

- **Breeding:** the genotype of an incompletely dominant trait is visible, so breeders can select heterozygotes without testcrossing. Because heterozygotes do not breed true, producing a uniform intermediate line requires repeated crosses between the homozygous parent lines (the palomino horse is an example).
- **Genetic counseling:** carrier status for incompletely dominant or biochemically intermediate traits (for example, hexosaminidase A activity in Tay–Sachs carrier screening, or LDL cholesterol in familial hypercholesterolemia) can sometimes be detected by phenotype or biochemical assay rather than by DNA testing alone.
- **Therapeutic reasoning:** dosage-sensitive genes motivate approaches that raise the level of a functional product in heterozygotes, such as gene augmentation or upregulation of the remaining functional allele.
- **Experimental genetics:** semidominant alleles in model organisms allow genotype scoring in the F1 and F2 without crosses to a recessive tester.

### Summary Table

| Property | Incomplete dominance |
| --- | --- |
| Heterozygote phenotype | Intermediate between the homozygotes |
| Number of phenotypic classes (monohybrid F2) | 3 |
| F2 phenotypic ratio | 1:2:1 |
| F2 genotypic ratio | 1:2:1 |
| Heterozygote breeds true | No |
| Underlying mechanism (commonly) | Dosage-sensitive gene product, haploinsufficiency |
| Segregation of alleles | Normal (Mendel's law of segregation holds) |
| Allele notation | Superscripts on a base letter (for example $C^R$, $C^W$) |

**Conclusion**

Incomplete dominance shows that the relationship between genotype and phenotype can be additive rather than all-or-none. The heterozygote displays a phenotype between the two homozygotes, and the F2 phenotypic ratio collapses to the genotypic ratio of 1:2:1. Because alleles remain discrete and segregate according to Mendel's first law, incomplete dominance is an extension of Mendelian genetics, not an exception to it. Its molecular basis is most often dosage sensitivity, and whether an allele is described as dominant, incompletely dominant, or recessive depends on which level of phenotype is measured.

**Related Topics**

- Codominance and the ABO blood group system
- Overdominance and heterozygote advantage
- Haploinsufficiency and dosage sensitivity
- Multiple alleles and allelic series
- Gene interaction and epistasis
- Penetrance and expressivity
- Lethal alleles and modified Mendelian ratios
- Quantitative genetics, additive effects, and dominance variance
- Pedigree analysis of semidominant traits
- Chi-square testing of genetic ratios