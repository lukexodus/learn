## Edge Case and Corner Case Generation Methods


### Overview

In Verification & Validation (V&V) of autonomous systems (automated driving systems, mobile robots, UAVs, collaborative manipulators), most operating time is spent in benign, well-represented situations. Failures concentrate in the tails: unusual parameter values, rare combinations of conditions, and situations no requirement author anticipated. **Edge case and corner case generation** is the family of techniques used to find, construct, and prioritize those situations deliberately rather than waiting for them to occur in the field.

**Key Points**

- An **edge case** involves a single parameter at or near an extreme or boundary of its valid range.
- A **corner case** involves several parameters simultaneously at or near their extremes, or a rare combination of individually ordinary conditions that interact badly.
- The terms are used inconsistently in the literature (many authors use "corner case" as an umbrella term, and Breitenstein et al. distinguish corner cases by abstraction level: pixel, domain, object, scene, scenario). This document uses the parameter-based definitions above and states when a source uses a different one.
- Generation methods fall into six families: **knowledge-driven**, **combinatorial**, **data-driven mining**, **search/optimization-based**, **learning-based generative**, and **formal/symbolic**. Practical programs combine several.
- Generated cases are only useful if they are **valid** (physically feasible, inside or deliberately just outside the Operational Design Domain), **realistic** (plausibly reachable), **executable**, and paired with an **oracle** (a pass/fail criterion).
- Tool behavior, default parameters, and reported effectiveness vary by version and by system under test; treat quantitative claims as project-specific.

---

### Definitions and Taxonomy

#### Boundary Definitions

Let a logical scenario have parameters $\theta = (\theta_1, \dots, \theta_n)$ with feasible region $\Theta \subseteq \mathbb{R}^n$ (constraints encode physical feasibility and ODD limits).

