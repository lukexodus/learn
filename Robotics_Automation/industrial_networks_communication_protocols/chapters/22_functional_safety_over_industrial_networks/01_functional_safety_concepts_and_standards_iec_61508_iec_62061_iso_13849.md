## Functional Safety Concepts and Standards


### Overview

Functional safety is the part of overall safety that depends on a system or equipment operating correctly in response to its inputs, including safe handling of foreseeable operator errors, hardware failures, and environmental changes. In Industrial Networks & Communication Protocols, functional safety determines how safety-related signals (emergency stops, light curtains, safety interlocks, safe speed monitoring) are generated, transmitted, and acted upon, including when they travel over shared industrial networks.

Three standards form the core framework for machinery and process automation:

- **IEC 61508:** The generic, sector-independent basic safety standard for electrical, electronic, and programmable electronic (E/E/PE) safety-related systems.
- **IEC 62061:** The machinery-sector implementation of IEC 61508 principles, using Safety Integrity Levels (SIL) and Safety Instrumented/Control Functions (SRECS).
- **ISO 13849 (Parts 1 and 2):** The machinery safety standard for safety-related parts of control systems (SRP/CS), using Performance Levels (PL) and categories, applicable to electrical, hydraulic, pneumatic, and mechanical technologies.

**Key Points**

- Safety is achieved by safety functions with quantified reliability, not by generic "reliable" components.
- Risk is reduced by a hierarchy: inherently safe design first, then safeguarding and safety-related control functions, then information for use.
- SIL (IEC 61508/62061) and PL (ISO 13849) both express the required risk reduction of a safety function; they are related but not identical metrics.
- Compliance covers hardware reliability, architecture, diagnostics, systematic failure avoidance (lifecycle processes), and software development rigor.
- Safety communication protocols (for example, PROFIsafe, CIP Safety, FSoE) use the "black channel" principle, certified to IEC 61784-3 against IEC 61508 requirements.
- Standard editions, harmonization status, and regional legal requirements change over time and vary by jurisdiction; verify current editions before applying.

---

### Core Concepts

#### Safety Function

A function implemented by a safety-related system intended to achieve or maintain a safe state for the equipment under control with respect to a specific hazardous event. A safety function has a sensing element, a logic element, and a final element (actuation).

**Example:** Opening an interlocked guard door (sensor) causes a safety controller (logic) to de-energize contactors (final elements), removing power from a hazardous motor.

```mermaid
flowchart LR
    S[Input / Sensor Subsystem<br/>E-stop, light curtain, interlock] --> L[Logic Subsystem<br/>Safety PLC / safety relay]
    L --> F[Final Element Subsystem<br/>Contactors, STO drive, valve]
    F --> H[Hazardous Machine Motion]
    D[Diagnostics and Monitoring] -.-> S
    D -.-> L
    D -.-> F
```

#### Hazard, Risk, and Risk Reduction

- **Hazard:** Potential source of harm.
- **Risk:** Combination of the probability of occurrence of harm and its severity.
- **Tolerable risk:** The level of risk accepted in a given context based on societal values.
- **Residual risk:** Risk remaining after protective measures.

Risk reduction strategy (ISO 12100, the machinery risk assessment standard that feeds both IEC 62061 and ISO 13849):

1. Inherently safe design measures
2. Safeguarding and complementary protective measures (including safety-related control functions)
3. Information for use (warnings, training, signage)

#### Failure Categories

| Failure Type | Description | Mitigation |
| --- | --- | --- |
| Random hardware failure | Occurs randomly in time from physical degradation | Quantified by failure rates; mitigated by redundancy, diagnostics, proof tests |
| Systematic failure | Deterministic failure tied to a design, specification, or process flaw | Mitigated by lifecycle processes, reviews, verification, validation, competence |
| Common cause failure (CCF) | One cause defeats multiple channels | Diversity, separation, environmental limits, scoring methods (beta factor) |

Failures are also classified by effect and detectability:

