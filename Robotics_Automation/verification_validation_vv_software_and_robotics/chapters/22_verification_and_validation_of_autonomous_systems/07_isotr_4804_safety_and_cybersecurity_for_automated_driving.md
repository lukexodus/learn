## ISO/TR 4804 Safety and Cybersecurity for Automated Driving


### Overview

**ISO/TR 4804:2020**, titled *"Road vehicles: Safety and cybersecurity for automated driving systems: Design, verification and validation"*, is a **Technical Report** (not a normative standard) published by ISO in December 2020. It was developed by ISO/TC 22/SC 32 (Electrical and electronic components and general system aspects) and consolidates the industry-derived guidance of the 2019 white paper **"Safety First for Automated Driving" (SaFAD)**, authored jointly by eleven organizations: Aptiv, Audi, Baidu, BMW, Continental, Daimler, FCA, HERE, Infineon, Intel, and Volkswagen (with contributions from others in later iterations).

A Technical Report carries **informative** guidance. It contains no "shall" requirements that a product can be certified against; its role is to describe an *approach*, a set of principles, and a body of recommended practices for developing, verifying, and validating SAE Level 3 and Level 4 automated driving systems (ADS), while explicitly linking safety and cybersecurity engineering.

**Key Points**

- ISO/TR 4804 is a **guidance document**, not a certifiable standard. Conformance claims cite it as a reference framework rather than a compliance target.
- Its scope is **SAE J3016 Level 3 and Level 4** automated driving systems on road vehicles (Level 5 is not in scope; Levels 1 and 2 are covered by other guidance).
- It integrates **functional safety (ISO 26262)**, **safety of the intended functionality (ISO/PAS 21448, now ISO 21448)**, and **cybersecurity (SAE J3061 / ISO/SAE 21434)** into a single development and V&V perspective.
- It introduces **safety-by-design principles** (for example, a "positive risk balance" target, fail-operational architecture, and layered redundancy) and a **V&V methodology** built on multi-pillar evidence: simulation, proving-ground testing, and real-world testing.
- It is a **predecessor and companion** to later work: ISO/TS 5083 (Safety for automated driving systems: Design, verification and validation), which was under development as a successor consolidating and formalizing this material, and UL 4600 (safety case approach). Publication status and content of successor documents should be verified against current ISO catalogs [Inference: ISO/TS 5083 is intended to supersede or supplement ISO/TR 4804, but readers must confirm the current status].
- Clause structure, numeric examples, and interpretations differ across the source white paper and the ISO edition; exact clause numbers cited from memory should be verified against the published document.

---

### Scope, Positioning, and Relationship to Other Documents

#### Scope

| Aspect | Coverage |
| --- | --- |
| **Vehicle type** | Road vehicles (passenger cars and light commercial vehicles are the primary reference) |
| **Automation levels** | SAE J3016 Level 3 (conditional automation) and Level 4 (high automation) |
| **Lifecycle** | Concept, design, verification, validation, and (to a limited extent) operation and field monitoring |
| **Topics** | Safety, cybersecurity, functional architecture, ODD, V&V strategy, data and ML considerations, HMI, operations |
| **Out of scope** | Level 5, detailed regulatory compliance, country-specific homologation, specific tool selection |

#### Positioning in the Standards Landscape

| Document | Type | Focus | Relationship to ISO/TR 4804 |
| --- | --- | --- | --- |
| **ISO 26262** | International Standard | Functional safety of E/E systems (faults, ASIL) | Referenced for fault-related safety; TR 4804 extends the viewpoint to ADS-specific issues |
| **ISO 21448 (SOTIF)** | International Standard | Safety of the intended functionality; performance limitations and triggering conditions | Referenced for non-fault hazards; TR 4804 applies it to ADS |
| **ISO/SAE 21434** | International Standard | Automotive cybersecurity engineering | TR 4804 adopts security-for-safety perspective; refers to SAE J3061 (predecessor) and 21434 |
| **SAE J3016** | Recommended practice | Taxonomy of driving automation levels and terminology | Provides the level definitions (L3, L4) used for scope |
| **UL 4600** | Standard for evaluation of autonomous products | Safety-case-based evaluation | Complementary: UL 4600 specifies what a safety case must address; TR 4804 gives design/V&V guidance that can serve as evidence content |
| **ISO 34501/34502/34503** | International Standards (series) | Scenario-based safety evaluation, terminology, ODD taxonomy | Provide scenario and ODD frameworks that support TR 4804's V&V methods |
| **IEEE 2846** | Standard | Assumptions for reasonably foreseeable behavior of other road users | Supports formal models and assumptions |
| **UN R157 (ALKS)** | Regulation | Automated Lane Keeping Systems (L3, highway) | Regulatory requirements; TR 4804 principles align with its safety-management and validation expectations |
| **UNECE WP.29 / R155 / R156** | Regulations | Cybersecurity management system and software update management | Regulatory context for the security parts of TR 4804 |
| **ISO/TS 5083** | Technical Specification | Safety for ADS: design, V&V (successor consolidation) | Later, more formal treatment of similar content [verify status] |
| **SAE J3131** | Recommended practice | Automated driving reference architecture | Architecture reference; complementary |

