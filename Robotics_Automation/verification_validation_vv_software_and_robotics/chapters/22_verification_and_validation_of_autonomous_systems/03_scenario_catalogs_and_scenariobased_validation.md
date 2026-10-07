## Scenario Catalogs and Scenario-Based Validation


### Overview

**Scenario-based validation** is a Verification & Validation (V&V) strategy in which an autonomous system (an automated driving system, a mobile robot, a drone, an agricultural machine, and so on) is evaluated against a structured, curated collection of situations it may encounter in its operational environment. A **scenario catalog** is the organized repository from which those situations are drawn, described, parameterized, and traced to requirements, hazards, and test results.

The motivation is a well-known statistical limit. Demonstrating safety purely by accumulating real-world operating miles is infeasible for rare, high-severity events. A commonly cited analysis (Kalra and Paddock, RAND, 2016) estimated that demonstrating a fatality rate comparable to human drivers with statistical confidence would require on the order of hundreds of millions to billions of miles. Scenario-based validation replaces "drive until confident" with "systematically enumerate, sample, and test the situations that matter, and argue that the enumeration is sufficiently complete."

**Key Points**

- A scenario is a time-ordered description of an ego system, its environment, and other actors, plus the events that unfold.
- A catalog is more than a list: it carries structure (taxonomy), parameters (ranges and distributions), metadata (source, criticality, coverage tags), and traceability (requirements, hazards, test results).
- Scenario-based validation combines **knowledge-driven** (expert, regulation, standards) and **data-driven** (naturalistic driving/operation data, accident databases) scenario sources.
- Coverage arguments (how much of the operational design domain is exercised) are as important as pass/fail results.
- Behavior of specific tools, standards revisions, and thresholds may vary by version and organization; consult the current documents.

---

### Foundational Concepts

#### Terminology Layers

A widely used vocabulary, originating in the German PEGASUS project and refined in later work (Menzel, Bagschik, and Maurer, 2018), distinguishes three abstraction levels. Later standardization (ISO 34502, ASAM OpenSCENARIO/OpenLABEL) builds on similar ideas.

| Level | Description | Typical Representation | Example |
| --- | --- | --- | --- |
| **Functional scenario** | Linguistic, semantic description of entities and relations; no numeric values | Natural language, ontology, tags | "Ego follows a lead vehicle; a third vehicle cuts in from the adjacent lane and brakes" |
| **Logical scenario** | Formal description with **parameter ranges** and optional distributions | Parameter space, OpenSCENARIO with parameter declarations | Cut-in gap $\in [5, 40]$ m, relative speed $\in [-10, 10]$ m/s |
| **Concrete scenario** | Single instance with **specific values** for every parameter; directly executable | Fully instantiated OpenSCENARIO file, simulation config, track test plan | Cut-in gap = 12.5 m, relative speed = -4.0 m/s |

The relationship is one of successive refinement: one functional scenario yields many logical scenarios (variations of structure), each of which yields a (potentially infinite) set of concrete scenarios.

#### Scene, Situation, Scenario, and Event

- **Scene**: a snapshot of the environment (static elements, dynamic elements, and their relations) at one instant.
- **Situation**: a scene plus the relevant context and goals of the ego system, from the ego's point of view; evaluates what is safety-relevant.
- **Scenario**: a temporal sequence of scenes, actions, and events, spanning a time interval.
- **Event**: a state change or trigger within a scenario (for example, "lead vehicle begins braking").

#### Operational Design Domain (ODD)

The **Operational Design Domain** is the set of conditions (road types, speed ranges, weather, lighting, geographic areas, actor types) under which the system is designed to operate. The scenario catalog is always defined relative to an ODD: scenarios outside the ODD test the system's *ODD-exit and minimal-risk-condition behavior*, not its nominal driving behavior.

#### Scenario Categories by Purpose

| Category | Purpose | Typical Source |
| --- | --- | --- |
| **Nominal / normal operation** | Confirm correct behavior under routine conditions | Naturalistic data, requirements |
| **Critical / safety-critical** | Probe behavior near hazard boundaries (near-collisions, high risk metrics) | Accident data, expert analysis, search-based generation |
| **Edge / corner case** | Exercise rare parameter combinations or boundary values | Combinatorial and optimization methods |
| **Regulatory / standard-mandated** | Demonstrate compliance with a specific rule | UN Regulation 157 (ALKS), Euro NCAP, ISO 22733, and so on |
| **Fault-injection / degraded** | Behavior with sensor failure, communication loss, actuator degradation | Hazard analysis (HARA, FMEA), SOTIF |
| **Adversarial / security** | Behavior under adversarial perturbation or spoofing | Threat modeling |

---

### Anatomy of a Scenario Catalog

A scenario catalog is a structured database. A robust design includes the following layers.

**1. Taxonomy / Ontology Layer**

