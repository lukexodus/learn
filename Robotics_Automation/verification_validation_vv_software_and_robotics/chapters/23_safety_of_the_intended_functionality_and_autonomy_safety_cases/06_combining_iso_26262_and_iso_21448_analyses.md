## Combining ISO 26262 and ISO 21448 Analyses


### Introduction and Purpose

**ISO 26262** (Road vehicles: Functional safety) addresses the absence of unreasonable risk due to hazards caused by **malfunctioning behavior of electrical and/or electronic (E/E) systems**, including random hardware faults and systematic faults (hardware and software). **ISO 21448** (Road vehicles: Safety of the intended functionality, SOTIF) addresses the absence of unreasonable risk due to hazards resulting from **functional insufficiencies of the intended functionality or from reasonably foreseeable misuse**, in systems that behave exactly as designed.

Modern automated driving systems (ADS), advanced driver assistance systems (ADAS), and safety-critical robotic systems are exposed to both classes of hazard simultaneously. A camera-based emergency braking function can fail because a microcontroller suffers a bit flip (an ISO 26262 concern), or because the detector fails to recognize a pedestrian in low-contrast lighting (an ISO 21448 concern). The two standards are explicitly designed to be complementary: ISO 21448 states that it applies where ISO 26262 does not, and the two together cover the space of E/E-related hazards.

Combining the analyses means building a single, coherent safety argument in which hazard identification, requirements derivation, verification, validation, and safety case evidence are coordinated across both standards, without duplicated effort, contradictory requirements, or gaps at the boundary.

**Key Points**

- The boundary between the standards is defined by *cause*: fault-induced malfunction belongs to ISO 26262; insufficiency of a fault-free system belongs to ISO 21448.
- The standards share a common front end (item definition, hazard analysis and risk assessment concepts) and diverge in their treatment of causes and validation strategy.
- A hazardous event often has contributions from both categories, so analyses must be linked and traced, not run in isolated silos.
- The combined output is one integrated safety case and one integrated set of requirements, with each requirement tagged by its origin and its verification method.
- Behavior may vary by organization, product domain, and edition of each standard; the process described here is a synthesis of standard guidance and common industry practice, not a single normative procedure.

---

### Scope Comparison of the Two Standards

| Aspect | ISO 26262 | ISO 21448 |
| --- | --- | --- |
| Cause of hazard | Faults and failures of E/E elements | Functional insufficiency, misuse |
| System assumed | Behaves incorrectly due to fault | Behaves as specified; specification or performance inadequate |
| Typical examples | Register corruption, stuck sensor, software defect, timing violation | Missed pedestrian in glare, radar ghost target, ML misclassification, driver over-reliance |
| Risk classification | ASIL (A to D), QM | No ASIL; acceptance criteria per risk targets, validation targets |
| Central concept | Safety goal, ASIL decomposition, safety mechanisms | Triggering condition, scenario areas (known/unknown, hazardous/non-hazardous), validation target |
| Verification emphasis | Fault injection, coverage metrics (SPFM, LFM, PMHF), structural coverage | Scenario-based testing, statistical validation, robustness testing |
| Evidence style | Process compliance plus quantitative hardware metrics | Residual-risk argument backed by exposure and discovery effort |
| Primary lifecycle focus | Development and production | Development, validation, and post-release field monitoring |

Neither standard alone is sufficient for a vehicle-level or robot-level safety claim. Related standards may also participate in the same argument, including ISO 34502 (scenario-based safety evaluation), UL 4600 (safety case for autonomous products), and ISO/PAS 8800 (safety and artificial intelligence in road vehicles) [Unverified: confirm current edition status and clause structure against the standards bodies].

---

### Conceptual Boundary and the Cause Taxonomy

#### Cause-Based Classification

A useful classification for deciding which analysis applies is based on the causal chain that leads from a root cause to a hazardous behavior.

```mermaid
flowchart TD
    A[Hazardous Vehicle/Robot Behavior] --> B{Root Cause Category}
    B --> C[Random Hardware Fault]
    B --> D[Systematic Fault: HW or SW Defect]
    B --> E[Functional Insufficiency of Specification or Performance]
    B --> F[Reasonably Foreseeable Misuse]
    B --> G[Malicious Attack / Security Breach]
    C --> H[ISO 26262]
    D --> H
    E --> I[ISO 21448]
    F --> I
    G --> J[ISO/SAE 21434 and Security Processes]
```

Some causes lie on boundaries, and teams must take explicit decisions:

- **Software requirement incorrectness**: If a requirement is wrong because it was mis-specified relative to the intended behavior (a specification error), it may be a systematic fault under ISO 26262. If the requirement is implemented correctly but the *intended function itself* is insufficient in some scenarios (for example, a radar-based control law assumes that an object never has zero radar cross-section), it is a SOTIF insufficiency.
- **ML component errors**: A trained neural network producing a wrong prediction is generally treated as a functional insufficiency (ISO 21448), since the network executes exactly as trained. A defect in the runtime inference engine, or corruption of model weights in memory, is a fault (ISO 26262).
- **Sensor degradation**: A failing LiDAR laser diode is a hardware fault. A LiDAR that works nominally but is attenuated by fog is a performance limitation (SOTIF).
- **Timing effects**: A missed deadline due to a scheduling bug is systematic (ISO 26262). A perception latency budget that is inadequate for a high-speed scenario is a SOTIF specification insufficiency.

