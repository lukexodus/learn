## Parapatric Speciation and Hybrid Zones


Parapatric speciation is the divergence of populations that occupy **adjacent, non-overlapping (or narrowly overlapping) geographic ranges** connected by limited gene flow, typically along an environmental gradient or across an abrupt habitat boundary. Hybrid zones are the geographic regions where genetically distinct populations meet, mate, and produce offspring of mixed ancestry. They are the natural setting in which parapatric divergence is most often studied, and they function as "natural laboratories" for measuring selection, dispersal, and the genetic basis of reproductive isolation. This reference covers definitions, theory, genetic and geographic mechanisms, cline analysis, classic case studies, genomic approaches, and the outcomes of hybridization.

---

### Foundations

#### Position on the Geographic Spectrum

Speciation modes are classified by the degree of spatial overlap and the level of gene flow $m$ during divergence.

| Mode | Spatial relationship | Gene flow during divergence |
| --- | --- | --- |
| Allopatric | Separated by extrinsic barrier | $m \approx 0$ |
| Peripatric | Small isolate at range edge | $m \approx 0$ |
| **Parapatric** | **Adjacent ranges, narrow contact zone** | **$0 < m <$ high; restricted by distance and selection** |
| Sympatric | Fully overlapping ranges | $m$ high initially |

Parapatric speciation is defined by geography and the *reduction* of gene flow by distance and selection, not by its elimination. Populations do not need a physical barrier; instead, the environment changes across space, and divergent selection opposes the homogenizing effect of migration.

#### Core Terminology

- **Cline:** a gradual, geographically continuous change in allele frequency or phenotype across space.
- **Hybrid zone:** a narrow region in which divergent forms meet and produce hybrids (Barton & Hewitt, 1985).
- **Introgression:** movement of alleles from one gene pool to another through hybridization and backcrossing.
- **Tension zone:** a hybrid zone maintained by a balance between dispersal into the zone and selection against hybrids.
- **Environmental-gradient (ecotonal) zone:** a hybrid zone whose position is tied to an environmental transition (e.g., altitude, soil, salinity).
- **Mosaic hybrid zone:** a patchy zone where the two forms are distributed according to habitat patches rather than along a single transect.
- **Reinforcement:** selection that strengthens prezygotic isolation because hybrids are unfit.
- **Linkage disequilibrium (LD):** non-random association of alleles at different loci, generated in hybrid zones by admixture and selection.

**Key Points**

- Parapatric speciation and hybrid zones are related but not identical: a hybrid zone is an observable geographic pattern; parapatric speciation is a hypothesized process that may or may not have produced it.
- Many hybrid zones arise from **secondary contact** after allopatric divergence rather than from in-situ parapatric divergence, so the two histories can be hard to distinguish.
- Identical present-day cline patterns can be produced by primary divergence along a gradient or by secondary contact **[Inference]**; distinguishing them requires demographic and phylogeographic analysis.

---

### Parapatric Speciation

#### The Conceptual Model

1. A widespread ancestral population occupies a continuous range spanning an environmental gradient (or a sharp habitat boundary).
2. **Divergent selection** favors different alleles or phenotypes in different parts of the range.
3. **Restricted dispersal** (isolation by distance) means individuals mate mostly with neighbors, so adjacent populations differ genetically.
4. Locally adapted populations on either side of the gradient accumulate differences.
5. Hybrids and migrants, being maladapted to one or both habitats, suffer reduced fitness.
6. Selection favors traits reducing mating across the boundary (**reinforcement**), further reducing gene flow.
7. Divergence culminates in reproductively isolated species that abut along a narrow contact zone.

```mermaid
flowchart TD
    A[Continuous ancestral population<br/>spanning an environmental gradient] --> B[Divergent selection<br/>across habitats]
    A --> C[Limited dispersal<br/>isolation by distance]
    B --> D[Local adaptation on each side]
    C --> D
    D --> E[Migrants and hybrids<br/>have reduced fitness]
    E --> F[Selection for assortative mating<br/>reinforcement]
    F --> G[Reduced gene flow]
    G --> H[Reproductively isolated species<br/>adjacent ranges, narrow hybrid zone]
```

