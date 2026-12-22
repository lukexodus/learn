## Verification and Validation Planning


### Overview

A **Cyber-Physical System (CPS)** couples computation, networking, and physical processes. In Industry 4.0 settings (smart factories, robotic cells, AGVs, predictive-maintenance platforms, digital-twin-driven lines), a system combines mechanical, electrical, software, network, data, and human elements that must work correctly together, safely, securely, and within timing limits, in a physical environment that cannot be fully controlled.

Two complementary questions govern assurance:

- **Verification:** "Did we build the system right?" Confirmation, through objective evidence, that specified requirements have been fulfilled (ISO/IEC/IEEE 15288, ISO 9000 usage).
- **Validation:** "Did we build the right system?" Confirmation, through objective evidence, that the system fulfills its intended use in its intended operational environment for its stakeholders.

**Verification and Validation (V&V) Planning** is the activity of defining, before execution, what will be verified and validated, by which methods, at which lifecycle levels, in which environments, with which resources, against which acceptance criteria, by whom, and with what evidence. A V&V plan turns requirements, hazards, threats, and risks into an executable, traceable, auditable assurance program.

**Key Points**

- V&V planning starts **early** (during requirements and architecture work), because testability, test environments, and long-lead rigs shape the design.
- CPS V&V must combine **analysis, simulation, hardware-in-the-loop (HIL), physical test, formal methods, and field validation**, since no single method covers cyber and physical behavior.
- Every requirement needs an assigned **verification method, level, environment, and acceptance criterion**; every stakeholder need needs a **validation approach**.
- Plans are **risk-based**: rigor and independence scale with hazard severity, integrity level (SIL/PL/ASIL/DAL), and novelty.
- Evidence must be **traceable, reproducible, and version-controlled**, and the plan must accommodate change (regression and re-verification).

---

### Verification vs. Validation vs. Testing vs. Certification

| Term | Focus | Typical Evidence |
| --- | --- | --- |
| Verification | Conformance to specified requirements and design | Test reports, analysis results, inspection records |
| Validation | Fitness for intended use with real stakeholders and environments | Pilot results, user acceptance, operational trials |
| Testing | Executing the system or part of it under defined conditions to observe behavior | Test logs, measurements |
| Analysis | Mathematical or model-based reasoning | Calculations, schedulability results, FTA, reliability models |
| Inspection | Examination of artifacts or products | Review records, checklists |
| Demonstration | Operating the system to show a behavior without detailed measurement | Witnessed runs |
| Simulation | Executing models of system and environment | Simulation logs, coverage reports |
| Certification / conformity assessment | Third-party or formal attestation against a standard | Certificates, assessment reports |
| Qualification | Demonstrating suitability for an environment (environmental, EMC) | Qualification reports |
| Commissioning | Installing and bringing the system into service on site | FAT/SAT records |

---

### Why CPS V&V Is Distinct

| Challenge | Implication for the Plan |
| --- | --- |
| Physical dynamics and continuous-time behavior | Need plant models, HIL, and real-world tests; unit tests alone are insufficient |
| Hard real-time constraints | Timing evidence (WCET, latency distributions) as first-class results |
| Safety-critical behavior | Rigorous, independent verification of safety functions; fault injection |
| Security threats | Penetration testing, fuzzing, and negative tests in addition to functional tests |
| Environmental uncertainty | Test across temperature, vibration, EMI, noise, wear, and operational variation |
| Test-space explosion | Scenario-based, risk-based, and simulation-based coverage strategies |
| Hardware availability | Early V&V relies on MIL/SIL/PIL/HIL and virtual commissioning |
| Test safety | Tests with live actuators and energy require safe procedures and lockout/tagout |
| Multi-vendor integration | Conformance and interface testing across suppliers |
| Long lifecycle and updates | Continuous regression and re-verification across decades |
| ML-enabled components | Data-driven behavior needs statistical validation and operational design domain definition |
| Systems of systems | Full-scale tests infeasible; layered simulation and pilots |

---

### V&V in the Lifecycle: The V-Model

```mermaid
flowchart LR
    A[Stakeholder Needs] --> B[System Requirements]
    B --> C[Architecture]
    C --> D[Subsystem and Component Design]
    D --> E[Implementation]
    E --> F[Component Verification]
    F --> G[Subsystem Integration Verification]
    G --> H[System Verification]
    H --> I[System Validation in Operational Environment]
    A -. validated by .-> I
    B -. verified by .-> H
    C -. verified by .-> G
    D -. verified by .-> F
    P[V and V Plan and Test Strategy] -.-> B
    P -.-> C
    P -.-> H
    P -.-> I
```

Left-side artifacts define what is verified on the right. The **V&V plan** is drafted at the requirements stage, refined at architecture, and detailed per level. Agile and iterative CPS programs apply the same logic per increment, with a stable master plan and per-iteration test plans.

#### Verification Levels

| Level | Scope | Typical Environments |
| --- | --- | --- |
| L0 Unit/component | Single module, sensor, drive, function block | Unit-test harness, MIL/SIL, bench |
| L1 Subsystem | Safety chain, vision station, edge node | Bench with simulators, PIL/HIL |
| L2 Cell/line | Robot cell, conveyor, network, safety | Test cell, virtual commissioning, partial plant |
| L3 System | Multiple cells, MES, cloud, digital twin | Integration lab, factory acceptance test (FAT) |
| L4 Operational | Installed system in the operating plant | Site acceptance test (SAT), pilots, field trials |

