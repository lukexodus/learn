## Design Thinking, Lean Startup and Experimentation


### Overview

**Design thinking** is a human-centered, iterative approach to problem solving. It moves from understanding people and their contexts, through framing problems and generating ideas, to prototyping and testing solutions. **Lean startup** is a methodology for building new products and businesses under extreme uncertainty. It replaces upfront planning with a cycle of forming hypotheses, building minimal tests, measuring behavior, and learning. **Experimentation** is the disciplined practice of testing hypotheses with evidence (qualitative or quantitative) so that decisions rest on observed behavior rather than opinion or forecast.

The three are complementary rather than competing:

| Approach | Primary question | Dominant uncertainty addressed | Typical evidence |
| --- | --- | --- | --- |
| Design thinking | Are we solving the right problem for the right people? | Desirability (do people want and need it?) | Interviews, observation, prototype reactions |
| Lean startup | Can we build a sustainable business around this solution? | Viability and feasibility at the business-model level | Customer behavior, retention, unit economics |
| Experimentation | Did this change cause the effect we hoped for? | Causal uncertainty | Controlled tests, statistical inference |

A widely used framing (popularized by IDEO and adopted by many innovation programs) evaluates ideas along three lenses: **desirability** (people want it), **feasibility** (it can be built), and **viability** (it can sustain a business). Some organizations add a fourth lens, **sustainability** (its environmental and social impact is acceptable), which is the lens this material emphasizes.

In the context of digital maturity and sustainability, these methods matter because digital business model change is high-uncertainty work. Firms that commit large budgets to unvalidated concepts waste capital and resources. Firms that embed impact questions into discovery and experiment design can steer innovation away from harmful or rebound-prone outcomes before scale makes them costly to reverse.

**Key Points**

- Design thinking reduces **problem risk**, lean startup reduces **business-model risk**, and experimentation reduces **causal risk**. Mature practice sequences and combines them.
- The unit of work is the **hypothesis**, not the feature or the project plan. Every hypothesis needs a metric, a threshold, and a decision rule defined before data collection.
- **Qualitative** methods explain why behavior occurs; **quantitative** methods measure how much and whether an effect is real. Neither substitutes for the other.
- Experiments carry ethical, privacy, and sustainability obligations, including consent, data minimization, and a check on the environmental footprint of the test itself.
- Fast iteration depends on digital capabilities: feature flags, continuous delivery, product analytics, and experimentation platforms.
- Statistical benchmarks, typical success rates, and time frames vary by industry, product, and context, and any numeric heuristics cited here are guides, not rules.

---

### Conceptual Foundations

#### Origins and Schools of Thought

| Approach | Commonly associated origins | Core contribution |
| --- | --- | --- |
| Design thinking | Simon (design as a science of the artificial), Stanford d.school, IDEO, Brown, Kelley | Human-centered problem framing, prototyping as thinking |
| Double Diamond | UK Design Council (2005) | Explicit diverge-converge structure for problem and solution spaces |
| Customer development | Blank | Searching for a repeatable business model before scaling |
| Lean startup | Ries, building on Blank and lean manufacturing | Build-measure-learn loop, minimum viable product, validated learning |
| Jobs-to-be-Done | Christensen, Ulwick, Moesta | Understanding the progress customers try to make |
| Controlled experimentation | Fisher (randomized experiments), later online controlled experiments (Kohavi and colleagues) | Causal inference at scale |
| Agile and continuous delivery | Agile Manifesto, DevOps movement | Short delivery cycles that make experiments cheap |

#### Types of Risk and the Matching Method

A useful discipline is to name the risk before choosing the method.

| Risk type | Question | Typical methods |
| --- | --- | --- |
| Desirability | Do people have this problem, and will they want our solution? | Interviews, observation, landing pages, concierge tests |
| Usability | Can people use it successfully? | Usability tests, prototype walkthroughs |
| Feasibility | Can we build and operate it? | Technical spikes, proofs of concept |
| Viability | Can it make money or sustain itself? | Pricing tests, unit-economics modeling, pilots |
| Ethical and societal | Could it cause harm or unintended consequences? | Harms scanning, stakeholder consultation, red-teaming |
| Environmental | What is the resource and emissions effect, including rebound? | Life-cycle screening, footprint estimates |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img" aria-label="Innovation Risk Lenses (svg_diagram)" font-family="sans-serif" font-size="13" fill="currentColor">
<title>Innovation Risk Lenses (svg_diagram)</title>
<text x="360" y="28" text-anchor="middle" font-size="16" font-weight="bold">Innovation Risk Lenses (svg_diagram)</text>
<circle cx="290" cy="160" r="95" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="430" cy="160" r="95" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="360" cy="270" r="95" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="240" y="130" text-anchor="middle" font-weight="bold">Desirability</text>
<text x="240" y="148" text-anchor="middle" font-size="11">People want it</text>
<text x="480" y="130" text-anchor="middle" font-weight="bold">Viability</text>
<text x="480" y="148" text-anchor="middle" font-size="11">Sustains a business</text>
<text x="360" y="330" text-anchor="middle" font-weight="bold">Feasibility</text>
<text x="360" y="348" text-anchor="middle" font-size="11">We can build it</text>
<text x="360" y="205" text-anchor="middle" font-weight="bold">Sweet spot</text>
<rect x="190" y="370" width="340" height="36" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="360" y="393" text-anchor="middle" font-size="12">Overlay: sustainability and ethics screen on every lens</text>
</svg>

---

### Design Thinking

#### Process Models

Several models describe the same underlying logic. The most widely cited are below.

| Model | Stages |
| --- | --- |
| d.school five-mode model | Empathize, Define, Ideate, Prototype, Test |
| Double Diamond | Discover, Define, Develop, Deliver |
| IDEO three-space view | Inspiration, Ideation, Implementation |
| Human-centered design (ISO 9241-210) | Understand context of use, specify user requirements, produce design solutions, evaluate against requirements |

The Double Diamond emphasizes alternating **divergent** thinking (expanding options) and **convergent** thinking (narrowing to decisions), once for the problem and once for the solution.

