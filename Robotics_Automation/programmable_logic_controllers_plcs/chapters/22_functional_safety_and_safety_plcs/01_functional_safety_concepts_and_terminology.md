## Functional Safety Concepts and Terminology


### Overview

**Functional safety** is the part of overall safety that depends on a system or piece of equipment operating correctly in response to its inputs, including the safe handling of foreseeable operator errors, hardware failures, and environmental changes. In the language of IEC 61508, it is the safety that relies on the correct functioning of safety-related electrical, electronic, and programmable electronic (E/E/PE) systems to achieve or maintain a safe state.

Functional safety differs from *inherent* safety (removing the hazard by design) and from *passive* protective measures (guards, barriers, relief valves with no active logic). A safety PLC, safety relay, or safety-rated drive performs a **safety function** that must work reliably, and the degree of reliability required is quantified using integrity levels.

This reference covers the foundational vocabulary, the risk-reduction model, the main standards, the quantitative metrics, and how these concepts map to PLC-based safety systems.

**Key Points**

- Functional safety is about *risk reduction through active functions* whose failure probability is quantified and managed.
- Safety is not a product property alone. It is achieved across the whole lifecycle: hazard analysis, specification, design, validation, operation, maintenance, and modification.
- Standard-specific definitions, tables, and required values differ between IEC 61508, IEC 61511, ISO 13849-1, and IEC 62061. The values below are representative; always consult the current edition of the applicable standard.

---

### Core Definitions

| Term | Definition (paraphrased from common usage in IEC 61508 and related standards) |
| --- | --- |
| Hazard | A potential source of harm (for example, a rotating shaft, stored energy, toxic release) |
| Hazardous event | An event in which a hazard results in harm-producing exposure |
| Harm | Physical injury or damage to health of people, or damage to property or the environment |
| Risk | Combination of the probability of occurrence of harm and the severity of that harm |
| Tolerable risk | Risk that is accepted in a given context, based on current societal values |
| Residual risk | Risk remaining after protective measures have been applied |
| Safety function | A function, implemented by a safety-related system or external risk-reduction facility, intended to achieve or maintain a safe state for a specific hazardous event |
| Safe state | A state of the equipment under control in which the hazard is not present or is controlled (for example, motor de-energized, valve closed) |
| Safety-related system | A system that implements one or more safety functions |
| Equipment under control (EUC) | The machinery, plant, or process that is the source of the hazard |
| EUC control system | The system that controls the EUC during normal operation (typically the standard PLC) |
| Demand | An event that requires the safety function to act (for example, an operator opens a guard door) |
| Failure | Termination of the ability of an item to perform a required function |
| Fault | An abnormal condition that may cause a failure |
| Error | A discrepancy between a computed, observed, or measured value and the true or specified value |

#### Safe vs. Dangerous Failures

| Failure Type | Meaning | Example |
| --- | --- | --- |
| Safe failure | Failure that does *not* prevent the safety function from acting, or that leads to a spurious (false) trip | A safety relay de-energizes its outputs without a demand |
| Dangerous failure | Failure that prevents the safety function from acting when demanded | A contactor welded closed so the motor cannot be stopped |
| Detected failure | Failure revealed by diagnostics or proof testing | An input-channel discrepancy flagged by a safety PLC |
| Undetected failure | Failure that remains hidden until a demand or proof test | A latent stuck output that the diagnostics cannot see |

Failures are therefore classified into four combinations: safe detected, safe undetected, dangerous detected, and dangerous undetected. The dangerous undetected category is the main contributor to residual risk.

---

### Risk Reduction Model

Functional safety follows a *layered* approach. The risk of the EUC without protection is reduced by successive layers until the residual risk is at or below the tolerable level.

