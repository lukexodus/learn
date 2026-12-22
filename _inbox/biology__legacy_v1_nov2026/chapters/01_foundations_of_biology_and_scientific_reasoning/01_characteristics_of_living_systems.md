## Characteristics of Living Systems


### Overview and Learning Path

Biologists have no single universally accepted definition of "life." Instead, they describe living systems by a set of **characteristics** that, taken together, distinguish living organisms from non-living matter. Textbooks list anywhere from five to nine of them. This reference covers the commonly cited set (organization, metabolism, homeostasis, response to stimuli, growth and development, reproduction, heredity, and evolution), plus the physical and chemical basis of life, borderline cases, competing definitions, and an experimental design for testing the characteristics.

**Learning progression:**

1. Prerequisites: the vocabulary needed to read the characteristics.
2. Concrete observations: sorting familiar things into living and non-living.
3. Each characteristic, with worked examples and checkpoints.
4. Borderline cases and alternative definitions, which only make sense once the characteristics are secure.

---

### Prerequisites

We need these first, because every characteristic below is described using them.

| Term | Definition | Why it is needed |
| --- | --- | --- |
| **System** | A defined set of interacting parts treated as a unit. An **open system** exchanges matter and energy with its surroundings; a **closed system** exchanges only energy; an **isolated system** exchanges neither. | Organisms are open systems. |
| **Matter** and **energy** | Matter is anything with mass that occupies space. Energy is the capacity to do work or transfer heat. | Metabolism and homeostasis are about moving matter and energy. |
| **Atom** and **molecule** | An atom is the smallest unit of a chemical element. A molecule is two or more atoms bonded together. | Organization begins at this level. |
| **Cell** | A membrane-bound unit containing the molecular machinery of life. | The basic structural unit of organisms. |
| **Organism** | An individual living entity. | Many characteristics apply at this level. |
| **Population** and **species** | A population is a group of interbreeding individuals of one species in one place. A species is, in the simplest sense, a group of organisms that can interbreed and produce fertile offspring (the definition has known exceptions). | Evolution acts on populations, not individuals. |
| **DNA** (deoxyribonucleic acid) | A molecule that stores hereditary information as a sequence of four chemical bases. | Heredity and evolution depend on it. |
| **Enzyme** | A protein that speeds up a specific chemical reaction. | Metabolism depends on enzymes. |
| **Stimulus** | A change in the internal or external environment that an organism can detect. | Defines response and homeostasis. |

---

### Starting Concretely: Sorting Familiar Things

Before extracting principles, examine concrete cases. Consider six items and ask what each does:

| Item | Observed behavior |
| --- | --- |
| Dog | Eats, grows from a puppy, reacts to sounds, has puppies, resembles its parents. |
| Candle flame | Consumes wax and oxygen, produces heat and light, gets bigger or smaller, can spread to other wicks. |
| Quartz crystal | Can grow larger in mineral-rich solution, has a highly ordered structure. |
| Dry bean seed | Shows almost no activity until given water and warmth, then sprouts. |
| Car | Burns fuel, moves, responds to a driver, is assembled in factories. |
| Virus particle | Is inert outside a host cell, but replicates and changes over generations when inside one. |

**Observations to extract:**

- Some items show *one or two* life-like behaviors (the flame consumes fuel and "grows"; the crystal "grows" and is organized) but not the full combination.
- The seed shows that low activity at a given moment does not mean non-living. Living systems can be dormant.
- The virus is the hardest case, which is why this topic needs a framework instead of a single test.

**Principle:** No single behavior separates living from non-living. A living system is recognized by a *combination* of properties that work together. The properties are listed next.

---

### The Characteristics at a Glance

```mermaid
flowchart TD
    L["Living system"] --> A["Organization"]
    L --> B["Metabolism and energy processing"]
    L --> C["Homeostasis"]
    L --> D["Response to stimuli"]
    L --> E["Growth and development"]
    L --> F["Reproduction"]
    L --> G["Heredity"]
    L --> H["Evolution and adaptation"]
```

