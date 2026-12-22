## Parapatric Speciation

### Definition and Scope

**Parapatric speciation** (from Greek *para*, "beside," and *patra*, "homeland") is a mode of speciation in which a new species arises from populations that occupy **adjacent, contiguous geographic ranges** with a narrow zone of contact, so that **gene flow** (the transfer of alleles between populations through migration and interbreeding) is reduced but not eliminated. There is no complete physical barrier. Instead, divergence is driven by **strong divergent selection** across an environmental gradient or discontinuity, often together with limited dispersal, so that populations adapt to different local conditions while still exchanging some migrants at their shared border.

Parapatric speciation occupies an intermediate position on the **geographic continuum of speciation**. At one end, allopatric speciation proceeds with essentially no gene flow. At the other end, sympatric speciation proceeds within a single, spatially overlapping population. In the parapatric case, populations are spatially structured and are neither fully separated nor fully mixed.

The model was developed by authors including **Mayr**, **White**, **Endler**, and **Gavrilets**, and it is closely linked to the theory of **clines** (gradual geographic changes in allele frequency or phenotype) and **hybrid zones**. Its empirical importance is debated because a parapatric pattern observed today can result from either primary divergence in contact or **secondary contact** after allopatric divergence.

**Key Points**

- Adjacent populations diverge across an environmental gradient or sharp habitat boundary while exchanging limited gene flow.
- Divergent selection must be strong enough to counter the homogenizing effect of migration.
- Reproductive isolation can be reinforced by selection against hybrids in the contact zone.
- Clines and hybrid zones are the principal empirical signatures.
- Distinguishing true parapatric (primary) divergence from secondary contact after allopatry is the central inferential challenge.
- Geographic modes of speciation form a continuum, and many real cases involve mixed histories.

### Conceptual Background

**Environmental gradients and discontinuities.** Many species occupy ranges that span gradients such as temperature, altitude, salinity, moisture, or soil chemistry. Populations at different points along the gradient experience different selective pressures. Abrupt discontinuities (for example, a soil boundary or a habitat ecotone) produce especially steep selection gradients.

**Isolation by distance.** In species with limited dispersal, genetic similarity declines with geographic distance because gene flow occurs mainly between neighbors. This spatial structure lets distant populations diverge even without a barrier, a pattern called **isolation by distance (IBD)**.

**Clines.** A cline is a gradient in a measurable character (allele frequency, morphology, behavior) across geographic space. Clines can be maintained by selection that varies across the gradient, by a balance between dispersal and selection, or can arise transiently from secondary contact.

**Hybrid zones.** A hybrid zone is a region where genetically distinct populations meet and produce hybrids. In a **tension zone**, the zone is maintained by a balance between dispersal of parental types into the zone and selection against hybrids. In an **environmentally dependent (bounded hierarchical) zone**, the position of the zone follows an ecological boundary.

**Gene flow versus selection.** The central quantitative issue is whether local adaptation can persist in spite of migration. Divergence is favored when selection is strong, migration is weak, and the genetic basis of adaptation is concentrated in few loci of large effect or in tightly linked blocks.

### Core Mechanism

