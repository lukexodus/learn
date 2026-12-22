## Three Point Test Crosses

### Overview and Definitions

A **three-point test cross** is a genetic cross that follows three linked loci at once. A trihybrid (a heterozygote at all three loci) is crossed to an individual homozygous recessive at all three loci. Because the tester contributes only recessive alleles, the phenotype of every offspring reveals the allele combination of the gamete received from the trihybrid. A single such cross gives:

1. The **order** of the three genes on the chromosome.
2. The **map distances** of the two adjacent intervals.
3. The **phase** (coupling or repulsion arrangement) of the parental heterozygote.
4. An estimate of **interference**, the degree to which one crossover affects the occurrence of a neighboring crossover.

**Key terms:**

- **Crossing over:** The reciprocal exchange between non-sister chromatids of homologous chromosomes during prophase I of meiosis. Each exchange between two loci can generate recombinant allele combinations.
- **Recombination fraction ($r$):** The proportion of gametes carrying a new allele combination at two loci. It ranges from 0 to 0.5. One map unit (centimorgan, cM) corresponds to 1% recombination for short intervals.
- **Testcross:** A cross of a heterozygote to a homozygous recessive, so that offspring phenotypes mirror the heterozygote's gametes.
- **Parental (non-crossover) classes:** The two progeny classes carrying the same allele combinations as the two homologs of the trihybrid. They are the most frequent classes.
- **Single crossover (SCO) classes:** Progeny arising from one crossover in either interval. Four classes, in two reciprocal pairs.
- **Double crossover (DCO) classes:** Progeny arising from one crossover in each of the two intervals. Two reciprocal classes, normally the rarest.
- **Middle gene:** The locus lying between the other two. A double crossover exchanges only the middle segment, so the middle locus is the one that differs between a DCO class and the parental class it most resembles.
- **Interval (region):** The chromosome segment between two adjacent loci. The cross has two intervals, referred to here as interval 1 and interval 2.
- **Coefficient of coincidence (CoC):** Observed DCO frequency divided by the DCO frequency expected if the two intervals recombined independently.
- **Interference ($I$):** $I = 1 - \text{CoC}$. Positive values mean fewer double crossovers than expected.
- **Coupling (cis) and repulsion (trans):** In coupling, the dominant (wild-type) alleles lie together on one homolog. In repulsion, a dominant allele lies on the same homolog as a recessive allele of another locus.

### Historical Background

| Year | Contributor | Contribution |
| --- | --- | --- |
| 1911 | T. H. Morgan | Proposed that recombination frequency reflects the distance between linked genes |
| 1913 | A. H. Sturtevant | Built the first genetic map from pairwise recombination data in *Drosophila* and used additivity of distances to order loci |
| 1916 | H. J. Muller | Analyzed the deficiency of double crossovers and introduced the concepts of interference and coincidence |
| 1919 | J. B. S. Haldane | Derived a mapping function (assuming no interference) relating recombination fraction to map distance |
| 1931 | Creighton and McClintock; Stern | Showed that genetic recombination corresponds to physical exchange between chromosomes |
| 1944 | D. D. Kosambi | Introduced a mapping function that incorporates moderate interference |
| 1987 | Lander, Green, and colleagues | Developed multipoint likelihood methods and software for constructing multilocus linkage maps, generalizing three-point logic to many loci |

### Why Three Loci Are Better Than Two

In a two-point cross, a double crossover between two distant loci restores the parental arrangement and goes undetected. The measured recombination fraction therefore underestimates the true distance. Adding a third locus between them converts those hidden double crossovers into visible recombinants.

For three ordered loci with interval recombination fractions $r_1$ and $r_2$, and a double crossover frequency $f_{DCO}$, the apparent recombination fraction between the two outer loci in a two-point cross is:

$$r_{outer} = r_1 + r_2 - 2f_{DCO}$$

The $2f_{DCO}$ term is subtracted because each double crossover is a recombinant for both intervals but is invisible for the outer pair. A three-point cross measures $f_{DCO}$ directly, so the distances can be corrected.

| Feature | Two-point cross | Three-point cross |
| --- | --- | --- |
| Gene order | Inferred indirectly from three pairwise distances | Read directly from the DCO classes |
| Double crossovers | Undetected | Detected and counted |
| Interference | Not measurable | Measurable |
| Phase of heterozygote | From parental classes | From parental classes, with order |
| Crosses needed for three loci | Three | One |

### Class Structure of a Three-Point Testcross

A trihybrid produces eight gamete types, and the testcross expresses all of them as distinct phenotypes. Let $r_1$ and $r_2$ be the recombination fractions of the two intervals (each including its share of double crossovers), and let $c$ be the coefficient of coincidence.

| Progeny group | Number of classes | Crossovers | Expected total frequency |
| --- | --- | --- | --- |
| Parental | 2 | None | $1 - r_1 - r_2 + f_{DCO}$ |
| Single crossover, interval 1 | 2 | One in interval 1 | $r_1 - f_{DCO}$ |
| Single crossover, interval 2 | 2 | One in interval 2 | $r_2 - f_{DCO}$ |
| Double crossover | 2 | One in each interval | $f_{DCO} = c\,r_1 r_2$ |