**Key Points**

- Make boundary decisions explicit and document them in a **cause-allocation record** (or scoping table) so that safety managers can defend the allocation to assessors.
- When in doubt, analyze the cause under both standards and record the rationale for the final allocation. Over-coverage at the boundary is preferable to a gap.

---

### Integrated Lifecycle Overview

The two standards interact throughout the lifecycle. A combined process aligns the major phases.

```mermaid
flowchart TD
    A[Item Definition and ODD] --> B[Combined Hazard Identification]
    B --> C[HARA: ASIL for Malfunctions]
    B --> D[SOTIF Hazard and Triggering Condition Analysis]
    C --> E[Safety Goals and FSC]
    D --> F[SOTIF Functional Modifications and Acceptance Criteria]
    E --> G[Technical Safety Concept]
    F --> G
    G --> H[HW/SW Development per ISO 26262]
    G --> I[Perception/Planning Design Refinement per ISO 21448]
    H --> J[ISO 26262 Verification and Validation]
    I --> K[SOTIF Verification and Validation]
    J --> L[Integrated Safety Case]
    K --> L
    L --> M[Release and Field Monitoring]
    M --> B
```

#### Phase Alignment

| Lifecycle Phase | ISO 26262 Activity | ISO 21448 Activity | Combined Action |
| --- | --- | --- | --- |
| Item definition | Item boundary, assumptions | Function description, ODD, foreseeable misuse | Single item definition, extended with ODD and misuse cases |
| Hazard analysis | HARA (S, E, C, ASIL) | Hazard identification from insufficiencies, triggering conditions | Shared hazard list; per-hazard cause tagging |
| Concept | Functional and technical safety concept | Function modification, restriction, sensor redundancy, monitoring | Single architecture with both safety mechanisms and insufficiency mitigations |
| Development | Requirements, design, unit tests | Design refinements for identified insufficiencies | Unified requirement management with origin tags |
| Verification | Fault injection, coverage, integration test | Known-scenario verification, robustness, ablation | Coordinated test plans; reuse infrastructure |
| Validation | Vehicle-level safety validation | Statistical validation of unknown scenarios | Joint validation plan and shared release criteria |
| Production and operation | Production, service, decommissioning | Field monitoring, triggering condition registry | Shared field-data pipeline and change management |

---

### Step 1: Shared Item Definition and Assumptions

A common item definition avoids inconsistent baselines. The item definition should include:

- **Function description**: Intended functionality, performance targets (for example, target detection range, response time).
- **ODD**: Road types, speed range, weather, lighting, geographic constraints, actors present. Required as a foundation for SOTIF, and valuable as scoping context for ISO 26262 operational situations.
- **System architecture and interfaces**: Sensors, compute, actuators, communication, and external dependencies.
- **Foreseeable misuse**: Driver over-reliance, misuse outside the ODD, non-standard accessories (roof racks obscuring sensors), user modification.
- **Operational situations and modes**: Startup, normal operation, degraded operation, minimal risk condition, shutdown.
- **Assumptions and dependencies**: Environmental assumptions, availability of external maps, connectivity.

The ISO 26262 concept of **Operational Situation** in the HARA and the ISO 21448 concept of **Scenario** overlap. A pragmatic approach is to maintain one scenario/situation library, with parameters annotated for both exposure (probability estimate for E classification) and triggering conditions (SOTIF relevance).

---

### Step 2: Combined Hazard Identification and Risk Assessment

#### Traditional HARA (ISO 26262)

The Hazard Analysis and Risk Assessment classifies each hazardous event by:

- **Severity (S)**: S0 to S3
- **Exposure (E)**: E0 to E4
- **Controllability (C)**: C0 to C3

The ASIL is determined from S, E, and C via the standard's classification table. It drives the rigor of development and the required safety mechanisms.

#### SOTIF Hazard Analysis (ISO 21448)

SOTIF does not assign ASILs. Instead, it defines:

- Identification of **hazardous behaviors** caused by insufficiencies, independent of E/E faults.
- Assessment of **risk** and definition of **acceptance criteria** and **validation targets**.
- Identification of **triggering conditions** for each functional insufficiency.

#### Integrated Approach

An effective combined analysis begins with the hazardous behavior list and then splits by cause:

| Hazardous Behavior | Fault-Induced Cause (26262) | Insufficiency-Induced Cause (21448) |
| --- | --- | --- |
| Unintended emergency braking | ECU bit flip corrupts decision variable | Radar ghost object from multipath under overpass |
| Failure to brake for pedestrian | Camera interface stuck-at-last-frame | Detector misses pedestrian at dusk with low contrast |
| Unintended lane departure | Steering actuator drive fault | Lane model misestimates under faded markings |
| Uncontrolled acceleration | Software race condition sets torque request | Speed limit sign misclassification |

For each row:

1. Determine whether the *same hazardous event* is being considered for both analyses. If yes, the severity and controllability rationale can be shared.
2. Compute ASIL for the fault-induced cause path via the standard HARA.
3. For the insufficiency-induced cause path, define risk acceptance and validation targets using SOTIF logic.
4. Record cross-references between the two analyses in a traceability matrix.

**Example**

Consider an Autonomous Emergency Braking (AEB) function. HARA identifies *unintended AEB activation at highway speed* as a hazardous event with severity S3 (rear-end collision), exposure E4 (highway driving is frequent), and controllability C2 or C3 depending on driver reaction assumptions. The resulting ASIL is high, for example ASIL C or D depending on the classification. ISO 26262 requirements then address random hardware failures, software integrity, and safe state handling for spurious braking commands caused by faults.

The SOTIF analysis treats the *same event* from an insufficiency perspective. Radar returns from a guardrail or a metal overpass may create ghost targets that trigger AEB. Triggering conditions are catalogued (geometry, speed, radar frequency, elevation). The mitigation is not an ASIL requirement. It may be a fusion rule requiring camera confirmation above certain speeds, a radar elevation filter, and validation targets on false-positive rate per kilometer within the ODD.

---

### Step 3: Requirements Derivation and Traceability

#### Requirement Categories

A combined requirement set contains categories that must be tagged and managed:

- **Functional safety requirements (FSR)** and **technical safety requirements (TSR)** derived from ASIL-rated safety goals.
- **SOTIF requirements**: performance limits (detection range, latency), ODD restrictions, sensor redundancy, uncertainty handling, degradation strategies, driver information requirements.
- **Shared requirements** that satisfy both aspects (for example, a plausibility monitor that detects both a stuck sensor fault and an abnormal detection pattern caused by dirt on a lens).

#### Requirement Attribute Schema

Each requirement in the management tool should carry attributes that make the origin clear:

| Attribute | Purpose | Example Values |
| --- | --- | --- |
| ID | Unique identifier | REQ-PER-0123 |
| Origin standard | Traceability | ISO26262, ISO21448, BOTH |
| Origin analysis item | Link | HARA-EV-014, TC-CAM-008 |
| ASIL / SOTIF class | Rigor | ASIL B(D), SOTIF-Validation |
| Allocated element | Architecture | Fusion Module, Camera ECU |
| Verification method | Test plan | Fault injection, scenario simulation, statistical test |
| Status | Lifecycle | Draft, Approved, Verified |

**Example (Requirement Pair Derived from Both Analyses)**

- **REQ-TSR-201 (ISO 26262, ASIL C)**: The fusion ECU shall detect a stuck-at fault on the front camera video interface within 50 ms and transition to a degraded mode.
- **REQ-SOTIF-114 (ISO 21448)**: The perception subsystem shall detect pedestrians of height ≥ 1.0 m at distances up to 60 m in illumination above 5 lux with recall ≥ target value at a specified confidence level.
- **REQ-SHARED-078 (BOTH)**: The sensor health monitor shall detect camera blockage or gross image degradation (from fault or contamination) within 2 s and trigger a speed limitation of the vehicle.

The shared requirement is the ideal result of an integrated analysis: a single design element covers a fault-based cause and an insufficiency-based cause, and one verification set can provide evidence for both.

---

### Step 4: Combined Safety Architecture

#### Architectural Patterns

An architecture that meets both standards commonly includes layers:

1. **Redundant and diverse sensing** (SOTIF): Different physical principles reduce shared triggering conditions.
2. **Independent monitoring channels** (ISO 26262): Safety mechanisms with freedom-from-interference and sufficient diagnostic coverage.
3. **Plausibility and cross-check logic** (both): Compare perception outputs across channels and against physical constraints.
4. **Uncertainty-aware decision-making** (SOTIF): Behavior adaptation as confidence changes.
5. **Safe state / minimal risk maneuver** (both): Transition after either a detected fault or a detected violation of the validated operational envelope.
6. **Operational envelope monitor** (SOTIF): Detects that current conditions are outside the validated ODD or scenario coverage.

```mermaid
flowchart LR
    S1[Camera] --> P1[Perception Channel A: ML]
    S2[Radar] --> P2[Perception Channel B: Classical]
    S3[LiDAR] --> P3[Perception Channel C]
    P1 --> F[Fusion and Plausibility]
    P2 --> F
    P3 --> F
    F --> U[Uncertainty and ODD Monitor]
    F --> D[Decision and Planning]
    U --> D
    D --> A[Actuation Command]
    H[Safety Monitor: ASIL-Rated Watchdog and Diagnostics] --> A
    H -. monitors .-> F
    H -. monitors .-> D
    U --> M[Minimal Risk Maneuver Trigger]
    H --> M
    M --> A
```

#### Freedom From Interference and Mixed Criticality

When ASIL-rated safety mechanisms coexist with QM-rated or ML-based perception on the same compute platform, ISO 26262 requires evidence of freedom from interference (memory, timing, and communication). The perception stack containing ML components is often treated as QM(x) or a lower ASIL with the safety mechanisms wrapped around it (for example, a monitor implementing a physical plausibility rule). The SOTIF argument then covers the *intended function performance* of the perception stack, while the ISO 26262 argument covers the integrity of the monitors and the platform.