```mermaid
flowchart TD
    A[Hazard identification] --> B[Risk assessment: severity, exposure, probability, avoidance]
    B --> C{Is risk tolerable?}
    C -- Yes --> D[Document and monitor]
    C -- No --> E[Apply risk reduction: inherent design, guards, safety functions, procedures]
    E --> F[Specify safety functions and target integrity: SIL / PL / SIL CL]
    F --> G[Design and verify]
    G --> H[Validate against specification]
    H --> I[Operate, maintain, proof test, manage change]
    I --> B
```

The hierarchy of risk reduction commonly applied in machinery safety (for example, in ISO 12100) is:

1. **Inherently safe design**: eliminate the hazard or reduce it by design.
2. **Safeguarding and complementary protective measures**: fixed guards, interlocked guards, light curtains, emergency stop, and safety-related control functions.
3. **Information for use**: warnings, signs, training, and procedures.

Functional safety mainly concerns the second tier, where control systems perform the protective function. Administrative controls (tier 3) are the weakest form of risk reduction.

#### Risk Reduction Factor

If the unprotected process risk is $R_{unprotected}$ and the tolerable risk is $R_{tolerable}$, the required risk reduction factor is:

$$RRF_{required} = \frac{R_{unprotected}}{R_{tolerable}}$$

For a safety function operating in low-demand mode, the relationship with the average probability of failure on demand is:

$$RRF = \frac{1}{PFD_{avg}}$$

**Example**

A hazardous event is estimated to occur once per year without protection, and the tolerable frequency is once per 10,000 years. The required risk reduction is:

$$RRF_{required} = \frac{1}{0.0001} = 10{,}000$$

which corresponds to a required $PFD_{avg} \le 10^{-4}$. Under the IEC 61508 low-demand table (see below), this falls at the boundary between SIL 3 and SIL 4, so the target would be selected and justified with the risk-assessment method actually used [verify against the applicable standard and method].

---

### Major Standards Landscape

| Standard | Scope | Typical Use |
| --- | --- | --- |
| IEC 61508 | Generic functional safety of E/E/PE safety-related systems (parts 1-7); basis for sector standards | Component and device manufacturers, developers of safety PLCs and safety software |
| IEC 61511 | Functional safety for the process industry (Safety Instrumented Systems, SIS) | Chemical, oil and gas, and process plants |
| IEC 62061 | Functional safety of safety-related control systems for machinery | Machine builders (SIL CL approach) |
| ISO 13849-1 | Safety-related parts of control systems for machinery (Performance Levels) | Machine builders (PL approach) |
| ISO 13849-2 | Validation of safety-related parts of control systems | Verification and validation |
| ISO 12100 | General principles of machinery risk assessment and risk reduction | Machinery risk assessment |
| IEC 60204-1 | Electrical equipment of machines | Machine electrical design, stop categories |
| IEC 61131-6 | Functional safety requirements for PLCs | Safety-related PLC requirements |
| IEC 62443 | Industrial cybersecurity (relevant because security failures can affect safety) | Security and safety interaction |
| ISO 10218 / ISO/TS 15066 | Industrial robot safety, collaborative robots | Robotic applications |
| IEC 61800-5-2 | Safety functions of adjustable speed electrical power drive systems (STO, SS1, SLS, and others) | Drives with integrated safety |

Regional regulations (for example, the EU Machinery Directive/Regulation, OSHA and ANSI/RIA in the United States) determine which standards are applied and how compliance is demonstrated. Edition numbers and harmonization status change over time, so confirm the current versions for the jurisdiction.

---

### Safety Integrity Level (SIL)

**Safety Integrity Level** is a discrete level (1 to 4) specifying the target for the integrity of a safety function's performance. SIL 4 is the highest integrity. The level is assigned to a *safety function* (and achieved by the *system* implementing it), not to an individual component in isolation.

#### Operating Modes