```mermaid
flowchart LR
    A["Discover: diverge on the problem"] --> B["Define: converge on the problem statement"]
    B --> C["Develop: diverge on solutions"]
    C --> D["Deliver: converge on tested solution"]
    D --> E{"Learning changes the problem framing?"}
    E -->|"Yes"| A
    E -->|"No"| F["Proceed to validation and scaling"]
```

#### Empathize and Discover: Research Methods

| Method | Purpose | Sample guidance | Watch-outs |
| --- | --- | --- | --- |
| Semi-structured interviews | Understand motivations, context, workarounds | Often 5 to 8 per segment before patterns repeat [Unverified benchmark] | Leading questions; asking about hypothetical future behavior |
| Contextual inquiry and observation | See real behavior in the environment of use | Small number of deep sessions | Observer effect; access and consent |
| Diary studies | Capture behavior over time | Small panels over days or weeks | Participant fatigue |
| Surveys | Quantify prevalence of known patterns | Larger samples, sized for the precision needed | Poor question design; self-report bias |
| Analytics review | Identify behavior patterns in existing data | Whatever the system holds | Shows what, not why |
| Extreme-user and edge-case research | Reveal needs hidden in average behavior | Purposeful selection | Over-generalizing from extremes |
| Stakeholder and ecosystem mapping | Identify actors, incentives, and power | Workshop-based | Missing the less visible stakeholders |

**Interview practice**: Ask about **past behavior** ("Tell me about the last time you...") instead of future intent ("Would you use...?"), because people are unreliable predictors of their own future behavior. Follow with "why" and "what happened next," and record verbatim evidence separately from interpretation.

#### Define: Synthesis Tools

| Tool | Description | Output |
| --- | --- | --- |
| Affinity clustering | Group observations into themes | Named insight clusters |
| Persona | Archetype built from research, representing a pattern of needs | Decision aid (should be grounded in data, not invented) |
| Empathy map | Says, thinks, does, feels | Shared understanding of a user |
| Journey map | Stages, actions, emotions, pain points, touchpoints | Opportunity areas |
| Jobs-to-be-Done statement | "When [situation], I want to [motivation], so I can [outcome]" | Solution-neutral need |
| Point-of-view statement | "[User] needs [need] because [insight]" | Problem frame |
| How-might-we question | Reframe problems as open design questions | Ideation prompts |
| Systems map | Show causal loops and stakeholders | Leverage points and unintended consequences |

**Example**: A JTBD statement and a how-might-we question for a facilities team.

```yaml
job_statement:
  situation: "When our building's energy bill rises and we cannot explain why"
  motivation: "I want to find which systems are wasting energy and by how much"
  outcome: "so I can justify a fix to finance and avoid recurring penalties"
  current_workarounds: [monthly spreadsheet export, consultant audit once a year]
  barriers: [data in separate systems, no peer comparison]
how_might_we:
  - "How might we show facilities managers where energy is wasted without requiring a data analyst?"
  - "How might we make the case for retrofit spending visible to non-technical budget holders?"
```

#### Ideate

| Technique | Use |
| --- | --- |
| Brainstorming with rules (defer judgment, build on ideas) | Generate volume |
| Brainwriting | Reduce dominance effects by writing ideas individually first |
| SCAMPER | Substitute, Combine, Adapt, Modify, Put to another use, Eliminate, Reverse |
| Analogous inspiration | Borrow solutions from other domains |
| Crazy eights | Eight quick sketches in eight minutes |
| Constraint-based ideation | Generate options under deliberately tight constraints (for example, minimal energy use) |
| Dot voting and 2x2 prioritization | Converge on candidates by impact and effort |

**Convergence** needs explicit criteria. Use a weighted scoring matrix including desirability, feasibility, viability, and sustainability, then discuss the results rather than following the score mechanically.

**Example**

```python
criteria = {"desirability": 0.30, "feasibility": 0.20, "viability": 0.25, "sustainability": 0.25}

ideas = {
    "energy-waste-alerts":     {"desirability": 5, "feasibility": 4, "viability": 3, "sustainability": 5},
    "benchmark-dashboard":     {"desirability": 4, "feasibility": 5, "viability": 4, "sustainability": 4},
    "gamified-staff-app":      {"desirability": 3, "feasibility": 4, "viability": 2, "sustainability": 3},
}

for name, s in ideas.items():
    score = sum(criteria[c] * s[c] for c in criteria)
    print(f"{name}: {score:.2f}")
```

**Output**



```
energy-waste-alerts: 4.25
benchmark-dashboard: 4.25
gamified-staff-app: 3.05
```

The first two ideas tie at 4.25. A tie is a prompt to examine which assumption is riskiest for each (for example, whether alerts require sensor installation), not a reason to pick arbitrarily.

#### Prototype

Prototypes are questions made tangible. Choose **fidelity** based on what you need to learn.

| Fidelity | Examples | Best for | Cost |
| --- | --- | --- | --- |
| Low | Paper sketches, storyboards, role-play, cardboard models | Early concept and flow questions | Very low |
| Medium | Clickable wireframes, slide-based flows | Usability and information architecture | Low |
| High | Coded front end, interactive demos | Fine interaction details, stakeholder buy-in | Medium to high |
| Service prototype | Staged service with human backstage | Testing end-to-end service experiences | Varies |
| Technical prototype (spike) | Minimal working integration | Feasibility questions | Varies |

**Key Points**

- Prototype the **riskiest assumption**, not the easiest feature.
- Higher fidelity is not better by default. Polished prototypes can suppress honest criticism and sink cost into untested ideas.

#### Test

Usability testing evaluates whether people can complete tasks with the prototype.

| Practice | Guidance |
| --- | --- |
| Task-based scenarios | Give tasks, not instructions; observe silently |
| Think-aloud protocol | Ask participants to verbalize thoughts |
| Success and severity coding | Record task success, time, errors, and problem severity |
| Post-task measures | Standardized instruments such as the System Usability Scale (SUS) |

The **System Usability Scale** produces a score from 0 to 100 from ten Likert items. Odd-numbered items contribute (response minus 1); even-numbered items contribute (5 minus response); the sum is multiplied by 2.5.

$$SUS = 2.5 \left[ \sum_{i \in \text{odd}} (r_i - 1) + \sum_{i \in \text{even}} (5 - r_i) \right]$$