---

### Verification Methods (ADIT)

The classic four verification methods, extended for CPS:

| Method | Description | CPS Examples |
| --- | --- | --- |
| **Analysis** | Mathematical, logical, or model-based reasoning | Schedulability analysis, reliability calculation, FTA/FMEA, thermal analysis, formal proofs |
| **Demonstration** | Operating the system to show a qualitative behavior | Robot stops on e-stop press; operator completes a changeover |
| **Inspection** | Visual or documentary examination | Wiring inspection, drawing review, code review, label checks |
| **Test** | Controlled execution with measurement against criteria | Latency measurement, accuracy test, EMC test, load test |
| **Simulation** (often added) | Executing models to evaluate behavior | MIL/SIL control tests, co-simulation of plant and network |
| **Formal verification** (often added) | Proof or exhaustive model checking of specified properties | Interlock logic, protocol state machines |
| **Similarity** (used in some domains) | Reuse of evidence from an equivalent qualified item | Qualified component reused in the same environment |
| **Runtime verification** | Monitors checking properties during operation | Online latency and invariant monitors |

Each requirement carries **one primary method** (with optional supporting methods) and explicit **acceptance criteria**.

---

### Validation Approaches

| Approach | Purpose |
| --- | --- |
| Operational scenario walkthroughs | Confirm that the system supports real workflows |
| Prototype and mock-up evaluation | Early stakeholder feedback on HMI and workflows |
| Digital twin or simulation-based validation | Explore behavior under scenarios before deployment |
| Pilot line / shadow mode | Run the new system alongside existing operations without acting |
| Operator usability studies | Workload, error rates, alarm comprehension |
| Field trials with monitoring | Real-environment performance and robustness |
| Stakeholder acceptance (UAT, SAT) | Formal acceptance against needs and contract |
| Regulatory or notified-body assessment | Compliance with laws and standards |
| Benefits validation | Throughput, OEE, energy, and quality targets achieved |
| Long-term monitoring | Performance drift, wear, and changing conditions |

Validation is anchored in **stakeholder needs and concept of operations**, not only in written requirements, because requirements can be wrong or incomplete.

---

### Elements of a V&V Plan

| Section | Content |
| --- | --- |
| Purpose and scope | System, lifecycle stages, levels, items in and out of scope |
| Applicable documents | Requirements, architecture, ICDs, standards, regulations, hazard and threat analyses |
| V&V strategy and rationale | Risk-based approach, method selection, independence, integration strategy |
| Roles and responsibilities | Test lead, verification engineers, safety, security, quality, independent assessors, customer |
| Verification matrix | Requirement-to-method, level, environment, criteria, procedure mapping |
| Validation plan | Needs-to-validation activities, environments, participants, criteria |
| Test environments and facilities | Benches, HIL rigs, simulators, network emulators, test cells, sites |
| Test tools and data | Instruments, simulators, fault injectors, datasets, scripts, calibration status |
| Entry and exit criteria | Readiness and completion criteria per level and phase |
| Schedule and milestones | Dependencies, lead times, critical path, review gates |
| Resources and budget | People, equipment, licenses, consumables, downtime, spares |
| Risk management | V&V risks and mitigations |
| Configuration management | Baselines, versions of test items, tools, and scripts |
| Defect management | Severity, triage, retest, regression, waivers |
| Safety and security of testing | Hazard controls for tests, lockout/tagout, isolated networks, access control |
| Regression strategy | Selection and automation approach for changes |
| Evidence management | Recording, storage, traceability, retention, and review |
| Reporting and reviews | Status metrics, test readiness review, verification and validation reviews |
| Acceptance and closure | Criteria for declaring verification and validation complete |
| Independence and assessment | Requirements for independent verification and third-party assessment |

---

### Verification Matrix and Traceability

A **verification cross-reference matrix (VCRM)** links each requirement to method, level, and evidence.

| Req ID | Requirement (short) | Method | Level | Environment | Procedure | Acceptance Criterion | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SR-010 | Torque removed within 20 ms of light-curtain event | Test | L1 | HIL rig | TP-031 | 99.999% under 20 ms over 10,000 trials, plus worst-case analysis | Planned |
| SW-REQ-031 | Safety logic cycle at most 2 ms | Analysis + Test | L0 | Target PLC | TP-014 | WCET plus margin at most 2 ms | Planned |
| NFR-SEC-001 | OPC UA sessions use SignAndEncrypt | Inspection + Test | L1 | Integration lab | TP-052 | Capture shows no unencrypted session; downgrade attempts rejected | Planned |
| NFR-R-001 | Availability at least 99.5% over 30 days | Analysis + Demonstration | L3/L4 | Model plus pilot | TP-070 | Model at least 99.5%; pilot data confirms | Planned |
| FR-005 | Conveyor stops on e-stop | Demonstration + Test | L2 | Test cell | TP-022 | Stop within specified distance | Planned |
| SN-002 | Operators protected from robot motion | Validation | L4 | Pilot line | VP-005 | Safety assessment plus operator trial with no unacceptable findings | Planned |

The numeric targets are illustrative and must come from project requirements and risk assessment.

**Coverage rules to enforce automatically:**

- Every requirement has at least one verification entry.
- Every verification entry references an existing requirement.
- Every stakeholder need has a validation entry.
- Every hazard and threat traces to verification of its mitigations.
- No requirement is verified only by "review" when it is quantitative and testable.