---

### 1. Organization

#### Cellular Basis

All known organisms are made of one or more **cells**. This is formalized as **Cell Theory**, which states that:

1. All living organisms are composed of one or more cells.
2. The cell is the basic structural and functional unit of life.
3. All cells arise from pre-existing cells.

Organisms fall into three domains: **Bacteria**, **Archaea**, and **Eukarya**. Bacteria and Archaea are **prokaryotic** (no membrane-bound nucleus). Eukarya are **eukaryotic** (DNA enclosed in a nucleus, plus membrane-bound organelles).

#### Hierarchical Organization

Living systems are organized in levels, where each level has **emergent properties**, meaning properties that arise from the interaction of the parts and are not present in the parts alone. For example, a single neuron cannot think, but networks of neurons produce thought.

```mermaid
flowchart TD
    A[Atom] --> B[Molecule]
    B --> C[Organelle]
    C --> D[Cell]
    D --> E[Tissue]
    E --> F[Organ]
    F --> G[Organ system]
    G --> H[Organism]
    H --> I[Population]
    I --> J[Community]
    J --> K[Ecosystem]
    K --> L[Biosphere]
```

Unicellular organisms skip the tissue, organ, and organ-system levels: the cell *is* the organism.

#### Chemical Organization

- Living matter is dominated by six elements: carbon, hydrogen, oxygen, nitrogen, phosphorus, and sulfur (CHONPS).
- Four classes of **macromolecules** are universal: carbohydrates, lipids, proteins, and nucleic acids.
- Water is the main solvent inside cells, and its properties (polarity, hydrogen bonding) shape cellular chemistry.
- All known life uses nucleic acids to store information, proteins for most functional work, and a (nearly) universal genetic code.

#### Why Cells Are Small: Surface Area to Volume Ratio

A cell exchanges materials with its environment across its surface, but its needs scale with its volume. For a spherical cell of radius $r$:

$$\frac{SA}{V} = \frac{4\pi r^2}{\frac{4}{3}\pi r^3} = \frac{3}{r}$$

**Worked Example:**

| Radius ($r$) | $SA/V = 3/r$ |
| --- | --- |
| 1 µm | 3 µm⁻¹ |
| 10 µm | 0.3 µm⁻¹ |
| 100 µm | 0.03 µm⁻¹ |

Increasing radius 100-fold reduces the surface-to-volume ratio 100-fold. A very large cell would struggle to supply its interior by diffusion. This is one reason most cells are microscopic, and why larger organisms are made of many small cells instead of one huge cell.

**Key Points**

- Organization is hierarchical, with emergent properties at each level.
- Cell Theory is the foundation of biological organization.
- Surface-area-to-volume constraints help explain cell size limits.

**Checkpoint 1:** Explain why a sphere of radius 50 µm has a smaller surface-to-volume ratio than one of radius 5 µm, and what consequence this has for nutrient supply.

*Answer:* $3/50 = 0.06$ versus $3/5 = 0.6$ µm⁻¹. The larger cell has relatively less membrane per unit of interior, so diffusion cannot supply the interior as efficiently.

---

### 2. Metabolism and Energy Processing

**Metabolism** is the sum of all chemical reactions in an organism. It has two directions:

- **Catabolism**: breaking down molecules, usually releasing energy (e.g., breaking down glucose).
- **Anabolism**: building complex molecules from simpler ones, usually requiring energy (e.g., building proteins from amino acids).

Metabolic reactions are organized into **pathways** (sequences of reactions), each step catalyzed by a specific enzyme.

#### ATP as Energy Currency

Cells transfer energy using **ATP** (adenosine triphosphate). Hydrolysis of ATP to ADP and inorganic phosphate releases energy that cells couple to energy-requiring processes. Under standard conditions the free energy change is approximately:

$$\Delta G^{\circ\prime} \approx -30.5\ \text{kJ/mol}$$

Values inside real cells differ from the standard value because of the actual concentrations of reactants and products.

