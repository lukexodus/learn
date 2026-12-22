## Functional and Non-Functional Requirements for CPS


### Overview

A **Cyber-Physical System (CPS)** tightly integrates computation, networking, and physical processes (sensors, actuators, mechanical plants, humans in the loop). In Industry 4.0 settings, examples include smart factories, robotic cells, automated guided vehicles (AGVs), predictive-maintenance platforms, and digital-twin-driven production lines.

Requirements engineering (RE) for CPS is harder than for pure software because:

- The system must satisfy **physical laws and timing constraints**, not just logical correctness.
- **Safety and security** failures can cause injury, equipment damage, or environmental harm.
- The system operates in **uncertain, dynamic environments** (noise, wear, disturbances).
- Requirements span **multiple disciplines** (mechanical, electrical, control, software, network, human factors).
- Lifecycles are **long** (often 10-30 years for industrial equipment), so evolvability and maintainability matter.

A **requirement** is a documented statement of a capability, property, or constraint that the system must satisfy, traceable to a stakeholder need. Requirements are commonly classified as:

- **Functional Requirements (FR):** what the system must *do* (behaviors, functions, services, transformations of inputs into outputs).
- **Non-Functional Requirements (NFR):** how *well* the system must do it, and the constraints under which it operates (also called quality attributes, "-ilities", or extra-functional properties).

**Key Points**

- FRs define **behavior**; NFRs define **quality and constraints** on that behavior.
- In CPS, NFRs (timing, safety, reliability, security) frequently **drive the architecture** more than FRs do.
- The boundary between FR and NFR is not always sharp; many NFRs (e.g., safety) decompose into functional requirements (e.g., "the system shall stop the conveyor when the light curtain is interrupted").
- Every requirement should be **verifiable**: testable via inspection, analysis, simulation, or test.

---

### Where Requirements Fit in the CPS Systems Engineering Lifecycle

The V-model is widely used in CPS engineering (e.g., aligned with ISO/IEC/IEEE 15288 and VDI 2206 for mechatronic systems).

```mermaid
flowchart LR
    A[Stakeholder Needs] --> B[System Requirements FR + NFR]
    B --> C[System Architecture]
    C --> D[Subsystem Design: Mech / Elec / SW / Network]
    D --> E[Implementation]
    E --> F[Unit and Component Verification]
    F --> G[Integration Verification]
    G --> H[System Validation]
    B -. verified by .-> G
    A -. validated by .-> H
    C -. verified by .-> F
```

Requirements are established at the left side of the V and are **verified** (built right) and **validated** (right system) on the right side. Traceability links preserve this correspondence.

---

### Stakeholders and Requirement Sources in CPS

| Stakeholder | Typical Concerns |
| --- | --- |
| Plant operators | Usability, availability, alarm handling |
| Maintenance engineers | Diagnosability, maintainability, spare parts |
| Safety officers | Hazard mitigation, compliance with functional safety standards |
| IT/OT security teams | Confidentiality, integrity, network segmentation |
| Process/production managers | Throughput, OEE (Overall Equipment Effectiveness), flexibility |
| Regulators/certifiers | Standards conformance (e.g., IEC 61508, ISO 13849, IEC 62443) |
| Integrators/suppliers | Interface definitions, interoperability |
| Environment/physical context | Temperature, vibration, EMI, ingress protection |

Requirement sources also include **standards, regulations, legacy systems, physical plant models, and operational scenarios**.

---

### Functional Requirements for CPS

#### Definition and Characteristics

A functional requirement specifies a **function** the system (or an element) must perform: an observable behavior relating inputs (sensor data, commands, events) to outputs (actuation, messages, state changes).

Good FRs are:

- **Necessary, unambiguous, complete, consistent, feasible, verifiable, and traceable** (ISO/IEC/IEEE 29148 characteristics).
- Written with a consistent modal verb: **shall** (mandatory), **should** (desirable), **may** (optional).

#### Categories of CPS Functional Requirements

