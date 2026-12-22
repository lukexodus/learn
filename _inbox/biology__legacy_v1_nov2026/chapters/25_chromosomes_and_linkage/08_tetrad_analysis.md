## Tetrad Analysis


### Overview and Definitions

**Tetrad analysis** is a genetic mapping and segregation-analysis method applied to organisms in which the four haploid products of a single meiosis remain together as a group and can be recovered and genotyped individually. Because each tetrad is the complete output of one meiotic event, the method reveals crossover events directly rather than inferring them from population frequencies.

- **Tetrad:** The four haploid cells (spores) produced by one meiosis. In genetics of fungi and algae, this usually refers to the four spores of one ascus or the four cells of one meiotic product group. Not to be confused with the **bivalent** (also called a tetrad in cytology), the four-chromatid structure of paired homologs in prophase I.
- **Ascus (plural asci):** The sac-like structure in ascomycete fungi that holds the meiotic products.
- **Ascospore:** A spore formed within an ascus.
- **Unordered tetrad:** A tetrad in which the physical arrangement of the spores carries no information about meiotic divisions (for example, *Saccharomyces cerevisiae*, whose spores are in a tetrahedral arrangement).
- **Ordered (linear) tetrad:** A tetrad in which spores are arranged in a line that preserves the order of the meiotic and postmeiotic divisions (for example, *Neurospora crassa*, *Sordaria*, and *Aspergillus nidulans*, after a mitosis, which gives an octad).
- **Octad:** An ordered group of eight spores formed when the four meiotic products undergo one postmeiotic mitosis, as in *Neurospora*. Each adjacent pair of spores is genetically identical.
- **Parental ditype (PD):** A tetrad with two kinds of spores, both parental combinations.
- **Nonparental ditype (NPD):** A tetrad with two kinds of spores, both recombinant combinations.
- **Tetratype (T):** A tetrad with four kinds of spores: two parental and two recombinant.
- **First-division segregation (FDS or MI pattern):** Alleles of a gene separate at the first meiotic division because no crossover occurred between the gene and its centromere.
- **Second-division segregation (SDS or MII pattern):** Alleles separate at the second meiotic division because a crossover between the gene and the centromere placed the two alleles on sister chromatids of the same homolog.
- **Gene conversion:** Non-reciprocal transfer of genetic information, seen as a non-Mendelian ratio such as 3:1 or 5:3 in a tetrad or octad.
- **Linear-order tetrad analysis versus random-spore analysis:** In random-spore analysis, spores from many asci are mixed and scored without tetrad identity, which gives population-like data but loses crossover-class information.

### Historical Background

| Year | Contributor | Contribution |
| --- | --- | --- |
| 1920s | Blakeslee; Dodge | Early genetic study of fungal meiosis, including *Neurospora* life cycle |
| 1927 | Lindegren (and Dodge) | Observed first-division and second-division segregation in *Neurospora* asci |
| 1932 | Lindegren | Used tetrad data to demonstrate crossing over in *Neurospora* |
| 1936 | Lindegren | Developed methods for analysis of yeast tetrads |
| 1930s | Beadle and Tatum | Used *Neurospora* in the one-gene-one-enzyme work, establishing it as a genetic model |
| 1949 | Mitchell | Described aberrant ratios (later recognized as gene conversion) in *Neurospora* |
| 1958 | Emerson | Studied aberrant segregation and proposed interpretation in terms of heteroduplex DNA |
| 1964 | Holliday | Proposed a recombination model based on heteroduplex DNA and branch migration |
| 1964 | Whitehouse and Hastings | Proposed a related model for gene conversion |
| 1969 | Perkins | Derived a correction formula for map distance from tetrad data |
| 1983 | Szostak, Orr-Weaver, Rothstein, and Stahl | Proposed the double-strand break repair model of meiotic recombination |
| 1990s onward | Multiple groups | Used yeast tetrads and spore-based genomic approaches to map recombination hotspots (SPO11 breaks) |

### Organisms Used for Tetrad Analysis