The following Python sketch checks coverage across requirements, verification entries, and tests.

```python
requirements = {
    "SR-010": {"quantitative": True},
    "SW-REQ-031": {"quantitative": True},
    "NFR-SEC-001": {"quantitative": False},
    "FR-005": {"quantitative": True},
    "FR-009": {"quantitative": False},   # no verification planned
}

verification = [
    {"req": "SR-010",      "method": "test",       "proc": "TP-031"},
    {"req": "SW-REQ-031",  "method": "analysis",   "proc": "TP-014"},
    {"req": "NFR-SEC-001", "method": "inspection", "proc": "TP-052"},
    {"req": "FR-005",      "method": "inspection", "proc": "TP-022"},   # weak for quantitative
    {"req": "SR-999",      "method": "test",       "proc": "TP-999"},   # orphan
]

def check(requirements, verification):
    issues = []
    covered = {}
    for v in verification:
        covered.setdefault(v["req"], []).append(v)
        if v["req"] not in requirements:
            issues.append(f"ORPHAN: verification {v['proc']} references unknown {v['req']}")
    for rid, meta in requirements.items():
        entries = covered.get(rid, [])
        if not entries:
            issues.append(f"GAP: {rid} has no verification entry")
        elif meta["quantitative"] and all(e["method"] == "inspection" for e in entries):
            issues.append(f"WEAK: quantitative {rid} verified only by inspection")
    return issues

for i in check(requirements, verification):
    print(i)
```

**Output**

```plaintext
ORPHAN: verification TP-999 references unknown SR-999
GAP: FR-009 has no verification entry
WEAK: quantitative FR-005 verified only by inspection
```

---

### Risk-Based V&V Planning

Effort and rigor should follow risk.

| Risk Driver | Effect on the Plan |
| --- | --- |
| Hazard severity and integrity level (SIL, PL, ASIL, DAL) | More independence, more coverage, more formal evidence |
| Novelty of technology (new sensor, ML, new protocol) | Earlier prototyping, more characterization tests |
| Interface complexity and supplier maturity | Early integration and conformance testing |
| Timing criticality | Worst-case analysis plus measurement with margin |
| Security exposure | Threat-driven test campaigns, penetration testing, fuzzing |
| Environmental harshness | Environmental and EMC qualification |
| Change frequency | Automated regression, continuous verification |
| Consequence of late discovery | Front-loaded testing of the riskiest items |

A simple prioritization score for test items:

$$Priority(i) = w_1 \cdot Severity_i + w_2 \cdot Likelihood_i + w_3 \cdot Novelty_i + w_4 \cdot (1 - Confidence_i)$$

[Inference] Weights and scales are project-specific heuristics with no universally validated set. Hazard-related items with catastrophic severity should be verified regardless of score (treat as constraints, not tradeable scores).

#### Independence

Higher integrity levels usually require **independent verification**, meaning personnel or organizations separate from the developers (degrees of independence range from a different person to a different organization). Standards such as IEC 61508 and ISO 26262 specify independence expectations by integrity level; confirm exact requirements in the applicable edition.

---

### Test Strategy Design

#### Test Design Techniques

| Technique | Use |
| --- | --- |
| Requirements-based testing | Each requirement yields at least one positive and one negative test |
| Equivalence partitioning and boundary value analysis | Sensor ranges, thresholds, timing limits |
| Scenario-based testing | Operational scenarios and mission threads |
| Model-based testing | Generate tests from state machines and behavior models |
| Combinatorial testing | Interactions among configuration parameters (pairwise or t-way) |
| Fault injection | Broken wires, stuck-at values, corrupted or delayed messages, power dips |
| Robustness and stress testing | Out-of-range inputs, overload, resource exhaustion |
| Property-based and fuzz testing | Protocol and parser robustness, security |
| Back-to-back testing | Compare model output against generated code output |
| Regression testing | Re-run after change |
| Soak/endurance testing | Long-duration behavior, memory leaks, thermal drift |
| Statistical testing | Confidence bounds for probabilistic requirements |
| Adversarial/negative security testing | Blocked traffic, invalid credentials, tamper attempts |
| Structural coverage | Statement, branch, MC/DC (for higher integrity software) |

#### Environments (Multi-Fidelity "X-in-the-Loop")

| Environment | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **MIL** (model-in-the-loop) | Controller model against plant model | Earliest, fast iteration | Model fidelity limits |
| **SIL** (software-in-the-loop) | Actual control code against plant simulation | Code-level defects, CI-friendly | No real hardware timing |
| **PIL** (processor-in-the-loop) | Code on target processor with simulated I/O | Compiler and processor effects | Limited real-time I/O realism |
| **HIL** (hardware-in-the-loop) | Real controller with real-time plant simulator | Real timing, fault injection safely | Rig cost and setup effort |
| **Virtual commissioning** | PLC programs against digital twin of machinery | Early integration and layout checks | Twin fidelity |
| **Co-simulation (FMI/FMU)** | Coupled domain simulators | Cross-domain interactions | Synchronization complexity |
| **Network emulation** | Injected latency, jitter, loss | Repeatable communication faults | Approximates real networks |
| **Bench/prototype** | Physical subsystems on a bench | Real physics for parts | Not full system |
| **Test cell / integration lab** | Cell-level real equipment | Realistic integration | Space and cost |
| **Field/pilot** | Real plant | Highest realism | Least control, safety and business constraints |