1. **Sensing and data acquisition**
   - Measure physical quantities (temperature, pressure, position, vibration).
2. **Control and actuation**
   - Compute control actions; drive motors, valves, robots.
3. **Monitoring and diagnostics**
   - Detect faults, estimate health, raise alarms.
4. **Communication and interoperability**
   - Exchange data via industrial protocols (OPC UA, MQTT, PROFINET, Modbus, TSN-based Ethernet).
5. **Coordination and orchestration**
   - Scheduling, multi-agent coordination, MES/ERP integration.
6. **Mode management**
   - Startup, normal operation, degraded mode, emergency stop, maintenance mode.
7. **Human-machine interaction**
   - HMI displays, operator commands, acknowledgments.
8. **Data processing and analytics**
   - Edge analytics, anomaly detection, digital twin synchronization.
9. **Safety functions**
   - Safe torque off, safe stop, interlocks.
10. **Configuration and update**
    - Parameterization, recipe management, firmware updates.

#### Example Functional Requirements (Smart Conveyor and Robotic Pick Cell)

| ID | Requirement |
| --- | --- |
| FR-001 | The system shall read the position of each workpiece from the encoder on the conveyor. |
| FR-002 | The controller shall command the robot to pick a workpiece when it enters the pick zone. |
| FR-003 | The system shall reject a workpiece whose vision-inspection score is below the configured threshold. |
| FR-004 | The system shall publish machine state changes to the plant's OPC UA server. |
| FR-005 | The system shall stop the conveyor motor upon activation of the emergency stop input. |
| FR-006 | The HMI shall display active alarms with severity and timestamp. |
| FR-007 | The system shall allow an authorized user to change the recipe while in maintenance mode only. |

#### Behavioral Specification Styles

FRs for CPS are often complemented by formal or semi-formal behavioral models:

- **Use cases and scenarios** (UML/SysML) for operational sequences.
- **State machines** for mode logic.
- **Sequence diagrams** for message interactions.
- **Activity/flow diagrams** for process logic.
- **Hybrid automata** for combined discrete/continuous behavior.
- **Signal-based/contract-based specifications** (assume-guarantee contracts).

Example mode-logic state machine:

```mermaid
stateDiagram-v2
    [*] --> Off
    Off --> Initializing: power_on
    Initializing --> Standby: self_test_ok
    Initializing --> Fault: self_test_fail
    Standby --> Running: start_cmd
    Running --> Standby: stop_cmd
    Running --> Degraded: sensor_fault
    Degraded --> Running: fault_cleared
    Degraded --> SafeStop: fault_persists
    Running --> SafeStop: estop
    Standby --> SafeStop: estop
    SafeStop --> Standby: reset_ack
    Fault --> Off: power_cycle
```

---

### Non-Functional Requirements for CPS

#### Definition and Characteristics

NFRs specify **quality attributes** and **constraints**. They usually cannot be implemented as a single module; they emerge from the **whole system's** design, and they must be expressed **quantitatively** to be verifiable.

A useful decomposition is a **quality attribute scenario** (from architecture practice), consisting of: *stimulus, source, environment, artifact, response, response measure*.

#### Major NFR Categories for CPS

##### 1. Timing and Real-Time Performance

Timing is central to CPS: a correct result delivered late may be a failure.

- **Latency:** sensor-to-actuator delay.
- **Jitter:** variation in period/latency.
- **Deadlines:** hard (missing is catastrophic), firm (late result is useless), soft (late result degrades quality).
- **Throughput:** items or messages processed per unit time.
- **Sampling period:** control loop rate.

Timing must be consistent with control-theoretic stability. For a sampled-data control loop with sampling period $T_s$ and end-to-end delay $\tau$, delay and jitter reduce phase margin; a common design rule is to choose $T_s$ relative to the closed-loop bandwidth $\omega_b$:

$$T_s \approx \frac{1}{20 \cdots 40} \cdot \frac{2\pi}{\omega_b}$$