| Organism | Spores per ascus | Arrangement | Notes |
| --- | --- | --- | --- |
| *Saccharomyces cerevisiae* (budding yeast) | 4 | Unordered | Haploid and diploid stages stable; extensive genetic tools; spore dissection by micromanipulation |
| *Schizosaccharomyces pombe* (fission yeast) | 4 | Unordered | Similar use; haploid-dominant life cycle |
| *Neurospora crassa* | 8 (4 pairs) | Ordered | Linear octad lets one identify MI and MII patterns |
| *Sordaria macrospora*, *Sordaria fimicola* | 8 | Ordered | Visible spore-color mutants allow scoring without dissection |
| *Aspergillus nidulans* | 8 (not ordered) | Unordered | Homothallic; used mainly for mitotic recombination studies |
| *Podospora anserina* | 4 (dikaryotic spores) | Ordered | Spores often contain two nuclei, which gives a different pattern |
| *Chlamydomonas reinhardtii* (green alga) | 4 | Unordered | Zygote undergoes meiosis to produce four zoospores |
| *Arabidopsis thaliana* *quartet* mutants | 4 pollen grains | Held together | Mutation in *QRT* genes keeps pollen products of a meiosis stuck together |
| Maize, *Zea mays* | 4 (limited) | Not routinely used | Occasionally used in specialized stocks |

### Life Cycle of Ascomycete Fungi (Yeast and *Neurospora*)

The haploid phase dominates in these fungi, so a cross between two haploid strains produces a transient diploid, which undergoes meiosis immediately to produce haploid spores.

```mermaid
flowchart TD
    A["Haploid strain 1 (mating type a)"] --> C["Cell fusion and nuclear fusion"]
    B["Haploid strain 2 (mating type alpha)"] --> C
    C --> D["Transient diploid zygote"]
    D --> E["Meiosis I and meiosis II"]
    E --> F["Four haploid meiotic products in an ascus (tetrad)"]
    F --> G["Neurospora: one postmeiotic mitosis gives eight spores (octad)"]
    F --> H["Yeast: four spores, dissected and germinated individually"]
    G --> I["Spores germinate: haploid colonies"]
    H --> I
    I --> J["Score genotype of each spore by phenotype or marker"]
```

**Practical advantages over testcrosses:**

- All four products of one meiosis are recovered, so no gamete is lost.
- No tester strain is needed, because haploid spores express their genotype directly. Dominance and recessiveness do not mask the data.
- Each tetrad is a separate meiosis, so single, double, three-strand, and four-strand exchanges can be distinguished.
- Linkage is detected from the ratio of PD to NPD, which does not depend on map assumptions.
- The centromere can be treated as a genetic marker, which is possible with ordered tetrads.

### Segregation of a Single Gene

Consider a cross between a strain carrying allele $A$ and a strain carrying allele $a$. The diploid zygote is $A/a$, and meiosis produces four spores.

**Normal Mendelian segregation** gives 2 $A$ : 2 $a$ in every tetrad (a 1:1 ratio among all spores in a population). Tetrads showing 3:1 or 1:3 (or 5:3 and 3:5 in octads) are a sign of gene conversion, and all-one-allele tetrads (4:0) are rare.

#### Ordered Tetrads: MI and MII Patterns

In *Neurospora*, the eight spores in an ascus are arranged in the order of the nuclear divisions, so the pattern reveals when the alleles separated.

| Pattern | Spore order (positions 1-8, top to bottom) | Meaning |
| --- | --- | --- |
| First-division segregation (MI) | $AAAAaaaa$ or $aaaaAAAA$ | No crossover between the gene and the centromere |
| Second-division segregation (MII), type 1 | $AAaaAAaa$ | Crossover between the gene and the centromere |
| MII, type 2 | $AAaaaaAA$ | Crossover between the gene and the centromere |
| MII, type 3 | $aaAAAAaa$ | Crossover between the gene and the centromere |
| MII, type 4 | $aaAAaaAA$ | Crossover between the gene and the centromere |

All four MII types are products of one crossover, differing only in the orientation of the chromosomes on the metaphase I and II spindles.

```mermaid
flowchart TD
    A["Heterozygote A/a: replicated chromosomes, meiosis I"] --> B{"Crossover between gene and centromere?"}
    B -- "No" --> C["Alleles on separate homologs: separate at meiosis I"]
    B -- "Yes" --> D["Each homolog has one A and one a chromatid: alleles still together after meiosis I"]
    C --> E["Meiosis II, then postmeiotic mitosis: 4 A spores then 4 a spores (MI pattern)"]
    D --> F["Meiosis II separates A from a: alternating blocks (MII patterns)"]
```

#### Gene–Centromere Distance

A crossover between the gene and the centromere produces an MII pattern, but only two of the four chromatids are exchanged, so only half of the spores in an MII ascus are recombinant relative to the centromere. Therefore:

$$d_{\text{gene-centromere}}\ (\text{cM}) = \frac{1}{2} \times \frac{\text{number of MII asci}}{\text{total asci}} \times 100$$

