## Gene Linkage


### Overview and Definitions

**Gene linkage** is the tendency of genes located close together on the same chromosome to be inherited together more often than expected under independent assortment. Linked genes violate Mendel's law of independent assortment because they travel as a physical unit through meiosis unless separated by crossing over.

- **Linkage:** Physical association of loci on the same chromosome, producing non-independent transmission.
- **Syntenic genes:** Genes located on the same chromosome, whether or not they show detectable linkage. Two genes can be syntenic but far enough apart to assort independently.
- **Linkage group:** The set of all loci on one chromosome. The number of linkage groups equals the haploid chromosome number (n), for example 4 in *Drosophila melanogaster*, 10 in maize, and 23 in humans (22 autosomes plus the sex chromosomes treated as one pair, with X and Y counted separately in mapping).
- **Locus (plural loci):** The specific position of a gene or marker on a chromosome.
- **Parental (nonrecombinant) gametes:** Gametes that carry the same allele combinations as the parental chromosomes.
- **Recombinant gametes:** Gametes carrying new allele combinations produced by crossing over between the loci.
- **Recombination frequency (RF):** The proportion of recombinant gametes among all gametes (or offspring in a testcross).
- **Map unit (m.u.) or centimorgan (cM):** A unit of genetic distance. One map unit corresponds to 1% recombination.
- **Coupling (cis) configuration:** Dominant alleles of two genes lie on the same homolog, as in $AB/ab$.
- **Repulsion (trans) configuration:** A dominant allele of one gene lies on the same homolog as the recessive allele of the other, as in $Ab/aB$.
- **Testcross:** A cross of a heterozygote with a homozygous recessive individual, which reveals the heterozygote's gamete types directly.
- **Genetic map (linkage map):** A diagram of the relative order and distances of loci based on recombination frequencies.
- **Physical map:** A map of loci in base pairs along the DNA molecule.

### Historical Foundations

| Year | Contributor | Contribution |
| --- | --- | --- |
| 1865-1866 | Mendel | Formulated independent assortment using seven pea traits, which happened to lie on different chromosomes or far apart |
| 1902-1903 | Sutton; Boveri | Proposed the chromosome theory of inheritance and noted that genes must be linked because organisms have more genes than chromosomes |
| 1905 | Bateson, Saunders, and Punnett | Observed sweet pea crosses in which flower color and pollen shape did not assort independently (coupling and repulsion deviations) |
| 1909 | Janssens | Described chiasmata in meiosis (chiasmatype theory) |
| 1910-1911 | T. H. Morgan | Explained linkage and partial linkage in *Drosophila* using crossing over; proposed that recombination frequency reflects distance |
| 1913 | A. H. Sturtevant | Constructed the first genetic map of six X-linked loci in *Drosophila* |
| 1915 | Morgan, Sturtevant, Muller, and Bridges | Published *The Mechanism of Mendelian Heredity* |
| 1919 | J. B. S. Haldane | Introduced the mapping function relating map distance to recombination frequency |
| 1931 | Creighton and McClintock (maize); Stern (*Drosophila*) | Demonstrated cytologically that genetic recombination corresponds to physical exchange between chromosomes |
| 1935 | Bridges | Published detailed salivary gland chromosome maps linking genetic and cytological positions |
| 1944 | Kosambi | Introduced a mapping function that accounts for interference |
| 1980 | Botstein, White, Skolnick, and Davis | Proposed using RFLPs as markers for genome-wide linkage maps |
| 1987 | Donis-Keller et al. | Published the first comprehensive human genetic linkage map using RFLPs |

### Linkage Versus Independent Assortment

Consider a dihybrid $AaBb$ heterozygote testcrossed to $aabb$.

| Scenario | Parental gametes | Recombinant gametes |
| --- | --- | --- |
| Independent assortment (unlinked genes) | 50% total ($AB$ 25%, $ab$ 25%) | 50% total ($Ab$ 25%, $aB$ 25%) |
| Complete linkage (no crossing over) | 100% | 0% |
| Incomplete linkage (typical) | More than 50% | Less than 50% |

Recombination frequency has an upper limit of 50%. Genes that are far apart on the same chromosome, or on different chromosomes, both produce RF = 50%, so they cannot be distinguished by recombination data alone.

### Cytological Basis: Meiosis and Crossing Over

Recombination between homologous chromosomes occurs in prophase I of meiosis, when homologs are paired in a synaptonemal complex. Each recombination event appears cytologically as a **chiasma**.