With no interference ($c = 1$), $f_{DCO} = r_1 r_2$. Because $r_1$ and $r_2$ are both well below 0.5 for nearby loci, their product is much smaller than either one, so the double crossover classes are almost always the rarest. Within each group the two reciprocal classes are expected to be approximately equal in size, apart from sampling error and any viability differences.

#### Size Patterns That Reveal the Linkage Situation

The pattern of class sizes tells you which analysis applies.

```mermaid
flowchart TD
    A["Testcross of a trihybrid: examine the eight class sizes"] --> B{"How many size tiers appear?"}
    B -- "One tier: eight roughly equal classes" --> C["All three loci assort independently"]
    B -- "Two tiers: four large and four small classes, arranged in equal pairs" --> D["Two loci are linked and the third is independent"]
    B -- "Up to four tiers: parental, two single-crossover tiers, double-crossover tier" --> E["All three loci are linked: three-point analysis applies"]
```

**Example: two loci linked, one independent.** Loci $A$ and $B$ are 20 cM apart in coupling ($AB/ab$) and $C$ is on another chromosome. A testcross of $AB\,C/ab\,c$-type gametes gives:

| Class | Expected frequency |
| --- | --- |
| $A\,B\,C$ and $A\,B\,c$ | 0.20 each |
| $a\,b\,C$ and $a\,b\,c$ | 0.20 each |
| $A\,b\,C$ and $A\,b\,c$ | 0.05 each |
| $a\,B\,C$ and $a\,B\,c$ | 0.05 each |

Each linked-pair class is split 1:1 by the independent locus, so the classes fall in equal pairs, and no class is small enough to be a double crossover.

### Designing a Three-Point Testcross

**Requirements:**

- The three loci must be linked and reasonably close, typically with each interval under about 20 cM so that adjacent intervals are informative.
- The trihybrid parent must be heterozygous at all three loci, and the tester must be homozygous recessive at all three.
- All eight phenotypic classes must be scorable and distinguishable. Complete penetrance and the absence of epistatic interactions among the three genes are assumed.
- The genotypes should have approximately equal viability, because differential survival distorts class frequencies.
- Recombination must occur in the heterozygous parent used. In *Drosophila*, males do not undergo meiotic crossing over, so the trihybrid parent must be a female.
- The progeny must be numerous enough to recover double crossovers. A useful planning formula for the number of progeny $N$ needed to expect $n_{DCO}$ double crossovers is:

$$N \ge \frac{n_{DCO}}{c\,r_1 r_2}$$

**Producing the trihybrid.** The phase depends on the parents used to make the F1. Crossing a wild-type true-breeding line ($+\,+\,+/+\,+\,+$) with a triple mutant ($a\,b\,c/a\,b\,c$) yields all-coupling heterozygotes ($+\,+\,+/a\,b\,c$). Crossing lines that carry different mutations ($a\,+\,+$ with $+\,b\,c$) yields mixed-phase heterozygotes. Either works, because the parental classes identify the phase in the data.

### Step-by-Step Analysis Procedure

```mermaid
flowchart TD
    A["Trihybrid female (heterozygous at three linked loci)"] --> B["Testcross to triple homozygous recessive"]
    B --> C["Score all progeny phenotypes: eight classes"]
    C --> D["Two most frequent classes = parental"]
    C --> E["Two least frequent classes = double crossovers"]
    D --> F["Compare a DCO class with the parental class it resembles most: the locus that differs is the middle gene"]
    E --> F
    F --> G["Write the parental chromosomes in correct gene order to reveal the phase"]
    G --> H["Assign the four single-crossover classes to interval 1 or interval 2"]
    H --> I["RF of each interval = (single crossovers in that interval + all double crossovers) / total progeny"]
    I --> J["Compute expected DCO, coefficient of coincidence, and interference"]
```

**Procedure in detail:**

1. **Count and total.** Record the count of each of the eight phenotypic classes and compute the total.
2. **Identify parental classes.** These are the two largest classes. They should be reciprocal, meaning every locus has the opposite allele in one compared with the other.
3. **Identify double crossover classes.** These are the two smallest classes, also reciprocal.
4. **Find the middle gene.** Compare one DCO class with the parental class it resembles most. The single locus at which they differ is the middle gene.
5. **Write the gene order and phase.** Rewrite the parental chromosomes with the middle gene in the middle.
6. **Assign single crossovers.** A class that differs from a parental chromosome by a switch between the first and second loci belongs to interval 1. A switch between the second and third loci belongs to interval 2.
7. **Compute interval distances.** For each interval, add all single crossovers for that interval plus both DCO classes, divide by the total, and multiply by 100 to obtain cM.
8. **Compute interference.** Expected DCO frequency is $r_1 r_2$. CoC is observed over expected. Interference is $1 - \text{CoC}$.