#### Theoretical Conditions for Divergence with Gene Flow

For a single locus under divergent selection with selection coefficient $s$ and symmetric migration rate $m$, local adaptation is maintained when selection exceeds migration:

$$s > m$$

When $m > s$, gene flow swamps local adaptation and populations homogenize. Divergence is easiest when:

- Selection $s$ is strong
- Dispersal $m$ is low relative to habitat patch size
- Many loci contribute, each with modest effect, but with **tight linkage** or **reduced recombination** among them (e.g., within chromosomal inversions)
- A "**magic trait**" links ecological adaptation and mate choice (one trait causes both), avoiding the recombination problem

The recombination problem for coupled loci (ecological locus and mate-preference locus) is that recombination breaks down their association each generation:

$$D_{t+1} = D_t(1 - r)$$

where $D$ is linkage disequilibrium and $r$ is the recombination rate between loci.

#### Stepping-Stone and Continuous Models

- **Stepping-stone model:** discrete demes exchange migrants only with neighbors.
- **Continuous (isolation-by-distance) model:** individuals disperse in a continuous habitat with a characteristic dispersal distance $\sigma$ (the standard deviation of parent-offspring distance along a transect).

Under these models, the variance in allele frequency between populations increases with geographic distance, providing the raw material for parapatric divergence.

#### Empirical Evidence for Parapatric Divergence

**Example 1: Sweet vernal grass (*Anthoxanthum odoratum*) on mine tailings**

- Populations growing on heavy-metal-contaminated soils near mines evolved metal tolerance within a few decades.
- Tolerant plants on the mine flower at a different time from non-tolerant plants in adjacent pasture, producing partial temporal (prezygotic) isolation.
- Seed set on tolerant plants shows greater selfing, further reducing gene flow (Antonovics, 2006).

**Example 2: Monkeyflowers (*Mimulus guttatus*) on copper mines**

- Copper-tolerant populations adjacent to non-tolerant populations show strong postzygotic incompatibility linked to the tolerance locus (Macnair & Christie, 1983).

**Example 3: *Timema cristinae* stick insects**

- Green-striped and unstriped morphs adapted to two host plants (*Adenostoma* and *Ceanothus*); parapatric populations show divergent selection by predation and partial assortative mating.

**Example 4: Marine snail *Littorina saxatilis* (rough periwinkle)**

- "Crab" and "wave" ecotypes occupy adjacent microhabitats on the same shore, differing in shell size, shape, and behavior.
- Genomic islands of divergence, many associated with chromosomal inversions, persist despite substantial gene flow.

**Key Points**

- Metal-tolerance systems are among the best-supported cases of ecologically driven parapatric divergence because the selective agent and the gradient are directly measurable.
- Even when parapatric divergence is documented, ruling out a past allopatric phase is difficult, and stronger tests require phylogeographic and coalescent modeling.

---

### Hybrid Zones

#### Formation Pathways

```mermaid
flowchart TD
    A[Origins of hybrid zones] --> B[Secondary contact<br/>after allopatric divergence]
    A --> C[Primary intergradation<br/>in situ divergence along gradient]
    B --> D[Range expansion or barrier removal<br/>e.g., postglacial recolonization]
    C --> E[Divergent selection across environment<br/>clinal differentiation]
    D --> F[Contact and hybridization]
    E --> F
    F --> G{Maintenance mechanism}
    G --> H[Tension zone<br/>dispersal vs selection against hybrids]
    G --> I[Environmental-gradient zone<br/>selection tied to habitat]
    G --> J[Bounded hybrid superiority<br/>hybrids fitter in intermediate habitat]
    G --> K[Neutral diffusion<br/>zone widening over time]
```

