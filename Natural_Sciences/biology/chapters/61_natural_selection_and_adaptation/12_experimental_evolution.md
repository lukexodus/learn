## Experimental Evolution


### Overview

Experimental evolution is the direct empirical study of evolutionary processes by maintaining replicate populations of organisms under controlled, defined selective conditions over multiple generations, allowing researchers to observe evolutionary change (genetic, phenotypic, or both) in real time. Unlike comparative or observational approaches, experimental evolution permits controlled manipulation of selective pressures, replication across independent populations, and direct comparison to ancestral states, providing some of the most rigorous empirical tests of evolutionary theory.

### Core Methodological Principles

**Key Points**

- **Replication**: maintaining multiple independent populations under identical selective conditions allows researchers to distinguish deterministic/repeatable evolutionary responses from stochastic, population-specific outcomes (directly informing questions of convergence versus contingency)
- **Defined selective regime**: the experimenter controls (and can systematically vary) the specific selective pressure(s) applied, in contrast to the often confounded, multifactorial selective pressures present in natural populations
- **Ancestral reference**: a frozen, cryopreserved, or otherwise archived ancestral population sample allows direct comparison between evolved and ancestral states at any point during or after the experiment (a technique often termed a "fossil record" for microbial experimental evolution)
- **Sufficient generations**: because evolutionary change accumulates gradually, experimental evolution typically requires organisms with short generation times to observe substantial evolutionary change within a feasible experimental timeframe

### Model Systems in Experimental Evolution

**Key Points**

- **Microbial systems** (bacteria, especially *Escherichia coli*; yeast): favored for extremely short generation times (allowing thousands of generations within months to years), large population sizes, ease of cryopreservation, and genomic tractability
- ***Drosophila melanogaster***: widely used for multicellular eukaryotic experimental evolution given short generation time (relative to most multicellular organisms), well-characterized genetics, and ease of laboratory maintenance
- **Other model systems**: *Caenorhabditis elegans*, *Daphnia*, RNA viruses/bacteriophages (extremely short generation times, useful for host-parasite coevolution experiments), and various plant systems

### The Lenski Long-Term Evolution Experiment (LTEE)

**Key Points**

- Initiated by Richard Lenski in 1988, the LTEE maintains twelve replicate populations of *E. coli*, founded from a single common ancestral clone, propagated by daily serial transfer in a defined glucose-limited minimal medium, and has continued for tens of thousands of generations, representing one of the longest-running controlled evolution experiments
- Provides direct empirical documentation of numerous evolutionary phenomena: parallel/convergent fitness increases across replicate populations (with fitness gains showing a decelerating trajectory over time, broadly consistent with diminishing-returns models of adaptation), diverse genetic bases for parallel phenotypic outcomes across replicate lines, and the emergence of novel, unanticipated adaptive innovations
- A particularly notable outcome: one replicate population evolved the novel capacity to metabolize citrate (a compound present but not normally utilizable as a carbon source under aerobic conditions by ancestral *E. coli*) after tens of thousands of generations, following a documented series of potentiating mutations — providing a well-characterized empirical case study of historical contingency in adaptive evolution (a specific early "potentiating" mutation was required before the citrate-utilization trait could subsequently evolve, and this potentiating step did not occur, or did not occur with equivalent effect, in the other eleven replicate populations)

```mermaid
flowchart TD
    A["Single Ancestral E. coli Clone"] --> B["Population 1"]
    A --> C["Population 2"]
    A --> D["... (12 replicate populations)"]
    B --> E["Daily serial transfer, glucose-limited medium"]
    C --> E
    D --> E
    E --> F["Parallel fitness gains across replicates"]
    E --> G["Population-specific innovations (e.g., citrate utilization)"]
```

### Key Questions Addressed by Experimental Evolution

#### Repeatability and Predictability of Evolution

**Key Points**

- By running multiple replicate populations under identical selective conditions, experimental evolution directly tests the degree to which evolutionary outcomes are predictable/repeatable versus contingent on chance historical events, connecting directly to the convergence-versus-contingency debate discussed under convergent evolution
- The LTEE and similar experiments have documented both substantial parallelism (repeated evolution of similar fitness trajectories and, in some cases, repeated mutations at the same genes or even same nucleotide sites across independent replicates) and clear examples of contingency-dependent divergent outcomes (the citrate-utilization case being the most prominent)

#### Genetic Basis of Adaptation

**Key Points**

- Whole-genome sequencing of evolved populations (compared against the archived ancestral genome) allows direct identification of the specific mutations underlying observed adaptive phenotypic changes, providing a level of mechanistic resolution generally unavailable in purely observational field studies
- Enables direct empirical study of questions such as: the relative importance of standing genetic variation versus new mutation in adaptation, the typical genetic architecture of adaptive traits (few large-effect mutations versus many small-effect mutations), and the dynamics of clonal interference in large asexual populations (directly relevant to the Fisher-Muller hypothesis discussed under the evolution of sex)

#### Fitness Landscape Exploration

**Key Points**

