## Software Quality Models (ISO 25010)


A **software quality model** is a structured set of quality characteristics, each refined into sub-characteristics, that gives teams one vocabulary for specifying, measuring, and evaluating quality. **ISO/IEC 25010** is the product quality model in the SQuaRE series (Systems and software Quality Requirements and Evaluation). It replaced ISO/IEC 9126 and is the most widely used reference for deriving non-functional requirements, test objectives, and quality gates. This section covers the current model, how it changed from the 2011 edition, how to measure each characteristic, and how to apply it to robotics and automation software.

---

### Purpose and Scope

- **Requirements:** translate vague wishes ("the robot should be reliable") into named characteristics with measurable targets.
- **Verification and validation:** choose test types and acceptance criteria per characteristic.
- **Quality assurance:** define quality-control criteria and quality gates in the delivery pipeline.
- **Evaluation:** give developers, acquirers, QA staff, and independent evaluators a common reference.

**Key Points**

- The model is a **reference taxonomy**, not a checklist with pass/fail thresholds. It defines *what* to consider; each project must set *how much* is enough.
- The product quality model covers software and ICT (information and communication technology) products. Many characteristics also apply to wider systems, such as a robot cell with hardware, firmware, and operators.

---

### The SQuaRE Family

ISO/IEC 25010 is one part of the ISO/IEC 25000 series. Part numbers and editions change over time, so confirm the current edition before citing one.

| Division | Representative documents | Role |
| --- | --- | --- |
| Quality management | ISO/IEC 25000 | Guide to the series |
| Quality model | 25010 (product quality), 25019 (quality in use), 25012 (data quality), 25002 (model overview and usage) | Defines characteristics |
| Quality measurement | 25020 (framework), 25022 (quality in use), 25023 (product quality), 25024 (data quality) | Defines measures and measurement functions |
| Quality requirements | 25030 | How to specify quality requirements |
| Quality evaluation | 25040 | Evaluation process |

---

### Quality Models in Context

| Model | Era | Structure | Notes |
| --- | --- | --- | --- |
| McCall | 1977 | 11 factors grouped into product operation, revision, transition | Early factor-criteria-metrics hierarchy |
| Boehm | 1978 | Hierarchical tree from general utility down to primitive metrics | Introduced explicit hierarchy of quality |
| FURPS(+) | 1980s | Functionality, Usability, Reliability, Performance, Supportability (+ constraints) | Lightweight, popular in agile requirement checklists |
| Dromey | 1995 | Links quality-carrying code properties to quality attributes | Product-property oriented |
| ISO/IEC 9126 | 2001 | Six characteristics: functionality, reliability, usability, efficiency, maintainability, portability | Predecessor of 25010 |
| ISO/IEC 25010 | 2011, revised 2023 | Product quality plus quality in use | Current international reference |

---

### ISO/IEC 25010:2023 Product Quality Model