```mermaid
flowchart TD
    A[ISO/TR 4804: guidance for L3/L4 ADS] --> B[Safety by design principles]
    A --> C[Functional architecture]
    A --> D[Verification and validation approach]
    A --> E[Cybersecurity for safety]
    A --> F[Operations and field monitoring]
    B --> G[ISO 26262: faults]
    B --> H[ISO 21448: SOTIF]
    E --> I[ISO/SAE 21434 and SAE J3061]
    D --> J[Scenario-based testing: ISO 34502]
    D --> K[Safety case: UL 4600]
    C --> L[SAE J3131 reference architecture]
    F --> M[UN R155 and R156]
```

---

### Core Philosophy and Safety-by-Design Principles

The report is organized around a set of high-level principles that shape the development approach. These principles, drawn from the SaFAD white paper, express the industry consensus at the time of writing.

#### 1. Positive Risk Balance

The overarching safety goal is that the ADS should, on average, reduce risk relative to a reference (typically the average human driver in the same ODD). This is often called a **positive risk balance**. The report discusses it as a *target concept* rather than a mandated numeric threshold:

- The comparison must be **like-for-like**: same ODD, same exposure, same severity classification.
- The reference risk level must be **defensible** with data; human-driver statistics are biased by location, severity reporting, and vehicle mix.
- Achieving a positive balance does not eliminate the need to address specific unreasonable-risk scenarios.

A simple formal statement of the goal, for a set of severity classes $k$:

$$R_{\text{ADS}} = \sum_{k} \lambda_{k}^{\text{ADS}}\, S_k \;\le\; \sum_{k} \lambda_{k}^{\text{ref}}\, S_k = R_{\text{ref}}$$

where $\lambda_k$ is the event rate per unit exposure for severity class $k$, and $S_k$ its severity weight. The choice of weights and the reference rates are normative decisions, not technical facts, and require documented justification.

#### 2. Safety by Design (Layered, Fail-Operational Architecture)

Because an L3/L4 system cannot rely on a driver as fallback (or, for L3, can rely on the driver only after a transition demand with adequate time), the ADS must **remain capable of achieving a safe state** after a fault. The report therefore advocates:

- **Fail-operational or fail-degraded** behavior appropriate to the ODD and the required **minimal risk condition (MRC)**.
- **Redundancy and diversity** for safety-relevant sensing, computing, communication, and actuation paths.
- **Independence** between the primary function and its safety monitors (freedom from interference, separate power, separate compute where justified).

#### 3. Minimal Risk Maneuver and Minimal Risk Condition

- **Minimal Risk Condition (MRC):** a stable, stopped state (or otherwise reduced-risk state) achieved after a failure or ODD exit.
- **Minimal Risk Maneuver (MRM):** the maneuver that transitions the vehicle to the MRC (for example, controlled stop in lane, shoulder stop).
- The MRC/MRM must be designed for the ODD; a stop in lane on a high-speed highway may itself be hazardous, so the appropriate MRM depends on context.

#### 4. Precise ODD Definition and Monitoring

The ODD is a foundation of the safety argument. The report emphasizes that the ODD must be:

- **Specified** with sufficient precision to be verifiable (road types, speed range, weather, lighting, traffic conditions, geography).
- **Monitored** at runtime so the system detects approaching or crossing ODD boundaries and responds (handover for L3, MRM for L4).
- **Mapped to test coverage:** each ODD attribute combination should be traceable to V&V evidence.

#### 5. Verification and Validation Through Multiple Pillars

No single method suffices; the report advocates a combination of complementary methods, discussed below.

#### 6. Security as a Prerequisite for Safety

A successful cyberattack can defeat safety mechanisms (spoofed sensors, manipulated commands, corrupted maps or software). Therefore, security engineering is treated as part of the safety argument rather than a separate concern.

#### 7. Continuous Improvement and Field Monitoring

Post-deployment data feeds back into the safety argument: incident analysis, near-miss detection, and updates under a controlled change-management process.

---

### Functional Architecture of an Automated Driving System

The report presents a generic functional architecture used to structure safety analysis. Although implementations vary, the logical decomposition is widely used.

```mermaid
flowchart LR
    subgraph Sense
        S1[Environment sensors: camera, radar, lidar, ultrasonic]
        S2[Localization: GNSS, IMU, HD map]
        S3[Vehicle state sensors]
        S4[V2X and connectivity]
    end
    subgraph Understand
        P1[Perception and sensor fusion]
        P2[Environment model and localization]
        P3[Prediction of other agents]
    end
    subgraph Decide
        D1[Mission and behavior planning]
        D2[Trajectory planning]
        D3[Safety monitor / safety envelope]
        D4[ODD monitor and MRM manager]
    end
    subgraph Act
        A1[Vehicle motion control]
        A2[Actuators: steering, brake, powertrain]
        A3[HMI and driver/passenger interface]
    end
    S1 --> P1
    S2 --> P2
    S3 --> P2
    S4 --> P2
    P1 --> P2 --> P3 --> D1 --> D2 --> A1 --> A2
    P2 --> D3
    D2 --> D3 --> A1
    D4 --> D1
    D4 --> A1
    A3 <--> D1
```