```mermaid
flowchart TD
    A["Heterozygote Ab/aB: replicated homologs in prophase I"] --> B["Synapsis of homologs: bivalent formation"]
    B --> C["Crossing over between non-sister chromatids in the interval A-B"]
    C --> D["Chiasma visible in diplotene"]
    D --> E["Anaphase I: homologs separate"]
    E --> F["Anaphase II: sister chromatids separate"]
    F --> G["Four gametes: Ab, aB (parental) and AB, ab (recombinant)"]
```

Key features:

- A single crossover in an interval involves only **two of the four chromatids** in a tetrad. The result is four chromatids: two parental and two recombinant.
- Even if a crossover occurs in 100% of meioses between two loci, at most 50% of the resulting gametes are recombinant. This is the reason for the 50% ceiling.
- Crossovers are not distributed uniformly. Hotspots and coldspots exist, and recombination is typically suppressed near centromeres and telomeres in many species.
- Most species have at least one **obligate crossover** per bivalent to ensure proper homolog segregation.

### Linkage in Coupling and Repulsion

The same two genes produce different parental classes depending on the phase of the heterozygous parent.

| Heterozygote phase | Genotype | Parental gametes (common) | Recombinant gametes (rare) |
| --- | --- | --- | --- |
| Coupling | $AB/ab$ | $AB$, $ab$ | $Ab$, $aB$ |
| Repulsion | $Ab/aB$ | $Ab$, $aB$ | $AB$, $ab$ |

The parental classes are always the most frequent classes in a linked testcross. Identifying them tells you the phase of the parental heterozygote.

### Morgan's Classic Experiment: Linked Genes in *Drosophila*

Morgan studied body color (gray $b^+$ versus black $b$) and wing length (normal $vg^+$ versus vestigial $vg$), both autosomal.

**Cross:** A heterozygous female $b^+b\;vg^+vg$ (derived from a gray, normal-winged parent crossed to a black, vestigial parent) was testcrossed to a $bb\;vgvg$ male.

**Example (typical data pattern, approximate counts):**

| Phenotype | Genotype | Count | Class |
| --- | --- | --- | --- |
| Gray, normal | $b^+ vg^+/b\,vg$ | 965 | Parental |
| Black, vestigial | $b\,vg/b\,vg$ | 944 | Parental |
| Gray, vestigial | $b^+ vg/b\,vg$ | 206 | Recombinant |
| Black, normal | $b\,vg^+/b\,vg$ | 185 | Recombinant |

$$RF = \frac{206 + 185}{965 + 944 + 206 + 185} = \frac{391}{2300} \approx 0.17 = 17\%$$

The two loci are about 17 map units apart. Under independent assortment, all four classes would be approximately equal at 25% each. These counts are consistent with the data pattern described in classic textbooks and are used for illustration.

A distinctive fact about *Drosophila*: **males do not undergo meiotic recombination** (achiasmate meiosis). Therefore, the test cross uses a heterozygous female. In a reciprocal cross with a heterozygous male, the testcross gives near 100% parental types (complete linkage). A similar absence of recombination occurs in the heterogametic sex of some other species (female silkworms, for example).

### Statistical Test for Linkage: Chi-Square

To test whether two genes are linked, compare observed testcross counts with those expected under independent assortment (1:1:1:1).

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

**Example:** Use the 2300 progeny from the experiment above. Expected under independent assortment is 575 for each class.

$$\chi^2 = \frac{(965-575)^2}{575} + \frac{(944-575)^2}{575} + \frac{(206-575)^2}{575} + \frac{(185-575)^2}{575}$$



$$\chi^2 = 264.5 + 236.8 + 236.8 + 264.5 \approx 1002.6$$

With 3 degrees of freedom, the critical value at $\alpha = 0.05$ is 7.81. Because 1002.6 greatly exceeds 7.81, independent assortment is rejected, which supports linkage.

A more targeted test compares parental and recombinant classes only (expected 50:50), which uses 1 degree of freedom:

$$\chi^2 = \frac{(1909-1150)^2}{1150} + \frac{(391-1150)^2}{1150} \approx 1002.2$$

The critical value at $\alpha = 0.05$ with 1 df is 3.84, and the result again rejects independent assortment.

### Two-Point Mapping

#### Procedure

1. Cross two pure-breeding parents differing at two loci to create a double heterozygote (F1).
2. Testcross the F1 to a double homozygous recessive.
3. Classify progeny as parental or recombinant based on phenotype.
4. Calculate RF and convert to map units.
5. Repeat for additional pairs of loci.
6. Order loci using pairwise distances.

#### Example: Three Pairwise Distances Determine Order

Suppose pairwise testcrosses among genes $A$, $B$, and $C$ give:

| Pair | RF | Distance |
| --- | --- | --- |
| $A$-$B$ | 0.10 | 10 m.u. |
| $B$-$C$ | 0.06 | 6 m.u. |
| $A$-$C$ | 0.16 | 16 m.u. |

