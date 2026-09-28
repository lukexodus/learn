## Direct Observation of Evolution


### Overview

Evolution is defined at its most basic level as a **change in the heritable characteristics (allele frequencies) of populations over successive generations**. Because this definition operates on human-observable timescales for organisms with short generation times, evolution can be directly observed, measured, and experimentally manipulated. Direct observation complements the historical lines of evidence (fossils, biogeography, comparative anatomy, molecular sequences) by showing that the processes Darwin proposed (variation, heritability, differential survival and reproduction) operate in real time.

Direct observation takes four main forms:

1. **Field observation** of natural populations responding to environmental change.
2. **Laboratory experimental evolution**, in which replicated populations are propagated under controlled conditions.
3. **Artificial selection**, in which humans impose selection (domestication, breeding).
4. **Observed evolution of pathogens and pests** in response to human interventions (drugs, pesticides).

**Key Points**

- Evolution by natural selection requires three conditions: heritable variation, differential fitness, and a population in which the fitness-relevant trait is passed to offspring.
- Microevolution (change within populations) is directly measurable. Speciation and macroevolutionary patterns are inferred from a combination of observation, experiment, and historical evidence.
- Replicated experiments with frozen "fossil records" of ancestral populations allow tests of repeatability and contingency.
- Observed evolution is often rapid when selection is strong and genetic variation is present.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Allele frequency** | The proportion of a particular allele among all copies of a gene in a population |
| **Selection coefficient ($s$)** | A measure of the relative fitness disadvantage (or advantage) of a genotype |
| **Fitness ($w$)** | The relative reproductive success of a genotype |
| **Heritability ($h^2$)** | The proportion of phenotypic variance attributable to additive genetic variance |
| **Experimental evolution** | Propagating populations under defined conditions and tracking genetic and phenotypic change |
| **Standing genetic variation** | Alleles already present in a population before selection begins |
| **De novo mutation** | A new mutation arising during the experiment or observation period |
| **Selective sweep** | Rapid increase in frequency of a beneficial allele, reducing nearby genetic variation |
| **Parallel evolution** | Similar changes arising independently in separate lineages from similar ancestral states |
| **Contingency** | Dependence of evolutionary outcomes on prior historical events (e.g., which mutations occurred first) |
| **Resistance** | Heritable ability of an organism to survive exposure to a toxic agent |

### Quantifying Evolutionary Change

#### Change in Allele Frequency Under Selection

For a single locus with two alleles, $A$ (frequency $p$) and $a$ (frequency $q = 1 - p$), the change in allele frequency per generation under haploid selection is:

$$\Delta p = \frac{s\,p\,q}{\bar{w}}$$

where $s$ is the selective advantage of allele $A$ and $\bar{w}$ is the mean population fitness. For small $s$, this approximates to $\Delta p \approx s\,p\,q$, so the allele frequency follows a logistic trajectory:

$$\ln\left(\frac{p_t}{q_t}\right) = \ln\left(\frac{p_0}{q_0}\right) + s\,t$$

Plotting $\ln(p/q)$ against time $t$ yields a straight line with slope $s$, which is the standard method for estimating selection coefficients from time-series data.

**Example**

A beneficial allele starts at $p_0 = 0.01$ with $s = 0.1$ per generation.

- Initial log-odds: $\ln(0.01/0.99) \approx -4.595$
- After $t = 50$ generations: $-4.595 + 0.1 \times 50 = 0.405$
- Converting back: $p_{50} = \dfrac{e^{0.405}}{1 + e^{0.405}} \approx 0.60$

**Output**

The beneficial allele rises from 1% to about 60% in 50 generations under these parameters. This assumes constant $s$, no drift, and no other complicating factors, which is an idealization.

