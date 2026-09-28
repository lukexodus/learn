## Characteristics of Living Organisms


### Introduction

Defining life is a foundational problem in biology. No single property separates living from non-living matter; instead, biologists identify a **set of characteristics** that, taken together, distinguish living organisms. An entity is generally considered alive if it exhibits most or all of these properties. Some of them (for example, reproduction) apply to populations or lineages rather than to every individual (a mule is alive but sterile), and some non-living systems (fire, crystals) display a few of them superficially.

**Key Points**

- Life is recognized by a *collection* of properties, not by a single defining trait.
- The core characteristics are: cellular organization, metabolism, homeostasis, growth and development, reproduction, heredity, response to stimuli, adaptation and evolution, and (in many treatments) an ordered, information-based organization.
- Some properties operate at the level of the individual, others at the level of the population or species.
- Borderline cases (viruses, prions, viroids) illustrate that the boundary of "life" is a matter of definition.

### Overview of the Characteristics

| Characteristic | Essential idea | Example |
| --- | --- | --- |
| Cellular organization | Built of one or more cells | Bacterium (unicellular), oak (multicellular) |
| Ordered structure and hierarchy | Complex, specific organization at many levels | Organelles → cells → tissues |
| Metabolism | Chemical reactions that acquire and transform matter and energy | Photosynthesis, respiration |
| Homeostasis | Regulation of a stable internal environment | Body temperature regulation |
| Growth and development | Increase in size/number and programmed change | Seed to adult plant |
| Reproduction | Production of new organisms | Binary fission, sexual reproduction |
| Heredity | Transmission of genetic information | DNA replication and inheritance |
| Response to stimuli | Detection of and reaction to environmental change | Phototropism, reflexes |
| Adaptation and evolution | Populations change over generations via natural selection | Antibiotic resistance |

```mermaid
flowchart TD
    L[Characteristics of Life] --> A[Structural]
    L --> B[Functional]
    L --> C[Continuity and Change]
    A --> A1[Cellular organization]
    A --> A2[Ordered hierarchy]
    B --> B1[Metabolism]
    B --> B2[Homeostasis]
    B --> B3[Response to stimuli]
    B --> B4[Growth and development]
    C --> C1[Reproduction]
    C --> C2[Heredity]
    C --> C3[Adaptation and evolution]
```

### 1. Cellular Organization

All known cellular life is composed of one or more **cells**, the basic structural and functional units of life (cell theory: all organisms are made of cells; the cell is the basic unit of life; all cells arise from pre-existing cells).

- **Prokaryotic cells** (Bacteria and Archaea) lack a membrane-bound nucleus and membrane-bound organelles.
- **Eukaryotic cells** (plants, animals, fungi, protists) have a nucleus and membrane-bound organelles.
- **Unicellular organisms** perform all life functions within one cell; **multicellular organisms** show division of labor among specialized cells.

Every cell is bounded by a **plasma membrane**, which separates the internal environment from the external one and selectively controls the passage of materials.

### 2. Ordered Structure and Hierarchical Organization

Living systems display a high degree of order at every scale: atoms, molecules, macromolecules, organelles, cells, tissues, organs, organ systems, organisms, populations, communities, ecosystems, and the biosphere. At each level, **emergent properties** arise from interactions among components. For example, the ability of a heart to pump blood is not a property of a single cardiac cell in isolation.

Maintaining order locally requires a continuous input of energy. Living organisms do not violate the second law of thermodynamics: they decrease their internal entropy while increasing the entropy of their surroundings by a greater amount.

### 3. Metabolism: Energy Processing and Material Exchange

**Metabolism** is the sum of all chemical reactions in an organism. It comprises:

- **Anabolism:** building complex molecules from simpler ones (consumes energy), for example protein synthesis.
- **Catabolism:** breaking down complex molecules (releases energy), for example cellular respiration.

Organisms are classified by how they obtain energy and carbon:

| Category | Energy source | Carbon source | Example |
| --- | --- | --- | --- |
| Photoautotroph | Light | CO₂ | Plants, cyanobacteria |
| Chemoautotroph | Inorganic chemicals | CO₂ | Nitrifying bacteria |
| Photoheterotroph | Light | Organic compounds | Purple non-sulfur bacteria |
| Chemoheterotroph | Organic compounds | Organic compounds | Animals, fungi |

Two central summary reactions illustrate the energy flow of the biosphere:

$$6\,CO_2 + 6\,H_2O + \text{light energy} \rightarrow C_6H_{12}O_6 + 6\,O_2$$



$$C_6H_{12}O_6 + 6\,O_2 \rightarrow 6\,CO_2 + 6\,H_2O + \text{ATP} + \text{heat}$$