**Key Points**

- ASIL decomposition (for example, ASIL D into ASIL B(D) + ASIL B(D)) is an ISO 26262 technique. It requires independent elements and is not a substitute for SOTIF validation of the intended function.
- A safety monitor that is itself insufficient (for example, a plausibility check that flags healthy data as faulty, or fails to detect subtle degradation) introduces a SOTIF concern for the monitor. Analyze both.

---

### Step 5: Joint Analysis Techniques

Several techniques can serve both standards, provided that they are extended to cover both cause types.

#### FMEA and FTA Extended for Insufficiencies

- **FMEA**: Traditional FMEA lists failure modes of components. An extended FMEA adds *insufficiency modes* for each function, such as "detector false negative due to low contrast." The effect column feeds the same hazardous behavior list.
- **FTA**: A fault tree for a hazardous event can include OR-gates with branches for hardware faults, software faults, and insufficiency causes. Insufficiency branches typically lack a numerical failure rate and are handled through validation targets and argument-based evidence rather than probability numbers [Inference: some organizations assign conservative probabilistic budgets to these branches, but this is not universally accepted].

**Example (Fault Tree Fragment)**

```plaintext
Top Event: Vehicle fails to brake for pedestrian ahead
├── OR: Perception does not report pedestrian
│    ├── OR: Fault-induced
│    │    ├── Camera interface stuck-at-last-frame (HW/SW fault)
│    │    ├── Detector process crashed (SW fault)
│    │    └── Corrupted model weights in memory (HW fault, ISO 26262)
│    └── OR: Insufficiency-induced
│         ├── Pedestrian low contrast at dusk (triggering condition TC-CAM-003)
│         ├── Pedestrian partially occluded by parked vehicle (TC-SCN-011)
│         └── Out-of-distribution clothing pattern (TC-ML-021)
├── OR: Planner does not command braking
│    └── ...
└── OR: Brake actuator fails to execute command
     └── ...
```

#### STPA as a Unifying Method

**System-Theoretic Process Analysis (STPA)** starts from unsafe control actions (UCAs) and identifies causal scenarios, without presupposing whether the cause is a fault or an insufficiency. This makes it well suited to combined analysis:

1. Define losses and system-level hazards.
2. Model the control structure (controller, actuators, sensors, controlled process, environment).
3. Identify UCAs (not provided, provided, wrong timing, wrong duration).
4. Identify loss scenarios, including those caused by component failures, inadequate control algorithms, inadequate process model (perception errors), and inadequate feedback.
5. Classify each loss scenario by cause category and route it to ISO 26262 or ISO 21448 treatment.

STPA is often used at the concept stage to seed both the HARA and the SOTIF triggering condition catalog.

#### Dependent Failure and Common Cause Analysis

ISO 26262 requires dependent failure analysis (DFA) to justify independence between redundant elements. SOTIF expands the notion of *common cause* to include shared triggering conditions:

- Two sensors may be physically independent (no shared hardware) but both fail in dense fog.
- Two ML models may run on separate processors but share the same training data bias.

A combined DFA should include a **triggering-condition dependence matrix** alongside the usual cascading, common-cause, and coupling failure analyses.

| Element Pair | Shared Hardware | Shared Software/Data | Shared Triggering Conditions | Independence Argument |
| --- | --- | --- | --- | --- |
| Camera / Radar | None | Fusion algorithm | Low (different physics) | Strong |
| Camera A / Camera B | Power rail | Same model weights | High (glare, dirt, low light) | Weak |
| LiDAR / Camera | None | Calibration file | Fog (both degraded) | Partial |

*(Illustrative.)*

---

### Step 6: Combined Verification and Validation

#### Test Planning

A combined V&V plan avoids duplicated infrastructure and clarifies which test provides evidence for which claim.

| Test Type | ISO 26262 Evidence | ISO 21448 Evidence |
| --- | --- | --- |
| Unit and integration tests | Structural coverage, requirement-based testing | Algorithm behavior in known scenarios |
| Fault injection (HIL/SIL) | Safety mechanism effectiveness, fault reaction time | Consequence assessment for sensor fault vs. performance-limit cases |
| Scenario-based simulation | Vehicle-level behavior under fault-injected scenarios | Coverage of known triggering conditions and unknown scenario discovery |
| Proving ground tests | Actuator and safe state behavior | Sensor performance under controlled triggering conditions |
| Field tests / FOT | Long-term reliability data | Exposure for statistical validation, discovery of unknown scenarios |
| Robustness testing | Some overlap in noise injection | Perturbations, OOD inputs, sensor degradation |

#### Fault Injection and Insufficiency Injection

A key technique for combined analysis is running the same test harness with two classes of perturbation:

- **Fault injection**: Bit flips, stuck signals, frame drops, message delays, power glitches.
- **Insufficiency injection**: Weather models, sensor noise scaling, adversarial patches, contrast reduction, lens dirt overlays, calibration offsets within tolerance.

