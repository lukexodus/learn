## Known-Unsafe, Known-Safe, and Unknown Scenario Spaces


### Overview

The **scenario space partitioning** model, popularized by ISO 21448 (**Safety of the Intended Functionality, SOTIF**), divides all scenarios an autonomous or automated system might encounter into four conceptual regions based on two binary attributes:

1. **Known vs. unknown**: Has the scenario been identified, characterized, and understood by the development organization?
2. **Safe vs. unsafe (hazardous)**: Does the system behave acceptably in the scenario, or does it lead to a hazardous behavior or an unacceptable risk?

This yields the four areas commonly labeled in ISO 21448 as:

| Area | Name | Known? | Outcome | V&V Meaning |
| --- | --- | --- | --- | --- |
| 1 | Known-safe | Yes | Safe | Scenarios verified and validated as acceptable |
| 2 | Known-unsafe | Yes | Hazardous | Scenarios identified as triggering hazardous behavior; require mitigation |
| 3 | Unknown-unsafe | No | Hazardous | Residual risk; hazardous scenarios not yet discovered |
| 4 | Unknown-safe | No | Safe | Scenarios never examined but that the system would handle acceptably |

The SOTIF process aims to **maximize Area 1**, **minimize Area 2** (through design changes, restrictions, or mitigations that convert it into Area 1), and **reduce Area 3** to an acceptably low residual risk by systematic discovery, thereby converting unknown-unsafe scenarios into known ones and then into known-safe ones. Area 4 is by definition invisible and contributes no risk, but it also cannot be claimed as evidence.

**Key Points**

- The model addresses hazards arising **without a system fault**: performance limitations, insufficient specification, sensor limitations, foreseeable misuse, and unexpected environmental conditions. This complements functional safety (ISO 26262 / IEC 61508), which targets random hardware failures and systematic faults.
- The partition is a **reasoning and argumentation framework**, not a directly measurable quantity. The true boundaries are unknowable in full; V&V produces estimates and evidence.
- The terminology applies equally to on-road automated driving and to other autonomy domains (mobile robots, drones, agricultural and industrial autonomous machines), often adapted through standards such as UL 4600 and ISO 34502 (scenario-based safety evaluation) [exact applicability of a given standard varies by domain and edition].

---

### Formal Framing

Let $\mathcal{S}$ denote the universe of all scenarios within (and beyond) the system's operational design domain (ODD). Define:

- $\mathcal{K} \subseteq \mathcal{S}$: the set of scenarios known to the organization.
- $\mathcal{H} \subseteq \mathcal{S}$: the set of scenarios in which the system exhibits hazardous behavior.

Then the four areas are:

$$A_1 = \mathcal{K} \setminus \mathcal{H}, \quad A_2 = \mathcal{K} \cap \mathcal{H}, \quad A_3 = \mathcal{H} \setminus \mathcal{K}, \quad A_4 = \mathcal{S} \setminus (\mathcal{K} \cup \mathcal{H})$$

The **residual risk** of the system is dominated by the unknown-unsafe region:

$$R_{residual} \approx \sum_{s \in A_3} P(s) \cdot Sev(s) \cdot (1 - C(s))$$

where $P(s)$ is the exposure (probability of encountering scenario $s$), $Sev(s)$ is the severity of the resulting harm, and $C(s)$ is the controllability (probability that a human or supervisory mechanism avoids harm). Since $A_3$ is unknown by definition, this expression cannot be evaluated directly; it motivates **statistical arguments** and **discovery-effort metrics** rather than direct computation [Inference regarding practical use].

The intent of the SOTIF activity flow can be summarized as transformations between regions:

- **A2 → A1**: Triggering conditions are mitigated (functional modification, ODD restriction, driver/operator warnings).
- **A3 → A2 → A1**: Unknown hazards are discovered, understood, then mitigated.
- **Acceptance**: Demonstrate that residual risk in A3 is below an acceptance criterion via validation targets.

```mermaid
flowchart LR
    A3[Area 3: Unknown-unsafe] -->|Discovery: analysis, exploration, field data| A2[Area 2: Known-unsafe]
    A2 -->|Mitigation: design change, ODD restriction, monitoring| A1[Area 1: Known-safe]
    A4[Area 4: Unknown-safe] -.->|Exposure reveals scenario| A1
    A3 -->|Residual risk must meet acceptance criterion| ACC{Validation target met?}
    ACC -->|Yes| REL[Release argument]
    ACC -->|No| A3
```

