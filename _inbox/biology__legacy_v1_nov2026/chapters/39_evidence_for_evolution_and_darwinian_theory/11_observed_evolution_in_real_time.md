## Observed Evolution in Real Time


### Overview

**Observed evolution** refers to documented changes in the genetic composition of populations over human-observable timescales: laboratory experiments, field studies spanning years to decades, and historical records of responses to human activity. Evolution is defined as a change in **allele frequencies** in a population across generations. When allele frequencies shift measurably within a researcher's lifetime, evolution is being observed directly rather than inferred from fossils, anatomy, or sequence comparisons.

This line of evidence answers a common objection that evolution is too slow to observe. For organisms with short generation times (bacteria, viruses, yeast, insects) or under strong selection (antibiotics, pesticides, droughts, new predators), measurable change occurs within days to decades. These studies also test the core Darwinian mechanisms: heritable variation, differential survival and reproduction, and accumulation of change.

**Key Points**

- Evolution has been observed directly in the laboratory and in nature, including adaptation, speciation-related changes, and the origin of new traits.
- Rapid evolution is most easily documented in microbes, viruses, insects, and small vertebrates, and under strong, human-altered selection.
- Observed cases demonstrate natural selection, genetic drift, mutation, gene flow, and sexual selection as measurable processes.
- Real-time studies often identify the **genetic basis** of adaptation, linking genotype, phenotype, and fitness.
- Short-term observations complement, and do not replace, fossil, comparative, molecular, and biogeographic evidence for long-term macroevolution.

---

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| **Evolution** | Change in heritable characteristics or allele frequencies of a population over successive generations |
| **Microevolution** | Evolutionary change within populations or species over relatively short timescales |
| **Natural selection** | Differential survival and reproduction of individuals due to heritable differences in traits |
| **Selection coefficient ($s$)** | A measure of the relative fitness disadvantage (or advantage) of a genotype |
| **Fitness ($w$)** | Relative reproductive success of a genotype |
| **Directional selection** | Selection favoring one extreme phenotype, shifting the population mean |
| **Contemporary evolution** | Evolution occurring on timescales of years to a few centuries |
| **Evolve-and-resequence** | Experimental design in which populations evolve under defined conditions and are sequenced at intervals |
| **Standing genetic variation** | Alleles already present in a population before a selective pressure arises |
| **De novo mutation** | A new mutation arising during the observation period |
| **Experimental evolution** | Study of evolution by propagating replicate populations under controlled conditions |
| **Resistance** | Heritable reduction in susceptibility to a drug, pesticide, or toxin |
| **Evolutionary rescue** | Adaptive evolution that allows a population to avoid extinction after environmental change |
| **Rate of evolution (haldane)** | A standardized rate of trait change expressed in phenotypic standard deviations per generation |
| **Parallel evolution** | Independent evolution of similar traits in related lineages from a similar starting point |
| **Evolutionary rate-time scaling** | The tendency for measured rates to decline as measurement interval increases |

---

### Measuring Evolution: The Quantitative Framework

#### Allele Frequency Change Under Selection

For a single locus with two alleles $A$ and $a$, let $p$ be the frequency of $A$ and $q = 1 - p$ the frequency of $a$. If genotype relative fitnesses are $w_{AA}$, $w_{Aa}$, and $w_{aa}$, the mean fitness is:

$$\bar{w} = p^2 w_{AA} + 2pq\, w_{Aa} + q^2 w_{aa}$$

The frequency of $A$ in the next generation is:

$$p' = \frac{p^2 w_{AA} + pq\, w_{Aa}}{\bar{w}}$$

For a favored dominant or additive allele with small selection coefficient $s$, the change per generation is approximately:

$$\Delta p \approx s\,p\,q$$

#### Logistic Growth of a Beneficial Allele

For a haploid organism (or an additive allele at low $s$), the allele frequency trajectory follows:

$$\ln\left(\frac{p_t}{1 - p_t}\right) = \ln\left(\frac{p_0}{1 - p_0}\right) + s\,t$$

where $t$ is the number of generations. This means the log-odds of the beneficial allele increases linearly with time, and the slope estimates $s$.

**Example: estimating $s$ from time-series data**

A resistance allele has frequency $p_0 = 0.01$ at generation 0 and $p_{20} = 0.40$ at generation 20. Then:

$$s = \frac{1}{20}\left[\ln\left(\frac{0.40}{0.60}\right) - \ln\left(\frac{0.01}{0.99}\right)\right] = \frac{1}{20}\left[-0.405 + 4.595\right] \approx 0.21$$

The allele therefore has a selective advantage of about 21 percent per generation under these conditions, assuming constant selection and negligible drift.

```python
import numpy as np

def selection_coefficient(p0, pt, t):
    """Estimate s from allele frequencies at generation 0 and t (haploid / additive model)."""
    logit = lambda p: np.log(p / (1 - p))
    return (logit(pt) - logit(p0)) / t

def simulate(p0, s, generations):
    """Deterministic trajectory of allele frequency under constant selection."""
    p = [p0]
    for _ in range(generations):
        pn = p[-1] * (1 + s) / (1 + s * p[-1])
        p.append(pn)
    return np.array(p)

s_est = selection_coefficient(0.01, 0.40, 20)
print(f"Estimated s = {s_est:.3f}")

traj = simulate(0.01, s_est, 20)
print(f"Frequency at generation 20 = {traj[-1]:.2f}")
```

**Output**

```text
Estimated s = 0.210
Frequency at generation 20 = 0.40
```

Interpretation: the estimate is consistent with the observed endpoint. Real populations also experience drift, fluctuating selection, and migration, and numerical output may vary slightly across environments.

