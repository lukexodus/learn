## Hypotheses, Predictions and Theories


### Learning Roadmap and Prerequisites

This topic is taught in a fixed order: **prerequisites, then a concrete case, then precise definitions, then the three concepts, then integrated worked examples.** Each stage depends on the one before it.

**Prerequisite 1: Observation versus inference.** We need this first because a hypothesis is an explanation that goes beyond what was directly observed, and you cannot test an explanation until you can separate it from the observation it explains.

- Observation: "The seedling on the windowsill is bent toward the glass."
- Inference: "The seedling detects light and grows toward it."
- The observation can be recorded by anyone. The inference is a claim that needs testing.

**Prerequisite 2: Variables and controls.** We need this because predictions are statements about how one measured quantity changes when another quantity changes.

- **Independent variable:** the factor the investigator changes or compares (for example, tip covered versus uncovered).
- **Dependent variable:** the factor that is measured (for example, bending angle in degrees).
- **Controlled variables:** factors deliberately held constant (light intensity, temperature, species, age).
- **Confounding variable:** an uncontrolled factor that varies along with the independent variable and could produce the result instead.

**Prerequisite 3: Conditional ("if–then") logic.** We need this because testing a hypothesis depends on an asymmetry between two valid and two invalid forms of reasoning.

| Form | Pattern | Valid? | Concrete example |
| --- | --- | --- | --- |
| Modus ponens | If P then Q; P is true; so Q is true | Valid | If it rained, the lawn is wet. It rained. So the lawn is wet. |
| Modus tollens | If P then Q; Q is false; so P is false | Valid | If it rained, the lawn is wet. The lawn is dry. So it did not rain. |
| Affirming the consequent | If P then Q; Q is true; so P is true | **Invalid** | The lawn is wet, so it rained? A sprinkler could be the cause. |
| Denying the antecedent | If P then Q; P is false; so Q is false | **Invalid** | It did not rain, so the lawn is dry? The sprinkler again. |

**Prerequisite 4: Evidence versus proof.** We need this because the word "theory" is widely misunderstood when this distinction is missing.

- **Proof** is deductive certainty, as in mathematics: given the axioms, the conclusion cannot be otherwise.
- **Evidence** is observation that raises or lowers confidence in a claim.
- Empirical science deals in evidence and degrees of support, so well-tested claims are described as "strongly supported" rather than "proven."

**Checkpoint A (answer before continuing):**

1. Classify as observation or inference: "The leaves on the north side of the tree are smaller."; "The north-side leaves are smaller because they receive less light."
2. Why is "The lawn is wet, therefore it rained" invalid?

*Answers: (1) first is an observation, second is an inference; (2) other causes can also produce a wet lawn, so the conclusion does not follow necessarily.*

---

### Concrete Starting Point: Seedlings and Light

Before formal definitions, here is one complete example of the full reasoning chain.

**Example: Darwin's phototropism experiments (1880)**

Charles Darwin and his son Francis studied grass seedlings (canary grass) whose shoots bend toward a one-sided light source (a response now called **phototropism**).

| Stage | Content |
| --- | --- |
| Observation | Shoots bend toward light. The bend appears below the tip, in the growing region. |
| Question | Which part of the shoot detects the light? |
| Hypothesis | The tip detects light and sends a signal to the lower region, which then bends. |
| Prediction | *If* the tip detects light, *then* removing the tip or covering it with an opaque cap will prevent bending, whereas shielding only the lower region will not. |
| Test | Compare shoots with (a) intact tips, (b) tips removed, (c) tips capped, (d) lower region shielded by a tube. |
| Result | Bending was lost when tips were removed or capped, and bending still occurred when only the lower region was shielded. |
| Interpretation | The results match the prediction, so the hypothesis is supported. |
| Follow-up | Later workers (including Boysen-Jensen and Went) placed barriers and agar blocks under or beside tips, and the experiments pointed to a diffusible chemical signal, later identified as the plant hormone **auxin**. |

**Key Points**

- A hypothesis was converted into a specific, checkable prediction.
- The prediction could have failed. Had capped shoots still bent, the hypothesis would have been in trouble.
- Support led to *new* questions and new hypotheses (what is the signal, and how does it move?).

---

### Core Vocabulary