- **Edge case:** a concrete scenario $\theta$ where at least one $\theta_i$ lies within a tolerance $\epsilon_i$ of a boundary of its range, or of a *behavioral boundary* (a threshold in the system's decision logic).
- **Corner case:** a concrete scenario where $k \ge 2$ parameters are simultaneously at or near boundaries, or where a rare *combination* triggers a failure that no single-parameter variation triggers.
- **Failure boundary case:** a scenario near the surface separating passing from failing outcomes. Let $\rho(\theta)$ be a signed safety margin (positive = pass, negative = fail); the failure boundary is $\{\theta : \rho(\theta) = 0\}$. Cases with $|\rho(\theta)|$ small are the most informative for diagnosing robustness.

#### Categories of Rare Situations

| Category | Description | Example |
| --- | --- | --- |
| **Parameter-extreme** | One or more inputs at range limits | Ego speed at maximum ODD speed with minimum friction |
| **Combinatorial** | Rare interaction of ordinary values | Low sun angle plus wet road plus reflective truck |
| **Semantic / long-tail object** | Uncommon entity types or appearances | Overturned vehicle, animal on road, costume-wearing pedestrian |
| **Sensor-degradation** | Perception at or beyond sensing limits | Lidar returns from heavy rain, camera glare, radar multipath |
| **Behavioral / social** | Atypical actor behavior | Wrong-way driver, jaywalker reversing direction |
| **Temporal / timing** | Critical event timing or ordering | Event exactly at a control-loop cycle boundary, message loss during a maneuver |
| **Fault / degraded-mode** | Internal failures | Actuator saturation, localization dropout, stale map |
| **ODD-boundary** | Transition at the ODD limit | Entering a tunnel, leaving a mapped area, fog thickening mid-drive |
| **Adversarial** | Inputs crafted to cause misbehavior | Perturbed stop sign, spoofed GNSS |

#### Relationship to Other Concepts

**Operational Design Domain (ODD):** the set of conditions (road types, speeds, weather, lighting, actors) under which the system is designed to operate. Edge cases lie at the ODD boundary; deliberately-out-of-ODD cases test minimal-risk behavior and ODD-exit handling.

**Criticality:** a measure of how close a scenario is to a hazardous outcome (for example, Time-to-Collision, minimum separation). Edge/corner cases are often selected by criticality but are not identical to it: a scenario can be critical without being at any parameter boundary, and vice versa.

**Long tail:** the heavy-tailed frequency distribution of scenario types; most types are individually rare, yet collectively they account for a significant share of failures.

```mermaid
flowchart TD
    A[Edge and Corner Case Generation] --> B[Knowledge-driven]
    A --> C[Combinatorial and Systematic]
    A --> D[Data-driven Mining]
    A --> E[Search and Optimization]
    A --> F[Learning-based Generative]
    A --> G[Formal and Symbolic]
    B --> B1[Boundary value analysis]
    B --> B2[Equivalence partitioning]
    B --> B3[HARA / SOTIF / STPA / FMEA]
    B --> B4[Ontology and expert workshops]
    C --> C1[Pairwise and t-wise covering arrays]
    C --> C2[Constraint solving]
    C --> C3[Classification tree method]
    D --> D1[Anomaly and outlier detection]
    D --> D2[Rare-event mining from fleet logs]
    D --> D3[Accident database reconstruction]
    E --> E1[Genetic algorithms and NSGA-II]
    E --> E2[Bayesian optimization]
    E --> E3[Reinforcement learning and adaptive stress testing]
    E --> E4[Importance sampling and subset simulation]
    F --> F1[VAE / GAN / diffusion models]
    F --> F2[Adversarial agents]
    F --> F3[LLM-assisted scenario synthesis]
    G --> G1[STL falsification]
    G --> G2[SMT-based scenario synthesis]
    G --> G3[Reachability analysis]
```

---

### Knowledge-Driven Methods

#### Boundary Value Analysis (BVA) and Equivalence Partitioning

Classical black-box test design adapted to scenario parameters:

1. Partition each parameter's range into **equivalence classes** expected to produce the same system behavior (for example, friction coefficient classes: dry, wet, icy).
2. For each class boundary, select values **on** the boundary and **just inside/outside** it (min, min+, nominal, max-, max, and optionally out-of-range values for robustness testing).

For $n$ parameters, **single-fault BVA** yields about $4n+1$ cases (each parameter at min, min+, max-, max with all others nominal, plus one all-nominal case), while **worst-case BVA** (full Cartesian product of the five values) yields $5^n$ cases. The former is edge-oriented; the latter is corner-oriented but explodes with $n$.

**Example.** Cut-in scenario parameters and boundary values:

| Parameter | Min | Nominal | Max | Behavioral threshold |
| --- | --- | --- | --- | --- |
| Ego speed (m/s) | 16.7 | 27.8 | 36.1 | Emergency-brake activation speed |
| Cut-in gap (m) | 3 | 20 | 60 | Minimum object-confirmation range |
| Relative speed (m/s) | -10 | 0 | 10 | Sign change (closing vs. opening) |
| Friction coefficient | 0.3 | 0.9 | 1.0 | Traction-control activation |

Behavioral thresholds are especially valuable: they are found by reading requirements, code, or calibration tables, and testing values immediately on either side of them exposes off-by-one, hysteresis, and unit-conversion defects.

#### Hazard-Driven Derivation

- **HARA (ISO 26262):** hazardous events crossed with operating situations yield combinations to test.
- **SOTIF (ISO 21448):** enumerate **triggering conditions** (for example, retroreflective surfaces, low-contrast pedestrians) that expose functional insufficiencies; each triggering condition seeds edge/corner scenarios.
- **STPA:** unsafe control actions (provided, not provided, too early, too late, stopped too soon) generate timing and sequencing corner cases.
- **FMEA/FTA:** failure modes and cut sets identify fault combinations for fault-injection corner cases.
- **Guide-word analysis (HAZOP-style):** apply words such as *no, more, less, early, late, reverse* to each scenario element to enumerate deviations.

#### Ontology- and Constraint-Based Enumeration

An ontology of scenario elements (road geometry, actors, weather, infrastructure) with formal axioms lets a reasoner enumerate valid combinations and exclude infeasible ones. Combining the ontology with a coverage goal (for example, "every actor type crossed with every road type") systematically surfaces uncommon pairings that human brainstorming misses.

**Strengths:** explainable, traceable to requirements and hazards, effective for known risks.

**Weaknesses:** bounded by expert imagination; hard to scale; blind to unknown unknowns.

---

### Combinatorial and Systematic Methods

#### Covering Arrays (Pairwise and t-wise Testing)

Empirical studies of software faults suggest that a large majority of failures are triggered by interactions of few parameters (Kuhn et al., NIST, reported that most faults involved 1 to 3 parameters; the exact distribution depends on the software domain [Inference: transfer to perception-heavy autonomy stacks is not guaranteed]). A **t-way covering array** $CA(N; t, k, v)$ has $N$ rows over $k$ parameters with $v$ values each such that every combination of values for every $t$ parameters appears in at least one row.

The size of the exhaustive set grows as $v^k$, whereas covering-array size grows roughly logarithmically in $k$ for fixed $t$ and $v$, which is why pairwise ($t=2$) testing scales so well.

**Python example: pairwise generation with constraint filtering**

```python
from itertools import product
from allpairspy import AllPairs   # pip install allpairspy

parameters = [
    ["16.7", "27.8", "36.1"],            # ego speed m/s
    ["3", "12", "30", "60"],             # cut-in gap m
    ["-10", "-3", "0", "3", "10"],       # relative speed m/s
    ["0.3", "0.6", "0.9"],               # friction coefficient
    ["clear", "rain", "fog"],            # weather
]

def is_valid(row):
    """Constraint: fog with friction 0.3 is infeasible for this ODD; skip it."""
    if len(row) == len(parameters):
        if row[4] == "fog" and row[3] == "0.3":
            return False
    return True

pairs = list(AllPairs(parameters, filter_func=is_valid))
exhaustive = 3 * 4 * 5 * 3 * 3
print(f"pairwise: {len(pairs)} cases vs exhaustive: {exhaustive}")
for i, case in enumerate(pairs[:5]):
    print(i, list(case))
```

**Output** (illustrative; the exact array depends on the library version and algorithm):



```
pairwise: 25 cases vs exhaustive: 540
0 ['16.7', '3', '-10', '0.3', 'clear']
1 ['27.8', '12', '-3', '0.3', 'rain']
2 ['36.1', '30', '0', '0.3', 'fog']   # note: may be filtered depending on constraints
...
```

Constraint handling matters: naive pairwise generators may emit infeasible combinations, so constraints should be integrated in the generator (for example, PICT, ACTS) rather than filtered afterward, which can break the coverage guarantee.

**Extension to boundary-focused combinatorics.** Restrict each parameter's discrete values to boundary and near-boundary values, then apply $t$-wise coverage. This yields **combinatorial corner cases**: every pair (or triple) of parameters is tested together at extremes.

#### Classification Tree Method (CTM)

A graphical method that decomposes the input space into classifications and classes (leaves), then selects test cases as combinations of leaves. Coverage rules (minimum, pairwise, full) and constraints are defined over the tree. CTM integrates well with requirement traceability and is supported by tools such as the Classification Tree Editor.

#### Constraint Solving and SAT/SMT-Based Enumeration

Encode scenario constraints (physical feasibility, ODD limits, geometric relations) as logical/arithmetic constraints and use an SMT solver (for example, Z3) to:

- Enumerate all feasible boundary combinations.
- Generate the **maximally diverse** subset satisfying constraints.
- Ask directed queries such as "find a scenario in which the lead vehicle's required deceleration exceeds $a_{\max}$ while the gap is at least 10 m."

```python
from z3 import Real, Solver, And, sat

v_ego, gap, v_lead = Real("v_ego"), Real("gap"), Real("v_lead")
a_max = 6.0  # m/s^2, assumed ego maximum deceleration (illustrative)

s = Solver()
s.add(v_ego >= 16.7, v_ego <= 36.1)
s.add(gap >= 10, gap <= 60)
s.add(v_lead >= 0, v_lead <= v_ego)
# Required deceleration to match lead speed within the gap:
#   (v_ego^2 - v_lead^2) / (2*gap) > a_max
s.add((v_ego * v_ego - v_lead * v_lead) > 2 * gap * a_max)

if s.check() == sat:
    m = s.model()
    print("Corner case found:",
          {str(d): float(m[d].as_decimal(3).rstrip('?')) for d in m})
```

The model returned is a concrete unavoidable-collision-style corner case (the ego cannot match speeds within the gap at the assumed braking limit), useful as a boundary probe. Whether such a case counts as a *system* failure depends on the requirement (an unavoidable case is a test of graceful degradation, not of avoidance).

**Strengths:** systematic, guarantees interaction coverage, scales better than exhaustive enumeration.

**Weaknesses:** assumes discretization captures the relevant behavior; does not use system feedback; interaction strength $t$ is a modeling assumption.

---

### Data-Driven Mining Methods

#### Rare-Event Extraction from Logs

Fleet and test-drive logs contain rare situations that no one designed. Mining pipeline:

1. **Ingest** synchronized sensor, state, and decision logs.
2. **Trigger detection:** rule-based triggers (hard braking, high lateral jerk, disengagement, perception-planning disagreement, low detection confidence).
3. **Anomaly scoring:** unsupervised models rank segments by unusualness.
4. **Scenario extraction:** cut out the temporal window and extract actor trajectories and environment state.
5. **Parameterization:** convert to a logical scenario with fitted parameter ranges.
6. **Replay and mutation:** replay as recorded, then perturb parameters to explore neighbors.

**Anomaly and outlier detection techniques:**

| Technique | Idea | Notes |
| --- | --- | --- |
| Density estimation (KDE, GMM) | Low-likelihood segments are rare | Sensitive to dimensionality |
| Isolation Forest / One-Class SVM | Isolate points requiring few splits | Fast baseline |
| Autoencoder reconstruction error | High error indicates atypical input | Threshold selection is project-specific |
| Normalizing flows | Exact likelihood of trajectories | Higher cost, better calibrated |
| Perception uncertainty / disagreement | Ensemble variance, Monte Carlo dropout, sensor cross-check | Finds perceptual corner cases |
| Out-of-distribution (OOD) detectors | Flag inputs far from training data | Reliability varies by domain |

**Perception-specific corner case mining.** Breitenstein et al. and follow-up work categorize perception corner cases into levels (pixel, domain, object, scene, collective, contextual). Mining strategies include finding frames where independent sensors or models disagree, where temporal consistency breaks (objects appearing/disappearing), or where detector confidence is low yet a hazard is present.

#### Accident Database Reconstruction

Databases such as GIDAS (Germany) and NHTSA's CISS/FARS (USA) contain reconstructed crash scenarios. These are natural sources of **safety-critical corner cases** because they were selected by outcome. Reconstruction yields a logical scenario; parameters are then varied to explore the neighborhood of the crash.

**Bias caveat:** accident data is biased toward outcomes that led to police-reported crashes and excludes near-misses; naturalistic data has the opposite bias (few critical events). Combining both is common practice.

**Strengths:** grounded in reality, provides exposure estimates.

**Weaknesses:** rare critical events remain underrepresented; data licensing, privacy, and location bias; labeling cost.

---

### Search and Optimization-Based Methods

Search-based methods treat generation as an optimization problem: find parameters $\theta$ that minimize a **safety margin** (fitness) function, thereby locating failures and the failure boundary efficiently.

$$\theta^{*} = \arg\min_{\theta \in \Theta_{\text{valid}}} \; \rho(\theta)$$

where $\rho(\theta)$ is a signed margin such as minimum TTC minus threshold, minimum separation minus protective distance, or the STL robustness value. A negative $\rho$ indicates a failure.

#### Fitness Function Design

| Fitness | Definition | Comment |
| --- | --- | --- |
| Minimum distance | $\min_t d(t)$ between ego and any actor | Simple, may be sparse |
| Minimum TTC | $\min_t \text{TTC}(t)$ | Undefined when not closing; handle with cap |
| STL robustness | Quantitative semantics of a temporal-logic requirement | Gives gradient-like signal |
| Multi-objective | Distance, TTC, rule-violation count, comfort | Use Pareto search |
| Novelty / diversity | Distance to already-found failures | Avoids collapse to one failure mode |

#### Evolutionary and Metaheuristic Search

**Genetic algorithms (GA)** maintain a population of concrete scenarios, evaluate fitness in simulation, and evolve via selection, crossover, and mutation. **NSGA-II** and related multi-objective algorithms produce a Pareto front trading off criticality against realism or other objectives. Variants such as **novelty search** and **MAP-Elites (quality-diversity)** explicitly preserve diverse failures across a behavior grid.

```python
import numpy as np

rng = np.random.default_rng(0)
lo = np.array([16.7, 3.0, -10.0])    # ego speed, gap, relative speed
hi = np.array([36.1, 60.0, 10.0])

def simulate_min_ttc(theta):
    """Placeholder for a simulator call returning the minimum TTC (s)."""
    v_ego, gap, rel = theta
    closing = -rel
    return gap / closing if closing > 1e-6 else 60.0   # cap when not closing

def fitness(theta):
    return simulate_min_ttc(theta)   # lower is more critical

pop = rng.uniform(lo, hi, size=(40, 3))
for gen in range(30):
    scores = np.array([fitness(p) for p in pop])
    elite = pop[np.argsort(scores)[:10]]                      # selection
    children = []
    for _ in range(30):
        a, b = elite[rng.integers(0, 10, 2)]
        child = np.where(rng.random(3) < 0.5, a, b)           # crossover
        child += rng.normal(0, 0.05, 3) * (hi - lo)           # mutation
        children.append(np.clip(child, lo, hi))
    pop = np.vstack([elite, children])

best = pop[np.argmin([fitness(p) for p in pop])]
print("most critical concrete scenario:", best)
```

This sketch omits realism constraints, diversity preservation, and parallel simulation, all of which are needed in practice. Without a diversity mechanism, populations tend to converge to a single failure mode.

#### Bayesian Optimization and Surrogate Models

When each simulation is expensive, fit a **surrogate** (for example, a Gaussian process) to $\rho(\theta)$ and select the next evaluation using an acquisition function (for example, lower confidence bound) that balances exploiting known low-margin regions and exploring uncertain ones. Related approaches use **active learning of the failure boundary** (classify pass/fail, sample where the classifier is uncertain) to map the boundary with fewer runs. Scaling beyond roughly tens of dimensions is difficult for standard Gaussian processes [Inference: exact limits depend on kernel and problem structure].

#### Reinforcement Learning and Adaptive Stress Testing (AST)

**Adaptive Stress Testing** (Lee et al., Stanford/NASA lineage) formulates failure finding as a Markov decision process: an RL agent controls disturbances (other actors' actions, sensor noise) to drive the system under test toward failure, while a reward term favors **likely** disturbances so that discovered failures are plausible:

$$R = \begin{cases} 0 & \text{if failure reached (terminal bonus)} \\ -\text{penalty}(\text{distance to failure}) & \text{at terminal without failure} \\ \log P(\text{disturbance}_t \mid s_t) & \text{otherwise (plausibility term)} \end{cases}$$

The plausibility term ensures the search yields failures with meaningful probability rather than contrived extremes. Solvers include Monte Carlo Tree Search and policy-gradient methods.

Related: **adversarial agent training**, where a trained opponent (a pedestrian or other vehicle policy) learns to provoke the system under test, optionally regularized to remain human-like or rule-abiding.

#### Rare-Event Sampling: Importance Sampling and Subset Simulation

When the goal is to *estimate* failure probability rather than only find failures, biased sampling is used.

**Importance sampling** draws from a proposal $q(\theta)$ concentrated near failures and reweights by the likelihood ratio:

$$\hat{p}_f = \frac{1}{N}\sum_{k=1}^{N} I(\theta^{(k)}) \frac{f(\theta^{(k)})}{q(\theta^{(k)})}, \qquad \theta^{(k)} \sim q$$

where $f$ is the real-world parameter density and $I$ the failure indicator. The estimator is unbiased when $q > 0$ wherever $I f > 0$; variance depends on how well $q$ approximates $I f$ [Inference: practical variance reduction should be verified empirically].

**Subset simulation** decomposes a rare event into a chain of nested, less-rare events $F_1 \supset F_2 \supset \dots \supset F_m = F$ and estimates

$$P(F) = P(F_1)\prod_{j=2}^{m} P(F_j \mid F_{j-1})$$

using Markov Chain Monte Carlo to sample conditionally on each intermediate level. It is well-suited to failure probabilities on the order of $10^{-6}$ or smaller where naive Monte Carlo is infeasible.

**Cross-entropy method:** iteratively adapts the proposal $q$ to minimize KL divergence from the optimal (zero-variance) proposal.

**Strengths:** find failures efficiently; provide margin information near the boundary; can quantify probability.

**Weaknesses:** need a simulator with credible fidelity; fitness landscapes may be flat or discontinuous; risk of unrealistic failures; possible overfitting if the system is tuned only to the found failures.

---

### Learning-Based Generative Methods

#### Generative Models of Scenarios and Trajectories

- **VAEs and conditional VAEs:** learn a latent space of scenarios; sampling from low-density latent regions or perturbing latent codes produces plausible variations of rare scenarios.
- **GANs:** generate trajectories or scene layouts; mode collapse can limit diversity.
- **Diffusion models:** generate multi-agent trajectories with controllable guidance (for example, classifier or cost guidance toward collision or low TTC), giving realistic yet adversarial scenarios.
- **Graph neural network / transformer traffic models:** produce reactive multi-agent behavior; used as both background traffic and adversary.
- **Autoregressive scene models:** sequentially place actors conditioned on maps.

A common pattern is **guided generation**: sample from a realistic prior and steer toward criticality with a cost term, balancing realism and adversarial pressure:

$$\max_{\theta}\; \underbrace{\log p_{\text{prior}}(\theta)}_{\text{realism}} \;-\; \lambda\, \rho(\theta)$$

with $\lambda$ controlling how aggressively the sample is pushed toward failure.

#### Sensor and Image-Level Corner Cases

- **Neural rendering / NeRF and Gaussian splatting:** re-render logged drives with modified viewpoints, actors, or weather to create perception corner cases from real data.
- **Physically based sensor simulation:** lidar, radar, and camera models with weather, glare, and contamination effects.
- **Image transformation and synthesis:** add fog/rain/snow, insert objects, apply style transfer; validity of the augmented data as evidence depends on sim-to-real gap analysis.
- **Adversarial perturbation:** small input perturbations (FGSM, PGD, patches) that flip predictions, used primarily as robustness probes; physically realizable variants (patches, stickers) are more relevant to V&V than digital-only perturbations.
- **Metamorphic transformations:** apply label-preserving transformations (brightness, blur, small rotation) and check output consistency (for example, in DeepTest-style testing).

#### Language-Model-Assisted Generation

Large language models can convert natural-language hazard descriptions or accident reports into scenario specifications (for example, OpenSCENARIO-like structures or scenario DSL code). Emerging work uses LLMs to propose novel hazardous situations and to translate them into executable scenarios. Reliability concerns are significant: outputs require **validation for syntactic correctness, physical feasibility, and semantic fidelity** before use, and results vary by model and prompt [Inference: LLM-generated scenarios should be treated as candidates, not evidence].

**Strengths:** scalable, can synthesize realistic and novel variations; controllable.

**Weaknesses:** realism and validity are hard to certify; training data bias limits the tails they reproduce; controllability and reproducibility issues; the generator itself may need V&V.

---

### Formal and Symbolic Methods

#### Falsification with Temporal Logic

Given a requirement $\varphi$ in Signal Temporal Logic (STL), **falsification** searches for an input signal or parameter vector whose trace violates $\varphi$. The quantitative **robustness** $\rho_\varphi(\text{trace})$ is positive when satisfied and negative when violated, providing a smooth objective for optimizers.

Example requirement (keep a minimum headway when following):

$$\varphi = \square_{[0,T]}\big( \text{gap}(t) \ge d_{\text{safe}}(v_{ego}(t)) \big)$$

Tools from the cyber-physical-systems community (for example, S-TaLiRo, Breach, and related falsifiers) combine simulation with global optimizers (simulated annealing, cross-entropy, CMA-ES). Results are only as trustworthy as the simulation model and the formalized requirement.

#### SMT- and Program-Analysis-Based Scenario Synthesis

Scenic and related probabilistic scenario languages allow **declarative constraints** with sampling; solvers or rejection/MCMC sampling generate scenarios satisfying them. This is well suited for creating *specific* corner configurations (for example, "a pedestrian partially occluded by a parked van, within 15 m of a crossing, with the ego at more than 12 m/s").

#### Reachability and Safe-Set Analysis

Forward or backward **reachability analysis** computes the set of states from which a collision is unavoidable (inevitable collision states) or from which a safe fallback exists. The boundary of the safe/unsafe set is a systematic source of edge cases: scenarios initialized at or near the boundary stress the system's decision margin. Methods include Hamilton-Jacobi reachability, zonotope-based over-approximation, and control barrier function analysis. Exact computation scales poorly with state dimension, so approximations are typical [Inference: tightness of over-approximation is problem-dependent].

**Strengths:** rigorous, gives guarantees relative to the model, precise boundaries.

**Weaknesses:** model-based (only as accurate as the model), limited scalability, difficult for perception and learned components.

---

### Fault Injection and Degraded-Mode Corner Cases

Corner cases are not only external. Injecting **internal faults** during otherwise nominal scenarios exposes fault-tolerance behavior:

| Injection Target | Fault Types | Examples |
| --- | --- | --- |
| Sensors | Dropout, bias, noise increase, frozen values, latency, time desynchronization | Lidar dropout for 300 ms during cut-in |
| Perception | Missed detection, false positive, wrong class, ID switch | Pedestrian classified as static object for 1 s |
| Localization | Drift, jumps, GNSS loss | Position jump of 2 m in a tunnel |
| Communication | Message loss, delay, reordering, corruption | V2X message delay of 500 ms |
| Compute | Deadline misses, task overrun, memory corruption | Planner cycle exceeding budget |
| Actuation | Saturation, delay, stuck actuator, reduced authority | Brake pressure limited to 60% |

**Systematic approach:** cross the **fault catalog** (from FMEA) with the **scenario catalog**, prioritizing combinations where fault timing coincides with a critical event (for example, sensor dropout at the instant of an actor's lane change). Timing of injection is itself a parameter to search over.

```python
def inject_sensor_dropout(measurements, t_start, duration):
    """Drop range measurements (return None) during [t_start, t_start + duration)."""
    out = []
    for t, z in measurements:
        out.append((t, None) if t_start <= t < t_start + duration else (t, z))
    return out

# Search over (t_start, duration) as scenario parameters alongside the maneuver parameters.
```

---

### Realism, Validity, and Filtering

A generator that produces physically impossible or absurdly improbable scenarios wastes execution budget and can mislead. Every pipeline should include validity gates.

| Gate | Check | Example |
| --- | --- | --- |
| **Physical feasibility** | Kinematic and dynamic limits satisfied | Actor acceleration ≤ 1.0 g, no teleporting |
| **ODD conformance** | Parameters inside (or intentionally just outside) the ODD | Speed within allowed range |
| **Map/geometry validity** | Actors on drivable surfaces, no interpenetration at initialization | Vehicle not spawned inside a wall |
| **Behavioral plausibility** | Actor behavior resembles human or rule-based norms | Braking profile within human-observed bounds |
| **Avoidability** | A competent agent could have avoided the outcome | Exclude purely unavoidable collisions when testing avoidance (but keep for graceful-degradation tests) |
| **Statistical plausibility** | Likelihood above a threshold under a data-derived prior | Filter by $\log f(\theta)$ |
| **Executability** | Scenario file runs in target simulator without error | OpenSCENARIO validation |
| **Determinism / reproducibility** | Same seed gives same result | Track flaky cases separately |

**Avoidability analysis** is critical for interpreting failures. A common approach: check whether a reference planner (or an idealized "careful and competent" driver model, such as the RSS-based or CC/FSM driver models used in regulation) can avoid the collision. If neither can, the scenario is classified as unavoidable and should not count as a defect of the system under test in an avoidance requirement.

Realism scoring may combine trajectory likelihood under a learned model, kinematic checks, and discriminator networks; thresholds are project-specific.

---

### Coverage and Diversity of Generated Cases

Generated cases need coverage measures so that the set is more than "many similar failures."

- **Parameter-space coverage:** dispersion, discrepancy, or t-wise coverage on parameters.
- **Failure-mode diversity:** cluster failures (for example, by trajectory embedding, root cause, or affected requirement) and require multiple clusters; report number and size of clusters.
- **Boundary coverage:** for each parameter (and pair), fraction of boundary regions tested.
- **Behavior-space coverage (quality-diversity):** define behavior descriptors (for example, ego speed bin × cut-in gap bin × outcome type) and fill the grid.
- **ODD attribute coverage:** which weather/road/lighting/actor combinations were exercised.
- **Requirement/hazard coverage:** every safety requirement and identified hazard has generated edge/corner cases.
- **Novelty measures:** distance of new cases to the existing catalog, so the catalog grows in informative directions.

A simple diversity-aware selection criterion picks a subset $S$ maximizing coverage of the space while preferring low margin:

$$S^{*} = \arg\max_{S \subseteq C,\; |S| \le B} \;\; \sum_{\theta \in S} w(\rho(\theta)) \;+\; \gamma \cdot \text{Div}(S)$$

where $C$ is the candidate pool, $B$ the execution budget, $w$ a decreasing function of the safety margin, $\text{Div}$ a diversity measure (for example, mean pairwise distance), and $\gamma$ a trade-off weight. This is an illustrative formulation rather than a standardized method.

---

### End-to-End Generation Pipeline

```mermaid
flowchart LR
    subgraph Inputs
        ODD[ODD and requirements]
        HAZ[Hazard analysis and fault catalog]
        LOGS[Field and accident data]
        LS[Logical scenarios in catalog]
    end
    ODD --> GEN
    HAZ --> GEN
    LOGS --> GEN
    LS --> GEN
    subgraph GEN[Generation Engines]
        K[Boundary and hazard-driven]
        C[Combinatorial and SMT]
        M[Data mining and anomaly detection]
        S[Search, AST, importance sampling]
        L[Generative models and LLM assist]
    end
    GEN --> V[Validity gates: feasibility, ODD, plausibility, avoidability]
    V --> X[Execution: SIL, HIL, track]
    X --> O[Oracle: metrics, STL robustness, rule checks]
    O --> A[Analysis: failure clustering and root cause]
    A --> CAT[Update scenario catalog and regression suite]
    A --> FIX[Fix defects in system]
    CAT --> GEN
    FIX --> X
```

#### Step-by-Step

1. **Define the search space:** logical scenarios with parameters, ranges, constraints, and ODD limits.
2. **Define the oracle:** pass/fail criteria and a signed margin $\rho$ (metrics, STL, or rules).
3. **Select generation methods** matching the goal: coverage (combinatorial), discovery (search/AST), realism (data/generative), probability estimation (importance sampling), or hazard closure (knowledge-driven).
4. **Generate candidates** and apply validity gates.
5. **Execute** at appropriate test levels; use cheap simulation for breadth and higher-fidelity levels for confirmation.
6. **Evaluate and cluster failures;** perform root-cause analysis (perception, prediction, planning, control, timing, model error).
7. **Confirm on higher fidelity:** replay top failures on HIL or physical tests to rule out simulator artifacts.
8. **Curate:** add confirmed cases to the catalog with provenance, tags, and parameters; promote them to regression tests.
9. **Iterate:** after fixes, re-run and expand the neighborhood (mutations around fixed failures) to check for regressions and fix overfitting.

---

### Worked Example: Pedestrian Crossing with Occlusion

**Goal:** generate edge and corner cases for an urban automated-emergency-braking (AEB) function against a pedestrian emerging from behind a parked vehicle.

**Logical scenario parameters**

| Parameter | Range | Notes |
| --- | --- | --- |
| Ego speed (m/s) | 5 to 14 | ODD urban limit |
| Pedestrian speed (m/s) | 0.8 to 3.5 | Walking to running |
| Lateral offset of occluder (m) | 0.2 to 1.5 | Gap between parked van and lane edge |
| Emergence distance ahead of ego (m) | 8 to 40 | Longitudinal position at emergence |
| Pedestrian height class | {child, adult} | Affects visibility |
| Lighting | {day, dusk, night} | Perception condition |
| Friction | 0.4 to 0.9 | Wet to dry |

**Generation plan**

1. **BVA/hazard-driven:** test each parameter at min/max with others nominal; special focus on AEB activation threshold speed ± 0.5 m/s.
2. **Pairwise coverage** over discretized boundary values to get combinatorial corners (for example, child + night + high speed + low friction).
3. **Search-based:** minimize $\rho(\theta) = \min_t \text{distance}(t) - d_{\text{clear}}$ using NSGA-II with objectives (minimum distance, impact speed) and a novelty term.
4. **Failure boundary mapping:** active learning with a Gaussian-process classifier around discovered failures.
5. **Validity gates:** child pedestrian speed capped by human data; emergence must be physically possible (must not begin inside the van's footprint); include an avoidability check using a reference braking model.
6. **Sensor faults:** cross with camera-latency (0 to 150 ms) and 200 ms lidar dropout.

**Illustrative output summary**

| Item | Value |
| --- | --- |
| Boundary and pairwise cases | 180 |
| Search-based cases generated | 2,000 |
| Cases passing validity gates | 1,420 |
| Failures found | 64 |
| Failure clusters | 4: (a) child + night + low friction; (b) emergence < 12 m at speed > 11 m/s; (c) high pedestrian speed with small occluder offset; (d) camera latency > 100 ms with any dusk/night case |
| Unavoidable (excluded from defect count, kept for degradation tests) | 9 |

These figures are illustrative, not measurements from a real system.

---

### Comparison of Method Families

| Family | Primary Goal | Needs Simulator Feedback | Realism | Scalability | Explainability |
| --- | --- | --- | --- | --- | --- |
| Boundary value / equivalence | Edge cases, requirement checks | No | High (by design) | High | High |
| Hazard-driven (HARA, SOTIF, STPA) | Known hazard coverage | No | High | Low to medium | High |
| Combinatorial / covering arrays | Interaction coverage | No | Depends on constraints | High | High |
| SMT / constraint solving | Targeted feasible corners | No | High if constraints are correct | Medium | High |
| Data mining / anomaly detection | Real rare events | No | Very high | Medium | Medium |
| Search / evolutionary / Bayesian | Failure discovery, boundary | Yes | Medium (needs filters) | Medium | Medium |
| RL / AST | Plausible failure sequences | Yes | Medium to high (plausibility term) | Medium | Low to medium |
| Importance sampling / subset simulation | Failure probability | Yes | High (uses real density) | Medium | Medium |
| Generative models / LLM | Novel realistic variations | Optional | Variable | High | Low |
| Falsification / reachability | Formal boundaries, counterexamples | Yes (falsification) | Model-dependent | Low to medium | High |
| Fault injection | Degraded-mode behavior | Yes | High if from FMEA | Medium | High |

**Selection guidance**

- Early design: hazard-driven plus BVA plus pairwise (cheap, explainable).
- Mature system: add search/AST and mining to find what human analysis missed.
- Safety-case quantification: importance sampling or subset simulation, with a documented exposure model.
- Perception-heavy systems: emphasize data mining, neural rendering, and sensor-degradation testing.
- Learning-enabled components: add adversarial and metamorphic testing plus OOD monitoring.

---

### Limitations, Risks, and Pitfalls

- **Unknown unknowns:** every method generates from a model of what matters; unmodeled factors stay untested. Mining and generative approaches reduce but do not eliminate this.
- **Simulation fidelity and sim-to-real gap:** failures found in simulation may be artifacts, and simulator blind spots hide real failures. Confirm important cases on higher-fidelity or physical tests.
- **Unrealistic or unavoidable cases:** without validity and avoidability gates, results overstate defects.
- **Mode collapse in search:** optimizers converge to one failure; use novelty, niching, or quality-diversity.
- **Overfitting to the generated set:** tuning the system only to fix discovered failures can shift rather than remove weaknesses; hold out an independent validation set generated by a different method.
- **Curse of dimensionality:** search and covering arrays lose power as parameters grow; use dimensionality reduction, sensitivity analysis, or hierarchical decomposition.
- **Fitness landscape issues:** flat, discontinuous, or noisy margins (from nondeterministic simulation) degrade optimizer performance; replicate evaluations and use robust statistics.
- **Metric mismatch:** optimizing TTC alone can generate cases that violate other requirements or ignore rule compliance; use multi-objective or rule-aware oracles.
- **Non-reproducibility:** seed management, simulator determinism, and logging of all generation parameters are required for auditability.
- **Generator validity:** learned generators and LLM-based pipelines need their own verification and provenance records; they should not be accepted as evidence without validation.
- **Statistical misinterpretation:** failure counts from adversarially biased sampling are not failure rates; only properly reweighted estimators (with confidence intervals) support probability claims.
- **Regulatory and standards variation:** acceptable evidence differs by jurisdiction and application (automotive, machinery, aviation); verify against current standards.

---

### Tools and Frameworks (Representative)

| Category | Examples | Notes |
| --- | --- | --- |
| Combinatorial | PICT (Microsoft), NIST ACTS, allpairspy | Constraint support varies |
| Scenario languages | Scenic, ASAM OpenSCENARIO 1.x/2.x DSL | Parameterization and constraints |
| Simulators | CARLA, LGSVL-derived forks, esmini, SUMO, Gazebo/Ignition, Isaac Sim, commercial platforms | Capabilities depend on version |
| Falsification (CPS) | S-TaLiRo, Breach, and related | STL robustness-guided |
| AST / RL | AdaStress and related open-source implementations | Research-grade |
| Search-based | pymoo, DEAP, Optuna, BoTorch | General optimization libraries |
| Anomaly detection | scikit-learn, PyOD | Baselines for log mining |
| SMT | Z3, CVC5 | Constraint-based synthesis |
| Data / labeling | ASAM OpenLABEL, custom scenario-mining pipelines | Scenario tagging and search |
| Robotics testing | ROS 2 with Gazebo, fault-injection frameworks | Domain-specific |

Availability and API details change over time; consult current documentation before adoption.

---

**Conclusion**

Edge and corner case generation converts the vague goal of "test the rare stuff" into a repeatable engineering process. Knowledge-driven and combinatorial methods provide explainable, requirement-linked coverage of boundaries and interactions; data mining brings in the rare events reality has already produced; search, reinforcement-learning, and importance-sampling methods hunt failures and quantify their probability; generative models and language models extend the reachable variety; and formal methods give precise boundaries relative to a model. The value of any generated case depends on validity gates, a well-defined oracle, diversity measures, confirmation at higher fidelity, and disciplined curation into the scenario catalog. No combination of methods proves the absence of unknown failures, so the resulting evidence should be presented with documented assumptions and residual-risk statements.

**Related Topics**

- Scenario catalogs and scenario-based validation
- Operational Design Domain specification and runtime monitoring
- SOTIF triggering-condition analysis
- Criticality metrics (TTC, PET, RSS, Speed and Separation Monitoring)
- Signal Temporal Logic and robustness-guided falsification
- Adaptive stress testing and adversarial agents
- Importance sampling, subset simulation, and rare-event estimation
- Quality-diversity algorithms (MAP-Elites, novelty search)
- Perception corner cases, out-of-distribution detection, and uncertainty estimation
- Neural rendering and sensor simulation for synthetic corner cases
- Simulation credibility and sim-to-real gap analysis
- Fault injection and resilience testing
- Metamorphic testing for learning-enabled components
- LLM-assisted scenario generation and its validation
- Safety case construction with GSN/CAE and UL 4600