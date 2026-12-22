## Cognitive Biases in Engineering Decisions


### Overview

Cognitive biases are systematic, predictable deviations from rational judgment that arise from the heuristics human minds use to process incomplete information under time pressure. In Systems Architecture & Design for Robotics & Automation, these biases distort trade studies, requirements prioritization, risk assessment, technology selection, and verification planning. A **trade study** is a structured comparison of design alternatives against weighted criteria to select a preferred solution. Even mathematically rigorous trade methods (weighted sum, AHP, Pugh matrices) remain vulnerable because humans choose the alternatives, criteria, weights, and scoring inputs.

**Key Points**

- Biases operate on *inputs* to formal methods (alternatives generated, criteria chosen, weights assigned, scores estimated), not just on the final choice.
- Expertise does not eliminate bias; it often increases confidence in biased judgments.
- Mitigation is primarily *procedural* (process design, structured methods, independent review), not a matter of individual willpower.
- Robotics programs are especially exposed: high integration complexity, long feedback loops (field deployment reveals failures late), novelty of sensors/AI components, and strong emotional investment in prototypes.

### Where Biases Enter the Decision Pipeline

```mermaid
flowchart LR
    A[Problem Framing] --> B[Requirements Elicitation]
    B --> C[Alternative Generation]
    C --> D[Criteria and Weights]
    D --> E[Scoring and Estimation]
    E --> F[Selection]
    F --> G[Implementation and Review]
    G -->|Lessons Learned| A
    A -.- b1[Framing effect, Anchoring]
    B -.- b2[Confirmation bias, Availability]
    C -.- b3[Not-invented-here, Functional fixedness]
    D -.- b4[Anchoring, Halo effect]
    E -.- b5[Optimism bias, Planning fallacy, Overconfidence]
    F -.- b6[Sunk cost, Status quo, Groupthink]
    G -.- b7[Hindsight bias, Outcome bias]
```

### Taxonomy of Biases Relevant to Engineering

#### 1. Judgment and Estimation Biases

| Bias | Definition | Robotics/Automation Manifestation |
| --- | --- | --- |
| **Anchoring** | Over-reliance on the first number or option encountered | First vendor quote for a LiDAR unit sets the perceived "fair" price; initial payload estimate of 5 kg constrains later actuator sizing discussions |
| **Optimism bias / Planning fallacy** | Underestimating time, cost, and risk for one's own plans | Integration schedules for sensor fusion stacks assume no rework; motion-planning tuning time is underestimated |
| **Overconfidence** | Excessive certainty in the accuracy of one's estimates | Narrow confidence intervals on battery runtime, localization error, or mean time between failures (MTBF) |
| **Availability heuristic** | Judging likelihood by how easily examples come to mind | A recent gripper failure dominates risk discussions while rarer, more severe failures (e.g., safety controller faults) are neglected |
| **Representativeness** | Judging by similarity to a prototype, ignoring base rates | "This looks like our last successful AMR project" while ignoring differing environment and payload |
| **Base-rate neglect** | Ignoring prior statistical frequencies | Ignoring industry data that most first-generation robotic cells miss their throughput targets |
| **Illusion of control** | Overestimating one's ability to influence outcomes | Assuming tuning can compensate for a fundamentally inadequate sensor |

#### 2. Confirmation and Belief Biases

- **Confirmation bias**: Seeking or weighting evidence that supports an existing hypothesis. Example: running simulation scenarios that favor the preferred SLAM algorithm while omitting feature-poor corridors.
- **Belief perseverance**: Maintaining a conclusion after its supporting evidence is discredited.
- **Selective perception**: Interpreting ambiguous test data in line with expectations (e.g., attributing an intermittent gripper drop to "operator error").
- **Motivated reasoning**: Reasoning toward a desired conclusion driven by career, budget, or ownership interests.

#### 3. Commitment and Loss-Related Biases

- **Sunk cost fallacy**: Continuing a path because of past investment rather than future value. Example: retaining a custom motion controller after a commercial off-the-shelf (COTS) controller becomes clearly superior.
- **Escalation of commitment**: Increasing investment in a failing course of action.
- **Status quo bias**: Preference for the current state. Example: keeping a legacy fieldbus (e.g., older CAN-based architecture) despite EtherCAT's advantages.
- **Loss aversion**: Losses weigh more heavily than equivalent gains (per Prospect Theory), causing excessive conservatism in adopting new technology.
- **Endowment effect**: Overvaluing what one already owns or built.

#### 4. Social and Organizational Biases