```mermaid
flowchart LR
    MIL[MIL: models] --> SIL[SIL: code and simulated plant]
    SIL --> PIL[PIL: target processor]
    PIL --> HIL[HIL: real controller and real-time plant sim]
    HIL --> TC[Test Cell: real equipment]
    TC --> PLT[Pilot / Operational Plant]
    subgraph Fidelity and Cost Increase
        MIL
        SIL
        PIL
        HIL
        TC
        PLT
    end
```

A **multi-fidelity strategy** runs many cheap tests early, fewer high-fidelity tests later, and confirms critical results on real hardware. Simulators must themselves be **validated** (see Model Validation below).

---

### Entry and Exit Criteria

| Phase | Entry Criteria | Exit Criteria |
| --- | --- | --- |
| Component verification | Requirements baselined; item under configuration control; test procedures reviewed | All planned tests executed; requirement coverage met; no open critical defects |
| Subsystem integration verification | Components verified; ICDs baselined; simulators and rigs ready; safe test procedures approved | Interface requirements verified; timing and fault-injection criteria met |
| System verification (FAT) | Subsystems verified; test readiness review passed; configuration baseline frozen | All system requirements verified or dispositioned; defects within agreed limits |
| Validation (SAT/pilot) | System verified; site prepared; operators trained; safety approvals obtained | Stakeholder acceptance; validation criteria met; open items agreed |
| Release for operation | Verification and validation complete; safety and security cases updated | Approval recorded; baseline released with effectivity |

Criteria should be **objective and measurable** (for example, "100% of safety requirements verified, zero open severity-1 or -2 defects").

---

### Timing and Statistical Evidence Planning

Timing requirements often state percentiles or failure probabilities. Test planning must account for how much evidence is needed.

For $N$ independent trials with zero failures, an approximate 95% upper confidence bound on the failure probability is:

$$p_{upper} \approx \frac{3}{N}$$

(the "rule of three"). Demonstrating a failure probability of $10^{-5}$ therefore needs roughly $3 \times 10^{5}$ trials. More generally, for a required confidence $C$ and target probability $p$ with zero failures:

$$N \ge \frac{\ln(1 - C)}{\ln(1 - p)}$$

Testing cannot prove a hard real-time bound; it provides evidence. Hard deadlines should be supported by **worst-case analysis** (WCET, response-time analysis) combined with **measurement with margin**. [Inference] Independence of trials is often violated by correlated load or periodic interference, which weakens the statistical claim.

```python
import math

def trials_needed(confidence: float, p_fail: float) -> int:
    """Zero-failure trials needed to claim failure probability <= p_fail at given confidence."""
    return math.ceil(math.log(1 - confidence) / math.log(1 - p_fail))

for p in (1e-2, 1e-3, 1e-4, 1e-5):
    print(f"p<={p:.0e}  95%: {trials_needed(0.95, p):>8d}   99%: {trials_needed(0.99, p):>8d}")
```

**Output**

```plaintext
p<=1e-02  95%:      299   99%:      459
p<=1e-03  95%:     2995   99%:     4603
p<=1e-04  95%:    29956   99%:    46050
p<=1e-05  95%:   299572   99%:   460515
```

Tests that must demonstrate rare-event behavior (for example, safety function failure on demand at $10^{-5}$) are often infeasible directly; combine analysis, component-level evidence, diagnostic coverage arguments, and accelerated or simulated testing, and treat their assumptions explicitly.

For reliability demonstration with a constant failure rate $\lambda$, the total test time $T$ needed with zero failures for confidence $C$ satisfies:

$$T \ge \frac{-\ln(1 - C)}{\lambda_{target}}$$

This can be prohibitively long for high-reliability targets, which is why reliability is mostly established through analysis, component data, and field feedback, not by system-level demonstration alone.

---

### Verification of Safety Functions

| Activity | Purpose |
| --- | --- |
| Safety requirements verification | Show each safety requirement is met (function, timing, integrity target) |
| Fault injection | Confirm safe-state transitions under wire breaks, cross-faults, stuck signals, communication loss |
| Diagnostic coverage evidence | Support integrity claims (safe failure fraction, PFH/PFD calculations) |
| Proof test definition | Define periodic tests for latent failures and validate their procedures |
| Independent assessment | Third-party review where required |
| Safety case update | Link evidence to claims (for example, in GSN) |
| Validation of safety in context | Confirm safeguards suit actual layout, stopping distances, and human behavior |
| Software verification | Reviews, static analysis, structural coverage as required by integrity level |

Safety verification targets (SIL, PL) come from the project's risk assessment and the applicable standards (for example, IEC 61508, ISO 13849, IEC 62061, ISO 10218, ISO 26262). Requirements vary by edition and domain.

---

### Verification of Security

| Activity | Description |
| --- | --- |
| Security requirements testing | Authentication, authorization, encryption, logging behavior |
| Vulnerability scanning | Known vulnerabilities in components and configurations (with care in OT environments) |
| Penetration testing | Threat-driven attack attempts against zones, conduits, and devices |
| Fuzzing | Malformed inputs to protocol stacks and parsers |
| Configuration audit | Hardening baselines, allow-lists, default credentials removed |
| Network segmentation verification | Only allowed conduits and ports open (negative tests) |
| Software composition analysis | SBOM checked against vulnerability databases |
| Update integrity tests | Unsigned or tampered firmware rejected |
| Resilience tests | Behavior under denial-of-service or degraded network |
| Standards alignment | Evidence organized against IEC 62443 requirements and target security levels |