**Example:** Among 300 asci scored, 36 show an MII pattern.

$$\%\text{MII} = \frac{36}{300} = 12\% \quad\Rightarrow\quad d = \frac{12}{2} = 6\ \text{cM}$$

**Maximum value.** If a crossover occurred between the gene and the centromere in every meiosis, 100% of asci would be MII, giving $d = 50$ cM. For genes far from the centromere, the MII frequency approaches about $2/3$ (66.7%) because multiple crossovers randomize the patterns, giving an apparent maximum near 33 cM when the formula is applied naively. Mapping functions or multi-point correction should be used for large distances.

**Example of the plateau:** An unlinked-to-centromere gene gives about two-thirds MII asci and one-third MI asci, which corresponds to a calculated 33 cM. This is a ceiling of the method and not an actual distance.

### Segregation of Two Genes: Tetrad Classes

Consider a cross $AB \times ab$ in which the two genes are on the same or different chromosomes. Three tetrad types are possible among unordered tetrads.

| Tetrad type | Spore genotypes | Reading |
| --- | --- | --- |
| Parental ditype (PD) | 2 $AB$ : 2 $ab$ | Only parental combinations |
| Nonparental ditype (NPD) | 2 $Ab$ : 2 $aB$ | Only recombinant combinations |
| Tetratype (T) | 1 $AB$ : 1 $Ab$ : 1 $aB$ : 1 $ab$ | Two parental and two recombinant |

#### Test for Linkage

If the genes are on **different chromosomes** (unlinked, and each assorts independently, without a crossover between either gene and its centromere), the two possible ditype arrangements are equally likely:

$$PD = NPD$$

If the genes are **linked**, parental combinations are favored:

$$PD > NPD$$

This test is robust because it does not depend on gene order, distance, or crossover models. A related quantity is that if the genes are unlinked and both are far from their centromeres, the tetrad frequencies approach $PD : NPD : T = 1 : 1 : 4$.

**Case summary**

| Situation | Expected tetrad ratio | Condition |
| --- | --- | --- |
| Unlinked, both genes close to centromeres (no crossover with centromere) | $PD = NPD$, $T \approx 0$ | Both segregate in the first division |
| Unlinked, one or both far from centromere | $PD = NPD$, $T > 0$ | Crossovers between a gene and its centromere produce tetratypes |
| Unlinked, both very far from centromeres | $PD : NPD : T \approx 1 : 1 : 4$ | Maximum tetratype frequency, $T = 2/3$ |
| Linked | $PD > NPD$ | Parental arrangement favored |
| Tightly linked | $PD \gg NPD$, $T$ small | Few crossovers between the genes |

A chi-square or a binomial/sign test on $PD$ versus $NPD$ counts determines whether $PD = NPD$ can be rejected.

### Origin of the Tetrad Classes From Crossovers

In a diploid heterozygote $AB/ab$, a crossover in the interval between genes involves only two of the four chromatids. The number and combination of exchanges determines the tetrad type.

| Crossovers between the genes | Chromatids involved | Resulting tetrad |
| --- | --- | --- |
| None | None | PD |
| One (single) | 2 of 4 | T |
| Two, two-strand double | The same 2 chromatids both times | PD |
| Two, three-strand double (type 1) | 3 chromatids, one shared | T |
| Two, three-strand double (type 2) | 3 chromatids, different one shared | T |
| Two, four-strand double | All 4 chromatids, two each | NPD |

**Relative frequencies of double crossover types.** With no chromatid interference, the four ways of choosing which two chromatids take part in the second exchange are equally likely given the first. That gives:

| Double crossover type | Probability |
| --- | --- |
| Two-strand | $1/4$ |
| Three-strand (both types combined) | $1/2$ |
| Four-strand | $1/4$ |

Thus, among double crossovers, the products are PD : T : NPD = 1 : 2 : 1.

**Observation:** The only way to produce NPD is a four-strand double crossover, so NPD is the cleanest indicator of double exchanges. This is the basis for corrections that use the NPD class.

```mermaid
flowchart TD
    A["Heterozygote AB/ab replicated: four chromatids"] --> B{"Number of crossovers between A and B"}
    B -- "0" --> C["PD"]
    B -- "1" --> D["Tetratype"]
    B -- "2" --> E{"Chromatids involved in the second exchange"}
    E -- "Same two (1/4)" --> F["PD"]
    E -- "One shared, one new (1/2)" --> G["Tetratype"]
    E -- "Two new (1/4)" --> H["NPD"]
```