The 2023 edition defines nine characteristics. The sub-characteristics listed below total 40.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 650" width="960" height="650" role="img">
<title>ISO/IEC 25010:2023 Product Quality Model (svg_diagram)</title>
<rect x="0" y="0" width="960" height="650" fill="#ffffff" />
<text x="480" y="28" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">ISO/IEC 25010:2023 Product Quality Model (svg_diagram)</text>
<rect x="20" y="50" width="300" height="170" rx="8" fill="#eef2ff" stroke="#4f46e5" stroke-width="1.5" />
<rect x="20" y="50" width="300" height="28" rx="8" fill="#4f46e5" />
<rect x="20" y="64" width="300" height="14" fill="#4f46e5" />
<text x="170" y="69" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Functional suitability</text>
<text x="34" y="98" font-family="sans-serif" font-size="11" fill="#222222">- Functional completeness</text>
<text x="34" y="113" font-family="sans-serif" font-size="11" fill="#222222">- Functional correctness</text>
<text x="34" y="128" font-family="sans-serif" font-size="11" fill="#222222">- Functional appropriateness</text>
<rect x="330" y="50" width="300" height="170" rx="8" fill="#eef2ff" stroke="#4f46e5" stroke-width="1.5" />
<rect x="330" y="50" width="300" height="28" rx="8" fill="#4f46e5" />
<rect x="330" y="64" width="300" height="14" fill="#4f46e5" />
<text x="480" y="69" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Performance efficiency</text>
<text x="344" y="98" font-family="sans-serif" font-size="11" fill="#222222">- Time behaviour</text>
<text x="344" y="113" font-family="sans-serif" font-size="11" fill="#222222">- Resource utilization</text>
<text x="344" y="128" font-family="sans-serif" font-size="11" fill="#222222">- Capacity</text>
<rect x="640" y="50" width="300" height="170" rx="8" fill="#eef2ff" stroke="#4f46e5" stroke-width="1.5" />
<rect x="640" y="50" width="300" height="28" rx="8" fill="#4f46e5" />
<rect x="640" y="64" width="300" height="14" fill="#4f46e5" />
<text x="790" y="69" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Compatibility</text>
<text x="654" y="98" font-family="sans-serif" font-size="11" fill="#222222">- Co-existence</text>
<text x="654" y="113" font-family="sans-serif" font-size="11" fill="#222222">- Interoperability</text>
<rect x="20" y="235" width="300" height="170" rx="8" fill="#fff7e6" stroke="#f59e0b" stroke-width="1.5" />
<rect x="20" y="235" width="300" height="28" rx="8" fill="#f59e0b" />
<rect x="20" y="249" width="300" height="14" fill="#f59e0b" />
<text x="170" y="254" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Interaction capability (was Usability)</text>
<text x="34" y="283" font-family="sans-serif" font-size="11" fill="#222222">- Appropriateness recognizability</text>
<text x="34" y="298" font-family="sans-serif" font-size="11" fill="#222222">- Learnability</text>
<text x="34" y="313" font-family="sans-serif" font-size="11" fill="#222222">- Operability</text>
<text x="34" y="328" font-family="sans-serif" font-size="11" fill="#222222">- User error protection</text>
<text x="34" y="343" font-family="sans-serif" font-size="11" fill="#222222">- User engagement</text>
<text x="34" y="358" font-family="sans-serif" font-size="11" fill="#222222">- Inclusivity</text>
<text x="34" y="373" font-family="sans-serif" font-size="11" fill="#222222">- User assistance</text>
<text x="34" y="388" font-family="sans-serif" font-size="11" fill="#222222">- Self-descriptiveness</text>
<rect x="330" y="235" width="300" height="170" rx="8" fill="#eef2ff" stroke="#4f46e5" stroke-width="1.5" />
<rect x="330" y="235" width="300" height="28" rx="8" fill="#4f46e5" />
<rect x="330" y="249" width="300" height="14" fill="#4f46e5" />
<text x="480" y="254" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Reliability</text>
<text x="344" y="283" font-family="sans-serif" font-size="11" fill="#222222">- Faultlessness</text>
<text x="344" y="298" font-family="sans-serif" font-size="11" fill="#222222">- Availability</text>
<text x="344" y="313" font-family="sans-serif" font-size="11" fill="#222222">- Fault tolerance</text>
<text x="344" y="328" font-family="sans-serif" font-size="11" fill="#222222">- Recoverability</text>
<rect x="640" y="235" width="300" height="170" rx="8" fill="#eef2ff" stroke="#4f46e5" stroke-width="1.5" />
<rect x="640" y="235" width="300" height="28" rx="8" fill="#4f46e5" />
<rect x="640" y="249" width="300" height="14" fill="#4f46e5" />
<text x="790" y="254" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Security</text>
<text x="654" y="283" font-family="sans-serif" font-size="11" fill="#222222">- Confidentiality</text>
<text x="654" y="298" font-family="sans-serif" font-size="11" fill="#222222">- Integrity</text>
<text x="654" y="313" font-family="sans-serif" font-size="11" fill="#222222">- Non-repudiation</text>
<text x="654" y="328" font-family="sans-serif" font-size="11" fill="#222222">- Accountability</text>
<text x="654" y="343" font-family="sans-serif" font-size="11" fill="#222222">- Authenticity</text>
<text x="654" y="358" font-family="sans-serif" font-size="11" fill="#222222">- Resistance</text>
<rect x="20" y="420" width="300" height="170" rx="8" fill="#eef2ff" stroke="#4f46e5" stroke-width="1.5" />
<rect x="20" y="420" width="300" height="28" rx="8" fill="#4f46e5" />
<rect x="20" y="434" width="300" height="14" fill="#4f46e5" />
<text x="170" y="439" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Maintainability</text>
<text x="34" y="468" font-family="sans-serif" font-size="11" fill="#222222">- Modularity</text>
<text x="34" y="483" font-family="sans-serif" font-size="11" fill="#222222">- Reusability</text>
<text x="34" y="498" font-family="sans-serif" font-size="11" fill="#222222">- Analysability</text>
<text x="34" y="513" font-family="sans-serif" font-size="11" fill="#222222">- Modifiability</text>
<text x="34" y="528" font-family="sans-serif" font-size="11" fill="#222222">- Testability</text>
<rect x="330" y="420" width="300" height="170" rx="8" fill="#fff7e6" stroke="#f59e0b" stroke-width="1.5" />
<rect x="330" y="420" width="300" height="28" rx="8" fill="#f59e0b" />
<rect x="330" y="434" width="300" height="14" fill="#f59e0b" />
<text x="480" y="439" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Flexibility (was Portability)</text>
<text x="344" y="468" font-family="sans-serif" font-size="11" fill="#222222">- Adaptability</text>
<text x="344" y="483" font-family="sans-serif" font-size="11" fill="#222222">- Scalability</text>
<text x="344" y="498" font-family="sans-serif" font-size="11" fill="#222222">- Installability</text>
<text x="344" y="513" font-family="sans-serif" font-size="11" fill="#222222">- Replaceability</text>
<rect x="640" y="420" width="300" height="170" rx="8" fill="#fff7e6" stroke="#f59e0b" stroke-width="1.5" />
<rect x="640" y="420" width="300" height="28" rx="8" fill="#f59e0b" />
<rect x="640" y="434" width="300" height="14" fill="#f59e0b" />
<text x="790" y="439" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Safety (new in 2023)</text>
<text x="654" y="468" font-family="sans-serif" font-size="11" fill="#222222">- Operational constraint</text>
<text x="654" y="483" font-family="sans-serif" font-size="11" fill="#222222">- Risk identification</text>
<text x="654" y="498" font-family="sans-serif" font-size="11" fill="#222222">- Fail safe</text>
<text x="654" y="513" font-family="sans-serif" font-size="11" fill="#222222">- Hazard warning</text>
<text x="654" y="528" font-family="sans-serif" font-size="11" fill="#222222">- Safe integration</text>
<rect x="20" y="613" width="14" height="14" fill="#fff7e6" stroke="#f59e0b" />
<text x="42" y="625" font-family="sans-serif" font-size="11" fill="#111111">Renamed or new characteristic in 2023 (Interaction capability, Flexibility, Safety)</text>
<rect x="560" y="613" width="14" height="14" fill="#eef2ff" stroke="#4f46e5" />
<text x="582" y="625" font-family="sans-serif" font-size="11" fill="#111111">Characteristic carried over (sub-characteristics may differ)</text>
</svg>