Security testing in live OT networks can cause disruption; plan it in isolated environments or with carefully controlled procedures.

---

### V&V of Software, Models, and ML Components

| Item | V&V Practice |
| --- | --- |
| PLC/embedded code | Static analysis, code review, unit and integration tests, coverage measurement, HIL |
| Generated code | Back-to-back testing against the model; tool qualification where required |
| Simulation and plant models | Model validation against measurements (see below) |
| Digital twins | Fidelity, synchronization, and latency verification |
| ML models | Performance on held-out and edge-case data, robustness, drift baselines, latency and resource verification, operational design domain (ODD) coverage |
| Data pipelines | Data quality checks, schema validation, lineage |
| Runtime monitors | Verification that monitors detect violations with acceptable false alarm rates |

For ML anomaly detection with a requirement such as "recall for Critical faults at least 95% and false-alarm rate below 2%", the V&V plan must specify: dataset provenance and splits, representativeness of operating conditions, statistical confidence intervals, and behavior on out-of-distribution inputs. With $n$ positive examples and observed recall $\hat{r}$, an approximate 95% normal-approximation interval is:

$$\hat{r} \pm 1.96\sqrt{\frac{\hat{r}(1 - \hat{r})}{n}}$$

The normal approximation is unreliable for small $n$ or recall near 1; exact (Clopper-Pearson) or Wilson intervals are better in those cases.

```python
from math import sqrt

def wilson(k, n, z=1.96):
    """Wilson score interval for a proportion k/n."""
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return center - half, center + half

for k, n in [(95, 100), (190, 200), (950, 1000)]:
    lo, hi = wilson(k, n)
    print(f"recall {k}/{n} = {k/n:.3f}  95% CI [{lo:.3f}, {hi:.3f}]")
```

**Output**

```plaintext
recall 95/100 = 0.950  95% CI [0.887, 0.978]
recall 190/200 = 0.950  95% CI [0.910, 0.972]
recall 950/1000 = 0.950  95% CI [0.935, 0.962]
```

An observed recall of exactly 0.95 on 100 samples does not demonstrate a true recall of at least 95%; the lower confidence bound is what should be compared against the requirement. Acceptance criteria should therefore state the **confidence bound** and minimum sample size. [Inference] Assurance expectations for ML in safety-critical CPS are still evolving and differ by domain.

---

### Model and Simulator Validation

Simulation-based V&V is only as credible as the models. Plan **model V&V** explicitly:

| Activity | Description |
| --- | --- |
| Conceptual model validation | Assumptions and scope reviewed with domain experts |
| Verification of implementation | Model code and configuration behave as designed |
| Operational validation | Compare model outputs to measurements from real systems across the intended operating range |
| Uncertainty quantification | Parameter uncertainty, noise, and unmodeled effects |
| Credibility assessment | Document intended use, fidelity, and limits (for example, using structured credibility frameworks such as those in modeling and simulation credibility guidance) |
| Range of validity | Declare where results may and may not be trusted |
| Version control | Model, parameters, and solver settings baselined with results |

Acceptance for a simulator can be expressed as an error bound between simulated and measured signals, for example a normalized root-mean-square error:

$$NRMSE = \frac{\sqrt{\frac{1}{n}\sum_{k=1}^{n}(y_k - \hat{y}_k)^2}}{y_{max} - y_{min}}$$

with an application-specific threshold. Thresholds are project decisions tied to the intended use of the model.

---

### Continuous Verification and Regression Planning

CPS evolve through updates, so V&V planning includes **continuous verification**.

| Practice | Description |
| --- | --- |
| Automated regression suites | Unit, SIL, and HIL tests triggered by commits and releases |
| Impact-based test selection | Trace changes to requirements and select affected tests plus a safety net |
| Nightly/weekly HIL runs | Longer campaigns on shared rigs |
| Test flakiness management | Track and fix nondeterministic tests |
| Trace and coverage gates | CI fails if requirements lack verification |
| Field monitoring and runtime verification | Continue verifying properties in operation |
| Shadow deployments | Validate updates on live data without acting |
| Model and data drift detection | Trigger revalidation when conditions change |

```mermaid
flowchart TD
    C[Change Committed or Released] --> I[Impact Analysis via Traceability]
    I --> S[Select Regression Tests plus Safety Net]
    S --> U[SIL/MIL Suite in CI]
    U --> H[HIL Suite on Rig]
    H --> E[Evidence Recorded and Linked]
    E --> G{Gates Passed?}
    G -- No --> D[Defect and Fix]
    D --> C
    G -- Yes --> R[Release Candidate]
    R --> P[Pilot / Shadow / Canary]
    P --> M[Field Monitoring and Runtime Verification]
    M -->|drift or anomaly| C
```

---

### Defect Management and Waivers