**Example**

```python
def sus_score(responses):
    # responses: list of 10 integers from 1 to 5, in questionnaire order
    total = 0
    for i, r in enumerate(responses, start=1):
        total += (r - 1) if i % 2 == 1 else (5 - r)
    return total * 2.5

participants = [
    [4, 2, 4, 2, 5, 1, 4, 2, 4, 2],
    [3, 3, 4, 2, 4, 2, 3, 3, 4, 3],
    [5, 1, 5, 1, 5, 2, 5, 1, 4, 1],
]
scores = [sus_score(p) for p in participants]
for i, s in enumerate(scores, start=1):
    print(f"Participant {i}: SUS = {s}")
print(f"Mean SUS = {sum(scores) / len(scores):.1f}")
```

**Output**



```
Participant 1: SUS = 80.0
Participant 2: SUS = 62.5
Participant 3: SUS = 92.5
Mean SUS = 78.3
```

A commonly cited rough reference is that scores near 68 are around average across studies [Unverified benchmark]. With only three participants, the mean is an illustration and not a reliable estimate. Interpretation needs larger samples and confidence intervals.

#### Design Thinking for Digital and Sustainable Innovation

| Adaptation | Description |
| --- | --- |
| Service design | Extends design thinking to end-to-end services, including frontstage and backstage processes |
| Systems thinking and systemic design | Maps stakeholders, feedback loops, and unintended consequences to avoid narrow optimization |
| Circular design | Incorporates durability, repairability, reuse, and take-back at concept stage |
| Inclusive and accessible design | Designs with people of varied abilities and contexts (for example, WCAG-aligned interfaces) |
| Participatory and co-design | Involves affected communities as design partners |
| Value-sensitive design | Makes human values an explicit design input |
| Data-informed design | Combines qualitative insight with behavioral analytics |

---

### Lean Startup

#### Core Concepts

| Concept | Definition |
| --- | --- |
| **Hypothesis** | A falsifiable statement about customers, problem, solution, or business model |
| **Minimum viable product (MVP)** | The smallest experiment that produces validated learning about a hypothesis (not necessarily a working product) |
| **Validated learning** | Evidence from real customer behavior that confirms or refutes a hypothesis |
| **Build-measure-learn loop** | Cycle of building a test, measuring outcomes, and learning to decide the next step |
| **Pivot** | Structured change in strategy (customer segment, problem, solution, channel, revenue model) based on learning |
| **Persevere** | Continue on the current path because evidence supports it |
| **Innovation accounting** | Measuring progress with actionable metrics appropriate to the stage |
| **Customer development** | Systematic search for a repeatable, scalable business model through customer contact |

```mermaid
flowchart LR
    A["Ideas and hypotheses"] --> B["Build: smallest test of the riskiest assumption"]
    B --> C["Measure: customer behavior against a pre-set threshold"]
    C --> D["Learn: interpret the result"]
    D --> E{"Decision"}
    E -->|"Persevere"| F["Next riskiest assumption or scale step"]
    E -->|"Pivot"| G["Change segment, problem, solution, channel, or model"]
    E -->|"Kill"| H["Stop and archive learning"]
    F --> A
    G --> A
```

A useful planning reversal: start from the **learning** you need (what must we know?), then decide what to measure, and only then decide what to build.

#### Assumption Mapping

List every assumption behind the business model, then rank by **importance** (how badly does the venture fail if this is false?) and **uncertainty** (how little evidence do we have?). Test the important-and-uncertain assumptions first.

| Assumption | Category | Importance (1-5) | Evidence level (1-5, 5 = strong) | Priority |
| --- | --- | --- | --- | --- |
| SME facilities managers review energy costs monthly | Desirability | 5 | 2 | High |
| SMEs will pay a monthly subscription for benchmarking | Viability | 5 | 1 | High |
| We can access enough metering data to benchmark | Feasibility | 4 | 3 | Medium |
| Customers can connect their meters without an installer | Feasibility | 3 | 2 | Medium |
| Benchmark data use is acceptable under our data agreements | Ethical and legal | 5 | 2 | High |

**Example**: Prioritizing assumptions by importance and remaining uncertainty.

```python
assumptions = [
    ("Managers review energy costs monthly", 5, 2),
    ("SMEs will pay a subscription", 5, 1),
    ("Enough metering data available", 4, 3),
    ("Self-service meter connection", 3, 2),
    ("Data agreements permit benchmarking", 5, 2),
]

def priority(importance, evidence):
    uncertainty = 6 - evidence
    return importance * uncertainty

ranked = sorted(assumptions, key=lambda a: priority(a[1], a[2]), reverse=True)
for name, imp, ev in ranked:
    print(f"{priority(imp, ev):>2}  {name}")
```

**Output**



```
25  SMEs will pay a subscription
20  Managers review energy costs monthly
20  Data agreements permit benchmarking
12  Self-service meter connection
12  Enough metering data available
```

The ranking tells the team to test willingness to pay first and to resolve the data-rights question early, because a blocking legal constraint invalidates other work.

#### MVP Types

| MVP type | Description | What it tests | Typical effort |
| --- | --- | --- | --- |
| Landing page or smoke test | Describes the offer with a call to action (sign-up, pre-order) | Demand and message resonance | Hours to days |
| Explainer video | Shows the concept without building it | Interest before investment | Days |
| Concierge MVP | Deliver the service manually to a few customers | Value of the outcome and willingness to pay | Days to weeks |
| Wizard-of-Oz MVP | Customer sees automation; a human performs it behind the scenes | Usage patterns before engineering | Days to weeks |
| Single-feature MVP | Build only the core function | Core value proposition | Weeks |
| Piecemeal MVP | Assemble existing tools and services | Workflow and value | Days to weeks |
| Pre-order or letter of intent | Request commitment before build | Real willingness to pay | Days |
| Crowdfunding campaign | Public pre-commitment | Market demand and price points | Weeks |
| Pilot with paid customers | Limited deployment with agreed success criteria | End-to-end viability | Weeks to months |

An MVP is defined by the **learning goal**, not by its feature count. Product quality still matters where safety, privacy, or reputation are involved. "Minimum" does not excuse harm.