**Secondary contact** is the most commonly inferred origin: postglacial range expansions from Pleistocene refugia brought previously separated lineages back into contact, and many European hybrid zones cluster in the same regions ("suture zones") **[Inference]**, consistent with shared historical drivers.

#### Types of Hybrid Zones by Maintenance Mechanism

| Type | Maintenance | Position | Typical width |
| --- | --- | --- | --- |
| Tension zone (endogenous selection) | Balance of dispersal and selection against hybrids (intrinsic incompatibilities) | Can move; tends to settle in density troughs or at barriers to dispersal | Narrow ($w \sim \sigma / \sqrt{s}$) |
| Environmental-gradient zone (exogenous selection) | Selection follows an environmental gradient | Tied to the environmental transition | Depends on gradient steepness |
| Bounded hybrid superiority | Hybrids are fitter than parents in intermediate habitat | Tied to the intermediate habitat | Can be wide within a specific habitat band |
| Mosaic zone | Patchy habitat, each form favored in its patch | Follows habitat patches | Fragmented pattern |
| Neutral zone | No selection; only diffusion | Widens with time as $\sqrt{t}$ | Widens without limit (unless collapse or fusion) |

#### Cline Theory

Cline theory provides quantitative tools to describe hybrid zones and infer selection.

**Cline width.** In a tension zone at equilibrium, the characteristic width $w$ (the inverse of the maximum slope of the cline) is

$$w \approx \frac{\sqrt{8}\,\sigma}{\sqrt{s}}$$

with $\sigma$ the root-mean-square dispersal distance per generation and $s$ the selection coefficient against hybrids (or against the wrong allele in the wrong environment), for a single locus under simple conditions. Commonly cited simplified forms use $w \approx \sigma/\sqrt{s}$ up to a constant; the exact constant depends on the fitness model **[Inference]**.

**Sigmoid cline.** The tanh cline model describes allele frequency $p$ at distance $x$ from the zone center:

$$p(x) = \frac{1}{2}\left[1 + \tanh\left(\frac{2(x - c)}{w}\right)\right]$$

where $c$ is the cline center and $w$ the width.

**Estimating selection from the cline.** Rearranging the width expression gives

$$s \approx \left(\frac{\sqrt{8}\,\sigma}{w}\right)^2 = \frac{8\sigma^2}{w^2}$$

so narrow clines relative to dispersal imply strong selection, and wide clines imply weak selection.

**Key Points**

- Width depends on the *balance* of dispersal and selection: doubling dispersal $\sigma$ at fixed selection doubles $w$.
- Because hybrid zone widths are typically small relative to species ranges, they imply substantial selection acting across the zone or recent contact.
- Widths of neutral markers versus selected markers differ: neutral alleles introgress farther, producing wider clines than selected loci.

#### Linkage Disequilibrium in Hybrid Zones

Hybrid zones generate strong LD because parental gene pools have distinct combinations of alleles and immigrants continually reintroduce them.

Across loci, the "effective selection" on a marker $s^*$ includes both direct selection on the locus and indirect selection via linkage to other loci under selection. The effective selection acting on a neutral marker linked to selected loci at recombination rate $r$ scales roughly as

$$s^* \approx s_{\text{direct}} + \sum_j \frac{s_j}{\text{(genetic distance factor depending on } r_j)}$$

Consequently, the total barrier to gene flow grows as more loci contribute to isolation, a phenomenon called the **coupling** of barrier loci **[Inference]** (Barton & Bengtsson, 1986; Barton & Hewitt, 1989).

Approximate LD generated between two loci by migration in a zone:

$$D \approx \frac{\sigma^2 \, \Delta p_1 \Delta p_2}{2 r} \cdot \left(\text{slope terms at zone center}\right)$$

where $\Delta p_i$ are allele-frequency differences across the zone at loci $i$; LD is inversely related to $r$ and can be used to estimate $\sigma$ and selection **[Inference: expression given qualitatively]**.