The system response is compared to the safety requirements in both cases. Any hazardous behavior must be traced to a safety goal violation (fault-induced) or a SOTIF acceptance criterion violation (insufficiency-induced).

**Example (Combined Injection Harness)**

```python
from dataclasses import dataclass
from typing import Callable, List

@dataclass
class Perturbation:
    name: str
    category: str   # "FAULT" or "INSUFFICIENCY"
    apply: Callable  # modifies sensor stream or system state

def run_campaign(system, scenarios, perturbations: List[Perturbation], oracle):
    results = []
    for scn in scenarios:
        for p in perturbations:
            log = system.simulate(scn, perturbation=p.apply)
            verdict = oracle.evaluate(log)   # e.g., collision, min TTC, safe state entered
            results.append({
                "scenario": scn.id,
                "perturbation": p.name,
                "category": p.category,
                "hazardous": verdict.hazardous,
                "min_ttc": verdict.min_ttc,
                "safe_state_reached": verdict.safe_state,
                "reaction_time_ms": verdict.reaction_time_ms,
            })
    return results

def summarize(results):
    by_cat = {}
    for r in results:
        c = by_cat.setdefault(r["category"], {"total": 0, "hazardous": 0})
        c["total"] += 1
        c["hazardous"] += int(r["hazardous"])
    return by_cat

perturbations = [
    Perturbation("camera_stuck_frame", "FAULT", inject_stuck_frame),
    Perturbation("radar_msg_delay_200ms", "FAULT", inject_msg_delay(0.2)),
    Perturbation("heavy_rain_50mm_h", "INSUFFICIENCY", apply_rain(50)),
    Perturbation("low_sun_glare", "INSUFFICIENCY", apply_glare(elev=4)),
    Perturbation("calib_offset_0p5deg", "INSUFFICIENCY", apply_extrinsic_offset(0.5)),
]
print(summarize(run_campaign(system, scenario_set, perturbations, oracle)))
```

**Output**

```text
{'FAULT': {'total': 400, 'hazardous': 0},
 'INSUFFICIENCY': {'total': 600, 'hazardous': 17}}
```

*(Illustrative output.)* Here, fault-induced perturbations show no hazardous outcomes (safety mechanisms effective), while 17 insufficiency-induced cases produced hazardous outcomes. These 17 cases become new entries in the triggering condition catalog and drive design changes or ODD restrictions.

#### Validation Targets vs. ASIL Metrics

The quantitative evidence expected differs by standard:

- **ISO 26262 hardware metrics**: Single-Point Fault Metric (SPFM), Latent Fault Metric (LFM), and Probabilistic Metric for random Hardware Failures (PMHF), with target values by ASIL.
- **ISO 21448 validation targets**: Derived from acceptable residual risk, for example, hazardous-behavior rate per hour of operation within the ODD.

For a randomly occurring hazardous event with rate $\lambda$ (per hour), the probability of at least one event in operating time $t$ is:

$$P(t) = 1 - e^{-\lambda t}$$

For small $\lambda t$, this is approximately $\lambda t$. A combined system-level rate can be approximated (under independence assumptions) as the sum of contributions:

$$\lambda_{total} = \lambda_{HW} + \lambda_{SYS} + \lambda_{SOTIF}$$

where $\lambda_{HW}$ is the random hardware failure contribution (ISO 26262 PMHF-style), $\lambda_{SYS}$ is the residual systematic contribution (argued qualitatively through process rigor), and $\lambda_{SOTIF}$ is the residual insufficiency contribution (argued through validation evidence). The additive model is a simplification. Correlated causes and conditional dependencies must be handled explicitly [Inference: the additive form is a common budgeting approach, but correlation between insufficiency and fault contributions, for example, degraded sensors making faults harder to diagnose, may invalidate independence].

**Example**

Suppose the system-level hazardous behavior target is $\lambda_{target} = 10^{-8}$ per hour. A budget allocation might be:

- $\lambda_{HW} \leq 2 \times 10^{-9}$ (PMHF-style target for the relevant ASIL D safety goal contribution)
- $\lambda_{SOTIF} \leq 6 \times 10^{-9}$ (validation target for insufficiency-induced events)
- Margin/systematic allocation $\leq 2 \times 10^{-9}$

Such allocations are organizational decisions and differ across projects. They should be justified in the safety plan.

---

### Step 7: Handling Interactions and Conflicts Between the Standards

#### Common Conflict Scenarios

**Conflict 1: Safe state selection**

- ISO 26262 favors reaching a safe state quickly upon fault detection (for example, disengaging the function).
- ISO 21448 may argue that abrupt disengagement in certain scenarios (at high speed with no driver ready) is itself hazardous.
- **Resolution**: Define **fail-operational or degraded-operation** strategies with time-bounded fallback and minimal risk maneuvers. Justify the safe-state definition per operating situation.

**Conflict 2: Monitor sensitivity**

- ISO 26262 safety mechanisms demand high diagnostic coverage, so monitors are tuned to be sensitive.
- High sensitivity raises false-alarm rates, causing unnecessary interventions (a SOTIF hazard, or availability loss).
- **Resolution**: Treat monitor thresholds as design parameters validated under both standards. Evaluate the false-trigger rate in scenario-based validation, and define thresholds via joint optimization.