#### Metrics: Vanity versus Actionable

| Vanity metric | Why it misleads | Actionable alternative |
| --- | --- | --- |
| Total registered users | Always grows | Weekly active users by cohort; activation rate |
| Page views | Does not show value received | Conversion to target action |
| Downloads | No evidence of use | Day-N retention |
| Total revenue | Hides unit economics | Contribution margin per customer |
| Number of experiments run | Rewards activity | Decisions changed by experiments; cost per validated learning |

Cohort retention is a central actionable measure. For a cohort with $n_0$ customers at the start and $n_t$ still active at period $t$:

$$R_t = \frac{n_t}{n_0}$$

**Example**

```python
cohorts = {
    "Week 1": [200, 118, 88, 74, 68],
    "Week 2": [220, 130, 101, 90, 86],
    "Week 3": [240, 160, 135, 124, 120],
}

for name, counts in cohorts.items():
    retention = [c / counts[0] for c in counts]
    print(f"{name}: " + "  ".join(f"{r:.0%}" for r in retention))
```

**Output**



```
Week 1: 100%  59%  44%  37%  34%
Week 2: 100%  59%  46%  41%  39%
Week 3: 100%  67%  56%  52%  50%
```

Retention curves that flatten above zero suggest some users find sustained value, and newer cohorts retaining better suggests improvement. The data alone does not show what caused the change, and confounding factors (seasonality, marketing channel mix) should be checked [Inference].

#### Pivot Types

| Pivot | Description |
| --- | --- |
| Customer segment | Same product, different primary customer |
| Customer need (zoom-out) | Solve a different, more important problem for the same customer |
| Zoom-in | A single feature becomes the whole product |
| Zoom-out | The product becomes one feature of a larger one |
| Platform | Shift between application and platform |
| Business architecture | Switch between high-margin low-volume and low-margin high-volume |
| Value capture | Change the revenue model |
| Engine of growth | Change between viral, sticky, and paid growth |
| Channel | Same solution, different distribution |
| Technology | Achieve the same outcome with a different technology |

#### Engines of Growth

Ries describes three growth engines. Venture health can be assessed through the engine most relevant to the business.

| Engine | Growth mechanism | Key metric |
| --- | --- | --- |
| Sticky | Retain customers and acquire more than churn | Churn rate versus acquisition rate |
| Viral | Customers bring in other customers | Viral coefficient |
| Paid | Spend on acquisition exceeds cost, with positive unit margin | Customer lifetime value versus acquisition cost |

The viral coefficient for a cycle is:

$$k = i \times c$$

where $i$ is the average number of invitations per user and $c$ is the conversion rate of invitations. A value of $k > 1$ indicates self-sustaining growth in the simplified model, which is rarely sustained in practice.

**Example**: With $i = 3$ invitations per user and $c = 0.2$, $k = 0.6$. Each cohort of 1,000 new users brings roughly 600 more users, then 360 from those, and so on, so viral effects amplify paid growth without replacing it. The total users generated from an initial cohort $N_0$ when $k < 1$ is $N_0 / (1 - k) = 1000 / 0.4 = 2500$.

#### Unit Economics Validation

$$LTV = \frac{ARPA \times GM}{c}, \qquad \text{Payback (months)} = \frac{CAC}{ARPA \times GM}$$

where $ARPA$ is average revenue per account per month, $GM$ is gross margin, $c$ is monthly churn, and $CAC$ is the cost to acquire a customer.

**Example**: A paid pilot results in $ARPA = 120$, $GM = 0.70$, $c = 0.04$, and $CAC = 600$.

$$LTV = \frac{120 \times 0.70}{0.04} = 2100, \qquad \text{LTV:CAC} = \frac{2100}{600} = 3.5, \qquad \text{Payback} = \frac{600}{84} \approx 7.1 \text{ months}$$

A ratio near 3 or above is a common rule of thumb [Unverified benchmark], and small pilot samples make the churn estimate highly uncertain.

---

### Experimentation

#### Experiment Types

| Type | Evidence | Strength of causal claim | Use when |
| --- | --- | --- | --- |
| Qualitative test (interviews, usability) | Reasons, reactions | Weak causal; strong explanatory | Early, small-sample learning |
| Fake door or smoke test | Clicks, sign-ups on an offer that does not yet exist | Moderate evidence of demand | Testing demand cheaply |
| A/B test (randomized controlled) | Outcome differences between randomized groups | Strong | Enough traffic; clear metric |
| Multivariate test | Several factors at once | Strong for interactions, needs more traffic | High traffic; interaction questions |
| Multi-armed bandit | Adaptive allocation toward better variants | Good for optimization; weaker for inference | Short-lived decisions; continuous optimization |
| Holdout or long-term control | Persistent control group | Strong for long-term effects | Measuring cumulative impact |
| Geo or cluster experiment | Randomizes locations or groups | Moderate to strong | Network effects or marketplace settings |
| Switchback test | Alternates treatments over time | Moderate to strong | Interference between users (two-sided markets) |
| Quasi-experiment (difference-in-differences, regression discontinuity, synthetic control) | Observational data with design-based causal identification | Moderate, assumption-dependent | Randomization not feasible |
| Pilot or field trial | Real deployment at small scale | Varies | Service and operations changes |

#### Experiment Design Template

```yaml
experiment:
  id: EXP-2026-031
  venture: energy-benchmark-saas
  hypothesis: >
    If we show a peer benchmark on the first dashboard screen, then more new
    accounts will connect a second meter within 7 days, because comparison
    makes the value of deeper data visible.
  assumption_tested: desirability of peer comparison
  unit_of_randomization: account
  population: new accounts, EU region
  variants:
    control: dashboard without benchmark
    treatment: dashboard with peer benchmark panel
  primary_metric: second_meter_connected_7d
  guardrail_metrics:
    - support_ticket_rate        # must not rise above +10% relative
    - page_load_time_p95         # must not degrade
    - data_request_volume        # footprint proxy
  minimum_detectable_effect: 0.04       # absolute, on baseline 0.20
  alpha: 0.05
  power: 0.80
  sample_size_per_arm: 1590
  duration_days: 21
  decision_rule:
    ship: "primary metric improves, CI excludes 0, no guardrail breached"
    iterate: "effect positive but inconclusive"
    stop: "no effect or guardrail breach"
  ethics_and_privacy:
    consent_basis: documented
    data_minimization: only event counts, no content data
    sensitive_data: none
  sustainability_check: "estimated extra compute per session < 2%"
  owner: growth-lead
  analysis_plan_locked: true
```