### Map Distance From Tetrad Data

#### Simple Formula

Only recombinant spores count as recombinants. A tetratype contains 2 recombinant spores out of 4 (half), an NPD tetrad contains 4 out of 4 (all), and a PD tetrad contains none.

$$RF = \frac{\tfrac{1}{2}T + NPD}{N}$$



$$d\ (\text{cM}) = RF \times 100 = \frac{\tfrac{1}{2}T + NPD}{N} \times 100$$

where $N$ is the total number of tetrads. This is the percentage of recombinant spores among all spores.

#### Perkins Formula (Correction for Multiple Exchanges)

The simple formula underestimates large distances because double crossovers are not fully detected. Using the observation that NPD arises only from four-strand doubles, and that doubles arise in a 1 : 2 : 1 ratio, Perkins derived an estimate of the crossover rate under the assumption of no chromatid interference and no crossover interference:

$$d\ (\text{cM}) = \frac{T + 6\,NPD}{2N} \times 100$$

The expression in Morgans is the mean number of crossovers per meiosis divided by 2, so the formula is the average number of crossovers per meiosis (assuming a Poisson process in which the NPD frequency equals $\tfrac{1}{4}$ of the double-crossover frequency).

**Derivation sketch.** Let the mean number of crossovers per meiosis in the interval be $m$, with a Poisson distribution of crossover number. Then $P(0) = e^{-m}$, $P(1) = me^{-m}$, $P(2) = \tfrac{m^2}{2}e^{-m}$, and so on. To a second-order approximation, $NPD \approx \tfrac{1}{4}P(2)$ and $T \approx P(1) + \tfrac{1}{2}P(2)$. Then $T + 6\,NPD \approx P(1) + \tfrac{1}{2}P(2) + \tfrac{3}{2}P(2) = P(1) + 2P(2)$, which is the expected crossover number counting one-crossover events once and two-crossover events twice. Dividing by 2 converts crossovers per meiosis to cM, because 100 cM corresponds to one crossover per meiosis, and map distance in Morgans equals $m/2$. For large $m$ the higher-order terms matter, and the formula remains an approximation [Inference: it is accurate mainly for short to moderate distances and assumes no interference].

#### Worked Example

From 200 tetrads: PD = 130, NPD = 10, T = 60.

*Step 1: test for linkage.* $PD (130) \gg NPD (10)$, so the genes are linked.

*Step 2: simple distance.*

$$d = \frac{30 + 10}{200} \times 100 = 20\ \text{cM}$$

*Step 3: Perkins distance.*

$$d = \frac{60 + 60}{400} \times 100 = 30\ \text{cM}$$

The corrected value is larger because the high NPD frequency shows that many double exchanges occurred.

*Step 4: statistical test.* A sign (binomial) test of $PD = NPD$ among the 140 ditype tetrads gives an expected 70 each, and the observed 130 and 10 are very far from that. The normal approximation yields $z = (130 - 70)/\sqrt{140 \times 0.25} = 60/5.92 \approx 10.1$, so independent assortment is rejected decisively.

*Step 5: standard error.* A simple approximation for the standard error of the proportion of recombinant spores is $\sqrt{r(1-r)/(4N)}$, treating each spore as an independent observation; this likely underestimates the uncertainty because the four spores of a tetrad are not independent, so bootstrapping over tetrads is preferable [Inference].

### Tetrad Analysis of Three Genes

For three linked genes, tetrad data can be classified in more detail. Each tetrad is assigned a pair of tetrad types (one for each of the two intervals, plus the outer pair). This allows the genes to be ordered and the types of double exchanges to be identified directly.

**Ordering genes.** For three linked genes, the order is the one that minimizes the number of crossovers needed to explain the data, as in a three-point test cross. The central gene is the one for which the rarest classes (those requiring a double exchange) differ from a parental arrangement.

**Distinguishing double exchange types.** In a three-point tetrad cross with markers $A$, $B$, $C$, an individual tetrad can show:

- A **two-strand double** crossover: both exchanges involve the same pair of chromatids, giving PD for the outer markers and PD for each inner interval (except that the middle marker is exchanged in two of the four spores).
- A **three-strand double** crossover.
- A **four-strand double** crossover: gives NPD for the outer pair, indicating that the two exchanges involved all four chromatids.

Counts of each type allow estimation of **chromatid interference**: whether the second exchange tends to involve the same chromatids as the first more or less often than random. With no chromatid interference, the ratio of two-strand : three-strand : four-strand doubles is 1 : 2 : 1.