#### Layered Functional Blocks and Their Safety Concerns

| Block | Primary Function | Typical Safety Concerns |
| --- | --- | --- |
| **Sensing** | Acquire raw environment and vehicle data | Sensor degradation (weather, contamination), blind spots, spoofing, common-cause failures |
| **Perception / fusion** | Detect and classify objects, free space, lanes, signs | Missed detections, false positives, misclassification, ML performance limits, latency |
| **Localization and mapping** | Determine ego pose relative to map/world | Drift, GNSS loss, map errors or outdated maps, spoofing |
| **Prediction** | Anticipate other agents' behavior | Uncertainty, multimodal futures, unusual behaviors |
| **Planning** | Choose maneuvers and trajectories | Unsafe or infeasible trajectories, oscillation, deadlock, rule violations |
| **Control** | Execute trajectories via actuators | Tracking error, actuator saturation, delay |
| **Safety monitor** | Independently check for unsafe planned or actual behavior (for example, envelope checks) | Monitor false alarms and misses; independence from the primary planner |
| **ODD monitor / MRM manager** | Track ODD conditions and orchestrate degraded modes | Incorrect ODD assessment, MRM feasibility |
| **HMI** | Communicate with occupants and, for L3, manage transition demands | Mode confusion, delayed driver response, misuse |
| **Platform (compute, network, power)** | Provide execution resources | Hardware faults, timing violations, communication faults, power loss |

#### Redundancy Concepts

| Concept | Description | Example |
| --- | --- | --- |
| **Sensor redundancy** | Multiple sensors observing the same region | Camera + radar + lidar in the forward field |
| **Diverse redundancy** | Different technologies or algorithms to avoid common-cause failure | Independent perception pipelines with different training data |
| **Computational redundancy** | Duplicate or lockstep processing, or a simpler independent channel | Main compute + independent safety controller |
| **Actuator redundancy** | Backup brake and steering paths | Secondary braking unit, dual-circuit steering |
| **Power and communication redundancy** | Separate power supplies and networks | Dual power nets, redundant Ethernet rings |
| **Functional degradation** | Reduced capability rather than complete loss | Speed-limited operation with reduced perception |

**Fail-operational time window.** After a fault, the system must continue to provide safe operation for at least the time needed to reach the MRC. If $t_{\text{MRM}}$ is the time to complete the minimal risk maneuver and $t_{\text{det}}$ the fault detection and reaction time, the residual capability must be sustained for

$$t_{\text{FO}} \ge t_{\text{det}} + t_{\text{MRM}}$$

which drives redundancy and diagnostic coverage requirements for each safety-critical path.

---

### Safety Concepts: Fault-Based and Non-Fault-Based Hazards

The report clearly distinguishes two classes of hazard sources, which map to two standards.

| Hazard Source | Description | Governing Framework | Typical Measures |
| --- | --- | --- | --- |
| **Systematic and random hardware/software faults** | Component failures, software bugs | ISO 26262 (ASIL assignment, safety mechanisms, diagnostic coverage) | Redundancy, diagnostics, safe states, rigorous process |
| **Functional insufficiencies / performance limitations** | System works as designed but the design is inadequate for a situation (sensor limits, ML errors, unanticipated scenarios) | ISO 21448 (SOTIF) | Scenario analysis, triggering-condition mitigation, validation campaigns, monitoring |
| **Malicious or unintended external interference** | Attacks, spoofing, misuse | ISO/SAE 21434, SAE J3061, UN R155 | Threat analysis (TARA), secure design, intrusion detection, updates |
| **Foreseeable misuse and human factors** | Driver/occupant errors, mode confusion | Human factors engineering, SOTIF | HMI design, driver monitoring |

#### ASIL and the Autonomous Context

ISO 26262 assigns **ASIL (Automotive Safety Integrity Level)** A to D based on severity (S), exposure (E), and controllability (C). For ADS, controllability arguments that rely on a human driver are weakened or absent, which tends to push safety goals toward higher integrity levels (often ASIL D for hazards such as unintended loss of steering or braking) [Inference: the actual ASIL assignment depends on the item definition and HARA; there is no universal rule]. **ASIL decomposition** may split a high-integrity requirement across independent redundant elements (for example, ASIL D = ASIL B(D) + ASIL B(D)), but only with demonstrated independence.

#### SOTIF Area Model Applied to ADS

|  | **Known** | **Unknown** |
| --- | --- | --- |
| **Safe** | Area 1: verified nominal behavior | Area 4: safe by luck, not yet exercised |
| **Unsafe** | Area 2: known hazardous scenarios, mitigated | Area 3: unknown hazardous scenarios |