- **Safe vs. dangerous:** A dangerous failure prevents the safety function from operating when demanded or places the system in a hazardous state.
- **Detected vs. undetected:** Diagnostics convert dangerous undetected failures ($\lambda_{DU}$) into dangerous detected failures ($\lambda_{DD}$), which can trigger a safe reaction.

$$\lambda = \lambda_{SD} + \lambda_{SU} + \lambda_{DD} + \lambda_{DU}$$

#### Demand Modes

| Mode | Definition | Metric (IEC 61508) |
| --- | --- | --- |
| Low demand | Safety function demanded no more than once per year (and not more than twice the proof-test frequency) | Average probability of dangerous failure on demand (PFDavg) |
| High demand | Demanded more than once per year | Probability of dangerous failure per hour (PFH) |
| Continuous | Safety function is always active (the typical machinery case) | PFH |

Most machinery safety functions are treated as high-demand or continuous mode and use PFH.

---

### IEC 61508

#### Scope and Structure

IEC 61508, "Functional safety of electrical/electronic/programmable electronic safety-related systems," is a seven-part standard:

| Part | Title / Content |
| --- | --- |
| 1 | General requirements (safety management, lifecycle, documentation) |
| 2 | Requirements for E/E/PE systems (hardware) |
| 3 | Software requirements |
| 4 | Definitions and abbreviations |
| 5 | Examples of methods for determining SIL |
| 6 | Guidelines on application of Parts 2 and 3 (includes PFD/PFH calculation examples, beta-factor tables) |
| 7 | Overview of techniques and measures |

It is the basis for many sector standards: IEC 61511 (process), IEC 62061 (machinery), IEC 61513 (nuclear instrumentation), and others. It is also the foundation for certifying safety components and safety network protocols.

#### Safety Integrity Levels

SIL defines a target band of risk reduction. Values below are from IEC 61508 and are widely reproduced:

| SIL | PFDavg (low demand) | PFH (high demand / continuous), per hour |
| --- | --- | --- |
| 1 | $\geq 10^{-2}$ to $< 10^{-1}$ | $\geq 10^{-6}$ to $< 10^{-5}$ |
| 2 | $\geq 10^{-3}$ to $< 10^{-2}$ | $\geq 10^{-7}$ to $< 10^{-6}$ |
| 3 | $\geq 10^{-4}$ to $< 10^{-3}$ | $\geq 10^{-8}$ to $< 10^{-7}$ |
| 4 | $\geq 10^{-5}$ to $< 10^{-4}$ | $\geq 10^{-9}$ to $< 10^{-8}$ |

The risk reduction factor in low demand mode is:

$$RRF = \frac{1}{PFD_{avg}}$$

SIL 4 is rarely applied in machinery; typical industrial machinery targets are SIL 1 to SIL 3.

#### Safety Lifecycle

IEC 61508 defines an overall safety lifecycle, from concept through decommissioning, which is the main mechanism for avoiding systematic faults.

```mermaid
flowchart TD
    A[1. Concept] --> B[2. Overall scope definition]
    B --> C[3. Hazard and risk analysis]
    C --> D[4. Overall safety requirements]
    D --> E[5. Safety requirements allocation]
    E --> F[6-8. Operation, maintenance, validation planning]
    F --> G[9. E/E/PE system realization<br/>Hardware + Software]
    G --> H[10. Other risk reduction measures]
    H --> I[11-12. Overall installation, commissioning, validation]
    I --> J[13. Overall operation and maintenance]
    J --> K[14. Modification and retrofit]
    K --> C
    J --> L[15. Decommissioning]
```

Core lifecycle activities include hazard and risk analysis, specification of safety requirements, design and development, verification, validation, functional safety assessment, operation with proof testing, modification control (management of change), and decommissioning.

#### Hardware Safety Integrity

Two independent constraints determine the maximum achievable SIL of a subsystem:

1. **Quantitative:** PFDavg or PFH must meet the target band.
2. **Architectural constraints:** Based on Hardware Fault Tolerance (HFT) and Safe Failure Fraction (SFF).

