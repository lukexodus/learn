## Experimental Design in Human Factors Research


### Overview and Purpose

Experimental design refers to the structured planning of studies that manipulate one or more independent variables under controlled conditions to draw causal inferences about their effect on human performance, workload, error, or safety outcomes. Within research methods for ergonomics and human factors, experimental design sits at the high-control end of the methodological continuum, complementing observational and field methods by isolating causal mechanisms that naturalistic data cannot unambiguously establish.

**Key Points**

- Experiments prioritize internal validity (confidence that the manipulation caused the observed effect) over the ecological validity that field methods offer.
- Good design requires deliberate choices about variables, control of confounds, and matching of statistical analysis to design structure before data collection begins.
- Human factors experiments frequently involve human performance measures (reaction time, error rate, accuracy) alongside subjective measures (workload, trust, situation awareness ratings) and physiological measures.
- Design decisions directly shape which statistical tests are valid, so design and analysis planning are inseparable steps.

---

### Core Terminology

| Term | Definition |
| --- | --- |
| Independent variable (IV) | The factor manipulated by the researcher (e.g., automation level, display type, alarm modality) |
| Dependent variable (DV) | The measured outcome hypothesized to be affected by the IV (e.g., response time, detection accuracy, NASA-TLX score) |
| Confound | An uncontrolled variable that varies systematically with the IV, threatening causal interpretation |
| Extraneous variable | A variable other than the IV that could influence the DV but is not of research interest |
| Operationalization | The specific, measurable definition given to an abstract construct (e.g., defining "workload" as NASA-TLX composite score) |
| Level | A specific value or condition of an IV (e.g., "low," "medium," "high" automation reliability) |

---

### Between-Subjects vs. Within-Subjects Designs

#### Between-Subjects Design

Different participants are assigned to different levels of the IV, with each participant experiencing only one condition.

- **Strength**: No carryover effects (learning, fatigue, practice) between conditions; simpler statistical assumptions.
- **Limitation**: Requires larger sample sizes to achieve equivalent statistical power; individual differences between groups can confound results if randomization is inadequate.

#### Within-Subjects (Repeated-Measures) Design

Each participant experiences all levels of the IV, serving as their own control.

- **Strength**: Controls for individual differences; requires fewer participants for equivalent power; increases sensitivity to detect smaller effects.
- **Limitation**: Vulnerable to order effects (practice, fatigue, learning) unless counterbalanced; carryover effects between conditions can bias results (e.g., training on one automation interface changes performance on a subsequently tested interface).

#### Mixed Designs

Combine between-subjects factors (e.g., experience level: novice vs. expert) with within-subjects factors (e.g., automation reliability: 70% vs. 95%), common in human factors research comparing how a manipulated variable interacts with a stable participant characteristic.

```mermaid
flowchart TD
    A[Choose experimental design] --> B{Can each participant
    experience all conditions
    without contamination?}
    B -->|Yes, no meaningful carryover| C[Within-subjects design]
    B -->|No, carryover/learning
    would confound results| D[Between-subjects design]
    B -->|Some factors repeatable,
    others not| E[Mixed design]
    C --> F[Counterbalance condition order]
    D --> G[Random assignment to groups]
    E --> H[Counterbalance within-subject factor;
    randomize between-subject factor]
```

---

### Counterbalancing Techniques

When within-subjects designs are used, order effects must be controlled through counterbalancing.

| Technique | Description | Best Suited For |
| --- | --- | --- |
| Complete counterbalancing | All possible orderings of conditions are used equally often | Small number of conditions (≤4) |
| Latin square | A subset of orderings ensuring each condition appears once in each sequence position | Larger numbers of conditions where complete counterbalancing is impractical |
| Randomized order per participant | Condition order randomized independently for each participant | Exploratory studies with many conditions |
| Block randomization | Conditions grouped into blocks, order randomized within blocks | Long sessions requiring rest breaks between blocks |

---

### Factorial Designs