| Term | Working definition | Scale |
| --- | --- | --- |
| **Observation** | A recorded perception or measurement of a phenomenon | Smallest |
| **Hypothesis** | A tentative, testable explanation for a specific phenomenon | Narrow |
| **Prediction** | A specific, observable outcome expected *if* a hypothesis (plus stated assumptions) is true | Narrow, derived from hypothesis |
| **Model** | A simplified representation (verbal, physical, mathematical, computational) of a system, used to explain or predict | Variable |
| **Law / principle** | A concise description of a regular pattern, often mathematical, that says *what* happens | Medium to broad |
| **Theory** | A broad, well-substantiated explanation of a major aspect of the natural world, integrating many tested hypotheses and lines of evidence, that says *why* it happens | Broad |
| **Fact (empirical)** | An observation confirmed so often that withholding agreement would be perverse | Smallest |

---

### Hypotheses

#### Definition and Essential Properties

A **scientific hypothesis** is a proposed explanation for an observed phenomenon that can be tested against evidence. Strong hypotheses share these properties:

1. **Testable:** some observation or experiment could in principle bear on it.
2. **Falsifiable:** some conceivable result would count against it. A claim compatible with every possible outcome explains nothing.
3. **Explanatory:** it proposes a cause, mechanism, or relationship, rather than merely restating the observation.
4. **Specific:** it identifies the variables, the system, and the direction or form of the relationship.
5. **Grounded:** it is consistent with, or informed by, existing knowledge (although it may deliberately challenge parts of it).
6. **Parsimonious:** it does not add assumptions beyond what the evidence requires (a guideline, not a guarantee of truth).

#### Where Hypotheses Come From

| Reasoning type | Direction | Biology example |
| --- | --- | --- |
| **Induction** | From many specific observations to a general pattern | Every sampled vertebrate embryo shows pharyngeal arches, suggesting all vertebrates share them. |
| **Deduction** | From a general principle to a specific expectation | If all cells arise from pre-existing cells, a new cell line must trace to an earlier one. |
| **Abduction** (inference to the best explanation) | From a surprising observation to the explanation that would make it unsurprising | Patients treated by examiners who just performed autopsies have more infections, so contamination from cadavers may be responsible. |
| **Analogy** | From a known system to a similar unknown system | A mechanism of ion transport in one organelle suggests the same in another. |
| **Exploratory (data-driven) discovery** | From large datasets, patterns are mined to generate hypotheses | A genome-wide survey reveals genes co-expressed in a disease, suggesting a shared pathway. |

Not all biology is hypothesis-testing from the outset. Descriptive and discovery-driven work (cataloguing species, sequencing genomes, imaging cell types) often *generates* the hypotheses that are tested later.

#### Types and Forms of Hypotheses

| Type | Description | Example |
| --- | --- | --- |
| **Descriptive** | Proposes a pattern | Species richness on islands increases with island area. |
| **Causal** | Proposes that A causes B | Nitrogen addition increases algal growth in lakes. |
| **Mechanistic** | Proposes *how* a cause produces an effect | Light bends shoots because auxin accumulates on the shaded side. |
| **Proximate** | Concerns immediate mechanism or development | Birdsong in spring is triggered by lengthening day and hormone changes. |
| **Ultimate (evolutionary)** | Concerns adaptive function or evolutionary history | Spring song evolved because it improves mate attraction and territory defense. |
| **Null ($H_0$)** | States no effect or no difference; the default tested statistically | Mean growth is the same with and without the fertilizer. |
| **Alternative ($H_1$ or $H_A$)** | States an effect or difference | Mean growth differs between fertilized and unfertilized plants. |
| **Directional (one-tailed)** | Specifies the direction of the effect | Fertilized plants grow *more*. |
| **Non-directional (two-tailed)** | Allows an effect in either direction | Growth *differs*. |
| **Working hypothesis** | Provisional framework to guide early investigation | Used while data are being gathered. |
| **Multiple competing hypotheses** | Several explanations tested against one another | Several models of DNA replication tested in parallel (see the worked example below). |

**Tinbergen's four questions** give a biology-specific scaffold for generating hypotheses about any trait or behavior. Each question calls for its own kind of hypothesis, and the answers are complementary rather than competing:

1. **Mechanism (causation):** what triggers and controls it now?
2. **Ontogeny (development):** how does it develop in an individual's lifetime?
3. **Function (adaptive value):** how does it affect survival and reproduction?
4. **Phylogeny (evolutionary history):** how did it arise over generations?

**Multiple working hypotheses** (a method advocated by the geologist T. C. Chamberlin in 1890) and **strong inference** (formalized by J. R. Platt in 1964) recommend devising several alternative hypotheses, designing experiments that can eliminate at least one, and repeating the cycle. This reduces the risk of becoming attached to a single favored idea.