#### Thermodynamics and Life

Living systems might seem to violate the Second Law of Thermodynamics because they maintain highly ordered structures. They do not, because organisms are **open systems**. They decrease local entropy (disorder) by increasing the entropy of their surroundings (releasing heat and waste). The requirement is:

$$\Delta S_{total} = \Delta S_{system} + \Delta S_{surroundings} \geq 0$$

Spontaneity of a reaction at constant temperature and pressure is described by the Gibbs free energy change:

$$\Delta G = \Delta H - T\Delta S$$

Reactions with $\Delta G < 0$ can proceed spontaneously; cells couple unfavorable reactions ($\Delta G > 0$) to favorable ones such as ATP hydrolysis.

#### Energy Sources

| Strategy | Energy source | Carbon source | Example |
| --- | --- | --- | --- |
| Photoautotroph | Light | CO₂ | Plants, algae, cyanobacteria |
| Chemoautotroph | Inorganic chemicals | CO₂ | Sulfur-oxidizing bacteria at hydrothermal vents |
| Photoheterotroph | Light | Organic compounds | Some purple non-sulfur bacteria |
| Chemoheterotroph | Organic compounds | Organic compounds | Animals, fungi, many bacteria |

Two linked core processes illustrate energy flow in many ecosystems:

$$6\,CO_2 + 6\,H_2O + \text{light energy} \rightarrow C_6H_{12}O_6 + 6\,O_2$$



$$C_6H_{12}O_6 + 6\,O_2 \rightarrow 6\,CO_2 + 6\,H_2O + \text{energy (ATP and heat)}$$

The first is photosynthesis (net); the second is aerobic cellular respiration (net). Both are summaries of many enzyme-catalyzed steps.

#### Metabolic Rate and Body Size

Across many animal groups, basal metabolic rate $B$ rises with body mass $M$ roughly as:

$$B \propto M^{3/4}$$

This is known as Kleiber's law. The exponent of about 0.75 is an empirical observation, and both the mechanistic explanation and whether the exponent is truly universal remain debated in the literature.

**Key Points**

- Metabolism combines catabolism and anabolism, coordinated by enzymes.
- ATP couples energy-releasing reactions to energy-requiring ones.
- Organisms are open systems, so maintaining order is consistent with thermodynamics.

**Checkpoint 2:** Why does a candle flame, which also converts chemical energy to heat and light, not count as having metabolism?

*Answer:* Combustion is an uncontrolled chemical reaction. It lacks enzyme-catalyzed pathways, energy coupling through carriers such as ATP, and regulation by the system itself. It also does not build or maintain its own structure.

---

### 3. Homeostasis

**Homeostasis** is the regulation of an organism's internal conditions within a range compatible with survival, despite external change. It is *dynamic equilibrium*, meaning continuous adjustment, and not a fixed, unchanging state.

#### Components of a Feedback Loop

- **Set point**: the target value or range.
- **Sensor (receptor)**: detects the current value.
- **Control center (integrator)**: compares the current value to the set point.
- **Effector**: carries out a corrective action.

#### Negative Feedback

In **negative feedback**, the response *reduces* the original deviation, which stabilizes the variable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270" role="img">
<title>Negative Feedback Loop (svg_diagram)</title>
<text x="320" y="28" font-size="15" font-family="sans-serif" text-anchor="middle" fill="#888">Negative Feedback Loop (svg_diagram)</text>
<rect x="20" y="100" width="120" height="60" rx="8" fill="#eef3fa" stroke="#444" />
<text x="80" y="127" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">Stimulus:</text>
<text x="80" y="144" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">deviation</text>
<rect x="180" y="100" width="120" height="60" rx="8" fill="#eef3fa" stroke="#444" />
<text x="240" y="127" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">Sensor</text>
<text x="240" y="144" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">(receptor)</text>
<rect x="340" y="100" width="120" height="60" rx="8" fill="#eef3fa" stroke="#444" />
<text x="400" y="127" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">Control center</text>
<text x="400" y="144" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">(compares to set point)</text>
<rect x="500" y="100" width="120" height="60" rx="8" fill="#eef3fa" stroke="#444" />
<text x="560" y="135" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">Effector</text>
<line x1="140" y1="130" x2="178" y2="130" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="130" x2="338" y2="130" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="460" y1="130" x2="498" y2="130" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<rect x="500" y="200" width="120" height="50" rx="8" fill="#e8f5e9" stroke="#444" />
<text x="560" y="222" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">Response:</text>
<text x="560" y="238" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#111">restores set point</text>
<line x1="560" y1="160" x2="560" y2="198" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<polyline points="500,225 80,225 80,162" fill="none" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<text x="290" y="216" font-size="11" font-family="sans-serif" text-anchor="middle" fill="#888">the response reduces the original deviation</text>
</svg>