Factorial designs manipulate two or more IVs simultaneously, allowing estimation of main effects (the effect of each IV independently) and interaction effects (whether the effect of one IV depends on the level of another) — a structure of particular importance in automation research, where the effect of automation level often depends on operator experience, time pressure, or system reliability.

**Example**

A 2 (automation reliability: 70% vs. 95%) × 2 (time pressure: low vs. high) × 2 (operator experience: novice vs. expert) factorial design examines not only whether reliability and time pressure independently affect trust calibration, but whether the reliability effect is amplified under high time pressure for novices specifically — a three-way interaction that a single-factor design could not detect.

#### Factorial Design Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="Arial, sans-serif">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">2×2 Factorial Design: Automation Reliability × Time Pressure (svg_diagram)</text>
<line x1="100" y1="60" x2="100" y2="280" stroke="#333" stroke-width="1.5" />
<line x1="100" y1="280" x2="560" y2="280" stroke="#333" stroke-width="1.5" />

<text x="60" y="100" font-size="11" text-anchor="middle">High</text>

<text x="60" y="240" font-size="11" text-anchor="middle">Low</text>

<text x="40" y="170" font-size="11" text-anchor="middle" transform="rotate(-90 40,170)">Time Pressure</text>

<text x="230" y="300" font-size="11" text-anchor="middle">70% Reliability</text>

<text x="430" y="300" font-size="11" text-anchor="middle">95% Reliability</text>

<text x="330" y="318" font-size="11" text-anchor="middle">Automation Reliability</text>

<rect x="160" y="70" width="140" height="90" fill="#fdedec" stroke="#c0392b" />
<text x="230" y="110" text-anchor="middle" font-size="11">Cell A</text>
<text x="230" y="126" text-anchor="middle" font-size="10">High pressure /</text>
<text x="230" y="140" text-anchor="middle" font-size="10">70% reliability</text>
<rect x="360" y="70" width="140" height="90" fill="#eafaf1" stroke="#1e8449" />
<text x="430" y="110" text-anchor="middle" font-size="11">Cell B</text>
<text x="430" y="126" text-anchor="middle" font-size="10">High pressure /</text>
<text x="430" y="140" text-anchor="middle" font-size="10">95% reliability</text>
<rect x="160" y="190" width="140" height="90" fill="#fef9e7" stroke="#b7950b" />
<text x="230" y="230" text-anchor="middle" font-size="11">Cell C</text>
<text x="230" y="246" text-anchor="middle" font-size="10">Low pressure /</text>
<text x="230" y="260" text-anchor="middle" font-size="10">70% reliability</text>
<rect x="360" y="190" width="140" height="90" fill="#e8f0fe" stroke="#1a56db" />
<text x="430" y="230" text-anchor="middle" font-size="11">Cell D</text>
<text x="430" y="246" text-anchor="middle" font-size="10">Low pressure /</text>
<text x="430" y="260" text-anchor="middle" font-size="10">95% reliability</text>
</svg>

---

### Threats to Validity

#### Internal Validity Threats

| Threat | Description | Mitigation |
| --- | --- | --- |
| History | External events during the study affect the DV independent of the IV | Use control groups experiencing the same time period |
| Maturation | Participants change over time (fatigue, learning) regardless of IV | Counterbalancing; limit session length |
| Selection bias | Non-random assignment creates systematic group differences | Random assignment to conditions |
| Instrumentation | Measurement tool or criteria changes across conditions/sessions | Standardize equipment and scoring procedures; calibrate instruments |
| Demand characteristics | Participants infer the hypothesis and alter behavior accordingly | Use cover stories/masked purpose where ethical; between-subjects design when suspicion is likely |
| Experimenter bias | Researcher's expectations unconsciously influence data collection or coding | Double-blind procedures where feasible; automated data logging |

#### External Validity Threats