#### Writing a Good Hypothesis

A practical template is **"If [independent variable change], then [predicted effect on dependent variable], because [proposed mechanism]."** The "because" clause holds the explanation, and the "if–then" portion is where the testable prediction lives.

| Weak version | Problem | Stronger version |
| --- | --- | --- |
| "Plants like sunlight." | Vague and anthropomorphic; no measurable outcome | "If shoot tips detect one-sided light, then shoots with opaque tip caps will curve less toward light than uncapped shoots." |
| "Something in the environment affects growth." | No identified variable or direction | "If soil nitrogen limits growth, then adding nitrogen will increase biomass relative to unfertilized plots." |
| "Organisms evolve because they need to adapt." | Teleological (assumes foresight or goal); not testable as stated | "If beak depth is heritable and larger beaks improve survival when hard seeds dominate, then mean beak depth in offspring after a drought will exceed that of the pre-drought generation." |

The last stronger version is the kind of hypothesis tested in long-term studies of Darwin's finches on the Galápagos island Daphne Major by Peter and Rosemary Grant.

#### Statistical Hypotheses

A **scientific hypothesis** explains a phenomenon. A **statistical hypothesis** is a precise statement about a population parameter (such as a mean) that a statistical test can evaluate. A scientific hypothesis is usually translated into a statistical one for testing:

$$H_0: \mu_1 = \mu_2 \qquad H_1: \mu_1 \neq \mu_2$$

Key concepts:

- **Significance level ($\alpha$):** the pre-chosen probability threshold (commonly 0.05) for declaring a result statistically significant.
- **P-value:** the probability of obtaining data at least as extreme as observed, *assuming $H_0$ is true*. It is **not** the probability that $H_0$ is true.
- **Type I error:** rejecting $H_0$ when it is true (probability $\alpha$).
- **Type II error:** failing to reject $H_0$ when it is false (probability $\beta$).
- **Statistical power:** $1-\beta$, the chance of detecting a real effect of a given size.
- Failing to reject $H_0$ is not proof that $H_0$ is true. The study may simply lack power.

---

### Predictions

#### The Logic of Prediction

A prediction is deduced from a hypothesis *together with* background conditions and auxiliary assumptions (for example, "the instrument is calibrated" or "the cap blocks all light"). Writing $H$ for the hypothesis, $A$ for auxiliary assumptions, and $P$ for the predicted observation:

$$(H \land A) \rightarrow P$$

If the prediction fails ($\neg P$), modus tollens gives:

$$\neg(H \land A) \;\equiv\; \neg H \lor \neg A$$

So a failed prediction shows that *either* the hypothesis *or* at least one auxiliary assumption is wrong. This is the **Duhem–Quine problem**: a failed test does not point to the hypothesis alone. Researchers check the assumptions (equipment, controls, sample, conditions) before rejecting a hypothesis.

If the prediction succeeds ($P$ observed), the pattern is *affirming the consequent*, which cannot establish $H$ with certainty, because other hypotheses might predict the same outcome. Success therefore **supports** the hypothesis but does not **prove** it. This asymmetry is why good tests are designed so that rival hypotheses predict *different* outcomes.

#### Hypothesis versus Prediction

| Feature | Hypothesis | Prediction |
| --- | --- | --- |
| Nature | Explanation (proposes why) | Expected observation (states what will be seen) |
| Scope | Can generate many predictions | Tied to one specific test or condition |
| Form | "Shoot tips detect light and signal downward." | "Capped shoots will bend less than uncapped shoots." |
| Can be directly tested? | Only through its predictions | Yes, by observation or experiment |
| Typical wording | "because," "caused by," "via mechanism" | "if... then," numerical or directional expectation |

#### Qualities of Good Predictions

- **Specific:** names the variable, the direction, and ideally the magnitude.
- **Quantitative where possible:** "bending angle will be at least 10 times smaller" is riskier and more informative than "will bend less."
- **Risky:** the more unlikely an outcome would be if the hypothesis were false, the more a success counts for it.
- **Discriminating:** different hypotheses predict different outcomes, so the result helps choose among them.
- **Stated in advance (a priori):** written before the data are examined.

**Prediction types**

| Type | Description |
| --- | --- |
| **Novel prediction** | Concerns a phenomenon not yet observed when the hypothesis was formed |
| **Retrodiction** | Concerns past events or existing data not used to build the hypothesis |
| **Quantitative prediction** | Specifies a number, a ratio, or a functional form |
| **Qualitative prediction** | Specifies a direction or presence/absence |
| **Post hoc "prediction"** | Fitted to results after the fact; weak evidence |