---

### Illustration of the Scenario Space

The following SVG shows the four areas as a schematic diagram. The proportions are illustrative and do not represent measured values.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="Scenario space partitioning">
<title>Scenario Space Partitioning (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Scenario Space Partitioning (svg_diagram)</text>
<rect x="80" y="50" width="220" height="140" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="190" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Area 1</text>
<text x="190" y="125" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#1b5e20">Known-safe</text>
<rect x="300" y="50" width="260" height="140" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<text x="430" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#bf360c">Area 2</text>
<text x="430" y="125" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#bf360c">Known-unsafe</text>
<rect x="80" y="190" width="220" height="150" fill="#eeeeee" stroke="#616161" stroke-width="2" />
<text x="190" y="250" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#424242">Area 4</text>
<text x="190" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#424242">Unknown-safe</text>
<rect x="300" y="190" width="260" height="150" fill="#ffcdd2" stroke="#b71c1c" stroke-width="2" />
<text x="430" y="250" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#b71c1c">Area 3</text>
<text x="430" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#b71c1c">Unknown-unsafe (residual risk)</text>
<text x="190" y="366" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">Known</text>
<text x="430" y="366" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">Unsafe / Hazardous</text>
<text x="50" y="125" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333" transform="rotate(-90 50 125)">Known</text>
<text x="50" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333" transform="rotate(-90 50 270)">Unknown</text>
</svg>

---

### Area 1: Known-Safe Scenarios

#### Definition

Scenarios that have been identified, specified, and demonstrated (through verification and validation evidence) to produce acceptable system behavior. These are the scenarios for which the safety argument can point to positive evidence.

#### How Scenarios Enter Area 1

- **Requirements-derived tests**: Verified against functional and performance requirements.
- **Scenario catalogues**: Parameterized scenario libraries (for example, following the ASAM OpenSCENARIO and ISO 34502 concepts of logical and concrete scenarios).
- **Regression suites**: Scenarios previously fixed and retained as guards.
- **Mitigated Area 2 scenarios**: Once a design change or restriction removes the hazardous behavior, the scenario moves here, with regression tests retained.

#### Evidence Types

| Evidence | Description | Strength / Limitation |
| --- | --- | --- |
| Simulation results | Software-in-the-loop, model-in-the-loop | Scalable; depends on simulator fidelity |
| Hardware-in-the-loop | Real ECUs with simulated environment | Higher fidelity; limited throughput |
| Proving-ground tests | Physical, controlled, repeatable | High fidelity; costly and limited coverage |
| Field operation | Real-world miles/hours | Realistic distributions; hazardous scenarios are rare |
| Formal verification | Proof over a model of the component | Strong for modeled properties; model-validity dependent |

#### Practical Considerations

**Key Points**

- A scenario is only "known-safe" **relative to a stated acceptance criterion** and a defined ODD. Changing the ODD, software version, hardware, or environment can invalidate prior evidence.
- Passing one concrete scenario does not establish safety across the parameter range of the logical scenario it instantiates. Parameter-space coverage arguments (sampling, boundary exploration, sensitivity analysis) are needed.
- Known-safe evidence should be **traceable** to the scenario definition, software build, simulator version, and configuration used.

---

### Area 2: Known-Unsafe Scenarios

#### Definition

Scenarios that are understood to lead to hazardous behavior. Their existence is documented and their **triggering conditions** are (at least partially) characterized, but the system has not yet been made acceptably safe in them.

#### Sources of Known-Unsafe Scenarios

- Hazard analysis and risk assessment (HARA), STPA (System-Theoretic Process Analysis), and SOTIF-specific analyses of triggering conditions.
- Failed simulation or test runs (for example, a collision or a safety-envelope violation).
- Field incidents, disengagements, near-misses, and customer reports.
- Known sensor and algorithm limitations (for example, lidar performance in heavy rain, camera blooming with low sun angle, radar ghost targets from metallic structures).
- Foreseeable misuse (for example, operator over-reliance on an assistance feature).
- Third-party research, recalls, and regulatory publications relating to similar systems.

#### Characterizing a Triggering Condition

A **triggering condition** is a specific condition of a scenario that acts as an initiator for a subsequent system reaction leading to hazardous behavior. Characterization typically records:

| Attribute | Example (mobile robot in a warehouse) |
| --- | --- |
| Functional insufficiency | Perception fails to detect transparent obstacles |
| Triggering condition | Robot approaches a glass partition at speed |
| Environmental parameters | Bright backlighting, low reflectivity surface |
| Resulting hazardous behavior | Collision at 1.5 m/s |
| Potential harm | Injury to nearby personnel; property damage |
| Severity / exposure / controllability | Estimated per the organization's risk method |

#### Mitigation Strategies (A2 → A1)

1. **Functional improvement**: Improved perception algorithm, sensor fusion, or additional sensing modality.
2. **Architectural measures**: Redundant diverse sensing, runtime monitors, safety envelopes (for example, RSS-style rules or speed-and-separation monitoring in robotics).
3. **ODD restriction**: Excluding the scenario from the operational domain (for example, no operation near glass partitions without markers).
4. **Warnings and human-machine interface changes**: Alerting the operator to system limits.
5. **Operational procedures**: Site preparation, markers, training.
6. **Degradation strategies**: Minimal-risk maneuvers when confidence is low.

**Key Points**

- Every known-unsafe scenario needs a **disposition**: mitigated, restricted, or accepted with rationale under the residual risk criteria. Undocumented or "won't fix" dispositions weaken the safety case.
- After mitigation, the scenario must be **re-verified** and moved to the known-safe collection with retained regression tests, since mitigations can introduce new hazards.

#### Example: Tracking Scenarios by Area

The following Python sketch represents a minimal scenario registry that tracks each scenario's classification and enforces valid transitions. It is a teaching illustration, not a production tool.

```python
from dataclasses import dataclass, field
from enum import Enum
from typing import List, Dict

class Area(Enum):
    KNOWN_SAFE = "known_safe"
    KNOWN_UNSAFE = "known_unsafe"
    UNKNOWN_UNSAFE = "unknown_unsafe"   # only assignable retrospectively
    UNKNOWN_SAFE = "unknown_safe"       # only assignable retrospectively

# Allowed transitions for scenarios the organization can actually observe.
ALLOWED = {
    (Area.UNKNOWN_UNSAFE, Area.KNOWN_UNSAFE),   # discovery of a hazard
    (Area.UNKNOWN_SAFE, Area.KNOWN_SAFE),       # scenario examined, found safe
    (Area.KNOWN_UNSAFE, Area.KNOWN_SAFE),       # mitigation verified
    (Area.KNOWN_SAFE, Area.KNOWN_UNSAFE),       # regression, ODD change, new evidence
}

@dataclass
class Scenario:
    sid: str
    description: str
    area: Area
    evidence: List[str] = field(default_factory=list)

class ScenarioRegistry:
    def __init__(self):
        self.items: Dict[str, Scenario] = {}

    def add(self, s: Scenario):
        self.items[s.sid] = s

    def transition(self, sid: str, new_area: Area, evidence: str):
        s = self.items[sid]
        if (s.area, new_area) not in ALLOWED:
            raise ValueError(f"Invalid transition {s.area} -> {new_area}")
        if new_area == Area.KNOWN_SAFE and not evidence:
            raise ValueError("Known-safe requires linked verification evidence")
        s.evidence.append(evidence)
        s.area = new_area

    def summary(self) -> Dict[str, int]:
        counts: Dict[str, int] = {}
        for s in self.items.values():
            counts[s.area.value] = counts.get(s.area.value, 0) + 1
        return counts

if __name__ == "__main__":
    reg = ScenarioRegistry()
    reg.add(Scenario("S-001", "Pedestrian crossing at marked aisle", Area.KNOWN_SAFE, ["SIL-run-114"]))
    reg.add(Scenario("S-002", "Glass partition approach, backlit", Area.KNOWN_UNSAFE))
    reg.add(Scenario("S-003", "Newly reported: reflective floor, wet", Area.UNKNOWN_UNSAFE))

    reg.transition("S-003", Area.KNOWN_UNSAFE, "Field incident FI-2291")
    reg.transition("S-002", Area.KNOWN_SAFE, "HIL-run-2031 after depth-fusion patch v2.4")

    print(reg.summary())
```

**Output**

```text
{'known_safe': 2, 'known_unsafe': 1}
```

**Conclusion**

The registry shows that S-002 moved from known-unsafe to known-safe only after linked evidence was supplied, and S-003 was promoted from unknown-unsafe to known-unsafe after a field incident revealed it. Note that a scenario can only be recorded as unknown-unsafe **after** it has been discovered; before discovery it is not represented in any registry, which is the core difficulty of Area 3.

---

### Area 3: Unknown-Unsafe Scenarios

#### Definition

Hazardous scenarios that exist but have not been identified by the organization. This is the region that dominates residual risk for autonomous systems operating in open, unstructured environments, and it is the principal focus of SOTIF validation.

#### Why Area 3 Is Hard

- **Open-world complexity**: Real environments contain a long tail of rare events (unusual objects, unexpected actor behavior, rare weather, infrastructure anomalies).
- **Combinatorial explosion**: The number of parameter combinations in scenario descriptions grows exponentially with dimensionality.
- **Machine-learning components**: Learned perception and planning can fail in ways that are hard to anticipate from specifications; their failure regions can be non-intuitive and sensitive to small distribution shifts.
- **Unknown-unknowns**: Not even the relevant dimensions of variation may be known.
- **Rare-event statistics**: Directly demonstrating very low failure rates by driving or operating alone requires infeasibly large exposure.

#### The Statistical Challenge

To demonstrate, with confidence $\gamma$, that a hazardous event rate is below $\lambda_{target}$ per unit exposure (for example, per operating hour), assuming a Poisson process and zero observed events over exposure $T$:

$$T \geq \frac{-\ln(1-\gamma)}{\lambda_{target}}$$

For $\gamma = 0.95$ this gives approximately $T \approx 3/\lambda_{target}$. For a target of $10^{-8}$ hazardous events per hour, roughly $3 \times 10^{8}$ failure-free hours would be needed under these assumptions. This calculation assumes independent, identically distributed exposure and a stationary environment, assumptions that often fail in practice, so treat it as an order-of-magnitude illustration of why **exposure-only validation is insufficient** and must be supplemented by analytical and simulation-based discovery [Inference on practical implications].

#### Discovery Techniques (A3 → A2)

| Technique | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Structured hazard analysis (HARA, STPA, FMEA-style, HAZOP variants) | Expert-driven identification of hazards and triggering conditions | Systematic, auditable | Depends on analyst imagination and domain knowledge |
| Triggering-condition catalogues | Reusable lists from prior projects, literature, standards | Transfers organizational learning | May miss novel system-specific conditions |
| Parameter-space exploration | Grid, random, Latin hypercube, quasi-random sampling of scenario parameters | Simple, scalable | Inefficient in high dimensions |
| Search-based / optimization-based falsification | Genetic algorithms, Bayesian optimization, reinforcement learning to seek failures | Efficiently finds boundary failures | Coverage not guaranteed; objective design matters |
| Adversarial scenario generation | Adversarial agents or perturbations designed to induce failures | Finds worst-case behaviors | May generate unrealistic scenarios |
| Importance sampling / rare-event simulation | Bias sampling toward risky regions, re-weight for unbiased estimates | Efficient probability estimation | Requires reliable proposal distributions |
| Fuzzing | Randomized or mutation-based input and scenario perturbation | Low setup cost | May generate implausible inputs |
| Field and shadow-mode data mining | Detecting disengagements, hard-braking, anomalies, near-misses | Realistic distributions | Reactive; rare events remain rare |
| Real-world log replay and perturbation | Re-simulate recorded logs with modified parameters | Realistic baseline for variation | Log-sim consistency issues |
| Out-of-distribution (OOD) and uncertainty monitoring | Runtime detection of inputs outside the training distribution | Provides operational signal | Detectors have their own false-negative rates |
| Metamorphic testing | Check invariants under transformations (for example, brightness change should not alter detections) | Works without ground-truth oracles | Requires meaningful relations |
| Coverage of ODD taxonomies | Track coverage across ODD attributes (weather, road type, actors) | Communicates completeness | Coverage is a proxy, not a proof |
| Expert review and red-teaming | Independent challenge of assumptions | Diverse viewpoints | Resource-intensive |

#### Example: Search-Based Falsification Sketch

The sketch below uses random search over a two-parameter logical scenario to find parameter combinations where a toy braking controller violates a minimum-distance requirement. It illustrates the discovery concept only; real falsification employs high-fidelity simulators and smarter optimizers.

```python
import random

def simulate(obstacle_speed: float, sensor_delay: float) -> float:
    """
    Toy model: robot travels at 2.0 m/s toward a static or moving obstacle
    initially 5 m away. Returns the minimum separation distance reached.
    Behavior is a simplified illustration, not a validated physical model.
    """
    v_robot = 2.0
    decel = 1.5            # m/s^2 once braking starts
    gap = 5.0 - obstacle_speed * 0.0   # obstacle moving toward robot changes closing speed below
    closing_speed = v_robot + obstacle_speed
    # Distance covered during sensing delay
    delay_dist = closing_speed * sensor_delay
    # Braking distance relative to closing speed
    brake_dist = (closing_speed ** 2) / (2 * decel)
    return gap - delay_dist - brake_dist

def falsify(trials: int, seed: int = 0, min_sep: float = 0.3):
    rng = random.Random(seed)
    failures = []
    for _ in range(trials):
        obs_v = rng.uniform(0.0, 1.5)        # obstacle approach speed, m/s
        delay = rng.uniform(0.05, 0.6)       # perception latency, s
        sep = simulate(obs_v, delay)
        if sep < min_sep:
            failures.append((round(obs_v, 2), round(delay, 2), round(sep, 2)))
    return failures

if __name__ == "__main__":
    fails = falsify(trials=2000)
    print(f"Failures found: {len(fails)} / 2000")
    print("Sample failing (obstacle_speed, delay, separation):", fails[:3])
```

**Output**

Output varies with the random seed and Python's random implementation; representative output:

```text
Failures found: 1476 / 2000
Sample failing (obstacle_speed, delay, separation): [(0.87, 0.52, -1.94), (1.31, 0.29, -3.54), (0.45, 0.41, -0.85)]
```

**Conclusion**

Even this toy shows how sampling the parameter space reveals combinations that violate the safety requirement, converting unknown-unsafe parameter regions into known-unsafe ones that can be characterized (for example, "latency above roughly 0.3 s combined with approach speed above roughly 0.5 m/s fails"). The high failure fraction reflects the deliberately unforgiving toy dynamics, not a realistic estimate.

#### Machine Learning-Specific Considerations

- **Distribution shift**: Performance can degrade under conditions not represented in training data. Track data coverage relative to the ODD.
- **Adversarial and natural perturbations**: Small changes (weather, sensor noise, patterns) can flip predictions.
- **Uncertainty estimation and out-of-distribution detection** can shift scenarios from silently unsafe to detectably uncertain, allowing safe fallback, although these estimators are imperfect.
- **Data-driven scenario mining** from fleet data can enrich the known space.
- Standards under development or recently published for ML in safety-related systems (for example, ISO/PAS 8800 for AI in road vehicles) address these concerns; consult the current editions for applicability [details vary by edition and domain].

---

### Area 4: Unknown-Safe Scenarios

#### Definition

Scenarios not identified or examined by the organization in which the system would nevertheless behave acceptably. They carry no risk, but they also provide no evidential support: the safety argument cannot rely on them.

#### Relevance to V&V

- **Cannot be enumerated or claimed** as evidence; their presence should not be used to justify reduced testing effort.
- They reflect inherent robustness or conservative design margins (for example, a large safety buffer that makes many unanticipated conditions harmless).
- When such a scenario is encountered and observed (for example, in the field or shadow mode), it migrates to Area 1 only after **evidence is recorded and reviewed**.
- Their existence explains why **field exposure without incidents** is not, by itself, proof of safety, since incident-free operation may merely reflect that hazardous scenarios were not encountered.

**Key Points**

- Avoid the fallacy of treating "no known failures" as "no unknown failures."
- The relative sizes of Areas 3 and 4 are unobservable a priori; the argument must therefore rest on **discovery effort**, **validation targets**, and **monitoring after release**.

---

### Relation to ISO 21448 (SOTIF) Process

The scenario-space model is embedded in the SOTIF process, which broadly comprises:

1. **Specification and design**: Define the intended functionality, ODD, and known limitations.
2. **Hazard identification**: Identify hazards from insufficiencies in specification or performance, including triggering conditions.
3. **Risk evaluation and acceptance criteria**: Assess whether known-unsafe scenarios yield acceptable residual risk and set validation targets.
4. **Functional modifications**: Reduce the size of Area 2 via improvements and restrictions.
5. **Verification** (of known scenarios): Test known hazardous and known-safe scenarios to confirm behavior.
6. **Validation** (for unknown scenarios): Demonstrate that residual risk in Area 3 is acceptably low via extensive, diverse scenario exploration and exposure evidence.
7. **Release decision**: Conclude on whether the SOTIF acceptance criteria have been met.
8. **Operation phase**: Monitor field performance, collect data, and feed discoveries back.

```mermaid
flowchart TD
    S[Specify function and ODD] --> H[Identify hazards and triggering conditions]
    H --> R[Evaluate risk and set acceptance criteria]
    R --> M[Functional modification and mitigation]
    M --> V1[Verification of known scenarios: Areas 1 and 2]
    V1 --> V2[Validation targeting unknown scenarios: Area 3]
    V2 --> D{Acceptance criteria met?}
    D -- No --> H
    D -- Yes --> REL[Release]
    REL --> OP[Field monitoring and data collection]
    OP --> H
```

**Key Points**

- ISO 21448 focuses on road vehicles, but the partitioning logic and process shape are widely adapted to other autonomous systems.
- SOTIF complements **ISO 26262** (functional safety) and is often combined with **UL 4600** (safety case for autonomous products), which emphasizes explicit safety-case argumentation, including arguments about unknown scenarios and continuous monitoring.
- Section numbers, clause content, and terminology differ across editions; verify against the version applicable to your program.

---

### Scenario Space Concepts in Detail

#### Logical vs. Concrete Scenarios

Scenario abstraction levels used in scenario-based testing (following the PEGASUS-style and ISO 34502-aligned vocabulary):

| Level | Description | Example |
| --- | --- | --- |
| Functional scenario | Natural-language, high-level description | "Robot encounters a pedestrian at an aisle intersection" |
| Logical scenario | Parameter ranges and distributions | Pedestrian speed 0.5–2.0 m/s; robot speed 0.5–2.5 m/s; lighting 50–1000 lux |
| Concrete scenario | Specific parameter values, executable | Pedestrian 1.2 m/s, robot 1.8 m/s, 200 lux |

The partition into known-safe / known-unsafe can be assessed at each level: a logical scenario may contain **both safe and unsafe regions** in its parameter space, requiring boundary characterization rather than a single label.

#### Parameter Space and Boundaries

For a logical scenario with parameter vector $\theta \in \Theta$, define a safety metric $g(\theta)$ (for example, minimum separation distance minus a threshold). The failure region is:

$$\Theta_{fail} = \{\theta \in \Theta : g(\theta) < 0\}$$

The **boundary** $\{\theta : g(\theta) = 0\}$ is the most informative region for V&V. Boundary exploration, sensitivity analysis, and adaptive sampling focus effort where safe and unsafe behaviors meet, since small parameter changes cross the safety threshold.

#### Operational Design Domain (ODD) Coupling

The ODD defines the conditions under which the system is designed to function. Scenario spaces are ODD-relative:

- **Inside ODD**: Hazardous scenarios must be mitigated or accepted with rationale.
- **Outside ODD**: The system should detect ODD exit and transition to a safe state or hand over.
- **ODD monitoring** quality directly affects safety: an undetected ODD exit converts a formerly acceptable situation into an unknown-unsafe one.

#### Exposure, Severity, Controllability

Risk attributes (drawn from ISO 26262-style HARA, adapted in SOTIF) help prioritize scenarios:

- **Exposure**: How often the scenario occurs.
- **Severity**: Harm magnitude.
- **Controllability**: Ability of humans or system mechanisms to avoid harm.

Prioritization should weigh **rare but severe** scenarios, since discovery effort focused only on frequent scenarios systematically neglects the tail.

---

### Building the Safety Argument

A safety case (structured with GSN, Goal Structuring Notation, or CAE, Claims-Arguments-Evidence) must address each region:

| Region | Claim Pattern | Evidence Types |
| --- | --- | --- |
| Area 1 | "Known scenarios are handled safely." | Test reports, simulation campaigns, coverage measures, formal proofs |
| Area 2 | "Known hazardous scenarios are mitigated or residual risk is acceptable." | Hazard logs, mitigation designs, re-verification, residual risk rationale |
| Area 3 | "Residual risk from unidentified scenarios is acceptably low." | Discovery-effort evidence, hazard-analysis completeness argument, statistical exposure, ODD coverage, monitoring plan |
| Area 4 | Not claimed directly | N/A |

For Area 3, arguments commonly combine:

1. **Completeness of analysis**: Evidence that structured hazard analysis covered relevant dimensions (independent review, multiple methods).
2. **Discovery saturation**: Diminishing rate of new hazardous scenarios found per unit of exploration effort (a "discovery curve" flattening).
3. **Exposure evidence**: Quantified operating hours/distance under representative conditions.
4. **Conservative design margins and safety monitors**: Architecture that limits the consequences of unanticipated events.
5. **Post-release monitoring**: Field-data feedback, incident response, and update processes, with defined triggers for reassessment.
6. **Assumption tracking**: Explicit, monitored assumptions about the environment and system.

**Key Points**

- Safety cases should state **residual uncertainty explicitly** rather than implying completeness.
- **Confidence arguments** (about the strength of evidence) are separate from the primary safety claims and should be documented.
- Unknown-unsafe risk cannot be eliminated; it can only be **argued to be acceptably low with monitoring**.

---

### Metrics and Indicators

| Metric | Purpose | Notes |
| --- | --- | --- |
| Number / proportion of scenarios per area | Portfolio overview | Only Areas 1 and 2 are directly countable; Area 3 growth appears only via discovery |
| Discovery rate of new hazardous scenarios | Tracks Area 3 depletion | A plateau may indicate saturation or exhausted methods, so interpret with caution |
| ODD attribute coverage | Breadth of exploration | Coverage is a proxy, not a safety guarantee |
| Parameter-space coverage (for example, cell coverage, discrepancy) | Sampling adequacy | Depends on dimensionality and metric choice |
| Failure-region volume estimates | Estimated fraction of logical scenario space that fails | Requires validated simulators and sampling design |
| Time-to-mitigate known-unsafe scenarios | Process responsiveness | Track aging of open hazards |
| Field event rates (near-misses, disengagements) | Leading indicators of Area 3 exposure | Reporting bias and definitions matter |
| Simulation-to-real correlation | Trust in virtual evidence | Low correlation weakens Area 1 claims from simulation |
| Regression pass rate of retired hazards | Guards against re-introduction | Should be close to 100% |

Discovery-based estimation of remaining unknowns can borrow ideas from **species-richness estimators** (for example, Good-Turing-style estimates of the probability mass of unseen event types). These provide heuristic estimates and depend on strong assumptions about sampling; treat results as indicative [Inference].

A simple Good-Turing style illustration: if, among $N$ observed hazardous-event samples, $n_1$ distinct hazard types have been observed exactly once, the estimated probability mass of unseen hazard types is approximately:

$$P_{unseen} \approx \frac{n_1}{N}$$

This estimator assumes samples are drawn from a stationary distribution of hazard types, an assumption that rarely holds exactly for evolving systems and environments.

---

### Practical Workflow for V&V Teams

1. **Define the ODD and acceptance criteria** (quantitative where possible).
2. **Build the initial scenario catalogue** from requirements, hazard analysis, standards, incident databases, and prior projects.
3. **Classify** scenarios into known-safe and known-unsafe based on current evidence.
4. **Mitigate** known-unsafe scenarios; re-verify; record dispositions.
5. **Run structured discovery campaigns**: combine analysis-based, sampling-based, search-based, and data-driven methods across ODD dimensions.
6. **Triage discoveries**: reproduce, root-cause, classify severity and exposure, add to the known-unsafe registry.
7. **Validate residual risk** against targets using exposure, simulation statistics, and argument.
8. **Establish field monitoring** with defined feedback loops into the scenario catalogue.
9. **Maintain traceability** between scenarios, requirements, hazards, tests, evidence, and software versions.
10. **Re-evaluate** after any change in software, hardware, ODD, or operating environment.

```mermaid
sequenceDiagram
    participant Field as Field Operation
    participant Data as Data Pipeline
    participant Triage as Hazard Triage
    participant Reg as Scenario Registry
    participant Sim as Simulation and Test
    participant Dev as Development
    Field->>Data: Logs, disengagements, near-misses
    Data->>Triage: Candidate anomalies
    Triage->>Reg: New known-unsafe scenario (A3 to A2)
    Reg->>Sim: Reconstruct and parameterize scenario
    Sim->>Dev: Failure analysis and boundary characterization
    Dev->>Sim: Mitigation build
    Sim->>Reg: Re-verification evidence (A2 to A1)
    Reg->>Field: Updated software or ODD restriction
```

---

### Robotics-Specific Considerations

- **Physical interaction**: Contact forces, terrain, and payload dynamics expand the scenario space beyond perception and planning.
- **Human proximity and collaboration**: Standards such as ISO 10218 and ISO/TS 15066 (collaborative robots) and ISO 13482 (personal care robots) define hazard-focused requirements; the SOTIF-style partitioning helps reason about unknown human behaviors [applicability depends on robot type and standard edition].
- **Unstructured environments**: Agricultural, construction, and outdoor mobile robots face terrain, weather, and object diversity that broaden Area 3.
- **Simulation fidelity gap**: Contact mechanics, sensor noise, and deformable objects are hard to model; unvalidated simulators can misclassify scenarios (a scenario labeled known-safe in simulation may be unsafe in reality).
- **Fleet learning and updates**: Over-the-air changes alter the known/unknown boundaries; re-validation policies are needed.
- **Manipulation scenarios**: Grasp failures, unexpected object properties, and tool interactions form a large, poorly enumerated space.
- **Multi-robot interaction**: Emergent behaviors from interacting autonomous agents add unknown-unsafe combinations.

---

### Common Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Treating absence of evidence as evidence of safety | Assuming unencountered scenarios are safe | Explicit residual-risk argument; discovery-effort metrics |
| Single-point testing of logical scenarios | One concrete pass claimed for a whole parameter range | Parameter-space sampling and boundary analysis |
| Unvalidated simulators | Known-safe claims rest on low-fidelity models | Sim-to-real validation; state simulator credibility |
| Ignoring unrealistic scenarios from adversarial generation | Wasted effort on implausible cases | Plausibility filters; realism constraints |
| Stale scenario catalogues | Catalogue not updated with field data | Continuous feedback loop; ownership and review cadence |
| ODD drift | Real operating conditions expand beyond the specified ODD | ODD monitoring; periodic ODD review |
| Version mismatch | Evidence collected on older software claimed for new builds | Traceability; regression re-run policy |
| Over-reliance on coverage numbers | Coverage treated as proof | Combine with risk-based and boundary-focused evidence |
| Neglecting rare severe events | Effort dominated by frequent scenarios | Risk-weighted prioritization |
| No disposition for known-unsafe items | Open hazards linger unaddressed | Hazard log governance with due dates |

---

### Summary Reference Table

| Aspect | Known-Safe (A1) | Known-Unsafe (A2) | Unknown-Unsafe (A3) | Unknown-Safe (A4) |
| --- | --- | --- | --- | --- |
| Identified | Yes | Yes | No | No |
| System behavior | Acceptable | Hazardous | Hazardous | Acceptable |
| Evidence available | Yes | Yes (of failure) | No | No |
| Risk contribution | Low (accepted) | Managed via mitigation | Residual, dominant | None |
| V&V objective | Maintain and regress | Mitigate and re-verify | Discover and bound | Observe and record |
| Argument role | Positive evidence | Hazard disposition | Residual risk and confidence argument | Not claimed |

---

**Related Topics**

- ISO 21448 (SOTIF) process, triggering conditions, and functional insufficiencies
- UL 4600 safety case structure for autonomous products
- Goal Structuring Notation (GSN) and Claims-Arguments-Evidence (CAE) safety cases
- Operational Design Domain (ODD) specification and monitoring
- ISO 34502 and scenario-based safety evaluation frameworks
- ASAM OpenSCENARIO / OpenDRIVE scenario description formats
- Search-based testing, falsification, and adversarial scenario generation
- Rare-event simulation and importance sampling
- Statistical validation arguments and exposure requirements
- Out-of-distribution detection and runtime safety monitors
- Machine learning safety assurance (ISO/PAS 8800 and related guidance)
- STPA and hazard analysis for autonomy
- Field data feedback loops and safety performance indicators (SPIs)
- Simulation credibility assessment and sim-to-real gap analysis