**Example: Body Temperature in Humans**

- Set point: approximately 37 °C (normal values vary between individuals and across the day).
- Too warm: sensors in the skin and hypothalamus signal effectors, which cause sweating and dilation of skin blood vessels, increasing heat loss.
- Too cold: shivering and constriction of skin blood vessels increase heat production and reduce heat loss.

**Example: Blood Glucose**

- After a meal, rising blood glucose triggers pancreatic beta cells to release insulin, which promotes glucose uptake and storage.
- When glucose falls, pancreatic alpha cells release glucagon, which promotes release of stored glucose.

#### Positive Feedback

In **positive feedback**, the response *amplifies* the original change. It is less common in homeostasis and usually drives a process to completion. Examples include oxytocin release during childbirth (contractions stimulate more oxytocin release until delivery) and the rising phase of a nerve cell's action potential.

#### Homeostasis Beyond Animals

- Plants regulate water loss by opening and closing stomata (pores in leaves).
- Bacteria regulate internal pH and ion concentrations using membrane pumps and transporters.

#### Simulation: A Toy Model of Negative Feedback

The following Python model illustrates the logic of negative feedback. It is a simplified teaching model, not a physiological model, and the parameter values are illustrative.

```python
set_point = 37.0     # target temperature
k = 0.02             # heat loss coefficient per time step
P0 = k * (set_point - 20.0)  # baseline heat production balancing loss at 20 degrees ambient
gain = 0.5           # strength of the corrective response
steps = 200
change_at = 100      # time step when the environment cools

def run(gain):
    T = [set_point]
    for t in range(1, steps):
        ambient = 20.0 if t < change_at else 5.0
        error = set_point - T[-1]
        power = max(P0 + gain * error, 0.0)   # effector output, cannot be negative
        T.append(T[-1] + (power - k * (T[-1] - ambient)))
    return T

regulated = run(gain)
unregulated = run(0.0)

for step in (99, 100, 110, 199):
    print(f"step {step}: regulated={regulated[step]:.2f}  unregulated={unregulated[step]:.2f}")
```