**HARKing** (Hypothesizing After the Results are Known) presents a post hoc explanation as if it had been predicted beforehand. It inflates apparent support. Pre-registering hypotheses and analysis plans is one safeguard.

#### Predictions in Observational and Historical Biology

Predictions do not require a laboratory. In fields where experiments on the past are impossible, predictions concern what will be *found*.

**Example: Tiktaalik and the fish–tetrapod transition**

- Hypothesis: four-limbed vertebrates (tetrapods) evolved from lobe-finned fishes.
- Prediction: transitional fossils combining fish-like and tetrapod-like features should exist in rocks of the appropriate age and environment (Late Devonian, roughly 375 million years old, shallow freshwater deposits).
- Test: expeditions to exposures of such rocks on Ellesmere Island in northern Canada.
- Result: discovery (2004, announced 2006) of *Tiktaalik roseae*, an animal with fish-like gills and scales and tetrapod-like neck, ribs, and robust fin skeleton.

**Example: Darwin's orchid and the long-tongued moth**

- Observation: the Madagascan orchid *Angraecum sesquipedale* has a nectar spur about 30 cm long.
- Hypothesis: the orchid is pollinated by an insect whose mouthparts evolved to reach that nectar (co-evolution).
- Prediction (Darwin, 1862): a moth with an extraordinarily long proboscis must exist.
- Result: a hawkmoth with a proboscis of suitable length (later named *Xanthopan morganii praedicta*) was described in 1903. Direct field observation of it feeding at the orchid was documented much later.

#### Auxiliary Assumptions and Interpreting Failure

**Example**

A researcher predicts that a drug will reduce tumor size in mice. No reduction is seen. Before concluding the hypothesis is wrong, the researcher checks: Was the drug dose correct? Did the compound degrade in storage? Was the tumor model appropriate? Each is an auxiliary assumption. The outcome is informative only if these have been addressed.

---

### Testing and Evaluating Evidence

#### Possible Outcomes of a Test

| Outcome | Correct description | Avoid saying |
| --- | --- | --- |
| Result matches prediction | Hypothesis **supported** or **consistent with** the data | "Proved" |
| Result contradicts prediction | Hypothesis **not supported**; revise, reject, or check assumptions | "The experiment failed" (a clear negative result is still informative) |
| Result ambiguous | Evidence **inconclusive**; improve design or power | Forcing a conclusion |

#### Design Essentials

| Element | Purpose | Example |
| --- | --- | --- |
| **Negative control** | Shows the outcome does not occur without the treatment | Shoots grown in uniform light |
| **Positive control** | Shows the system can produce the outcome | Shoots with tips intact in one-sided light |
| **Replication** | Estimates variability; guards against chance | Multiple seedlings per condition |
| **Randomization** | Prevents systematic differences between groups | Randomly assign seedlings to treatments |
| **Blinding** | Prevents observer bias | Measurer does not know which group each seedling belongs to |
| **Sufficient sample size** | Provides adequate power | Calculated before data collection |
| **Independent replication** | Checks reproducibility across labs and conditions | Another team repeats the study |

#### Philosophical Frameworks for Support

These are interpretive frameworks, not competing laboratory procedures. Working scientists often blend them.

- **Falsificationism (Karl Popper):** scientific claims are distinguished by being open to refutation; science progresses by proposing bold conjectures and trying to refute them.
- **Bayesian updating:** confidence in a hypothesis is revised as evidence accumulates, according to:

$$P(H \mid E) = \frac{P(E \mid H)\,P(H)}{P(E)}$$

Here $P(H)$ is prior confidence, $P(E \mid H)$ is how likely the evidence would be if $H$ were true, and $P(H \mid E)$ is the updated confidence. Evidence that is very unlikely unless $H$ is true boosts $P(H \mid E)$ strongly.

- **Paradigms and research programmes (Thomas Kuhn, Imre Lakatos):** scientists usually work within a framework; accumulating anomalies can eventually prompt a major shift, and frameworks are often modified at the periphery before being abandoned.

---

### Theories

#### Definition

A **scientific theory** is a broad, well-substantiated explanation of some aspect of the natural world. It integrates many facts, laws, and tested hypotheses, is supported by multiple independent lines of evidence, and generates new testable predictions.

| Everyday usage | Scientific usage |
| --- | --- |
| "Just a guess or hunch" | A comprehensive explanation tested extensively |
| Implies low confidence | Typically implies high confidence, within stated scope |
| Interchangeable with "hypothesis" | Distinct from, and much broader than, a hypothesis |
| "It's only a theory" | Reflects the misunderstanding in the left column |