| Mode | Definition | Metric |
| --- | --- | --- |
| Low demand mode | Safety function is demanded no more than once per year (and not more than twice the proof-test frequency) | Average probability of dangerous failure on demand, $PFD_{avg}$ |
| High demand mode | Demanded more than once per year | Probability of dangerous failure per hour, $PFH$ |
| Continuous mode | Safety function operates continuously to keep the EUC safe | $PFH$ |

Most machinery safety functions (for example, interlocked guard doors on a frequently accessed machine) are high-demand or continuous mode, while many process-industry protective functions are low-demand.

#### SIL Target Ranges (IEC 61508)

| SIL | Low demand: $PFD_{avg}$ | Low demand: RRF | High demand/continuous: PFH (per hour) |
| --- | --- | --- | --- |
| 1 | $\ge 10^{-2}$ to $< 10^{-1}$ | 10 to 100 | $\ge 10^{-6}$ to $< 10^{-5}$ |
| 2 | $\ge 10^{-3}$ to $< 10^{-2}$ | 100 to 1,000 | $\ge 10^{-7}$ to $< 10^{-6}$ |
| 3 | $\ge 10^{-4}$ to $< 10^{-3}$ | 1,000 to 10,000 | $\ge 10^{-8}$ to $< 10^{-7}$ |
| 4 | $\ge 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 | $\ge 10^{-9}$ to $< 10^{-8}$ |

#### Requirements Beyond the Numbers

Achieving a SIL involves three families of requirements, all of which must be met:

1. **Quantitative**: PFD/PFH target based on random hardware failures.
2. **Architectural constraints**: minimum hardware fault tolerance (HFT) and safe failure fraction (SFF) limits.
3. **Systematic capability**: rigor of the development process (lifecycle, verification, software techniques) to avoid systematic (design and software) faults.

A device may be described as "SIL 3 capable"; this means it can be used in a SIL 3 safety function when applied per its safety manual, not that any system using it automatically achieves SIL 3.

---

### Performance Level (PL) in ISO 13849-1

**Performance Level** classifies the ability of safety-related parts of a control system to perform a safety function under foreseeable conditions. Levels run from a (lowest) to e (highest).

| PL | Probability of Dangerous Failure per Hour (PFH) | Approximate SIL equivalence |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | None (outside SIL range) |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ | SIL 1 (roughly) |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ | SIL 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The SIL and PL correspondence is approximate and is used for comparison only. The two methods have different calculation procedures, so the correspondence does not replace proper application of the chosen standard.

#### Factors Determining PL

| Factor | Description |
| --- | --- |
| Category (B, 1, 2, 3, 4) | Structural architecture and fault behavior |
| MTTF$_d$ | Mean time to dangerous failure of each channel (low, medium, high) |
| DC | Diagnostic coverage (none, low, medium, high) |
| CCF | Common cause failure measures (a scoring procedure, minimum score commonly 65 points) |
| Software and systematic aspects | Development processes and measures against systematic faults |

**Categories (ISO 13849-1)**

| Category | Behavior |
| --- | --- |
| B | Basic; a fault can lead to loss of the safety function |
| 1 | Uses well-tried components and principles; fault can still cause loss of function but with higher reliability |
| 2 | A test function checks the safety function at suitable intervals; a fault between tests can cause loss of function |
| 3 | Single-fault tolerant: a single fault does not cause loss of the safety function; some (not all) faults are detected |
| 4 | Single-fault tolerant with accumulation of undetected faults considered; single faults are detected at or before the next demand where practicable |

#### Required Performance Level Selection (Risk Graph)

ISO 13849-1 Annex A provides a risk graph based on three parameters:

| Parameter | Options |
| --- | --- |
| S: Severity of injury | S1 slight (normally reversible), S2 serious (normally irreversible, including death) |
| F: Frequency and/or duration of exposure | F1 seldom to less often or short, F2 frequent to continuous or long |
| P: Possibility of avoiding the hazard | P1 possible under specific conditions, P2 scarcely possible |

The path through S, F, and P gives the *required* PL$_r$ (from a to e). The *achieved* PL, calculated from the design, must be greater than or equal to PL$_r$.