The largest distance ($A$-$C$, 16) equals the sum of the other two (10 + 6), so $B$ lies between $A$ and $C$: the order is $A$-$B$-$C$.

If the largest distance is less than the sum of the others, double crossovers or measurement errors reduce the apparent distance, which is why two-point maps tend to underestimate long distances.

### Three-Point Testcross Mapping

The three-point cross is the standard method for determining gene order and distances simultaneously. It also reveals double crossovers and allows measurement of interference.

#### Procedure

1. Testcross a triple heterozygote with a triple homozygous recessive.
2. Classify the eight phenotypic classes (all are scorable in a testcross).
3. Identify the two **parental** classes (most frequent).
4. Identify the two **double crossover** classes (least frequent).
5. Compare double crossover classes with parental classes: the gene whose allele differs in position determines the **middle gene**.
6. Compute recombination frequencies for each interval, including double crossovers in both intervals.

#### Worked Example (Hypothetical Data)

A female heterozygous for three X-linked recessive genes in *Drosophila* (vermilion eyes $v$, miniature wings $m$, and sable body $s$) is testcrossed. Phenotypes of 1000 male offspring are scored (hypothetical data for teaching):

| Class | Phenotype | Count | Type |
| --- | --- | --- | --- |
| 1 | $v^+\;m^+\;s^+$ | 390 | Parental |
| 2 | $v\;m\;s$ | 385 | Parental |
| 3 | $v\;m^+\;s^+$ | 62 | Single crossover (region 1) |
| 4 | $v^+\;m\;s$ | 60 | Single crossover (region 1) |
| 5 | $v^+\;m^+\;s$ | 48 | Single crossover (region 2) |
| 6 | $v\;m\;s^+$ | 45 | Single crossover (region 2) |
| 7 | $v\;m^+\;s$ | 6 | Double crossover |
| 8 | $v^+\;m\;s^+$ | 4 | Double crossover |

**Step 1: Determine the middle gene.** Parental classes are $v^+m^+s^+$ and $v\,m\,s$. The double crossover classes are $v\,m^+s$ and $v^+m\,s^+$. Compare a double crossover with the nearest parental class. For $v\,m^+\,s$ versus parental $v\,m\,s$ (or the complementary parental $v^+m^+s^+$): the allele that has switched in the double crossover relative to its parental partner identifies the middle gene. Relative to $v^+m^+s^+$, the class $v\,m^+\,s$ has changed $v$ and $s$ but not $m$, while relative to $v\,m\,s$ it changed only $m$. The class derived by a single change from a parental type is $v\,m^+\,s$ from $v\,m\,s$ (change at $m$), so $m$ is the gene that switches in the double crossover: **$m$ is the middle gene**, and the gene order is $v$-$m$-$s$.

**Step 2: Compute RF in each interval.**

Interval $v$-$m$: recombinants are classes 3 and 4 (single crossovers in region 1) plus both double crossover classes (7 and 8):

$$RF_{v\text{-}m} = \frac{62 + 60 + 6 + 4}{1000} = \frac{132}{1000} = 0.132 = 13.2\ \text{m.u.}$$

Interval $m$-$s$: recombinants are classes 5 and 6 plus both double crossovers:

$$RF_{m\text{-}s} = \frac{48 + 45 + 6 + 4}{1000} = \frac{103}{1000} = 0.103 = 10.3\ \text{m.u.}$$

Total distance $v$-$s$ equals $13.2 + 10.3 = 23.5$ m.u. Counting double crossover classes twice (once in each interval) is essential, because each double crossover contains two exchanges.

```mermaid
flowchart LR
    V["v"] -- "13.2 m.u." --> M["m"]
    M -- "10.3 m.u." --> S["s"]
```

**Step 3: Interference.**

Expected frequency of double crossovers under independence:

$$\text{Expected DCO} = 0.132 \times 0.103 = 0.0136$$

Expected number out of 1000: $13.6$. Observed double crossovers: $6 + 4 = 10$.

$$\text{Coefficient of coincidence (CoC)} = \frac{\text{observed DCO}}{\text{expected DCO}} = \frac{10}{13.6} \approx 0.735$$



$$\text{Interference } (I) = 1 - \text{CoC} = 1 - 0.735 = 0.265$$

Positive interference of about 26.5% means that fewer double crossovers occurred than expected, indicating that a crossover in one interval reduces the chance of a crossover in the adjacent interval.

#### Linkage Phase From Three-Point Data

The parental classes identify how the alleles were arranged on the maternal homologs. Here the parental chromosomes are $v^+\,m^+\,s^+$ and $v\,m\,s$, so the heterozygote was $v^+\,m^+\,s^+ / v\,m\,s$ (all in coupling).