Defines the vocabulary: road network elements, static objects, dynamic actors, environmental conditions, and maneuvers. The **six-layer model** (Scholtes et al., 2021) organizes this as:

1. Road-level (geometry, topology)
2. Traffic infrastructure (signs, signals)
3. Temporary modifications of layers 1 and 2 (construction zones)
4. Movable objects (vehicles, pedestrians, animals)
5. Environment (weather, lighting)
6. Digital information (V2X, map data)

For non-automotive robotics, an analogous decomposition applies (for example, workspace geometry, fixtures, humans, mobile obstacles, lighting, and communication).

**2. Scenario Description Layer**

Stores each scenario at one or more abstraction levels, ideally in a machine-readable format (see the Formats section).

**3. Parameter Space Layer**

For each logical scenario: parameter names, units, ranges, distributions (uniform, empirical, parametric), and constraints between parameters (for example, "time headway must exceed reaction-time floor").

**4. Metadata and Tagging Layer**

- Source (accident DB, naturalistic drive, expert workshop, regulation, generated)
- ODD attributes covered
- Criticality classification and metrics
- Exposure/frequency estimate (if available)
- Associated hazards and safety goals
- Version and provenance

**5. Traceability and Results Layer**

Links each scenario to requirements, hazards, test executions (simulation, HIL, track, road), pass/fail criteria, and evidence artifacts.

```mermaid
flowchart TD
    A[Sources: accident data, naturalistic data, expert knowledge, regulations, hazard analysis] --> B[Functional Scenarios]
    B --> C[Logical Scenarios with parameter ranges]
    C --> D[Concrete Scenarios sampled or optimized]
    D --> E[Execution: SIL, MIL, HIL, proving ground, road]
    E --> F[Evaluation: criteria and metrics]
    F --> G[Coverage and Residual Risk Analysis]
    G -->|gaps found| B
    G --> H[Safety Argument and Release Decision]
    subgraph Catalog
        B
        C
        D
    end
```

---

### Scenario Sources and Acquisition

#### Knowledge-Driven Approaches

Scenarios are derived from human expertise and analysis:

- **Hazard analysis and risk assessment (HARA)**: identify hazardous events, then define scenarios that expose them (ISO 26262).
- **SOTIF analysis (ISO 21448)**: systematically identify triggering conditions and functional insufficiencies that cause hazards without a component fault. This produces "unknown unsafe" to "known unsafe" migration.
- **STPA (System-Theoretic Process Analysis)**: derive unsafe control actions and the scenarios in which they arise.
- **Regulatory and standard scenarios**: for example, UN R157 for Automated Lane Keeping Systems, Euro NCAP AEB/LSS protocols, ISO 34502 (scenario-based safety evaluation framework).
- **Expert workshops and ontology-based generation**: derive scenario combinations from ontology axioms.

**Strengths:** explainable, aligned with requirements, covers rare known hazards.

**Weaknesses:** limited by human imagination, hard to scale, potential blind spots.

#### Data-Driven Approaches

Scenarios are extracted from recorded data:

- **Naturalistic driving or operation data**: fleet logs, test drives, robot telemetry. Scenario extraction identifies segments matching patterns (for example, cut-ins, hard braking, unprotected turns).
- **Accident databases**: GIDAS (Germany), NHTSA CISS/CRSS/FARS (USA), and national police records, providing reconstructed crash scenarios.
- **Infrastructure and drone datasets**: highD, inD, rounD, exiD, and similar datasets provide trajectory data from fixed vantage points.
- **Simulation-derived and "shadow mode" data**: scenarios triggered by disagreement between the system and a human or a reference model.

**Typical data-to-catalog pipeline:**

1. Ingest and time-synchronize sensor and vehicle/robot data.
2. Detect and label scenario segments (rule-based, ML classifier, or query language).
3. Extract parameters (speeds, distances, time-to-collision, and so on).
4. Cluster segments into logical scenarios and estimate parameter distributions.
5. Store with provenance and exposure statistics.

**Strengths:** reflects real-world frequency and diversity, supports exposure estimation.

**Weaknesses:** rare critical events are underrepresented, data bias (location, sensor set, driver population), privacy and licensing constraints.

#### Generative and Search-Based Approaches

- **Combinatorial testing**: pairwise or t-wise coverage of parameter values to cover interactions efficiently.
- **Optimization / search-based testing**: genetic algorithms, Bayesian optimization, or reinforcement learning search the parameter space for failures or minimal-margin cases.
- **Importance sampling and adaptive stress testing (AST)**: bias sampling toward failure regions and correct statistics via importance weights.
- **Learned generative models**: generative models (for example, diffusion or graph-based traffic models) produce realistic variations; realism must be validated separately.
- **Ontology-based generation**: instantiate scenarios by combining ontology elements subject to constraints.

---

### Scenario Description Formats and Tooling