**Design notes**: Write the hypothesis, metric, sample size, and decision rule **before** launch. Pre-registration guards against selective reporting and stopping when results look favorable. Choose the unit of randomization to match the unit at which interference occurs.

#### Sample Size and Power

For a two-sided test comparing two proportions with baseline rate $p_1$, treatment rate $p_2 = p_1 + \delta$, significance level $\alpha$, and power $1-\beta$, an approximate sample size per arm is:

$$n \approx \frac{\left(z_{1-\alpha/2}\sqrt{2\bar{p}(1-\bar{p})} + z_{1-\beta}\sqrt{p_1(1-p_1) + p_2(1-p_2)}\right)^2}{\delta^2}, \qquad \bar{p} = \frac{p_1 + p_2}{2}$$

**Example**

```python
import math

def sample_size_per_arm(p1, delta, z_alpha=1.959964, z_beta=0.841621):
    p2 = p1 + delta
    pbar = (p1 + p2) / 2
    num = (z_alpha * math.sqrt(2 * pbar * (1 - pbar))
           + z_beta * math.sqrt(p1 * (1 - p1) + p2 * (1 - p2))) ** 2
    return math.ceil(num / delta ** 2)

for delta in (0.02, 0.04, 0.06):
    print(f"baseline 20%, absolute lift {delta:.0%}: n per arm = {sample_size_per_arm(0.20, delta):,}")
```

**Output**



```
baseline 20%, absolute lift 2%: n per arm = 6,347
baseline 20%, absolute lift 4%: n per arm = 1,698
baseline 20%, absolute lift 6%: n per arm = 790
```

Halving the detectable effect roughly **quadruples** the required sample, so small effects need much more traffic or longer duration. When traffic is limited, larger bets with larger effects are more testable. The template above shows 1,590 per arm for a 4-point lift; the computed figure is 1,698, and an experiment plan should use the value from its own calculation and assumptions rather than a rounded or copied figure. The power target, variance, and metric definition all affect the answer.

#### Analyzing an A/B Test

**Example**: Two-proportion z-test with a confidence interval for the difference.

```python
import math

def ab_test(x_c, n_c, x_t, n_t, z_crit=1.959964):
    p_c, p_t = x_c / n_c, x_t / n_t
    pooled = (x_c + x_t) / (n_c + n_t)
    se_pooled = math.sqrt(pooled * (1 - pooled) * (1 / n_c + 1 / n_t))
    z = (p_t - p_c) / se_pooled
    p_value = 2 * (1 - 0.5 * (1 + math.erf(abs(z) / math.sqrt(2))))
    se_diff = math.sqrt(p_c * (1 - p_c) / n_c + p_t * (1 - p_t) / n_t)
    diff = p_t - p_c
    return p_c, p_t, diff, (diff - z_crit * se_diff, diff + z_crit * se_diff), z, p_value

p_c, p_t, diff, ci, z, p = ab_test(x_c=340, n_c=1700, x_t=412, n_t=1700)
print(f"Control {p_c:.1%}, Treatment {p_t:.1%}, difference {diff:+.1%}")
print(f"95% CI for difference: [{ci[0]:+.1%}, {ci[1]:+.1%}]")
print(f"z = {z:.2f}, p = {p:.4f}")
```

**Output**



```
Control 20.0%, Treatment 24.2%, difference +4.2%
95% CI for difference: [+1.6%, +6.8%]
z = 3.25, p = 0.0011
```

**Interpretation**: The treatment shows a positive lift, and the interval excludes zero. The confidence interval conveys both the estimate and its uncertainty, and it matters more to a decision than the p-value alone. A statistically significant result still needs an effect-size judgment (is +1.6% worth the cost?), a guardrail check, and a review of external validity.

#### Common Statistical Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Peeking and optional stopping | Repeatedly checking and stopping when significant inflates false positives | Fixed horizon, or sequential methods designed for continuous monitoring |
| Multiple comparisons | Testing many metrics or segments raises chance findings | Declare a primary metric; correct (for example, Bonferroni or false discovery rate control) for secondary analyses |
| Sample ratio mismatch | Observed allocation differs from the planned split | Automated SRM check; investigate assignment bugs |
| Novelty and primacy effects | Short-term behavior differs from steady state | Run long enough; use holdouts |
| Network interference | One user's treatment affects others | Cluster, geo, or switchback designs |
| Simpson's paradox and segment imbalance | Aggregate trends reverse within segments | Randomize properly; analyze pre-specified segments |
| Survivorship and selection bias | Only observing those who remained | Use intent-to-treat analysis |
| Metric insensitivity or gaming | Metric does not track real value or is optimized at the expense of value | Guardrails; complementary long-term measures |
| Underpowered tests | Too little data to detect realistic effects | Power analysis up front; combine with qualitative evidence |
| Winner's curse | Selecting the best of many variants overstates the true effect | Replicate; shrink estimates |
| Low-traffic contexts | Insufficient volume for A/B tests | Use qualitative methods, larger effects, Bayesian estimates, or quasi-experiments |

**Sequential testing** approaches (group sequential designs, always-valid confidence sequences) allow planned interim looks without inflating error rates. **Bayesian** approaches express results as posterior probabilities and expected loss, and they still require discipline about priors and decision thresholds.

**Example**: A simple Bayesian comparison using Beta posteriors (uniform prior) and Monte Carlo sampling.

```python
import numpy as np

rng = np.random.default_rng(7)
x_c, n_c, x_t, n_t = 340, 1700, 412, 1700

post_c = rng.beta(1 + x_c, 1 + n_c - x_c, 200_000)
post_t = rng.beta(1 + x_t, 1 + n_t - x_t, 200_000)

prob_better = (post_t > post_c).mean()
expected_lift = (post_t - post_c).mean()
print(f"P(treatment > control) = {prob_better:.3f}")
print(f"Expected absolute lift  = {expected_lift:+.3%}")
```