The V&V objective is to **reduce Areas 2 and 3** to an acceptable residual level, by discovering triggering conditions (moving Area 3 to Area 2), mitigating them, and re-verifying (Area 2 to Area 1).

---

### Operational Design Domain, Dynamic Driving Task, and Fallback

#### Key Terms (Aligned with SAE J3016)

- **Dynamic Driving Task (DDT):** all real-time operational and tactical functions required to operate a vehicle (lateral and longitudinal control, object and event detection and response, maneuver planning).
- **DDT fallback:** response to a system failure or ODD exit to reach a minimal risk condition. At L3, the fallback-ready user is expected to take over after a transition request; at L4, the ADS itself performs the fallback.
- **OEDR (Object and Event Detection and Response):** the subtask of monitoring the environment and responding.

#### Level 3 versus Level 4 Safety Implications

| Aspect | Level 3 | Level 4 |
| --- | --- | --- |
| Driver role | Must be receptive and take over upon request | No driver fallback required within the ODD |
| Fallback responsibility | Driver after transition; ADS must bridge the takeover time | ADS |
| Key safety concerns | Takeover time, driver monitoring, mode awareness, bridging capability | Full fail-operational behavior, MRM achievability, remote assistance |
| HMI weight | High | Lower for passengers, higher for remote operations |

**Transition demand timing (L3).** The ADS must continue to operate safely during the takeover window. If $t_{\text{TOR}}$ is the transition-of-control request lead time and $t_{\text{resp}}$ the driver's response time (a distribution rather than a constant), the design must ensure the vehicle stays in a safe state for at least the $p$-th percentile of $t_{\text{resp}}$, or else transition to MRM automatically if the driver does not respond. The percentile choice is a justified safety decision, informed by human-factors studies.

---

### Verification and Validation Approach

The report's V&V section is one of its most cited parts. It frames V&V as a **multi-pillar** effort in which each method contributes different evidence and covers different weaknesses.

#### Pillars of Evidence

| Pillar | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Analysis and review** | HARA, FMEA/FTA, STPA, SOTIF analysis, design and code reviews, formal methods | Systematic, early, explainable | Limited by completeness of models and reviewer imagination |
| **Simulation (virtual testing)** | MIL, SIL, HIL, scenario-based simulation at scale | Scalable, safe, repeatable, rare scenarios | Fidelity limits, credibility must be established |
| **Proving-ground testing** | Controlled physical tests with targets and dummies | Physical realism, controlled critical scenarios | Costly, limited scenario variety |
| **Public-road testing** | Real-world driving (with safety drivers or in shadow mode) | True exposure and diversity, discovers unknown scenarios | Rare events seldom occur; expensive; safety risk |
| **Field operation monitoring** | Post-release data, incident analysis | Continuous, real exposure | Reactive; requires infrastructure and privacy handling |

The report stresses that the balance among pillars is a design decision that must be justified in the safety argument, and that the **credibility of simulation** (validated against real data) is critical when it carries a large share of the evidence.

#### Scenario-Based Testing

The report adopts the **functional / logical / concrete scenario** hierarchy and recommends scenario-based testing to address the statistical infeasibility of pure mileage-based validation. Scenarios derive from:

- **Knowledge-driven sources:** hazard analysis, regulations, standards, expert workshops.
- **Data-driven sources:** naturalistic driving data, accident databases, fleet logs.
- **Generated sources:** combinatorial, search-based, and importance-sampling-based generation for edge and corner cases.

Coverage arguments span the ODD, scenario classes, parameter space, and requirements. The statistical limit motivating this approach: to demonstrate with confidence $1-\alpha$ that a failure rate is below $\lambda_0$ using failure-free exposure $T$ (assuming a Poisson process, stationarity, and representative exposure),

$$T \ge \frac{-\ln \alpha}{\lambda_0}$$

For $\alpha = 0.05$ and $\lambda_0 = 10^{-8}$ per hour, this gives $T \approx 3\times 10^{8}$ hours, which is infeasible to accumulate by road testing alone; hence the combination of methods. The assumptions behind the calculation must themselves be justified.

#### Validation of Perception and Machine Learning Components

The report acknowledges ML-based perception as a central challenge and recommends:

- **Data specification and management:** representativeness of training and test data relative to the ODD; coverage of weather, lighting, geography, object types and appearances.
- **Independence of training and validation datasets,** to avoid overestimating performance.
- **Performance metrics** tied to safety requirements (for example, detection recall by distance and occlusion class, not only aggregate mean average precision).
- **Uncertainty estimation and runtime monitoring** (out-of-distribution detection, confidence checks, cross-sensor consistency).
- **Redundancy and diversity** in perception paths.
- **Robustness analysis** (sensor noise, adversarial perturbation, environmental degradation).
- **Traceability** from safety requirements through data to model to verification.