#### Relationships Among Concepts

```mermaid
flowchart LR
    DATA["Observations and data"]
    LAW["Law or principle: describes WHAT happens"]
    HYP["Hypotheses: tentative explanations"]
    THEORY["Theory: explains WHY, broad and well supported"]
    MODEL["Models: simplified representations"]
    NEWH["New hypotheses and predictions"]
    TEST["Tests: experiments and observations"]

    DATA -->|patterns summarized as| LAW
    DATA -->|puzzles prompt| HYP
    HYP -->|survive many independent tests| THEORY
    LAW -->|explained by| THEORY
    THEORY -->|formalized in| MODEL
    THEORY -->|generates| NEWH
    NEWH --> TEST
    TEST -->|new data| DATA
    TEST -->|failed predictions can force revision| THEORY
```

#### Hypothesis, Law, Theory, Model, Fact

| Concept | Role | Biology example |
| --- | --- | --- |
| **Fact** | Confirmed observation | Cells of the onion root tip divide. |
| **Hypothesis** | Tentative explanation for a specific phenomenon | Auxin accumulation on the shaded side bends shoots. |
| **Law / principle** | Describes a regularity, often mathematically | Hardy–Weinberg principle: $p^2 + 2pq + q^2 = 1$ for genotype frequencies in an idealized population |
| **Model** | Simplified representation used to explain or predict | Lotka–Volterra predator–prey equations |
| **Theory** | Broad explanatory framework | Theory of evolution by natural selection |

**Important:** hypotheses do not "graduate" into theories, and theories do not "graduate" into laws. They are different kinds of knowledge. Laws describe, theories explain, and a theory can explain a law. Biology has comparatively few strict laws, because living systems are historically contingent and exceptions are common. Mendel's "laws," for example, have well-known exceptions (such as linked genes), so many biologists prefer "principles."

#### Characteristics of Strong Theories

| Criterion | Meaning |
| --- | --- |
| **Explanatory power** | Accounts for many observations with few assumptions |
| **Predictive power** | Generates testable predictions, including novel ones |
| **Consilience** | Independent lines of evidence (fossils, genetics, anatomy, biogeography) converge on the same conclusion |
| **Breadth** | Applies across many organisms or systems |
| **Internal consistency** | Its parts do not contradict each other |
| **External coherence** | Fits with other well-established knowledge |
| **Falsifiability** | Specifies observations that would count against it |
| **Revisability** | Open to refinement or replacement given new evidence |

#### Major Unifying Theories in Biology

| Theory | Core claims | Representative evidence |
| --- | --- | --- |
| **Cell theory** (Schleiden, Schwann 1838–39; Virchow 1855) | All organisms are made of cells; the cell is the basic unit of structure and function; all cells arise from pre-existing cells | Microscopy of tissues; observed cell division; cell culture |
| **Evolution by natural selection** (Darwin and Wallace, 1858–59) | Heritable variation plus differential survival and reproduction changes populations over generations; living species share common ancestry | Fossil record, homologous structures, biogeography, DNA sequence comparisons, observed evolution in bacteria (e.g., the long-term experiment begun in 1988 by Richard Lenski) and in antibiotic resistance |
| **Germ theory of disease** (Pasteur, Koch, 19th century) | Specific microorganisms cause specific infectious diseases | Isolation of pathogens; Koch's postulates; effectiveness of antisepsis and antibiotics |
| **Chromosomal theory of inheritance** (Sutton, Boveri, Morgan school) | Genes are located on chromosomes; chromosome behavior in meiosis explains Mendelian patterns | Sex-linked inheritance in *Drosophila*; chromosome mapping |
| **Endosymbiotic theory** (Margulis, 1960s–70s) | Mitochondria and chloroplasts descend from free-living bacteria engulfed by ancestral host cells | Organelle circular DNA, bacterial-type ribosomes, double membranes, rRNA phylogeny placing them within bacterial lineages |
| **Chemiosmotic theory** (Mitchell, 1961) | ATP synthesis is driven by a proton gradient across a membrane | Artificial pH gradients drive ATP synthesis in chloroplast membranes; ATP synthase structure and function |
| **Neutral theory of molecular evolution** (Kimura, 1968) | Most molecular variation within and between species is shaped by drift of selectively neutral variants rather than selection | Constant-rate "molecular clock" patterns; higher variation at less constrained sites |
| **Equilibrium theory of island biogeography** (MacArthur and Wilson, 1967) | Species number on an island is a dynamic balance of immigration and extinction, depending on island size and isolation | Species–area relationships; experimental defaunation and recolonization of small mangrove islands |