The exact printed values vary slightly with the random seed and draw count, but the probability should be very close to 1 for these counts and the expected lift near +4.2 percentage points. A Bayesian result is also sensitive to the prior and to the stopping and decision rule.

#### Metric Hierarchy

| Level | Purpose | Example |
| --- | --- | --- |
| North star | Long-term value delivered to customers that correlates with business success | Weekly energy-waste hours identified and resolved |
| Primary (success) metric | What the experiment is designed to move | Second meter connected within 7 days |
| Secondary metrics | Explain mechanisms | Benchmark panel engagement |
| Guardrail metrics | Protect against harm | Support ticket rate, latency, complaints, privacy opt-outs |
| Diagnostic metrics | Debug results | Funnel step conversion, error rates |
| Footprint metrics | Environmental cost of the product or test | Compute per session, data transferred |

---

### Integrating the Approaches

#### Sequencing Across the Venture Lifecycle

| Stage | Dominant question | Primary methods | Example decisions |
| --- | --- | --- | --- |
| Problem discovery | Is there a significant, frequent problem? | Interviews, observation, JTBD, systems mapping | Commit to a problem or drop it |
| Solution discovery | Which solution concept resonates? | Prototypes, concierge tests, smoke tests | Choose concept and early segment |
| Validation | Will customers use and pay? | MVPs, paid pilots, cohort retention | Persevere, pivot, or kill |
| Optimization | How do we improve steps of the funnel? | A/B tests, funnel analysis, usability testing | Ship or roll back changes |
| Scaling | Can the model grow reliably and responsibly? | Holdouts, geo tests, operational pilots, impact measurement | Invest in growth or redesign |
| Mature operations | How do we sustain and adapt? | Continuous experimentation, continuous discovery habits | Portfolio decisions |

```mermaid
flowchart TD
    A["Opportunity or problem area"] --> B["Design thinking: research and frame the problem"]
    B --> C["Generate solution concepts and map assumptions"]
    C --> D["Rank assumptions by importance and uncertainty"]
    D --> E{"Type of uncertainty"}
    E -->|"Desirability"| F["Qualitative tests, smoke tests, concierge MVP"]
    E -->|"Usability"| G["Prototype usability tests"]
    E -->|"Feasibility"| H["Technical spikes"]
    E -->|"Viability"| I["Pricing tests, paid pilot, unit economics"]
    E -->|"Causal effect at scale"| J["Controlled A/B or quasi-experiment"]
    F --> K["Decision: persevere, pivot, or kill"]
    G --> K
    H --> K
    I --> K
    J --> K
    K -->|"Persevere"| L["Scale step with guardrails and impact measurement"]
    K -->|"Pivot"| B
    K -->|"Kill"| M["Archive learning and reallocate resources"]
```

#### Continuous Discovery

**Continuous discovery** (popularized by Torres) keeps customer contact and small experiments as a weekly habit rather than a project phase. A common structure is the **opportunity solution tree**: a desired outcome at the root, customer opportunities (needs, pain points) as branches, candidate solutions under each opportunity, and assumption tests under each solution.

```mermaid
flowchart TD
    O["Outcome: raise share of accounts finding a saving within 30 days"] --> P1["Opportunity: users cannot tell what is normal"]
    O --> P2["Opportunity: users lack time to analyze data"]
    P1 --> S1["Solution: peer benchmark panel"]
    P1 --> S2["Solution: anomaly highlights"]
    P2 --> S3["Solution: weekly summary email"]
    S1 --> T1["Test: prototype walkthrough with 6 users"]
    S1 --> T2["Test: A/B of panel placement"]
    S2 --> T3["Test: concierge anomaly report"]
    S3 --> T4["Test: email open and action rate"]
```

#### Combining with Stage Gates and Portfolio Governance

| Element | Practice |
| --- | --- |
| Funding | Release small tranches tied to evidence thresholds |
| Gates | Use pre-agreed learning criteria rather than forecast-based business cases alone |
| Portfolio | Balance many cheap early experiments with fewer larger late-stage bets |
| Decision rights | Give the venture team authority to run low-risk experiments without approval queues |
| Learning repository | Record hypotheses, results, and decisions so teams do not repeat tests |

---

### Technical Enablers and Architecture

Experimentation speed depends on technology and data foundations.

| Capability | Role |
| --- | --- |
| Feature flags and progressive delivery | Expose variants to defined audiences; instant rollback |
| Assignment service | Consistent, randomized, logged bucketing of units |
| Event tracking and analytics | Capture behavior with consistent schemas |
| Experimentation platform | Power analysis, SRM detection, metrics computation, result reporting |
| Data warehouse and metric layer | Single definitions for metrics used across experiments |
| CI/CD and environment automation | Short release cycles |
| Qualitative research repository | Store interview notes, tags, and insights for reuse |
| Consent and privacy management | Enforce purpose limitation and opt-outs |
| Observability with cost and emissions | Monitor performance, cost, and footprint per variant |

```mermaid
flowchart LR
    A["Experiment definition and pre-registration"] --> B["Assignment service: randomize and log exposure"]
    B --> C["Feature flag service: serve variant"]
    C --> D["Product: user behavior events"]
    D --> E["Event pipeline and warehouse"]
    E --> F["Metric layer: standard definitions"]
    F --> G["Analysis: SRM check, effects, intervals, guardrails"]
    G --> H{"Decision rule satisfied?"}
    H -->|"Ship"| I["Roll out and monitor holdout"]
    H -->|"Iterate"| A
    H -->|"Stop"| J["Roll back and record learning"]
    I --> K["Experiment registry and learning repository"]
    J --> K
```

**Example**: Deterministic, reproducible bucketing so that a unit always sees the same variant.

```python
import hashlib

def assign_variant(unit_id, experiment_id, variants=("control", "treatment"), weights=(0.5, 0.5)):
    key = f"{experiment_id}:{unit_id}".encode("utf-8")
    h = int(hashlib.sha256(key).hexdigest(), 16)
    point = (h % 10_000_000) / 10_000_000
    cumulative = 0.0
    for variant, weight in zip(variants, weights):
        cumulative += weight
        if point < cumulative:
            return variant
    return variants[-1]

counts = {"control": 0, "treatment": 0}
for uid in range(1, 20001):
    counts[assign_variant(f"user-{uid}", "EXP-2026-031")] += 1
print(counts)
print(assign_variant("user-42", "EXP-2026-031"), assign_variant("user-42", "EXP-2026-031"))
```