#### Coincidence and Concordance of Clines

- **Coincident clines:** clines for different loci share the same center.
- **Concordant clines:** clines share similar widths.
- Coincidence and concordance across many independent traits suggest a single underlying barrier (e.g., shared history or environmental cause) and are diagnostic of tension zones or long-standing contact.
- **Discordant clines** reveal differential introgression, indicating that some loci are under selection while others are neutral or advantageous in the foreign background (adaptive introgression).

---

### Outcomes of Hybridization

```mermaid
flowchart TD
    A[Secondary contact and hybridization] --> B{Fitness of hybrids and strength of isolation}
    B --> C[Strong selection against hybrids<br/>reinforcement]
    B --> D[Intermediate selection<br/>stable tension zone]
    B --> E[Weak or no selection<br/>introgression and blending]
    B --> F[Hybrids fitter in some habitats<br/>hybrid speciation possible]
    C --> G[Completion of speciation<br/>strong prezygotic isolation]
    D --> H[Persistent narrow hybrid zone<br/>two forms maintained]
    E --> I[Fusion into single lineage<br/>or extinction by hybridization]
    F --> J[Novel hybrid lineage<br/>e.g., homoploid hybrid speciation]
```

#### Reinforcement

Reinforcement is the evolution of increased prezygotic isolation in response to selection against maladaptive hybridization.

**Predicted signatures:**

- **Reproductive character displacement:** greater premating divergence between species in sympatry or near the zone than in allopatry.
- **Cascade reinforcement:** premating divergence in sympatry incidentally causes isolation between sympatric and allopatric populations of the same species.

**Classic case: *Ficedula* flycatchers**