Safe Failure Fraction:

$$SFF = \frac{\lambda_{S} + \lambda_{DD}}{\lambda_{S} + \lambda_{DD} + \lambda_{DU}}$$

Hardware Fault Tolerance of $N$ means $N+1$ faults can cause loss of the safety function. For Route 1H (type A and type B subsystem tables), higher SFF and higher HFT permit higher SIL. Route 2H allows reliability data-based justification using field feedback and confidence levels. Detailed tables are in IEC 61508-2 and should be consulted directly.

Subsystem types:

- **Type A:** Simple components with well-defined failure modes and proven behavior (for example, relays, discrete components).
- **Type B:** Complex components such as microprocessors and ASICs, where failure modes are not fully defined.

#### Simplified PFD Formulas (Low Demand)

For a single channel (1oo1) with proof-test interval $T_1$ and perfect proof testing:

$$PFD_{avg} \approx \frac{\lambda_{DU} T_1}{2}$$

For a 1oo2 architecture with common cause factor $\beta$:

$$PFD_{avg} \approx \frac{(\lambda_{DU} T_1)^2}{3} + \frac{\beta \lambda_{DU} T_1}{2}$$

[Inference: these are first-order simplified approximations. Full IEC 61508-6 equations include diagnostics coverage, repair time, imperfect proof tests, and mission time, and results differ.]

#### Voting Architectures

Notation $MooN$ means $M$ out of $N$ channels must function to perform the safety action:

| Architecture | Description | HFT | Typical Purpose |
| --- | --- | --- | --- |
| 1oo1 | Single channel | 0 | Simple, lowest cost |
| 1oo2 | Either of two channels can trip | 1 | High safety, lower availability |
| 2oo2 | Both channels must agree | 0 | High availability, lower safety |
| 2oo3 | Majority voting | 1 | Balance of safety and availability |
| 1oo1D / 1oo2D | With diagnostics | varies | Common in safety PLCs |

#### Software Requirements

IEC 61508-3 requires techniques scaled by SIL, such as structured specification, modular design, defensive programming, static analysis, coverage-based testing, and control of tool use. Safety PLC programming commonly uses restricted-language subsets (for example, function block diagrams with certified function blocks) and fully qualified toolchains.

#### Diagnostic Coverage

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

Diagnostic techniques include cross-monitoring between channels, test pulses on outputs, watchdogs, memory checks (CRC, March tests), plausibility checks, and temporal and logical program flow monitoring.

#### Competence and Independence

IEC 61508 requires demonstrated competence of persons and organizations, and independence of functional safety assessment that increases with SIL (independent person, department, or organization).

---

### IEC 62061

#### Scope

IEC 62061, "Safety of machinery: Functional safety of safety-related control systems," applies to electrical, electronic, and programmable electronic control systems for machinery. It translates IEC 61508 into a machinery-oriented workflow with specific terms:

- **SRECS:** Safety-Related Electrical Control System.
- **SRCF:** Safety-Related Control Function.
- **Subsystem:** Part of the SRECS architecture at top level.
- **Subsystem element:** Component or group of components within a subsystem.

Later editions broadened the scope to cover non-electrical technologies when used with electrical control systems and aligned procedures for use with ISO 13849-1 [Inference: details differ across editions; confirm the edition in use].

#### Process

1. **Risk assessment** per ISO 12100 to identify hazards and the need for risk reduction.
2. **Determine required SIL** for each SRCF using risk parameters (severity, frequency/duration of exposure, probability of hazardous event, possibility of avoidance).
3. **Specify requirements** for each SRCF (functional and integrity).
4. **Design the architecture** by decomposing the SRCF into subsystems and elements (for example, sensor, logic, actuator).
5. **Calculate achieved integrity**: PFH per subsystem, with architectural constraints.
6. **Verify** the combined PFH and architectural constraints meet the target SIL.
7. **Validate** the system against the specification.
8. **Document** and maintain the lifecycle.

#### Determining Required SIL (Risk Graph Concept)