| Format / Standard | Purpose | Notes |
| --- | --- | --- |
| **ASAM OpenSCENARIO (XML, 1.x)** | Describe dynamic content: maneuvers, triggers, actors | Supports parameter declarations and parameter variation sets |
| **ASAM OpenSCENARIO DSL (2.x)** | Domain-specific language for abstract and logical scenarios with constraints | Higher-level, supports composition and coverage declarations |
| **ASAM OpenDRIVE** | Static road network description | Complements OpenSCENARIO |
| **ASAM OpenCRG** | Road surface detail | Used for vehicle dynamics tests |
| **ASAM OpenLABEL** | Annotation and tagging of data and scenarios | Supports catalog tagging and search |
| **ASAM OSI (Open Simulation Interface)** | Interface for sensor and environment data between simulators and models | Enables co-simulation |
| **ISO 34501/34502/34503/34504** | Terminology, scenario-based safety evaluation framework, ODD taxonomy, scenario categorization | Framework references; verify current edition |
| **SOTIF (ISO 21448)** | Process for residual risk from functional insufficiencies | Drives scenario identification |
| **UL 4600** | Safety case standard for autonomous products | Requires argument for scenario completeness |

Common simulation and execution tooling includes CARLA, esmini (an OpenSCENARIO player), SUMO, Gazebo/Ignition, NVIDIA Isaac Sim, and commercial simulators. Capabilities differ by tool and version.

**Example: Logical Scenario in OpenSCENARIO-style Pseudo-XML**

```xml
<OpenSCENARIO>
  <ParameterDeclarations>
    <ParameterDeclaration name="EgoSpeed"      parameterType="double" value="27.8"/>  <!-- m/s -->
    <ParameterDeclaration name="CutInGap"      parameterType="double" value="15.0"/>  <!-- m -->
    <ParameterDeclaration name="CutInRelSpeed" parameterType="double" value="-3.0"/>  <!-- m/s -->
  </ParameterDeclarations>
  <Entities>
    <ScenarioObject name="Ego"/>
    <ScenarioObject name="CutInVehicle"/>
  </Entities>
  <Storyboard>
    <Init>
      <!-- Place ego at EgoSpeed; place CutInVehicle in adjacent lane at CutInGap ahead -->
    </Init>
    <Story name="CutInStory">
      <Act name="CutInAct">
        <ManeuverGroup>
          <Maneuver name="LaneChange">
            <Event name="TriggerCutIn">
              <StartTrigger>
                <!-- Trigger when distance to ego <= CutInGap -->
              </StartTrigger>
              <Action>
                <!-- Lane change to ego lane with duration 3 s -->
              </Action>
            </Event>
          </Maneuver>
        </ManeuverGroup>
      </Act>
    </Story>
  </Storyboard>
</OpenSCENARIO>
```

The parameter declarations are the hook for automated variation: an external tool overrides them to instantiate concrete scenarios from the logical scenario.

---

### Parameter Space Exploration and Sampling

Given a logical scenario with $n$ parameters $\theta = (\theta_1, \dots, \theta_n)$ and a feasible region $\Theta \subseteq \mathbb{R}^n$, the goal is to select a finite set of concrete instances $\{\theta^{(k)}\}$ that provide adequate coverage and reveal failures.

#### Sampling Strategies

| Strategy | Description | Best For | Limitation |
| --- | --- | --- | --- |
| **Grid / full factorial** | All combinations of discretized values | Few parameters | Exponential growth in $n$ (curse of dimensionality) |
| **Random (Monte Carlo)** | Sample from distribution over $\Theta$ | Estimating failure probability | Poor coverage of rare regions |
| **Latin Hypercube Sampling (LHS)** | Stratified sampling in each dimension | Space-filling with few samples | No guarantee on interaction coverage |
| **Sobol / Halton (quasi-random)** | Low-discrepancy sequences | Uniform coverage | Less natural for non-uniform distributions |
| **Combinatorial (pairwise, t-wise)** | Cover all t-tuples of parameter values | Interaction coverage with few tests | Assumes failures involve few parameters |
| **Boundary-value / equivalence classes** | Test at partition edges | Requirement-driven checks | Depends on correct partitioning |
| **Optimization-based (GA, Bayesian)** | Guide sampling toward low safety margin | Finding failures efficiently | May overfit to one failure mode, needs diversity mechanism |
| **Importance sampling** | Sample from proposal distribution $q$, reweight | Estimating rare-event probability | Requires good proposal; weights can have high variance |

#### Rare-Event Probability Estimation

Let $f(\theta)$ be the density of scenario parameters in the real world (estimated from data), and $I(\theta)$ an indicator that is 1 when the system fails in the concrete scenario $\theta$. The failure probability per scenario occurrence is

$$p_f = \int_{\Theta} I(\theta)\, f(\theta)\, d\theta$$