[Inference] This is a rule of thumb; the exact ratio depends on the plant, controller type, and required robustness.

For periodic real-time tasks, schedulability under Rate-Monotonic Scheduling (RMS) has the classical sufficient utilization bound (Liu and Layland):

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the worst-case execution time (WCET) and $T_i$ the period of task $i$. As $n \to \infty$, the bound approaches $\ln 2 \approx 0.693$. This is a sufficient (not necessary) condition; exact response-time analysis can admit higher utilization.

**Example timing NFRs**

| ID | Requirement |
| --- | --- |
| NFR-T-001 | The position control loop shall execute with a period of 1 ms with jitter not exceeding 50 µs. |
| NFR-T-002 | The end-to-end latency from light-curtain interruption to motor torque removal shall not exceed 20 ms. |
| NFR-T-003 | The system shall process 120 workpieces per minute at the vision station. |

##### 2. Safety

Safety is the absence of unacceptable risk of harm. Requirements are derived from **hazard analysis and risk assessment** (HARA), FMEA, FTA, STPA, and HAZOP.

- Relevant standards: **IEC 61508** (generic functional safety), **ISO 13849** (machinery safety-related control), **IEC 62061**, **ISO 26262** (automotive), **IEC 61511** (process industry), **ISO 10218** (industrial robots), **ISO/TS 15066** (collaborative robots).
- Key concepts: **SIL** (Safety Integrity Level, 1-4), **PL** (Performance Level, a-e), **PFH** (probability of dangerous failure per hour), **PFD** (probability of failure on demand), **safe state**, **diagnostic coverage**, **safe failure fraction**.

**Example safety NFRs**

| ID | Requirement |
| --- | --- |
| NFR-S-001 | The emergency stop function shall achieve at least PL d per ISO 13849-1. |
| NFR-S-002 | The safety function "safe stop on guard door open" shall meet SIL 2 with $\text{PFH} < 10^{-6}\ \text{h}^{-1}$. |
| NFR-S-003 | On loss of communication with the safety PLC, the system shall enter the safe state within 100 ms. |

Note: The target SIL/PL must come from the project's own risk assessment; the values above are illustrative.

##### 3. Reliability, Availability, Maintainability (RAM)

- **Reliability:** probability of failure-free operation over time. With a constant failure rate $\lambda$:

$$R(t) = e^{-\lambda t}, \qquad \text{MTTF} = \frac{1}{\lambda}$$

- **Availability:** fraction of time the system is operational.

$$A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

- **Maintainability:** ease and speed of repair (MTTR), diagnosability, modularity.
- **Series system reliability:** $R_{sys} = \prod_i R_i$. **Parallel (redundant) reliability:** $R_{sys} = 1 - \prod_i (1 - R_i)$.

**Example RAM NFRs**

| ID | Requirement |
| --- | --- |
| NFR-R-001 | The pick cell shall achieve an availability of at least 99.5% over a rolling 30-day window. |
| NFR-R-002 | MTTR for any replaceable line unit shall not exceed 30 minutes. |
| NFR-R-003 | The gateway shall tolerate a single node failure without loss of buffered telemetry (redundancy). |

##### 4. Security

CPS security addresses **confidentiality, integrity, availability (CIA)**, plus **authenticity, non-repudiation, and resilience**. In industrial contexts, availability and integrity commonly dominate over confidentiality.

- Standards/frameworks: **IEC 62443** (industrial automation and control systems security), **NIST SP 800-82**, **ISA/IEC 62443 security levels (SL 1-4)**, **NIST Cybersecurity Framework**.
- Techniques: network segmentation (zones and conduits), defense in depth, secure boot, code signing, role-based access control, encrypted and authenticated protocols (e.g., OPC UA security modes, TLS), logging and intrusion detection.

**Example security NFRs**