Risk parameters in the risk estimation matrix include:

| Parameter | Typical Questions |
| --- | --- |
| Severity (Se) | How serious is the potential injury (reversible, irreversible, death)? |
| Frequency and duration of exposure (Fr) | How often and how long is a person exposed? |
| Probability of occurrence of hazardous event (Pr) | How likely is the event given exposure? |
| Probability of avoiding or limiting harm (Av) | Can the person avoid the hazard when it occurs? |

The classification yields SIL 1, 2, or 3 (or "other measures" for very low risk). The specific tables are in the standard.

#### Combining Subsystem Contributions

For an SRCF made of series subsystems, the total probability of dangerous failure per hour is the sum:

$$PFH_{SRCF} = \sum_{i=1}^{n} PFH_{i}$$

**Example:** An SRCF with sensor, logic, and actuator subsystems:

| Subsystem | PFH (per hour) |
| --- | --- |
| Sensor (dual-channel interlock) | $2.0 \times 10^{-8}$ |
| Logic (safety PLC) | $1.0 \times 10^{-9}$ |
| Final element (STO drive) | $3.0 \times 10^{-9}$ |
| Safety network (certified protocol residual error) | $1.0 \times 10^{-9}$ |

$$PFH_{SRCF} = 2.0\times10^{-8} + 1.0\times10^{-9} + 3.0\times10^{-9} + 1.0\times10^{-9} = 2.5\times10^{-8}\ \text{per hour}$$

This lies in the SIL 3 band ($10^{-8}$ to $< 10^{-7}$), but the architectural constraints (HFT, SFF) and systematic capability of every subsystem must also support SIL 3, and the values above are illustrative.

Safety communication protocols typically allow a maximum share of the PFH budget (commonly 1% per IEC 61784-3 profile guidance) [Inference: confirm the exact budgets with the protocol certification documentation].

#### Systematic Capability and Fault Avoidance

IEC 62061 requires systematic fault avoidance and control measures, a verification and validation plan, configuration management, and documented safety requirement specifications (SRS), analogous to IEC 61508 but scaled for machinery projects.

---

### ISO 13849

#### Scope

ISO 13849-1 specifies safety requirements and guidance on the design and integration of safety-related parts of control systems (SRP/CS), including software, and covers all technologies. ISO 13849-2 covers validation (testing, analysis, fault lists and exclusions).

#### Performance Levels

| PL | PFH (per hour) |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3\times10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3\times10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

Approximate correspondence with SIL by PFH range:

| PL | Approximate SIL |
| --- | --- |
| a | none |
| b | 1 |
| c | 1 |
| d | 2 |
| e | 3 |

The mapping is by PFH band only; PL and SIL have different architectural and systematic requirements, so equivalence is not exact.

#### Required Performance Level (PLr) from the Risk Graph

ISO 13849-1 Annex A provides a risk graph with parameters:

| Parameter | Options |
| --- | --- |
| S (severity of injury) | S1 slight (normally reversible), S2 serious (normally irreversible, including death) |
| F (frequency and/or exposure time) | F1 seldom to quite often and/or short exposure, F2 frequent to continuous and/or long exposure |
| P (possibility of avoiding the hazard or limiting harm) | P1 possible under specific conditions, P2 scarcely possible |

The graph yields PLr from a to e. The lowest risk path (S1, F1, P1) gives PLr = a, and the highest (S2, F2, P2) gives PLr = e.

#### Designated Architectures (Categories)

| Category | Structure | Key Requirement | Max PL |
| --- | --- | --- | --- |
| B | Single channel | Basic safety principles, withstand expected influences | b |
| 1 | Single channel | Well-tried components and well-tried safety principles | c |
| 2 | Single channel with test channel | Periodic testing of the safety function by the machine control system | d |
| 3 | Dual channel | Single fault does not lead to loss of the safety function; some (not all) faults detected | d |
| 4 | Dual channel | Single fault does not lead to loss of function; accumulation of undetected faults considered; high diagnostics | e |