**Example**

A press with a hazard that can cause serious, irreversible injury (S2), where operators are exposed frequently (F2), and the hazard cannot readily be avoided (P2), results in PL$_r$ = e in the ISO 13849-1 risk graph.

---

### SIL Claim Limit and SIL CL (IEC 62061)

IEC 62061 uses **SIL Claim Limit (SIL CL)** for subsystems, which is the maximum SIL that can be claimed based on architectural constraints and systematic capability. The safety-related control system's overall PFH is computed by combining the PFH of its subsystems:

$$PFH_{total} = \sum_{i} PFH_{i}$$

where $PFH_i$ is the dangerous-failure-per-hour value of each series subsystem (sensor, logic solver, final element). A simple sum is the conservative common approach for series combination of independent subsystems in the safety function chain.

**Example: Series Subsystem Calculation**

A safety function chain consists of:

| Subsystem | PFH (per hour) |
| --- | --- |
| Light curtain (sensor) | $2.0 \times 10^{-9}$ |
| Safety PLC (logic) | $1.0 \times 10^{-9}$ |
| Two contactors (final element) | $3.0 \times 10^{-9}$ |

$$PFH_{total} = 2.0\times10^{-9} + 1.0\times10^{-9} + 3.0\times10^{-9} = 6.0\times10^{-9}\ \text{per hour}$$

**Output**

- $PFH_{total} = 6.0\times10^{-9}$ per hour, below $10^{-8}$, so the PFH value falls in the SIL 4 range of the table above.
- The overall claim is still limited by the **lowest SIL claim limit / systematic capability** among the subsystems and by architectural constraints. If the contactors are limited to SIL 3, the overall claim cannot exceed SIL 3 regardless of the PFH sum.

**Conclusion**: the numeric PFH is necessary but not sufficient. Architecture, systematic capability, and diagnostics all limit the claimable level.

---

### Architecture Concepts

#### Hardware Fault Tolerance (HFT)

HFT of N means that N+1 faults could cause loss of the safety function. HFT = 0 means a single fault can cause loss of the function; HFT = 1 means the function survives any single fault.

#### Voting Architectures (MooN)

An architecture "M out of N" (MooN) means M of N channels must function correctly for the safety function to be performed.

| Architecture | Meaning | Fault Tolerance (dangerous) | Notes |
| --- | --- | --- | --- |
| 1oo1 | Single channel | 0 | Lowest cost, no redundancy |
| 1oo2 | Either of two channels can perform the safety action | 1 | High safety, more spurious trips |
| 2oo2 | Both channels must act | 0 (for safe action) | High availability, low safety tolerance |
| 2oo3 | Any two of three channels agree | 1 | Balanced safety and availability |
| 1oo2D | 1oo2 with diagnostics | 1 | Common in safety PLC internal architecture |

**Note on convention**: in IEC 61508 the notation refers to how many channels must *perform the safety function* (dangerous failure perspective). Some texts phrase MooN in terms of channels required to *trip*, so always check the standard's convention.

#### Safe Failure Fraction (SFF)

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

where:

- $\lambda_S$ = rate of safe failures
- $\lambda_{DD}$ = rate of dangerous detected failures
- $\lambda_{DU}$ = rate of dangerous undetected failures

A high SFF indicates that most failures are either safe or detected. IEC 61508 (Route 1H) uses SFF and HFT together to limit the maximum SIL claimable for a subsystem.

#### Diagnostic Coverage (DC)

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

**Example: SFF and DC**

A component has failure rates (in FIT, failures per $10^9$ hours): $\lambda_S = 400$, $\lambda_{DD} = 450$, $\lambda_{DU} = 50$.

$$SFF = \frac{400 + 450}{400 + 450 + 50} = \frac{850}{900} \approx 0.944\ (94.4\%)$$