**Why the DCO comparison identifies the middle gene.** A double crossover leaves the two outer loci on their original chromosome and transfers only the central segment from the other homolog. A DCO chromosome therefore matches a parental chromosome at both outer loci and differs only at the middle locus.

**Order as a minimum-crossover solution.** The correct order is the one that explains the data with the fewest crossovers. If the wrong gene were treated as the middle one, the rare DCO classes would appear to require only one crossover while the much more common single-crossover classes would appear to require two, which is implausible.

### Worked Example 1: Order, Distances, and Interference

A *Drosophila* trihybrid female heterozygous at three X-linked loci, crossveinless (*cv*), cut (*ct*), and vermilion (*v*), is testcrossed to a triple recessive male. The data below are hypothetical, though the intervals approximate classical map positions (*cv* about 13.7, *ct* about 20.0, *v* about 33.0 cM). The symbol $+$ denotes the wild-type allele. The order of loci in the table is arbitrary (not the map order), and a total of 2,000 progeny are scored.

**Raw data:**

| Phenotype (*cv ct v*) | Count |
| --- | --- |
| $+\;+\;v$ | 128 |
| $cv\;ct\;v$ | 804 |
| $+\;ct\;+$ | 4 |
| $cv\;+\;+$ | 60 |
| $+\;+\;+$ | 820 |
| $cv\;ct\;+$ | 122 |
| $cv\;+\;v$ | 6 |
| $+\;ct\;v$ | 56 |

**Step 1: Classify.** The two largest classes, $+\,+\,+$ (820) and $cv\,ct\,v$ (804), are parental. The two smallest, $+\,ct\,+$ (4) and $cv\,+\,v$ (6), are double crossovers.

**Step 2: Find the middle gene.** The class $+\,ct\,+$ differs from the parental $+\,+\,+$ only at *ct*. The class $cv\,+\,v$ differs from the parental $cv\,ct\,v$ only at *ct*. Therefore *ct* is the middle gene, and the order is *cv*–*ct*–*v* (equivalently *v*–*ct*–*cv*, since orientation relative to the chromosome ends needs an outside reference).

**Step 3: Phase.** The heterozygote was $+\,+\,+/cv\,ct\,v$ (all alleles in coupling).

**Step 4: Assign every class.**

| Class | Count | Derived by | Interval of crossover |
| --- | --- | --- | --- |
| $+\;+\;+$ | 820 | No crossover | None |
| $cv\;ct\;v$ | 804 | No crossover | None |
| $cv\;+\;+$ | 60 | Single crossover | 1 (*cv*–*ct*) |
| $+\;ct\;v$ | 56 | Single crossover | 1 (*cv*–*ct*) |
| $+\;+\;v$ | 128 | Single crossover | 2 (*ct*–*v*) |
| $cv\;ct\;+$ | 122 | Single crossover | 2 (*ct*–*v*) |
| $cv\;+\;v$ | 6 | Double crossover | Both |
| $+\;ct\;+$ | 4 | Double crossover | Both |

The total is $820 + 804 + 60 + 56 + 128 + 122 + 6 + 4 = 2000$.

**Step 5: Interval distances.** Each interval's recombinants include both double crossover classes, since each double crossover contains one exchange in each interval.

$$r_{cv\text{-}ct} = \frac{60 + 56 + 6 + 4}{2000} = \frac{126}{2000} = 0.063 = 6.3\ \text{cM}$$



$$r_{ct\text{-}v} = \frac{128 + 122 + 6 + 4}{2000} = \frac{260}{2000} = 0.130 = 13.0\ \text{cM}$$

**Step 6: Outer distance.** The map distance between *cv* and *v* is the sum of the two intervals:

$$d_{cv\text{-}v} = 6.3 + 13.0 = 19.3\ \text{cM}$$

A naive two-point count of recombinants for *cv* and *v* alone, ignoring DCO, gives $\frac{60+56+128+122}{2000} = 0.183$, or 18.3 cM. The correction formula reconciles the two figures:

$$r_{outer} = 0.063 + 0.130 - 2(0.005) = 0.183$$

**Step 7: Coincidence and interference.**

$$f_{DCO,\ expected} = 0.063 \times 0.130 = 0.00819 \quad\Rightarrow\quad 0.00819 \times 2000 = 16.4\ \text{expected DCO}$$



$$\text{CoC} = \frac{10}{16.4} \approx 0.61 \qquad I = 1 - 0.61 = 0.39$$

About 39% of the expected double crossovers were not observed, which indicates positive interference.

**Step 8: Statistical checks.**

*Test for linkage.* Under independent assortment all eight classes would have an expected count of $2000/8 = 250$.

$$\chi^2 = \sum\frac{(O-250)^2}{250} = \frac{856{,}872}{250} \approx 3427.5, \quad df = 7$$

The critical value at $\alpha = 0.05$ with 7 degrees of freedom is 14.07, so independent assortment is rejected decisively.