Naive Monte Carlo estimates $p_f$ as $\hat{p}_f = \frac{1}{N}\sum_{k=1}^{N} I(\theta^{(k)})$, but for very small $p_f$ the required $N$ is prohibitive. **Importance sampling** draws from a proposal density $q(\theta)$ concentrated near failures:

$$\hat{p}_f = \frac{1}{N}\sum_{k=1}^{N} I(\theta^{(k)})\,\frac{f(\theta^{(k)})}{q(\theta^{(k)})}, \quad \theta^{(k)} \sim q$$

The estimator is unbiased when $q(\theta) > 0$ wherever $I(\theta) f(\theta) > 0$. Its variance depends strongly on how well $q$ matches $I(\theta) f(\theta)$ [Inference: practical variance reduction is problem-dependent and should be verified empirically].

To convert per-scenario failure probability into a rate per unit exposure, multiply by the scenario occurrence rate $\lambda_s$ (occurrences per hour or per kilometer):

$$\text{Failure rate} \approx \sum_{s \in \mathcal{S}} \lambda_s \, p_{f,s}$$

where $\mathcal{S}$ is the set of scenario classes in the catalog. This decomposition is the basis of many quantitative scenario-based safety arguments, and its validity depends on the catalog being sufficiently complete (see Completeness below).

#### Combinatorial Coverage Example

Suppose a cut-in scenario has three parameters, each discretized:

- Ego speed: {15, 25, 35} m/s
- Cut-in gap: {5, 15, 30} m
- Relative speed: {-8, 0, 8} m/s

Full factorial: $3^3 = 27$ tests. A pairwise (2-wise) covering array can reduce this to 9 tests while ensuring every pair of values across every pair of parameters appears at least once. For larger parameter sets the reduction becomes significant (for example, 10 parameters with 5 values each: $5^{10} \approx 9.8$ million full-factorial versus a few dozen to a few hundred pairwise tests, depending on the algorithm).

**Python example: generating concrete scenarios via LHS and a simple criticality filter**

```python
import numpy as np
from scipy.stats import qmc

# Logical scenario parameter ranges
param_ranges = {
    "ego_speed":     (10.0, 40.0),   # m/s
    "cutin_gap":     (3.0, 40.0),    # m
    "cutin_relspd":  (-10.0, 10.0),  # m/s (cut-in vehicle speed minus ego speed)
}

names = list(param_ranges.keys())
lo = np.array([param_ranges[n][0] for n in names])
hi = np.array([param_ranges[n][1] for n in names])

sampler = qmc.LatinHypercube(d=len(names), seed=42)
unit_samples = sampler.random(n=200)
samples = qmc.scale(unit_samples, lo, hi)

def time_to_collision(ego_speed, gap, rel_speed):
    """TTC = gap / closing_speed if closing, else infinity."""
    closing = -rel_speed  # positive when the cut-in vehicle is slower than ego
    return gap / closing if closing > 1e-6 else np.inf

concrete_scenarios = []
for row in samples:
    scenario = dict(zip(names, row))
    scenario["ttc"] = time_to_collision(
        scenario["ego_speed"], scenario["cutin_gap"], scenario["cutin_relspd"]
    )
    concrete_scenarios.append(scenario)

# Keep scenarios below a criticality threshold for focused testing
critical = [s for s in concrete_scenarios if s["ttc"] < 2.0]
print(f"{len(critical)} of {len(concrete_scenarios)} concrete scenarios have TTC < 2 s")
```

**Output** (illustrative; exact numbers depend on the random seed and library version):



```
41 of 200 concrete scenarios have TTC < 2 s
```

---

### Criticality Metrics and Pass/Fail Criteria

A concrete scenario needs both a **execution outcome** (what happened) and an **evaluation criterion** (what counts as acceptable). Common criticality and safety metrics for automated driving and mobile robotics include:

| Metric | Definition | Notes |
| --- | --- | --- |
| **Time-to-Collision (TTC)** | Time until collision if current velocities are held constant | Undefined when not closing |
| **Time Headway (THW)** | Gap divided by ego speed | Longitudinal following |
| **Post-Encroachment Time (PET)** | Time between one actor leaving and another arriving at a conflict point | Crossing conflicts |
| **Required Deceleration / Deceleration to Safety Time (DST)** | Deceleration needed to avoid collision | Compare to physical or comfort limits |
| **Minimum distance / clearance** | Closest approach between ego and any actor | Also used for robot-human separation |
| **Responsibility-Sensitive Safety (RSS) proper response** | Rule-based safe distance model (Shalev-Shwartz et al., 2017) | Provides formal safe-distance criteria [behavior depends on chosen parameter values] |
| **Speed and Separation Monitoring (SSM) distance** | Protective separation distance in collaborative robots (ISO/TS 15066 concept) | Robotics analogue |
| **Injury severity proxy** | Impact speed, delta-v, or a biomechanical risk model | Post-collision severity |
| **Rule compliance** | Traffic-rule or task-rule violation | May be encoded in temporal logic |