**Output** (computed from the model's recurrence; rounding may differ slightly):



```
step 99: regulated=37.00  unregulated=37.00
step 100: regulated=36.70  unregulated=36.70
step 110: regulated=36.42  unregulated=34.01
step 199: regulated=36.42  unregulated=23.99
```

**Interpretation:** After the environment cools, the regulated system settles near its set point (about 0.58 °C below it in this model), while the unregulated system keeps drifting toward a much lower temperature. This model also shows a real property of simple proportional control: a small residual offset persists. Real organisms use multiple, layered mechanisms to keep variables within narrow ranges. Behavior in this toy model varies with the chosen parameters.

**Key Points**

- Homeostasis keeps internal variables within a viable range using feedback loops.
- Negative feedback stabilizes; positive feedback amplifies.
- Homeostasis is a dynamic process, not constancy.

**Checkpoint 3:** Identify the sensor, control center, and effector when your blood glucose falls.

*Answer (typical description):* Sensor: pancreatic alpha cells (detecting low glucose). Control center: the pancreatic cells' response circuitry (the islet itself acts as the integrator). Effector: liver cells that release stored glucose in response to glucagon.

---

### 4. Response to Stimuli

Living systems detect and respond to changes in their environment. The response may be fast or slow, and it does not necessarily involve movement.

| Category | Description | Example |
| --- | --- | --- |
| **Taxis** | Directed movement toward or away from a stimulus | *E. coli* chemotaxis toward nutrients (alternating "runs" and "tumbles") |
| **Tropism** | Directional growth in response to a stimulus | Plant stems bending toward light (phototropism), mediated by the hormone auxin |
| **Nastic movement** | Non-directional response to a stimulus | *Mimosa pudica* leaflets folding when touched |
| **Reflex** | Rapid, automatic response through a neural pathway | Withdrawing a hand from a hot surface |
| **Immune response** | Detection and response to pathogens or foreign molecules | Antibody production |

**Terminology caution:** The word "adaptation" has multiple meanings. *Acclimatization* or *physiological adaptation* is a change within an individual's lifetime (e.g., producing more red blood cells at altitude). *Evolutionary adaptation* is a heritable trait shaped by natural selection across generations. Response to stimuli is the first meaning, not the second.

**Key Points**

- Response occurs at every level, from single cells to whole organisms.
- Detection (a receptor) is always linked to a response (an effector).

**Checkpoint 4:** A sunflower bends toward light, and a *Mimosa* leaf folds when touched. Which is a tropism and which is a nastic movement?

*Answer:* Bending toward light is directional, so it is a tropism (phototropism). The *Mimosa* folding does not depend on the direction of touch, so it is nastic.

---

### 5. Growth and Development

**Growth** is an increase in size or number of cells. **Development** is the series of changes in structure and function over an organism's life cycle.

#### Mechanisms

- **Cell division** increases cell number. Bacteria divide by **binary fission**; eukaryotic cells divide by **mitosis** followed by cytokinesis.
- **Cell expansion** increases cell size (important in plants).
- **Differentiation** is the process by which cells become specialized in structure and function while (in most cases) keeping the same DNA. It is driven by differences in which genes are expressed.
- **Morphogenesis** is the shaping of body form.
- Plants grow throughout life at regions of dividing cells called **meristems**; most animals have a more determinate body plan.

#### Distinguishing Biological Growth from Other Growth

A crystal also grows, but only by external accretion of identical units, with no internal differentiation and no metabolic assembly of new material. Biological growth is driven from within, by metabolism and by genetically encoded instructions.

#### Population Growth Math (Bacteria as an Example)

Under ideal conditions, a bacterial population grows exponentially:

$$N(t) = N_0 \cdot 2^{t/g}$$

where $N_0$ is the initial number of cells, $t$ is elapsed time, and $g$ is the generation (doubling) time.

**Worked Example:** Start with $N_0 = 100$ cells and $g = 30$ minutes. After $t = 3$ hours (180 minutes):

$$N = 100 \cdot 2^{180/30} = 100 \cdot 2^{6} = 6400 \text{ cells}$$

Real populations cannot grow exponentially indefinitely because resources run out. The **logistic model** adds a carrying capacity $K$:

$$\frac{dN}{dt} = rN\left(1 - \frac{N}{K}\right)$$

Doubling times depend strongly on species and conditions; the figure used here is illustrative.

**Key Points**

- Growth is a change in size or number; development is a change in form and function.
- Differentiation produces specialized cells from the same genome.
- Biological growth is internally driven, unlike crystal growth.

**Checkpoint 5:** With $g = 20$ minutes and $N_0 = 1$, how many cells after 2 hours, ignoring limits?

*Answer:* $2^{120/20} = 2^6 = 64$ cells.

---

### 6. Reproduction

**Reproduction** produces new organisms and is how living systems persist across generations.

| Type | Features | Examples |
| --- | --- | --- |
| **Asexual** | One parent; offspring are genetically near-identical (differences come from mutation) | Binary fission, budding (yeast, *Hydra*), fragmentation, vegetative propagation in plants, parthenogenesis in some animals |
| **Sexual** | Two parents contribute gametes; offspring combine genetic material | Most animals and plants; some fungi and protists |

Sexual reproduction relies on **meiosis**, a cell division that halves the chromosome number to produce gametes, followed by **fertilization**. It generates genetic variation through independent assortment, crossing over (recombination), and the combining of two parental genomes.

**Important nuance:** Reproduction is a property of *lineages and populations*. A given individual does not have to reproduce to be alive. A worker bee, a sterile mule, or a person who chooses not to have children is still alive. The characteristic describes the capacity of the living system as a whole to continue through reproduction.

**Key Points**

- Asexual reproduction copies; sexual reproduction recombines.
- Reproduction is a population-level characteristic, not an individual requirement.

**Checkpoint 6:** Mules are generally sterile. Are they alive? Explain.

*Answer:* Yes. They show organization, metabolism, homeostasis, response, and growth. Reproduction is a population-level characteristic and does not need to be exhibited by every individual.

---

### 7. Heredity and Genetic Information

**Heredity** is the transmission of traits from parents to offspring via genetic material.

- Genetic information is encoded in the sequence of nucleotides in DNA (in some viruses, RNA).
- A **gene** is a segment of DNA that encodes a functional product, typically a protein or functional RNA.
- The **genotype** is the genetic makeup; the **phenotype** is the observable traits resulting from genotype and environment.

#### The Central Dogma

Information typically flows:

$$\text{DNA} \xrightarrow{\text{transcription}} \text{RNA} \xrightarrow{\text{translation}} \text{Protein}$$

Known exceptions exist, such as reverse transcription (RNA to DNA) in retroviruses.

#### Fidelity and Variation

- DNA replication is highly accurate, and cells have proofreading and repair systems.
- Rare errors and damage produce **mutations**, which are the ultimate source of new genetic variants.
- The genetic code is nearly universal, in which the same three-nucleotide codons specify the same amino acids across most organisms. Minor variants exist in some organelles and organisms.

**Key Points**

- Hereditary information is stored in nucleic acids and expressed through RNA and protein.
- Mutation introduces new variation; replication fidelity preserves information.

**Checkpoint 7:** Why is a copying error in a skin cell usually not inherited by offspring, while one in a gamete can be?

*Answer:* Offspring develop from gametes, so only mutations in the germ line (gamete-producing cells) can be passed on.

---

### 8. Evolution and Adaptation

**Evolution** is, in the population genetics sense, a change in the frequencies of heritable traits (allele frequencies) in a population across generations. Individuals do not evolve; populations do.

#### Conditions for Natural Selection

1. **Variation**: individuals differ in traits.
2. **Heritability**: some of the variation is passed on genetically.
3. **Differential reproductive success**: some variants leave more offspring (higher **fitness**) in a given environment.

When these conditions hold, the favored variants increase in frequency over generations.

**Worked Example (illustrative numbers): Antibiotic Resistance**

- A bacterial population has $10^9$ cells; suppose $1$ in $10^6$ carries a mutation conferring resistance. That is about $10^3$ resistant cells.
- An antibiotic kills most susceptible cells but not resistant ones.
- The survivors (mostly resistant cells) reproduce, so the next generation is overwhelmingly resistant.
- No individual cell "decided" to become resistant. Selection acted on pre-existing variation.

#### Other Evolutionary Mechanisms

- **Mutation**: introduces new variation.
- **Gene flow**: movement of alleles between populations.
- **Genetic drift**: random changes in allele frequency, strongest in small populations.
- **Non-random mating**: can shift genotype frequencies.

#### Evidence of Shared Ancestry

Common features across life (a nearly universal genetic code, shared core metabolic pathways, ribosomes in all cellular life) are widely interpreted as evidence of common descent. Comparative genetics, the fossil record, and biogeography provide additional lines of evidence.

**Key Points**

- Evolution is a population-level process driven by variation and selection (plus drift, gene flow, and mutation).
- Adaptations are heritable traits that improve fitness in a given environment.

**Checkpoint 8:** Why is the statement "the bacteria evolved resistance because they needed it" inaccurate?

*Answer:* Mutations arise independent of need. Selection acts on existing variation and increases the frequency of traits that already confer an advantage.

---

### Additional Properties Often Included

- **Interdependence**: organisms interact with others (predation, competition, symbiosis) and cycle matter through ecosystems, while energy flows through them.
- **Use of a common chemical basis**: carbon-based macromolecules, water as solvent, and a shared genetic code (see Organization).
- **Compartmentalization**: a boundary (membrane) separates the internal environment from the external one, enabling controlled internal chemistry.

---

### Comparing Candidates Across the Characteristics

| Characteristic | Bacterium | Oak tree | Mule | Virion (virus particle) | Fire | Quartz crystal |
| --- | --- | --- | --- | --- | --- | --- |
| Cellular organization | Yes (one cell) | Yes | Yes | No | No | No |
| Own metabolism | Yes | Yes | Yes | No | Combustion only | No |
| Homeostasis | Yes | Yes | Yes | No | No | No |
| Response to stimuli | Yes | Yes | Yes | Limited, host-dependent | Physical effects only | No |
| Growth and development | Yes | Yes | Yes | No (assembled in host) | Spreads, no development | Accretion only |
| Reproduction | Yes | Yes | No (individual sterile) | Only inside a host cell | Spreads, does not reproduce | No |
| Heredity | Yes | Yes | Yes | Yes | No | No |
| Evolution (population level) | Yes | Yes | Via parent species | Yes | No | No |

Entries are simplifications, and the virus column in particular is debated.

---

### Borderline Cases and Definitional Debates

#### Viruses

A virus particle (**virion**) consists of genetic material (DNA or RNA) in a protein coat, sometimes with a lipid envelope. It lacks cellular structure and independent metabolism, and it reproduces only by using a host cell's machinery. However, viruses carry genetic information, mutate, and evolve by natural selection. Whether viruses count as "living" is debated, and there is no universal consensus: some textbooks classify them as non-living, others as at the edge of life, and some researchers consider the infected host cell (the "virocell") to be the living stage. Giant viruses, whose genomes encode some translation-related genes, make the boundary even less clear, though they still lack complete ribosomes.

#### Dormant Life

Seeds, bacterial endospores, and some organisms in cryptobiosis (such as tardigrades) can show very little detectable metabolism for long periods but resume activity when conditions improve. This shows that the characteristics are properties of the *system's capacity*, not necessarily of its activity at an instant.

#### Prions

Prions are misfolded proteins that can induce other proteins to misfold. They transmit a form of "information" but lack nucleic acids and are generally not considered living.

#### Dead versus Non-Living

A **dead** organism was once alive and has lost the capacity to maintain organization, metabolism, and homeostasis. A **non-living** object (rock, crystal) never had those capacities.

#### Alternative Frameworks for Defining Life

| Framework | Core idea |
| --- | --- |
| Checklist (characteristics) | Life is the combination of the properties above. |
| Darwinian / NASA working definition | A self-sustaining chemical system capable of Darwinian evolution. |
| Autopoiesis | A living system continuously produces and maintains its own components and boundary. |
| Thermodynamic view | Life maintains order by dissipating energy and exporting entropy to the environment. |

No single framework is universally accepted, and each has edge cases.

#### Limits of Earth-Based Criteria

All life known today shares a common biochemistry, so the characteristics are derived from a single example lineage. [Speculation] Life elsewhere, if it exists, might use different chemistry, and it is unknown whether the checklist would apply to it. I cannot verify this, because no non-Earth life has been observed.

```mermaid
flowchart TD
    S["Candidate entity"] --> Q1{"Made of cells?"}
    Q1 -- "Yes" --> Q2{"Regulates its internal state and processes energy on its own?"}
    Q1 -- "No" --> Q3{"Carries heritable information and can evolve?"}
    Q2 -- "Yes" --> L["Classified as living"]
    Q2 -- "No" --> B1["Re-examine: dormant or damaged cell, or an incomplete observation"]
    Q3 -- "Yes" --> B2["Borderline case: for example viruses"]
    Q3 -- "No" --> N["Classified as non-living: for example fire or crystals"]
```

This flow is a teaching heuristic, not a formal scientific test.

---

### Common Misconceptions

- **"Growth means alive."** Crystals and flames can increase in size. Biological growth is internally driven by metabolism and genetic instructions.
- **"Every individual must reproduce."** Reproduction is a population-level characteristic.
- **"Homeostasis means constant."** Variables fluctuate around set points or within ranges.
- **"Individuals evolve."** Populations evolve over generations; individuals may acclimatize but do not evolve.
- **"Movement defines life."** Plants, fungi, and many bacteria are alive without obvious locomotion; some non-living things (rivers, flames) move.
- **"Low activity means dead."** Dormant seeds and spores are alive.

---

### Worked Example: Testing Characteristics Experimentally

**Question:** Can we show experimentally that baker's yeast (*Saccharomyces cerevisiae*) is metabolically active?

**Design:**

| Group | Contents | Purpose |
| --- | --- | --- |
| A | Live yeast + sugar + warm water | Test condition |
| B | Live yeast + warm water (no sugar) | Control: no substrate |
| C | Heat-killed yeast + sugar + warm water | Control: no living cells |
| D | Sugar + warm water (no yeast) | Control: no yeast |

**Procedure:** Place each mixture in a bottle with a balloon fitted over the mouth. Keep the temperature the same across groups. Measure balloon circumference (or collected gas volume) at fixed intervals, and examine a drop of Group A under a microscope for budding cells.

**Expected result (typical, behavior may vary with strain, temperature, and time):** Group A produces substantially more gas (carbon dioxide from fermentation) than the controls, and budding cells may be visible under the microscope, indicating reproduction.

**Reasoning:** Gas production requires both living yeast and a sugar substrate (Groups B, C, and D act as controls). This supports metabolism; budding supports reproduction. One experiment does not test every characteristic, and it does not by itself prove "life," which illustrates why the full set of characteristics is used.

---

### Summary Table

| Characteristic | Core idea | Level of application |
| --- | --- | --- |
| Organization | Cells and hierarchical levels with emergent properties | Cell to biosphere |
| Metabolism | Chemical reactions that transform matter and energy | Cell, organism |
| Homeostasis | Feedback regulation of internal conditions | Cell, organism |
| Response to stimuli | Detecting and responding to environmental change | Cell, organism |
| Growth and development | Increase in size and change in form and function | Organism |
| Reproduction | Producing new organisms | Population, lineage |
| Heredity | Transmission of genetic information | Lineage |
| Evolution | Change in heritable traits across generations | Population |

**Conclusion**

Living systems are recognized by a combination of properties: organized cells, metabolism, homeostasis, responsiveness, growth and development, reproduction, heredity, and evolution. No single property is sufficient, and some apply to individuals while others (reproduction, evolution) apply to populations. Borderline cases such as viruses show that the categories are useful tools but have fuzzy edges, and alternative definitions (Darwinian, autopoietic, thermodynamic) emphasize different aspects.

**Next Steps**

- Study Cell Theory and cell structure in detail (prokaryotic and eukaryotic cells).
- Learn the chemistry of macromolecules and enzyme function.
- Explore the mechanisms of natural selection and population genetics.

**Related Topics**

- Cell Theory and Cell Types
- Biological Macromolecules
- Enzymes and Metabolic Pathways
- Cellular Respiration and Photosynthesis
- Feedback Mechanisms and Physiological Regulation
- DNA Structure, Replication, and Gene Expression
- Natural Selection and Population Genetics
- Origin of Life Hypotheses and Astrobiology
- Classification and the Three Domains of Life
- Virology and the Boundaries of Life