```python
import numpy as np

def allele_trajectory(p0, s, generations):
    """Deterministic haploid selection trajectory using the logistic approximation."""
    t = np.arange(generations + 1)
    logit0 = np.log(p0 / (1 - p0))
    logit_t = logit0 + s * t
    return 1 / (1 + np.exp(-logit_t))

traj = allele_trajectory(p0=0.01, s=0.1, generations=100)
for g in (0, 25, 50, 75, 100):
    print(f"Generation {g:>3}: p = {traj[g]:.3f}")

# Estimating s from observed frequencies via linear regression on log-odds
gens = np.array([0, 10, 20, 30, 40])
p_obs = np.array([0.01, 0.026, 0.065, 0.15, 0.31])
logit_obs = np.log(p_obs / (1 - p_obs))
s_est, intercept = np.polyfit(gens, logit_obs, 1)
print(f"Estimated s = {s_est:.3f} per generation")
```

The observed values above are illustrative only, and real datasets require accounting for sampling error and drift.

#### Response to Selection: The Breeder's Equation

For a quantitative trait, the expected evolutionary response in one generation is:

$$R = h^2 S$$

where $R$ is the response to selection (change in the population mean of the trait between generations), $h^2$ is the narrow-sense heritability, and $S$ is the selection differential (difference between the mean of selected parents and the population mean).

**Example**

If the mean seed size is 10.0 mm, selected parents average 12.0 mm ($S = 2.0$ mm), and $h^2 = 0.4$:

$$R = 0.4 \times 2.0 = 0.8 \text{ mm}$$

**Output**

The offspring generation is expected to average about 10.8 mm. This prediction assumes a stable environment and additive genetic control, and real responses vary.

### Field Observations of Evolution in Natural Populations

#### Darwin's Finches and Beak Size (Galápagos)

Peter and Rosemary Grant studied medium ground finches (*Geospiza fortis*) on Daphne Major over multiple decades. During a severe drought in 1976 to 1977, small soft seeds became scarce, and birds with larger, deeper beaks that could crack large hard seeds survived at higher rates. Mean beak depth increased in the survivors' offspring, consistent with the breeder's equation given the measured heritability of beak dimensions. Later climatic reversals (e.g., El Niño rainfall) shifted selection in the opposite direction, showing that selection can fluctuate.

#### Peppered Moth (*Biston betularia*)

In industrial Britain, the dark (carbonaria) form rose in frequency as soot darkened tree surfaces, and then declined as air-quality regulations reduced pollution. Predation experiments, including work by Bernard Kettlewell and later re-analyses by Michael Majerus and colleagues, supported bird predation as a major selective agent. The genetic basis has been traced to a transposable element insertion in the *cortex* gene. Details of the original 1950s experimental design were criticized, but subsequent studies with improved methods broadly supported the selection explanation.

#### Anolis Lizards (Caribbean)

Losos and colleagues introduced *Anolis sagrei* lizards to small Bahamian islands with differing vegetation. Within about a decade, populations on islands with narrower vegetation evolved shorter hind limbs than those on islands with broader perches, matching predictions from the relationship between limb length and perch diameter.

#### Threespine Stickleback (*Gasterosteus aculeatus*)

Marine sticklebacks repeatedly colonized freshwater lakes after glacial retreat. Freshwater populations independently lost bony armor plates in many lakes, a pattern of **parallel evolution** associated with changes in the *Eda* gene, whose low-plated alleles exist at low frequency in marine populations as standing variation. Observations of newly colonized lakes show shifts in armor allele frequency within a few decades.

#### Trinidadian Guppies (*Poecilia reticulata*)

John Endler, David Reznick, and colleagues showed that guppies in streams with high predation matured earlier and were smaller, with drab coloration, compared with guppies from low-predation sites. Transplant experiments moved guppies from high-predation to low-predation sites, and within roughly 11 years (on the order of 30 to 60 generations) the transplanted populations evolved later maturation and other life-history changes.

#### Italian Wall Lizards (*Podarcis sicula*)