#### Theories Generate Predictions

**Example: chemiosmotic theory**

- Theory-derived hypothesis: if ATP synthesis is driven by a proton gradient, an *artificially imposed* gradient should drive ATP synthesis without light or respiration.
- Test (Jagendorf and Uribe, 1966): chloroplast thylakoid membranes were first soaked in acidic buffer, then moved to a more alkaline buffer containing ADP and phosphate, in the dark.
- Result: ATP was formed, as predicted.

**Example: island biogeography**

- Prediction 1: larger islands hold more species. A widely used form of this is the species–area relationship:

$$S = cA^{z} \quad\Longleftrightarrow\quad \log S = \log c + z\log A$$

where $S$ is species number, $A$ is area, and $c$ and $z$ are fitted constants. Fitted values of $z$ vary with taxon and system, and island datasets often yield values roughly in the range 0.2 to 0.35.

- Prediction 2: islands nearer to a mainland source hold more species than distant islands of the same size.

**Example: neutral theory**

- For strictly neutral mutations, the long-term substitution rate $k$ equals the mutation rate $\mu$, regardless of population size:

$$k = \mu$$

This yields a testable prediction (a roughly steady "molecular clock"). Later work found that the observed rate variation required refinements, such as the *nearly neutral* theory proposed by Tomoko Ohta.

#### How Theories Change

Theories are strongly supported but remain revisable. Typical patterns:

| Pattern | Biology example |
| --- | --- |
| **Replacement of an older idea** | Spontaneous generation of microbes was refuted by Pasteur's swan-neck flask experiments (1860s): sterilized broth stayed clear while dust could not reach it, and turned cloudy once microbes could enter. This supported the principle that life arises from pre-existing life. |
| **Refinement and extension** | Darwin's theory was combined with Mendelian genetics and population genetics in the "modern synthesis" (1930s–40s), then extended by molecular biology and developmental biology. |
| **Restatement after a surprise** | The central dogma (information flows from nucleic acids to protein, not from protein back) was restated after discovery of reverse transcriptase in 1970 showed RNA can template DNA synthesis. |
| **Boundary-setting** | The Hardy–Weinberg principle clarifies what an idealized "no evolution" population would look like, so deviations signal evolutionary forces. |

---

### Integrated Worked Example: Competing Hypotheses and Discriminating Predictions

**Example: How is DNA replicated? (Meselson and Stahl, 1958)**

After the double-helix structure was proposed, three hypotheses about replication were consistent with it:

| Hypothesis | Claim |
| --- | --- |
| **Conservative** | The parental double helix stays intact, and an entirely new double helix is made. |
| **Semi-conservative** | Each daughter helix contains one parental strand and one newly made strand. |
| **Dispersive** | Parental and new DNA are interspersed in short segments within each strand. |

**Method.** *E. coli* was grown for many generations in a medium containing the heavy nitrogen isotope $^{15}$N, so all of its DNA was "heavy." Cells were then switched to medium with ordinary $^{14}$N, and DNA was sampled each generation and separated by density using equilibrium density-gradient centrifugation in cesium chloride, in which DNA forms bands at positions set by its density.

**Predictions** (each hypothesis predicts different band patterns):

| Sample | Conservative | Semi-conservative | Dispersive |
| --- | --- | --- | --- |
| Generation 0 (all $^{15}$N) | One heavy band | One heavy band | One heavy band |
| Generation 1 after switch | Two bands: heavy and light | **One band at intermediate density** | One band at intermediate density |
| Generation 2 after switch | Two bands: heavy and light | **Two bands: intermediate and light** | One band, shifted toward light |

**Output (observed)**

- Generation 1: a single intermediate band. This is **inconsistent with the conservative hypothesis**, which predicted two bands.
- Generation 2: two bands, intermediate and light. This is **inconsistent with the dispersive hypothesis**, which predicted a single band, and **consistent with the semi-conservative hypothesis**.

For the semi-conservative model, the fraction of DNA molecules that are hybrid (intermediate) after $n$ generations in the light medium is:

$$f_{\text{hybrid}} = \frac{2}{2^{n}} = 2^{1-n} \quad (n \ge 1), \qquad f_{\text{light}} = 1 - 2^{1-n}$$