**Conflict 3: ML component handling**

- ISO 26262 process expectations (traceable requirements, structural coverage) are difficult to apply directly to trained models.
- ISO 21448 emphasizes performance validation and data-driven evidence.
- **Resolution**: Wrap ML with ASIL-rated monitors (runtime checks, plausibility), apply ISO 21448 and, where applicable, ISO/PAS 8800 guidance to the ML lifecycle, and clearly define which properties are covered by which evidence [Unverified: verify current scope of ISO/PAS 8800 before relying on specific clauses].

**Conflict 4: ODD restriction vs. functionality**

- SOTIF mitigation often reduces the ODD (disabling the function in fog).
- The ISO 26262 HARA exposure assumptions must reflect the reduced ODD, otherwise safety goals may be over-conservative or inconsistent.
- **Resolution**: Feed the final ODD definition back into HARA exposure and situation assumptions, and update whenever ODD restrictions change.

#### Handling Iteration

The two analyses inform each other iteratively. A discovered insufficiency may require a new safety mechanism (with its own ASIL analysis), and a new safety mechanism may introduce a new insufficiency (a plausibility monitor with limited scenario coverage). Plan for multiple iterations, and use change impact analysis to decide which evidence must be regenerated.

```mermaid
flowchart TD
    A[New Insufficiency Discovered] --> B[Design Change: Mitigation]
    B --> C{Introduces New Safety Mechanism or Component?}
    C -- Yes --> D[ISO 26262 Analysis: ASIL, DFA, FMEA update]
    C -- No --> E[Update SOTIF Catalog and Validation Plan]
    D --> F{Mechanism Has Own Performance Limits?}
    F -- Yes --> G[SOTIF Analysis of Mechanism]
    F -- No --> H[Update Safety Case]
    G --> E
    E --> H
```

---

### Step 8: Integrated Safety Case

#### Argument Structure

A single top-level claim can be decomposed into arguments addressing each standard, plus arguments about the interaction.

- **Top claim**: The item poses no unreasonable risk within the ODD.
  - **Claim A (Functional safety)**: Risk from E/E malfunctions is acceptably low (ISO 26262 evidence: HARA, safety goals, safety mechanisms, hardware metrics, verification results, confirmation measures).
  - **Claim B (SOTIF)**: Risk from functional insufficiencies and foreseeable misuse is acceptably low (ISO 21448 evidence: triggering conditions, verification of known scenarios, validation of unknown scenarios, residual risk argument).
  - **Claim C (Interaction)**: Interactions between fault-related and insufficiency-related risks are addressed (shared requirements, conflict resolutions, dependent-failure analysis including triggering condition dependence).
  - **Claim D (Lifecycle)**: Field monitoring and change management sustain Claims A to C after release.

```mermaid
flowchart TD
    G0[G0: No unreasonable risk within ODD] --> S0[Strategy: Argue by cause category plus interaction plus lifecycle]
    S0 --> GA[GA: Malfunction risk acceptable - ISO 26262]
    S0 --> GB[GB: Insufficiency risk acceptable - ISO 21448]
    S0 --> GC[GC: Interactions and conflicts resolved]
    S0 --> GD[GD: Field monitoring and change control]
    GA --> EA[Evidence: HARA, FSC/TSC, PMHF/SPFM/LFM, fault injection, safety mechanism tests]
    GB --> EB[Evidence: triggering condition catalog, scenario V&V, statistical validation]
    GC --> EC[Evidence: traceability matrix, DFA with triggering-condition dependence, conflict records]
    GD --> ED[Evidence: monitoring KPIs, registry updates, regression evidence]
```

#### Traceability Matrix Example

| Hazardous Behavior | ISO 26262 Elements | ISO 21448 Elements | Shared Mitigation | Verification Evidence |
| --- | --- | --- | --- | --- |
| Missed braking for pedestrian | SG-01 (ASIL C), TSR-201, FMEA-045 | TC-CAM-003, TC-SCN-011, VT-PED-01 | REQ-SHARED-078 (health monitor) | FI-Camp-12, SIM-Camp-40, PG-Test-07 |
| Unintended AEB | SG-02 (ASIL D), TSR-305 | TC-RAD-008 (ghost target), VT-FP-02 | Cross-sensor confirmation rule | FI-Camp-17, FOT-Log-2024-Q3 |

*(Illustrative.)*

#### Confidence Arguments and Defeaters

For both claim branches, note the confidence in the evidence:

- **Tool qualification**: Simulators, fault injection tools, and metric calculators must be qualified for their use (ISO 26262 Part 8 tool confidence levels; credibility assessment for SOTIF simulation).
- **Independence of assessors**: Confirmation reviews and audits under ISO 26262, independent review of validation evidence under SOTIF.
- **Representativeness**: ODD coverage of the evidence for both fault exposure and insufficiency exposure.
- **Defeaters**: Explicit list, for example "Environmental model of dense fog attenuation not validated above 100 m visibility", or "Software update SW-3.2 changed sensor timing and may alter fault detection latency."