**ATP** (adenosine triphosphate) serves as the main energy currency that couples energy-releasing reactions to energy-requiring ones. **Enzymes** (biological catalysts, mostly proteins) lower activation energy and make metabolic reactions proceed at rates compatible with life.

```mermaid
flowchart LR
    S[Sunlight] --> P[Producers: photosynthesis]
    P --> O[Organic molecules and O2]
    O --> C[Consumers and decomposers: respiration]
    C --> A[ATP for cellular work]
    C --> H[Heat lost to environment]
    C --> R[CO2 and H2O released]
    R --> P
```

### 4. Homeostasis

**Homeostasis** is the maintenance of a relatively stable internal environment despite external fluctuations. It is achieved mainly through **feedback mechanisms**:

- **Negative feedback:** the response reduces the original stimulus (for example, sweating and vasodilation when body temperature rises; insulin lowering blood glucose). This is the dominant stabilizing mechanism.
- **Positive feedback:** the response amplifies the stimulus (for example, oxytocin during childbirth, the action potential upstroke). It drives processes to completion rather than maintaining a set point.

A generic control loop consists of a **stimulus**, a **receptor (sensor)**, a **control center**, an **effector**, and a **response**.

```mermaid
flowchart LR
    ST[Stimulus: change in variable] --> RE[Receptor]
    RE --> CC[Control center]
    CC --> EF[Effector]
    EF --> RS[Response]
    RS -. negative feedback .-> ST
```

Examples include thermoregulation in mammals, osmoregulation in freshwater protists (contractile vacuoles), and stomatal control of water loss in plants.

### 5. Growth and Development

- **Growth** is an increase in size (cell enlargement) and/or number (cell division). Unicellular organisms grow before dividing; multicellular organisms grow through cell division, enlargement, and differentiation.
- **Development** encompasses all the changes an organism undergoes from fertilization (or germination) to maturity and often senescence. It includes **cell differentiation**, **morphogenesis**, and **pattern formation**, guided by genetic programs and environmental cues.

Note that growth in living organisms is *internal* (new material is assimilated and organized by the organism), in contrast with the external accumulation seen in non-living systems such as crystals or stalactites.

### 6. Reproduction

Reproduction generates new individuals and ensures the continuity of a lineage.

| Type | Features | Examples |
| --- | --- | --- |
| Asexual | One parent, genetically similar offspring (clones, barring mutation) | Binary fission, budding, fragmentation, vegetative propagation |
| Sexual | Fusion of gametes, offspring genetically distinct | Most animals and plants |

Reproduction is a property of the **species or lineage** rather than a requirement for every individual. Sterile individuals (for example, worker bees, mules) are still alive.

### 7. Heredity and Genetic Information

Living organisms store hereditary information in nucleic acids, principally **DNA** (RNA in some viruses). The information flow follows the **central dogma**:

$$\text{DNA} \xrightarrow{\text{replication}} \text{DNA} \xrightarrow{\text{transcription}} \text{RNA} \xrightarrow{\text{translation}} \text{Protein}$$

The genetic code is nearly universal across life, which supports the concept of common ancestry. Heredity ensures that traits are passed from parent to offspring, while mutation and recombination generate variation.

### 8. Response to Stimuli (Irritability)

Organisms detect and respond to internal and external changes.

- **Bacteria:** chemotaxis toward nutrients or away from toxins.
- **Plants:** phototropism (growth toward light), gravitropism, thigmotropism (response to touch).
- **Animals:** reflexes and behaviors coordinated by nervous and endocrine systems.

Responses may be rapid (a muscle twitch) or slow (seasonal flowering triggered by photoperiod).

### 9. Adaptation and Evolution

A **population** of organisms changes across generations through processes such as natural selection, genetic drift, mutation, and gene flow. **Adaptations** are heritable traits that enhance survival and reproduction in a particular environment.

Natural selection requires:

1. Variation among individuals in a population
2. Heritability of that variation
3. Differential survival and reproduction related to that variation

**Example:** Bacterial populations exposed to an antibiotic contain rare resistant variants; these survive and reproduce, so resistance becomes more common over successive generations. Evolution occurs at the level of populations, not individuals.

### Additional Properties Often Listed

Different textbooks group or expand these characteristics. Other commonly cited properties include:

- **Chemical uniqueness:** organisms rely on a characteristic set of macromolecules (carbohydrates, lipids, proteins, nucleic acids) dominated by carbon-based (organic) chemistry in aqueous solution.
- **Complexity and interdependence:** parts function together as an integrated system.
- **Movement:** many organisms move, either whole-body or at the cellular/internal level (cytoplasmic streaming, transport). Sessile organisms still show internal movement.
- **Excretion:** removal of metabolic wastes (often folded into metabolism/homeostasis).
- **Nutrition and respiration:** acquisition of nutrients and gas exchange (often folded into metabolism).