So $f_{\text{hybrid}} = 1$ at $n=1$, $\tfrac{1}{2}$ at $n=2$, and $\tfrac{1}{4}$ at $n=3$. This is a quantitative prediction that can be compared with band intensities.

**Key Points**

- The experiment eliminated two hypotheses and supported a third. It did not "prove" semi-conservative replication in the absolute sense, but combined with later evidence from many organisms and from the molecular machinery of replication, the model became a cornerstone of molecular biology.
- A single-generation result alone could not separate semi-conservative from dispersive. The second generation was the *discriminating* test.

---

### Integrated Worked Example: A Small Experiment with Statistics

**Example: Tip-capping in seedlings (illustrative design; the numbers below are hypothetical teaching data, not real measurements)**

- **Hypothesis:** If the shoot tip detects light, then capping the tip will reduce bending toward one-sided light.
- **Independent variable:** tip covered versus tip uncovered.
- **Dependent variable:** bending angle (degrees) after 6 hours.
- **Controlled variables:** species, age, light intensity and direction, temperature, humidity.
- **Statistical hypotheses:** $H_0: \mu_{\text{uncovered}} = \mu_{\text{covered}}$ versus $H_1: \mu_{\text{uncovered}} > \mu_{\text{covered}}$.
- **Prediction:** mean bending angle of uncovered seedlings will be greater than that of covered seedlings.

**Hypothetical data** ($n=5$ per group):

| Group | Angles (degrees) | Mean $\bar{x}$ | SD $s$ |
| --- | --- | --- | --- |
| Uncovered | 38, 42, 35, 40, 45 | 40.0 | 3.81 |
| Covered | 5, 8, 3, 6, 2 | 4.8 | 2.39 |

Welch's $t$ statistic for two groups with unequal variances:

$$t = \frac{\bar{x}_1 - \bar{x}_2}{\sqrt{\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}}} = \frac{40.0 - 4.8}{\sqrt{\dfrac{14.5}{5} + \dfrac{5.7}{5}}} = \frac{35.2}{\sqrt{4.04}} \approx 17.5$$

**Output**

- $t \approx 17.5$ with about 6.7 degrees of freedom (Welch–Satterthwaite approximation), giving $p < 0.001$.
- Interpretation: if $H_0$ were true, data this extreme would be very unlikely, so $H_0$ is rejected and the prediction is supported.

**Conclusion.** The data support the claim that capping the tip reduces bending. Limits of this inference:

- A very small $p$-value shows a difference is unlikely to be chance alone. It does not itself identify *why* the difference exists. (Perhaps the cap altered temperature or humidity at the tip, a confounder that a "sham cap" control with transparent material would address.)
- With $n=5$, estimates of variability are imprecise, so replication is needed.
- The result concerns this species and these conditions.

---

### Common Pitfalls and Misconceptions

| Misconception or error | Correction |
| --- | --- |
| "A theory is just a guess." | A scientific theory is a broad, extensively tested explanatory framework. A *hypothesis* is the narrower, tentative idea. |
| "A hypothesis becomes a theory, then a law." | These are different categories. Laws describe regularities; theories explain them. |
| "Science proves things." | Empirical science provides degrees of support. Proof belongs to mathematics and logic. |
| "A hypothesis must be right." | Hypotheses are provisional. Being wrong and informing the next hypothesis is a normal, useful outcome. |
| "A failed prediction means a failed experiment." | A clear negative result is information, provided the design and assumptions were sound. |
| "There is one scientific method of fixed steps." | Real investigations iterate, combine observation, modelling, and experiment, and often start from data rather than a hypothesis. |
| "Statistical significance means the hypothesis is true." | It only quantifies how surprising the data are under $H_0$. It does not establish the mechanism. |
| "Failing to reject $H_0$ shows there is no effect." | The study may be underpowered. Absence of evidence is not evidence of absence. |
| Teleological wording ("bacteria evolve resistance because they want to survive") | Evolution has no foresight. Variation arises independently of need, and selection acts on it. |
| "Just-so stories" (plausible adaptive explanations accepted without test) | Adaptive explanations are hypotheses and need predictions and evidence, including tests of non-adaptive alternatives such as drift or developmental constraints. |
| Confirmation bias | Seek evidence that could refute a favored hypothesis; use blinding and pre-registration. |
| HARKing or p-hacking | Fix hypotheses and analysis plans before seeing the data; report all analyses performed. |
| Ad hoc rescue of a failing hypothesis | Adding assumptions solely to avoid refutation, without independent support, weakens a hypothesis. |

---

### Quality Checklist

**For a hypothesis:**