- **Groupthink**: Suppression of dissent to preserve group harmony.
- **Authority bias**: Deference to seniority or reputation over evidence (the "HiPPO" effect: Highest Paid Person's Opinion).
- **Bandwagon effect**: Adopting a choice because others have (e.g., choosing ROS 2 middleware components or a deep-learning approach purely due to popularity).
- **Not-Invented-Here (NIH) syndrome**: Rejecting external solutions in favor of internal development.
- **Not-Invented-Elsewhere reversal / Shiny-object bias**: Overvaluing novel external technology.
- **Halo effect**: A single positive attribute (e.g., vendor brand) colors evaluation of all attributes.
- **Diffusion of responsibility**: Assuming another subsystem team owns an interface risk.

#### 5. Framing and Perception Biases

- **Framing effect**: Different presentations of identical information lead to different choices. "99.5% detection rate" versus "1 missed obstacle in 200."
- **Functional fixedness**: Inability to see alternative uses or architectures, such as assuming a wheeled base when legged or tracked mobility better fits terrain.
- **Hindsight bias**: Believing past events were more predictable than they were, corrupting post-incident reviews.
- **Outcome bias**: Judging decision quality by result rather than by the quality of the decision process.
- **Survivorship bias**: Drawing conclusions only from successful cases (e.g., published robotics demos) while ignoring failures.
- **Normalcy bias / Normalization of deviance**: Treating repeated anomalies as normal because no catastrophe has yet occurred.

### Bias Effects on Formal Trade Methods

#### Weighted Sum Model

The weighted sum score for alternative $j$ is:

$$S_j = \sum_{i=1}^{n} w_i \, s_{ij}, \quad \sum_{i=1}^{n} w_i = 1$$

where $w_i$ is the weight of criterion $i$ and $s_{ij}$ is the normalized score of alternative $j$ on criterion $i$.

Bias vectors in this model:

- **Weights $w_i$**: Anchoring on prior projects; halo effect from a favored criterion; post-hoc weight adjustment to favor a preferred alternative (a form of motivated reasoning).
- **Scores $s_{ij}$**: Overconfidence and optimism inflate scores of favored alternatives; availability skews scoring toward recently observed performance.
- **Criteria set**: Omitted criteria (e.g., maintainability, cybersecurity, cost of ownership) reflect availability and functional fixedness.

**Example: Manipulator Selection Trade**

| Criterion | Weight | Arm A (favored, in-house) | Arm B (COTS) |
| --- | --- | --- | --- |
| Payload capacity | 0.25 | 8 | 9 |
| Repeatability | 0.20 | 7 | 9 |
| Cost | 0.20 | 9 | 6 |
| Integration effort | 0.15 | 9 | 6 |
| Supportability | 0.10 | 6 | 8 |
| Schedule risk | 0.10 | 8 | 7 |

Compute scores:

$$S_A = 0.25(8) + 0.20(7) + 0.20(9) + 0.15(9) + 0.10(6) + 0.10(8) = 2.00 + 1.40 + 1.80 + 1.35 + 0.60 + 0.80 = 7.95$$



$$S_B = 0.25(9) + 0.20(9) + 0.20(6) + 0.15(6) + 0.10(8) + 0.10(7) = 2.25 + 1.80 + 1.20 + 0.90 + 0.80 + 0.70 = 7.65$$

Arm A wins narrowly. Note the suspicious pattern: the in-house arm receives high "integration effort" and "schedule risk" scores, plausibly reflecting NIH bias, optimism bias, and the planning fallacy. If integration effort and schedule risk for Arm A are rescored realistically (say 6 and 5), then:

$$S_A' = 2.00 + 1.40 + 1.80 + 0.90 + 0.60 + 0.50 = 7.20$$

The ranking reverses. This demonstrates **rank reversal under bias correction**, which is the practical reason to run sensitivity analysis.

#### Sensitivity Analysis as a Debiasing Tool

Compute the weight perturbation at which the ranking flips. For a weight shift $\delta$ from criterion $k$ to criterion $m$, the score difference becomes:

$$\Delta S(\delta) = (S_A - S_B) + \delta\,[(s_{mA} - s_{mB}) - (s_{kA} - s_{kB})]$$

Set $\Delta S(\delta) = 0$ to find the **switching weight** $\delta^*$. If a small, plausible change flips the decision, the decision is fragile and the bias exposure is high.

### Domain-Specific Bias Case Patterns in Robotics and Automation

**Pattern 1: Demo-Driven Confirmation**

A perception team validates an object detector on curated lab data. Confirmation bias and survivorship bias lead to deployment in variable lighting and clutter, where performance degrades. *Mitigation*: define an Operational Design Domain (ODD) up front and test against adversarial and edge-case datasets independently curated.

**Pattern 2: Sunk-Cost Middleware**

A team invested 18 months in a proprietary communication layer. A standards-based middleware (e.g., DDS-based ROS 2 communication) becomes viable. Sunk cost and NIH bias delay migration. *Mitigation*: evaluate using forward-looking total cost of ownership; ignore historical spend.

**Pattern 3: Optimistic Safety Assessment**

Hazard analysis underestimates the probability of collaborative-robot contact events because near-misses have not been recorded (availability bias plus normalization of deviance). *Mitigation*: mandatory near-miss reporting, independent safety review, and use of standards-based risk assessment (e.g., ISO 12100, ISO 10218, ISO/TS 15066 for collaborative applications).

**Pattern 4: Anchored Performance Requirements**

An initial throughput target (e.g., 60 picks per minute) taken from a competitor brochure becomes a fixed requirement, driving an expensive gripper and vision design when the actual process only needs 35. *Mitigation*: derive requirements from process analysis and stakeholder needs, not from first-seen figures.

**Pattern 5: Simulation Overconfidence**

Simulation results are treated as ground truth because the model is familiar and visually convincing. The sim-to-real gap (contact dynamics, sensor noise, latency) is underestimated. *Mitigation*: quantify model uncertainty; conduct hardware-in-the-loop validation before commitment.

### Debiasing Strategies

#### Process-Level Countermeasures

| Countermeasure | Targets | Description |
| --- | --- | --- |
| **Pre-mortem** | Optimism, overconfidence, planning fallacy | Before commitment, assume the project failed and generate reasons why. Surfaces risks people otherwise suppress. |
| **Reference class forecasting** | Planning fallacy, optimism, base-rate neglect | Estimate using the outcomes distribution of comparable past projects rather than bottom-up inside view. |
| **Red team / devil's advocate** | Confirmation, groupthink, authority bias | Assign a formal role to challenge the preferred alternative with evidence. |
| **Independent estimation (Delphi / wideband Delphi)** | Anchoring, authority bias, bandwagon | Experts estimate independently and anonymously, then iterate with aggregated feedback. |
| **Blind evaluation** | Halo effect, brand bias | Score alternatives with vendor identities masked. |
| **Criteria and weights locked before scoring** | Motivated reasoning, post-hoc rationalization | Freeze and record the criteria and weights before alternatives are evaluated. |
| **Alternative generation quotas** | Functional fixedness, premature convergence | Require a minimum number (often 3+) of genuinely distinct alternatives, including "do nothing" and "buy" options. |
| **Decision journal / decision records** | Hindsight and outcome bias | Record rationale, assumptions, and confidence at decision time (e.g., Architecture Decision Records). |
| **Sensitivity and Monte Carlo analysis** | Overconfidence, false precision | Propagate uncertainty in weights and scores to produce a probability of each alternative ranking first. |
| **Stage gates with kill criteria** | Sunk cost, escalation of commitment | Pre-define objective conditions under which the project stops or pivots. |
| **Independent verification and validation (IV&V)** | Confirmation, NIH | Verification performed by parties without stake in the design. |

#### Monte Carlo Trade Analysis Example

Model uncertain weights and scores as distributions and estimate the probability that each alternative is best.

```python
import numpy as np

rng = np.random.default_rng(seed=42)
N = 100_000

# Nominal weights and scores: columns = criteria, rows = alternatives
weights_nom = np.array([0.25, 0.20, 0.20, 0.15, 0.10, 0.10])
scores_mean = np.array([
    [8, 7, 9, 6, 6, 5],   # Arm A (in-house), realistic integration/schedule
    [9, 9, 6, 6, 8, 7],   # Arm B (COTS)
], dtype=float)
scores_sd = np.array([
    [1.0, 1.0, 1.0, 1.5, 1.0, 1.5],  # wider spread for in-house uncertainty
    [0.7, 0.7, 0.7, 0.8, 0.7, 0.7],
])

# Dirichlet sampling keeps weights positive and summing to 1
alpha = weights_nom * 50  # concentration; lower = more uncertainty
wins = np.zeros(2)

for _ in range(N):
    w = rng.dirichlet(alpha)
    s = np.clip(rng.normal(scores_mean, scores_sd), 1, 10)
    total = s @ w
    wins[np.argmax(total)] += 1

print("P(A best):", wins[0] / N)
print("P(B best):", wins[1] / N)
```

**Output** (illustrative; exact values depend on the seed and parameters): the probability of each alternative being best is reported instead of a single deterministic ranking, exposing how fragile the decision is.

#### Individual-Level Practices

- Write down an independent estimate *before* group discussion.
- State explicit confidence intervals and check calibration over time (track how often "90% confident" estimates prove correct).
- Ask "What evidence would change my mind?" before evaluating data.
- Consider the opposite: argue for the least-preferred alternative.
- Separate generation of options from evaluation of options.

#### Structural and Cultural Practices

- Psychological safety norms enabling junior engineers to challenge senior decisions.
- Blameless post-incident reviews focused on decision processes rather than outcomes.
- Diverse review panels including operations, maintenance, safety, and cybersecurity representation.
- Explicit documentation of assumptions with owners and expiration triggers.

### Decision Quality Framework

```mermaid
flowchart TD
    A[Decision Required] --> B[Frame problem neutrally]
    B --> C[Freeze criteria and weights]
    C --> D[Generate 3+ distinct alternatives]
    D --> E[Independent scoring]
    E --> F[Sensitivity and Monte Carlo analysis]
    F --> G{Decision robust?}
    G -->|No| H[Gather targeted data or prototype]
    H --> E
    G -->|Yes| I[Pre-mortem and red team review]
    I --> J{Major risks unresolved?}
    J -->|Yes| K[Mitigate or revise alternatives]
    K --> D
    J -->|No| L[Record decision and assumptions]
    L --> M[Define stage-gate kill criteria]
    M --> N[Implement and monitor]
    N --> O[Review process quality, not only outcome]
```

### Bias Audit Checklist for Trade Studies

1. Was the problem statement free of embedded solutions?
2. Were requirements traced to stakeholder needs rather than to a first-seen number?
3. Were at least three genuinely distinct alternatives evaluated, including existing COTS and non-obvious options?
4. Were criteria and weights fixed and recorded before scoring?
5. Were scores produced independently by multiple evaluators, and were disagreements analyzed?
6. Were uncertainty ranges attached to estimates, and was sensitivity analysis performed?
7. Was disconfirming evidence actively sought and documented?
8. Did an independent party (red team, IV&V) review the result?
9. Were sunk costs excluded from forward-looking comparisons?
10. Were kill criteria and assumption-review triggers defined?
11. Were the rationale and confidence recorded for later process-based review?

### Common Pitfalls in Debiasing

- **Bias blind spot**: Believing that others are biased but oneself is not, which weakens adoption of countermeasures.
- **Checklist theater**: Completing debiasing steps as ritual without genuine challenge.
- **Over-correction**: Excessive pessimism or paralysis from applying too many safeguards to low-stakes decisions. Scale rigor to decision consequence and reversibility.
- **False precision**: Numerical scoring can create an illusion of objectivity; the numbers remain human judgments.
- **Metric fixation**: Optimizing the measured criteria while unmeasured but important attributes degrade.

Effectiveness of specific debiasing techniques varies across studies and contexts; [Unverified] claims of large, consistent reductions in bias from any single intervention should be treated cautiously, and results may vary by team, culture, and domain.

### Conclusion

Cognitive biases are a structural risk in engineering decision-making, not a personal failing. In robotics and automation trade studies, they distort alternative generation, criteria weighting, estimation, and commitment decisions. Effective mitigation combines process design (frozen criteria, independent scoring, pre-mortems, kill criteria), quantitative tools (sensitivity and Monte Carlo analysis, reference class forecasting), and organizational culture (psychological safety, independent review, blameless retrospectives). The goal is not the elimination of judgment but the creation of decision processes that are robust to the predictable flaws in that judgment.

**Related Topics**

- Prospect Theory and decision-making under uncertainty
- Analytic Hierarchy Process (AHP) and consistency ratio analysis
- Pugh matrix and decision matrix construction
- Multi-Criteria Decision Analysis (MCDA) and outranking methods (ELECTRE, PROMETHEE)
- Reference class forecasting and cost/schedule estimation
- Pre-mortem and prospective hindsight techniques
- Architecture Decision Records (ADRs) and decision traceability
- Delphi and wideband Delphi estimation
- Risk-informed decision-making and Failure Modes and Effects Analysis (FMEA)
- Human factors in safety-critical systems and normalization of deviance
- Uncertainty quantification and Monte Carlo methods in design
- Team dynamics, psychological safety, and red-team practices