The counts come close to a 50/50 split (exact values depend on the hash), and the same user always receives the same variant. Including the experiment ID in the hash key prevents correlated assignments across experiments. A sample-ratio-mismatch check (for example, a chi-square test on counts versus planned weights) should run automatically on live data.

**Example**: Sample ratio mismatch check.

```python
import math

def srm_chi_square(observed_c, observed_t, expected_ratio=0.5):
    total = observed_c + observed_t
    exp_c, exp_t = total * expected_ratio, total * (1 - expected_ratio)
    chi2 = (observed_c - exp_c) ** 2 / exp_c + (observed_t - exp_t) ** 2 / exp_t
    # p-value for 1 degree of freedom
    p = math.erfc(math.sqrt(chi2 / 2))
    return chi2, p

for c, t in [(10_050, 9_950), (10_600, 9_400)]:
    chi2, p = srm_chi_square(c, t)
    print(f"{c:,} vs {t:,}: chi2={chi2:.2f}, p={p:.2e}")
```

**Output**



```
10,050 vs 9,950: chi2=0.50, p=4.78e-01
10,600 vs 9,400: chi2=72.00, p=2.17e-17
```

The first split is consistent with chance. The second indicates a probable assignment or logging defect, and its results should not be trusted until the cause is found.

---

### Ethics, Privacy, and Regulatory Context

Experiments with people raise obligations beyond statistics. Requirements vary by jurisdiction and context, so verify current rules with qualified counsel.

| Area | Considerations |
| --- | --- |
| Consent and transparency | Whether users must be informed of experimentation; terms of service are not always sufficient, especially for sensitive contexts |
| Privacy and data protection | Lawful basis, purpose limitation, data minimization, retention limits (for example under GDPR and comparable laws) |
| Research ethics | Human-subjects standards (institutional review, informed consent) for research-like studies, especially with vulnerable groups or sensitive topics |
| Deceptive tests | Fake-door tests may mislead; provide clear follow-up and avoid taking payment for non-existent products where consumer law prohibits |
| Dark patterns | Consumer-protection and digital-services rules in many jurisdictions restrict manipulative interface designs, and experiments that optimize conversion can drift into them |
| Automated decisions and fairness | Testing algorithmic features should include bias checks across groups |
| Differential harm | Variants may harm some users more than others; monitor guardrails by segment |
| Sector rules | Health, finance, children's services, and employment settings carry stricter requirements |
| Accessibility | Test with assistive technology users; consider accessibility regulations |
| Intellectual property and open source | Clarify ownership of prototypes and use of third-party components |

**Ethics checklist per experiment**: Who could be harmed? Are guardrails defined and monitored? Is the data collected necessary and time-limited? Is the variant reversible? Would the team be comfortable if participants saw exactly what was done and why?

---

### Sustainability Lens

#### How the Methods Can Support Sustainability

| Mechanism | Explanation |
| --- | --- |
| Early problem framing | Systems mapping and stakeholder analysis surface externalities before build |
| Waste avoidance | Testing before building reduces wasted engineering effort, infrastructure, and hardware |
| Impact hypotheses | Environmental effects can be treated as testable hypotheses (for example, "customers will choose refurbished options when shown verified condition grades") |
| Circular and service-model testing | Concierge and pilot tests assess resale, take-back, sharing, and product-as-a-service models cheaply |
| Behavioral insights | Experiments show which nudges or defaults change resource-related behavior |
| Continuous measurement | Footprint and impact metrics become part of routine decision-making |

#### Footprint of Experimentation Itself

Experiments consume compute, data storage, and sometimes physical materials (prototypes, pilot devices, shipping). The **Software Carbon Intensity (SCI)** specification from the Green Software Foundation (standardized as ISO/IEC 21031:2024) provides a rate:

$$SCI = (E \times I + M) \text{ per } R$$

where $E$ is energy consumed (kWh), $I$ is location-based carbon intensity (gCO2e/kWh), $M$ is embodied emissions attributed to the hardware, and $R$ is a functional unit (for example, per experiment session or per active user).

**Example**: An experimentation platform processes 40 million events per month, using $E = 600$ kWh at $I = 350$ gCO2e/kWh with $M = 45{,}000$ gCO2e attributed monthly, over $R = 40{,}000{,}000$ events:

$$SCI = \frac{600 \times 350 + 45000}{40000000} = \frac{255{,}000}{40{,}000{,}000} = 0.006375 \text{ gCO2e per event}$$

The figure is illustrative. A team can compare variants on this measure, for example by checking whether a treatment increases data transferred per session.

#### Design Levers

- **Sample only what you need**: size experiments using power analysis rather than collecting data indefinitely.
- **Stop losing experiments early** using pre-planned sequential rules, and retire feature flags and stale test infrastructure.
- **Limit data retention** for raw event streams after analysis.
- **Prefer small prototypes** (paper, concierge, digital mockups) before physical or large-scale builds.
- **Include footprint guardrails** (compute per session, payload size) in digital experiments.
- **Reuse learning**: maintain a searchable experiment registry to avoid repeating tests.
- **Test for rebound**: measure absolute outcomes (total consumption, total trips, total returns) alongside per-unit efficiency.

#### Risks and Mitigations

| Risk | Description | Mitigation |
| --- | --- | --- |
| Growth bias | Metrics reward engagement and consumption regardless of impact | Include impact and guardrail metrics; set absolute caps |
| Rebound effects | Easier or cheaper service raises total use | Measure total effects and long-term holdouts |
| Greenwashing | Overstated impact claims from small, biased pilots | Independent verification; transparent methods and confidence intervals |
| Burden shifting | Gains in one area raise impact elsewhere (logistics, data centers) | Life-cycle view across boundaries |
| Short-term optimization | A/B tests favor quickly measurable effects over long-term outcomes | Longer holdouts, leading indicators linked to long-term value |
| Exclusion | Experiments optimized for majority users disadvantage others | Inclusive research samples; segment-level guardrails |
| Dark patterns | Conversion optimization manipulates users | Ethical review; consumer-protection alignment |