### Distinguishing Living from Non-Living Systems

| Property | Living organism | Fire | Crystal | Car |
| --- | --- | --- | --- | --- |
| Cellular organization | Yes | No | No | No |
| Metabolism | Yes | Partial (combustion) | No | Partial (fuel use), externally built |
| Homeostasis | Yes | No | No | Limited (engineered controls) |
| Growth (internal assimilation) | Yes | Expands by consuming fuel | Accretes externally | No |
| Reproduction with heredity | Yes | Spreads, no heredity | No | No |
| Evolution by natural selection | Yes | No | No | No (designed) |

This comparison shows that non-living systems may satisfy one or two criteria but not the full set.

### Borderline Cases and Limitations of Definitions

**Viruses** consist of nucleic acid (DNA or RNA) enclosed in a protein coat (capsid), sometimes with a lipid envelope. They:

- lack cellular organization,
- have no independent metabolism,
- reproduce only inside host cells,
- but carry genetic information and evolve by natural selection.

For these reasons they are often described as being at the "edge of life." Classification varies by author and definition. **Viroids** (naked circular RNA) and **prions** (infectious misfolded proteins) are further borderline entities that are generally not considered living organisms.

Other definitional challenges include dormant forms (bacterial endospores, seeds, tardigrade cryptobiosis), which show minimal or undetectable metabolism yet retain the capacity to resume life processes, and hypothetical alternative biochemistries considered in astrobiology, where Earth-based criteria might not apply directly. [Inference] Any operational definition of life used in astrobiology is likely to emphasize general features (a self-sustaining chemical system capable of Darwinian evolution) rather than Earth-specific chemistry; this is a widely discussed working idea rather than a settled consensus.

### Worked Example: Applying the Criteria

**Example**

Evaluate a yeast cell (*Saccharomyces cerevisiae*) against the characteristics:

| Characteristic | Evidence in yeast |
| --- | --- |
| Cellular organization | Single eukaryotic cell with nucleus, mitochondria, vacuole |
| Metabolism | Ferments glucose to ethanol and CO₂ (anaerobic); respires aerobically |
| Homeostasis | Regulates internal pH and osmotic balance |
| Growth and development | Cell enlarges and buds; can form spores under stress |
| Reproduction | Asexual budding; sexual mating and sporulation |
| Heredity | Genome of about 12 million base pairs stored in DNA |
| Response to stimuli | Chemotropic response toward mating pheromones; stress responses |
| Adaptation and evolution | Populations evolve, for example fungicide resistance |

**Conclusion of the example:** Yeast satisfies every criterion and is unambiguously living.

**Contrast case:** A virus such as influenza fails the cellular-organization and independent-metabolism criteria but satisfies heredity and evolution, which is why it is classified as a borderline entity.

### Common Misconceptions

- **"Anything that moves is alive."** Rivers, clouds, and machines move; many living organisms (for example, plants, sponges) show little visible movement.
- **"Every living thing must reproduce."** Reproduction is a lineage-level requirement; individual sterile organisms remain alive.
- **"Growth alone indicates life."** Crystals and stalactites grow by external accretion, not by internal assimilation and organization.
- **"Dormant means dead."** Seeds and spores can be metabolically minimal yet retain viability.
- **"Individuals evolve."** Individuals develop and change; populations evolve.

### Summary Table for Review

| Concept | Key term(s) |
| --- | --- |
| Structural unit | Cell, plasma membrane, organelles |
| Energy handling | Metabolism, anabolism, catabolism, ATP, enzymes |
| Stability | Homeostasis, negative and positive feedback |
| Life cycle | Growth, differentiation, development, senescence |
| Continuity | Reproduction (asexual and sexual), DNA, heredity |
| Interaction | Stimulus, receptor, effector, response |
| Population-level change | Variation, natural selection, adaptation, evolution |

**Conclusion**

Living organisms are recognized by a combination of cellular organization, ordered structure, metabolism, homeostasis, growth and development, reproduction, heredity, responsiveness, and evolutionary adaptation. No single property is sufficient; together they form an integrated picture of life. Borderline entities such as viruses demonstrate that the definition of life is a useful scientific framework rather than a sharp, universally agreed boundary.

**Related Topics**

- Cell theory and the origin of cells
- Prokaryotic versus eukaryotic cell structure
- Metabolism, enzymes, and ATP in depth
- Homeostasis and feedback control systems
- Heredity, DNA structure, and the central dogma
- Natural selection and the evidence for evolution
- Origin of life hypotheses (abiogenesis, RNA world)
- Viruses: structure, replication, and their place in the tree of life
- Levels of biological organization and emergent properties