*Test of interference.* Compare 10 observed double crossovers with the 16.38 expected from independence, using two categories (DCO and non-DCO):

$$\chi^2 = \frac{(10 - 16.38)^2}{16.38} + \frac{(1990 - 1983.62)^2}{1983.62} \approx 2.485 + 0.021 = 2.51, \quad df = 1$$

The critical value is 3.84, so the departure from CoC = 1 is **not statistically significant** in this dataset. Interference estimates rest on very few double crossover events and are imprecise unless the progeny number is large.

*Standard errors.* The standard error of a recombination fraction is approximately:

$$SE(r) = \sqrt{\frac{r(1-r)}{N}}$$

For *cv*–*ct*: $\sqrt{0.063 \times 0.937/2000} = 0.0054$, or 0.54 cM. For *ct*–*v*: $\sqrt{0.130 \times 0.870/2000} = 0.0075$, or 0.75 cM.

**Final map:**

```mermaid
flowchart LR
    A["cv"] -- "6.3 cM" --> B["ct"]
    B -- "13.0 cM" --> C["v"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 356" width="700" height="356" role="img" aria-label="Chromosome types recovered from a three-point testcross with loci cv, ct, and v">
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Three-point testcross gamete classes (svg_diagram)</text>
<text x="350" y="40" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Open box = segment from the + + + chromosome; shaded box = segment from the cv ct v chromosome</text>
<text x="330" y="58" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">region 1</text>
<text x="470" y="58" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">region 2</text>
<text x="260" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-style="italic" fill="currentColor">cv</text>
<text x="400" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-style="italic" fill="currentColor">ct</text>
<text x="540" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-style="italic" fill="currentColor">v</text>
<text x="625" y="76" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Count</text>

<text x="20" y="100" font-family="sans-serif" font-size="12" fill="currentColor">+ + + parental</text>

<rect x="190" y="84" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<rect x="330" y="84" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<rect x="470" y="84" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="625" y="100" font-family="sans-serif" font-size="12" fill="currentColor">820</text>

<text x="20" y="130" font-family="sans-serif" font-size="12" fill="currentColor">cv ct v parental</text>

<rect x="190" y="114" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<rect x="330" y="114" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<rect x="470" y="114" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<text x="625" y="130" font-family="sans-serif" font-size="12" fill="currentColor">804</text>

<text x="20" y="160" font-family="sans-serif" font-size="12" fill="currentColor">cv + + single, region 1</text>

<rect x="190" y="144" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<rect x="330" y="144" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<rect x="470" y="144" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="625" y="160" font-family="sans-serif" font-size="12" fill="currentColor">60</text>

<text x="20" y="190" font-family="sans-serif" font-size="12" fill="currentColor">+ ct v single, region 1</text>

<rect x="190" y="174" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<rect x="330" y="174" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<rect x="470" y="174" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<text x="625" y="190" font-family="sans-serif" font-size="12" fill="currentColor">56</text>

<text x="20" y="220" font-family="sans-serif" font-size="12" fill="currentColor">+ + v single, region 2</text>

<rect x="190" y="204" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<rect x="330" y="204" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<rect x="470" y="204" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<text x="625" y="220" font-family="sans-serif" font-size="12" fill="currentColor">128</text>

<text x="20" y="250" font-family="sans-serif" font-size="12" fill="currentColor">cv ct + single, region 2</text>

<rect x="190" y="234" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<rect x="330" y="234" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<rect x="470" y="234" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="625" y="250" font-family="sans-serif" font-size="12" fill="currentColor">122</text>

<text x="20" y="280" font-family="sans-serif" font-size="12" fill="currentColor">cv + v double</text>

<rect x="190" y="264" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<rect x="330" y="264" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<rect x="470" y="264" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<text x="625" y="280" font-family="sans-serif" font-size="12" fill="currentColor">6</text>

<text x="20" y="310" font-family="sans-serif" font-size="12" fill="currentColor">+ ct + double</text>

<rect x="190" y="294" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<rect x="330" y="294" width="140" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<rect x="470" y="294" width="140" height="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="625" y="310" font-family="sans-serif" font-size="12" fill="currentColor">4</text>

<text x="350" y="342" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Region 1 lies between cv and ct; region 2 lies between ct and v. A double crossover swaps only the middle segment.</text>

</svg>

### Worked Example 2: Mixed-Phase Heterozygote

Not every trihybrid carries all dominant alleles on one homolog. Consider a testcross of a heterozygous female to a triple recessive, scoring dominant-phenotype symbols with capital letters ($A$ dominant, $a$ recessive; likewise $B$ and $C$). Hypothetical data from 1,000 progeny are listed with loci in the arbitrary order $A\,B\,C$:

| Phenotype ($A\,B\,C$ listing) | Count |
| --- | --- |
| $A\;b\;c$ | 40 |
| $a\;B\;C$ | 35 |
| $A\;B\;c$ | 410 |
| $a\;b\;C$ | 395 |
| $A\;B\;C$ | 3 |
| $a\;b\;c$ | 2 |
| $A\;b\;C$ | 60 |
| $a\;B\;c$ | 55 |

**Step 1: Classify.** Parental classes are $A\,B\,c$ (410) and $a\,b\,C$ (395). Double crossovers are $A\,B\,C$ (3) and $a\,b\,c$ (2).

**Step 2: Middle gene.** $A\,B\,C$ differs from the parental $A\,B\,c$ only at the $C$ locus, and $a\,b\,c$ differs from $a\,b\,C$ only at $C$. Thus $C$ is the middle gene and the order is $A$–$C$–$B$.

**Step 3: Phase.** Rewriting the parental chromosomes in map order gives $A\,c\,B$ and $a\,C\,b$. The heterozygote was therefore $A\,c\,B\,/\,a\,C\,b$. The parental classes are not "all dominant" and "all recessive," which is why the data are identified by class size and not by phenotype.

**Step 4: Single crossovers.** A crossover between $A$ and $C$ produces $A\,C\,b$ and $a\,c\,B$, which are written in the listing order as $A\,b\,C$ (60) and $a\,B\,c$ (55). A crossover between $C$ and $B$ produces $A\,c\,b$ and $a\,C\,B$, written as $A\,b\,c$ (40) and $a\,B\,C$ (35).

**Step 5: Distances.**

$$r_{A\text{-}C} = \frac{60 + 55 + 3 + 2}{1000} = 0.120 = 12.0\ \text{cM}$$



$$r_{C\text{-}B} = \frac{40 + 35 + 3 + 2}{1000} = 0.080 = 8.0\ \text{cM}$$

The total $A$–$B$ distance is 20.0 cM. A direct two-point count for $A$ and $B$ gives $(60+55+40+35)/1000 = 0.190$, which matches $0.12 + 0.08 - 2(0.005) = 0.190$.

**Step 6: Interference.** Expected DCO is $0.12 \times 0.08 \times 1000 = 9.6$ and observed is 5.

$$\text{CoC} = \frac{5}{9.6} \approx 0.52 \qquad I \approx 0.48$$

### Interference and Coincidence

Crossovers are not placed independently along a chromosome. A crossover at one position usually reduces the probability of another nearby. This is **positive interference**.

| Quantity | Formula | Interpretation |
| --- | --- | --- |
| Expected DCO frequency | $r_1 \times r_2$ | Frequency if the two intervals recombine independently |
| Coefficient of coincidence | $\text{CoC} = \dfrac{\text{observed DCO frequency}}{r_1 r_2}$ | 1 = independence; below 1 = fewer DCO than expected |
| Interference | $I = 1 - \text{CoC}$ | 0 = none; 1 = complete; negative = excess DCO |

**Behavior of interference:**

- Interference is typically strongest for adjacent intervals that are short, and it weakens progressively with increasing distance, often becoming negligible for intervals separated by several tens of cM. The exact scale differs among species, chromosomes, and sexes [approximate; varies by organism].
- Interference is a regional property of crossover placement. In many eukaryotes, the interference-sensitive crossover pathway (class I, involving ZMM proteins) accounts for most crossovers, and a second pathway (class II) is largely interference-independent. The proportion of each differs among species.
- **Negative interference** ($\text{CoC} > 1$) is observed in some systems, such as bacteriophage crosses and some fungal data over very short intervals, and also occurs by sampling error with small counts. Proposed contributions include gene conversion tracts and local recombination clustering [Inference].
- Interference changes the relationship between map distance and recombination fraction, which is why different mapping functions assume different coincidence values: Haldane's function assumes $\text{CoC} = 1$ (no interference), whereas Kosambi's assumes that coincidence increases linearly with distance ($\text{CoC} = 2r$).

### Mapping Functions Applied to Three-Point Data

Recombination fractions from short intervals approximate map distance. Where intervals are longer, undetected multiple crossovers within a single interval cause underestimation, and a mapping function converts recombination fraction $r$ to map distance $d$ in Morgans.

$$\text{Haldane: } d = -\frac{1}{2}\ln(1 - 2r) \qquad \text{Kosambi: } d = \frac{1}{4}\ln\frac{1 + 2r}{1 - 2r}$$

**Example:** Apply each function to the intervals of Worked Example 1.

| Interval | Observed $r$ | Haldane (cM) | Kosambi (cM) |
| --- | --- | --- | --- |
| *cv*–*ct* | 0.063 | 6.7 | 6.3 |
| *ct*–*v* | 0.130 | 15.1 | 13.3 |
| Total *cv*–*v* | n/a | 21.8 | 19.6 |

The functions agree closely for small $r$ and diverge as $r$ increases. When both intervals are measured directly in the three-point cross and the DCO classes are included, the simple sum of 19.3 cM already corrects for double crossovers *between* the outer markers. A mapping function additionally corrects for multiple exchanges *within* each interval.

### Variations and Special Cases

| Situation | Consequence | Approach |
| --- | --- | --- |
| All three loci unlinked | Eight equal classes (12.5% each) | No map is possible |
| Two linked loci, one independent | Four large and four small classes in equal pairs; no DCO tier | Analyze the linked pair as a two-point cross |
| Very tight linkage or too few progeny | A DCO class may be absent or fewer than a handful | Order cannot be read from DCO; use more progeny or an extra marker |
| Heterochiasmy | Recombination is absent in the heterogametic sex of *Drosophila* males and *Bombyx* (silkworm) females | Use the heterozygous parent of the recombining sex |
| X-linked loci in *Drosophila* | Daughters receive the tester X from the father, so both sexes show the maternal gamete | Score all progeny, or only sons |
| Unequal viability of genotypes | Class frequencies distorted | Correct for lethality or choose other markers |
| F2 or selfed families (as in maize) | Both parents' gametes contribute | Use backcross-equivalent classes or likelihood methods |
| Haploid organisms (random spores) | Progeny are direct meiotic products | Same analysis as a testcross, with no tester needed |
| Fungal tetrads with three markers | Four meiotic products stay together | Also distinguishes two-, three-, and four-strand double exchanges |
| Orientation of the map | The order is determined, but which end is which is not | Add a marker with a known position, such as the centromere |

When many markers are available, pairwise and three-point logic generalizes to **multipoint analysis**, in which software (for example, MapMaker, JoinMap, or R/qtl) computes likelihoods over all possible orders and recombination patterns. Software behavior and default settings vary between versions and implementations.

### Computational Examples

#### Automated Three-Point Analysis

**Example**

```python
import math