```mermaid
flowchart LR
    subgraph CAT3_4[Category 3 / 4 Dual Channel with Cross Monitoring]
        I1[Input 1] --> L1[Logic 1] --> O1[Output 1]
        I2[Input 2] --> L2[Logic 2] --> O2[Output 2]
        I1 <-.cross monitoring.-> I2
        L1 <-.cross monitoring.-> L2
        O1 -.monitor.-> L1
        O2 -.monitor.-> L2
    end
```

#### Parameters Determining the Achieved PL

| Parameter | Meaning |
| --- | --- |
| Category | Structural architecture (B, 1, 2, 3, 4) |
| $MTTF_D$ | Mean time to dangerous failure of each channel (low: 3 to <10 years; medium: 10 to <30 years; high: 30 to 100 years; capped at 100 years per channel) |
| DC / $DC_{avg}$ | Diagnostic coverage (none <60%, low 60 to <90%, medium 90 to <99%, high $\geq$ 99%) |
| CCF | Common cause failure score (a minimum of 65 points out of 100 is required for categories 2, 3, and 4) |

The mean time to dangerous failure of a component relates to its dangerous failure rate:

$$MTTF_D = \frac{1}{\lambda_D}$$

For series blocks in a channel, the channel $MTTF_D$ combines as:

$$\frac{1}{MTTF_D} = \sum_{i=1}^{n} \frac{1}{MTTF_{D,i}}$$

The standard provides a lookup table (Table K.1 in ISO 13849-1) mapping category, $MTTF_D$ range, and $DC_{avg}$ to PL and a simplified PFH value. It can be calculated with the Markov-model-based method of Annex.

Additional requirements: systematic failure measures, software requirements (safety-related software with PLr-scaled rigor), validation, and a mission time of 20 years as the assumption underlying the tables.

#### Combining SRP/CS

When an SRP/CS safety function is formed from several series subsystems, the achieved PL is determined from the lowest PL among them and the number of subsystems at that level; the standard provides a table (for example, if a subsystem with PL c is combined with others of the same lowest level, the combination may be reduced one level depending on count). Alternatively, sum PFH values, as with IEC 62061:

$$PFH = \sum_{i} PFH_i$$

#### Software

ISO 13849-1 defines requirements for safety-related embedded software (SRESW) and application software (SRASW) by PLr, including V-model development, modular design, and limited variability languages (LVL) for application programming.

---

### Comparison of IEC 62061 and ISO 13849-1

| Aspect | IEC 62061 | ISO 13849-1 |
| --- | --- | --- |
| Origin | IEC 61508 derivative | ISO machinery safety |
| Integrity metric | SIL 1 to 3 | PL a to e |
| Quantitative basis | PFH, SFF, HFT | PFH, $MTTF_D$, DC, category, CCF |
| Technology scope | Primarily electrical/electronic/programmable (edition-dependent) | All technologies (electrical, hydraulic, pneumatic, mechanical) |
| Architecture approach | Subsystem structure with HFT and SFF constraints | Designated architectures (categories) |
| Typical users | Control-system and PLC designers, system integrators | Machine builders, component makers, mixed-technology systems |
| Use together | Both are accepted for demonstrating conformity to machinery requirements; select one consistently per safety function unless mixing is explicitly justified |  |

Both standards are designated or harmonized under regional machinery legislation (for example, the EU Machinery Directive/Regulation) as a basis for presumption of conformity; harmonization status and edition validity should be checked for the applicable jurisdiction.

---

### Functional Safety over Industrial Networks

#### The Black Channel Principle

A safety protocol treats the underlying communication network as an unreliable "black channel" without any assumed safety properties. Safety is implemented end-to-end in the safety layer at each endpoint, which detects any corruption, loss, repetition, insertion, incorrect sequence, delay, or masquerade.