- Pied (*F. hypoleuca*) and collared (*F. albicollis*) flycatchers hybridize on the Baltic islands (Öland, Gotland) and in central Europe.
- Female hybrids are sterile (Haldane's rule) and male hybrids have reduced fertility; in sympatry, pied flycatcher males are browner (less conspicuous) than allopatric males, reducing confusion with collared males (character displacement).

**Classic case: *Drosophila pseudoobscura* and *D. persimilis*** shows stronger behavioral isolation in sympatric than in allopatric populations, consistent with reinforcement.

**Key Points**

- Reinforcement is opposed by recombination between preference and hybrid-fitness loci and by gene flow from allopatric populations into the zone.
- Empirical support is stronger today than in the 1980s, but demonstrating that isolation *evolved because of* selection against hybrids (rather than incidental divergence) remains difficult **[Inference]**.

#### Fusion and Speciation Reversal

- Weak isolation can lead to **fusion**: two populations merge into a single hybrid swarm.
- Environmental change can cause **speciation reversal**, breaking down isolating barriers.
- **Example:** the Lake Victoria cichlid radiation, where increasing turbidity from eutrophication degraded color-based mate choice and produced hybridization among previously distinct species.
- **Example:** the Lake Constance stickleback (*Gasterosteus aculeatus*) lineages, which have shown genetic homogenization following environmental change and secondary contact **[Inference: reports attributing homogenization to anthropogenic change vary]**.

#### Extinction by Hybridization

Introgression from an abundant species can genetically swamp a rare one.

- **Example:** hybridization between native cutthroat trout (*Oncorhynchus clarkii*) and introduced rainbow trout (*O. mykiss*) has erased pure populations across parts of the western United States.

#### Adaptive Introgression

Beneficial alleles can cross species boundaries even where hybrids are generally unfit.

- ***Heliconius* butterflies:** wing-pattern alleles introgress across species, maintaining Müllerian mimicry.
- **Human–archaic hybridization:** Neanderthal- and Denisovan-derived alleles are retained in non-African human populations (e.g., a Denisovan-derived *EPAS1* variant conferring high-altitude adaptation in Tibetans).
- **Cichlids, sunflowers, and wild mice:** adaptive introgression of pesticide resistance (*Vkorc1* from *Mus spretus* to *M. musculus*).

#### Hybrid Speciation

Hybridization can itself create a new species, in two forms:

- **Allopolyploid hybrid speciation:** genome doubling after hybridization (e.g., *Tragopogon miscellus*, *Spartina anglica*).
- **Homoploid hybrid speciation:** a new lineage forms without changing ploidy, reproductively isolated from both parents.
  - **Example:** *Helianthus anomalus*, *H. deserticola*, and *H. paradoxus* sunflowers, derived from hybridization between *H. annuus* and *H. petiolaris*, adapted to extreme habitats (sand dunes, desert floor, salt marsh) that neither parent occupies.
  - **Example:** *Heliconius heurippa*, a butterfly with hybrid-derived wing pattern that acts as a mating cue, causing assortative mating (Mavárez et al., 2006).

---

### Classic Hybrid Zone Case Studies

#### 1. Fire-Bellied Toads (*Bombina bombina* × *B. variegata*)

- Narrow (~6 km wide) zone stretching across Central and Eastern Europe (thousands of km long).
- *B. bombina* inhabits lowland ponds; *B. variegata* inhabits upland puddles and ephemeral water.
- Zone is a **tension zone** with strong selection against hybrids (reduced viability and mating success) balanced against dispersal.
- Strong LD among unlinked markers (diagnostic allele associations) throughout the zone indicates ongoing selection and dispersal.
- The transect studies of Szymura and Barton provided foundational estimates of $\sigma$ and $s$ from cline widths.

#### 2. House Mouse (*Mus musculus musculus* × *M. m. domesticus*)

- Hybrid zone running roughly from Scandinavia to the Black Sea (about 2,500 km).
- Very narrow relative to range; strong barrier for some genomic regions (especially the X chromosome) and much weaker for autosomal loci.
- **Hybrid sterility gene *Prdm9*** (a histone methyltransferase controlling recombination hotspots) has been identified as a hybrid-sterility locus in laboratory crosses of these subspecies (Mihola et al., 2009).
- Illustrates that the sex chromosome often contributes disproportionately to reproductive isolation (**large-X effect**).

#### 3. Carrion Crow × Hooded Crow (*Corvus corone* × *C. cornix*)

- Narrow zone across Europe (e.g., Germany, Scotland, and northern Italy/Alps).
- Plumage differences (all black vs. gray-and-black) are controlled by a tiny fraction of the genome; the rest of the genome shows very low differentiation (Poelstra et al., 2014).
- Illustrates a **highly heterogeneous genomic landscape**: strong barrier at a few loci, porous elsewhere.
- Assortative mating on plumage maintains the zone.

#### 4. *Heliconius* Mimicry Zones

- *H. erato* and *H. melpomene* show parallel geographic races with narrow hybrid zones between races differing in wing pattern.
- Selection (predation-driven, frequency-dependent) maintains narrow zones; cline widths reflect selection strength on pattern loci.
- Genes regulating pattern include *optix* (red), *WntA*, *cortex*, and *aristaless* **[Inference: gene-to-pattern assignments are well established but details vary between taxa]**.

#### 5. Mosaic Zone in Field Crickets (*Gryllus firmus* × *G. pennsylvanicus*)

- Mosaic pattern following soil type: *G. firmus* on sandy soils, *G. pennsylvanicus* on loam.
- Asymmetric gametic isolation and hybrid breakdown.
- Shows how patchy environments produce mosaic rather than linear hybrid zones.

#### 6. Sympatric/Parapatric Sculpin, Stickleback, and Whitefish Pairs

- Lake benthic-limnetic stickleback pairs (*Gasterosteus aculeatus*) in British Columbia coexist in the same lake with limited hybridization, maintained by ecological and behavioral isolation; often interpreted as products of double invasion (secondary contact) **[Inference]**.

---

### Genomics of Hybrid Zones

#### Genomic Clines

Genomic cline analysis (e.g., Gompert & Buerkle, 2011) models each locus's ancestry as a function of genome-wide hybrid index $h$, letting loci depart from neutral expectations:

- Loci with steeper clines than the genome average resist introgression (barrier loci).
- Loci with shallower clines than the average introgress freely (potential adaptive introgression).

The hybrid index is

$$h = \frac{\text{number of alleles derived from parent 1}}{\text{total number of alleles typed}}$$

Analysis tools: `bgc` (Bayesian genomic cline), `ELAI`, `RFMix`, `ADMIXTURE`, `STRUCTURE`, `NewHybrids`, `HIest`, and `hzar` (R package for fitting geographic cline models).

#### Genomic Islands and Heterogeneous Differentiation

Under divergence with gene flow, differentiation is heterogeneous across the genome.

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

- Peaks of $F_{ST}$ ("islands of divergence") contain loci resisting introgression.
- **Caveat:** low recombination and background selection can also generate $F_{ST}$ peaks without reduced gene flow. Absolute divergence $d_{XY}$ and measures of introgression such as Patterson's $D$ (ABBA–BABA) help distinguish gene flow from shared ancestral variation.

ABBA–BABA test for introgression among four taxa (P1, P2, P3, outgroup O):

$$D = \frac{n_{ABBA} - n_{BABA}}{n_{ABBA} + n_{BABA}}$$

- $D = 0$: no excess allele sharing (consistent with incomplete lineage sorting alone)
- $D \ne 0$: excess sharing between P3 and P2 or P1, consistent with introgression.

#### Reduced-Recombination Architectures

- **Chromosomal inversions** suppress recombination in heterokaryotypes, preserving multi-locus adaptive combinations. Documented in *Littorina*, *Heliconius numata* (supergene *P*), *Drosophila*, and sticklebacks.
- **Sex chromosomes** show reduced recombination and often contribute disproportionately to isolation.
- **Centromeric and pericentromeric regions** with low recombination frequently show elevated divergence.

#### Distinguishing Primary Divergence from Secondary Contact

Demographic model comparison using genome-wide data is the standard approach.

| Model | Description | Expected genomic signature |
| --- | --- | --- |
| Strict isolation (SI) | No gene flow since split | Uniformly low shared polymorphism |
| Isolation with migration (IM) | Continuous gene flow since split | Shared polymorphism across the genome; smaller islands |
| Ancient migration (AM) | Gene flow early, then isolation | Shared polymorphism, but fixed differences accumulate later |
| Secondary contact (SC) | Isolation, then recent gene flow | Islands of divergence with a mosaic of gene flow; long shared haplotype blocks |

Fitting tools: $\partial a \partial i$, `fastsimcoal2`, `DILS`, ABC pipelines, and `IMa2`. Model selection is sensitive to assumptions (e.g., background selection, variable recombination), so results can vary with method **[Inference]**.

---

### Quantitative Worked Examples

#### Example 1: Estimating Selection from a Cline

A hybrid zone transect finds a cline in a diagnostic marker with width $w = 12$ km. Dispersal is estimated from mark-recapture as $\sigma = 1.5$ km per generation.

Using $s \approx 8\sigma^2 / w^2$:

$$s \approx \frac{8 \times (1.5)^2}{(12)^2} = \frac{8 \times 2.25}{144} = \frac{18}{144} = 0.125$$

The effective selection against the marker is approximately $s \approx 0.125$, representing the combined effect of direct and linked selection across the genome. **[Inference]** The result holds under the simple single-locus tension-zone model; real values depend on the number of loci and selection type.

#### Example 2: Cline Fit

Center $c = 0$ km, width $w = 12$ km. Allele frequency at $x = 6$ km:

$$p(6) = \frac{1}{2}\left[1 + \tanh\left(\frac{2 \times 6}{12}\right)\right] = \frac{1}{2}\left[1 + \tanh(1)\right]$$

With $\tanh(1) \approx 0.7616$:

$$p(6) \approx \frac{1}{2}(1.7616) = 0.8808$$

So the allele reaches approximately 88% frequency 6 km from the center.

#### Example 3: Hybrid Zone Age from Linkage Disequilibrium (Qualitative)

In a hybrid zone, LD between unlinked loci decays by a factor of $(1 - r)$ per generation, with $r = 0.5$ for unlinked loci. Strong LD among unlinked loci in the zone center therefore indicates continued dispersal-driven input from parentals rather than persistence of ancestral associations, and can be used together with the standard deviation of dispersal to estimate $\sigma$ (Barton & Gale, 1993).

#### Example 4: Simulating a Tension Zone

```python
import numpy as np

def simulate_tension_zone(n_demes=201, s=0.1, m=0.2, generations=2000):
    """
    One-locus, two-allele stepping-stone model with selection against
    heterozygotes (underdominance, an endogenous tension zone).
    Allele frequency p in each deme. Left half starts p=0, right half p=1.
    m: fraction of individuals exchanged with each neighbor pair (nearest-neighbor).
    s: selection against heterozygotes (fitness of Aa = 1 - s).
    """
    p = np.where(np.arange(n_demes) < n_demes // 2, 0.0, 1.0)

    for _ in range(generations):
        # Selection: fitnesses AA=1, Aa=1-s, aa=1
        q = 1 - p
        w_bar = p**2 + 2 * p * q * (1 - s) + q**2
        p = (p**2 + p * q * (1 - s)) / w_bar

        # Migration to nearest neighbors (reflecting boundaries)
        p_new = p.copy()
        p_new[1:-1] = (1 - m) * p[1:-1] + (m / 2) * (p[:-2] + p[2:])
        p_new[0] = (1 - m / 2) * p[0] + (m / 2) * p[1]
        p_new[-1] = (1 - m / 2) * p[-1] + (m / 2) * p[-2]
        p = p_new

    return p

p_final = simulate_tension_zone()

# Estimate width: inverse of maximum slope
slope = np.abs(np.gradient(p_final))
width = 1.0 / slope.max()
print(f"Estimated cline width (in deme units): {width:.1f}")
```

**Output** (illustrative; the numerical value depends on $s$, $m$, and the number of generations)



```
Estimated cline width (in deme units): ~5-10
```

**Interpretation:** Increasing $s$ narrows the cline; increasing $m$ widens it, consistent with $w \propto \sigma/\sqrt{s}$. Underdominant tension zones are also expected to be trapped by local density troughs or dispersal barriers, so the zone's position is not fixed by the parameters alone **[Inference]**.

---

### Analytical Workflow for a Hybrid Zone Study

```mermaid
flowchart TD
    A[Define study system and transect] --> B[Sample individuals along transect<br/>record location, phenotype]
    B --> C[Genotype diagnostic markers<br/>SNPs or whole genome]
    C --> D[Compute hybrid index and heterozygosity<br/>triangle plots]
    D --> E[Fit geographic clines<br/>hzar: center and width]
    E --> F[Estimate dispersal sigma<br/>mark-recapture or LD-based]
    F --> G[Infer selection s from width]
    G --> H[Genomic cline analysis<br/>barrier vs introgressing loci]
    H --> I[Demographic modeling<br/>SI vs IM vs SC]
    I --> J[Reproductive isolation assays<br/>mate choice, hybrid fitness]
    J --> K[Interpret outcome<br/>reinforcement, stable zone, fusion]
```

**Checklist**

1. Establish a transect perpendicular to the zone with adequate spatial replication.
2. Score diagnostic loci (fixed or nearly fixed differences in parental populations).
3. Compute hybrid index $h$ and interspecific heterozygosity to classify individuals (parentals, F1, F2, backcrosses).
4. Fit clines (center $c$, width $w$) with `hzar` and compare models by likelihood or AIC.
5. Estimate $\sigma$ from mark-recapture, parent-offspring assignment, or LD.
6. Compare cline widths among loci (concordance and coincidence).
7. Identify barrier loci with genomic clines and outlier scans.
8. Test for reinforcement (compare mating preferences in sympatry versus allopatry).
9. Model demographic history to separate primary divergence from secondary contact.

---

### Comparison of Related Concepts

| Feature | Parapatric speciation | Hybrid zone | Reinforcement | Tension zone |
| --- | --- | --- | --- | --- |
| Category | Speciation mode (process) | Geographic pattern | Selection process | Type of hybrid zone |
| Requires hybridization | Yes (limited gene flow) | Yes (definitional) | Yes (hybrids must be unfit) | Yes |
| Key force | Divergent selection vs migration | Dispersal + selection | Selection against hybrids | Dispersal vs endogenous selection |
| Primary output | Isolated species with adjacent ranges | Cline in traits and alleles | Enhanced prezygotic isolation | Narrow, stable zone |
| Main evidence | Ecological gradient plus local adaptation | Transect data, cline fits | Reproductive character displacement | Concordant, coincident clines |

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Hybrid zones prove parapatric speciation | Most are inferred to arise from secondary contact; primary divergence needs explicit demographic evidence |
| All hybridization is evolutionarily harmful | Hybridization can produce adaptive introgression and even new species |
| A narrow zone always means strong selection | Narrow zones can also reflect recent contact or very low dispersal |
| Reinforcement is common and well-proven | Support exists but remains debated; recombination undermines it |
| The genome is uniformly permeable or impermeable | Permeability varies strongly across loci (islands of divergence, semipermeable barriers) |
| Hybrid zones are static | Zones can move, widen, narrow, or collapse over time |

---

### Study Questions

1. How does the condition $s > m$ constrain parapatric divergence, and why do magic traits or inversions help?
2. Compare tension zones and environmental-gradient zones: what would you expect to happen to each if a dispersal barrier were removed?
3. A cline for a neutral marker is wider than a cline for a diagnostic selected locus. Explain why.
4. Given $\sigma = 2$ km and a cline width $w = 20$ km, estimate the effective selection $s$ using $s \approx 8\sigma^2/w^2$.
5. Describe how genomic cline analysis identifies barrier loci versus adaptive introgression.
6. How would you distinguish primary parapatric divergence from secondary contact using genomic data?
7. Explain the *Ficedula* flycatcher case as evidence for reinforcement and its limitations.

---

**Conclusion**

Parapatric speciation describes divergence between adjacent populations under limited gene flow, where divergent selection and restricted dispersal outweigh the homogenizing effect of migration. Hybrid zones are the observable geographic sites where such populations (or populations that diverged elsewhere and later came into contact) meet and exchange genes. Cline theory converts spatial genetic patterns into estimates of dispersal and selection, while genomic tools reveal a heterogeneous landscape in which a small number of barrier loci maintain species differences amid otherwise permeable genomes. Outcomes of hybridization range from reinforcement and stable tension zones to fusion, extinction by hybridization, adaptive introgression, and hybrid speciation. **[Inference]** Distinguishing true primary parapatric speciation from secondary contact remains a central challenge, and the relative importance of each in generating biodiversity is still under active investigation.

**Related Topics**

- Reinforcement and reproductive character displacement
- Dobzhansky–Muller incompatibilities and Haldane's rule
- Ecological speciation and magic traits
- Chromosomal inversions and supergenes in speciation
- Adaptive introgression and horizontal gene exchange among species
- Homoploid and allopolyploid hybrid speciation
- Phylogeography and Pleistocene refugia (suture zones)
- Population genomic methods: ABBA–BABA, $F_{ST}$ vs $d_{XY}$, demographic inference
- Adaptive radiation and species flocks
- Macroevolutionary patterns: diversification rates, extinction, and mass extinctions