| Element | Guidance |
| --- | --- |
| Severity classification | Define levels tied to safety, function, and operations (for example, Sev-1 safety impact through Sev-4 cosmetic) |
| Triage | Distinguish requirement defect, design defect, implementation defect, test defect, and environment issue |
| Retest and regression | Verify the fix and re-run affected tests |
| Closure criteria | No open Sev-1 or Sev-2 defects for release unless formally waived |
| Waiver/deviation | Documented, time-limited, approved by the CCB with risk assessment; never a substitute for safety verification |
| Root-cause analysis | Feed lessons back into requirements, design, and test plans |
| Metrics | Defect discovery rate, escape rate, mean time to fix |

---

### Safe and Secure Test Execution

| Concern | Planning Measure |
| --- | --- |
| Energized equipment | Lockout/tagout, staged energization, reduced-speed modes, physical barriers, enabling devices |
| First power-up and first motion | Written procedures, spotters, emergency stop verified before other tests |
| Test personnel competence | Training and authorization |
| Test-induced hazards | Hazard analysis of the test procedures themselves |
| Live-plant testing | Coordinated windows, rollback, production impact assessment |
| Test networks | Isolated segments, credential management, no unmanaged connection to production |
| Data protection | Anonymization or controlled handling of production data used in tests |
| Environmental testing | Test facility safety (thermal chambers, shakers) and equipment protection |

---

### Evidence Management

Evidence must be **sufficient, traceable, reproducible, and reviewable**.

| Attribute | Practice |
| --- | --- |
| Identification | Unique IDs per test run; link to requirement, procedure, item version, tool version, environment, and operator |
| Integrity | Store raw data, logs, and reports in controlled repositories with checksums |
| Reproducibility | Record configuration baselines, seeds, model versions, and scripts |
| Review | Independent review of results against acceptance criteria |
| Retention | Follow regulatory and contractual retention periods |
| Presentation | Summaries and dashboards for reviews, safety cases, and audits |

Example machine-readable test record:

```yaml
test_record:
  id: TR-2025-1142
  procedure: TP-031
  requirement_refs: [SR-010]
  item_under_test:
    baseline: BL-PROD-2.8
    components:
      - {id: CI-FW-DRV-0042, version: 3.4.1}
      - {id: CI-PLC-PROJ-0007, version: 5.2.0}
  environment: {type: HIL, rig: HIL-02, plant_model: pick-cell-v1.6}
  tools: [{name: latency-logger, version: 2.3.0}, {name: fault-injector, version: 1.1.0}]
  executed_by: verification-engineer-2
  date: "<recorded at execution>"
  trials: 10000
  results:
    max_latency_ms: 17.4
    p99_999_latency_ms: 16.9
    violations_over_20ms: 0
  acceptance: "violations_over_20ms == 0 and max_latency_ms <= 20"
  verdict: pass
  raw_data: reports/TR-2025-1142_raw.csv
  reviewed_by: independent-reviewer-1
```

Values shown are illustrative placeholders.

---

### Metrics for V&V Planning and Progress

| Metric | Insight |
| --- | --- |
| Requirement verification coverage | Percentage of requirements with executed, passed verification |
| Validation coverage | Stakeholder needs with completed validation |
| Hazard/threat mitigation coverage | Mitigations verified |
| Test execution progress and pass rate | Schedule and quality status |
| Defect discovery and escape rates | Effectiveness of V&V |
| Structural coverage (statement, branch, MC/DC) | Software test thoroughness where required |
| Scenario coverage | Operational conditions exercised |
| Rig utilization and queue time | Resource bottlenecks |
| Regression cycle time | Feedback speed |
| Model validation error | Simulator credibility |
| Open waivers and their age | Accumulated risk |

Metrics are indicators; high coverage numbers do not guarantee adequate test quality.

---

### Standards and Frameworks

| Standard / Framework | Relevance (summary) |
| --- | --- |
| ISO/IEC/IEEE 15288 | Verification and validation processes in the system lifecycle |
| ISO/IEC/IEEE 29119 | Software testing (concepts, processes, documentation, techniques) |
| ISO/IEC/IEEE 29148 | Requirements characteristics, including verifiability |
| IEC 61508 | Functional safety verification, validation, and independence expectations |
| ISO 13849, IEC 62061 | Machinery safety control system validation |
| ISO 26262 | Automotive safety verification and validation |
| ISO 10218, ISO/TS 15066 | Industrial and collaborative robot safety validation |
| IEC 62443 | Security verification and testing in industrial systems |
| DO-178C / DO-254 | Verification objectives for avionics software and hardware |
| IEC 61131-3 / PLCopen | Control programming and test practice context |
| IEC 60068, IEC 61000 series | Environmental and EMC testing |
| ISO 23247 | Digital twin framework for manufacturing (fidelity and validation context) |
| FMI standard | Model exchange and co-simulation interface |
| Structured credibility guidance for modeling and simulation | Assessing simulation-based evidence |

Editions, clauses, and required rigor depend on domain, integrity level, and jurisdiction; consult current publications.

---

### Worked Example: V&V Plan for a Robotic Pick Cell with Predictive Maintenance

**System context.** A conveyor and robot pick cell with a vision station, standard PLC, safety PLC (light curtain, e-stop), drives, an edge node running vibration-based anomaly detection, an OPC UA server, and links to an MES and cloud analytics.

#### Step 1: Inputs and Scope

Inputs: baselined requirements (functional and non-functional), architecture and interface baselines, hazard analysis (HARA), threat analysis, and the concept of operations. Scope: components through cell integration, FAT, and SAT with a pilot period.

#### Step 2: Risk-Based Strategy