| Communication Error | Typical Safety Layer Measure |
| --- | --- |
| Corruption | CRC over safety data (with extended polynomial) |
| Unintended repetition | Sequence number or counter |
| Incorrect sequence | Sequence number |
| Loss | Sequence number, timeout, acknowledgement |
| Unacceptable delay | Timeout monitoring (watchdog) |
| Insertion | Connection authenticity (unique connection ID or codename) |
| Masquerade | Connection authenticity and safety address checks |
| Memory failure in switches | Data integrity and sequencing |

```mermaid
flowchart LR
    SA[Safety Application A] --> SL1[Safety Layer<br/>CRC, counter, watchdog, ID]
    SL1 --> BC[Black Channel<br/>Ethernet / fieldbus / wireless / switches / gateways]
    BC --> SL2[Safety Layer<br/>CRC, counter, watchdog, ID]
    SL2 --> SB[Safety Application B]
```

#### Safety Protocol Families (IEC 61784-3)

| Protocol | Underlying Network | Notes |
| --- | --- | --- |
| PROFIsafe | PROFIBUS, PROFINET | Safety layer in PROFIBUS and PROFINET International profiles |
| CIP Safety | EtherNet/IP, DeviceNet | ODVA protocol; unique safety network numbers (SNN) |
| FSoE (FailSafe over EtherCAT) | EtherCAT | Safety container in the EtherCAT process data |
| openSAFETY | Ethernet POWERLINK, others | Open-source licensed safety protocol |
| SafetyNET p | Real-Time Ethernet | Safety profile for RTFL |
| CC-Link IE Safety | CC-Link IE | Mitsubishi/CLPA safety protocol |

#### Network Design Considerations for Safety

- **Safe state and reaction time:** The safety function response time includes sensor response, network cycle, watchdog, logic cycle, and output delay. Total response time must be less than the time needed to prevent the hazard (derived from approach speed and stopping distance, per ISO 13855):

$$S = (K \times T) + C$$

where $S$ is the minimum distance from the hazard, $K$ is the approach speed (for example, 1600 mm/s in typical cases), $T$ is the total system stopping time, and $C$ is an additional distance depending on the device.

- **Safety watchdog timeouts:** Set above worst-case network latency and jitter yet within the required response time. Excessive false trips reduce availability.
- **Residual error rate budget:** Protocol certificates quote a residual error probability; it must be included in the PFH budget of the SRCF.
- **Segmentation and security:** Safety networks must be protected against unauthorized configuration changes, because a malicious or accidental change can defeat a safety function. Functional safety and cybersecurity (for example, IEC 62443 and IEC TR 63069) interact and must be addressed together.
- **Wireless safety links:** Safety over wireless uses the same black channel principle, but availability suffers from interference, so system design should plan for safe state transitions on link loss.
- **Configuration and commissioning:** Use safety addresses, parameter CRC verification, and signed or checksummed configuration downloads. Replacement of devices should require re-validation or safe address verification.
- **Proof testing and diagnostics:** Safety network diagnostics should be integrated into maintenance procedures.

---

### Example: Safeguarding a Robot Cell with Networked Safety

**Scenario:** A robot cell has a guard door with interlock switch and an E-stop, with a robot drive and conveyor drive that must stop within a defined time when the door opens. The control architecture uses a safety PLC and a PROFINET/PROFIsafe network to distributed safety I/O and safe drives with Safe Torque Off (STO).

**Step 1: Risk assessment (ISO 12100)** identifies crushing/impact hazards from robot motion. Using the ISO 13849-1 risk graph: S2 (serious injury), F2 (frequent access), P2 (avoidance scarcely possible) gives PLr = e. Equivalent IEC 62061 evaluation might give SIL 3.

**Step 2: Define the safety function.** "When the guard door is opened, remove the energy from the robot and conveyor drives via STO, and prevent restart until reset."

**Step 3: Architecture (Category 4 / SIL 3 targets):**

| Element | Implementation |
| --- | --- |
| Sensor | Dual-channel coded non-contact interlock, with cross-monitoring |
| Logic | Certified safety PLC with PROFIsafe F-host |
| Network | PROFINET with PROFIsafe F-modules (black channel) |
| Final element | Drives with integrated STO (dual-channel), certified to SIL 3 / PL e |