For the RSS minimum safe longitudinal distance between a rear vehicle (ego) and a front vehicle, with response time $\rho$, ego maximum acceleration during response $a_{\max}^{acc}$, ego minimum braking $a_{\min}^{brake}$, and front vehicle maximum braking $a_{\max}^{brake}$:

$$d_{\min} = \left[\, v_r \rho + \tfrac{1}{2} a_{\max}^{acc} \rho^2 + \frac{\left(v_r + \rho\, a_{\max}^{acc}\right)^2}{2\, a_{\min}^{brake}} - \frac{v_f^2}{2\, a_{\max}^{brake}} \right]_+$$

where $v_r$ and $v_f$ are the rear and front vehicle speeds and $[x]_+ = \max(x, 0)$.

#### Temporal-Logic Pass/Fail Specifications

Pass/fail criteria are often formalized in Signal Temporal Logic (STL) so that they can be monitored automatically and yield a quantitative **robustness** value (how far the trace is from violating the property). Example: "Whenever a pedestrian is within 10 m in the ego lane, ego speed must fall below 5 m/s within 2 s":

$$\square\big( (d_{ped} < 10 \wedge \text{inLane}) \Rightarrow \lozenge_{[0,2]}\, (v_{ego} < 5) \big)$$

Robustness-guided falsification tools (for example, S-TaLiRo and Breach in the CPS literature) use this quantitative semantics to drive search toward violations.

---

### Coverage and Completeness Arguments

A central challenge is answering: **"Have we tested enough of the right scenarios?"** No single number resolves this; a safety argument combines several coverage notions.

#### Coverage Dimensions

1. **ODD coverage**: fraction of ODD attribute combinations (road type × weather × lighting × actor types) exercised.
2. **Scenario-class coverage**: fraction of functional scenario categories present in the catalog and executed.
3. **Parameter-space coverage**: how densely each logical scenario's parameter space is sampled (for example, dispersion, discrepancy, or t-wise coverage).
4. **Requirement and hazard coverage**: every safety requirement and identified hazard traces to at least one scenario with evidence.
5. **Criticality coverage**: distribution of executed scenarios across criticality levels, including near-miss and boundary cases.
6. **Sensor and perception condition coverage**: for perception-heavy systems, coverage of conditions that degrade sensing (glare, occlusion, rain, sensor contamination).
7. **Structural / model coverage** (for the system under test): code, decision, or neural-network activation coverage, as a complementary measure [neural coverage metrics have contested validity as safety evidence].

#### Completeness Argument Structure

A typical (partial) safety-argument pattern:

- **Claim:** The residual risk from unencountered scenarios is acceptable.
- **Argument strands:**
  - The ODD is precisely specified and monitored at runtime.
  - The catalog is derived from multiple independent sources (data-driven, knowledge-driven, hazard analysis).
  - A scenario taxonomy demonstrates systematic structure and identifies known gaps.
  - Sampling within each logical scenario meets defined coverage targets.
  - Field monitoring and feedback update the catalog (unknown-unsafe discovery).
  - Statistical evidence bounds residual failure rate given exposure model.
- **Evidence:** test reports, coverage matrices, data provenance records, tool qualification records.

This structure maps naturally onto GSN (Goal Structuring Notation) or CAE (Claims-Arguments-Evidence) and onto UL 4600 expectations. **Completeness is never provable in the absolute sense**; the goal is a defensible, evidence-backed argument with explicitly documented assumptions and residual risks.

#### The Known/Unknown Matrix (SOTIF Perspective)

|  | **Known** | **Unknown** |
| --- | --- | --- |
| **Safe** | Area 1: verified nominal behavior | Area 4: safe by luck / not yet exercised |
| **Unsafe** | Area 2: known hazardous scenarios, must be mitigated | Area 3: unknown hazardous scenarios, must be minimized |

The V&V objective is to shrink Areas 2 and 3 to an acceptable residual level, principally by moving scenarios from Area 3 to Area 2 (discovery) and from Area 2 to Area 1 (mitigation and re-verification).

---

### Scenario-Based Validation Workflow

```mermaid
flowchart LR
    subgraph Define
        ODD[Define ODD and requirements] --> HAZ[Hazard analysis: HARA, SOTIF, STPA]
    end
    subgraph Build
        HAZ --> CAT[Build and extend scenario catalog]
        DATA[Field data and accident data] --> CAT
        REG[Regulations and standards] --> CAT
    end
    subgraph Execute
        CAT --> SEL[Scenario selection and sampling]
        SEL --> SIM[Simulation: MIL, SIL]
        SEL --> HIL[HIL and VIL]
        SEL --> TRK[Proving ground and road tests]
    end
    subgraph Evaluate
        SIM --> EVAL[Evaluate against criteria and metrics]
        HIL --> EVAL
        TRK --> EVAL
        EVAL --> COV[Coverage and residual risk analysis]
    end
    COV -->|gaps or failures| CAT
    COV --> CASE[Safety case and release decision]
    CASE --> FIELD[Field operation and monitoring]
    FIELD --> DATA
```