| ID | Requirement |
| --- | --- |
| NFR-SEC-001 | All OPC UA sessions shall use the SignAndEncrypt security mode. |
| NFR-SEC-002 | Firmware updates shall be accepted only if cryptographically signed by the vendor. |
| NFR-SEC-003 | The control network shall be segmented from the enterprise network with a firewall enforcing an allow-list of conduits. |
| NFR-SEC-004 | Security-relevant events shall be logged with timestamps and retained for 12 months. |

##### 5. Resilience and Fault Tolerance

- **Fault tolerance:** continue operating correctly despite faults (redundancy, voting, watchdogs).
- **Graceful degradation:** reduced but safe functionality.
- **Recoverability:** time and method to return to normal operation.
- **Robustness:** correct behavior under disturbances and out-of-range inputs.

##### 6. Performance and Resource Constraints

- CPU, memory, storage, and network bandwidth budgets.
- **Energy efficiency** and power budget (critical for battery-powered edge devices, AGVs, and wireless sensors).
- **Scalability:** number of devices, data rates, and nodes.

##### 7. Interoperability and Standards Compliance

- Semantic and syntactic interoperability using standard models: **OPC UA companion specifications**, **Asset Administration Shell (AAS)**, **RAMI 4.0** reference architecture, **IEC 61499** function blocks, **IEC 61131-3** PLC languages, **AutomationML**, **MTConnect**.

##### 8. Usability and Human Factors

- Operator workload, alarm management (e.g., ISA-18.2 / IEC 62682), ergonomics, training time, error prevention.

##### 9. Maintainability, Evolvability, and Modularity

- Support for over-the-air (OTA) updates, backward compatibility, plug-and-produce reconfiguration, modular software design.

##### 10. Environmental and Physical Constraints

- Operating temperature range, vibration and shock, ingress protection (IP rating), electromagnetic compatibility (EMC), hazardous-area certification (e.g., ATEX).

##### 11. Data Quality and Accuracy

- Sensor accuracy, resolution, calibration interval, time synchronization accuracy (e.g., IEEE 802.1AS / PTP), data freshness.

##### 12. Regulatory, Legal, and Cost Constraints

- Compliance (CE marking, Machinery Directive/Regulation, GDPR where personal data is processed), budget, delivery schedule, technology constraints.

#### Taxonomy Overview

```mermaid
mindmap
  root((CPS Requirements))
    Functional
      Sensing
      Control and Actuation
      Monitoring and Diagnostics
      Communication
      Mode Management
      HMI
      Safety Functions
      Configuration and Update
    Non-Functional
      Timing
        Latency
        Jitter
        Deadlines
      Safety
        SIL / PL
        Safe State
      RAM
        Reliability
        Availability
        Maintainability
      Security
        Confidentiality
        Integrity
        Authentication
      Resilience
      Performance and Resources
      Interoperability
      Usability
      Environmental
      Compliance and Cost
```

---

### FR vs. NFR: Relationships and Trade-offs

#### From NFR to FR Decomposition

Many NFRs are satisfied by introducing functions:

| NFR | Derived Functional Requirements |
| --- | --- |
| Safety: "no operator injury from moving robot" | FR: monitor light curtain; FR: reduce speed when human detected; FR: execute safe stop |
| Security: "only authorized users change recipes" | FR: authenticate users; FR: enforce role-based access; FR: log changes |
| Availability: "tolerate node failure" | FR: heartbeat monitoring; FR: automatic failover; FR: state replication |
| Maintainability: "diagnose faults in 10 min" | FR: record fault codes; FR: provide diagnostic screen |

#### Common Trade-offs and Conflicts

| Conflict | Explanation |
| --- | --- |
| Security vs. Real-time performance | Encryption and authentication add latency and computational load. |
| Safety vs. Availability | Conservative safe-state triggering raises spurious stops, lowering availability. |
| Performance vs. Energy | Higher sampling and compute rates consume more power. |
| Flexibility vs. Certifiability | Reconfigurable software is harder to certify for safety. |
| Cost vs. Redundancy | Redundancy improves reliability but raises cost and complexity. |
| Openness (interoperability) vs. Security | More open interfaces widen the attack surface. |