| Area | Risk | Strategy |
| --- | --- | --- |
| Safety chain (SR-010) | Catastrophic severity; timing critical | Analysis (worst case) plus HIL latency campaign with fault injection; independent verification |
| Vision-to-PLC pose (IF-014) | Novel interface, medium criticality | Simulator-first integration, conformance and timing tests, invalid-quality handling |
| Anomaly detection | ML behavior, accuracy claims | Dataset validation, confidence-bounded metrics, shadow-mode validation |
| Security conduits | Attack surface at cell/enterprise boundary | Negative tests, penetration test in isolated lab, configuration audit |
| Throughput and availability | Business-critical | Discrete-event simulation, 1-hour throughput run, 30-day pilot |

#### Step 3: Verification Matrix (excerpt)

| Req ID | Method | Level | Environment | Acceptance |
| --- | --- | --- | --- | --- |
| SR-010 (safe stop within 20 ms) | Analysis + Test | L1 | HIL, then test cell | Worst-case budget at most 20 ms; 10,000 trials with zero violations; every injected fault leads to safe state |
| IF-014 latency | Test | L1 | HIL with network emulator | p99.9 at most 15 ms; stale timestamps rejected |
| NFR-01 sampling timestamp accuracy | Test | L1 | Bench with PTP grandmaster | Within 1 µs |
| NFR-03 anomaly recall and false alarms | Test (data) + Validation (shadow) | L1/L4 | Held-out dataset; pilot | Lower confidence bound of recall at least 95%; false-alarm rate below 2% |
| NFR-SEC-001/003 | Test + Inspection | L2/L3 | Integration lab | Only allow-listed ports open; mutual TLS verified |
| NFR-T-003 throughput | Test | L2 | Test cell | 120 parts per minute sustained for 1 hour |
| NFR-R-001 availability | Analysis + Demonstration | L3/L4 | RBD model; 30-day pilot | Model at least 99.5%; pilot confirms |

Numeric targets are illustrative and must originate from the project's requirements and risk assessment.

#### Step 4: Environments and Assets

- **HIL rig:** safety PLC, standard PLC, and drive interface with a real-time plant simulator (conveyor and robot kinematics).
- **Vision simulator** publishing PartPose messages with configurable quality, delay, and loss.
- **Network emulator** for delay, jitter, and loss on IF-014 and IF-050.
- **Fault injector** for wire break, cross-fault, stuck-at, and message corruption.
- **PTP grandmaster** and precision timestamping instruments.
- **OPC UA mock client** and conformance tools.
- **Isolated security lab** segment.
- **Model validation dataset** from bench measurements to calibrate the plant simulator.

#### Step 5: Sequence and Gates

```mermaid
flowchart LR
    G0[Plan Approved and Test Readiness Review] --> S1[Component Tests and Static Analysis]
    S1 --> S2[Safety Chain on HIL: latency and fault injection]
    S2 --> S3[PLC and Drives with Plant Simulator]
    S3 --> S4[Vision Thread: simulator then real camera]
    S4 --> S5[Edge Node, OPC UA, ML Data Validation]
    S5 --> S6[Cell Integration and Throughput Run]
    S6 --> S7[Security Tests and Conduit Negative Tests]
    S7 --> S8[FAT]
    S8 --> S9[SAT and Pilot in Shadow Mode]
    S9 --> S10[Validation Review and Release]
```

#### Step 6: Entry and Exit Criteria (excerpt)

| Step | Entry | Exit |
| --- | --- | --- |
| Safety chain on HIL | Components verified; IF-021/022 baselined; safe test procedure approved; e-stop verified | Latency requirement met with margin; all fault injections reach safe state; independent review completed |
| Cell integration | Safety chain and vision thread passed; conveyor tuned | Throughput target met for 1 hour; no unhandled alarms |
| SAT/pilot | FAT passed; operators trained; site safety approvals | Stakeholder acceptance; pilot metrics within targets; no open Sev-1/2 defects |

#### Step 7: Validation Activities

- **Operational scenario walkthroughs** with operators and maintenance staff (startup, changeover, fault recovery, e-stop reset).
- **Usability evaluation** of alarms and HMI with representative users.
- **Shadow-mode run** of anomaly detection alongside existing maintenance practice; compare alerts against maintenance findings.
- **Benefits validation** of throughput, availability, and maintenance outcomes.
- **Regulatory conformity** activities for machinery safety and applicable security expectations.

#### Step 8: Regression and Sustainment

Automated SIL suites run on every commit; the HIL suite runs nightly and on release candidates. Any change is scoped through impact analysis over traceability links, with the safe-stop latency test in the mandatory safety net. Field runtime monitors check latency invariants, and drift in the anomaly model triggers revalidation.

---

### Best Practices