---

### Step 9: Organizational and Process Integration

#### Roles and Responsibilities

- **Safety manager**: Owns the integrated safety plan, decides cause allocation, and coordinates confirmation measures.
- **Functional safety engineer**: HARA, safety mechanisms, hardware metrics, FMEA/FTA.
- **SOTIF / perception safety engineer**: Triggering condition analysis, scenario libraries, validation strategy.
- **ML / data engineer**: Dataset specification, training pipeline traceability, robustness testing.
- **Verification engineers**: Fault injection, scenario simulation, test track execution.
- **Assessor / independent reviewer**: Confirmation reviews and audits.

#### Documentation Set

A combined work product set commonly includes:

- Integrated safety plan (defines which standard governs which cause categories)
- Item definition with ODD and misuse cases
- HARA and SOTIF hazard analysis (cross-referenced)
- Triggering condition catalog and functional insufficiency register
- Functional and technical safety concept, with SOTIF mitigation architecture
- Dependent failure and common-cause analysis (including triggering condition dependence)
- Combined verification and validation plan and reports
- Integrated safety case with confidence arguments
- Field monitoring plan and change management procedure

#### Change Management

Any change (new sensor firmware, retrained model, ODD extension, hardware revision) triggers impact analysis that covers:

- Impact on safety goals and ASIL assumptions
- Impact on triggering conditions and known-scenario coverage
- Required regression evidence (fault injection re-run, scenario regression suite, statistical revalidation for significant changes)
- Update of the safety case and defeater list

---

### Worked Example: Camera-Based Lane Keeping Assist

**Item**: A lane keeping assist (LKA) function for highway driving up to 130 km/h, SAE Level 2, using a front camera and an EPS (electric power steering) actuator.

**Step 1: Boundary decisions**

| Cause | Allocation |
| --- | --- |
| EPS torque fault delivering unintended steering torque | ISO 26262 |
| Camera interface corruption | ISO 26262 |
| Lane model error due to faded markings | ISO 21448 |
| Lane detector misdetecting road-repair scars as lane lines | ISO 21448 |
| Driver over-reliance, hands-off use | ISO 21448 (misuse) |
| Race condition in the steering command arbiter | ISO 26262 |

**Step 2: Hazard analysis**

- Hazardous event: unintended lateral departure into adjacent lane at high speed.
- HARA: Severity S3, Exposure E3 or E4 on highways, Controllability C2 or C3 depending on driver-engagement assumptions. The resulting safety goal receives an ASIL (for example, ASIL C or D). Result: *SG-LKA-01: Avoid unintended steering torque beyond the limit that the driver cannot override.*
- SOTIF analysis: Triggering conditions include faded markings, construction-zone conflicting lines, low sun, wet reflective surfaces, and shadows across the lane. Acceptance criterion: lane departure rate per 1,000 km below a defined target, with driver warning and hand-on detection in place.

**Step 3: Requirements**

- **TSR-LKA-11 (ASIL C)**: The steering torque limiter shall enforce a maximum overlay torque of X Nm independent of the lane keeping controller output, with fault detection time ≤ 20 ms.
- **REQ-SOTIF-LKA-21**: The lane confidence estimator shall report confidence below threshold when marking contrast falls below a defined value, and the function shall reduce authority within 500 ms.
- **REQ-SHARED-LKA-30**: The driver monitoring subsystem shall detect hands-off for more than 10 s and issue escalating warnings (mitigates over-reliance and covers the consequence of both fault-induced and insufficiency-induced deviations).

**Step 4: Architecture**

```mermaid
flowchart LR
    C[Front Camera] --> LD[Lane Detector: ML]
    HD[HD Map / Road Model] --> LF[Lane Fusion + Confidence]
    LD --> LF
    LF --> LKC[LKA Controller]
    LKC --> TL[ASIL Torque Limiter: independent channel]
    TL --> EPS[EPS Actuator]
    DM[Driver Monitoring: hands-on] --> LKC
    DM --> W[HMI Warnings]
    LF --> ENV[Envelope Monitor: contrast, weather, ODD]
    ENV --> LKC
    WD[Watchdog / Diagnostics: ASIL] -. monitors .-> LKC
    WD -. monitors .-> TL
```

- The **torque limiter** and **watchdog** deal with ISO 26262 safety goals.
- The **lane confidence estimator**, **envelope monitor**, and **driver monitoring** address SOTIF insufficiencies and misuse.
- The **lane detector** is treated as a QM or low-ASIL ML component wrapped by monitors, with performance argued via SOTIF validation.

**Step 5: Verification campaign**

| Campaign | Standard | Description |
| --- | --- | --- |
| Fault injection on EPS command path | 26262 | Verify torque limiter response times |
| Camera stuck-frame injection | 26262 | Verify diagnostic detection and degradation |
| Faded marking scenario set (simulation + track) | 21448 | Measure lane departure margin |
| Construction zone data replay | 21448 | Evaluate false lane hypotheses |
| Driver misuse studies | 21448 | Verify hands-off warning escalation |
| Combined: faded markings + camera fault | Both | Verify graceful degradation with two simultaneous problems |