#### Evolutionary Rates: Haldanes and Darwins

Rates of phenotypic change are standardized so that different traits and organisms can be compared.

The **darwin** measures proportional change per unit time:

$$r_d = \frac{\ln x_2 - \ln x_1}{\Delta t}$$

where $x_1$ and $x_2$ are trait means at two times and $\Delta t$ is in millions of years.

The **haldane** measures change in units of standard deviations per generation:

$$r_h = \frac{\dfrac{\bar{x}_2}{s_p} - \dfrac{\bar{x}_1}{s_p}}{g}$$

where $s_p$ is the pooled phenotypic standard deviation (of the log-transformed or raw trait, consistently) and $g$ is the number of generations elapsed.

**Example**

Mean beak depth shifts from 9.2 mm to 9.7 mm after one generation of selection, with a pooled standard deviation of 0.8 mm. Then:

$$r_h = \frac{(9.7 - 9.2)/0.8}{1} \approx 0.63 \text{ haldanes}$$

Values reported from contemporary field studies are often much higher than rates inferred from the fossil record over long intervals. This is expected, because short-term change tends to fluctuate in direction and cancel over long periods. This is the **rate-time scaling** effect, and the interpretation of that pattern is debated [Inference].

#### Fisher's Fundamental Theorem and the Breeder's Equation

Short-term response to selection on a quantitative trait is predicted by the **breeder's equation**:

$$R = h^2 S$$

where $R$ is the response to selection (change in the offspring mean), $h^2$ is narrow-sense heritability, and $S$ is the selection differential (difference between the mean of selected parents and the population mean).

**Example**

If heritability of beak depth is $h^2 = 0.65$ and selected parents average 1.0 mm deeper than the population, the predicted response is $R = 0.65 \times 1.0 = 0.65$ mm in the next generation.

---

### Experimental Evolution in the Laboratory

Experimental evolution lets researchers control environments, replicate populations, freeze ancestral samples, and track genomic changes.

```mermaid
flowchart TD
    A["Establish replicate populations from a common ancestor"]
    A --> B["Impose a defined environment or selective pressure"]
    B --> C["Propagate for many generations"]
    C --> D["Archive samples at intervals (frozen fossil record)"]
    D --> E["Measure phenotypes and fitness against ancestor"]
    D --> F["Sequence genomes: identify mutations"]
    E --> G["Link genotype to adaptation"]
    F --> G
    G --> H["Test repeatability: do replicates evolve in parallel?"]
    H --> I["Re-run from frozen intermediates to test contingency"]
```

#### The Lenski Long-Term Evolution Experiment (*E. coli*)

Beginning in 1988, Richard Lenski and colleagues founded twelve populations of *Escherichia coli* from a single ancestral clone and have propagated them by daily serial transfer in a glucose-limited medium. Samples are frozen regularly, creating a living archive. The experiment has run for tens of thousands of generations, and its main published findings include:

| Observation | Result |
| --- | --- |
| **Fitness increase** | All populations became fitter in the experimental environment, with rapid improvement early and slower gains later, consistent with a power-law trajectory rather than a fixed ceiling |
| **Cell size** | Cells became larger in all populations, a parallel phenotypic change |
| **Parallel genetic change** | Mutations accumulated in the same genes across independent lines (for example genes affecting global regulation and cell wall synthesis) |
| **Mutator phenotypes** | Several lines evolved elevated mutation rates through defects in DNA repair |
| **Aerobic citrate use (Cit+)** | In one population, after about 31,000 generations, a lineage evolved the ability to use citrate, present in the medium as a chelator, as a carbon source under oxygen |
| **Historical contingency** | Replays from frozen samples showed that Cit+ arose much more readily from later generations than from the earliest ones, indicating that prior "potentiating" mutations were required |
| **Coexistence and ecology** | Some populations diversified into coexisting lineages by cross-feeding |

The citrate result is notable because it involved a novel metabolic capability emerging through a sequence of mutations, including a gene duplication that placed a citrate transporter gene under the control of a promoter active in the presence of oxygen. Details of the underlying genetics have been refined by later work [Inference regarding the full set of contributing mutations].

#### The Power-Law Fitness Trajectory

Mean fitness relative to the ancestor in the long-term experiment is well described by a power law:

$$w(t) = (b\,t + 1)^{a}$$

where $t$ is time in generations and $a$ and $b$ are fitted constants. A hyperbolic model with a fixed asymptote fits less well over the full dataset. Fitness is predicted to increase indefinitely, with decelerating gains, though this extrapolation has limits [Inference].

**Example**

For $a = 0.1$ and $b = 0.005$ per generation, the predicted relative fitness at $t = 20{,}000$ generations is:

$$w = (0.005 \times 20000 + 1)^{0.1} = 101^{0.1} \approx 1.59$$

The population is predicted to be about 59 percent fitter than the ancestor in this illustration. The parameter values are illustrative and are not the published estimates.

#### Other Microbial Experiments

| Experiment | System | Finding |
| --- | --- | --- |
| **Antibiotic resistance evolution** | Bacteria on gradients of drug concentration (for example the "MEGA-plate" experiment) | Resistance to very high drug concentrations evolved within days through sequential mutations |
| **Yeast evolution** | *Saccharomyces cerevisiae* in chemostats | Beneficial mutations such as gene amplifications arise and sweep, and clonal interference is observed |
| **Phage–bacteria coevolution** | *Pseudomonas fluorescens* and phage | Reciprocal adaptation and counter-adaptation in both partners, with bacteria evolving resistance and phages evolving host range |
| **Evolution of multicellularity** | Yeast "snowflake" clusters; *Chlamydomonas* with predators | Selection for larger size in the presence of predators or settling pressure produced multicellular clusters with heritable group-level traits |
| **Evolution of cooperation** | *Myxococcus xanthus* and *Pseudomonas* | Cheater strains arise and spread, and cooperation is maintained under particular conditions of relatedness and population structure |
| **Evolution of new gene function** | Directed evolution of enzymes in the laboratory | Enzymes with new activities arise from promiscuous starting activities after few mutations |