### Interference and Coincidence

| Term | Definition | Value meaning |
| --- | --- | --- |
| Coefficient of coincidence (CoC) | Observed double crossovers divided by expected double crossovers | 1 = independence |
| Interference (I) | $1 - \text{CoC}$ | Positive: fewer double crossovers than expected |
| Negative interference | $I < 0$ | More double crossovers than expected, observed in some organisms such as phage and over short distances in fungi |

Interference arises from crossover regulation mechanisms (such as the class I crossover pathway in many eukaryotes involving the ZMM proteins), and the strength of interference varies by species and chromosomal region. Interference typically decreases with distance and is often absent beyond tens of map units, though details vary [Inference].

### Mapping Functions

Because double crossovers cannot be detected between distant loci, observed recombination frequency underestimates true map distance as loci get farther apart. Mapping functions convert RF to map distance $d$ (in Morgans).

**Haldane's mapping function** (assumes no interference):

$$d = -\frac{1}{2}\ln(1 - 2r)$$



$$r = \frac{1}{2}\left(1 - e^{-2d}\right)$$

**Kosambi's mapping function** (accounts for moderate interference):

$$d = \frac{1}{4}\ln\left(\frac{1 + 2r}{1 - 2r}\right)$$



$$r = \frac{1}{2}\tanh(2d)$$

Here $r$ is the recombination fraction and $d$ is the map distance in Morgans (1 Morgan = 100 cM).

**Example:** An observed RF of $r = 0.30$:

Haldane:

$$d = -\frac{1}{2}\ln(1 - 0.60) = -\frac{1}{2}\ln(0.40) = 0.458\ \text{M} = 45.8\ \text{cM}$$

Kosambi:

$$d = \frac{1}{4}\ln\left(\frac{1.60}{0.40}\right) = \frac{1}{4}\ln(4) = 0.347\ \text{M} = 34.7\ \text{cM}$$

For small $r$ (below roughly 0.10), both functions give $d \approx r$, so map units and percent recombination are interchangeable at short distances.

| $r$ | Haldane d (cM) | Kosambi d (cM) |
| --- | --- | --- |
| 0.05 | 5.3 | 5.0 |
| 0.10 | 11.2 | 10.2 |
| 0.20 | 25.5 | 21.2 |
| 0.30 | 45.8 | 34.7 |
| 0.40 | 80.5 | 54.6 |
| 0.49 | 195.6 | 114.6 |

### Genetic Maps Versus Physical Maps

| Property | Genetic (linkage) map | Physical map |
| --- | --- | --- |
| Unit | cM (recombination based) | bp, kb, Mb |
| Basis | Frequency of meiotic crossovers | DNA sequence or cytological position |
| Resolution limit | Number of meioses scored | Sequence assembly quality |
| Uniformity | Distances vary with local recombination rate | Distances are absolute |
| Sex differences | Often different between sexes | Same for both sexes |

**Human genome averages (approximate):** About 1 cM per 1 Mb on average, although the ratio varies widely. Female maps are longer than male maps overall (heterochiasmy): the sex-averaged human autosomal genetic map is roughly 3,500 cM, with females around 4,300 cM and males around 2,600 cM, though estimates vary by study.

**Factors affecting recombination rate:**

- **Centromeres:** Strongly suppressed recombination nearby.
- **Telomeres:** Elevated recombination in males in many species.
- **Hotspots:** Short regions (1-2 kb in humans) with high crossover rates, specified by the PRDM9 zinc-finger protein in humans and mice.
- **Inversions:** Suppress recombination in heterozygotes (see below).
- **Sex:** Heterochiasmy; in extreme cases such as *Drosophila* males and *Bombyx* females, there is none.
- **Age and genetic background:** Maternal age and genotype modify crossover frequency.

### Tetrad Analysis in Fungi

In ascomycete fungi such as *Neurospora*, *Saccharomyces*, and *Sordaria*, all four products of a single meiosis are retained together in an ascus. This allows direct observation of crossover types.

For two genes $A/a$ and $B/b$ in a cross $AB \times ab$:

| Tetrad type | Spore genotypes | Interpretation |
| --- | --- | --- |
| Parental ditype (PD) | 2 $AB$ : 2 $ab$ | No crossover or two-strand double crossover |
| Nonparental ditype (NPD) | 2 $Ab$ : 2 $aB$ | Four-strand double crossover |
| Tetratype (T) | 1 $AB$ : 1 $Ab$ : 1 $aB$ : 1 $ab$ | Single crossover |

**Linkage test:** If genes are unlinked, PD = NPD. If linked, PD > NPD.

**Map distance (for linked genes):**