$$DC = \frac{450}{450 + 50} = 0.90\ (90\%)$$

**Output**

- SFF ≈ 94.4% (in the 90% to <99% band commonly labeled "medium-high" in architectural constraint tables)
- DC = 90% (labeled "medium" in ISO 13849-1, which uses bands of none, low, medium, and high)

The band labels differ between standards, so confirm classification against the standard used.

#### Common Cause Failure (CCF)

A CCF is a failure of multiple channels caused by a single event or shared cause (for example, a power surge, a shared cable, temperature, or a design flaw). Redundancy gives less benefit when CCF is significant. It is often modeled with a beta factor $\beta$, the fraction of a channel's failure rate that affects all channels simultaneously:

$$\lambda_{CCF} = \beta \, \lambda_{D}$$

Mitigations include diversity (different technologies or manufacturers), physical separation, environmental protection, and staggered proof testing.

---

### Probability Metrics: PFD and PFH

#### Simplified PFD for a 1oo1 Low-Demand Function

For a single channel with dangerous undetected failure rate $\lambda_{DU}$ and proof-test interval $T_i$, a common simplified approximation is:

$$PFD_{avg} \approx \frac{\lambda_{DU} \, T_i}{2}$$

This simple formula assumes a perfect proof test, constant failure rates, and negligible repair time. More complete models (IEC 61508-6) also account for detected failures, mean time to restoration, imperfect proof tests, and common cause.

**Example**

$\lambda_{DU} = 2 \times 10^{-7}$ per hour, proof-test interval $T_i = 8760$ h (one year):

$$PFD_{avg} \approx \frac{2\times10^{-7} \times 8760}{2} = 8.76 \times 10^{-4}$$

**Output**: $PFD_{avg} \approx 8.8\times10^{-4}$, within the SIL 3 low-demand range ($10^{-4}$ to $10^{-3}$) on the PFD criterion alone. Architectural constraints and systematic capability must also be satisfied.

#### Effect of Proof Test Interval

Because $PFD_{avg}$ grows roughly linearly with $T_i$ in this model, halving the proof-test interval roughly halves $PFD_{avg}$, if the proof test is effective. This is a practical lever, but proof tests require downtime and carry their own risks.

---

### Lifecycle Concepts

IEC 61508 defines a **safety lifecycle** that runs from concept through decommissioning. Simplified phases:

| Phase | Purpose |
| --- | --- |
| Concept and scope definition | Understand the EUC and its environment |
| Hazard and risk analysis | Identify hazards, assess risk (HAZOP, FMEA, What-if, LOPA) |
| Overall safety requirements | Allocate safety functions and target integrity |
| Safety requirements specification (SRS) | Define each safety function, response time, safe state, modes, and integrity |
| Design and development | Realize hardware and software according to the SRS |
| Integration and verification | Confirm that design meets the specification |
| Validation | Confirm that the delivered system meets the safety requirements in its actual application |
| Operation and maintenance | Proof testing, monitoring, incident reporting |
| Modification management | Assess impact of changes before making them |
| Decommissioning | Safely retire the system |

```mermaid
flowchart LR
    A[Concept] --> B[Hazard and risk analysis]
    B --> C[Safety requirements specification]
    C --> D[Design and development]
    D --> E[Verification]
    E --> F[Validation]
    F --> G[Operation and maintenance]
    G --> H[Modification]
    H --> B
    G --> I[Decommissioning]
```

#### Safety Requirements Specification (SRS)

A well-formed SRS for each safety function typically states:

- The hazardous event and the intended safe state
- The trigger (demand) conditions and input devices
- The output actions and final elements
- The required **process safety time** and **safety function response time**
- Operating mode (low, high, or continuous demand) and target integrity (SIL/PL)
- Reset requirements (manual vs. automatic), bypass and override rules
- Fault reaction behavior and diagnostic requirements
- Environmental and proof-test requirements

**Response Time Requirement**