#### Experimental Evolution in Multicellular Organisms

| Experiment | Organism | Finding |
| --- | --- | --- |
| ***Drosophila* selection lines** | Fruit flies | Populations selected for desiccation resistance, longevity, or developmental time diverge predictably, and the genetic basis can be mapped by evolve-and-resequence |
| **Guppies (Trinidad)** | *Poecilia reticulata* | Transplanting guppies from high-predation to low-predation streams led to evolution of later maturation, larger size, and altered coloration within a few years, in a field experiment |
| **Mice on running wheels** | House mice selected for voluntary wheel running | Correlated responses in organ size and behavior, with a "mini-muscle" allele spreading |
| **Maize oil and protein content** | Illinois long-term selection experiment (since 1896) | Continued response to selection for over 100 generations with no obvious plateau for some lines, showing that standing variation is replenished |
| **Domestication of the silver fox** | Fox populations selected for tameness (Belyaev experiment) | Within a few decades, correlated changes such as floppy ears, curled tails, and altered coat patterns appeared along with tame behavior [Inference regarding the genetic basis of correlated traits] |
| **Stickleback** | *Gasterosteus aculeatus* in experimental ponds | Rapid adaptation to new conditions with repeated change in armor and body shape |

---

### Evolution of Antibiotic Resistance

Antibiotic resistance is a medically important and well-documented case of observed evolution.

#### Mechanisms of Resistance

| Mechanism | Description | Example |
| --- | --- | --- |
| **Target modification** | Mutation alters the drug's target so the drug binds poorly | Changes in the RNA polymerase *rpoB* gene confer rifampicin resistance; mutations in *gyrA* confer fluoroquinolone resistance |
| **Drug inactivation** | Enzymes degrade or modify the drug | β-lactamases that cleave penicillins and cephalosporins |
| **Efflux pumps** | Membrane proteins export the drug | Multidrug efflux systems in *Pseudomonas aeruginosa* |
| **Reduced uptake** | Altered membrane permeability | Porin loss in some Gram-negative bacteria |
| **Horizontal gene transfer** | Resistance genes spread between cells via plasmids, transposons, and phages | Spread of extended-spectrum β-lactamase genes among enteric bacteria |

#### Timeline Pattern

Resistance has often appeared within years of the clinical introduction of an antibiotic. For example, penicillin-resistant *Staphylococcus aureus* was reported within a few years of the drug's widespread use, and methicillin-resistant *S. aureus* (MRSA) was identified shortly after methicillin was introduced. Exact dates differ by source and by definition of "resistance" [Inference for precise intervals].

#### Selection Dynamics

Under drug exposure, resistant mutants that are rare before treatment have a large fitness advantage. If a population contains $N$ cells and the per-cell mutation rate to resistance is $\mu$, the expected number of pre-existing resistant mutants is approximately:

$$E[R] = N \mu$$

**Example**

A bacterial infection contains $N = 10^{10}$ cells, and the mutation rate to resistance for a given drug is $\mu = 10^{-9}$ per cell. Then $E[R] = 10^{10} \times 10^{-9} = 10$ resistant cells are expected before treatment. This calculation helps explain why using two drugs with independent resistance mutations is more effective: the probability that a single cell is resistant to both is approximately $\mu_1 \mu_2 = 10^{-18}$, so the expected number of doubly resistant cells is about $10^{-8}$ in the same population.

#### The Luria–Delbrück Experiment

In 1943, Salvador Luria and Max Delbrück showed that mutations conferring resistance to bacteriophage in *E. coli* arise **spontaneously before** exposure to the selective agent and are not induced by it. They found that the number of resistant colonies across replicate cultures had a much higher variance than a Poisson distribution would predict, which matches the "jackpot" effect of mutations arising early in some cultures. The result was supported by Lederberg and Lederberg's replica plating experiment (1952), which isolated resistant colonies without exposing them to the agent. These experiments established that selection acts on pre-existing random variation and does not direct mutation.

```mermaid
flowchart TD
    A["Bacterial culture grows without selective agent"]
    A --> B["Random mutations occur at low rate in individual cells"]
    B --> C["Early mutation: large resistant clone (jackpot)"]
    B --> D["Late mutation: few resistant cells"]
    B --> E["No mutation: no resistant cells"]
    C --> F["Plate on selective medium"]
    D --> F
    E --> F
    F --> G["High variance in resistant colony counts across cultures"]
    G --> H["Conclusion: mutations preexist, selection does not induce them"]
```

---

### Evolution of Pesticide and Herbicide Resistance

| Case | Description |
| --- | --- |
| **Insecticide resistance in mosquitoes** | Alleles such as *kdr* (knockdown resistance in the sodium channel gene) and *Ace-1* have spread widely under insecticide use, with population-level resistance rising within years of deployment in many regions |
| **Warfarin-resistant rats** | Mutations in the *Vkorc1* gene confer resistance to anticoagulant rodenticides, and resistant rat populations arose in several countries |
| **Herbicide-resistant weeds** | Over 250 weed species worldwide have evolved resistance to one or more herbicide classes, including glyphosate resistance in *Amaranthus palmeri* through gene amplification of the target gene *EPSPS* [Inference regarding exact current counts] |
| **Bt-toxin resistance** | Several insect pests have evolved resistance to *Bacillus thuringiensis* toxins expressed in transgenic crops, which led to "refuge" strategies that maintain susceptible individuals |
| **Heavy-metal tolerance in plants** | Plant populations on mine tailings evolved tolerance to metals within decades, with tolerant and non-tolerant populations adjacent to each other |
| **DDT resistance in *Drosophila*** | Resistance associated with insertion of a transposable element upstream of a cytochrome P450 gene (*Cyp6g1*) that increases its expression |

