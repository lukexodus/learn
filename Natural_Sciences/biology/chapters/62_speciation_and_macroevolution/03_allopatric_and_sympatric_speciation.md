## Allopatric and Sympatric Speciation


Speciation is the evolutionary process by which one ancestral lineage splits into two or more reproductively isolated lineages. The two classic geographic modes are **allopatric** speciation (populations separated by a physical barrier) and **sympatric** speciation (divergence within a single, continuously interbreeding range). Two intermediate modes, **peripatric** and **parapatric** speciation, fill out the geographic spectrum. This reference covers the conceptual framework, genetic mechanisms, empirical evidence, mathematical models, and the ongoing debate over how often each mode operates.

---

### Foundations

#### Species Concepts Relevant to Speciation

| Concept | Definition | Strength | Limitation |
| --- | --- | --- | --- |
| Biological Species Concept (BSC) | Groups of actually or potentially interbreeding natural populations reproductively isolated from other such groups (Mayr, 1942) | Directly links to gene flow and isolating mechanisms | Inapplicable to asexual, fossil, and allopatric taxa that cannot be tested for interbreeding |
| Phylogenetic Species Concept | Smallest diagnosable monophyletic group | Applicable to any lineage | Can over-split species |
| Ecological Species Concept | Lineage occupying a distinct adaptive zone | Emphasizes selection | Niche boundaries hard to define |
| Evolutionary Species Concept | A lineage with its own evolutionary trajectory | Broad, includes fossils | Operationally vague |

Speciation research most often uses the BSC as its operational framework, because the central question is how **gene flow** between diverging populations is reduced to zero (or near zero).

#### Gene Flow as the Central Variable

The key distinction among speciation modes is the amount of gene flow during divergence. A useful parameter is the migration rate $m$, the fraction of a population's alleles replaced by immigrants each generation.

- Allopatric: $m \approx 0$ during divergence
- Peripatric: $m \approx 0$, with very small founding population size $N_e$
- Parapatric: $0 < m$ small, with divergence across an environmental gradient
- Sympatric: $m$ high (panmixia at the outset)

**Key Points**

- Gene flow homogenizes allele frequencies and opposes divergence; selection and drift promote divergence.
- Divergence proceeds when the strength of selection $s$ against introgressed or intermediate genotypes exceeds the homogenizing effect of $m$, roughly when $s > m$ for a locus under divergent selection.
- Reproductive isolation is usually a continuum rather than a binary state.

#### The Geographic Spectrum of Speciation

```mermaid
flowchart LR
    A[Allopatric<br/>m ~ 0<br/>complete geographic separation] --> B[Peripatric<br/>m ~ 0<br/>small isolated founder population]
    B --> C[Parapatric<br/>0 < m small<br/>adjacent ranges, gradient]
    C --> D[Sympatric<br/>m high<br/>overlapping ranges]
    style A fill:#dbeafe,stroke:#1e40af
    style D fill:#fee2e2,stroke:#991b1b
```

---

### Allopatric Speciation

#### Definition

Allopatric ("other homeland") speciation occurs when an ancestral population is divided into two or more geographically isolated populations by an extrinsic barrier. With gene flow eliminated, the populations diverge through mutation, genetic drift, and natural selection, and reproductive isolation arises as a byproduct.

#### Two Sub-Modes

**1. Vicariance (dumbbell model)**

A barrier arises and splits a widespread ancestral range into two roughly equal-sized populations.

- Examples of barriers: mountain uplift, river course change, continental drift, sea-level change, glaciation, formation of the Isthmus of Panama (~3 million years ago)
- Both daughter populations are typically large, so drift is weak relative to selection

**2. Dispersal / Founder Events (peripatric variant)**

A small number of individuals colonize a new, isolated area (island, isolated lake, new habitat patch).

- The founding population is small, so genetic drift and the **founder effect** can rapidly shift allele frequencies
- Also called **peripatric speciation** (Mayr, 1954, 1963)

#### Mechanism Step by Step

1. **Ancestral population** is continuous with high gene flow.
2. **Geographic barrier** forms or a colonization event occurs, setting $m \to 0$.
3. **Independent evolution** proceeds in each population via:
   - Differing selection pressures (different climate, food, predators, mates)
   - Genetic drift (especially in small populations)
   - Independent, non-overlapping mutations