#### Characteristic Definitions

| Characteristic | What it asks | Typical question in a robotics context |
| --- | --- | --- |
| **Functional suitability** | Does the product provide functions that meet stated and implied needs? Covers completeness, correctness, and appropriateness. | Does the pick-and-place routine handle every required part type, and correctly? |
| **Performance efficiency** | How does it perform relative to the resources used? Covers time behaviour, resource utilization, and capacity limits. | Does the control loop meet its deadline on the target CPU under full load? |
| **Compatibility** | Can it work alongside other products and exchange information? Covers co-existence and interoperability. | Does the vision node interoperate with the PLC over OPC UA without disturbing other processes on the controller? |
| **Interaction capability** | How effectively can users interact with it? Covers recognizing suitability, learning, operating, error protection, engagement, inclusivity, assistance, and self-descriptiveness. | Can a new operator run the teach pendant workflow safely after short training? |
| **Reliability** | Does it perform specified functions under stated conditions for a period of time? Covers faultlessness, availability, fault tolerance, and recoverability. | Does the robot keep a safe state if the wireless link drops, and how fast does it recover? |
| **Security** | Does it protect information and resources against unauthorized use? Covers confidentiality, integrity, non-repudiation, accountability, authenticity, and resistance to attack. | Can an unauthenticated client send motion commands? |
| **Maintainability** | How effectively can it be modified, analyzed, and tested? Covers modularity, reusability, analysability, modifiability, and testability. | Can a motion planner be replaced without touching the safety monitor? |
| **Flexibility** | Can it be adapted, scaled, installed, and replaced across environments? Covers adaptability, scalability, installability, and replaceability. | Can the same stack run on two robot models and scale from 5 to 50 robots? |
| **Safety** | Does it avoid states that endanger life, health, property, or the environment? Covers operational constraint, risk identification, fail safe, hazard warning, and safe integration. | Does the system enter a safe stop when a hazard is detected, and warn operators of residual hazards? |