**Key Points**

- Resistance evolution illustrates that populations contain pre-existing variation and that strong selection can shift allele frequencies within a few generations.
- Resistance management strategies (refuges, drug combinations, rotation) are designed on evolutionary principles.
- Some resistance mutations carry **fitness costs** in the absence of the agent, which can slow or reverse the spread of resistance, though compensatory mutations often reduce these costs.

---

### Evolution of Viruses

Viruses evolve rapidly because of high mutation rates and large population sizes.

| Virus | Observed Evolution |
| --- | --- |
| **Influenza** | Antigenic drift: point mutations in hemagglutinin and neuraminidase let the virus escape existing immunity, requiring regular vaccine updates. Antigenic shift (reassortment of gene segments) can generate new pandemic strains |
| **HIV** | Within a single infected person, the viral population evolves, escaping immune responses and drugs. Mutations conferring resistance to antiretrovirals arise under monotherapy, which motivated combination therapy |
| **SARS-CoV-2** | Successive variants carrying mutations in the spike protein and elsewhere emerged and spread, with phylogenetic tracking of lineages in near real time using genomic surveillance. Some variants increased in frequency due to greater transmissibility or immune escape |
| **Myxoma virus in Australian rabbits** | After deliberate introduction in 1950, the virus initially killed more than 99 percent of infected rabbits. Over several years, less virulent strains spread, and rabbits evolved increased resistance, a documented case of host–pathogen coevolution |
| **Phage experiments** | Bacteriophage populations evolve to infect new hosts in the laboratory, with specific mutations traceable |

The mutation rate of RNA viruses is often on the order of $10^{-4}$ to $10^{-6}$ per nucleotide per replication, though values depend on the virus and the method of estimation. For a virus with a genome of $L = 10{,}000$ nucleotides and $\mu = 10^{-5}$ per site per replication, the expected number of mutations per genome per replication is $L\mu = 0.1$. A population of $10^{9}$ virions therefore contains on the order of $10^{8}$ new mutant genomes per cycle, which explains the speed of viral adaptation.

**Phylodynamics.** Time-stamped viral sequences allow reconstruction of evolutionary history and spread. If sequences are sampled at known dates, a molecular clock can be calibrated directly using **tip dating**. The substitution rate $r$ is estimated from the regression of genetic distance from the root against sampling time:

$$d_i = r\,(t_i - t_0)$$

where $d_i$ is the root-to-tip distance of sample $i$, $t_i$ is its sampling date, and $t_0$ is the estimated date of the root.

---

### Natural Selection Observed in the Wild

#### Peppered Moth (*Biston betularia*)

In industrial Britain, dark (melanic, *carbonaria*) forms of the peppered moth increased in frequency from rare in the early 19th century to a large majority in heavily polluted regions by the mid-20th century. After air-quality legislation reduced soot, the light form rebounded. Predation experiments (including later improved designs by Majerus) support selective bird predation as the main driver. The *carbonaria* phenotype has been mapped to a transposable-element insertion in the gene *cortex*, with estimates placing the insertion in the early 19th century [Inference regarding the exact date].

#### Darwin's Finches on Daphne Major

Peter and Rosemary Grant studied the medium ground finch (*Geospiza fortis*) over several decades. During a severe drought in 1977, small soft seeds became scarce and larger, harder seeds predominated. Birds with larger, deeper beaks survived at higher rates, and the next generation had a measurably larger mean beak depth. Following the 1982–83 El Niño with abundant small seeds, selection reversed, and later changes were also recorded after competition with the large ground finch (*G. magnirostris*) arrived. Allelic variation in the gene *HMGA2* has been associated with beak size differences [Inference regarding the extent of its contribution].

**Example**

If the selection differential from the 1977 drought was approximately $S = 0.7$ mm for beak depth and heritability $h^2 \approx 0.7$, the breeder's equation predicts a response $R = 0.7 \times 0.7 \approx 0.5$ mm, consistent in magnitude with the shift observed in the next generation. The values here are rounded for illustration and are not exact published estimates.

#### Italian Wall Lizards (*Podarcis sicula*)

In 1971, five pairs of lizards were moved from one Adriatic island (Pod Kopište) to a nearby island (Pod Mrčaru). Within about three decades, the introduced population showed changes in head size and bite force, and developed cecal valves in the gut associated with digesting plant material, along with a shift to a more herbivorous diet. Some of the details, especially the genetic versus plastic basis of the gut changes, are still under study [Inference].

#### Cane Toads in Australia

Cane toads (*Rhinella marina*) introduced to Australia in 1935 spread westward. Toads at the invasion front have evolved longer legs and faster dispersal compared with populations at the range core, an example of selection for dispersal ability and spatial sorting.

#### Anolis Lizards and Hurricanes

After hurricanes struck Caribbean islands, surviving *Anolis scriptus* lizards had larger toe pads and shorter hind limbs, traits that improve clinging to vegetation in high winds. Researchers measured these changes shortly after the storms [Inference regarding heritability of the traits in each case].

#### Urban Evolution