1. **Plan V&V at the same time as requirements**: draft verification methods and criteria with each requirement, and identify long-lead rigs early.
2. **Design for testability**: observable signals, test interfaces, simulation hooks, and time-stamping built into the architecture.
3. **Use risk-based rigor** and separate hard constraints (safety, compliance) from tradeable priorities.
4. **Adopt multi-fidelity, X-in-the-loop strategies** with early simulation and late hardware confirmation.
5. **Validate models and simulators** before relying on their results, and record their range of validity.
6. **Define measurable acceptance criteria** including confidence, sample size, and conditions.
7. **Test failure and degraded behavior**, not only nominal operation, using fault injection and negative tests.
8. **Combine analysis and measurement** for timing and reliability claims.
9. **Ensure independence** proportional to integrity level and risk.
10. **Automate regression and coverage gates**, and link tests to requirements and hazards.
11. **Control configuration** of test items, tools, scripts, models, and data; record what was tested.
12. **Plan safe and secure test execution**, including hazard analysis of the tests themselves.
13. **Validate with real stakeholders and environments**, not only against written requirements.
14. **Maintain a living plan:** update it on requirements or architecture changes and after major findings.
15. **Preserve evidence** in a form that supports safety and security cases, audits, and future changes.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| V&V planned only after design is frozen | Untestable requirements, missing rigs | Start planning with requirements and architecture |
| Vague acceptance criteria ("responds quickly") | Disputes and unverifiable claims | Quantified criteria with method and conditions |
| Confusing verification with validation | Correct-to-spec system that misses real needs | Separate plans; anchor validation in needs and operations |
| Overreliance on nominal-case tests | Failures in fault and degraded modes | Fault injection, negative and stress tests |
| Unvalidated simulators | False confidence | Model validation against measurements; stated validity range |
| Treating test pass counts as proof of hard real-time bounds | Missed worst-case behavior | Worst-case analysis plus margin |
| Ignoring statistical power | Claims unsupported by sample sizes | Plan sample sizes and confidence bounds |
| Late integration and system testing | Expensive rework | Incremental, risk-first integration with simulators |
| Insufficient independence for safety items | Review blind spots and compliance gaps | Assign independent verifiers as required |
| Uncontrolled test configurations | Results not reproducible | Baseline test items, tools, and data |
| Unsafe or insecure test practices | Injury, damage, or exposure | Test hazard analysis, isolated networks, procedures |
| Waivers used to bypass failures | Accumulated risk | Time-limited, risk-assessed waivers with CCB approval |
| Ignoring evolution | Evidence becomes stale after updates | Regression, impact-based selection, continuous verification |
| ML tested only on convenient data | Poor field performance | ODD definition, edge-case and out-of-distribution testing, shadow-mode validation |
| Evidence scattered or unlinked | Audit failures, slow certification | Structured evidence management and traceability |

---

### Checklist for a CPS V&V Plan

- [ ] Scope, levels, and applicable documents are defined and baselined.
- [ ] A risk-based strategy states method selection and independence rationale.
- [ ] Every requirement has a method, level, environment, procedure, and acceptance criterion.
- [ ] Every stakeholder need has a validation approach.
- [ ] Hazards and threats trace to verification of their mitigations.
- [ ] Multi-fidelity environments (MIL, SIL, PIL, HIL, test cell, pilot) and their readiness are planned.
- [ ] Simulators and models have a validation plan and a declared range of validity.
- [ ] Timing, reliability, and probabilistic claims include analysis and statistical evidence plans.
- [ ] Fault injection, robustness, and security tests are included.
- [ ] Entry and exit criteria exist for each phase and are objective.
- [ ] Test hazards, safe procedures, and test-network isolation are defined.
- [ ] Configuration control covers test items, tools, scripts, models, and data.
- [ ] Defect, waiver, and regression policies are documented.
- [ ] Evidence management ensures traceability, integrity, and retention.
- [ ] Roles, independence, schedule, resources, and risks are assigned.
- [ ] Continuous verification and revalidation triggers are defined for the operational phase.

---

**Key Points**

- Verification checks conformance to requirements; validation checks fitness for intended use with stakeholders in the real environment; both must be planned early and traceably.
- CPS V&V combines analysis, simulation, HIL, physical test, formal methods, and field validation in a multi-fidelity strategy, with model validation supporting simulation-based evidence.
- A verification matrix assigns each requirement a method, level, environment, procedure, and quantified acceptance criterion; automated coverage checks catch gaps and weak methods.
- Risk determines rigor and independence; safety and compliance items are constraints, not tradeable scores.
- Statistical and timing claims need explicit evidence plans (sample sizes, confidence bounds, worst-case analysis plus margin), and ML components need confidence-bounded metrics and operational design domain coverage.
- Safe, secure, configuration-controlled test execution, disciplined evidence management, and continuous regression keep assurance valid as the system evolves.

**Conclusion**

Verification and validation planning converts requirements, hazards, threats, and stakeholder needs into an executable, traceable assurance program. By selecting methods and environments by risk, defining measurable acceptance criteria and entry and exit gates, validating the models that stand in for hardware, planning statistically sound evidence, and managing evidence and change continuously, teams can demonstrate that a cyber-physical system is both built correctly and fit for its purpose across a long operational life. Numerical values, standards clauses, and tool capabilities in this material are illustrative and vary by domain, version, and jurisdiction, so confirm them against current publications and project-specific risk assessments.

**Related Topics**

- Hardware-in-the-Loop and Virtual Commissioning Test Environments
- Fault Injection and Robustness Testing
- Statistical Testing, Confidence Bounds, and Reliability Demonstration
- Model and Simulator Validation and Credibility Assessment
- Safety Case Development and Independent Assessment
- Security Testing for Industrial Systems (IEC 62443, Penetration Testing, Fuzzing)
- Verification of ML-Enabled CPS Components and Operational Design Domains
- Model-Based Testing and Formal Verification
- Continuous Verification, Runtime Monitoring, and Shadow Deployment
- Factory and Site Acceptance Testing (FAT/SAT) and Commissioning