**Example: safety-relevant perception metric for a pedestrian-detection requirement.**

```python
import numpy as np

def recall_by_range(distances, detected, bins=(0, 20, 40, 60, 80)):
    """Recall of ground-truth pedestrians per distance bin with Wilson 95% lower bound."""
    distances = np.asarray(distances)
    detected = np.asarray(detected, dtype=bool)
    out = []
    z = 1.96
    for lo, hi in zip(bins[:-1], bins[1:]):
        mask = (distances >= lo) & (distances < hi)
        n = int(mask.sum())
        if n == 0:
            out.append((lo, hi, n, None, None))
            continue
        k = int(detected[mask].sum())
        p = k / n
        denom = 1 + z**2 / n
        centre = p + z**2 / (2 * n)
        margin = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2))
        lower = (centre - margin) / denom
        out.append((lo, hi, n, p, lower))
    return out

# Each requirement (for example, recall >= 0.999 at 0 to 40 m) is judged against the
# LOWER confidence bound, not the point estimate, because small samples overstate performance.
```

Judging against a confidence lower bound rather than a point estimate is a practical way to avoid overclaiming from limited data.

#### Simulation Credibility

Because simulation carries much of the evidence, the report emphasizes **credibility assessment**:

- **Verification of the simulator** (implementation matches its specification).
- **Validation against reality:** compare simulated and measured outcomes (sensor outputs, vehicle dynamics, actor behavior) for a set of representative scenarios.
- **Fitness for purpose:** a simulator may be credible for one claim (for example, planning logic) but not another (for example, lidar performance in rain).
- **Uncertainty quantification** for model parameters.
- **Tool qualification** consistent with the applicable functional-safety process.

#### Regression, Change Management, and Re-Validation

Software updates change behavior; the report calls for **impact analysis** that links each change to affected claims and evidence, with **re-verification** proportional to the impact. Fast release cycles require automation (continuous integration with scenario regression suites) and disciplined configuration management.

```mermaid
flowchart TD
    A[Safety goals and requirements from HARA and SOTIF analysis] --> B[Design and implementation]
    B --> C[Verification: reviews, analysis, unit and integration tests]
    C --> D[Virtual validation: scenario-based simulation]
    D --> E[Proving-ground validation]
    E --> F[Public-road validation and shadow mode]
    F --> G[Safety argument and release decision]
    G --> H[Field operation and monitoring]
    H -->|incidents, near-misses, new scenarios| A
    D -.->|credibility loop| E
    F -.->|exposure data| D
```

---

### Cybersecurity Integrated with Safety

#### Why Security Matters for Safety

An ADS is a connected cyber-physical system with many attack surfaces: sensors, V2X and cellular links, over-the-air (OTA) updates, diagnostic ports, supply-chain components, backend infrastructure, and maps. A successful attack can create hazards that no fault-based or performance-limitation analysis anticipates.

#### Attack Surfaces and Example Threats

| Surface | Example Threat | Safety Consequence |
| --- | --- | --- |
| **Sensors** | GNSS spoofing, lidar/radar spoofing or jamming, camera blinding, adversarial patches | Wrong localization or perception, missed or phantom objects |
| **Wireless interfaces (V2X, cellular, Wi-Fi, Bluetooth)** | Message injection, replay, denial of service | False hazard information, disrupted coordination |
| **OTA update channel** | Malicious or corrupted software | Compromised control logic |
| **In-vehicle network (CAN, Ethernet)** | Message spoofing, bus flooding | Unauthorized actuator commands |
| **Diagnostic and service interfaces** | Unauthorized access, tampering | Persistent compromise, parameter manipulation |
| **Backend and cloud** | Data breach, map poisoning, fleet-wide attack | Systemic hazards across the fleet |
| **Supply chain** | Compromised component or open-source library | Hidden vulnerabilities |
| **ML pipeline** | Data poisoning, model extraction, backdoors | Corrupted behavior triggered by specific inputs |

#### Security Engineering Process

The report aligns with the **threat analysis and risk assessment (TARA)** approach of ISO/SAE 21434 and its predecessor SAE J3061:

1. **Asset identification:** safety-relevant assets (for example, actuator commands, perception data, software integrity).
2. **Threat scenario and attack path analysis:** who could attack how (STRIDE, attack trees, attack-feasibility rating).
3. **Impact rating:** safety, financial, operational, privacy impact.
4. **Risk determination and treatment:** avoid, reduce, share, accept.
5. **Cybersecurity goals and requirements** flowing into the architecture.
6. **Implementation of controls,** then **verification** (penetration testing, fuzzing, code analysis).
7. **Post-development:** vulnerability monitoring, incident response, and update management.

A simple risk formulation used in TARA:

$$\text{Risk} = f(\text{Impact}, \text{Attack Feasibility})$$

where attack feasibility combines factors such as required expertise, time, equipment, knowledge of the item, and window of opportunity. Rating tables and combination rules differ by method; use the scheme defined in the applicable standard.