**Crossover (chiasma) interference** is estimated from the observed versus expected double exchanges in adjacent intervals, as in a test cross: coefficient of coincidence = observed double exchange frequency divided by the product of the two interval frequencies.

### Linkage to the Centromere: Using the Centromere as a Marker

In ordered tetrads, each gene has a gene–centromere distance, so the centromere behaves as a locus. Combining a gene–centromere distance from each of two genes with the distance between them allows the order of the two genes relative to the centromere to be inferred.

| Observation | Interpretation |
| --- | --- |
| Two genes on opposite arms | Distance between them is roughly the sum of their centromere distances (less any double-exchange correction) |
| Two genes on the same arm | Distance between them is roughly the difference of their centromere distances |

**Example:** Gene $x$ is 8 cM from the centromere and gene $y$ is 20 cM from the centromere. If the $x$–$y$ distance is 12 cM, both lie on the same arm with $x$ between the centromere and $y$. If the $x$–$y$ distance is about 28 cM, they lie on opposite arms.

### Gene Conversion in Tetrads

**Gene conversion** is the non-reciprocal transfer of information from one allele to another during meiotic recombination. It appears in a tetrad as a ratio deviating from the usual 2:2.

| Observed ratio | Interpretation |
| --- | --- |
| 3:1 (or 1:3) in four-spore tetrads | One chromatid's allele was converted to the other |
| 5:3 and 3:5 in octads | A heteroduplex region was formed and left unrepaired in one strand; the postmeiotic mitosis segregates the two strands |
| 6:2 and 2:6 in octads | A mismatch in heteroduplex DNA was repaired to the other allele |
| 4:4 | Normal segregation |

**Heteroduplex DNA model.** In the double-strand break repair model, a meiotic double-strand break (produced by Spo11) is resected to leave 3′ single-stranded tails, one of which invades the homolog. The resulting heteroduplex region contains a mismatch if the homologs differ at the position. Mismatch repair can restore the original sequence (a normal 4:4 segregation) or convert it to the other allele (6:2), while failure to repair gives a 5:3 pattern after the postmeiotic mitosis.

**Relevance to mapping.** Gene conversion occurs at frequencies of roughly 0.1% to a few percent depending on the locus and organism (varies substantially), and conversion events can be accompanied by crossovers of flanking markers at roughly 30–50% in many systems (approximate and species-dependent). Conversion rates differ between loci because of hotspots.

**Polarity.** At many loci, conversion frequency is highest at one end of the gene and decreases along its length, which reflects the position of the double-strand break initiation site (approximate; variable by gene).

```mermaid
flowchart TD
    A["Spo11 makes a double-strand break on one chromatid"] --> B["5' to 3' resection yields 3' single-strand tails"]
    B --> C["Strand invasion of the homolog forms a D-loop"]
    C --> D["DNA synthesis and formation of heteroduplex regions"]
    D --> E{"Mismatch present at the marker?"}
    E -- "No mismatch repair" --> F["5:3 or 3:5 octad after postmeiotic mitosis"]
    E -- "Repaired to the donor allele" --> G["6:2 or 2:6 (gene conversion)"]
    E -- "Repaired to the original allele" --> H["4:4 (restoration)"]
    D --> I{"Resolution of the double Holliday junction"}
    I -- "Crossover products" --> J["Flanking markers exchanged"]
    I -- "Noncrossover products" --> K["Flanking markers retain parental arrangement"]
```

### Random-Spore Analysis Versus Tetrad Analysis

| Feature | Tetrad analysis | Random-spore analysis |
| --- | --- | --- |
| Data unit | Four spores from one meiosis | Single spores from a mixed pool |
| Linkage detection | PD versus NPD | Recombinant frequency of spores only |
| Detects double exchanges | Yes (NPD, three-strand doubles) | No |
| Centromere mapping | Possible with ordered tetrads | Not possible |
| Gene conversion | Detected directly | Not detected |
| Throughput | Lower (dissection required) | High (plating of spore pools) |
| Typical use | Fine analysis of recombination | Large-scale screens and mapping |

### Spore Viability and Scoring