def analyze_three_point(counts, loci):
    """
    counts: dict mapping a 3-character string of 0/1 (0 = wild-type allele,
            1 = mutant allele, in the order of `loci`) to progeny count.
    loci:   tuple of the three locus names in the order used in the keys.
    """
    total = sum(counts.values())
    ranked = sorted(counts, key=counts.get, reverse=True)
    parental = ranked[:2]
    dco = ranked[-2:]

    # Middle locus: the one at which a DCO class differs from its closest parental class
    d = dco[0]
    p = min(parental, key=lambda x: sum(a != b for a, b in zip(x, d)))
    diff = [i for i in range(3) if p[i] != d[i]]
    assert len(diff) == 1, "DCO class should differ from a parental class at one locus"
    mid = diff[0]
    ends = [i for i in range(3) if i != mid]
    seq = [ends[0], mid, ends[1]]
    order = tuple(loci[i] for i in seq)

    # Count crossovers in each interval relative to the parental chromosomes
    n1 = n2 = n12 = 0
    for genotype, n in counts.items():
        src = [0 if genotype[i] == parental[0][i] else 1 for i in range(3)]
        s = [src[i] for i in seq]
        c1 = s[0] != s[1]
        c2 = s[1] != s[2]
        n1 += n if c1 else 0
        n2 += n if c2 else 0
        n12 += n if (c1 and c2) else 0

    r1, r2, f_dco = n1 / total, n2 / total, n12 / total
    expected = r1 * r2
    coc = f_dco / expected
    se = lambda r: math.sqrt(r * (1 - r) / total)

    print(f"Gene order: {order[0]} - {order[1]} - {order[2]}")
    print(f"Interval {order[0]}-{order[1]}: {r1 * 100:.1f} cM ({n1} recombinants, SE {se(r1) * 100:.2f} cM)")
    print(f"Interval {order[1]}-{order[2]}: {r2 * 100:.1f} cM ({n2} recombinants, SE {se(r2) * 100:.2f} cM)")
    print(f"Two-point RF {order[0]}-{order[2]}: {(r1 + r2 - 2 * f_dco) * 100:.1f} cM")
    print(f"Map distance {order[0]}-{order[2]} (sum of intervals): {(r1 + r2) * 100:.1f} cM")
    print(f"Observed DCO: {n12}; expected: {expected * total:.1f}")
    print(f"Coefficient of coincidence: {coc:.3f}")
    print(f"Interference: {1 - coc:.3f}")