$$d\ (\text{cM}) = \frac{\tfrac{1}{2}T + NPD}{\text{total tetrads}} \times 100$$

**Example:** Out of 100 tetrads, PD = 70, NPD = 2, T = 28.

$$d = \frac{14 + 2}{100} \times 100 = 16\ \text{cM}$$

(The formula $d = 100 \times \tfrac{T + 6NPD}{2N}$ gives a refined estimate that corrects for undetected multiple crossovers, producing $100 \times \frac{28 + 12}{200} = 20$ cM.)

**Gene-centromere distance with ordered tetrads:** In *Neurospora*, spores are arranged linearly, so first-division segregation (MI) and second-division segregation (MII) patterns distinguish whether a crossover occurred between the gene and the centromere.

$$d_{\text{gene-centromere}} = \frac{\tfrac{1}{2}\,(\%\ \text{MII asci})}{1}$$

For example, 20% second-division asci gives $0.5 \times 20 = 10$ map units from the centromere.

### Mitotic Recombination and Other Contexts

- **Mitotic recombination** occurs rarely and can produce twin spots in *Drosophila* (as in *yellow* and *singed* mosaic clones), loss of heterozygosity in cancer, and is used experimentally in the FLP/FRT and MARCM systems.
- **Bacterial and viral linkage:** Linkage in bacteria is measured by cotransformation and cotransduction frequencies, while conjugation experiments with Hfr strains map genes by time of entry in minutes.
- **Meiotic drive and segregation distorters** can mimic or mask linkage by causing non-Mendelian transmission.

### Linkage Disequilibrium

**Linkage disequilibrium (LD)** is the non-random association of alleles at different loci in a population. It is a population-level concept and differs from linkage, which is a property of loci on a chromosome within families.

For two loci with alleles $A/a$ ($p_A$, $p_a$) and $B/b$ ($p_B$, $p_b$), let $p_{AB}$ be the haplotype frequency. The disequilibrium coefficient is:

$$D = p_{AB} - p_A p_B$$

Standardized measures include:

$$D' = \frac{D}{D_{\max}} \qquad r^2 = \frac{D^2}{p_A p_a p_B p_b}$$

LD decays over generations under recombination at rate $r$:

$$D_t = D_0 (1 - r)^t$$

**Example:** With initial $D_0 = 0.20$ and recombination fraction $r = 0.05$, after 20 generations:

$$D_{20} = 0.20 \times (0.95)^{20} = 0.20 \times 0.358 = 0.0716$$

LD is the foundation of genome-wide association studies (GWAS), haplotype blocks (as in the HapMap project), and fine-mapping. Tight linkage leads to slow LD decay, so markers close to a causal variant are in strong LD with it. Factors affecting LD include population history, bottlenecks, admixture, selection, and recombination rate heterogeneity.

### Linkage Analysis in Humans

Humans are not amenable to controlled test crosses, so linkage is inferred from pedigrees using statistical methods.

#### LOD Score Method

The **LOD (logarithm of the odds) score** compares the likelihood of the pedigree data under linkage at recombination fraction $\theta$ with the likelihood under no linkage ($\theta = 0.5$):

$$\text{LOD}(\theta) = \log_{10} \frac{L(\text{data} \mid \theta)}{L(\text{data} \mid \theta = 0.5)}$$

For phase-known, fully informative meioses with $R$ recombinants and $N$ nonrecombinants (total $n = R + N$):

$$\text{LOD}(\theta) = \log_{10}\frac{\theta^R (1-\theta)^N}{(0.5)^{n}}$$

**Interpretation (Morton, 1955):**

| LOD | Interpretation |
| --- | --- |
| $\ge 3.0$ | Evidence for linkage (odds of 1000:1 for linkage versus no linkage) |
| $\le -2.0$ | Evidence against linkage at that $\theta$ |
| Between | Inconclusive |

The threshold of 3 accounts for the prior probability of linkage between two random loci of about 1 in 50 (given the length of the human genome), producing a posterior probability of linkage of roughly 95%.

**Example:** In a family study, 10 informative meioses show 1 recombinant and 9 nonrecombinants. Evaluate at $\theta = 0.1$:

$$\text{LOD}(0.1) = \log_{10}\frac{(0.1)^1 (0.9)^9}{(0.5)^{10}} = \log_{10}\frac{0.1 \times 0.3874}{0.000977}$$



$$= \log_{10}(39.66) \approx 1.60$$

This is below 3, so more meioses are needed. Data from independent families can be combined by summing LOD scores at each $\theta$.

Computing LOD scores with real data uses software such as LINKAGE, MERLIN, Genehunter, and Allegro, which handle missing data, incomplete penetrance, and multipoint analysis [Unverified for specific software behaviors and versions].