**Key Points**

- Characteristics are **not independent**. Improving one often costs another, and teams must prioritize explicitly.
- Sub-characteristic names and counts differ between the 2011 and 2023 editions, so state which edition a project uses.

---

### Evolution from the 2011 Edition

- The 2011 edition defined both a quality-in-use model with five characteristics and a product quality model with eight characteristics. [afnor](https://www.boutique.afnor.org/en-gb/standard/iso-iec-250102023/systems-and-software-engineering-systems-and-software-quality-requirements-/xs142401/354193)
- The 2023 edition defines only the product quality model, now with nine characteristics. The quality-in-use model and the model overview moved to separate documents, ISO/IEC 25019 and ISO/IEC 25002. [genorma](https://genorma.com/en/standards/iso-iec-25010-2023/amp)
- The 2023 revision added Safety, renamed Usability to Interaction capability, and renamed Portability to Flexibility. It also added inclusivity, self-descriptiveness, resistance, and scalability as sub-characteristics, replaced user interface aesthetics with user engagement and maturity with faultlessness, and split accessibility into inclusivity and user assistance. [arc42](https://quality.arc42.org/articles/iso-25010-update-2023)

| 2011 characteristic | 2023 characteristic | Sub-characteristic changes |
| --- | --- | --- |
| Functional suitability | Functional suitability | Unchanged |
| Performance efficiency | Performance efficiency | Unchanged |
| Compatibility | Compatibility | Unchanged |
| Usability | **Interaction capability** | Aesthetics became user engagement; accessibility split into inclusivity and user assistance; self-descriptiveness added |
| Reliability | Reliability | Maturity became faultlessness |
| Security | Security | Resistance added |
| Maintainability | Maintainability | Unchanged |
| Portability | **Flexibility** | Scalability added |
| (none) | **Safety** | New characteristic |

---

### Quality in Use

**Quality in use** describes the outcome of using a product in a specific context, so it depends on the user, task, and environment rather than on the product alone.

- ISO/IEC 25019:2023 now holds the quality-in-use model, with three characteristics: Beneficialness, Freedom from Risk, and Acceptability. [arc42](https://quality.arc42.org/standards/iso-25019)
- Freedom from Risk is subdivided into economic risk, environmental and societal risk, health risk, and human life risk.
- The legacy 2011 model used effectiveness, efficiency, satisfaction, freedom from risk, and context coverage.

**Relationship between the two models:** product quality is what the developer builds and can verify directly. Quality in use is what stakeholders experience, and it is validated through trials and field operation. Poor product quality tends to degrade quality in use, but good product quality does not guarantee it, because context, training, and procedures also matter.

---

### Quantifying Quality

ISO/IEC 25023 organizes measurement as **quality measure elements** (raw counts such as failures, hours, and requests) combined by **measurement functions** into measures tied to each sub-characteristic. The formulas below are common, standard forms, not a reproduction of the standard's tables.

| Characteristic | Example measure | Formula or method |
| --- | --- | --- |
| Functional correctness | Proportion of correct functions | $X = 1 - \dfrac{A}{B}$ ($A$ incorrect functions, $B$ functions considered) |
| Time behaviour | Response-time percentiles, jitter, worst-case execution time | Percentiles from measured samples; static or measurement-based WCET analysis |
| Time behaviour (schedulability) | Rate-monotonic utilization bound | $U = \sum_{i=1}^{n} \dfrac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$ (sufficient, not necessary) |
| Reliability | Mean time between failures | $\text{MTBF} = \dfrac{\text{total operating time}}{\text{number of failures}}$ |
| Recoverability | Mean time to repair | $\text{MTTR} = \dfrac{\text{total repair time}}{\text{number of repairs}}$ |
| Availability | Steady-state availability | $A = \dfrac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$ |
| Maintainability | Cyclomatic complexity | $M = E - N + 2P$ (edges, nodes, connected components of the control-flow graph) |
| Testability | Structural coverage | $\dfrac{\text{covered items}}{\text{total items}}$ for statements, branches, or MC/DC conditions |
| Scalability | Parallel speedup limit | Amdahl: $S(n) = \dfrac{1}{(1-p) + p/n}$ for parallelizable fraction $p$ |
| Safety | Probability of dangerous failure per hour (PFH) | Derived from architecture and diagnostic coverage per IEC 61508 or ISO 13849-1 |
| Interoperability | Interface exchange success | $X = \dfrac{A}{B}$ (successfully exchanged data types over required types) |

#### Availability Arithmetic

For components in series (all required) and in parallel (any one suffices):

$$A_{\text{series}} = \prod_{i=1}^{n} A_i \qquad A_{\text{parallel}} = 1 - \prod_{i=1}^{n}\left(1 - A_i\right)$$

| Availability | Allowed downtime per year (8760 h) |
| --- | --- |
| 99.9% | 8.76 hours |
| 99.99% | about 52.6 minutes |
| 99.999% | about 5.26 minutes |

#### Aggregate Scores

A weighted composite is sometimes used for dashboards:

$$Q = \sum_{i=1}^{k} w_i\, q_i, \qquad \sum_{i=1}^{k} w_i = 1,\ \ 0 \le q_i \le 1$$

**Key Points**

- Weights are subjective, and a composite is **compensatory**: a high score in one characteristic can hide a failure in another. For safety-relevant characteristics, use **non-compensatory quality gates** (each must pass independently) instead of, or in addition to, a composite.
- Always report the measurement context (workload, environment, observation window, sample size), because a number without context is not comparable.

---

### Applying the Model in Verification, Validation, and QA

```mermaid
flowchart TD
    A["Define context of use and stakeholders"] --> B["Select relevant characteristics and sub-characteristics"]
    B --> C["Prioritize by hazard and business impact"]
    C --> D["Write measurable quality requirements"]
    D --> E["Choose measures and measurement method"]
    E --> F["Set thresholds as quality gates"]
    F --> G["Plan verification activities per characteristic"]
    G --> H["Execute tests, analysis, reviews, and field trials"]
    H --> I{"All gates satisfied?"}
    I -->|"No"| J["Fix product or renegotiate requirement"]
    J --> H
    I -->|"Yes"| K["Release with documented quality evidence"]
    K --> L["Monitor quality in use in operation"]
    L --> C
```

#### Quality Attribute Scenario Template

A measurable requirement states a source, stimulus, environment, artifact, response, and response measure. This example is illustrative.

| Element | Value |
| --- | --- |
| Quality characteristic | Reliability (fault tolerance, recoverability) |
| Source | Wireless access point failure |
| Stimulus | A mobile robot loses fleet-manager connectivity for 5 seconds |
| Environment | Normal operation, 20 robots active, loaded |
| Artifact | On-board navigation and safety stack |
| Response | Robot continues the current safe trajectory, then stops at the next designated waypoint if the link is not restored |
| Response measure | No collision; stop within 1.5 m of the waypoint; mission resumes within 10 s of link restoration |

#### Verification Activities by Characteristic

| Characteristic | Verification and validation techniques |
| --- | --- |
| Functional suitability | Requirements-based tests, acceptance tests, simulation scenarios, traceability matrices |
| Performance efficiency | Load and stress tests, tracing (for example LTTng or ros2_tracing), cyclictest for real-time latency, WCET analysis |
| Compatibility | Interface and conformance tests, plugfests, co-existence tests on shared controllers |
| Interaction capability | Usability studies, heuristic review, error-injection trials with operators, accessibility checks |
| Reliability | Fault injection, soak tests, chaos experiments, watchdog tests, reliability growth tracking |
| Security | Threat modeling, dependency and SBOM scanning, fuzzing, penetration testing, IEC 62443-aligned reviews |
| Maintainability | Static analysis, complexity and coupling metrics, code review, change-impact analysis, regression-suite health |
| Flexibility | Cross-platform builds, install and upgrade tests, scale tests, hardware-abstraction conformance tests |
| Safety | Hazard analysis (HARA, STPA, FMEA), safety-requirement tracing, fault-tree analysis, safe-state tests, formal verification of critical logic |

#### Evaluation Process (ISO/IEC 25040)

1. Establish the evaluation requirements (purpose, product, characteristics in scope).
2. Specify the evaluation (measures, criteria, decision thresholds).
3. Design the evaluation (plan, resources, schedule).
4. Execute the evaluation (take measurements, apply criteria).
5. Conclude the evaluation (analyze results, report, review).

---

### Robotics and Automation Mapping

| Characteristic | Robotics-specific concerns | Relevant standards and technologies |
| --- | --- | --- |
| Functional suitability | Task coverage, kinematic and motion correctness, calibration accuracy | Task specifications, simulation-based acceptance testing |
| Performance efficiency | Control-loop period and jitter, end-to-end sensor-to-actuator latency, CPU and memory budget, fleet throughput | PREEMPT_RT, DDS quality-of-service profiles, real-time scheduling |
| Compatibility | Fieldbus and PLC integration, middleware versions, co-existence with other nodes on one computer | OPC UA, EtherCAT, ROS 2 |
| Interaction capability | Teach-pendant clarity, operator error protection, alarm comprehensibility, inclusive HMI design | ISO 9241 series, collaborative-robot operating guidance |
| Reliability | MTBF, safe behaviour on sensor or link loss, restart and recovery time, watchdogs | Redundant sensing, heartbeat monitoring, supervision trees |
| Security | Authenticated command channels, secure update, network segmentation, resistance to tampering | IEC 62443, SROS2 |
| Maintainability | Modular node architecture, testable interfaces, diagnosability, logging and replay | Static analysis, MISRA-style coding rules, bag recording |
| Flexibility | Hardware abstraction, portability across robot models, fleet scalability, upgrade and rollback | Containerization, URDF-based robot descriptions, OTA update frameworks |
| Safety | Safe stop, speed and separation monitoring, safety-rated functions, residual hazard warning, safe integration of third-party modules | ISO 10218, ISO 3691-4, ISO 13849-1, IEC 61508, ISO 13482 |

#### Common Trade-offs

| Tension | Example | Typical resolution |
| --- | --- | --- |
| Safety vs. availability | A fail-safe stop on any anomaly reduces uptime | Tune diagnostics; add redundancy so single faults do not force a stop |
| Security vs. performance | Encrypting every control message adds latency | Apply encryption where the threat model requires it; hardware acceleration; measure the latency cost |
| Flexibility vs. performance | A hardware abstraction layer adds indirection | Keep abstraction off the hot path; verify timing budgets after each layer |
| Maintainability vs. real-time determinism | Generic frameworks introduce dynamic allocation | Constrain the real-time core; isolate non-real-time components |
| Interoperability vs. safety | Opening interfaces enlarges the attack and fault surface | Safety-rated boundary with validated, minimal interfaces |

---

### Worked Example: Quality Gate for an AMR Fleet

An autonomous mobile robot (AMR) fleet team encodes selected measures as automated gates. The script computes reliability, performance, and functional-suitability measures from logged data and fails the build when a gate is not met. The thresholds are illustrative.

```python
"""Compute selected ISO/IEC 25010-aligned measures for an AMR fleet and apply quality gates."""
import sys
from math import ceil

WINDOW_H = 720.0  # 30-day observation window

# Reliability inputs: downtime episodes (hours) per robot
robots = {
    "amr-01": [0.5, 1.0],
    "amr-02": [2.0],
    "amr-03": [],
    "amr-04": [0.25, 0.75, 1.5],
}

# Performance inputs: command-to-actuation latency samples (ms)
latency_ms = [4.1, 4.3, 4.0, 4.2, 4.4, 4.1, 4.5, 4.3, 4.2, 4.0,
              4.6, 4.4, 4.3, 4.1, 4.2, 5.2, 4.3, 4.4, 7.9, 4.2]

# Functional suitability inputs
functions_considered = 50
functions_incorrect = 3


def percentile(samples, q):
    """Nearest-rank percentile: the ceil(q/100*n)-th smallest value."""
    ordered = sorted(samples)
    rank = max(1, ceil(q / 100.0 * len(ordered)))
    return ordered[rank - 1]


failures = sum(len(d) for d in robots.values())
downtime = sum(sum(d) for d in robots.values())
uptime = WINDOW_H * len(robots) - downtime

mtbf = uptime / failures if failures else float("inf")
mttr = downtime / failures if failures else 0.0
availability = uptime / (WINDOW_H * len(robots))
func_correctness = 1 - functions_incorrect / functions_considered
p95 = percentile(latency_ms, 95)
p99 = percentile(latency_ms, 99)

# (characteristic, measure, value, comparator, threshold)
gates = [
    ("Reliability",           "Availability",           availability,     ">=", 0.995),
    ("Reliability",           "MTTR (h)",               mttr,             "<=", 2.0),
    ("Reliability",           "MTBF (h)",               mtbf,             ">=", 400.0),
    ("Performance efficiency","Latency p95 (ms)",       p95,              "<=", 5.0),
    ("Performance efficiency","Latency p99 (ms)",       p99,              "<=", 10.0),
    ("Functional suitability","Functional correctness", func_correctness, ">=", 0.95),
]

failed = 0
print(f"{'Characteristic':<24}{'Measure':<24}{'Value':>10}  {'Gate':<10}Result")
for char, name, value, op, limit in gates:
    ok = value >= limit if op == ">=" else value <= limit
    failed += 0 if ok else 1
    print(f"{char:<24}{name:<24}{value:>10.4f}  {op} {limit:<7}{'PASS' if ok else 'FAIL'}")

print(f"\nGates failed: {failed}")
sys.exit(1 if failed else 0)
```

**Output**



```
Characteristic          Measure                      Value  Gate      Result
Reliability             Availability                0.9979  >= 0.995  PASS
Reliability             MTTR (h)                    1.0000  <= 2.0    PASS
Reliability             MTBF (h)                  479.0000  >= 400.0  PASS
Performance efficiency  Latency p95 (ms)            5.2000  <= 5.0    FAIL
Performance efficiency  Latency p99 (ms)            7.9000  <= 10.0   PASS
Functional suitability  Functional correctness      0.9400  >= 0.95   FAIL

Gates failed: 2
```

**Interpretation**

- Fleet-level reliability is acceptable: 6 failures, 6.0 hours of downtime, $\text{MTBF} = 2874/6 = 479$ h, $\text{MTTR} = 1.0$ h, availability about 99.79%.
- The p95 latency gate fails because one outlier sample (5.2 ms) sits at the 95th-percentile rank. With only 20 samples, percentile estimates are coarse, so a real evaluation needs a much larger sample and a stated confidence level.
- Functional correctness is 0.94 against a 0.95 gate, so the build exits non-zero and blocks the release until the three incorrect functions are fixed or the requirement is renegotiated.

#### Pipeline Integration

```yaml
name: quality-gates
on: [pull_request]
jobs:
  quality:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Static analysis (maintainability, reliability)
        run: cppcheck --enable=warning,style,performance --error-exitcode=1 src/
      - name: Unit tests (functional suitability)
        # ENABLE_COVERAGE is a project-defined CMake option
        run: |
          cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug -DENABLE_COVERAGE=ON
          cmake --build build
          ctest --test-dir build --output-on-failure
      - name: Fleet quality gate (reliability, performance efficiency)
        run: python3 tools/quality_gate.py
```

---

### Common Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Treating the model as a checklist | Claiming "ISO 25010 compliance" by listing characteristics | Define measurable targets per characteristic and keep evidence |
| Unmeasurable requirements | "Fast," "secure," "easy to use" with no measure | Use quality attribute scenarios with response measures |
| Composite-score masking | A strong average hides a failing safety or security result | Non-compensatory gates for critical characteristics |
| Ignoring context | Measures taken in a lab do not match field conditions | Record workload and environment; validate quality in use in operation |
| Edition confusion | Mixing 2011 and 2023 terminology in one document | State the edition and map terms explicitly |
| Overlap and double counting | Capacity (performance) and scalability (flexibility) address related concerns | Define each requirement under one characteristic and cross-reference only when needed |
| Metric gaming | Optimizing coverage or complexity numbers instead of quality | Pair metrics with reviews and defect-escape analysis |
| Data quality omitted | Perception or planning data errors treated as software defects | Evaluate data quality with a complementary data quality model |

---

### Best Practices

- Start from **hazards and business risks**, then select the characteristics that matter, instead of covering all nine equally.
- Write each quality requirement in scenario form with a numeric response measure and a measurement method.
- Tie every gate to a **verification technique** and an owner.
- Track trends over releases, since a stable trend is often more informative than a single snapshot.
- Re-validate thresholds against **field data** (quality in use) and update them.
- Document trade-off decisions and the rationale for each prioritization.

**Conclusion**

ISO/IEC 25010:2023 gives engineering teams a shared structure of nine product quality characteristics for turning vague expectations into measurable requirements, verification plans, and quality gates. The 2023 edition adds Safety as an explicit characteristic, which matters directly for robotics and automation, and moves quality-in-use into a separate standard. The model delivers value only when paired with context-specific targets, trustworthy measurement, and non-compensatory gates for safety-critical characteristics.

**Related Topics**

- ISO/IEC 25023 Measures for Product Quality
- ISO/IEC 25019 Quality-in-Use Model and Its Measurement
- ISO/IEC 25012 Data Quality Model
- ISO/IEC 25059 Quality Model for AI Systems
- Quality Attribute Scenarios and Architecture Trade-off Analysis
- Hazard Analysis and Functional Safety Standards (IEC 61508, ISO 13849)
- Technical Debt Measurement and Static Analysis Quality Gates
- Reliability Engineering (MTBF, Fault Trees, Reliability Growth)
- Real-Time Performance Verification (WCET, Schedulability Analysis)
- Usability Evaluation for Operator Interfaces