data = {
    "000": 820,  # + + +
    "111": 804,  # cv ct v
    "100": 60,   # cv + +
    "011": 56,   # + ct v
    "001": 128,  # + + v
    "110": 122,  # cv ct +
    "101": 6,    # cv + v
    "010": 4,    # + ct +
}
analyze_three_point(data, ("cv", "ct", "v"))
```

**Output**



```
Gene order: cv - ct - v
Interval cv-ct: 6.3 cM (126 recombinants, SE 0.54 cM)
Interval ct-v: 13.0 cM (260 recombinants, SE 0.75 cM)
Two-point RF cv-v: 18.3 cM
Map distance cv-v (sum of intervals): 19.3 cM
Observed DCO: 10; expected: 16.4
Coefficient of coincidence: 0.611
Interference: 0.389
```

The program is deterministic. It assumes that the two largest classes are parental and the two smallest are double crossovers, so it can misassign classes when counts are very small, when negative interference produces unexpectedly large DCO classes, or when viability differences distort frequencies.

#### Predicting Expected Progeny Before a Cross

**Example**

```python
def predict_three_point(r1, r2, coincidence, n):
    dco = coincidence * r1 * r2
    sco1 = r1 - dco
    sco2 = r2 - dco
    parental = 1 - (sco1 + sco2 + dco)
    classes = {
        "parental (each of 2 classes)": parental / 2,
        "single crossover, interval 1 (each of 2)": sco1 / 2,
        "single crossover, interval 2 (each of 2)": sco2 / 2,
        "double crossover (each of 2)": dco / 2,
    }
    for name, freq in classes.items():
        print(f"{name:<45} {freq:.4f}  ~{freq * n:.0f} progeny")