**Step 6: Interpretation of results**

If the campaign shows that under heavy rain plus low sun the lane detector confidence estimator does not drop enough to trigger authority reduction, that is a SOTIF finding: the monitor's own insufficiency. Mitigation requires refining the monitor and re-validating. If the fix adds new logic on the safety controller, an ISO 26262 impact analysis is required for the new logic.

**Conclusion**

The example shows one hazardous event decomposed into distinct cause classes, with shared mitigations (driver monitoring, degradation strategy) and separately targeted mitigations (torque limiter for faults, confidence estimator for insufficiencies). A single safety case links all elements.

---

### Applying the Approach to Robotics and Non-Automotive Systems

Outside the automotive domain, ISO 21448 is not mandated, but the concepts transfer directly:

- **Functional safety analogs**: IEC 61508 (general), ISO 13849 and IEC 62061 (machinery), ISO 10218 (industrial robots), ISO 13482 (personal care robots), IEC 61511 (process industry), ISO 25119 (agricultural machinery), ISO 3691-4 (driverless industrial trucks).
- **SOTIF analogs**: ISO 21448 concepts (triggering conditions, insufficiencies, scenario areas) are used informally or through UL 4600 in autonomous mobile robots, agricultural robots, drones, and warehouse automation.
- **Integrated approach**: Use the same cause-based split. Fault-induced hazards are treated with the domain functional safety standard's SIL/PL framework. Perception or planning insufficiencies are treated through scenario-based validation, ODD monitoring, and safety-case arguments.

**Example**: A warehouse AMR (autonomous mobile robot) using LiDAR and cameras. IEC 61508 or ISO 13849 addresses safety-rated LiDAR scanning with safety PLC (fault handling). A SOTIF-style analysis covers reflective-surface false negatives, pallet-wrap transparency, people in high-visibility clothing with low LiDAR reflectivity, and unusual load geometries. Both are integrated into a single hazard log and safety case.

---

### Common Pitfalls

- **Treating the standards as sequential or independent**, with separate teams and no shared hazard list or traceability.
- **Assuming ASIL decomposition addresses SOTIF risk.** Decomposition assumes independent elements for fault handling, but does not guard against shared triggering conditions.
- **Ignoring the SOTIF characteristics of safety mechanisms.** Monitors, plausibility checks, and safe-state strategies have their own performance limits.
- **Using only a single aggregated failure-rate number** that blends fault and insufficiency contributions without documenting assumptions and correlations.
- **Leaving cause allocation implicit**, which leads to gaps at the boundary (for example, ML runtime faults or specification errors).
- **Not updating HARA exposure and controllability assumptions** after SOTIF-driven ODD changes.
- **Underestimating change impact**: a retrained model can alter both detection behavior (SOTIF) and timing characteristics (ISO 26262).
- **Neglecting misuse and human factors** in the safety case for systems with human supervision.
- **Insufficient tool qualification** for simulators and fault injection frameworks used as evidence.
- **Relying on process compliance for ML components** without performance-based evidence, or the reverse, relying on performance metrics while neglecting platform faults and integrity.

---

### Practical Checklist for an Integrated Analysis

1. Single item definition including ODD, misuse cases, architecture, and assumptions.
2. Documented cause-allocation rules between ISO 26262 and ISO 21448 with boundary decisions.
3. Shared hazard list with per-hazard cause tags and cross-references between HARA and SOTIF analyses.
4. Requirements tagged by origin standard, rigor level, allocation, and verification method.
5. Architecture explicitly showing ISO 26262 safety mechanisms and SOTIF mitigations, and analysis of the SOTIF properties of the mechanisms themselves.
6. Dependent failure analysis extended with triggering-condition dependence.
7. Joint verification and validation plan with shared infrastructure and separate pass criteria.
8. Quantitative budgets with documented assumptions for hardware failure, systematic, and insufficiency contributions.
9. Integrated safety case with confidence arguments, defeaters, and traceability matrix.
10. Field monitoring, triggering condition registry, and change management linked to both analyses.

---

### Related Topics

- Hazard Analysis and Risk Assessment (HARA) under ISO 26262 and its relationship to SOTIF hazard identification
- Triggering condition identification and functional insufficiency catalogs
- ASIL decomposition and dependent failure analysis with triggering-condition dependence
- STPA for combined fault and insufficiency analysis
- Safety case construction with GSN and confidence arguments (UL 4600, ISO/PAS 8800)
- Scenario-based validation (ISO 34502, PEGASUS, ASAM OpenSCENARIO) and statistical validation targets
- Fault injection and insufficiency injection test frameworks
- Runtime monitoring, uncertainty estimation, and minimal risk maneuvers
- Machine learning safety lifecycle and data-centric assurance
- Cybersecurity interaction (ISO/SAE 21434) with functional safety and SOTIF
- Change impact analysis and continuous safety assurance in over-the-air update contexts
- Functional safety and SOTIF-style analysis for non-automotive robotics (IEC 61508, ISO 13849, ISO 10218, ISO 13482)