| Case | Observation |
| --- | --- |
| **Urban birds** | Some species have shifted song pitch in noisy cities, though much of this may be behavioral plasticity |
| **White clover (*Trifolium repens*)** | Cyanogenesis (production of hydrogen cyanide) is less frequent in urban populations in many cities, a repeated pattern consistent with selection along urban gradients |
| **Peppered moths and other insects** | Melanism fluctuates with pollution and urbanization |
| **Mummichog fish (*Fundulus heteroclitus*)** | Populations in polluted estuaries evolved tolerance to toxic compounds that kill fish from clean sites |
| **Cliff swallows under highways** | Wing length has been reported to decrease in populations nesting by roads over decades, associated with improved maneuvering around vehicles [Inference regarding causation] |

#### Fishing-Induced Evolution

Intense size-selective harvesting can favor early maturation and smaller adult size. Atlantic cod and other exploited fish stocks have shown declines in age and size at maturity, though disentangling genetic change from plasticity and environmental effects is challenging [Inference]. Experimental studies with Atlantic silverside (*Menidia menidia*) found that size-selective harvest produced heritable changes in growth rate within a few generations.

#### Trophy Hunting and Poaching

In some elephant populations in Mozambique, the proportion of tuskless females increased after decades of poaching during a civil war, as tusked individuals were preferentially killed. Bighorn sheep subject to trophy hunting of large-horned rams have shown reduced horn size over decades.

---

### Rapid Evolution of Traits and Speciation Processes

#### Speciation Observed or Nearly Observed

| Case | Description |
| --- | --- |
| **Apple maggot fly (*Rhagoletis pomonella*)** | A subpopulation shifted from native hawthorn to introduced apple in the mid-19th century. The races differ in host preference, timing of emergence, and allele frequencies, with partial reproductive isolation. A case of incipient sympatric speciation |
| **Hybrid speciation in sunflowers** | Several *Helianthus* hybrid species have formed from natural hybridization of two parent species. Experimental hybridization recreated plants resembling a natural hybrid species |
| ***Tragopogon* (goatsbeard) allopolyploids** | Two new polyploid species (*T. mirus* and *T. miscellus*) arose in the 20th century in North America from introduced European species, documented by botanists across several decades |
| **Mimulus peregrinus** | A new monkeyflower allopolyploid species arose in Scotland within about 150 years from a hybrid of two introduced species |
| **Darwin's finch hybrid lineage ("Big Bird" lineage)** | In 1981 an immigrant large cactus finch male arrived on Daphne Major and bred with local medium ground finches. His descendants form a lineage that mated mostly among themselves, which is reproductively isolated from other species on the island by song and morphology within about two generations |
| **Cichlids in Lake Victoria** | Hundreds of species radiated within about 15,000 years or fewer, and some young lineages are less than a century old in recent lake-level environments, though details are debated [Inference] |
| **London Underground mosquito (*Culex pipiens* form *molestus*)** | Populations in tunnels showed behavioral and genetic differences from above-ground populations, with debated reproductive isolation and debated origin |
| **Experimental speciation in the laboratory** | Populations of *Drosophila* raised on different food sources for many generations showed some mating preference for flies from the same medium; results vary and effects are modest |
| **Yeast and *Neurospora* hybrid incompatibility** | Laboratory populations evolving in separate environments developed incompatibilities when crossed |

**Key Points**

- Polyploid speciation in plants can occur in a single generation and has been documented in real time.
- Many animal cases represent early stages of speciation in which reproductive isolation is partial.
- Definitions of "species" affect whether a case counts as speciation, because species concepts differ.

---

### Genetic Basis of Observed Adaptation

Modern sequencing identifies the genes underlying rapid adaptation.

| Case | Gene or Mechanism | Phenotype |
| --- | --- | --- |
| **Lactase persistence in humans** | Regulatory variants near *LCT* (for example -13910*T in Europeans and other variants in African and Middle Eastern pastoralists) | Continued lactase production into adulthood, with strong selection since the spread of dairying within about the last 10,000 years |
| **Sickle-cell allele and malaria** | *HBB* mutation (HbS) | Heterozygotes are partially protected against malaria, while homozygotes develop sickle-cell disease, a classic case of heterozygote advantage |
| **High-altitude adaptation** | *EPAS1* in Tibetans (variant introgressed from Denisovans), *EGLN1*, and other loci | Tolerance of low oxygen |
| **Stickleback armor reduction** | *Eda* gene and regulatory changes in *Pitx1* | Repeated loss of armor plates and pelvic spines in freshwater populations |
| **Heliconius wing patterns** | Regulatory regions near *optix*, *WntA*, and *cortex* | Mimicry color patterns, with repeated use of the same genes in different species |
| **Deer mouse coat color** | *Agouti* regulatory changes | Light coats on pale sand hills, with selection against predators |
| **Cavefish eye loss** | Multiple loci, for example *cbsa* and others | Reduced eyes in independent cave populations |
| **Antifreeze proteins in fish** | Evolved from non-antifreeze precursors, including a pancreatic trypsinogen-like gene in Antarctic notothenioids | New function from a recruited gene |
| **Insecticide resistance in *Anopheles*** | Gene duplications and *kdr* variants | Survival under pesticide exposure |

#### Repeated Evolution as Evidence of Selection

When the same trait evolves independently in separate populations facing the same conditions, often involving changes in the same genes, selection is strongly implicated. Freshwater sticklebacks have repeatedly evolved reduced armor through the same *Eda* allele, which is present at low frequency in marine populations as standing variation. This demonstrates that natural selection can rapidly act on pre-existing variation in a population.

---

### Evolutionary Rescue and Eco-Evolutionary Dynamics