Trade-offs are resolved through **prioritization, architectural tactics, trade-off analysis (e.g., ATAM-style), and stakeholder negotiation**, documented with rationale.

#### Safety and Security Co-engineering

Safety and security interact: a security breach can cause unsafe behavior, and safety mechanisms can create attack surface. Approaches include joint analysis (e.g., STPA-Sec, combined HARA/TARA per ISO/SAE 21434 alignment with ISO 26262 in automotive, and IEC 62443 alongside IEC 61508 in industry).

---

### Writing Good Requirements

#### Quality Criteria (ISO/IEC/IEEE 29148)

- **Necessary**, **Appropriate**, **Unambiguous**, **Complete**, **Singular**, **Feasible**, **Verifiable**, **Correct**, **Conforming**.

#### Requirement Templates

**EARS (Easy Approach to Requirements Syntax)** patterns are widely used:

| Pattern | Template |
| --- | --- |
| Ubiquitous | The `<system>` shall `<response>`. |
| Event-driven | When `<trigger>`, the `<system>` shall `<response>`. |
| State-driven | While `<state>`, the `<system>` shall `<response>`. |
| Unwanted behavior | If `<condition>`, then the `<system>` shall `<response>`. |
| Optional feature | Where `<feature is included>`, the `<system>` shall `<response>`. |
| Complex | Combination of the above. |

**Examples**

- *Event-driven:* When the light curtain is interrupted, the robot controller shall command a safe stop within 20 ms.
- *State-driven:* While the system is in maintenance mode, the controller shall limit robot speed to 250 mm/s.
- *Unwanted behavior:* If the encoder signal is lost for more than 5 ms, then the controller shall transition to the safe-stop state.

#### Avoiding Ambiguity

| Poor | Better |
| --- | --- |
| "The system shall respond quickly." | "The system shall respond to a start command within 100 ms (99th percentile)." |
| "The system shall be highly reliable." | "The system shall achieve MTBF of at least 8,000 hours." |
| "The system should be secure." | "The system shall authenticate all remote sessions using X.509 certificates." |
| "The robot shall handle parts efficiently." | "The robot shall complete a pick-and-place cycle in at most 1.2 s." |

#### Measurable NFR Template (Quality Attribute Scenario)

| Element | Example (Timing) |
| --- | --- |
| Source of stimulus | Light curtain sensor |
| Stimulus | Beam interruption |
| Environment | Normal operation, robot at full speed |
| Artifact | Safety PLC, drive controller |
| Response | Torque removed from robot axes |
| Response measure | Within 20 ms, 99.999% of occurrences |

---

### Requirements Elicitation, Analysis, and Modeling

#### Elicitation Techniques

- Stakeholder interviews and workshops
- Operational scenario and use-case analysis
- Analysis of legacy system documentation and incident reports
- Hazard analysis workshops (HAZOP, FMEA, STPA)
- Prototyping and simulation (digital twin, hardware-in-the-loop)
- Standards and regulatory review
- Field observation (Gemba walks) on the shop floor

#### Analysis Activities