The total response time of the safety function must be shorter than the time available before the hazard is realized:

$$t_{response,total} = t_{sensor} + t_{logic} + t_{actuator} + t_{stopping}\ \leq\ t_{safety}$$

**Example**: a light curtain (10 ms response), safety PLC (20 ms), and contactor and drive stopping time (150 ms) give a total of 180 ms. The safe distance to the hazard, calculated per ISO 13855 (using approach speed and total stopping time), must be based on this total.

---

### Safety Function Examples and Safe-State Concepts

| Safety Function | Typical Sensors | Logic | Final Elements | Safe State |
| --- | --- | --- | --- | --- |
| Emergency stop | E-stop pushbuttons (NC, positively opening) | Safety relay or safety PLC | Contactors, STO on drive | Motion stopped, energy removed |
| Interlocked guard door | Door-position switches (often dual channel, coded magnetic or tongue) | Safety relay or safety PLC | Contactors, drive STO | Hazardous motion stopped when door opens |
| Light curtain / area scanner | Type 4 (IEC 61496) ESPE | Safety controller | Contactors, valves | Machine stop on beam interruption |
| Two-hand control | Two pushbuttons with synchronous-actuation requirement | Safety relay or safety PLC | Contactors | Output off when either button released |
| Safe torque off (STO) | Command from safety controller | Drive internal safety circuit | Drive power stage | Torque-producing energy removed from motor |
| Overpressure protection (process) | Redundant pressure transmitters | SIS logic solver | Shutdown valves | Process depressurized or isolated |

#### De-energize-to-Trip Principle

Safety functions are normally designed so that loss of power, broken wire, or a component fault moves the system toward the safe state (fail-safe design). Emergency stop and guard-door circuits therefore use **normally closed** contacts and de-energize outputs to stop the hazard. Some process safety functions (for example, fire suppression) are *energize-to-trip*, which requires additional monitoring of power and line integrity.

#### Stop Categories (IEC 60204-1)

| Category | Description |
| --- | --- |
| 0 | Uncontrolled stop by immediate removal of power to the machine actuators |
| 1 | Controlled stop with power available to actuators to achieve the stop, then power removed |
| 2 | Controlled stop with power remaining available to the actuators |

---

### Diagnostics, Fault Detection, and Related Techniques

| Technique | Purpose |
| --- | --- |
| Dual-channel input with discrepancy monitoring | Detect stuck or mismatched contacts (for example, two contacts of a door switch disagreeing for longer than an allowed time) |
| Test pulses on outputs and inputs | Detect short circuits and cross-faults in wiring |
| Feedback monitoring (external device monitoring) | Read auxiliary contacts of contactors (mirror or positively guided contacts) to detect welded contacts |
| Watchdog timers | Detect processor or program-flow failures |
| Memory and CPU self-tests | Detect random hardware faults in the logic solver |
| Comparison of redundant channels | Detect divergence between independent channel results |
| Proof tests | Periodically exercise the function to reveal dangerous undetected failures |

**Example: Discrepancy Monitoring Logic (conceptual, structured text)**

```iecst
// Dual-channel guard-door input with discrepancy monitoring (conceptual)
// Note: Safety-rated function blocks from a certified safety library are used in real
// applications; this illustrates the concept only.
VAR
    bCh1_Closed   : BOOL;   // Channel 1 contact (door closed = TRUE)
    bCh2_Closed   : BOOL;   // Channel 2 contact
    tonDiscrep    : TON;    // Discrepancy timer
    bDiscrepFault : BOOL;
    bDoorSafe     : BOOL;
END_VAR

// Discrepancy exists when the two channels disagree
tonDiscrep(IN := (bCh1_Closed <> bCh2_Closed), PT := T#500ms);
bDiscrepFault := tonDiscrep.Q;   // Latch and require reset in a real implementation

// Safe enable only when both channels agree door is closed and no fault
bDoorSafe := bCh1_Closed AND bCh2_Closed AND NOT bDiscrepFault;
```