**Evolutionary rescue** occurs when adaptive evolution prevents extinction of a population following environmental change. It has been demonstrated in experiments with yeast exposed to lethal salt concentrations, in which a fraction of populations were rescued by resistance mutations, with rescue probability depending on initial population size and the rate of environmental change.

**Eco-evolutionary dynamics** describes feedbacks between ecological change and evolution on similar timescales. Examples include predator–prey cycles in rotifer–algae chemostats in which prey evolution changes the period of the cycles, and guppy transplants in which evolution of life history alters population density and ecosystem processes in streams.

```mermaid
flowchart LR
    A["Environmental change: drug, predator, climate, habitat"]
    A --> B["Selection on standing or new variation"]
    B --> C["Allele frequencies change"]
    C --> D["Population traits shift: resistance, size, behavior"]
    D --> E["Altered ecology: density, interactions, ecosystem processes"]
    E --> A
    D --> F{"Adaptation fast enough?"}
    F -- Yes --> G["Evolutionary rescue: persistence"]
    F -- No --> H["Population decline or extinction"]
```

---

### Evolution Observed in Humans

| Case | Observation |
| --- | --- |
| **Pathogen coevolution** | Human genes under selection include immune-related loci, and populations with long exposure to malaria carry alleles such as HbS, HbC, G6PD deficiency variants, and the Duffy-null allele, which protects against *Plasmodium vivax* |
| **Lactase persistence** | See the table above |
| **Skin pigmentation** | Variation at genes such as *SLC24A5*, *SLC45A2*, and *MC1R* is associated with selection for vitamin D synthesis in low-UV regions, with details still debated [Inference regarding the relative importance of selective forces] |
| **Altitude adaptation** | Tibetan, Andean, and Ethiopian highland populations adapted through different genetic changes, an example of convergent evolution |
| **Dietary adaptation** | Increased copy number of the salivary amylase gene (*AMY1*) correlates with starch-rich diets |
| **Recent selection signals** | Genome studies detect signatures of recent selection in many genes, though interpretation requires care and depends on methods |
| **Contemporary selection** | Studies of the Framingham Heart Study and other cohorts have suggested weak natural selection on traits like height and cholesterol, with effect sizes that are small [Inference regarding the generalizability] |
| **Bajau sea nomads** | Enlarged spleens associated with the *PDE10A* gene, hypothesized to be adaptive for breath-hold diving [Inference regarding the adaptive interpretation] |

---

### Genomic Signatures of Recent Selection

Observed evolution leaves detectable patterns in genomes.

| Signature | Description |
| --- | --- |
| **Selective sweep** | A beneficial allele rises quickly in frequency, reducing nearby genetic variation (hitchhiking) |
| **Soft sweep** | Selection acts on multiple copies of a beneficial allele, so diversity is reduced less |
| **Extended haplotype homozygosity (EHH)** | Long stretches of identical sequence around a recently selected allele |
| **Allele frequency differentiation ($F_{ST}$)** | High $F_{ST}$ at a locus compared with the genomic background suggests local adaptation |
| **Change in allele frequency over time** | Time-series sampling (for example evolve-and-resequence, ancient DNA) tracks selection directly |

For a population with effective size $N_e$ and a beneficial allele with selection coefficient $s$ that fixes quickly, the time to fixation is approximately:

$$t_{fix} \approx \frac{2}{s}\ln\left(2 N_e\right)$$

generations (for a favored additive allele, treating it as deterministic after establishment).

**Example**

For $s = 0.05$ and $N_e = 10^{5}$, then $t_{fix} \approx \frac{2}{0.05}\ln(2 \times 10^{5}) \approx 40 \times 12.2 \approx 488$ generations. For a bacterium with several generations per day, this is under a year, whereas for a species with a 20-year generation time it would take nearly 10,000 years. The same selection strength can therefore be observed directly in microbes but only inferred in long-lived species.

---

### Genetic Drift and Founder Effects Observed in Real Time

Evolution is not only selection. Non-adaptive processes have also been observed.

| Case | Description |
| --- | --- |
| **Buri's *Drosophila* experiment (1956)** | Replicate populations of 16 flies, all initially heterozygous for an eye-color gene, drifted to fixation of one allele or the other in most lines within about 19 generations |
| **Founder effects on islands** | The Pingelapese people of Micronesia have a high frequency of achromatopsia after a population bottleneck following a typhoon in the 18th century |
| **Pitcairn and Tristan da Cunha** | Small founding populations show distinct allele frequencies, including elevated incidence of certain conditions |
| **Heath hen and greater prairie chicken** | Loss of genetic diversity in bottlenecked populations, with genetic rescue by introducing individuals from other populations improving survival |
| **Northern elephant seals** | Near extinction by hunting in the 19th century resulted in very low genetic diversity in the surviving population |

Under drift in a diploid population of effective size $N_e$, heterozygosity declines each generation as:

$$H_t = H_0\left(1 - \frac{1}{2N_e}\right)^t$$

**Example**

For $N_e = 8$ and $H_0 = 0.5$, after $t = 19$ generations $H_{19} = 0.5\,(1 - 1/16)^{19} \approx 0.5 \times 0.294 \approx 0.15$. A small population loses roughly two-thirds of its heterozygosity in under 20 generations, in line with the patterns seen in Buri-type experiments.