1. **Initial state:** A species occupies a continuous range that spans two or more distinct environments.
2. **Divergent selection:** Different alleles or phenotypes are favored in each environment.
3. **Limited gene flow:** Dispersal is restricted enough (or selection strong enough) that locally adapted alleles are not swamped by immigrants.
4. **Cline steepening:** Allele-frequency clines at loci under selection become steep at the habitat boundary.
5. **Reduced hybrid fitness:** Hybrids and migrants between habitats are maladapted, so selection acts against them.
6. **Accumulation of isolation:** Prezygotic barriers (habitat preference, assortative mating, temporal shifts) and postzygotic barriers accumulate, and **reinforcement** may strengthen prezygotic isolation.
7. **Completion:** Gene flow between the two forms falls to a level at which they behave as distinct species, with a narrow zone of contact or hybridization.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Parapatric Speciation Along a Gradient (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Parapatric Speciation Along a Gradient (svg_diagram)</text>
<text x="380" y="56" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">1. Continuous range across an environmental gradient</text>
<rect x="60" y="70" width="640" height="56" rx="8" fill="url(#grad1)" stroke="#555555" stroke-width="2" />
<text x="150" y="103" text-anchor="middle" font-size="12" fill="#10304d">Habitat A</text>
<text x="610" y="103" text-anchor="middle" font-size="12" fill="#0f3a1b">Habitat B</text>
<text x="380" y="103" text-anchor="middle" font-size="12" fill="#222222">Gradient</text>
<text x="380" y="164" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">2. Divergent selection and reduced gene flow</text>
<rect x="60" y="178" width="290" height="56" rx="8" fill="#9ec9f0" stroke="#1f5f99" stroke-width="2" />
<rect x="410" y="178" width="290" height="56" rx="8" fill="#8fd19e" stroke="#2e7d43" stroke-width="2" />
<rect x="350" y="178" width="60" height="56" fill="#f4e3a1" stroke="#9c8a2f" stroke-width="2" stroke-dasharray="5,4" />
<text x="205" y="211" text-anchor="middle" font-size="12" fill="#10304d">Population A</text>
<text x="555" y="211" text-anchor="middle" font-size="12" fill="#0f3a1b">Population B</text>
<text x="380" y="206" text-anchor="middle" font-size="10" fill="#4a3d05">Contact</text>
<text x="380" y="220" text-anchor="middle" font-size="10" fill="#4a3d05">zone</text>
<path d="M 330 252 L 430 252" stroke="#333333" stroke-width="2" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<text x="380" y="270" text-anchor="middle" font-size="11" fill="#333333">Limited gene flow</text>
<rect x="60" y="290" width="640" height="48" rx="6" fill="#f3f3f3" stroke="#999999" />
<text x="380" y="311" text-anchor="middle" font-size="12" fill="#222222">Selection against hybrids and migrants steepens clines and can favor reinforcement</text>
<text x="380" y="328" text-anchor="middle" font-size="11" fill="#555555">Schematic only; sizes and positions are not to scale</text>
</svg>

### Population-Genetic Foundations

#### Migration-Selection Balance

When a locally adapted allele is favored in one habitat and disfavored in the other, migration introduces the unfavored allele. For a single locus with selection coefficient $s$ against the maladapted allele and migration rate $m$, divergence can be maintained at equilibrium only if selection is stronger than migration. A commonly used approximation (for a two-deme model with symmetric selection) is:

$$s > m$$

The exact threshold depends on dominance, the number of loci, and the model, so this inequality is a rule of thumb rather than a precise criterion.

#### Cline Width

For a locus under diversifying selection in a continuous habitat, the characteristic width of a stable cline is approximately:

$$w \approx \frac{\sigma}{\sqrt{s}}$$

where $\sigma$ is the root-mean-square **dispersal distance** per generation (the standard deviation of parent-offspring distance along one axis) and $s$ is the strength of selection against the maladapted allele. This relationship is derived from the classical cline model of Haldane and Fisher, with variants depending on the type of selection. Stronger selection or shorter dispersal produces a narrower cline, while weaker selection or longer dispersal produces a broader one.

#### Tension Zone Width

For a hybrid zone maintained by selection against hybrids, a standard estimate of zone width is:

$$w \approx \frac{\sigma}{\sqrt{s^{*}}}$$

where $s^{*}$ is the effective selection against hybrid genotypes acting on the whole genome (the sum across loci of selection against alleles in the foreign genetic background, which in the multi-locus case includes the effect of linkage disequilibrium). This yields a way to estimate selection from observed cline width and dispersal [Inference: estimates assume a stable equilibrium and are sensitive to uncertain dispersal estimates].

#### Linkage Disequilibrium and the Barrier to Gene Flow

When two populations differ at many loci, hybrids carry mixed combinations, and **linkage disequilibrium** (LD, the nonrandom association of alleles across loci) builds up in the contact zone. LD means selection on any one locus is felt by linked loci, so the barrier to gene flow across the genome is stronger than selection at any single locus implies.

#### Gene Flow Versus Drift

In the classical island model, neutral differentiation depends on the product $N_e m$:

$$F_{ST} \approx \frac{1}{1 + 4N_e m}$$

The coefficient depends on the model assumed, so this is an approximation. When $N_e m \gg 1$, neutral divergence is prevented, and any observed differentiation must be maintained by selection acting on specific loci or genomic regions. Under isolation by distance in a one-dimensional habitat, genetic differentiation between populations rises approximately linearly with geographic distance.

#### Fixation Index

The fixation index $F_{ST}$ is the standard measure of differentiation:

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

Here $H_T$ is expected heterozygosity of the total population and $H_S$ is mean expected heterozygosity within subpopulations. Values range from $0$ (no differentiation) to $1$ (complete differentiation). In parapatric systems, $F_{ST}$ is typically **heterogeneous** across the genome, with high values at loci under divergent selection and low values elsewhere.

### Evolutionary Forces Driving Divergence

**Divergent natural selection.** Differing habitats favor different alleles or traits, such as heavy metal tolerance, drought tolerance, body color, or beak size. This is the principal driver in parapatric speciation and is the basis for **ecological speciation**.

**Selection against migrants and hybrids.** Immigrants are maladapted to the local environment (**immigrant inviability**), and hybrids may be intermediate and therefore poorly adapted to either habitat (**extrinsic postzygotic isolation**) or may suffer intrinsic incompatibilities.

**Reinforcement.** If hybrids have lower fitness, selection favors alleles that reduce hybridization. Prezygotic isolation then strengthens near the contact zone. Reinforcement is theoretically plausible, but its overall importance is debated because recombination can break down associations between mating-preference and ecological alleles.

**Assortative mating and magic traits.** Isolation is facilitated when a trait under divergent ecological selection also influences mate choice (a **magic trait**), or when habitat preference causes mating to occur preferentially within habitats. Because the ecological and mating components are encoded by the same loci, recombination does not separate them.

**Sexual selection.** Divergence in mate preferences and signals across the gradient can contribute to prezygotic isolation.

**Genomic architecture.** Chromosomal inversions, tightly linked clusters, and regions of low recombination can protect combinations of locally adapted alleles from being broken up by gene flow. **Genomic islands of divergence** are regions of high differentiation against a lower-differentiation background, although several processes besides selection against gene flow can produce such patterns.

**Bateson–Dobzhansky–Muller incompatibilities (BDMIs).** Independent substitutions in each population can generate incompatible interactions in hybrids, adding intrinsic postzygotic isolation. In the ancestral genotype $aabb$, allele $A$ may arise in one population ($AAbb$) and $B$ in the other ($aaBB$), while hybrids carrying both could suffer reduced fitness.

### Types of Parapatric Divergence Settings

#### Clinal (Gradient) Speciation

Populations diverge along a smooth environmental gradient, such as altitude, latitude, or salinity. Selection varies continuously, so a cline in phenotype arises, and the central region may become a zone of reduced hybrid fitness. Divergence results from the combined effect of local selection and restricted dispersal.

#### Stepping-Stone Models

Populations are arranged in a linear or lattice array and exchange migrants only with immediate neighbors. Gene flow declines with distance, which allows the two ends of an extended range to diverge. Theoretical work shows speciation can proceed under such models, especially with divergent selection and assortative mating.

#### Habitat-Mosaic and Ecotone Settings

Adjacent patches of contrasting habitat, such as contaminated and uncontaminated soil, produce sharp selection gradients over short distances. Divergence can occur over very small spatial scales.

#### Chromosomal Speciation (Stasipatric Model)

White's **stasipatric speciation** model proposed that a new chromosomal rearrangement (for example, a Robertsonian fusion) arises in the interior of a range, spreads, and causes reduced fertility in heterozygotes with the ancestral form, creating a parapatric contact. The model is based on work with Australian morabine grasshoppers. Its general importance is debated because underdominant rearrangements are difficult to fix, and alternative explanations (such as secondary contact) have been proposed [Inference: support varies among cases].

### Reproductive Isolating Barriers

| Category | Barrier | Role in a parapatric setting |
| --- | --- | --- |
| Prezygotic | Habitat (ecological) isolation | Individuals prefer or are confined to their native habitat |
| Prezygotic | Temporal isolation | Flowering or breeding times shift between habitats |
| Prezygotic | Behavioral isolation | Mate preferences and signals diverge, possibly reinforced in the contact zone |
| Prezygotic | Mechanical and gametic isolation | Changes in reproductive structures or gamete recognition proteins |
| Postzygotic | Immigrant and extrinsic hybrid inviability | Migrants and hybrids are poorly adapted to either habitat |
| Postzygotic | Intrinsic hybrid inviability or sterility | Result of BDMIs and chromosomal differences |
| Postzygotic | Hybrid breakdown | Reduced fitness in later hybrid generations |

### Parapatric Versus Secondary Contact

A key problem in the field is that present-day parapatric distributions can arise in two ways:

- **Primary divergence with gene flow (parapatric speciation):** Divergence begins and proceeds in the presence of gene flow.
- **Secondary contact:** Populations diverge in allopatry and then expand into contact.

```mermaid
flowchart TD
    A["Observed parapatric distribution with a hybrid zone"] --> B{"Origin of divergence?"}
    B -->|"Primary divergence with gene flow"| C["Parapatric speciation"]
    B -->|"Allopatric divergence, then range expansion"| D["Secondary contact"]
    C --> E["Expected: gene flow throughout divergence, heterogeneous genomic differentiation"]
    D --> F["Expected: gene flow only after contact, divergence across much of genome"]
    E --> G["Test with demographic inference"]
    F --> G
    G --> H["Compare isolation with migration versus secondary contact models"]
```

**Interpretation.** Demographic modeling can compare scenarios (continuous migration since the split, isolation followed by secondary contact, isolation with no migration). Secondary contact predicts a period of no gene flow followed by recent migration, while ongoing gene flow since the split predicts continuous migration. Even so, distinguishing these scenarios is statistically challenging, and many empirical studies find support for secondary contact [Inference: results depend on data and model assumptions].

### Comparison with Other Geographic Modes

| Feature | Allopatric | Peripatric | Parapatric | Sympatric |
| --- | --- | --- | --- | --- |
| Geographic relationship | Separated ranges | Small isolate at or beyond range edge | Adjacent ranges with a narrow contact zone | Overlapping ranges |
| Gene flow during divergence | None or minimal | None or minimal | Reduced but present | Potentially high |
| Main driver | Drift, selection, mutation accumulation | Founder effect, drift, novel selection | Divergent selection along a gradient or boundary | Disruptive selection with assortative mating, or polyploidy |
| Characteristic pattern | Geographic barrier | Small isolate, parent possibly paraphyletic | Clines and hybrid zones | Ecological or host divergence within one area |
| Main challenge | Showing complete isolation | Persistence of tiny populations | Distinguishing from secondary contact | Overcoming recombination |

### Empirical Evidence and Case Studies

**Anthoxanthum odoratum (sweet vernal grass) on mine tailings.** Populations growing on soils contaminated with heavy metals (for example, from mines) evolved metal tolerance over short distances, while adjacent populations on uncontaminated soil did not. The tolerant populations also showed shifts in flowering time that reduce cross-pollination with neighbors. This work (Antonovics and colleagues) is a classic illustration of divergence with gene flow and early prezygotic isolation, though complete speciation has not occurred.

**Agrostis tenuis (bent grass).** Metal-tolerant and non-tolerant populations adjacent to mines show similar divergence with partial reproductive isolation by flowering time and reduced selfing differences.

**Mimulus guttatus (monkeyflower).** Populations on copper-contaminated soils show tolerance, and gene flow with adjacent populations has been studied in the context of local adaptation and incipient isolation.

**Littorina saxatilis (rough periwinkle).** Ecotypes adapted to wave-exposed (crab-free) and sheltered (crab-rich) shores occur on very small spatial scales and show divergence in shell shape, size, and behavior with partial assortative mating. Genomic work has identified chromosomal inversions associated with ecotype differences. The system is widely studied for ecological divergence despite gene flow, though the role of past allopatry remains an open question.

**Ficedula flycatchers (hybrid zones).** Collared and pied flycatchers form a narrow zone of overlap in Europe, with selection against hybrids and evidence of reinforcement of plumage and song differences in sympatry. The history combines allopatric divergence and secondary contact.

**Bombina (fire-bellied toads).** *Bombina bombina* and *B. variegata* meet in a long, narrow hybrid zone across Europe that follows habitat differences (lowland ponds versus upland streams). The zone is a classic tension zone, and the species diverged in allopatry before contact, so it illustrates secondary contact more than primary parapatric speciation.

**Heliconius butterflies.** Closely related species and races form hybrid zones where wing-pattern alleles introgress, and wing pattern functions as a magic trait because it influences both predator avoidance and mate choice. Some of these cases illustrate parapatric divergence and the role of genomic regions under selection.

**Ensatina salamanders and greenish warblers.** Both are ring-species examples that involve chains of populations with parapatric contact at the ends. Interpretations of their history vary and are debated.

**Anolis lizards.** Some studies of *Anolis* in Central America report divergence across ecotones between forest and open habitat, with parapatric populations that differ in morphology and show reduced gene flow, consistent with ecological selection across habitat boundaries [Inference: relative contributions of selection and past isolation vary among studies].

**African cichlid and other fish.** Divergence along depth or habitat gradients in lakes has been proposed as an example of parapatric or microallopatric divergence, but demonstrating the absence of past allopatry is difficult.

**Dendrobates (poison frogs) and Podarcis (wall lizards).** Color-morph and lineage contact zones have been analyzed for cline structure and selection, though details vary among systems.

### Experimental and Analytical Approaches

**Cline analysis.** Fit allele-frequency and phenotype clines (for example, using sigmoid cline models and maximum likelihood) to estimate cline center and width. Concordant, coincident clines at many loci suggest a barrier to gene flow, and narrow widths imply strong selection relative to dispersal.

**Transects across contact zones.** Sampling along a geographic transect through the zone provides data on genotype frequencies and linkage disequilibrium. High LD in the center of the zone indicates a barrier to gene flow.

**Reciprocal-transplant experiments.** Moving individuals between habitats and measuring fitness tests for local adaptation and selection against migrants.

**Common-garden experiments.** Raising individuals under shared conditions separates genetic from environmental effects.

**Crossing experiments.** Controlled crosses measure hybrid viability and fertility and map loci contributing to incompatibilities (QTL mapping, genome-wide association).

**Mate-choice trials.** Choice and no-choice assays measure assortative mating between forms.

**Mark-recapture and dispersal estimation.** Direct estimates of $\sigma$ are required to interpret cline widths.

**Experimental evolution.** Replicate laboratory populations maintained in adjacent patches with limited migration under divergent selection test the conditions under which divergence persists. Outcomes vary with the system and protocol.

### Detecting Parapatric Divergence in Genomic Data

- **Population structure analyses:** Principal component analysis (PCA), ADMIXTURE/STRUCTURE-type clustering, and $F_{ST}$ scans identify genetic groups and admixed individuals.
- **Genomic cline analysis:** Methods estimate how the ancestry of individual loci changes relative to the genome-wide hybrid index, identifying loci that resist introgression (candidate barrier loci).
- **Demographic inference:** Coalescent-based approaches (isolation-with-migration, site frequency spectrum methods, approximate Bayesian computation) compare models with and without ancestral isolation.
- **Genomic landscape of divergence:** Heterogeneous $F_{ST}$ and $d_{XY}$ across the genome can reflect barrier loci. Because background selection, selective sweeps in low-recombination regions, and variation in diversity can produce similar patterns, interpretation requires caution.
- **Introgression tests:** Patterson's $D$ statistic ("ABBA–BABA") detects gene flow among populations:

$$D = \frac{n_{ABBA} - n_{BABA}}{n_{ABBA} + n_{BABA}}$$

A $D$ significantly different from $0$ suggests gene flow between a third lineage and one of two sister lineages, as opposed to incomplete lineage sorting alone.

- **Absolute divergence $d_{XY}$:** Unlike $F_{ST}$, it is not directly affected by within-population diversity, so it helps separate barrier loci (elevated $d_{XY}$) from regions of reduced diversity (elevated $F_{ST}$ but not $d_{XY}$).
- **Linkage disequilibrium in hybrid zones:** Elevated LD among unlinked loci in the zone center indicates a barrier to gene flow.

### Example: Simulating a Cline Under Migration and Selection

The following Python script models a one-dimensional array of demes (a stepping-stone model) with a single locus under divergent selection: allele $A$ is favored on the left half and allele $a$ on the right half. It iterates deterministic migration followed by selection and reports the resulting allele-frequency cline and an estimate of its width.

```python
import numpy as np

def simulate_cline(n_demes=101, m=0.1, s=0.05, generations=3000):
    """Deterministic stepping-stone cline under divergent selection.

    p[i]: frequency of allele A in deme i.
    Selection (additive): A has fitness 1+s in left half, 1 in right half
    (and the reverse for a) -- i.e., relative advantage swaps at the midpoint.
    Migration: each deme exchanges a fraction m with its two neighbors.
    """
    p = np.where(np.arange(n_demes) < n_demes // 2, 0.99, 0.01)
    mid = n_demes // 2

    for _ in range(generations):
        # Migration step (reflecting boundaries)
        left = np.roll(p, 1)
        right = np.roll(p, -1)
        left[0] = p[0]
        right[-1] = p[-1]
        p = (1 - m) * p + (m / 2) * (left + right)

        # Selection step: relative fitness of A is 1+s on the left, 1-s on the right
        wA = np.where(np.arange(n_demes) < mid, 1 + s, 1 - s)
        wa = np.where(np.arange(n_demes) < mid, 1 - s, 1 + s)
        wbar = p * wA + (1 - p) * wa
        p = p * wA / wbar

    return p

def cline_width(p):
    """Width = 1 / maximum slope of the cline (a standard definition)."""
    slope = np.abs(np.gradient(p))
    return 1.0 / slope.max()

for m in [0.02, 0.1, 0.4]:
    p = simulate_cline(m=m)
    print(f"m = {m:<5} cline width (demes) = {cline_width(p):.1f}")
```

**Output**

Exact values depend on the parameters and the discretization. The expected qualitative pattern, derived from cline theory and not from a recorded run, is:



```
m = 0.02   cline width: narrow (a few demes)
m = 0.1    cline width: intermediate
m = 0.4    cline width: broad (several times wider than at m = 0.02)
```

Width increases with migration, consistent with $w \propto \sigma/\sqrt{s}$ (larger dispersal broadens the cline, and larger selection narrows it). This model is deterministic and single-locus, and it omits drift, linkage disequilibrium among loci, assortative mating, and the evolution of reproductive isolation, so it illustrates the migration-selection balance rather than speciation itself.

### Common Misconceptions

- **Misconception:** Parapatric speciation requires a physical barrier. **Correction:** Populations are adjacent with no complete barrier, and divergence is maintained by selection against gene flow, often at an ecological boundary.
- **Misconception:** Any parapatric pair arose by parapatric speciation. **Correction:** Many contact zones result from secondary contact after allopatric divergence, and distinguishing the two requires demographic or comparative evidence.
- **Misconception:** Gene flow always prevents divergence. **Correction:** Divergence at loci under strong selection can persist despite gene flow, while the rest of the genome remains similar.
- **Misconception:** A hybrid zone means speciation has failed. **Correction:** Stable hybrid zones can coexist with distinct species, and many involve strong barriers to gene flow in most of the genome.
- **Misconception:** Reinforcement is a common and well-established outcome of contact. **Correction:** It is theoretically possible and has support in some systems, but its overall frequency is debated.
- **Misconception:** Parapatric speciation is the same as clinal variation. **Correction:** Clinal variation is common within species, while speciation requires evolution of reproductive isolation.

### Limitations and Open Questions

- **Primary versus secondary:** Showing that divergence occurred entirely in the presence of gene flow is difficult, because historical geography is hard to reconstruct.
- **Theoretical difficulty:** Models show that parapatric speciation is easiest when selection is strong, loci are few or tightly linked, and assortative mating or habitat preference evolves, but conditions are demanding [Inference: exact parameter ranges vary by model].
- **Genomic interpretation:** Heterogeneous differentiation can reflect barrier loci, background selection, or variation in recombination rate, and these are hard to separate.
- **Frequency in nature:** The relative importance of parapatric speciation compared with allopatric or sympatric modes remains debated and varies among taxa.
- **Spatial scale:** Divergence can occur over very small distances (microgeographic divergence), but whether such cases proceed to full speciation is uncertain.
- **Speciation continuum:** Some pairs stall at partial isolation, and predicting which will complete speciation is difficult.
- **Behavioral caveat:** The patterns and mechanisms described are general, and specific systems can deviate.

**Conclusion**

Parapatric speciation describes the formation of new species from adjacent populations that exchange limited gene flow, with divergence maintained by strong divergent selection across an environmental gradient or boundary. Its defining signatures are clines and hybrid zones, in which selection against migrants and hybrids balances dispersal and may favor reinforcement of prezygotic isolation. Population-genetic theory (migration-selection balance, cline width, linkage disequilibrium), field and laboratory experiments, and genomic and demographic analyses support the plausibility of divergence with gene flow, while the difficulty of excluding past allopatry keeps the frequency of true primary parapatric speciation an active topic of research. Current understanding treats geographic modes of speciation as a continuum in which many lineages experience mixed histories of isolation and gene flow.

**Related Topics**

- Allopatric speciation
- Peripatric speciation
- Sympatric speciation
- Hybrid zones and tension zones
- Clines and cline theory
- Reinforcement and reproductive character displacement
- Ecological speciation and magic traits
- Isolation by distance and migration-selection balance
- Genomic islands of divergence and chromosomal inversions
- Bateson–Dobzhansky–Muller incompatibilities
- Stasipatric and chromosomal speciation
- Demographic inference and secondary contact