#### Security Controls for Safety-Critical ADS Functions

| Control Category | Examples |
| --- | --- |
| **Secure architecture** | Segmentation of safety and non-safety domains, gateways, least privilege, defense in depth |
| **Authentication and integrity** | Secure boot, signed software, message authentication (for example, SecOC-style), hardware security modules |
| **Confidentiality** | Encryption of sensitive data in transit and at rest |
| **Sensor security** | Plausibility checks, sensor fusion cross-validation, GNSS anti-spoofing measures, signal authentication where available |
| **Monitoring and detection** | Intrusion detection systems, anomaly detection on bus and behavior, logging |
| **Resilience** | Safe degradation upon detected attack; the safety monitor must not depend on compromised inputs |
| **Update management** | Secure OTA with rollback, staged rollout, verification |
| **Supply chain assurance** | SBOM (software bill of materials), vendor security requirements, vulnerability tracking |

#### Interplay and Conflicts Between Safety and Security

| Interaction | Explanation | Resolution Approach |
| --- | --- | --- |
| **Security enables safety** | Compromised integrity invalidates safety mechanisms | Include security goals in the safety argument; treat security failures as potential causes of hazardous events |
| **Safety mechanisms as attack surface** | Diagnostic and update interfaces used for safety can be abused | Authenticate and restrict access to safety-relevant interfaces |
| **Timing conflicts** | Cryptographic processing adds latency to safety-critical paths | Budget latency in the response time; use hardware acceleration |
| **Availability versus lockdown** | Security response (shutdown, lockout) may reduce safety availability | Define safe security reactions (for example, MRM rather than abrupt disablement) |
| **Fail-safe vs fail-secure** | Different priorities upon failure | Explicit co-engineering trade-off analysis |
| **Update urgency** | Security patches need fast deployment; safety needs validation | Risk-based update process with regression testing |

A **co-engineering** process shares hazard and threat analyses, cross-checks results (a threat scenario may cause a safety hazard, and a safety mechanism may introduce a vulnerability), and maintains joint traceability. Methods such as **STPA-Sec**, combined safety-security fault trees, and the STRIDE-per-hazard approach are used in practice.

---

### Human Factors, HMI, and Misuse

#### Level 3 Considerations

- **Driver monitoring:** verifying driver availability (eyes, hands, posture) so the takeover assumption holds.
- **Transition demand design:** multimodal cues, sufficient lead time, escalation strategy if the driver does not respond (MRM).
- **Mode awareness:** clear indication of automation state; avoiding mode confusion.
- **Over-trust and complacency:** behavior adaptation over time; design and communication to discourage misuse.

#### Level 4 Considerations

- **Passenger interaction:** emergency stop and communication, reassurance, clear MRC state indication.
- **Interaction with other road users:** external HMI (intent signaling), yielding behavior, emergency vehicle response.
- **Remote assistance:** define what remote operators may and may not do; latency and connectivity limits must be reflected in the safety argument (remote operators should provide guidance, not real-time control, unless this is explicitly assured).
- **First responders and maintenance personnel:** procedures for safely approaching and immobilizing an automated vehicle.

#### Foreseeable Misuse

Analysis of foreseeable misuse (for example, activating the system outside the ODD, ignoring warnings, tampering with driver monitoring) feeds into hazard analysis and design mitigations.

---

### Data, Maps, and Connectivity

- **HD maps and map data** are safety-relevant inputs when the system relies on them; the report covers map data quality (accuracy, completeness, freshness), update processes, and fallback when maps are missing or wrong.
- **V2X and cloud data** can extend perception but should not be a single point of dependency for safety unless the argument justifies it; plausibility checking and graceful degradation on link loss are expected.
- **Event data recording:** logging data needed for incident analysis, subject to privacy regulation; time synchronization and integrity protection of logs support blame analysis and field feedback.
- **Data governance for ML:** dataset versioning, labeling quality assurance, drift monitoring, and reproducibility.

---

### Safety Argument and Documentation

ISO/TR 4804 supports the construction of a **safety argument** (safety case), consistent with the assurance-case approach also used by UL 4600. Typical content:

| Element | Content |
| --- | --- |
| **Top-level claim** | The ADS achieves an acceptable level of risk within its ODD |
| **Risk acceptance criteria** | Definition and justification (positive risk balance or other) |
| **Item definition and ODD** | System boundaries, functions, operating conditions |
| **Hazard and risk analysis** | HARA, SOTIF analysis, TARA, misuse analysis |
| **Safety and security concept** | Architecture, redundancy, monitors, MRM, security controls |
| **V&V evidence** | Analysis, simulation, test results with coverage argument |
| **Confidence argument** | Independence, simulator credibility, competence, tool qualification |
| **Safety management** | Organization, culture, processes, change management |
| **Field monitoring plan** | Metrics, thresholds, feedback into the case |
| **Residual risk and limitations** | Known gaps, explicit assumptions |