#### Step-by-Step Description

1. **Define the ODD and safety requirements.** Specify environmental, geographic, and operational limits. Derive safety goals from hazard analysis.
2. **Establish the catalog structure.** Choose taxonomy, description formats (for example, OpenSCENARIO + OpenDRIVE), and metadata schema.
3. **Populate the catalog from multiple sources.** Combine knowledge-driven, data-driven, and generated scenarios. Record provenance.
4. **Define pass/fail criteria per scenario.** Use metrics and, where possible, formal specifications.
5. **Select and sample scenarios.** Prioritize by risk (severity × exposure × controllability), then sample parameter spaces with a documented strategy.
6. **Execute across test levels.** Use a **test-level allocation** strategy: massive simulation for breadth, HIL for real ECUs and timing, proving ground for physical validation and simulator credibility, public road for representative long-tail exposure.
7. **Evaluate and analyze.** Compute metrics, detect failures, perform root-cause analysis on failed scenarios, and feed insights back to design.
8. **Assess coverage and residual risk.** Update coverage matrices; identify gaps.
9. **Assemble and maintain the safety argument.** Link evidence to claims; re-run affected scenarios upon software or ODD changes (regression).
10. **Monitor in the field.** Feed disengagements, near-misses, and novel situations back into the catalog.

---

### Test Level Allocation and Simulation Credibility

Different execution environments trade fidelity, cost, and throughput.

| Level | Description | Strength | Weakness |
| --- | --- | --- | --- |
| **MIL (Model-in-the-Loop)** | Controller model with plant model | Very fast, early | Low fidelity to deployed code |
| **SIL (Software-in-the-Loop)** | Compiled production software in simulation | Scalable, code-accurate | Timing and hardware effects missing |
| **HIL (Hardware-in-the-Loop)** | Real ECU with simulated environment | Realistic timing, I/O | Limited throughput, cost |
| **VIL / Vehicle-in-the-Loop** | Real vehicle with virtual actors | Real dynamics with safe virtual hazards | Complex setup |
| **Proving ground** | Physical test track with targets/dummies | Physical realism | Costly, limited scenario variety |
| **Public road** | Real traffic | True exposure | Uncontrolled, rare events seldom occur |

**Simulation credibility** is a core issue: results are only as trustworthy as the simulation models. Credibility activities include:

- **Verification of the simulator** (implementation correct against its specification).
- **Validation of the simulator** against physical measurements (sensor models, vehicle dynamics, actor behavior).
- **Scenario replay comparison**: replay real-world logged scenarios in simulation and compare outputs to real outcomes.
- **Uncertainty quantification** on model parameters.
- **Tool qualification** consistent with applicable functional-safety standards.
- **Sim-to-real gap analysis** for perception (synthetic sensor data can differ systematically from real data).

A common credibility metric is the divergence between simulated and real distributions of an output metric (for example, distance traveled, TTC, sensor detection range), assessed with statistical distances or hypothesis tests. Acceptance thresholds are project-specific.

---

### Application to Robotics and Non-Automotive Autonomy

The scenario-based paradigm generalizes beyond road vehicles:

- **Industrial and collaborative robots:** scenarios describe human approach paths, tool payloads, workcell layouts, and fault conditions. Criteria derive from separation distances and force/pressure limits (ISO 10218, ISO/TS 15066 concepts).
- **Mobile robots and AMRs (warehouse, hospital):** scenarios cover narrow aisles, crossing pedestrians, elevator interaction, dynamic obstacles, and localization loss.
- **UAV / drones:** scenarios cover airspace conflicts, GPS denial, wind gusts, geofence violations, and communication loss (referencing frameworks such as JARUS SORA for risk assessment).
- **Agricultural, mining, and construction machines:** scenarios emphasize terrain, dust, occlusion, and human-in-workspace events.
- **Marine and rail autonomy:** COLREG-based encounter scenarios (maritime) and signaling/obstacle scenarios (rail).

The taxonomy and criticality metrics change with the domain, but the workflow (ODD → catalog → sampling → execution → evaluation → coverage → safety case) is preserved.

**Example: Robot Catalog Entry (YAML)**