4. **Accumulation of genetic differences** occurs, including incompatibilities.
5. **Reproductive isolation evolves** as a byproduct (prezygotic and/or postzygotic).
6. **Secondary contact** occurs if the barrier disappears; the outcome tests whether speciation is complete.

```mermaid
flowchart TD
    A[Ancestral population<br/>continuous range, gene flow] --> B[Extrinsic barrier arises<br/>river, mountain, ocean, glaciation]
    B --> C[Population 1<br/>isolated]
    B --> D[Population 2<br/>isolated]
    C --> E[Independent mutation, drift, selection]
    D --> E
    E --> F[Genetic divergence accumulates<br/>including incompatibilities]
    F --> G[Reproductive isolation as byproduct]
    G --> H{Secondary contact?}
    H -->|Complete isolation| I[Two good species<br/>coexist without hybridizing]
    H -->|Partial isolation| J[Hybrid zone<br/>reinforcement or fusion]
    H -->|Little isolation| K[Populations merge<br/>speciation reversed]
```

#### The Dobzhansky–Muller Model of Postzygotic Incompatibility

Allopatric divergence produces hybrid incompatibilities without requiring any individual to pass through a low-fitness intermediate state. This resolves the apparent paradox of how incompatibilities evolve.

Consider two loci, $A$ and $B$, with ancestral genotype $aabb$.

- In population 1, mutation $a \rightarrow A$ fixes: genotype $AAbb$
- In population 2, mutation $b \rightarrow B$ fixes: genotype $aaBB$
- Each derived allele is fine on its ancestral background (neutral or beneficial)
- In the F1 hybrid, $A$ and $B$ meet for the first time; if they interact negatively (epistasis), hybrids suffer reduced fitness or sterility

```mermaid
flowchart TD
    A[Ancestor: aabb] --> B[Population 1<br/>a to A fixed: AAbb]
    A --> C[Population 2<br/>b to B fixed: aaBB]
    B --> D[F1 hybrid: AaBb]
    C --> D
    D --> E[A and B never tested together<br/>negative epistasis, hybrid inviability or sterility]
```

**Key Points**