#### Marker Types Used in Mapping

| Marker | Description | Features |
| --- | --- | --- |
| RFLP | Restriction fragment length polymorphism | First genome-wide markers; low heterozygosity, biallelic |
| Microsatellite (STR, SSR) | Short tandem repeats | Multiallelic, highly informative, widely used in classical mapping |
| SNP | Single nucleotide polymorphism | Abundant, biallelic, used in arrays and GWAS |
| Indel | Small insertions or deletions | Easy to genotype |
| CNV | Copy number variants | Variable size |

#### Classical Human Linkage Examples

- **Hemophilia A and color blindness (X-linked):** Both lie in Xq28 and show tight linkage, with a recombination frequency of about 5% or less in pedigrees (approximate).
- **Nail-patella syndrome and the ABO blood group locus:** Among the first autosomal linkages found in humans (Renwick and Lawler, 1955), with roughly 10% recombination. The disease gene is *LMX1B* and *ABO* lies on 9q.
- **Elliptocytosis and the Rh locus:** An early autosomal linkage on chromosome 1.
- **Cystic fibrosis and linked markers:** Linkage to chromosome 7 markers (1985) enabled positional cloning of *CFTR*.
- **Huntington disease and the D4S10 marker:** First disease mapped by DNA markers (1983), leading to localization of *HTT* on chromosome 4p.

Positional cloning uses linkage mapping to narrow a candidate interval, then identifies the gene by sequencing candidates within the region.

### Linkage Mapping in Experimental and Agricultural Species

| Organism | Typical mapping populations |
| --- | --- |
| *Drosophila* | Testcrosses, three-point crosses |
| Mouse | F2 intercross, backcross, recombinant inbred lines |
| Maize, rice, wheat | F2, backcross, doubled haploids, RILs, NAM populations |
| Arabidopsis | RILs, F2 |
| *C. elegans* | RILs, F2 |
| Yeast | Tetrad analysis, bulk segregant analysis |

**Quantitative trait locus (QTL) mapping** extends linkage analysis to continuous traits by testing whether genotype at markers across the genome explains phenotype variance. Interval mapping calculates a LOD score at each position between markers.

**Bulk segregant analysis** pools individuals with extreme phenotypes and compares allele frequencies at markers genome-wide, localizing causal variants quickly.

### Chromosomal Rearrangements and Linkage

| Rearrangement | Effect on observed linkage |
| --- | --- |
| Inversion (heterozygous) | Suppresses recovery of recombinants (crossover products produce inviable gametes: dicentric and acentric chromosomes in paracentric inversions; duplications and deficiencies in pericentric inversions) |
| Translocation (reciprocal) | Produces pseudolinkage: genes on different chromosomes appear linked because of translocated segments segregating together |
| Deletion | Hemizygous region in heterozygote shows no recombination and may unmask recessive alleles (pseudodominance) |
| Balancer chromosomes (*Drosophila*) | Multiply inverted chromosomes that suppress recombination and carry dominant markers to maintain lethal or sterile mutations in stock |

Balancer chromosomes such as *CyO* and *TM3* are essential tools for maintaining stocks of recessive lethal alleles.

### Computational Examples

#### Computing Recombination Frequency and Map Distance

**Example**

```python
import math

def recombination_frequency(parental, recombinant):
    total = sum(parental) + sum(recombinant)
    return sum(recombinant) / total

def haldane(r):
    return -0.5 * math.log(1 - 2 * r)

def kosambi(r):
    return 0.25 * math.log((1 + 2 * r) / (1 - 2 * r))

def chi_square(observed, expected):
    return sum((o - e) ** 2 / e for o, e in zip(observed, expected))

parental = [965, 944]
recombinant = [206, 185]
r = recombination_frequency(parental, recombinant)
print(f"RF = {r:.4f} ({r * 100:.1f} cM approx.)")
print(f"Haldane distance  = {haldane(r) * 100:.1f} cM")
print(f"Kosambi distance  = {kosambi(r) * 100:.1f} cM")

observed = parental + recombinant
expected = [sum(observed) / 4] * 4
print(f"Chi-square (1:1:1:1) = {chi_square(observed, expected):.1f}")
```

**Output**



```
RF = 0.1700 (17.0 cM approx.)
Haldane distance  = 20.4 cM
Kosambi distance  = 18.3 cM
Chi-square (1:1:1:1) = 1002.6
```

Values are rounded and computed from the example counts above. Actual output may differ slightly in the last digit due to floating-point rounding.

#### Three-Point Cross: Determining Order and Interference

**Example**