In 1971, five adult pairs were moved from one Croatian island to a nearby island (Pod Mrčaru). Decades later, descendants had evolved larger bite force, a more herbivorous diet, and cecal valves (structures in the gut associated with digesting plant matter) that were absent in the source population. The magnitude of change over about 36 years has been widely cited, and the interpretation combines genetic change and possible plastic responses.

#### Rapid Evolution in Response to Human Activities

- **Fishing pressure:** Size-selective fisheries have been associated with earlier maturation and smaller adult size in some fish populations (e.g., Atlantic cod), although separating genetic change from plastic response requires careful study.
- **Ivory poaching:** In some African elephant populations (e.g., Gorongosa National Park, Mozambique), a higher fraction of females lack tusks after a period of heavy poaching during civil conflict.
- **Urban adaptation:** Urban populations of various species (e.g., white clover cyanogenesis, birds' behavioral and physiological traits) show evidence of adaptation to city environments. [Inference] The degree to which changes are genetic rather than plastic differs among cases.

### Laboratory Experimental Evolution

#### Lenski's Long-Term Evolution Experiment (LTEE)

Begun in 1988 by Richard Lenski, the LTEE follows 12 initially identical populations of *Escherichia coli* propagated daily in a glucose-limited medium (with citrate present in the medium as a chelator). Samples are periodically frozen, creating a living "fossil record" that can be revived and compared to later generations, and populations have passed tens of thousands of generations.

Major results include:

- **Fitness increases:** All populations improved in fitness relative to the ancestor, with the rate of improvement slowing but continuing over time (well described by a power-law model).
- **Parallel changes:** Many populations independently evolved larger cell size and similar mutations in certain genes, demonstrating repeatability.
- **Citrate utilization (Cit+):** In one population (Ara-3), after about 31,000 generations, cells evolved the ability to use citrate aerobically. Analysis of frozen samples showed that a series of earlier "potentiating" mutations made the later innovation possible, an example of **historical contingency**. The Cit+ phenotype involved duplication and rearrangement placing a citrate transporter gene under control of an active promoter.
- **Mutator lineages:** Several populations evolved elevated mutation rates through defects in DNA repair.

```mermaid
flowchart TD
    A[Single ancestral E. coli strain] --> B[12 replicate populations]
    B --> C[Daily serial transfer in glucose-limited medium]
    C --> D[Mutation and selection each generation]
    D --> E[Periodic freezing of samples]
    E --> F[Revive ancestral and evolved clones]
    F --> G[Competition assays and genome sequencing]
    G --> H[Measure fitness, repeatability, contingency]
```

#### Other Experimental Evolution Systems

| System | Organism | Key Findings |
| --- | --- | --- |
| **Yeast experimental evolution** | *Saccharomyces cerevisiae* | Adaptation to nutrient limitation; evolution of multicellular "snowflake" clusters in *Saccharomyces* under selection for faster settling |
| **Phage-bacteria coevolution** | Bacteriophages and *Pseudomonas* | Arms-race and fluctuating selection dynamics |
| **Drosophila selection lines** | *Drosophila melanogaster* | Responses to selection for traits like desiccation resistance, longevity, and body size |
| **Pseudomonas fluorescens** | *P. fluorescens* in static microcosms | Adaptive radiation into distinct colony morphotypes (e.g., wrinkly spreader) within days |
| **Multicellularity in algae** | *Chlamydomonas* under predation | Evolution of multicellular colonies in response to predators |

### Artificial Selection

Humans have imposed selection on domesticated species for thousands of years, producing striking changes that provide direct demonstrations of the power of selection acting on heritable variation.

- **Crop plants:** Wild mustard (*Brassica oleracea*) has been bred into cabbage, broccoli, cauliflower, kale, kohlrabi, and Brussels sprouts by selecting for different plant parts.
- **Maize:** Domesticated from teosinte, a grass with small, hard-cased kernels. Changes in a small number of genes (e.g., *teosinte branched1* and *teosinte glume architecture1*) account for major morphological differences.
- **Dog breeds:** Hundreds of breeds derived from wolves, with large differences in size, shape, and behavior developed within a few thousand years or less.
- **Illinois Long-Term Selection Experiment:** Since 1896, maize lines have been selected for high and low oil and protein content. Responses have continued for over 100 generations, showing that abundant heritable variation persists under prolonged selection.
- **Silver fox domestication (Belyaev experiment):** Selection for tameness in foxes over decades produced not only tame behavior but correlated changes in coat color patterns, ear shape, and reproductive physiology, illustrating correlated responses to selection.

### Evolution of Resistance

#### Antibiotic Resistance

Bacterial populations exposed to antibiotics rapidly evolve resistance through:

- **Mutation** (e.g., altered drug targets or efflux regulation)
- **Horizontal gene transfer** of resistance genes on plasmids and transposons
- **Selection** favoring resistant cells when the drug is present

**Example: MRSA.** Methicillin-resistant *Staphylococcus aureus* acquired the *mecA* gene, encoding an altered penicillin-binding protein with low affinity for beta-lactam antibiotics. Resistance emerged within years of the introduction of methicillin in clinical practice.

**Example: The mutant selection concept.** In a large bacterial population, resistant mutants may pre-exist at low frequency. Drug exposure removes susceptible cells, allowing resistant cells to proliferate. This is consistent with the classic Luria-Delbrück (1943) fluctuation test, which showed that resistance mutations arise randomly before selection rather than being induced by the selective agent.

The Luria-Delbrück result can be summarized: if mutations were induced by exposure, the number of resistant colonies across parallel cultures would follow a Poisson distribution with variance equal to the mean. Instead, the observed variance greatly exceeded the mean ("jackpot" cultures where an early mutation produced many resistant descendants), supporting random pre-existing mutation.

#### Pesticide and Herbicide Resistance

Hundreds of insect and weed species have evolved resistance to chemical controls. A well-known example is the evolution of DDT resistance in mosquitoes and other insects, often through changes in target-site sensitivity or increased detoxification enzyme activity. Herbicide-resistant weeds (e.g., glyphosate-resistant *Amaranthus palmeri*) have evolved through mechanisms including gene amplification of the target enzyme gene.

#### Viral Evolution

- **Influenza:** Antigenic drift (accumulated point mutations in surface proteins hemagglutinin and neuraminidase) leads to seasonal changes requiring periodic vaccine updates. Antigenic shift (reassortment of gene segments) can produce novel subtypes.
- **HIV:** High mutation and replication rates allow rapid evolution within a single patient, including resistance to antiretroviral drugs and escape from immune responses.
- **SARS-CoV-2:** Sequencing of viral genomes during the COVID-19 pandemic tracked the emergence and spread of variants in near real time, illustrating phylodynamic approaches to observing evolution.

### Observed Speciation

Direct observation of complete speciation is more difficult because it often takes many generations, but there are documented cases and experiments.

- **Polyploid speciation in plants:** *Tragopogon* (goatsbeard) species *T. mirus* and *T. miscellus* arose in the United States in the 20th century through hybridization between introduced European species followed by genome doubling. These allopolyploids are reproductively isolated from their parents.
- **Hybrid speciation in sunflowers:** Experimental hybridization of *Helianthus annuus* and *H. petiolaris* produced lineages resembling natural hybrid species (*H. anomalus*, *H. deserticola*, *H. paradoxus*).
- **Apple maggot fly (*Rhagoletis pomonella*):** A host shift from hawthorn to introduced apple trees in the 1800s led to host-associated populations differing in emergence timing and host preference, with partial genetic differentiation. This is frequently described as an example of incipient sympatric speciation, and the degree of completed reproductive isolation remains a matter of discussion.
- **Lake Victoria cichlids and Galápagos finches:** Cases where rapid diversification is inferred, including one documented case of a new lineage of Darwin's finches on Daphne Major arising from a rare immigrant hybridization event (the "Big Bird" lineage), which became reproductively isolated from resident species within about two generations due to differences in song and beak morphology. [Inference] Classification of this lineage as a new species reflects the interpretation of the biological species concept and remains a subject of some debate.
- **Laboratory speciation:** Experiments with *Drosophila* and other organisms have produced partial reproductive isolation after selection in divergent environments, although complete speciation in the lab is uncommon.

### Predictions and Tests

Direct observation allows evolution to be treated as a hypothesis-testing science.

1. **Prediction:** Populations under consistent selection should show directional change in the selected trait. **Observed:** Artificial selection lines, LTEE fitness gains.
2. **Prediction:** Replicate populations under similar selection should show similar (parallel) changes. **Observed:** Stickleback armor reduction, LTEE parallel mutations.
3. **Prediction:** Traits with high heritability respond faster than those with low heritability. **Observed:** Selection experiments in agriculture and Drosophila.
4. **Prediction:** Genetic variation is largely random with respect to the direction of selection. **Observed:** Luria-Delbrück fluctuation test.
5. **Prediction:** Removing selection can lead to reversal or relaxed selection. **Observed:** Peppered moth decline of the dark form after pollution control.

### SVG Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif">
<title>Selection Shifts Allele Frequency Over Generations (svg_diagram)</title>
<rect width="640" height="320" fill="#fffdf7" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Selection Shifts Allele Frequency Over Generations (svg_diagram)</text>

<line x1="80" y1="260" x2="580" y2="260" stroke="#333" stroke-width="2" />
<line x1="80" y1="260" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="330" y="295" text-anchor="middle" font-size="13">Generations</text>
<text x="30" y="160" font-size="13" transform="rotate(-90 30 160)" text-anchor="middle">Allele frequency (p)</text>
<text x="70" y="264" text-anchor="end" font-size="11">0</text>
<text x="70" y="64" text-anchor="end" font-size="11">1</text>

<path d="M80,255 C200,252 260,240 330,160 C400,85 470,70 580,66" fill="none" stroke="#c62828" stroke-width="3" />

<path d="M80,240 L150,236 L220,244 L290,238 L360,246 L430,240 L500,244 L580,239" fill="none" stroke="#1565c0" stroke-width="2" stroke-dasharray="6 4" />
<text x="500" y="88" font-size="12" fill="#c62828">Beneficial allele under selection</text>
<text x="400" y="232" font-size="12" fill="#1565c0">Neutral allele (drift only)</text>
</svg>

### Worked Example: Simulating Selection and Drift

The following simulation shows how allele frequency changes in a finite population (Wright-Fisher model) with and without selection, illustrating why replicate populations vary in outcome.

```python
import numpy as np

rng = np.random.default_rng(42)

def wright_fisher(N, p0, s, generations):
    """Haploid Wright-Fisher model with selection coefficient s."""
    p = p0
    trajectory = [p]
    for _ in range(generations):
        # Expected frequency after selection
        p_sel = p * (1 + s) / (p * (1 + s) + (1 - p))
        # Binomial sampling introduces drift
        p = rng.binomial(N, p_sel) / N
        trajectory.append(p)
        if p in (0.0, 1.0):  # loss or fixation
            break
    return np.array(trajectory)

N = 1000
replicates = 10
for label, s in (("Neutral (s=0)", 0.0), ("Selected (s=0.05)", 0.05)):
    finals = []
    for _ in range(replicates):
        traj = wright_fisher(N=N, p0=0.05, s=s, generations=300)
        finals.append(traj[-1])
    print(f"{label}: final p across {replicates} replicates -> {np.round(finals, 2)}")
```

**Output**

Results depend on the random seed, but the typical pattern is that under selection (with $N s \gg 1$) the beneficial allele reaches high frequency in most replicates, whereas neutral alleles either drift to loss or remain at low frequency in most replicates. This reproduces the qualitative outcome of replicated experimental evolution.

### Common Misconceptions

- **Misconception:** "Evolution has never been observed."

  **Clarification:** Changes in heritable traits and allele frequencies have been directly observed and measured in field and laboratory populations. Observed evolutionary change is routine in microbiology, agriculture, and ecology.
- **Misconception:** "Individuals evolve during their lifetime."

  **Clarification:** Populations evolve. Individuals may acclimate or change through plasticity, but evolution refers to changes in the genetic composition of populations across generations.
- **Misconception:** "Resistance evolves because the drug or pesticide causes mutations to appear when needed."

  **Clarification:** Fluctuation tests show that mutations arise randomly with respect to their usefulness, and selection then increases the frequency of resistant variants.
- **Misconception:** "Observed changes are just adaptation within kinds and not real evolution."

  **Clarification:** Accumulated small changes across many generations, together with observed speciation events (such as allopolyploid speciation) and the historical evidence from other lines, are the same process at different timescales. The concept of "kinds" is not a scientific category in taxonomy.
- **Misconception:** "Evolution is always slow."

  **Clarification:** Rates depend on the strength of selection, the amount of heritable variation, generation time, and population size. Rapid evolution over years to decades is documented.

### Limitations and Caveats

- Distinguishing genetic evolution from phenotypic plasticity requires common-garden or breeding experiments, and some published cases of "rapid evolution" involve unresolved contributions from plasticity.
- Laboratory environments are simplified, so results may not fully predict outcomes in complex natural settings.
- Long-term studies face challenges such as changing methods, funding continuity, and detection of small effect sizes against environmental noise.
- Estimates of selection coefficients from time-series data can be biased by drift, migration, or linkage to other selected loci.
- Interpretations of specific cases (e.g., the classification of new lineages as species) depend on the species concept applied and may vary.
- Behavior of models and simulations depends on parameter choices, and outputs may vary between implementations.

### Study Summary Table

| Approach | System | Observation | Evolutionary Principle Demonstrated |
| --- | --- | --- | --- |
| Field study | Darwin's finches | Beak size shifts after drought | Natural selection on heritable traits |
| Field study | Peppered moth | Color morph frequency tracks pollution | Selection by predation |
| Field study | Guppies | Life-history evolution after predator transplant | Rapid adaptive evolution |
| Field study | Sticklebacks | Parallel armor loss in freshwater | Repeatability, standing variation |
| Lab evolution | LTEE E. coli | Sustained fitness gains, Cit+ innovation | Contingency and adaptation |
| Artificial selection | Maize, dogs, Brassica | Large morphological divergence | Selection on heritable variation |
| Resistance | Bacteria, insects, weeds | Rapid resistance evolution | Selection of pre-existing variants |
| Speciation | *Tragopogon*, sunflowers | New reproductively isolated lineages | Speciation observed in real time |

**Conclusion**

Direct observation shows that evolution is not solely a historical inference but an ongoing, measurable process. Field studies document natural selection changing traits within years to decades, laboratory experiments reveal the interplay of mutation, selection, drift, and contingency across tens of thousands of generations, artificial selection demonstrates the extent of change achievable from heritable variation, and the rapid evolution of resistance in pathogens and pests has direct practical consequences for medicine and agriculture. These observations are quantitatively consistent with population genetic theory and with the patterns seen in the fossil, anatomical, biogeographic, and molecular records.

**Related Topics**

- Population Genetics and the Hardy-Weinberg Principle
- Natural Selection: Modes and Mechanisms
- Genetic Drift and the Founder Effect
- Speciation Mechanisms and the Species Concepts
- Coevolution and Evolutionary Arms Races
- Antibiotic Resistance and Evolutionary Medicine
- Adaptive Radiation
- Quantitative Genetics and Heritability
- Experimental Design in Evolutionary Biology
- Phylodynamics and Real-Time Pathogen Evolution