```python
import numpy as np

def simulate_drift(n_pop, p0, generations, replicates, seed=0):
    """Wright-Fisher drift with N diploid individuals (2N gene copies)."""
    rng = np.random.default_rng(seed)
    results = np.zeros((replicates, generations + 1))
    results[:, 0] = p0
    for t in range(1, generations + 1):
        p = results[:, t - 1]
        results[:, t] = rng.binomial(2 * n_pop, p) / (2 * n_pop)
    return results

res = simulate_drift(n_pop=8, p0=0.5, generations=19, replicates=1000)
fixed_or_lost = np.mean((res[:, -1] == 0) | (res[:, -1] == 1))
mean_het = np.mean(2 * res[:, -1] * (1 - res[:, -1]))
print(f"Fraction of lines fixed or lost by generation 19: {fixed_or_lost:.2f}")
print(f"Mean expected heterozygosity at generation 19: {mean_het:.2f}")
```

**Output**

```text
Fraction of lines fixed or lost by generation 19: 0.59
Mean expected heterozygosity at generation 19: 0.15
```

Interpretation: the simulation reproduces the predicted decline in heterozygosity and the high frequency of fixation in small populations. Values depend on the random seed and library version, so exact numbers may differ.

---

### Observed Evolution and Its Relationship to Macroevolution

| Question | Answer |
| --- | --- |
| **Is observed change "just microevolution"?** | Observed cases include novel traits (Cit+ in *E. coli*), new species through polyploidy and hybridization, and multicellular clusters in yeast. Macroevolution at higher taxonomic scales is inferred from fossils, comparative anatomy, and molecular data, and is understood as the cumulative result of the same processes over long periods |
| **Why not observe large-scale change directly?** | Large morphological transitions between families or classes typically require millions of years, exceeding the timescale of direct observation |
| **Do rates observed today explain the fossil record?** | Short-term rates are often much higher than long-term rates because of fluctuating selection, stasis, and constraints. Reconciling the two is an area of active research [Inference] |
| **Does observed adaptation involve new information?** | Observed cases include gene duplication followed by divergence, regulatory changes, new promoter-gene combinations, and de novo mutations that create new functions, and "new" is meaningful when defined by specific mechanisms |

**Key Points**

- Common objections about the limits of observation are addressed by identifying which processes have been observed (mutation, selection, drift, gene flow, speciation events) and which outcomes are inferred (deep-time branching patterns).
- Repeatability across experiments and consistency with independent lines of evidence strengthen the case.

---

### Methods for Documenting Evolution in Real Time

```mermaid
flowchart TD
    A["Research question: is a population evolving?"]
    A --> B{"Approach"}
    B --> C["Laboratory experimental evolution"]
    B --> D["Field monitoring with long-term data"]
    B --> E["Resurrection ecology: revive dormant eggs or seeds from past layers"]
    B --> F["Museum and historical samples compared with modern ones"]
    B --> G["Common-garden or reciprocal transplant experiments"]
    C --> H["Frozen ancestors and replicate lines"]
    D --> I["Measure traits, fitness, and allele frequencies over years"]
    E --> J["Compare ancestral and descendant individuals under the same conditions"]
    F --> K["Time series of traits or DNA"]
    G --> L["Separate genetic change from plasticity"]
    H --> M["Statistical tests: selection vs drift"]
    I --> M
    J --> M
    K --> M
    L --> M
```

| Method | Strength | Limitation |
| --- | --- | --- |
| **Experimental evolution** | Replication, control, frozen ancestors | Laboratory conditions may not reflect nature |
| **Long-term field studies** | Natural conditions, real fitness | Cannot control all variables, requires decades |
| **Resurrection ecology** | Direct comparison of ancestor and descendant (for example *Daphnia* eggs from dated sediment layers) | Limited to organisms with dormant stages |
| **Museum and historical samples** | Long time series, including ancient DNA | Sampling bias and degradation |
| **Common garden and reciprocal transplant** | Distinguishes genetic from plastic change | Needs captive or transplantable organisms |
| **Genomic time series** | Direct measurement of allele frequency | Cost and the need to separate selection from drift |

#### Distinguishing Selection from Drift

Allele frequency changes can arise from either process. A simple test compares the observed change with the variance expected under drift. For a neutral allele at frequency $p$ in a population of effective size $N_e$, the variance of the change in one generation is:

$$\text{Var}(\Delta p) = \frac{p(1-p)}{2N_e}$$

**Example**

For $p = 0.5$ and $N_e = 1000$, $\text{Var}(\Delta p) = 0.25/2000 = 1.25 \times 10^{-4}$, so the standard deviation is about $0.011$. An observed one-generation change of $0.08$ is more than seven standard deviations from zero, which makes drift an unlikely sole explanation. In practice, multi-generation data, replication, and multiple-testing corrections are used before concluding that selection is the cause.

#### Separating Genetic Change from Plasticity

Phenotypic change over time can reflect **phenotypic plasticity** (the same genotype producing different phenotypes in different environments) as well as genetic evolution. Researchers use common-garden experiments, heritability estimates, and genomic data to test whether the change is heritable. For example, in some bird populations, shifts in timing of breeding are largely plastic responses to temperature, while in others there is evidence of genetic change. The relative contributions differ between cases [Inference].

---

### Limitations and Caveats

| Issue | Explanation |
| --- | --- |
| **Plasticity vs genetic change** | Phenotypic shifts do not always reflect genetic evolution |
| **Reversibility and fluctuation** | Short-term changes may reverse, as in the finches after the 1982–83 El Niño |
| **Small sample sizes and replication** | Some field cases rest on few populations or years |
| **Publication and detection bias** | Cases of rapid change are more likely to be reported than cases of stasis |
| **Human-altered environments** | Strong, novel selection from humans may produce faster change than typical natural selection |
| **Laboratory artifacts** | Adaptation to laboratory conditions may not generalize to nature |
| **Causal attribution** | Identifying the selective agent requires experiments or strong correlative evidence, not just correlation |
| **Hidden genetic structure** | Migration or sampling of different subpopulations can mimic evolutionary change |