```yaml
scenario_id: HRC-SSM-0042
level: logical
title: Human approaches mobile manipulator during arm motion
odd:
  environment: indoor_factory
  lighting: [normal, low]
  floor: [dry, oily]
source: hazard_analysis/HARA-Robot-v3
hazards: [H-07_collision_with_human, H-11_pinch_point]
requirements: [SR-112, SR-118]
parameters:
  human_approach_speed_mps: {range: [0.3, 2.0], dist: empirical/hrc_lab_2025}
  approach_angle_deg:      {range: [0, 360], dist: uniform}
  arm_payload_kg:          {range: [0, 12], dist: uniform}
  sensor_dropout_ms:       {range: [0, 300], dist: log_uniform}
criteria:
  - id: C1
    spec: "min_separation_m >= protective_separation_distance(t)"
  - id: C2
    spec: "contact_force_N <= 140"   # value illustrative; use the applicable limit
tags: [SSM, degraded_sensing, human_in_workspace]
test_levels: [SIL, HIL, physical_cell]
```

---

### Scenario Catalog Management

#### Version Control and Traceability

- Treat the catalog as a versioned artifact (Git or database with immutable history). Each scenario has a stable ID, a version, and a change log.
- Maintain bidirectional trace links: requirement ↔ hazard ↔ scenario ↔ test execution ↔ result.
- Freeze a **baseline** for each release candidate so that safety-case evidence references an immutable snapshot.

#### Deduplication and Clustering

Large data-driven catalogs contain near-duplicates. Approaches include:

- **Distance metrics** on parameter vectors or trajectories (for example, dynamic time warping, Fréchet distance).
- **Clustering** (k-means, DBSCAN, hierarchical) to group similar concrete scenarios into logical scenarios.
- **Representative selection** (medoids or coverage-maximizing subsets) for cost-limited execution.

#### Prioritization

Prioritize scenarios using a risk-based score, for example:

$$\text{Priority}(s) = \text{Severity}(s) \times \text{Exposure}(s) \times \big(1 - \text{Controllability}(s)\big) + \text{NoveltyBonus}(s)$$

This is an illustrative heuristic rather than a standardized formula; weighting schemes vary by organization.

#### Regression Strategy

Whenever software, models, or the ODD change:

1. Re-run all safety-relevant and previously failing scenarios (regression suite).
2. Re-run a sampled subset of the remainder based on change impact analysis.
3. Track flaky (non-deterministic) scenarios separately; investigate sources of nondeterminism (scheduling, random seeds, sensor noise).

---

### Practical Example: End-to-End Cut-In Validation

**Goal:** Validate a highway-assist lane-keeping and following function against cut-in maneuvers within an ODD of dry highways, 60 to 130 km/h.

**Step 1: Functional scenario.** "A vehicle in an adjacent lane changes into the ego lane ahead of the ego vehicle, which is following another vehicle or driving freely."

**Step 2: Logical scenario parameters.**

| Parameter | Range | Distribution Source |
| --- | --- | --- |
| Ego speed | 16.7 to 36.1 m/s | Naturalistic highway data |
| Cut-in longitudinal gap | 3 to 60 m | Naturalistic cut-in extraction |
| Relative speed at cut-in | -10 to +10 m/s | Naturalistic cut-in extraction |
| Lane-change duration | 1.5 to 6 s | Naturalistic cut-in extraction |
| Friction coefficient | 0.7 to 1.0 | ODD specification |

**Step 3: Criteria.** No collision; minimum TTC ≥ 1.5 s at all times after cut-in completion, or a documented emergency-braking response; deceleration within specified comfort/emergency limits.

**Step 4: Sampling.** Use LHS with 5,000 samples plus boundary-value tests plus optimization-based search for minimum TTC near the failure boundary.

**Step 5: Execution.** Run SIL at scale; select a subset (for example, the 50 most critical plus 20 random) for HIL; run about 10 representative cases on the proving ground for simulator credibility validation.

**Step 6: Evaluate.** Compute pass rate, minimum-TTC distribution, and failure clusters; root-cause failures (for example, late object confirmation in the tracker at short gaps).

**Step 7: Coverage assessment.** Report parameter-space coverage, ODD coverage, requirement coverage; estimate failure probability with confidence intervals (importance sampling for the tail).

**Step 8: Feedback.** Fix tracker latency; re-run regression; update catalog with a new logical scenario "cut-in with partial occlusion."

**Output (illustrative summary table):**

| Metric | Value |
| --- | --- |
| Concrete scenarios executed (SIL) | 5,000 |
| Failures | 37 (0.74%) |
| Failure clusters | 3 (short gap < 8 m and negative relative speed; low friction; long lane-change duration with late detection) |
| Minimum TTC observed among passes | 1.52 s |
| Post-fix failures on re-run | 2 |

The numbers are illustrative and do not represent measurements from a real system.

---

### Challenges and Limitations