Notes: standard (non-safety) PLC code should not be used to implement a claimed safety function. Actual safety functions run on certified safety hardware with certified function blocks. Timer values and fault handling are application- and standard-dependent.

---

### Systematic vs. Random Failures

| Aspect | Random Hardware Failure | Systematic Failure |
| --- | --- | --- |
| Cause | Degradation mechanisms (wear, aging, random component defects) | Design errors, specification errors, software bugs, procedure errors |
| Modeling | Statistical, using failure rates ($\lambda$) | Not quantifiable in the same way; addressed through process rigor |
| Mitigation | Redundancy, diagnostics, proof testing, component quality | Lifecycle discipline, reviews, verification, independence, restricted language subsets, coding standards, testing |
| Standards concept | PFD/PFH, SFF, HFT | Systematic capability (SC 1-4), software integrity techniques |

Systematic failures cannot be reduced by redundancy alone if the redundant channels share the same flaw. This motivates diversity and independent verification.

---

### Safety Software and Programming Concepts

IEC 61508-3 and IEC 61131-6 emphasize disciplined software development for safety-related systems.

| Practice | Description |
| --- | --- |
| Restricted language subsets | Use limited, well-understood constructs (for example, Function Block Diagram or Ladder Logic with certified safety blocks) |
| Certified function block libraries | Pre-verified blocks such as emergency stop, two-hand control, muting, and guard-lock blocks |
| Separation of safety and standard programs | Safety logic runs in a separate safety task or safety CPU with protected memory |
| Change control and signature | Safety program checksums or signatures identify unauthorized changes; modifications need revalidation |
| Independent verification | Review or testing by someone who did not develop the code |
| Traceability | Requirements linked to code and test cases |
| Restricted data exchange | Standard-to-safety data exchange through defined, controlled interfaces (for example, non-safety data cannot directly influence safety outputs) |

---

### Safety Communication Concepts

When safety signals travel over industrial networks, the network is treated as a **black channel**: the safety protocol layer assumes the underlying network is unreliable and adds its own protections.

| Threat | Countermeasure in Safety Protocol |
| --- | --- |
| Corruption | CRC over safety data |
| Repetition | Sequence numbers or counters |
| Loss | Sequence numbers and timeouts |
| Insertion | Unique connection identifiers and addressing |
| Incorrect sequence | Sequence numbering |
| Delay | Watchdog/timeout supervision |
| Masquerade | Authentication via unique identifiers and CRC coverage of address data |

Examples of safety protocols include PROFIsafe, CIP Safety, FSoE (Safety over EtherCAT), and openSAFETY. Each is certified for specific SIL/PL levels when implemented per the vendor's safety manual.

---

### Safety PLC vs. Standard PLC

| Aspect | Standard PLC | Safety PLC |
| --- | --- | --- |
| Purpose | Control of normal operation | Execution of safety functions (may also handle standard control on the same platform) |
| Architecture | Typically single processor | Redundant or diverse channels with cross-checking (for example, 1oo2D) |
| Diagnostics | Basic | Extensive self-tests, input/output monitoring, memory checks |
| Certification | Not certified for safety | Certified by independent bodies to IEC 61508 (SIL) and often ISO 13849-1 (PL) |
| Programming | Standard IEC 61131-3 instructions | Safety-certified instruction set and function blocks, restricted subset |
| Fault reaction | May continue running | Enters safe state upon detected dangerous fault |
| Safe I/O | Not applicable | Dual-channel inputs, test pulses, safe outputs |

Combined controllers that run both standard and safety programs exist, but the safety part remains logically and functionally separated and certified.

---

### Common Terminology Quick Reference