predict_three_point(0.10, 0.20, 0.6, 1000)
```

**Output**



```
parental (each of 2 classes)                  0.3560  ~356 progeny
single crossover, interval 1 (each of 2)      0.0440  ~44 progeny
single crossover, interval 2 (each of 2)      0.0940  ~94 progeny
double crossover (each of 2)                  0.0060  ~6 progeny
```

Expected values are deterministic, but actual progeny counts fluctuate around them because of sampling.

### Common Pitfalls

- Choosing the middle gene by looking at the largest single-crossover class. The middle gene is revealed by the **rarest** classes (double crossovers).
- Omitting the double crossovers when computing the recombination fraction of each interval. Both DCO classes must be added to **both** intervals.
- Assuming the parental classes are "all dominant" and "all recessive." In a mixed-phase heterozygote the parental classes carry some dominant and some recessive alleles.
- Writing the data in an arbitrary locus order and treating the table order as the map order.
- Treating a tiny DCO count as strong evidence of interference. With fewer than about 10 to 20 double crossovers, the estimate of coincidence is very imprecise.
- Forgetting that double crossovers within a single interval remain undetected, so very long intervals still need a mapping function.
- Ignoring unequal viability. Classes with lower survival look like crossover classes.
- Using a male *Drosophila* trihybrid as the recombining parent. Male flies do not undergo meiotic crossing over.
- Applying the three-point procedure when one locus is unlinked. In that case there is no double-crossover tier, and the classes appear in equal pairs.
- Reporting the gene order without noting that orientation relative to the chromosome ends is undetermined without an extra marker.
- Mixing up coincidence and interference: $I = 1 - \text{CoC}$.

### Practice Problems

1. **Middle gene and phase.** In a testcross, the parental classes are $A\,B\,c$ and $a\,b\,C$, and the rarest classes are $A\,b\,C$ and $a\,B\,c$. Which gene is in the middle, and what was the phase of the heterozygote?

   *Solution:* $A\,b\,C$ differs from the parental $a\,b\,C$ only at $A$, and $a\,B\,c$ differs from the parental $A\,B\,c$ only at $A$, so $A$ is the middle gene and the order is $B$–$A$–$C$ (or $C$–$A$–$B$). Writing the parental chromosomes in map order gives $B\,A\,c$ and $b\,a\,C$, so the heterozygote was $B\,A\,c\,/\,b\,a\,C$.
2. **Full analysis.** A trihybrid for loci $w$, $x$, and $y$ is testcrossed and 2,000 progeny are scored (phenotypes in listing order $w\,x\,y$, with $+$ for wild type): $+\,+\,+$ 770, $w\,x\,y$ 742, $+\,x\,+$ 97, $w\,+\,y$ 91, $w\,x\,+$ 150, $+\,+\,y$ 138, $w\,+\,+$ 7, $+\,x\,y$ 5. Determine the order, distances, and interference.

   *Solution:* Parental classes are $+\,+\,+$ and $w\,x\,y$. The rarest classes, $w\,+\,+$ and $+\,x\,y$, are double crossovers. $w\,+\,+$ differs from the parental $+\,+\,+$ only at $w$, so $w$ is the middle gene and the order is $x$–$w$–$y$. The heterozygote was $+\,+\,+/x\,w\,y$ (all coupling). The classes $+\,x\,+$ and $w\,+\,y$ are single crossovers between $x$ and $w$. The classes $w\,x\,+$ and $+\,+\,y$ are single crossovers between $w$ and $y$. Interval $x$–$w$: $(97 + 91 + 7 + 5)/2000 = 200/2000 = 10.0$ cM. Interval $w$–$y$: $(150 + 138 + 7 + 5)/2000 = 300/2000 = 15.0$ cM. Total $x$–$y$ = 25.0 cM. Expected DCO = $0.10 \times 0.15 \times 2000 = 30$, observed 12, so $\text{CoC} = 12/30 = 0.40$ and $I = 0.60$.
3. **Predict progeny.** Loci $D$, $E$, $F$ lie in that order, with $D$–$E$ = 12 cM and $E$–$F$ = 8 cM, and the coefficient of coincidence is 0.5. A heterozygote $D\,E\,F/d\,e\,f$ is testcrossed and 5,000 progeny are scored. Predict the class sizes.

   *Solution:* Expected DCO frequency without interference is $0.12 \times 0.08 = 0.0096$, so with $\text{CoC} = 0.5$ the DCO frequency is 0.0048 (24 progeny, 12 per class: $D\,e\,F$ and $d\,E\,f$). Single crossovers in $D$–$E$: $0.12 - 0.0048 = 0.1152$ (576 progeny, 288 each of $D\,e\,f$ and $d\,E\,F$). Single crossovers in $E$–$F$: $0.08 - 0.0048 = 0.0752$ (376 progeny, 188 each of $D\,E\,f$ and $d\,e\,F$). Parental: $1 - 0.1952 = 0.8048$ (4,024 progeny, 2,012 each of $D\,E\,F$ and $d\,e\,f$). The classes sum to 5,000.
4. **Unlinked third gene.** A testcross of an $A\,a\,B\,b\,C\,c$ trihybrid gives $A\,B\,C$ 195, $A\,B\,c$ 205, $a\,b\,C$ 198, $a\,b\,c$ 202, $A\,b\,C$ 52, $A\,b\,c$ 48, $a\,B\,C$ 50, $a\,B\,c$ 50. What is the linkage relationship?

   *Solution:* The classes fall into equal pairs differing only at $C$ (for example, 195 versus 205), consistent with a 1:1 split by an independent locus. Pooled over $C$: $AB$ = 400, $ab$ = 400, $Ab$ = 100, $aB$ = 100. So $A$ and $B$ are linked in coupling ($AB/ab$) with $r = 200/1000 = 0.20$, or 20 cM, and $C$ assorts independently of both.
5. **Effect of omitting double crossovers.** A student computes the intervals of Worked Example 1 using only the single-crossover classes. What values result, and what is the error?

   *Solution:* For *cv*–*ct*, $116/2000 = 5.8$ cM instead of 6.3 cM. For *ct*–*v*, $250/2000 = 12.5$ cM instead of 13.0 cM. Each interval is underestimated by $10/2000 = 0.5$ cM because the 10 double crossovers contain an exchange in each interval.
6. **Interpreting coincidence.** A three-point cross gives $\text{CoC} = 1.4$. What is the interference, and how should it be interpreted?

   *Solution:* $I = 1 - 1.4 = -0.4$, which is negative interference: 40% more double crossovers than expected from independent intervals. It could reflect a genuine feature of the organism or interval, or it could arise from a small number of double crossovers, scoring errors, or viability differences, so the counts should be checked before drawing conclusions.
7. **Sample size.** How many testcross progeny are needed to estimate a recombination fraction of about 0.10 with a standard error of 0.25 cM?

   *Solution:* A standard error of 0.25 cM is 0.0025. From $SE = \sqrt{r(1-r)/N}$, $N = r(1-r)/SE^2 = (0.10 \times 0.90)/(0.0025)^2 = 0.09/0.00000625 = 14{,}400$ progeny.

**Key Points**

- A three-point testcross uses a trihybrid and a triple homozygous recessive tester so that each progeny phenotype reveals one gamete from the heterozygote.
- The eight progeny classes fall into four reciprocal pairs: parental (most frequent), two single-crossover pairs, and double crossovers (rarest).
- The middle gene is the locus at which a double crossover class differs from the parental class it resembles.
- Each interval's recombination frequency includes its single crossovers plus both double-crossover classes.
- The parental classes identify the phase of the heterozygote once the gene order is known.
- The outer-marker recombination fraction equals $r_1 + r_2 - 2f_{DCO}$, which explains why two-point crosses underestimate long distances.
- Coefficient of coincidence is observed over expected double crossovers, and interference is $1 - \text{CoC}$.
- Interference estimates are statistically weak unless many double crossovers are recovered.
- Class-size patterns distinguish independent assortment (eight equal classes), partial linkage (equal pairs), and full linkage of three loci.
- Mapping functions such as Haldane's and Kosambi's correct for undetected multiple exchanges within longer intervals.

**Conclusion**

The three-point testcross is the standard classical approach for ordering genes and measuring map distances because a single cross produces the order, the two intervals, the phase, and an interference estimate from one set of counts. Its power comes from converting otherwise hidden double crossovers into recognizable rare classes. Careful classification of parental, single-crossover, and double-crossover classes, together with attention to sample size, viability, and statistical uncertainty, allows reliable maps. The same logic extends to multipoint mapping software used for modern genome-wide maps.

**Related Topics**

- Gene linkage and linkage groups
- Recombination frequency and genetic maps
- Interference, coincidence, and mapping functions (Haldane, Kosambi)
- Tetrad analysis and three-point mapping in fungi
- Crossing over, chiasmata, and the molecular basis of meiotic recombination
- Multipoint linkage mapping and likelihood methods
- LOD scores and linkage analysis in humans
- Chromosomal inversions, translocations, and balancer chromosomes
- Quantitative trait locus (QTL) mapping
- Linkage disequilibrium and fine mapping