---

### Digital Maturity Mapping

[Inference] The mapping below is an illustrative synthesis rather than a standardized model; real organizations often mix stages.

| Maturity stage | Practice characteristics | Feasible methods | Prerequisite capabilities |
| --- | --- | --- | --- |
| 1. Digitized operations | Ad hoc, opinion-led decisions | Customer interviews, simple surveys, manual pilots | Basic research skills, sponsor support |
| 2. Digitalized processes | Standard project methods, basic analytics | Design sprints, prototypes, usability testing, landing-page tests | Agile delivery, web analytics |
| 3. Data-driven | Central analytics, reliable metrics | Regular A/B testing, cohort analysis, experiment registry | Event tracking, feature flags, metric definitions |
| 4. Connected and service-oriented | Telemetry, service delivery, pilots with assets | Field trials, switchback and geo experiments, outcome-based pilots | IoT, data platform, service operations, consent management |
| 5. Ecosystem and adaptive | Partners and platforms; continuous discovery | Multi-party pilots, continuous experimentation at portfolio scale, automated guardrails | Experimentation platform, governance, shared data standards, impact measurement |

Attempting advanced experimentation without the prerequisites is a common failure source. Examples include A/B tests without reliable event tracking, or usage-based pilots with no auditable metering.

---

### Adoption Roadmap

**Steps**

1. **Name the decision and the uncertainty**: State the decision the work will inform and classify the dominant risk (desirability, viability, feasibility, causal).
2. **Research the problem**: Conduct interviews and observation with a diverse sample, and record evidence separately from interpretation.
3. **Frame and prioritize**: Write problem statements and JTBD, then map assumptions by importance and uncertainty.
4. **Design the smallest test**: Choose the cheapest MVP or experiment that can falsify the top assumption, and define the metric, threshold, and decision rule in advance.
5. **Check ethics and impact**: Screen for harm, privacy, dark patterns, and footprint before launch.
6. **Run and monitor**: Track guardrails and data quality (including SRM) during the test.
7. **Decide and record**: Persevere, pivot, iterate, or kill, and log the decision and rationale in a registry.
8. **Scale with evidence**: Move from qualitative to quantitative methods as uncertainty narrows, and keep holdouts for long-term effects.
9. **Institutionalize**: Train teams, standardize templates, protect experiment budgets, and review portfolio-level learning regularly.

---

### Metrics for the Practice

| Category | Metric | Purpose |
| --- | --- | --- |
| Discovery | Interviews per week, assumptions tested per quarter, time to first customer contact | Health of learning habits |
| Velocity | Time from hypothesis to decision, cost per validated learning | Speed and efficiency |
| Quality | Share of experiments with pre-registered plan, share passing SRM checks, share adequately powered | Rigor |
| Impact | Decisions changed by evidence, revenue or cost effects of shipped changes, win rate and average effect size | Business value of experimentation |
| Venture | Retention cohorts, LTV:CAC, payback, conversion from pilot to paid | Venture health |
| Culture | Share of teams with experiment ownership, leader participation in reviews | Organizational adoption |
| Risk | Guardrail breaches, privacy incidents, rollbacks | Safety |
| Sustainability | SCI per user or event, share of experiments with impact hypothesis, verified impact of shipped changes | Environmental performance |
| Learning reuse | Searches of the registry, repeated tests avoided | Institutional memory |

---

### Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Solution-first thinking | Skipping problem discovery | Require problem evidence before build |
| Confirmation bias | Interpreting ambiguous data as support | Pre-defined thresholds; independent review |
| Leading or hypothetical questions | Poor interview technique | Ask about past behavior; train interviewers |
| Vanity metrics | Reporting growth without value | Actionable and cohort metrics; guardrails |
| Premature scaling | Growth before retention and unit economics are proven | Stage gates tied to evidence |
| Innovation theater | Workshops and sticky notes without decisions or funding | Link methods to budgets and decision rights |
| Over-indexing on A/B tests | Optimizing local changes while ignoring strategic direction | Combine with discovery and long-term holdouts |
| Statistical misuse | Peeking, underpowered tests, multiple comparisons | Pre-registration, power analysis, sequential methods |
| MVP as excuse for poor quality | Minimal product harms users or brand | Safety, privacy, and accessibility baselines |
| Pivot paralysis or pivot chaos | No criteria for change, or constant direction changes | Explicit pivot-or-persevere reviews |
| Ignoring sustainability and ethics | No impact screening | Embed impact hypotheses and review in templates |
| Lost learning | No repository | Experiment registry and post-mortems |
| Cultural resistance | Leaders demand certainty and punish failed tests | Reward learning; fund small experiments; leaders model evidence use |

---

### Conclusion

Design thinking, lean startup, and experimentation form a coherent system for managing uncertainty in digital innovation. Design thinking clarifies **who** has **which problem**, lean startup turns the resulting concept into **testable business hypotheses** and staged commitments, and experimentation supplies **causal evidence** at the right level of rigor. The practical discipline is to name the risk, choose the cheapest method that can falsify the riskiest assumption, define the metric and decision rule beforehand, and record what was learned. Digital maturity determines how fast and how rigorously a team can work, because event tracking, feature flags, and metric definitions are prerequisites for trustworthy testing. Sustainability and ethics are not automatic outputs of any method, so impact hypotheses, guardrails, privacy limits, and footprint measurement should be built into every experiment and every portfolio review.

**Related Topics**

- Double Diamond, service design, and systemic design
- Jobs-to-be-Done and customer research methods
- Assumption mapping and opportunity solution trees
- MVP design, concierge and Wizard-of-Oz testing
- Innovation accounting, cohort analysis, and unit economics
- Online controlled experiments, power analysis, and sequential testing
- Causal inference and quasi-experimental methods
- Feature flags, progressive delivery, and experimentation platforms
- Research ethics, dark patterns, and privacy in experimentation
- Circular and sustainable business model experimentation
- Software Carbon Intensity and green software practices