- Experimental evolution allows direct empirical mapping of fitness trajectories over time and, in some designs, direct measurement of fitness effects of specific mutations (including epistatic interactions between mutations), providing empirical tests of theoretical fitness landscape models
- **Epistasis** (non-additive interaction between the fitness effects of different mutations) has been extensively documented in experimental evolution studies, often showing patterns of **diminishing-returns epistasis** (a given beneficial mutation provides a smaller fitness benefit when it occurs on a genetic background already carrying other beneficial mutations), which helps explain the commonly observed decelerating fitness trajectory in long-term evolution experiments

#### Testing Specific Evolutionary Hypotheses

**Key Points**

- Experimental evolution has been used to directly test hypotheses regarding the evolution of sex and recombination (e.g., experiments comparing adaptation rates in sexual versus asexual yeast or *Chlamydomonas* populations under varying selective conditions), the Red Queen hypothesis (host-parasite coevolution experiments using bacteria and bacteriophages), the evolution of cooperation (experimental manipulation of relatedness or interaction structure in microbial populations), and the tempo and genetic basis of local adaptation to novel environments

### Directed/Artificial Selection Experiments

**Key Points**

- A related but distinct experimental evolution approach involves the experimenter directly selecting individuals with desired trait values each generation (as opposed to imposing an environmental selective regime and allowing natural selection to act), analogous to traditional artificial selection/breeding but conducted under controlled experimental conditions with explicit quantitative genetic analysis
- Classic examples include long-term artificial selection experiments for traits such as oil and protein content in maize (the Illinois Long-Term Selection Experiment, ongoing since 1896) and bristle number in *Drosophila*, used to study the long-term dynamics of response to sustained directional selection, including the depletion of genetic variance and eventual selection response plateaus

### Experimental Evolution and Antibiotic/Pesticide Resistance

**Key Points**

- Experimental evolution methodology is directly applied to studying the evolution of antibiotic resistance in bacteria (e.g., serial passage experiments under increasing antibiotic concentration gradients, sometimes using specialized devices such as the "morbidostat" or large agar-plate gradient devices sometimes termed "MEGA-plates")
- Provides direct, real-time observation of resistance mutation acquisition order, the fitness costs associated with resistance mutations (and subsequent compensatory mutations that can reduce these costs), and evolutionary trajectories toward multi-drug resistance, with direct applied relevance to clinical and public health antibiotic stewardship strategies

### Advantages and Limitations of Experimental Evolution

**Key Points**

- **Advantages**: controlled selective regime, replication, direct ancestral comparison, mechanistic genetic resolution, and the ability to directly test specific theoretical predictions under defined conditions
- **Limitations**: typically restricted to organisms with short generation times, meaning direct experimental study of long-generation-time organisms (most vertebrates, long-lived plants) is generally infeasible within realistic experimental timeframes; laboratory conditions may not fully capture the ecological complexity (multi-species interactions, spatial heterogeneity, fluctuating natural environmental conditions) present in natural populations, raising questions about the generalizability of laboratory-evolved outcomes to natural evolutionary dynamics
- **Population size constraints**: laboratory population sizes, while often large in absolute terms for microbial systems, may still differ substantially from natural population sizes and structures in ways that affect the relative importance of drift versus selection

[Inference: The degree to which laboratory experimental evolution findings generalize to natural populations experiencing more complex, fluctuating, and multi-species selective environments is not fully established and likely varies depending on the specific evolutionary process and organism under study; experimental evolution is best understood as providing rigorous mechanistic tests of specific theoretical predictions under simplified conditions, complementing rather than replacing field-based and comparative evolutionary research.]

### Connection to Broader Population Genetics and Molecular Evolution Theory

**Key Points**

- Experimental evolution provides direct empirical tests of core population genetics predictions covered throughout this syllabus, including selective sweep dynamics and genomic signatures (directly observable via genome resequencing of evolving populations), clonal interference and the Fisher-Muller hypothesis, mutation accumulation dynamics (Muller's Ratchet, directly testable via mutation accumulation line experiments), and the tempo of adaptation under varying population size and mutation supply conditions
- Represents a methodologically distinct but theoretically integrated complement to the coalescent-based, comparative, and field-based approaches covered elsewhere in this curriculum, closing the loop between theoretical population genetics predictions and direct empirical, real-time observation of evolutionary process

### Emerging Directions

**Key Points**

- Increasing integration of experimental evolution with high-throughput genome sequencing (enabling dense temporal sampling of evolving populations, sometimes termed "evolve and resequence" or E&R approaches) has substantially increased the resolution at which adaptive genetic changes can be tracked in real time
- Experimental evolution approaches are increasingly applied to more complex multicellular and multi-species systems, including experimental coevolution studies and synthetic microbial community evolution, extending the methodology's applicability beyond the traditionally dominant single-species microbial model systems

**Related Topics**

- Coalescent Theory (genomic signatures of selection)
- Evolution of Sex and Recombination (clonal interference, Fisher-Muller hypothesis)
- Convergent Evolution (repeatability and contingency)
- Ecological Genetics and Local Adaptation
- Coevolution and Evolutionary Arms Races
- Muller's Ratchet and Mutation Accumulation
- Epistasis and Fitness Landscapes