| Threat | Description | Mitigation |
| --- | --- | --- |
| Low task fidelity | Simplified lab task does not represent real operational complexity | High-fidelity simulation; task analysis-informed task design |
| Sample non-representativeness | Convenience samples (e.g., undergraduates) differ from target operator population | Recruit from target population (licensed operators, certified pilots) where feasible |
| Artificial setting | Laboratory environment lacks real-world stressors, consequences, and social context | Complement with field studies; use simulators with realistic stakes |

---

### Sample Size and Statistical Power

Before data collection, researchers should conduct an a priori power analysis to determine the sample size needed to detect an expected effect size at a given significance level (commonly α = .05) and desired power (commonly .80). Key inputs are the expected effect size (often estimated from pilot data or prior literature, e.g., via Cohen's d or partial η²), the design's structure (between vs. within, number of factors), and the planned statistical test. Underpowered human factors studies are a persistent concern in the field because operator populations (e.g., certified pilots, control-room operators) are often small and difficult to recruit in large numbers, making within-subjects designs and sequential/adaptive designs attractive options for maximizing statistical power under recruitment constraints. [Inference: the specific minimum sample sizes required vary substantially by expected effect size and are not fixed by a universal rule]

---

### Matching Design to Statistical Analysis

| Design Structure | Typical Analysis |
| --- | --- |
| Two independent groups | Independent-samples t-test |
| Two repeated conditions | Paired-samples t-test |
| Three+ independent groups | One-way between-subjects ANOVA |
| Three+ repeated conditions | One-way repeated-measures ANOVA |
| Factorial between-subjects | Factorial (n-way) ANOVA |
| Factorial with repeated factor | Mixed-design ANOVA |
| Continuous predictor and outcome | Regression / correlation |
| Non-normal or ordinal data | Non-parametric equivalents (Mann-Whitney U, Wilcoxon signed-rank, Kruskal-Wallis, Friedman) |

---

### Applied Human Factors Considerations

#### Simulator-Based Experiments

Much human factors experimentation, particularly in aviation, driving, and process control, occurs in simulators offering a middle ground between full laboratory control and field realism. Simulator fidelity (physical, functional, and psychological fidelity) is itself a design variable that must be justified relative to the research question, since higher fidelity increases cost and complexity without guaranteeing proportionally better generalization to the real system.

#### Automation-Specific Design Considerations

Experiments examining automation typically manipulate variables such as automation reliability, level of automation (from manual control to full autonomy along an established taxonomy), transparency of automation reasoning, and false-alarm/miss rate of alerting systems. A recurring design challenge is that trust and reliance on automation develop and shift over repeated exposure, meaning single-session experiments may understate or misrepresent calibration effects that emerge only after extended interaction — favoring longitudinal or multi-session designs when studying trust calibration specifically.

#### Ethical and Practical Constraints

Human factors experiments involving safety-critical manipulations (e.g., deliberately inducing automation failures) require careful risk assessment, informed consent disclosing possible frustration or error induction, and debriefing, particularly when deception about automation reliability is used to study trust calibration realistically.

---

### Procedure Checklist for Designing a Human Factors Experiment

1. Formulate a specific, falsifiable research hypothesis derived from theory or prior task/cognitive analysis.
2. Operationalize IVs and DVs with precise, measurable definitions.
3. Select between-subjects, within-subjects, or mixed design based on carryover risk and available sample size.
4. Identify and plan control for likely confounds and extraneous variables.
5. Conduct an a priori power analysis to determine required sample size.
6. Design counterbalancing or randomization scheme for condition order and group assignment.
7. Pilot test the protocol to verify task clarity, timing, and instrumentation reliability.
8. Pre-register the analysis plan where possible to guard against post hoc data-driven hypothesis changes.
9. Collect data under standardized, controlled conditions with consistent instructions and environment.
10. Analyze using the statistical test matched to the design structure; report effect sizes alongside significance tests.

---

**Next Steps**

- Hierarchical and Cognitive Task Analysis
- Observational and Field Study Methods
- Simulator Fidelity and Simulation-Based Research
- Levels and Taxonomies of Automation
- Trust Calibration and Reliance on Automated Systems
- Statistical Power Analysis for Human Factors Studies