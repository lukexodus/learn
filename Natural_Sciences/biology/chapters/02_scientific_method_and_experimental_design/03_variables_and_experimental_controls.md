## Variables and Experimental Controls

### Overview

Variables and experimental controls constitute the core structural components of a properly designed scientific experiment. Variables are the factors that can change or be measured within an experiment, while controls are the methods used to isolate the effect of a specific variable by holding all other conditions constant. Together, they allow researchers to establish a valid cause-and-effect relationship rather than merely observing correlation.

### Types of Variables

#### Independent Variable

The independent variable is the factor that the researcher deliberately manipulates or changes in an experiment, in order to test its effect on another variable.

**Key Points**

- Also called the manipulated variable.
- Should ideally be the *only* factor intentionally varied between experimental groups.

**Example:** In an experiment testing plant growth, the amount of light exposure (e.g., 4, 8, or 12 hours per day) is the independent variable.

#### Dependent Variable

The dependent variable is the factor that is measured or observed in response to changes in the independent variable — its value "depends on" the independent variable.

**Key Points**

- Also called the responding variable or outcome variable.
- Must be measurable in a consistent, well-defined, and ideally quantitative way.

**Example:** In the same experiment, plant height (in centimeters) after 30 days is the dependent variable.

#### Controlled Variables (Constants)

Controlled variables are all other factors that could potentially affect the outcome but are deliberately held constant across all experimental groups, so that any observed difference in the dependent variable can be attributed specifically to the independent variable.

**Example:** Soil type, pot size, watering frequency, ambient temperature, and plant species/genotype should all be held constant across every group in the plant growth experiment above.

#### Confounding (Extraneous) Variables

A confounding variable is an uncontrolled factor that varies systematically along with the independent variable, making it impossible to determine whether the independent variable or the confound is responsible for the observed effect on the dependent variable.

**Key Points**

- Confounding variables threaten the internal validity of an experiment.
- Careful experimental design aims to identify and eliminate, control for, or randomize confounding variables.

**Example:** If plants receiving more light are also, inadvertently, placed nearer a heating vent (raising their temperature), then temperature becomes a confounding variable — any difference in growth could be due to temperature, light, or both, making the specific causal contribution of light unclear.

### Summary Table of Variable Types

| Variable Type | Role | Who Controls It | Example |
| --- | --- | --- | --- |
| Independent | Manipulated by researcher | Researcher sets/changes it | Light exposure duration |
| Dependent | Measured outcome | Researcher measures it | Plant height |
| Controlled (constant) | Held the same across groups | Researcher keeps it fixed | Soil type, water amount |
| Confounding | Uncontrolled, varies with IV | Not controlled (a design flaw) | Temperature near heating vent |

### Experimental Controls

A control, in the broad sense, refers to the strategies used to ensure that observed differences in the dependent variable are attributable specifically to the independent variable, and not to other factors.

#### Control Group

The control group is a group of experimental subjects that does *not* receive the experimental treatment (or receives a standard/baseline condition), serving as a comparison baseline against the experimental group(s).

**Key Points**

- The control group should be as similar as possible to the experimental group(s) in every respect except for the independent variable being tested.
- Comparison against the control group allows researchers to determine whether the treatment itself produced an effect beyond what would occur naturally or by chance.

**Example:** In a drug efficacy trial, the control group receives a placebo (an inactive substance) instead of the actual drug, allowing researchers to distinguish the drug's specific biological effect from non-specific effects (e.g., the placebo effect, natural disease progression).

#### Positive and Negative Controls

| Control Type | Purpose | Expected Result |
| --- | --- | --- |
| Negative control | Confirms that the experimental system does *not* produce the effect in the absence of the treatment/factor being tested | Should show *no* effect |
| Positive control | Confirms that the experimental system is capable of producing the effect under known conditions, validating that the method itself works | Should show the *expected* effect |

**Example:** In a bacterial antibiotic-susceptibility test, a plate with no antibiotic serves as the negative control (bacteria should grow normally), while a plate treated with a known effective antibiotic serves as the positive control (bacteria should be inhibited) — together confirming that the experimental system is functioning correctly before interpreting results for the antibiotic actually being tested.

### Experimental Design Strategies for Validity

#### Randomization

Randomly assigning subjects to experimental and control groups helps distribute unknown or unmeasured confounding variables evenly across groups, reducing systematic bias.

#### Replication

Repeating the experiment (or including multiple subjects/samples per group) increases confidence that observed results reflect a true effect rather than random chance or individual variability. Replication also enables statistical analysis of variability within groups.

#### Blinding

- **Single-blind**: Subjects do not know which group (treatment or control) they have been assigned to, reducing subject-expectation bias (e.g., the placebo effect).
- **Double-blind**: Neither the subjects *nor* the researchers evaluating outcomes know group assignments, further reducing experimenter bias in data collection or interpretation.

**Key Points**

- Double-blind, randomized, controlled designs are widely regarded as the gold standard for minimizing bias in experimental studies, particularly in clinical/biomedical research.

#### Sample Size

An adequately large sample size is necessary to detect a true effect reliably and to distinguish genuine treatment effects from random variability, increasing the statistical power of the experiment.

### Diagram: Structure of a Controlled Experiment (svg_diagram)

```mermaid
flowchart TD
    A["Research Subjects (svg_diagram)"] --> B{Random Assignment}
    B --> C["Experimental Group
Receives independent variable treatment"]
    B --> D["Control Group
No treatment / standard baseline"]
    C --> E["Controlled Variables Held Constant
(temperature, diet, environment, etc.)"]
    D --> E
    E --> F["Measure Dependent Variable"]
    F --> G["Compare Experimental vs. Control Results"]
```

### Worked Example: Full Experimental Design

**Research question:** Does a particular fertilizer increase tomato plant yield?

| Component | Specification |
| --- | --- |
| Independent variable | Presence/absence (or concentration) of fertilizer |
| Dependent variable | Mass of tomatoes harvested per plant (grams) |
| Controlled variables | Plant variety, pot size, soil type, water amount, sunlight exposure, temperature |
| Control group | Plants grown with no fertilizer (or a placebo/inert substance applied identically) |
| Experimental group | Plants grown with the fertilizer applied |
| Replication | Multiple plants per group (e.g., $n = 20$ per group) |
| Randomization | Plants randomly assigned to control vs. experimental groups |

### Common Pitfalls in Variable/Control Design

- **Confusing correlation with causation**: A well-controlled experiment is specifically designed to support causal inference; observational studies without manipulation of an independent variable can only establish correlation.
- **Testing multiple independent variables simultaneously without proper design**: Changing more than one variable at a time (without a factorial design) makes it impossible to attribute the observed effect to any single factor.
- **Insufficient or absent control group**: Without a control group, it is impossible to know whether observed changes in the dependent variable would have occurred regardless of the treatment.
- **Small sample size**: Increases the risk that random variation is mistaken for a true treatment effect (or that a true effect is missed).

[Inference] In complex biological or ecological field experiments, achieving complete control over all extraneous variables is often practically difficult (e.g., weather, animal behavior, soil heterogeneity in field agricultural trials); researchers in these contexts frequently rely on statistical techniques (e.g., blocking designs, covariate adjustment) to account for variability that cannot be physically controlled, rather than eliminating it entirely through experimental design alone.

**Next Steps**

- Observations, Questions, and Hypotheses
- Data Collection and Statistical Analysis
- Correlation vs. Causation
- Statistical Significance and Hypothesis Testing
- Types of Experimental Bias and How to Minimize Them
- Peer Review and Scientific Publication