- **Spore viability** is the fraction of spores that give viable colonies. Four-spore-viable asci are the most informative, because all four genotypes are known.
- A failure of some spores to germinate (due to lethal mutations, aneuploidy, or chromosomal rearrangements) reduces the usable data.
- In yeast, asci with 2:2 viability are a diagnostic sign of a heterozygous single lethal mutation (or a reciprocal translocation in some patterns), and asci with 0, 1, 3, or 4 viable spores can diagnose other conditions, such as nondisjunction.
- Where a spore is inviable, the genotype of the dead spore can often be inferred from the other three spores in the tetrad (a major advantage of tetrad data).
- Complete tetrads also permit detection of **aneuploidy**, such as meiosis I nondisjunction, which gives 2:0 or 0:2 segregation of alleles of centromere-linked markers.

**Marker segregation as a diagnostic.** If a heterozygote $A/a$ shows 2 $A$ : 0 $a$ with two dead spores, the explanation could be a lethal linked to $a$. If it shows 2 $A$ : 2 $a$ consistently, the segregation is normal.

### Tetrad Analysis in Plants and Other Systems

- ***Chlamydomonas reinhardtii*:** The zygote undergoes meiosis to give four haploid zoospores. Tetrads can be analyzed for nuclear markers and also for organelle (chloroplast and mitochondrial) markers, which segregate uniparentally (chloroplast genes from the mating-type plus parent).
- ***Arabidopsis* quartet mutants:** In *quartet* (*qrt1*, *qrt2*, *qrt3*) mutants, the four pollen grains from one meiosis remain together. With a fluorescent marker (for example, linked transgenes expressing different fluorescent proteins), the products of single meioses can be visualized and scored directly under the microscope, giving tetrad data in a plant. This approach allows crossover interference, crossover rate, and chromosome segregation to be measured in thousands of meioses.
- **Oocyte-based analysis in mammals:** The polar bodies and oocyte from one meiosis can be sequenced together to reconstruct all four chromatids, which allows crossover and nondisjunction analysis in humans and other animals. This is a conceptual extension of tetrad analysis rather than a spore-based method.
- **Genomic tetrad analysis in yeast:** Whole-genome sequencing of all four spores from hundreds of tetrads maps crossovers and noncrossovers genome-wide at a resolution of a few hundred base pairs, revealing hotspots and the effect of interference.

### Interference and Chromatid Behavior

Tetrad data can address two distinct questions.

1. **Chromatid interference:** Does the choice of chromatids in one exchange affect the choice in an adjacent exchange? Tested by comparing the observed ratio of two-, three-, and four-strand doubles with the random expectation 1 : 2 : 1. Most organisms show no or only weak chromatid interference.
2. **Crossover interference:** Does a crossover reduce the probability of nearby crossovers? Tested by the coefficient of coincidence from tetrad classes in adjacent intervals. Positive crossover interference is widely observed in yeast, *Neurospora*, *Arabidopsis*, and many other organisms, although the strength varies with species [Inference: reported magnitudes differ among studies and methods].

### Computational Examples

#### Classify Tetrads and Compute Distances

**Example**

```python
import math

def classify_tetrad(spores):
    """
    spores: list of four 2-character strings, e.g. ['AB', 'AB', 'ab', 'ab'].
    Parental combinations are 'AB' and 'ab'.
    """
    parental = {"AB", "ab"}
    n_parental = sum(1 for s in spores if s in parental)
    if n_parental == 4:
        return "PD"
    if n_parental == 0:
        return "NPD"
    if n_parental == 2:
        return "T"
    return "unclassified"

def distances(pd, npd, t):
    n = pd + npd + t
    simple = (0.5 * t + npd) / n * 100
    perkins = (t + 6 * npd) / (2 * n) * 100
    return n, simple, perkins

def linkage_z(pd, npd):
    ditypes = pd + npd
    if ditypes == 0:
        return float("nan")
    return (pd - ditypes / 2) / math.sqrt(ditypes * 0.25)

examples = [
    ["AB", "AB", "ab", "ab"],
    ["Ab", "Ab", "aB", "aB"],
    ["AB", "Ab", "aB", "ab"],
]
print([classify_tetrad(t) for t in examples])

pd, npd, t = 130, 10, 60
n, simple, perkins = distances(pd, npd, t)
print(f"N = {n}")
print(f"Simple distance  = {simple:.1f} cM")
print(f"Perkins distance = {perkins:.1f} cM")
print(f"z for PD vs NPD  = {linkage_z(pd, npd):.2f}")
```

**Output**



```
['PD', 'NPD', 'T']
N = 200
Simple distance  = 20.0 cM
Perkins distance = 30.0 cM
z for PD vs NPD  = 10.14
```

The script is deterministic. The Perkins formula is an approximation, so values for large distances should be interpreted with caution.

#### Gene–Centromere Distance From Ordered Octads

**Example**