- Incompatibility count is predicted to grow faster than linearly with divergence time (the **snowball effect**, Orr, 1995): with $k$ substitutions, the number of potential pairwise incompatibilities scales roughly as $k^2$ for pairwise interactions.
- The incompatibility loci are called **Dobzhansky–Muller incompatibilities (DMIs)**.
- Well-characterized DMI genes include *Hmr* and *Lhr* in *Drosophila melanogaster*/*D. simulans* hybrids, *Odsh* (a homeobox gene affecting hybrid male sterility), and *Prdm9* in mouse hybrid sterility.

#### Reproductive Isolating Mechanisms in Allopatry

| Category | Mechanism | Description |
| --- | --- | --- |
| Prezygotic | Habitat isolation | Populations occupy different microhabitats |
| Prezygotic | Temporal isolation | Breeding at different times or seasons |
| Prezygotic | Behavioral isolation | Divergent courtship signals, songs, pheromones |
| Prezygotic | Mechanical isolation | Incompatible genital or floral morphology |
| Prezygotic | Gametic isolation | Sperm-egg recognition proteins diverge |
| Postzygotic | Hybrid inviability | Hybrid zygotes fail to develop |
| Postzygotic | Hybrid sterility | Hybrids viable but infertile (e.g., mule) |
| Postzygotic | Hybrid breakdown | F1 fertile, F2 or backcross unfit |

#### Haldane's Rule

When one sex is absent, rare, or sterile in F1 hybrids between species, it is the **heterogametic sex** (XY males in mammals and *Drosophila*; ZW females in birds and Lepidoptera). Proposed explanations include:

- **Dominance theory:** recessive X-linked incompatibility alleles are exposed in the hemizygous sex
- **Faster-male theory:** sexual selection accelerates divergence of male reproductive genes
- **Faster-X theory:** the X chromosome evolves faster due to exposure of recessive beneficial mutations

#### Empirical Examples of Allopatric Speciation

**Example 1: Isthmus of Panama and snapping shrimp (*Alpheus*)**

- The rise of the Isthmus of Panama (~3 Ma) split marine populations into Atlantic and Pacific sides.
- Sister species pairs of snapping shrimp exist on either side.
- Pairs show graded reproductive isolation: those diverging earlier show stronger behavioral and postmating isolation when brought together in the lab (Knowlton et al., 1993).

**Example 2: Grand Canyon antelope squirrels (*Ammospermophilus*)**

- *A. harrisii* on the south rim and *A. leucurus* on the north rim are sister species divided by the Colorado River and canyon.

**Example 3: Darwin's finches on the Galápagos**

- Colonization of separate islands, then adaptive radiation of beak morphology (a mix of allopatric and later sympatric processes).

**Example 4: *Drosophila* island radiation in Hawaii**

- Over 800 species of Hawaiian *Drosophila* derived from few colonizations; founder events across islands drive rapid divergence.

**Example 5: Fish and ice-age refugia**

- Glacial cycles fragmented freshwater fish ranges into refugia; e.g., divergence among European *Coregonus* populations.

#### Peripatric Speciation and the Founder Effect

A special case in which the isolated population is very small and located at the periphery of the ancestral range.

- **Founder effect:** the sample of alleles in colonists is a random, non-representative subset of the source.
- **Genetic revolution** (Mayr): strong drift plus a shifted genetic background alters selection on many genes.
- **Founder-flush** and **transilience** models (Carson; Templeton) propose bursts of rapid change after founding.

Expected heterozygosity loss per generation in a population of effective size $N_e$:

$$H_{t+1} = H_t\left(1 - \frac{1}{2N_e}\right)$$

Small $N_e$ therefore accelerates fixation of alleles and can produce rapid divergence. **[Inference]** The relative importance of founder-effect speciation compared with ordinary divergent selection remains debated; direct experimental support for founder-flush speciation is mixed.

#### Testing Allopatric Divergence: Secondary Contact Outcomes

| Outcome | Description | Example |
| --- | --- | --- |
| Speciation complete | Strong pre- and postzygotic isolation; sympatry stable | Many sister-species pairs now sympatric |
| Reinforcement | Selection strengthens prezygotic isolation to avoid unfit hybrids | Reproductive character displacement in *Ficedula* flycatchers |
| Hybrid zone (stable) | Narrow zone of hybridization maintained by tension between dispersal and selection | *Bombina bombina* × *B. variegata* (fire-bellied toads) |
| Fusion | Barriers weak; populations merge | Some three-spined stickleback benthic-limnetic pairs under environmental change |

---

### Sympatric Speciation

#### Definition

Sympatric ("same homeland") speciation is the evolution of reproductive isolation between populations without geographic separation, within a single interbreeding population occupying the same area. Because gene flow is initially unrestricted, recombination constantly breaks down associations between traits that drive ecological divergence and those that cause mate choice.

#### The Central Theoretical Problem

For divergence to occur under gene flow, two things must become associated within individuals:

1. A trait under **disruptive selection** (ecological adaptation)
2. A trait causing **assortative mating** (mate choice)

Recombination breaks down linkage disequilibrium $D$ between the two sets of loci each generation:

$$D_{t+1} = D_t(1 - r)$$

where $r$ is the recombination rate between loci. Sympatric speciation therefore requires mechanisms that overcome this homogenizing effect.

**Key Points**

- Sympatric speciation is theoretically possible but requires strong disruptive selection, assortative mating, or both, with a way to link them.
- "One-allele" mechanisms, where the same trait affects both ecology and mating, reduce the recombination problem.

#### Mechanisms

**1. Polyploidy (instantaneous sympatric speciation)**

Whole-genome duplication creates reproductive isolation in a single generation.

- **Autopolyploidy:** doubling of the chromosome set within one species (e.g., $2n \rightarrow 4n$). Unreduced gametes (2n) are usually the source.
- **Allopolyploidy:** hybridization between two species followed by genome doubling, restoring fertility because each chromosome has a homologous partner.

A tetraploid ($4n$) crossed with a diploid ($2n$) yields a triploid ($3n$) offspring, which is usually sterile because chromosomes cannot pair evenly at meiosis. This establishes a strong postzygotic barrier.

```mermaid
flowchart TD
    A[Diploid species 2n] --> B[Meiotic error: unreduced gamete 2n]
    B --> C[Self-fertilization or union of two 2n gametes]
    C --> D[Autotetraploid 4n]
    D --> E{Cross with parental 2n?}
    E -->|Yes| F[Triploid 3n<br/>sterile, meiosis fails]
    E -->|Tetraploid x tetraploid| G[Fertile 4n offspring<br/>new species]
    H[Species X 2n] --> I[Hybridization with Species Y 2n]
    I --> J[Sterile F1 hybrid]
    J --> K[Genome doubling]
    K --> L[Allotetraploid fertile<br/>new species]
```

Empirical cases:

- **Wheat** (*Triticum aestivum*, hexaploid, $6n = 42$): allopolyploid derived from three diploid ancestors (AA, BB, DD genomes).
- ***Tragopogon* (goat's-beard) in North America:** *T. mirus* and *T. miscellus* arose in the 20th century from hybridization of introduced European diploids and genome doubling, providing a rare observed case of allopolyploid speciation.
- ***Spartina anglica*:** allopolyploid from *S. maritima* × *S. alterniflora*, arisen in the late 1800s in Britain.
- Polyploidy is very common in plants; estimates suggest a substantial fraction of angiosperm speciation events involve polyploidization (commonly cited figures range roughly 2–4% of speciation events in flowering plants and ~7% in ferns; exact values are debated).

**2. Disruptive Selection with Assortative Mating (Ecological Sympatric Speciation)**

Individuals experience stronger competition or lower fitness at intermediate phenotypes, and mating becomes correlated with ecological traits.

- **Competition for resources** favors extreme phenotypes exploiting different resources.
- Assortative mating can arise by:
  - **Habitat/host fidelity** (mate on the resource, so ecological choice automatically causes assortative mating; "magic trait")
  - **Phenotype matching** (mate with similar individuals)
  - **Preference–trait linkage** (linkage disequilibrium between preference and ecological loci)

**3. Sexual Selection**

Divergence in mate preference and male signal traits can drive isolation within a single habitat, potentially in the absence of ecological divergence.

**4. Host-Race Formation**

Herbivorous or parasitic insects shifting to a new host plant and mating on the host produce a built-in linkage between host use and mate choice.

- **Apple maggot fly (*Rhagoletis pomonella*):** ancestral hawthorn-feeding populations shifted to introduced domesticated apple in the North American mid-1800s. Apple and hawthorn races differ in fruiting time (and thus emergence timing), host odor preference, and allele frequencies at diapause-related loci. Gene flow between races is estimated at roughly 4–6% per generation, so they are partially isolated host races (a case of incipient speciation, and a matter of debate over whether the shift is strictly sympatric).

**5. Chromosomal Rearrangements**

Inversions can suppress recombination between co-adapted loci, protecting multi-locus combinations from being broken down by gene flow. This helps solve the recombination problem and is discussed as a facilitator of speciation with gene flow.

#### Theoretical Framework: Adaptive Dynamics

Models of sympatric speciation (Dieckmann & Doebeli, 1999; Kondrashov & Kondrashov, 1999) show that under frequency-dependent competition, a population can evolve to a fitness minimum (an **evolutionary branching point**) and then split into two phenotypic clusters.

A common competition kernel used in these models is Gaussian:

$$\alpha(x, y) = \exp\left(-\frac{(x-y)^2}{2\sigma_\alpha^2}\right)$$

with carrying capacity as a function of phenotype $x$:

$$K(x) = K_0 \exp\left(-\frac{x^2}{2\sigma_K^2}\right)$$

When $\sigma_\alpha < \sigma_K$, competition is narrower than the resource distribution, and branching to two distinct phenotypes becomes possible, if assortative mating can evolve alongside.

**Key Points**

- Branching requires that competition be phenotype-specific and that mating become assortative.
- **[Inference]** Such models show sympatric speciation is possible under fairly restrictive parameter conditions; how commonly those conditions hold in nature is uncertain.

#### Criteria for Demonstrating Sympatric Speciation (Coyne & Orr, 2004)

Coyne and Orr proposed four criteria that must be met to convincingly demonstrate sympatric speciation:

1. The species must have largely **overlapping ranges** (sympatric in the biologically relevant sense, i.e., a panmictic starting population).
2. The species must be **reproductively isolated**.
3. The species must be **sister species** (each other's closest relatives), to exclude ancestral divergence elsewhere.
4. The biogeographic and phylogenetic history must make **an allopatric phase highly unlikely**.

```mermaid
flowchart TD
    A[Candidate sympatric pair] --> B{Overlapping ranges?}
    B -->|No| X[Not sympatric]
    B -->|Yes| C{Reproductively isolated?}
    C -->|No| X2[Not distinct species]
    C -->|Yes| D{Sister species?}
    D -->|No| X3[Could reflect secondary contact of distant relatives]
    D -->|Yes| E{Allopatric phase implausible?}
    E -->|No| X4[Cannot exclude allopatric origin<br/>followed by secondary contact]
    E -->|Yes| F[Strong evidence for sympatric speciation]
```

#### Well-Supported Empirical Cases of Sympatric Speciation

**Cichlids in crater lakes**

- **Lake Barombi Mbo (Cameroon):** 11 endemic cichlid species in a small, isolated, roughly circular crater lake; several form sister-species clades with no evidence of past lake-level splits.
- **Lake Apoyo (Nicaragua):** *Amphilophus zaliosus* (elongated, limnetic, open-water) and *A. astorquii* / *A. citrinellus* (benthic) diverged within the crater lake since its formation (~23,000 years ago), with the sister-species relationship supported genetically.

**Palms on Lord Howe Island (Australia)**

- *Howea forsteriana* and *H. belmoreana* are sister species diverged on different soil types (volcanic vs. calcareous) with a flowering-time shift; divergence occurred on a small island (Savolainen et al., 2006).

**Other cited cases** include some *Anolis* lizards, sticklebacks (benthic/limnetic pairs, though these are often interpreted as double invasions, i.e., secondary contact), and cave fish (*Astyanax*), each with varying strength of evidence.

---

### Comparison of Allopatric and Sympatric Speciation

| Feature | Allopatric | Sympatric |
| --- | --- | --- |
| Geographic relationship | Separated by physical barrier | Overlapping ranges |
| Gene flow during divergence | ~0 | High initially |
| Main drivers | Drift, mutation, divergent selection in isolation | Disruptive selection, assortative mating, polyploidy |
| Isolation as byproduct? | Yes (often incidental) | Requires active isolating mechanisms |
| Relative frequency | Considered most common | Rarer; polyploidy is the clearest common sympatric mode in plants |
| Typical timescale | Thousands to millions of years | Can be instant (polyploidy) or over many generations |
| Recombination problem | Absent (no gene flow) | Central obstacle |
| Evidence standard | Strong (biogeographic correlation) | Demanding (Coyne & Orr criteria) |
| Key examples | Panamanian shrimp, Galápagos finches, Hawaiian *Drosophila* | Polyploid plants, Nicaraguan crater lake cichlids, *Howea* palms |

---

### Intermediate Modes

#### Parapatric Speciation

Populations occupy adjacent, non-overlapping ranges with a narrow zone of contact, along an environmental gradient.

- Gene flow is limited, not absent ($0 < m < $ high).
- Divergent selection across the gradient plus reduced hybrid fitness favors reinforcement.
- **Example:** *Anthoxanthum odoratum* (sweet vernal grass) on mine-contaminated versus uncontaminated soils, where metal-tolerant plants flower at a different time from non-tolerant neighbors (Antonovics).

#### Ecological Speciation (Cross-Cutting Concept)

Ecological speciation is not a geographic mode; it is speciation driven by divergent natural selection between environments. It can occur in allopatry, parapatry, or sympatry.

- **Isolation by adaptation (IBA)** and **isolation by environment (IBE)**: gene flow reduced because migrants are maladapted to the new environment (immigrant inviability), and hybrids are ecologically unfit.
- **Magic traits:** traits under divergent selection that also cause assortative mating (e.g., beak size affecting both feeding and song in birds; body color under selection that also serves in mate recognition).

---

### Genomics of Speciation

#### Genomic Islands of Divergence

Under speciation with gene flow, differentiation is heterogeneous across the genome.

- Loci under divergent selection and those tightly linked to them resist introgression, forming **islands of divergence** (high $F_{ST}$).
- Neutral regions continue to be exchanged, producing a low background differentiation.

Fixation index:

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

where $H_T$ is expected heterozygosity in the total population and $H_S$ the mean expected heterozygosity within subpopulations. High local $F_{ST}$ peaks flag candidate speciation loci. **[Inference]** Some peaks reflect reduced diversity from linked selection or low recombination rather than restricted gene flow, so peaks alone are not conclusive evidence of divergence with gene flow.

#### Inferring Speciation History

Modern approaches compare demographic models of divergence:

- **Isolation (strict allopatry)**
- **Isolation with migration (IM)**
- **Secondary contact (SC)**
- **Ancient migration (AM)**

Model-fitting methods include the site-frequency-spectrum approach in $\partial a \partial i$, coalescent-based programs such as IMa2, and approximate Bayesian computation (ABC). Model inference from genomic data can be sensitive to assumptions, and results may vary with method.

#### Hybrid Zone Cline Theory

Across a hybrid zone, allele frequencies change along a transect following a sigmoid cline. The cline width $w$ in a tension zone balances dispersal distance $\sigma$ and selection $s$ against hybrids:

$$w \approx \frac{\sigma}{\sqrt{s}}$$

Narrow clines imply strong selection against hybrids; wide clines imply weak selection or recent contact.

---

### Detecting Speciation Mode: Practical Approach

```mermaid
flowchart TD
    A[Sister species pair] --> B[Map current ranges]
    B --> C{Ranges overlap?}
    C -->|No| D[Consider allopatric or peripatric]
    C -->|Yes| E[Reconstruct phylogeny and biogeography]
    E --> F{Sister species with no plausible past barrier?}
    F -->|Yes| G[Candidate sympatric speciation]
    F -->|No| H[Likely allopatric then secondary contact]
    G --> I[Test genomic signatures of gene flow<br/>IM vs SC models]
    H --> I
    I --> J[Test reproductive isolation:<br/>mate choice, hybrid fitness]
    J --> K[Infer mode and mechanisms]
```

**Workflow checklist**

1. Compile geographic ranges from occurrence data.
2. Build a well-supported phylogeny (multi-locus or genomic).
3. Date divergence using molecular clocks with fossil or biogeographic calibrations.
4. Fit demographic models (isolation vs. migration vs. secondary contact).
5. Measure reproductive isolation components (behavioral tests, hybrid crosses, field surveys).
6. Identify genes involved (QTL mapping, GWAS, genome scans).

---

### Worked Example: Quantifying Reproductive Isolation

The strength of a reproductive isolating barrier is commonly quantified using an index of isolation (Sobel & Chen, 2014):

$$RI = 1 - 2\left(\frac{H}{H + C}\right)$$

where $H$ is the frequency of heterospecific matings (or hybrid formation) and $C$ is the frequency of conspecific matings.

- $RI = 1$: complete isolation
- $RI = 0$: random mating
- $RI < 0$: disassortative mating (preference for the other type)

**Example**

In a mate-choice experiment, $C = 90$ conspecific pairings and $H = 10$ heterospecific pairings:

$$RI = 1 - 2\left(\frac{10}{10 + 90}\right) = 1 - 2(0.10) = 0.80$$

This indicates strong (but not complete) behavioral isolation.

Total isolation across sequential barriers combines multiplicatively for the fraction of gene flow that gets through each barrier. If barrier $i$ blocks a fraction $RI_i$ of gene flow, the residual gene flow after $n$ barriers is $\prod_{i=1}^{n}(1 - RI_i)$.

**Example**: with prezygotic $RI_1 = 0.80$ and postzygotic $RI_2 = 0.60$, residual gene flow is $(1-0.80)(1-0.60) = 0.20 \times 0.40 = 0.08$, so total isolation is $0.92$.

---

### Simulation Example

A simple Python simulation of two populations diverging under different migration rates, tracking allele frequency divergence at a locus under divergent selection.

```python
import numpy as np

def simulate_divergence(N=1000, m=0.0, s=0.05, generations=500, seed=0):
    """
    Two-deme Wright-Fisher model with divergent selection.
    Allele A favored in deme 1, allele a favored in deme 2.
    m: migration rate, s: selection coefficient.
    Returns allele frequency trajectories in each deme.
    """
    rng = np.random.default_rng(seed)
    p1, p2 = 0.5, 0.5
    traj = [(p1, p2)]

    for _ in range(generations):
        # Selection
        w_bar1 = p1 * (1 + s) + (1 - p1)
        w_bar2 = p2 * (1 - s) + (1 - p2)
        p1_sel = p1 * (1 + s) / w_bar1
        p2_sel = p2 * (1 - s) / w_bar2

        # Migration (symmetric)
        p1_mig = (1 - m) * p1_sel + m * p2_sel
        p2_mig = (1 - m) * p2_sel + m * p1_sel

        # Drift (binomial sampling of 2N gene copies)
        p1 = rng.binomial(2 * N, p1_mig) / (2 * N)
        p2 = rng.binomial(2 * N, p2_mig) / (2 * N)
        traj.append((p1, p2))

    return np.array(traj)

for m in [0.0, 0.01, 0.1]:
    traj = simulate_divergence(m=m)
    final_diff = abs(traj[-1, 0] - traj[-1, 1])
    print(f"m = {m:<5} final |p1 - p2| = {final_diff:.3f}")
```

**Output** (illustrative; exact values vary with random seed and parameters)



```
m = 0.0   final |p1 - p2| = 1.000
m = 0.01  final |p1 - p2| = 0.9xx
m = 0.1   final |p1 - p2| = 0.3xx
```

**Interpretation:** With no migration, the favored alleles fix in each deme (maximal divergence). With small migration relative to selection ($m < s$), divergence persists. With migration exceeding selection ($m > s$), gene flow swamps local adaptation and divergence collapses, illustrating why sympatric speciation demands additional mechanisms.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Speciation requires a complete geographic barrier | Divergence with partial or no barriers can occur (parapatric, sympatric) |
| Sympatric species must have arisen sympatrically | Many currently sympatric species arose in allopatry and later overlapped (secondary contact) |
| Speciation is instantaneous once isolation begins | Except for polyploidy, speciation generally takes many generations |
| Reproductive isolation is either present or absent | It is a continuum built from many barriers |
| Allopatric speciation always produces incompatibility | Isolation may remain incomplete; secondary contact can fuse populations |
| Polyploidy is rare | Very common in plants; a major route of plant speciation |

---

### Study Questions

1. Why does gene flow act as an obstacle to sympatric speciation, and how does polyploidy circumvent it?
2. Explain how Dobzhansky–Muller incompatibilities can evolve without an individual ever passing through an unfit intermediate.
3. Under what conditions can a "magic trait" resolve the recombination problem?
4. A sister-species pair of fish is found in a small crater lake. What evidence would you gather to test for sympatric speciation, per Coyne and Orr's criteria?
5. Distinguish vicariance from peripatric (founder) speciation. How would you expect $N_e$ and the role of drift to differ?
6. Given the simulation above, predict the result for $m = 0.05$ and $s = 0.05$. Justify with reference to $m$ versus $s$.

---

**Conclusion**

Allopatric speciation, in which extrinsic barriers eliminate gene flow and reproductive isolation arises as a byproduct of independent divergence, is generally regarded as the most common geographic mode and is well supported by biogeographic patterns and Dobzhansky–Muller genetics. Sympatric speciation, in which divergence occurs despite gene flow, is theoretically feasible and strongly documented in polyploid plants and a small number of well-studied animal and plant systems, but demands strong disruptive selection, assortative mating, and a mechanism linking them (such as magic traits or reduced recombination). Modern genomics increasingly treats the geographic modes as endpoints of a continuum and emphasizes that speciation history often includes periods of both isolation and gene flow. **[Inference]** The exact relative frequency of each mode in nature remains uncertain and likely varies by taxon and ecosystem.

**Related Topics**

- Prezygotic and postzygotic reproductive isolation mechanisms
- Reinforcement and reproductive character displacement
- Hybrid zones and introgression
- Adaptive radiation (cichlids, Darwin's finches, Hawaiian silverswords)
- Polyploidy and plant genome evolution
- Ecological speciation and magic traits
- Genomic architecture of speciation (inversions, supergenes, islands of divergence)
- Punctuated equilibrium versus phyletic gradualism
- Molecular clocks and dating divergence
- Macroevolutionary patterns: extinction, diversification rates, and mass extinctions