| Term | Meaning |
| --- | --- |
| SIF | Safety Instrumented Function (safety function implemented by an SIS in process industries) |
| SIS | Safety Instrumented System (sensors, logic solver, and final elements) |
| SRS | Safety Requirements Specification |
| SRP/CS | Safety-Related Part of a Control System (ISO 13849-1) |
| SRECS | Safety-Related Electrical Control System (IEC 62061) |
| PL$_r$ | Required performance level |
| SC | Systematic capability |
| SFF | Safe failure fraction |
| HFT | Hardware fault tolerance |
| DC | Diagnostic coverage |
| MTTF$_d$ | Mean time to dangerous failure |
| $\lambda$ (lambda) | Failure rate (per hour), often expressed in FIT |
| FIT | Failure In Time, one failure per $10^9$ device-hours |
| MTTR | Mean time to repair |
| PFD / PFH | Probability of failure on demand / per hour |
| LOPA | Layer of Protection Analysis |
| HAZOP | Hazard and Operability study |
| FMEA / FMEDA | Failure Mode and Effects Analysis / with Diagnostic Analysis |
| STO / SS1 / SLS | Safe Torque Off / Safe Stop 1 / Safely Limited Speed (drive safety functions) |
| Proof test | Periodic test to detect dangerous undetected failures |
| Mission time | Period over which safety claims are valid before replacement or overhaul |
| Safety manual | Manufacturer document defining constraints for using a device in a safety function |
| Functional safety assessment | Independent judgment of whether functional safety has been achieved |

---

### Common Misconceptions

- **"A SIL 3 PLC makes my machine SIL 3."** Integrity is a property of the complete safety function (sensor, logic, final element, wiring, and procedures), not of one component.
- **"Redundancy alone guarantees safety."** Redundancy helps with random failures, but common cause and systematic faults can defeat it.
- **"Standard PLC logic with a safety relay in series is always equivalent."** Equivalence depends on the architecture, diagnostics, and rating of the whole chain and needs to be demonstrated, not assumed.
- **"Certification ends the work."** Safe operation depends on installing per the safety manual, proof testing, managing changes, and training.
- **"Bypassing a safety function temporarily is harmless."** Bypasses need controlled procedures, compensating measures, and restoration checks. Many incidents involve defeated or bypassed safeguards.
- **"Functional safety equals cybersecurity."** They are different disciplines, though a security breach can compromise safety, so both must be considered together.

---

### Summary

- Functional safety concerns the correct operation of active safety functions that reduce risk to a tolerable level, throughout the whole lifecycle.
- Key vocabulary: hazard, risk, tolerable risk, safety function, safe state, EUC, demand, safe and dangerous failures, detected and undetected failures.
- Integrity is expressed as SIL (IEC 61508, IEC 61511, IEC 62061) or PL (ISO 13849-1), and depends on quantitative targets (PFD/PFH), architectural constraints (HFT, SFF, category), and systematic capability.
- Standards form a family: IEC 61508 as the generic basis, IEC 61511 for process, IEC 62061 and ISO 13849-1 for machinery, and IEC 61131-6 for PLCs.
- Practical safety design uses redundancy, diagnostics, fail-safe (de-energize-to-trip) principles, certified components and function blocks, and disciplined validation and proof testing.
- Values, tables, and category rules vary by standard edition and application. Confirm details with the current standard and the component's safety manual before design or certification decisions.

**Related Topics**

- Risk assessment methods: ISO 12100, HAZOP, LOPA, and risk graphs
- Safety PLC architectures and certified hardware platforms
- Safety function blocks: emergency stop, guard door, two-hand control, muting
- Safety relays and safety controllers compared
- Safe drive functions: STO, SS1, SLS, SDI (IEC 61800-5-2)
- Safety networks: PROFIsafe, CIP Safety, FSoE
- Proof test design and management of proof-test intervals
- FMEDA and calculation of PFD/PFH for subsystems
- Safety validation, functional testing, and documentation
- Interaction of functional safety and industrial cybersecurity (IEC 62443)