These limits are routinely addressed through replicated designs, genomic data, and controls. They shape the interpretation of individual studies without removing the well-replicated finding that populations evolve measurably within observable time.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Evolution has never been observed." | Allele frequency change, adaptation, new traits, and speciation-related events have been directly documented in laboratory and field studies |
| "Antibiotic resistance is just bacteria 'adapting' and not evolution." | Adaptation by heritable genetic change under selection is evolution, as shown by sequencing resistance mutations |
| "Mutations are induced by the environment to meet needs." | The Luria–Delbrück and replica-plating experiments showed that useful mutations arise randomly before selection, and selection then favors them |
| "Observed changes are only variation within a 'kind'." | The term "kind" has no consistent biological definition, and observed changes include new metabolic capabilities and new species through polyploidy |
| "Natural selection creates the traits individuals need." | Selection changes the frequency of existing variants and does not direct which mutations occur |
| "If evolution is observable, it should be fast everywhere." | Rates depend on generation time, population size, genetic variation, and the strength of selection |
| "The peppered moth story has been debunked." | Early experiments had methodological flaws, but later work, including improved predation experiments and genetic mapping, supported the original interpretation of selective bird predation |
| "Selection always produces adaptation." | Drift, gene flow, constraints, and mutation load also shape populations, and selection does not produce perfect outcomes |
| "Individuals evolve." | Populations evolve. Individuals may change by plasticity, but heritable change in frequencies occurs across generations |

---

### Practice Problems

1. A resistance allele increases from $p_0 = 0.02$ to $p_{10} = 0.30$ over 10 generations in a haploid population. Estimate the selection coefficient using the logit method.
2. Parents selected for body size average 2.0 g larger than the population mean, and the narrow-sense heritability is $h^2 = 0.4$. What response to selection is expected in the next generation?
3. A bacterial culture has $N = 5 \times 10^{9}$ cells and the mutation rate to resistance to drug A is $\mu_A = 2 \times 10^{-9}$ and to drug B is $\mu_B = 5 \times 10^{-9}$ (independent). How many cells are expected to be resistant to A alone, and to both A and B?
4. For a population with $N_e = 20$ and initial heterozygosity $H_0 = 0.6$, estimate heterozygosity after 30 generations of drift.
5. Explain how the Luria–Delbrück experiment distinguishes spontaneous mutation from induced mutation.
6. A favored additive allele has $s = 0.1$ in a population with $N_e = 10^{4}$. Estimate the time to fixation.
7. Describe two methods that help distinguish evolutionary change from phenotypic plasticity.

**Solutions**

1. $\text{logit}(0.30) = \ln(0.30/0.70) = -0.847$ and $\text{logit}(0.02) = \ln(0.02/0.98) = -3.892$. The difference is $3.045$, so $s \approx 3.045/10 \approx 0.30$ per generation.
2. $R = h^2 S = 0.4 \times 2.0 = 0.8$ g.
3. Resistant to A: $5 \times 10^{9} \times 2 \times 10^{-9} = 10$ cells. Resistant to both: $5 \times 10^{9} \times (2 \times 10^{-9})(5 \times 10^{-9}) = 5 \times 10^{9} \times 10^{-17} = 5 \times 10^{-8}$ cells, which is effectively zero.
4. $H_{30} = 0.6\,(1 - 1/40)^{30} = 0.6 \times (0.975)^{30} \approx 0.6 \times 0.468 \approx 0.28$.
5. If mutations were induced by exposure to the agent, each culture would have a similar low chance of producing resistant cells, giving counts close to a Poisson distribution. Instead, resistant counts varied enormously between cultures, with occasional "jackpot" cultures containing very many resistant cells. This fits mutations arising at random times during growth before exposure, so that early mutations produce large clones.
6. $t_{fix} \approx \frac{2}{0.1}\ln(2 \times 10^{4}) = 20 \times 9.90 \approx 198$ generations.
7. Two methods are common-garden experiments, in which individuals from different populations are raised in the same environment so that persistent differences reflect genetics, and resurrection ecology or frozen-ancestor comparisons, in which ancestral and descendant forms are grown under identical conditions. Genomic analysis of allele frequency change and heritability estimates are further options.

---

### Conclusion

Evolution is directly observable. In laboratory experiments such as the *E. coli* long-term study, in medicine through antibiotic and viral evolution, in agriculture through pesticide and herbicide resistance, and in nature through finches, moths, guppies, lizards, sticklebacks, and urban populations, heritable variation, selection, drift, and gene flow produce measurable change in allele frequencies and traits. Modern genomics identifies the specific mutations involved and shows repeated evolution in similar environments. Quantitative tools such as the selection coefficient, the breeder's equation, drift models, and genomic scans allow rigorous testing of selection versus chance. Polyploid and hybrid speciation, along with incipient speciation in insects and birds, demonstrate that new species can arise within human timescales. The limits of observation mean that deep-time branching patterns are inferred from fossils, comparative anatomy, molecular data, and biogeography, but those inferences rest on the same mechanisms that are directly measured today. Together, these lines of evidence form a coherent and mutually supporting case for Darwinian evolutionary theory.

**Related Topics**

- Natural selection and fitness
- Population genetics and the Hardy–Weinberg principle
- Genetic drift, founder effects, and bottlenecks
- Antibiotic resistance and evolutionary medicine
- Speciation mechanisms and reproductive isolation
- Experimental evolution and directed evolution
- Phylodynamics and viral evolution
- Eco-evolutionary dynamics
- Genomic signatures of selection
- Human evolution and recent adaptation