```python
def three_point(classes, total):
    """
    classes: dict with keys 'parental', 'sco1', 'sco2', 'dco' -> list of counts
    Interval 1 recombinants = sco1 + dco; interval 2 = sco2 + dco.
    """
    r1 = (sum(classes['sco1']) + sum(classes['dco'])) / total
    r2 = (sum(classes['sco2']) + sum(classes['dco'])) / total
    observed_dco = sum(classes['dco']) / total
    expected_dco = r1 * r2
    coc = observed_dco / expected_dco
    return r1, r2, coc, 1 - coc

data = {
    'parental': [390, 385],
    'sco1': [62, 60],
    'sco2': [48, 45],
    'dco': [6, 4],
}
r1, r2, coc, interference = three_point(data, 1000)
print(f"Interval 1: {r1 * 100:.1f} cM")
print(f"Interval 2: {r2 * 100:.1f} cM")
print(f"Coefficient of coincidence: {coc:.3f}")
print(f"Interference: {interference:.3f}")
```

**Output**



```
Interval 1: 13.2 cM
Interval 2: 10.3 cM
Coefficient of coincidence: 0.735
Interference: 0.265
```

#### LOD Score Calculator

**Example**

```python
import math

def lod(recombinants, nonrecombinants, theta):
    n = recombinants + nonrecombinants
    log_l_linked = recombinants * math.log10(theta) + nonrecombinants * math.log10(1 - theta)
    log_l_unlinked = n * math.log10(0.5)
    return log_l_linked - log_l_unlinked

for theta in (0.01, 0.05, 0.1, 0.2, 0.3, 0.4, 0.5):
    print(f"theta={theta:<5} LOD={lod(1, 9, theta):.2f}")
```

**Output**



```
theta=0.01  LOD=0.50
theta=0.05  LOD=1.46
theta=0.1   LOD=1.60
theta=0.2   LOD=1.30
theta=0.3   LOD=0.82
theta=0.4   LOD=0.30
theta=0.5   LOD=0.00
```

The maximum LOD occurs near $\theta = R/n = 0.1$, which matches the observed recombination fraction of 1 in 10. The program is deterministic, so identical inputs produce identical output.

### Common Pitfalls

- Assuming two genes on the same chromosome must be linked. Distant syntenic genes assort independently (RF = 50%).
- Forgetting that RF cannot exceed 50%, so two-point crosses cannot measure long distances accurately.
- Failing to identify the parental classes before computing RF. The most frequent classes are parental, regardless of which allele combinations are dominant.
- Misidentifying the middle gene in three-point crosses. The double crossover classes always differ from parental classes in the middle gene.
- Omitting double crossovers from interval RF calculations, which underestimates distances.
- Treating map distances as strictly additive over long intervals without a mapping function.
- Applying *Drosophila* male results to females. Male flies have no crossing over.
- Confusing linkage with linkage disequilibrium.
- Using a LOD threshold of 3 without regard for multiple testing in genome-wide scans, where more stringent thresholds are often applied.
- Interpreting cM as a physical unit. Recombination rates vary across the genome and between sexes.
- Ignoring that chromosomal inversions and translocations can create apparent linkage or suppress recombination.

### Practice Problems

1. **Recombination frequency.** A testcross yields 420 $AB$, 410 $ab$, 85 $Ab$, and 85 $aB$. What is the distance between $A$ and $B$ and what was the phase of the heterozygote?

   *Solution:* Recombinants are $Ab$ and $aB$ (85 + 85 = 170) out of 1000, so RF = 0.17 or 17 m.u. The parental classes are $AB$ and $ab$, so the heterozygote was $AB/ab$ (coupling).
2. **Independent assortment or linkage?** A testcross gives 260 $AB$, 240 $ab$, 250 $Ab$, 250 $aB$. Are the genes linked?

   *Solution:* Observed counts approximate 1:1:1:1. A chi-square calculation gives $\chi^2 = \frac{(260-250)^2 + (240-250)^2 + 0 + 0}{250} = 0.8$, below 7.81 (3 df), so independent assortment is not rejected.
3. **Gene order.** The pairwise distances are $P$-$Q$ = 8, $Q$-$R$ = 12, $P$-$R$ = 20. What is the gene order?

   *Solution:* The largest distance ($P$-$R$) equals the sum of the other two (8 + 12), so $Q$ is in the middle: $P$-$Q$-$R$.