The safety argument is treated as a **living document** that is updated as evidence, field data, and system changes accumulate. Notation (for example, GSN or CAE) is a project choice.

**Example: GSN-style top-level decomposition (textual).**



```
G1  The ADS poses no unreasonable risk within its ODD
|-- C1  ODD specification and operational concept
|-- C2  Risk acceptance criteria and their justification
|-- S1  Argue over hazard sources: faults, insufficiencies, security, misuse
|-- G2  Fault-related hazards mitigated (ISO 26262 evidence)
|-- G3  Functional insufficiencies mitigated (SOTIF evidence, scenario coverage)
|-- G4  Security threats mitigated (TARA, controls, testing)
|-- G5  Foreseeable misuse and human-factors risks mitigated
|-- G6  Safety management and field feedback effective
|-- G7  Evidence is trustworthy (simulator credibility, independence, competence)
```

---

### Applying ISO/TR 4804: A Worked Example

**System:** a Level 4 automated valet-parking and highway-pilot shuttle (illustrative) operating in a geo-fenced urban campus ODD with speed ≤ 30 km/h, daylight and dusk, dry or light rain.

**1. Item definition and ODD.** Specify road types (campus roads, parking areas), actors (pedestrians, cyclists, service vehicles), speed limit, weather, lighting, and map coverage. Define ODD monitors (weather sensing, geofence, map validity).

**2. Hazard and threat analysis.**

| Hazard / Threat | Source | Example Safety Goal |
| --- | --- | --- |
| Collision with pedestrian due to missed detection | Perception limitation (SOTIF) | Avoid collisions with pedestrians in ODD |
| Loss of braking during operation | Hardware fault (ISO 26262) | Maintain ability to stop within specified distance |
| GNSS spoofing causing localization error | Attack (TARA) | Detect implausible localization and enter MRM |
| Malicious OTA update | Attack (TARA) | Only authenticated, verified software may execute |
| Passenger opening a door during motion | Foreseeable misuse | Prevent door release when vehicle is not stopped |
| Remote operator sends unsafe command | Human error | Remote input is advisory and validated by onboard safety monitor |

**3. Architecture.** Diverse perception channels (camera + lidar + radar), independent safety monitor with envelope checks, redundant braking, dual power supply, secure gateway between the automated driving domain and the connectivity domain, hardware security module for secure boot and message authentication, MRM manager implementing stop in a designated safe area.

**4. V&V plan.**

| Evidence | Target |
| --- | --- |
| FMEA and fault injection | Fault-handling claims (brake fault, sensor dropout, compute fault) |
| Scenario catalog and simulation campaign (with edge and corner cases) | Coverage of ODD attribute combinations and pedestrian interaction scenarios |
| Simulator credibility study | Validate against 50 physical replay scenarios (number illustrative) |
| Proving-ground tests | Critical pedestrian crossing, occlusion, low friction |
| Perception dataset validation | Recall by distance and occlusion class with confidence lower bounds |
| Penetration tests and fuzzing | Interfaces: V2X, diagnostics, OTA |
| Shadow-mode operation | Detect unknown scenarios; refine catalog |
| Limited-ODD pilot operation with monitoring | Field feedback before scaling |

**5. Release criteria and monitoring.** Define thresholds such as maximum allowed rate of MRM activations, assumption-violation events, and perception anomaly rates; exceeding a threshold triggers analysis and operational restriction.

**Illustrative summary output.**

| Item | Illustrative Value |
| --- | --- |
| Hazard analysis items | 62 (safety goals: 9) |
| Threat scenarios assessed | 41 (12 requiring controls with safety impact) |
| Scenario-based simulation runs | 1.2 million logical-scenario instances |
| Failures found and closed before release | 214 (3 remaining open with documented restrictions) |
| Proving-ground tests | 180 |
| Independent assessment findings | 17 (all dispositioned) |

These values are illustrative and are not measurements of any real system.

---

### Comparison: ISO/TR 4804, UL 4600, and ISO 21448 Perspectives

| Aspect | ISO/TR 4804 | UL 4600 | ISO 21448 (SOTIF) |
| --- | --- | --- | --- |
| **Type** | Technical Report (informative guidance) | Standard for safety case evaluation | International Standard (process and guidance for SOTIF) |
| **Focus** | Design, V&V approach for L3/L4 ADS, safety plus cybersecurity | Requirements on what a safety case must address (any autonomous product) | Hazards from functional insufficiencies and misuse |
| **Prescriptiveness** | Guidance and principles | Goal-based | Process-oriented with normative activities |
| **Domain** | Road vehicles | Any autonomous product | Road vehicles |
| **Cybersecurity treatment** | Explicit integration with safety | Addressed as a topic in the case | Not primary (refers to security standards) |
| **Assessment** | No certification target | Supports independent assessment of the case | Used as process reference |
| **Typical use** | Framework for engineering and V&V planning | Structure and evaluate the overall safety argument | Drive scenario discovery and mitigation for insufficiencies |