- **Consistency checking** (no contradictions between FRs and NFRs)
- **Feasibility analysis** (physics, cost, technology)
- **Prioritization** (MoSCoW: Must/Should/Could/Won't; or weighted scoring)
- **Risk analysis** linking requirements to hazards and threats
- **Allocation** of requirements to subsystems (mechanical, electrical, software, network, human)

#### Model-Based Requirements Engineering (MBSE)

**SysML** supports requirements modeling through:

- **Requirement diagram** (requirements, derive/refine/satisfy/verify relationships)
- **Block Definition and Internal Block diagrams** (structure)
- **Activity, sequence, and state machine diagrams** (behavior)
- **Parametric diagrams** (constraint equations, e.g., timing budgets, reliability models)

Example requirement relationship structure:

```mermaid
flowchart TD
    N[Stakeholder Need: Operators must be protected from robot motion]
    N --> SR[System Requirement: Robot shall stop within 20 ms of light curtain trigger]
    SR --> HW[HW Requirement: Safety relay with PL d]
    SR --> SW[SW Requirement: Safety PLC logic executes with 2 ms cycle]
    SR --> NW[Network Requirement: Safety fieldbus latency below 5 ms]
    HW --> T1[Test: Stopping time measurement]
    SW --> T2[Test: Cycle time analysis]
    NW --> T3[Test: Latency measurement]
    T1 --> V[Verification Evidence]
    T2 --> V
    T3 --> V
```

Other approaches: **contract-based design** (assume-guarantee contracts), **signal temporal logic (STL)** for specifying properties of continuous signals, **timed automata** (e.g., UPPAAL) for timing verification, **AADL** for embedded architecture and timing analysis.

##### Formal Specification Example (Signal Temporal Logic)

A requirement such as "whenever the temperature exceeds 80 °C, the cooling valve shall open within 2 s and remain open until the temperature drops below 70 °C" can be expressed in STL (notation simplified):

$$\square \left( T > 80 \rightarrow \lozenge_{[0,2]} \, (\text{valve\_open} \land \text{valve\_open} \; \mathcal{U} \; T < 70) \right)$$

[Inference] The exact operator formulation varies by tool (e.g., Breach, S-TaLiRo, RTAMT); the expression above is illustrative rather than tool-specific syntax.

---

### Worked Example: Requirements for an Industrial Predictive-Maintenance CPS

**System context:** A vibration-monitoring CPS on CNC machine spindles. Edge nodes sample accelerometers, run anomaly detection, and send health indicators to a cloud/plant analytics platform; maintenance is scheduled automatically.

#### Functional Requirements

| ID | Requirement |
| --- | --- |
| FR-01 | The edge node shall sample triaxial acceleration from each spindle sensor. |
| FR-02 | The edge node shall compute RMS, kurtosis, and spectral features per sampling window. |
| FR-03 | The edge node shall classify spindle state as Normal, Warning, or Critical. |
| FR-04 | When the state is Critical, the edge node shall raise an alarm to the plant SCADA. |
| FR-05 | The platform shall create a maintenance work order in the CMMS when a Warning persists for more than 24 hours. |
| FR-06 | The system shall support remote update of the anomaly detection model. |
| FR-07 | The dashboard shall display trend history of health indicators per machine. |

#### Non-Functional Requirements

| ID | Category | Requirement |
| --- | --- | --- |
| NFR-01 | Timing | Sampling shall occur at 25.6 kHz with timestamp accuracy within 1 µs relative to the PTP grandmaster. |
| NFR-02 | Latency | Alarm delivery from anomaly detection to SCADA shall take at most 500 ms. |
| NFR-03 | Accuracy | Classification recall for Critical faults shall be at least 95% and false-alarm rate below 2% on the validation dataset. |
| NFR-04 | Availability | The edge monitoring service shall have at least 99.9% uptime per month. |
| NFR-05 | Security | Edge-to-cloud communication shall use mutually authenticated TLS; model updates shall be signed. |
| NFR-06 | Resource | The edge inference workload shall use at most 60% CPU and 512 MB RAM. |
| NFR-07 | Environmental | Edge hardware shall operate from 0 to 55 °C and tolerate vibration per the machine's shock profile. |
| NFR-08 | Maintainability | Model rollback to the previous version shall complete within 5 minutes. |
| NFR-09 | Interoperability | Health indicators shall be exposed via an OPC UA information model. |
| NFR-10 | Scalability | The platform shall support at least 500 monitored machines without violating NFR-02. |

#### Timing Budget Analysis

The end-to-end alarm latency budget of 500 ms can be allocated across the processing chain:

$$L_{total} = L_{sample} + L_{features} + L_{inference} + L_{network} + L_{scada} \le 500\ \text{ms}$$

| Stage | Budget (ms) |
| --- | --- |
| Sampling window completion | 100 |
| Feature extraction | 50 |
| Model inference | 100 |
| Network transfer | 100 |
| SCADA processing | 100 |
| Margin | 50 |

[Inference] These allocations are illustrative; actual budgets must be determined by measurement of the deployed system.

---

### Example: Requirements Specification as Structured Data

A requirement can be stored in machine-readable form to support traceability tooling and automated verification.

```yaml
requirements:
  - id: NFR-T-002
    type: non-functional
    category: timing
    text: >
      The end-to-end latency from light-curtain interruption to motor
      torque removal shall not exceed 20 ms.
    priority: must
    source: HARA-HZ-004
    rationale: Stopping distance of robot arm at max speed must remain below guard distance.
    verification:
      method: test
      procedure: TP-014
      acceptance: "max latency <= 20 ms over 10000 trials"
    allocated_to: [safety-plc, drive-controller, safety-fieldbus]
    trace_up: [SN-002]
    trace_down: [SW-REQ-031, HW-REQ-007]
    status: approved
```

Example script to compute availability and check against an NFR target:

```python
def availability(mtbf_h: float, mttr_h: float) -> float:
    """Steady-state availability A = MTBF / (MTBF + MTTR)."""
    return mtbf_h / (mtbf_h + mttr_h)

def series_reliability(reliabilities):
    r = 1.0
    for x in reliabilities:
        r *= x
    return r

def parallel_reliability(reliabilities):
    q = 1.0
    for x in reliabilities:
        q *= (1.0 - x)
    return 1.0 - q

if __name__ == "__main__":
    target = 0.995
    a = availability(mtbf_h=2000.0, mttr_h=8.0)
    print(f"Availability: {a:.5f}")
    print("Meets NFR-R-001:", a >= target)

    # Redundant pair of gateways, each with reliability 0.98 over a mission time
    print("Redundant reliability:", parallel_reliability([0.98, 0.98]))
```

**Output**

```plaintext
Availability: 0.99602
Meets NFR-R-001: True
Redundant reliability: 0.9996
```

---

### Verification and Validation of Requirements

| Method | Description | Typical CPS Use |
| --- | --- | --- |
| Inspection/review | Manual examination of documents/design | Requirement reviews, compliance checks |
| Analysis | Mathematical or model-based reasoning | Schedulability, reliability, FTA |
| Simulation | Model execution (MIL, SIL) | Control performance, digital twin |
| Hardware-in-the-Loop (HIL) | Real controller with simulated plant | Timing and safety function testing |
| Test | Execution on real system | Latency, accuracy, environmental tests |
| Formal verification | Model checking, theorem proving | Safety interlock logic, protocol properties |
| Runtime monitoring | Online checking of properties | Continuous compliance in operation |

Each requirement should declare **one primary verification method** and acceptance criteria. Validation confirms that the requirements set actually reflects stakeholder needs (e.g., through prototyping, pilot runs, and stakeholder acceptance).

---

### Traceability and Change Management

- **Bidirectional traceability:** stakeholder need ↔ system requirement ↔ subsystem requirement ↔ design element ↔ test case.
- **Impact analysis:** determine which requirements, designs, and tests are affected by a change.
- **Baselines and versioning:** required for certified systems.
- **Tooling:** DOORS/DOORS Next, Polarion, Jama Connect, Codebeamer, Capella (Arcadia method), Cameo Systems Modeler, Papyrus, and open-source options such as StrictDoc or Sphinx-Needs.
- Safety standards (e.g., IEC 61508, ISO 26262) require documented traceability through the lifecycle.

---

### Industry 4.0 Specific Considerations

- **Interoperability across vendors:** use standardized information models (OPC UA companion specs, AAS submodels) to avoid lock-in.
- **Reconfigurability and plug-and-produce:** requirements for dynamic discovery, capability description, and automatic configuration.
- **Data-driven services:** requirements on data quality, lineage, ownership, and sovereignty (e.g., Gaia-X, IDS concepts).
- **AI/ML components:** requirements on accuracy, robustness, explainability, out-of-distribution detection, and monitoring for model drift. [Inference] Standards for certifying ML in safety-critical CPS are still evolving and vary by domain.
- **Digital twins:** requirements on fidelity, synchronization latency, and update frequency between physical and virtual entities.
- **Human-centric Industry 5.0 trends:** operator well-being, collaborative robots, and explainability requirements.
- **Edge/cloud continuum:** placement constraints driven by latency, bandwidth, privacy, and resilience.
- **Cybersecurity regulation:** e.g., the EU Cyber Resilience Act and NIS2 impose obligations that manufacturers and operators translate into requirements. Applicability depends on jurisdiction and product scope.

---

### Common Pitfalls

1. **Vague NFRs** ("fast", "secure", "reliable") that cannot be verified.
2. **Ignoring the physical plant**, leading to requirements that violate physical limits.
3. **Late consideration of NFRs**, forcing costly architectural rework.
4. **Mixing requirements and design** (specifying *how* rather than *what*) without justification.
5. **Missing degraded/failure-mode requirements**; only nominal behavior is specified.
6. **Untraceable safety requirements** lacking linkage to hazards.
7. **Neglecting interfaces** between mechanical, electrical, software, and network domains.
8. **Ignoring environment and operational conditions** (temperature, EMI, network loss).
9. **Treating safety and security separately**, leaving interaction gaps.
10. **Not budgeting timing end-to-end**, only per component.

---

### Checklist for CPS Requirement Sets

- [ ] Every requirement is uniquely identified, singular, and testable.
- [ ] Each NFR has a numeric target, measurement method, and conditions.
- [ ] Modes and transitions (including degraded and emergency) are specified.
- [ ] Hazards and threats are traced to safety and security requirements.
- [ ] Timing requirements are allocated end-to-end and across components.
- [ ] Interfaces (physical, electrical, protocol, data model) are defined.
- [ ] Environmental and regulatory constraints are captured.
- [ ] Verification method and acceptance criteria are assigned.
- [ ] Traceability to stakeholder needs and to design/tests is maintained.
- [ ] Trade-offs and conflicts are documented with rationale.

---

**Key Points**

- Functional requirements describe what a CPS does; non-functional requirements describe timing, safety, reliability, security, and other qualities that constrain how it does it.
- CPS NFRs are quantitative, physically grounded, and often architecture-driving.
- NFRs decompose into derived functional requirements and are verified through analysis, simulation, HIL, and test.
- Trade-offs (security vs. latency, safety vs. availability) require explicit, documented resolution.
- Model-based approaches (SysML, contracts, temporal logic) and traceability tooling strengthen rigor and certifiability.

**Conclusion**

Well-formed functional and non-functional requirements are the foundation of CPS engineering. Because cyber and physical elements interact continuously, requirements must jointly address behavior, timing, safety, security, and lifecycle qualities, be expressed in verifiable terms, and remain traceable from stakeholder needs through design to verification evidence. Behavior described here for standards, tools, and rules of thumb may vary by version, domain, and jurisdiction, so confirm against the current edition of applicable standards.

**Related Topics**

- Hazard Analysis and Risk Assessment (HARA, FMEA, FTA, STPA)
- Model-Based Systems Engineering with SysML and Capella
- Real-Time Scheduling and Worst-Case Execution Time Analysis
- Functional Safety Standards (IEC 61508, ISO 13849) and SIL/PL Determination
- Industrial Cybersecurity with IEC 62443 (Zones, Conduits, Security Levels)
- Contract-Based Design and Assume-Guarantee Reasoning
- Signal Temporal Logic and Runtime Verification
- Digital Twin Requirements and Synchronization
- Requirements Traceability and Verification Planning
- Quality Attribute Trade-off Analysis (ATAM)