- [ ] States a relationship or mechanism, not just a restatement of the observation
- [ ] Identifies measurable variables
- [ ] Could be contradicted by some conceivable result
- [ ] Avoids anthropomorphic or goal-directed wording
- [ ] Has at least one rival hypothesis considered

**For a prediction:**

- [ ] Follows logically from the hypothesis and stated assumptions
- [ ] Specifies direction (and magnitude if possible)
- [ ] Written before the data were examined
- [ ] Would be unlikely if the hypothesis were false
- [ ] Differs from what rival hypotheses predict

**For evaluating a theory:**

- [ ] Supported by multiple independent lines of evidence
- [ ] Has made successful novel predictions
- [ ] Specifies what would count against it
- [ ] Is internally consistent and coherent with other well-established knowledge
- [ ] Has been refined as new evidence appeared

---

### Checkpoint B: Verify Understanding

1. A student observes that earthworms appear on the pavement after heavy rain and writes: "Earthworms like water." Rewrite this as a testable hypothesis with a prediction.
2. In the Meselson–Stahl experiment, why was the generation-1 result alone not sufficient to choose the semi-conservative hypothesis?
3. Explain why finding the predicted outcome does not *prove* a hypothesis, using the logic of conditionals.
4. Give two reasons a prediction might fail even though the hypothesis is correct.
5. Distinguish a scientific law from a scientific theory using the Hardy–Weinberg principle and the theory of evolution by natural selection as examples.
6. A study finds no significant difference between a treated and control group with $n=3$ per group. Can it be concluded that the treatment has no effect? Why or why not?

**Answers**

1. Example: "If rain-saturated soil reduces oxygen available to earthworms, then earthworms in soil kept waterlogged in the lab will move to the surface more than those in moist, well-aerated soil." Variables: soil oxygen/aeration (independent), number surfacing (dependent). (Other mechanisms, such as migration or mate-finding, are rival hypotheses.)
2. Both semi-conservative and dispersive hypotheses predict a single intermediate band after one generation. The generation-2 result discriminated them.
3. Conditional: if $H$ (with assumptions) then $P$. Observing $P$ and concluding $H$ is *affirming the consequent*, which is invalid because other hypotheses could also produce $P$. Success supports $H$, particularly when $P$ was unlikely otherwise.
4. Faulty auxiliary assumptions (poor instrument calibration, inadequate dose, wrong conditions), a confounder, insufficient sample size or power, measurement error, or a flawed derivation of the prediction.
5. The Hardy–Weinberg principle is a mathematical description of genotype frequencies under idealized conditions (it says *what* to expect). The theory of evolution by natural selection is a broad explanatory framework (it explains *why* populations change, and Hardy–Weinberg serves as a null model against which change is detected). Neither is a "promoted" hypothesis.
6. No. With very small samples power is low, so a real effect could be missed. Failing to reject $H_0$ is not evidence that $H_0$ is true.

---

**Key Points**

- A **hypothesis** is a tentative, testable explanation. A **prediction** is a specific, observable consequence deduced from it. A **theory** is a broad, extensively substantiated explanatory framework.
- Hypotheses connect to evidence only through predictions, and predictions depend on auxiliary assumptions, so failed predictions require checking both.
- Tests are most informative when rival hypotheses predict *different* outcomes and when the prediction is risky.
- Support is graded, not absolute. Language such as "supported," "consistent with," and "not supported" is more accurate than "proved."
- Theories are not guesses and do not turn into laws. They are the most thoroughly tested explanatory structures science produces, and they remain revisable.

**Conclusion**

Scientific reasoning in biology runs as a cycle: observations raise questions, hypotheses propose explanations, predictions turn explanations into checkable expectations, tests compare expectations with data, and results refine or replace hypotheses. When many hypotheses survive many independent tests and converge on a unifying explanation, the result is a theory, which in turn generates new hypotheses and predictions.

**Related Topics**

- Experimental design: controls, replication, randomization, blinding, and sample-size planning
- Statistical inference: $p$-values, confidence intervals, effect sizes, statistical power, and multiple-comparison correction
- Bayesian reasoning in biology
- Causal inference in observational studies, natural experiments, and confounding
- Model organisms and the generalizability of results
- Reproducibility, pre-registration, and research integrity
- Philosophy of science: falsificationism, paradigms, research programmes, and demarcation
- Mathematical and computational modelling in biology
- Historical case studies: spontaneous generation, germ theory, the discovery of DNA structure
- Unifying theories of biology in depth: cell theory, evolution, germ theory, endosymbiosis, chemiosmosis