```python
def classify_octad(pattern):
    """pattern: 8-character string of 'A'/'a' in spore order."""
    first_half, second_half = pattern[:4], pattern[4:]
    if len(set(first_half)) == 1 and len(set(second_half)) == 1 and first_half != second_half:
        return "MI"
    return "MII"

def centromere_distance(patterns):
    mii = sum(1 for p in patterns if classify_octad(p) == "MII")
    return 0.5 * mii / len(patterns) * 100

data = ["AAAAaaaa"] * 44 + ["aaaaAAAA"] * 40 + ["AAaaAAaa"] * 6 + ["AAaaaaAA"] * 5 \
       + ["aaAAAAaa"] * 3 + ["aaAAaaAA"] * 2
print(f"Total asci: {len(data)}")
print(f"MII asci: {sum(1 for p in data if classify_octad(p) == 'MII')}")
print(f"Gene-centromere distance: {centromere_distance(data):.1f} cM")
```

**Output**



```
Total asci: 100
MII asci: 16
Gene-centromere distance: 8.0 cM
```

The classification assumes that each ascus is read from one end to the other and that the four possible MII patterns are the only alternatives to the two MI patterns. This simplification does not cover gene-conversion asci.

### Common Pitfalls

- Confusing the **cytological tetrad** (four chromatids of a bivalent) with the **genetic tetrad** (four spores from one meiosis).
- Assuming a parental ditype means no crossover. Two-strand double crossovers also give PD.
- Treating tetratype tetrads as double crossovers. A single crossover between the genes gives a tetratype, and three-strand doubles also give tetratypes.
- Forgetting that NPD tetrads require at least a four-strand double crossover, so NPD is the signature of multiple exchanges.
- Applying the simple formula to long distances and ignoring the Perkins correction or a mapping function.
- Applying the gene–centromere formula without the factor of one-half. Only half the spores of an MII ascus are recombinant relative to the centromere.
- Interpreting an MII frequency of about two-thirds as a distance of 33 cM. This is the saturation limit and indicates that the gene is unlinked to its centromere.
- Concluding that $PD = NPD$ means the genes are on different chromosomes. It shows only that there is no detectable linkage, and genes very far apart on the same chromosome behave the same way.
- Ignoring 3:1 or 5:3 asci because they look like errors. They are gene conversion events and should be recorded separately.
- Using random-spore data to estimate double crossovers or centromere distances.
- Discarding tetrads with dead spores without checking whether the missing spore's genotype can be inferred from the other three.
- Treating the four spores of an octad pair as independent. Each adjacent pair of spores comes from one postmeiotic mitosis and is genetically identical.
- Neglecting that a marker with a conversion event can bias linkage estimates if conversion tetrads are classified as PD, NPD, or T without comment.

### Practice Problems

1. **Classification.** A cross $AB \times ab$ yields four tetrads: (i) $AB, AB, ab, ab$; (ii) $Ab, Ab, aB, aB$; (iii) $AB, Ab, aB, ab$; (iv) $AB, AB, ab, ab$. Classify each tetrad and state what the counts imply about linkage if tetrads of type (i) and (iv) are far more numerous than type (ii).

   *Solution:* (i) PD, (ii) NPD, (iii) T, (iv) PD. If PD greatly exceeds NPD, the genes are linked.
2. **Distance.** In 400 tetrads, PD = 250, NPD = 5, T = 145. Calculate the simple and Perkins distances and say whether the genes are linked.

   *Solution:* PD (250) is much greater than NPD (5), so the genes are linked. Simple: $(72.5 + 5)/400 \times 100 = 19.4$ cM. Perkins: $(145 + 30)/800 \times 100 = 21.9$ cM.
3. **Unlinked genes.** A cross yields PD = 45, NPD = 47, T = 108. What is the likely relationship?

   *Solution:* PD ≈ NPD, so the genes are not linked (they assort independently). The high tetratype frequency (108/200 = 54%) is consistent with unlinked genes whose crossovers with their centromeres produce tetratypes (the theoretical maximum for unlinked genes is 67%).
4. **Gene–centromere distance.** In *Neurospora*, 150 asci are scored for a gene: 123 show MI and 27 show MII patterns. How far is the gene from the centromere?

   *Solution:* $\%\text{MII} = 27/150 = 18\%$. $d = 18/2 = 9$ cM.
5. **Maximum MII frequency.** A gene shows 65% MII asci. What does this say about the gene's location?

   *Solution:* The value is near the 66.7% saturation level, so the gene is far from the centromere (or on a different chromosome arm region where the MII frequency has saturated). The formula would give about 32.5 cM, but this is a lower bound and not a reliable distance.