- **Completeness and the "unknown unknowns" problem.** No catalog can be proven complete; residual risk from unmodeled scenarios remains.
- **Exposure estimation bias.** Data-derived frequencies reflect the data collection context and may not transfer across regions or fleets.
- **Curse of dimensionality.** Realistic scenarios have many interacting parameters; exhaustive sampling is impossible, and interaction effects can hide failures.
- **Realism of generated scenarios.** Search and generative methods can produce physically or behaviorally implausible scenarios that waste effort or mislead conclusions; a realism filter is needed.
- **Behavior modeling of other actors.** Scripted actors are limited; reactive or learned actor models introduce their own validity questions.
- **Simulation fidelity and sim-to-real gap,** especially for perception and contact-rich robotics.
- **Non-determinism and reproducibility** in distributed simulation, ML components, and real-world tests.
- **Oracle problem.** Defining "correct" behavior in ambiguous social situations (yielding, negotiation) is not always reducible to a crisp criterion.
- **Catalog maintenance cost.** Evolving ODDs, software, and standards require continuous curation.
- **Regulatory divergence.** Requirements and accepted evidence differ across jurisdictions and change over time; verify against current regulation.

**Common Pitfalls**

1. Treating a large scenario count as evidence of coverage without a coverage measure.
2. Using only nominal or only accident-derived scenarios (both are needed).
3. Failing to validate the simulator against physical data.
4. Ignoring parameter dependencies (sampling impossible combinations).
5. Not versioning the catalog, breaking traceability of evidence.
6. Optimizing the system to pass the catalog (overfitting), without holding out unseen scenarios for independent validation.

**Mitigations:** hold-out scenario sets for independent assessment, multi-source catalog construction, periodic third-party review, field monitoring, and explicit documentation of assumptions.

---

### Illustration: Scenario Abstraction and Refinement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Scenario Abstraction Levels (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Scenario Abstraction Levels (svg_diagram)</text>
<rect x="40" y="50" width="680" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="60" y="76" font-weight="bold">Functional scenario</text>
<text x="60" y="98">"Adjacent vehicle cuts in ahead of ego" (no numbers)</text>
<line x1="380" y1="120" x2="380" y2="160" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="392" y="145">add parameters + ranges</text>
<rect x="40" y="160" width="680" height="70" rx="8" fill="#eaf7ea" stroke="#2f855a" />
<text x="60" y="186" font-weight="bold">Logical scenario</text>
<text x="60" y="208">gap in [3, 60] m, relative speed in [-10, 10] m/s, duration in [1.5, 6] s</text>
<line x1="380" y1="230" x2="380" y2="270" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="392" y="255">sample / optimize values</text>
<rect x="40" y="270" width="680" height="70" rx="8" fill="#fdf1e3" stroke="#c05621" />
<text x="60" y="296" font-weight="bold">Concrete scenarios</text>
<text x="60" y="318">gap = 12.5 m, relative speed = -4.0 m/s, duration = 3.2 s (executable test case)</text>
</svg>

---

### Standards and References Landscape

| Reference | Relevance |
| --- | --- |
| ISO 26262 | Functional safety (hazard analysis, ASIL) |
| ISO 21448 (SOTIF) | Safety of the intended functionality, scenario identification |
| ISO 34501 to 34504 | Scenario terminology, evaluation framework, ODD taxonomy, categorization [verify current publication status] |
| UL 4600 | Safety case for autonomous products |
| ASAM OpenSCENARIO / OpenDRIVE / OpenLABEL / OSI | Scenario and environment interchange |
| UN Regulation No. 157 | ALKS, includes scenario-based performance requirements |
| PEGASUS / SET Level / VVM (German projects) | Method and toolchain development for scenario-based validation |
| ISO 10218, ISO/TS 15066 | Industrial and collaborative robot safety |
| JARUS SORA | Operational risk assessment for UAS |

Standards are revised periodically; confirm edition numbers and normative content before citing them in a safety case.

---

**Conclusion**

Scenario catalogs turn the open-ended question "is the autonomous system safe?" into a structured, traceable, and auditable engineering process. Their value lies in the combination of a well-defined ODD, multi-source scenario acquisition, layered abstraction (functional, logical, concrete), disciplined sampling, credible execution across test levels, explicit criteria, and a coverage-based residual-risk argument. Scenario-based validation cannot prove absence of failure, but it provides the systematic evidence, feedback loops, and documented assumptions needed for a defensible safety case.

**Related Topics**

- Operational Design Domain (ODD) specification and runtime monitoring
- SOTIF triggering-condition analysis and known/unknown hazard migration
- ASAM OpenSCENARIO 2.x DSL and constraint-based scenario authoring
- Criticality metrics (TTC, PET, RSS, SSM) and formal safety envelopes
- Signal Temporal Logic monitoring and falsification tools
- Importance sampling and adaptive stress testing for rare events
- Simulation credibility assessment and sim-to-real gap analysis
- Coverage criteria for ODD, parameter space, and neural networks
- Safety case construction with GSN/CAE and UL 4600
- Field monitoring, shadow mode, and catalog feedback loops
- Scenario-based testing for collaborative robots, AMRs, and UAVs