They are best used **together**: ISO 26262 and ISO 21448 supply the engineering processes, ISO/SAE 21434 supplies the security process, ISO/TR 4804 provides the ADS-specific integration and V&V guidance, and UL 4600 (or a comparable approach) supplies the safety-case structure and evaluation criteria.

---

### Limitations and Criticisms

- **Informative, not certifiable:** as a Technical Report it gives no pass/fail criteria; two organizations may follow it in very different ways and claim alignment.
- **Industry-consortium origin:** the underlying white paper reflects the participating companies' perspectives; independence and completeness for other stakeholders (regulators, smaller developers, non-automotive robotics) may vary.
- **Level 3/4 focus:** does not directly address Level 5, off-road, or non-automotive autonomy (though the principles transfer).
- **High-level treatment of ML:** it acknowledges perception and ML challenges but does not provide detailed, accepted evidence recipes; later work (ISO/PAS 8800 on AI safety in road vehicles, AMLAS, and research) elaborates this [verify the status and content of newer standards].
- **No numeric acceptance criteria:** the "positive risk balance" target requires defining and defending a reference, which is difficult and contested.
- **Temporal drift:** technology, regulations (UN R157, R155, R156, regional rules), and standards (ISO 34502, ISO/TS 5083, ISO/SAE 21434) evolve; details in the 2020 report may lag current practice.
- **Statistical limits remain:** the multi-pillar approach reduces but does not eliminate the residual-risk uncertainty from rare, unforeseen scenarios.
- **Safety-security co-engineering is difficult in practice:** organizational separation between safety and security teams, differing risk metrics, and tooling gaps make integrated analysis costly.
- **Behavior of implementations varies:** applying the report's principles yields different architectures and evidence sets; comparisons across products need care.

---

### Practical Checklist for Using ISO/TR 4804 in a V&V Program

1. **Establish scope and automation level** (L3 vs L4), item definition, and a monitorable ODD.
2. **Define risk acceptance criteria** and justify the reference (positive risk balance or other).
3. **Perform integrated hazard and threat analysis:** HARA (ISO 26262), SOTIF triggering-condition analysis (ISO 21448), TARA (ISO/SAE 21434), misuse analysis; cross-check results.
4. **Design a fail-operational, layered architecture** with independent safety monitor, defined MRC/MRM, redundancy where the analysis requires it, and documented independence arguments.
5. **Allocate V&V across pillars** (analysis, simulation, proving ground, public road, field) with explicit rationale.
6. **Build and maintain a scenario catalog** with coverage arguments (ODD, scenario classes, parameters, requirements, hazards), including edge and corner cases.
7. **Establish simulation credibility** with validation against physical data and documented fitness-for-purpose.
8. **Validate ML and perception** with representative, independent data; report performance with confidence bounds; add runtime monitors and diversity.
9. **Verify security controls** (penetration testing, fuzzing, secure update verification) and confirm safe reactions to detected attacks.
10. **Assess human factors** (driver monitoring and takeover for L3; passenger, remote, and first-responder interaction for L4).
11. **Assemble the safety argument** with a confidence argument; obtain independent review.
12. **Set up field monitoring and change management,** with metrics, thresholds, and regression suites, feeding new evidence back into the case.

---

**Conclusion**

ISO/TR 4804 gives Level 3 and Level 4 automated-driving development a shared vocabulary and a coherent, multi-pillar approach: define a precise and monitorable ODD, design a fail-operational layered architecture with independent monitors and a defined minimal risk maneuver, treat functional insufficiencies and cybersecurity as first-class hazard sources alongside faults, and build evidence through complementary analysis, simulation, proving-ground, public-road, and field-monitoring activities. Its value lies in integrating safety and security into a single engineering and V&V narrative, and in motivating an evidence-based safety argument; its limits are that it is informative rather than certifiable, sets no numeric acceptance criteria, and remains high-level on machine learning. In practice it is most effective when combined with ISO 26262, ISO 21448, ISO/SAE 21434, scenario-based validation, and a safety-case framework such as UL 4600.

**Related Topics**

- SAE J3016 driving-automation levels, DDT, OEDR, and fallback concepts
- ISO 26262 ASIL determination, decomposition, and freedom from interference
- ISO 21448 (SOTIF) triggering-condition analysis and Area 1 to 4 model
- ISO/SAE 21434 and UN R155/R156 cybersecurity and software update management
- ISO/PAS 8800 and AMLAS: safety assurance for machine learning in road vehicles
- ISO 34502 scenario-based safety evaluation and ISO 34503 ODD taxonomy
- Assurance cases and UL 4600 safety-case evaluation
- Responsibility-Sensitive Safety and formal driving models as safety-envelope evidence
- Minimal risk condition design and fail-operational architectures
- Simulation credibility assessment and sim-to-real gap analysis
- STPA-Sec and combined safety-security analysis methods
- Driver monitoring and takeover performance for Level 3 systems
- Field monitoring, incident analysis, and continuous safety-case maintenance