6. **Identifying the double crossover type.** A tetrad from $AB/ab$ contains $Ab, Ab, aB, aB$. What is the minimum number of exchanges, and which chromatids are involved?

   *Solution:* NPD requires at least two exchanges, specifically a four-strand double crossover in which all four chromatids participate.
7. **Spore viability.** A yeast diploid heterozygous for a recessive lethal produces many asci with two viable and two inviable spores. In the viable spores, the marker linked to the lethal appears in only one parental allele form. What does this show?

   *Solution:* The lethal allele segregates 2:2 among the spores, and the two viable spores lack it. The marker allele linked to the lethal is absent from the viable spores, which indicates tight linkage between the marker and the lethal.
8. **Gene conversion.** An octad from a heterozygote $A/a$ reads $AAAaaaaa$ followed by an additional ordering such as $A\,A\,A\,a\,a\,a\,a\,a$ in a 3:5 ratio. What does this indicate?

   *Solution:* A 3:5 ratio signals a gene-conversion event in which a heteroduplex region was left unrepaired in one chromatid, and the postmeiotic mitosis separated its two strands. It is not a normal 4:4 segregation.
9. **Chromatid interference.** Among 400 double-exchange tetrads for two linked genes, 108 are two-strand, 190 are three-strand, and 102 are four-strand. Is there evidence of chromatid interference?

   *Solution:* Expected counts are 100 : 200 : 100. The chi-square is $\frac{(108-100)^2}{100} + \frac{(190-200)^2}{200} + \frac{(102-100)^2}{100} = 0.64 + 0.50 + 0.04 = 1.18$. With 2 degrees of freedom, the critical value at $\alpha = 0.05$ is 5.99, so there is no significant evidence of chromatid interference.
10. **Centromere as a marker.** Gene $x$ is 6 cM from the centromere and gene $y$ is 15 cM from the centromere. The $x$–$y$ distance is 9 cM. Where do the genes lie?

    *Solution:* The $x$–$y$ distance equals the difference between the centromere distances (15 − 6 = 9), so both genes are on the same arm with $x$ nearer the centromere.

**Key Points**

- Tetrad analysis recovers all four products of a single meiosis, so each crossover event can be classified directly.
- The three tetrad types for two genes are parental ditype, nonparental ditype, and tetratype. $PD = NPD$ indicates no linkage, and $PD > NPD$ indicates linkage.
- Distance from tetrad data is $\left(\tfrac{1}{2}T + NPD\right)/N$, with the Perkins formula $(T + 6\,NPD)/(2N)$ correcting for multiple exchanges.
- NPD tetrads require four-strand double crossovers. Without chromatid interference, two-, three-, and four-strand doubles occur in a 1 : 2 : 1 ratio.
- In ordered tetrads such as *Neurospora* octads, the proportion of second-division segregation asci gives the gene–centromere distance: $d = \tfrac{1}{2}\%\text{MII}$.
- Unlinked genes far from their centromeres give $PD : NPD : T \approx 1 : 1 : 4$.
- Aberrant ratios such as 3:1, 5:3, and 6:2 reveal gene conversion arising from heteroduplex DNA formed during meiotic recombination.
- Tetrad analysis allows direct measurement of chromatid interference, crossover interference, aneuploidy, and spore viability effects.
- Modern versions include *Arabidopsis* quartet pollen, whole-genome sequencing of yeast tetrads, and combined sequencing of oocyte and polar bodies.

**Conclusion**

Tetrad analysis is the most informative classical method for studying meiotic recombination because it reveals the complete outcome of individual meioses. It supports linkage detection without a tester strain, distinguishes single from multiple exchanges, maps genes relative to the centromere, and exposes non-Mendelian events such as gene conversion that underpin the molecular models of recombination. The same principles continue to guide modern genome-wide recombination mapping in yeast, plants, and even single-cell studies in mammals.

**Related Topics**

- Gene linkage and linkage groups
- Recombination frequency and genetic maps
- Three-point test crosses and interference
- Gene conversion and mismatch repair
- Molecular models of meiotic recombination (Holliday junction, double-strand break repair)
- Meiotic nondisjunction and aneuploidy
- Mitotic recombination and loss of heterozygosity
- Chromosome mapping with mapping functions (Haldane, Kosambi)
- Yeast and *Neurospora* genetics as model systems
- Genome-wide crossover maps from sequencing of meiotic products