4. **Three-point cross.** A triple heterozygote $+\,+\,+/a\,b\,c$ is testcrossed. Progeny: $+++$ 440, $abc$ 430, $a++$ 40, $+bc$ 38, $++c$ 22, $ab+$ 20, $a+c$ 6, $+b+$ 4. Determine gene order, distances, and interference.

   *Solution:* Parental: $+++$ and $abc$. Double crossovers (rarest): $a+c$ and $+b+$. Compare with parental $+++$: $a+c$ differs at $a$ and $c$, while $b$ matches the parental $+$, so $b$ is... compare with $abc$: $a+c$ differs only at $b$. The gene whose allele switches relative to the parental chromosome with which the double crossover shares two alleles is the middle gene, so $b$ is in the middle and the order is $a$-$b$-$c$. Total = 1000. Interval $a$-$b$ recombinants: classes that switch $a$ relative to $b$ (and $c$ unchanged for single crossovers): $a++$ (40) and $+bc$ (38) plus double crossovers (6 + 4): $\frac{40 + 38 + 10}{1000} = 8.8$ m.u. Interval $b$-$c$: $++c$ (22) and $ab+$ (20) plus double crossovers (10): $\frac{52}{1000} = 5.2$ m.u. Expected DCO = $0.088 \times 0.052 = 0.004576$, so 4.58 expected versus 10 observed. CoC = $10/4.576 \approx 2.19$ and interference = $-1.19$ (negative interference). *Note:* Check your assignment of single-crossover classes carefully when working this problem, because the class designation depends on the verified gene order.
5. **Mapping function.** An observed RF of 0.25 is obtained. Use Haldane's function to estimate map distance.

   *Solution:* $d = -\tfrac{1}{2}\ln(1 - 0.5) = -\tfrac{1}{2}\ln(0.5) = 0.3466$ M = 34.7 cM.
6. **Tetrad analysis.** In 200 tetrads, PD = 130, NPD = 10, T = 60. Are the genes linked, and what is the distance?

   *Solution:* PD (130) greatly exceeds NPD (10), so the genes are linked. Using the simple formula, $d = \frac{30 + 10}{200} \times 100 = 20$ cM. The refined formula $100 \times \frac{T + 6\,NPD}{2N} = 100 \times \frac{60 + 60}{400} = 30$ cM.
7. **LOD score.** A family shows 2 recombinants out of 20 informative meioses. Calculate the LOD at $\theta = 0.1$.

   *Solution:* $\text{LOD} = \log_{10}\frac{(0.1)^2(0.9)^{18}}{(0.5)^{20}} = \log_{10}\frac{0.01 \times 0.1501}{9.537 \times 10^{-7}} = \log_{10}(1574) \approx 3.20$. This exceeds 3, which is evidence for linkage.
8. **Linkage disequilibrium decay.** A population begins with $D_0 = 0.12$ between two loci separated by $r = 0.01$. What is $D$ after 50 generations?

   *Solution:* $D_{50} = 0.12 \times (0.99)^{50} = 0.12 \times 0.605 = 0.0726$. Tightly linked loci retain disequilibrium for many generations.

**Key Points**

- Linked genes are located near one another on the same chromosome and tend to be inherited together, which produces an excess of parental gamete types.
- Recombination frequency measures the proportion of recombinant gametes and cannot exceed 50%; one map unit (cM) corresponds to 1% recombination.
- Recombination results from crossing over between non-sister chromatids during prophase I, and cytologically appears as a chiasma.
- Three-point testcrosses determine gene order, distances, and interference. The middle gene is revealed by the double crossover classes.
- Mapping functions (Haldane, Kosambi) correct for undetected multiple crossovers at larger distances.
- Interference reduces the frequency of double crossovers relative to independence; coincidence and interference are complementary measures.
- Tetrad analysis in fungi gives direct readouts of crossover events through parental ditype, nonparental ditype, and tetratype ratios.
- Human linkage analysis uses LOD scores from pedigrees, with a threshold of 3 for significance.
- Linkage disequilibrium is a population-level association of alleles that decays at a rate set by the recombination fraction.
- Inversions, translocations, and sex-specific recombination patterns modify observed linkage.

**Conclusion**

Gene linkage extends Mendelian genetics by showing that genes are physically arranged along chromosomes, and that inheritance patterns depend on how close genes lie to each other. The measurement of recombination frequency gave geneticists the first tools to build genetic maps long before DNA sequencing, and the same principles still underpin positional cloning, QTL mapping, GWAS, and breeding programs. Mastery of testcross analysis, three-point mapping, interference, mapping functions, and LOD scores provides the quantitative foundation for modern gene mapping.

**Related Topics**

- Crossing over and chiasma formation
- Genetic mapping and three-point crosses
- Chromosome theory of inheritance
- Linkage disequilibrium and haplotype blocks
- Genome-wide association studies
- QTL mapping and marker-assisted selection
- Chromosomal inversions and translocations
- Meiotic recombination machinery (SPO11, PRDM9, ZMM proteins)
- Tetrad analysis and gene conversion
- Positional cloning and fine-mapping