**Step 4: Quantify.** Collect PFH values from the manufacturers' safety data sheets. Sum the PFH values for the subsystems, including the protocol's residual error contribution, and confirm the sum falls within the target band. Verify $MTTF_D$ (high), DC (high), and CCF score (at least 65) for the ISO 13849-1 evaluation.

**Step 5: Specify response time.** Calculate the required stopping time using ISO 13855 and verify that the sum of sensor response, PROFIsafe watchdog (F_WD_Time), PLC cycle, and drive STO reaction time is lower than the maximum permitted time.

**Step 6: Implement software.** Use certified function blocks in the safety PLC (for example, emergency-stop and door-monitoring blocks), a restricted-language subset, program CRC (signature) locking, and access control.

**Step 7: Verify and validate (ISO 13849-2 / IEC 62061).** Test each safety function, inject faults (open wire, short circuit, cross-circuit, loss of communication), confirm the safe state occurs, and document results.

**Step 8: Operate and maintain.** Define proof test intervals and the periodic test of the interlock, change management for program edits, and re-validation after modifications.

---

### Common Pitfalls

- Treating "SIL-rated" or "PL-rated" components as sufficient without verifying the entire safety function (sensor, logic, actuator, and network).
- Ignoring systematic capability and software requirements while focusing only on random hardware failure probabilities.
- Using $MTTF_D$ or PFH data for components in conditions that differ from the manufacturer's assumptions (temperature, switching frequency, mission time).
- Misapplying the SIL and PL equivalence table as a certification claim.
- Incorrect common cause failure scoring, or omission of diversity measures.
- Neglecting response time and network jitter when selecting watchdog times.
- Combining safety and standard control logic without clear separation and documentation.
- Allowing uncontrolled changes to safety programs and configurations after validation.
- Ignoring cybersecurity as a threat to functional safety.
- Assuming standard editions and national harmonization are static.

---

### Best-Practice Checklist

- Start from a documented risk assessment (ISO 12100) and define each safety function with its required SIL or PLr.
- Choose either IEC 62061 or ISO 13849-1 as the verification route for each safety function, applying it consistently.
- Use certified safety components and certified safety protocols with documented PFH, $MTTF_D$, and residual error figures.
- Apply a safety lifecycle with planning, specification, verification, validation, and independent assessment appropriate to SIL/PL.
- Document the safety requirements specification, architecture, calculations, and test evidence.
- Calculate and verify total safety response time against stopping distance requirements.
- Protect safety configuration and software with access control and signatures.
- Define proof test intervals, diagnostics, and maintenance procedures.
- Use management of change for all modifications and re-validate affected safety functions.
- Maintain competence records and ensure assessors have appropriate independence.
- Track regulatory and standard edition changes in the applicable jurisdictions.

**Conclusion**

IEC 61508 provides the foundation: a lifecycle-driven, quantitative framework for random hardware failures and systematic faults. IEC 62061 and ISO 13849-1 adapt these principles to machinery, expressing required risk reduction as SIL or PL and giving structured routes to verify architectures, diagnostics, and reliability data. When safety functions cross industrial networks, the black channel principle and certified safety protocols allow standard infrastructure to carry safety data, provided that residual error budgets, response times, configuration integrity, and security are all addressed in the overall design.

**Related Topics**

- IEC 61784-3 safety communication profiles and certification
- PROFIsafe, CIP Safety, and FSoE implementation details
- Safety PLC programming and certified function blocks
- Safe motion functions (STO, SS1, SLS, SDI, SLP) per IEC 61800-5-2
- Risk assessment methods per ISO 12100 and ISO/TR 14121-2
- IEC 61511 for process industry safety instrumented systems
- Proof testing, diagnostic coverage, and PFD/PFH calculation tools
- Functional safety and cybersecurity co-engineering (IEC 62443, IEC TR 63069)
- Safety distances and response time calculation (ISO 13855)
- Functional safety management, assessment, and competence