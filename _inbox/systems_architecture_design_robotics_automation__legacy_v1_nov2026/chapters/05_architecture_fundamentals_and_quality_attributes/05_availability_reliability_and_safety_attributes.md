## Availability, Reliability and Safety Attributes


### Overview

Availability, reliability, and safety are dependability-related quality attributes. They describe whether a system is ready to perform its function, whether it continues to perform correctly over time, and whether it avoids causing unacceptable harm. In robotics and automation these attributes are tightly coupled to physical consequences: a stalled mobile robot blocks a warehouse aisle, a drifting sensor corrupts a process, and an uncontrolled manipulator can injure a person. Architecture is the main lever for achieving them, since most dependability properties emerge from structure (redundancy, isolation, monitoring, fault handling) rather than from any single component.

The three attributes are related but distinct, and improving one does not automatically improve the others.

| Attribute | Question It Answers | Typical Measure |
| --- | --- | --- |
| **Availability** | Is the system ready and able to deliver service when needed? | Uptime fraction, downtime per period |
| **Reliability** | Does the system continue to function correctly for a specified duration under stated conditions? | Failure rate, MTBF, probability of survival |
| **Safety** | Does the system avoid unacceptable risk of harm to people, property, or environment? | Hazard rates, integrity levels, risk reduction |

A system can be highly available but unsafe (a robot that always runs, including when a guard fails), or safe but unavailable (a robot that stops at the slightest anomaly). Architects must decide the priority among them for each function and document the tradeoffs.

**Key Points**

- These attributes must be specified through **measurable scenarios** tied to hazards, operating conditions, and mission profiles.
- **Safety is not the same as reliability.** A reliable component can still cause a hazard if its specified behavior is itself unsafe, and an unreliable component can be safe if its failures lead to a safe state.
- **Fail-safe design** frequently reduces availability. The architecture should make this tradeoff explicit rather than accidental.
- Dependability comes from **layered defenses**: fault avoidance, fault detection, fault containment, and fault tolerance.
- **Common-cause failures** undermine redundancy, so independence between redundant channels must be argued and evidenced.
- Software failures are systematic, not random, so probabilistic hardware-style arguments do not transfer directly to software. Process rigor and architectural mitigation are typically used instead.
- Numerical values in examples are illustrative. Real targets must come from hazard analysis, applicable standards, and operational data.

### Core Terminology

The dependability vocabulary follows the fault-error-failure chain widely used in the literature.

| Term | Meaning |
| --- | --- |
| **Fault** | A defect or abnormal condition (a design flaw, a loose connector, a corrupted parameter) |
| **Error** | A deviation of internal state from the correct state, caused by a fault |
| **Failure** | Deviation of delivered service from the specified service, visible at the system boundary |
| **Hazard** | A potential source of harm |
| **Risk** | Combination of the probability of harm and its severity |
| **Safe state** | A condition in which the system poses no unacceptable risk (for example, power removed from actuators) |
| **Fault tolerance** | Ability to continue delivering service despite faults |
| **Fail-safe** | Failure leads to a safe state |
| **Fail-operational** | System continues operating, possibly degraded, after a failure |
| **Fail-silent** | A failed component produces no output rather than incorrect output |

A fault becomes an error when activated, and an error becomes a failure when it propagates to the service boundary. Architectural tactics intervene at each step of this chain.

```mermaid
flowchart LR
    F[Fault] -->|activation| E[Error]
    E -->|propagation| FL[Failure]
    FL -->|consequence| H[Hazard / Loss of Service]
    P1[Prevention: reviews, standards, component derating] -.-> F
    P2[Detection: monitors, plausibility checks, watchdogs] -.-> E
    P3[Containment: isolation, partitioning] -.-> FL
    P4[Recovery: failover, safe state, restart] -.-> H
```

### Availability

#### Definition and Measures

Availability is the probability that a system is operational at a given instant, or the fraction of time it is operational over a period. For a repairable system, steady-state availability is commonly expressed as:

$$A = \frac{MTBF}{MTBF + MTTR}$$

where $MTBF$ is the mean time between failures and $MTTR$ is the mean time to repair or recover. This shows two levers: increase time between failures or reduce time to recover. In many robotic deployments, reducing $MTTR$ (fast restart, hot-swappable modules, remote diagnosis, automatic recovery) is cheaper than raising $MTBF$.

Downtime over a period follows directly:

$$\text{Downtime} = (1 - A) \times \text{Period}$$

| Availability | Approximate Downtime per Year |
| --- | --- |
| 99% | About 3.65 days |
| 99.9% | About 8.8 hours |
| 99.99% | About 53 minutes |
| 99.999% | About 5.3 minutes |

Availability targets should state what counts as "available" (full function, degraded function, or any function), the measurement window, and whether planned maintenance is excluded.

#### Related Measures

| Measure | Meaning |
| --- | --- |
| **MTBF** | Mean time between failures for repairable items |
| **MTTF** | Mean time to failure for non-repairable items |
| **MTTR** | Mean time to repair or recover |
| **MTBCF** | Mean time between critical failures |
| **Mission availability** | Availability during a defined mission window rather than calendar time |
| **Recovery time objective (RTO)** | Target maximum time to restore service |
| **Fleet availability** | Fraction of a robot fleet operational at a time |

#### Availability Tactics

| Category | Tactics |
| --- | --- |
| **Fault detection** | Heartbeats, watchdog timers, ping/echo, timestamp and sequence checks, self-tests, exception monitoring |
| **Fault recovery (preparation)** | Active redundancy (hot spare), passive redundancy (warm spare), cold spare, checkpointing, state synchronization |
| **Fault recovery (reintegration)** | Rollback, retry, resynchronization, gradual reintroduction of a repaired component |
| **Fault prevention** | Component derating, removal from service before failure (predictive maintenance), transactions, increased competence set |
| **Graceful degradation** | Continue at reduced capability (lower speed, fewer sensors, simplified planning) |

Predictive maintenance turns maintenance from unplanned to planned downtime, which is relevant for automation with wear items such as gearboxes, bearings, and batteries. Its effectiveness depends on the quality of condition monitoring data and the validity of degradation models.

#### Availability of Redundant Configurations

For $n$ independent components in parallel where the system works if at least one works, and each has availability $A_c$, the system availability is:

$$A_{sys} = 1 - (1 - A_c)^n$$

For components in series (all must work):

$$A_{sys} = \prod_{i=1}^{n} A_i$$

**Example**

Two independent controllers, each with $A_c = 0.99$, in a hot-standby parallel arrangement:

$$A_{sys} = 1 - (1 - 0.99)^2 = 0.9999$$

This assumes independent failures and instantaneous, perfect failover. Real systems have common-cause failures (shared power supply, shared software defect, shared network) and imperfect switchover, so the achieved availability is typically lower than the idealized result. Redundancy also adds series elements such as voters, switches, and synchronization links that themselves can fail.

### Reliability

#### Definition and Measures

Reliability is the probability that a system performs its required function under stated conditions for a specified time. With a constant failure rate $\lambda$ (the exponential model, appropriate for the "useful life" portion of a hardware component's life), reliability and MTTF are:

$$R(t) = e^{-\lambda t}$$



$$MTTF = \frac{1}{\lambda}$$

Failure rates are often expressed in FIT (failures in time), where 1 FIT equals one failure per $10^9$ device-hours.

Hardware failure rates over a lifetime are often described by the **bathtub curve**: a higher early-failure (infant mortality) region, a roughly constant useful-life region, and a rising wear-out region. The constant-rate model applies only to the middle region, so wear-out items such as brushes, bearings, relays, and batteries need models that capture increasing hazard rates (for example Weibull models).

The Weibull reliability function is:

$$R(t) = e^{-(t/\eta)^{\beta}}$$

where $\eta$ is the characteristic life and $\beta$ is the shape parameter ($\beta < 1$ suggests infant mortality, $\beta \approx 1$ suggests random failures, $\beta > 1$ suggests wear-out).

#### Reliability Block Diagrams

Reliability block diagrams (RBDs) express how component reliability combines into system reliability.

| Configuration | System Reliability |
| --- | --- |
| Series (all must work) | $R_{sys} = \prod_{i=1}^{n} R_i$ |
| Parallel (at least one must work) | $R_{sys} = 1 - \prod_{i=1}^{n} (1 - R_i)$ |
| k-out-of-n | Sum of binomial terms for at least $k$ working |

For a 2-out-of-3 (2oo3) arrangement of identical, independent channels with reliability $R$:

$$R_{2oo3} = 3R^2 - 2R^3$$

2oo3 voting tolerates a single channel failure while still producing a correct majority output, and is common in safety and high-availability designs. It assumes independent failures, a reliable voter, and that channel outputs are comparable.

```mermaid
flowchart LR
    S[Sensor Input] --> A[Channel A]
    S --> B[Channel B]
    S --> C[Channel C]
    A --> V{2oo3 Voter}
    B --> V
    C --> V
    V --> O[Output]
```

#### Software Reliability

Software does not wear out, but it contains latent design defects that are activated by particular inputs, states, or timing. Software failures are therefore **systematic** rather than random: they recur whenever the triggering condition recurs. Consequences for architecture:

- Replicating identical software in redundant channels does **not** protect against a design defect, since all replicas fail together on the same input.
- **Diversity** (independently developed software, different algorithms, different toolchains) can reduce common-mode software failures, though studies suggest independently developed versions can still share correlated faults. [Inference] The benefit of design diversity is therefore real but generally smaller than an independence assumption would suggest.
- Statistical software reliability growth models exist, but their applicability to high-integrity claims is limited. Process rigor, verification, and architectural containment usually carry more weight in high-integrity contexts.
- Robotics software adds sources of failure such as timing violations, sensor misinterpretation, unhandled environment conditions, and learned components with data-dependent behavior.

#### Reliability Tactics

- **Redundancy:** hardware and information redundancy (parity, CRC, ECC memory).
- **Diversity:** different sensing modalities, algorithms, or implementations.
- **Robust design:** derating, environmental protection (ingress protection, vibration isolation), margin.
- **Defensive programming:** input validation, range and plausibility checks, assertion checking, bounded resource use.
- **Fault isolation:** process and memory separation so one defect does not corrupt other components.
- **Testing and burn-in:** screening for early failures and validating under environmental stress.
- **Configuration and change control:** preventing untracked changes from introducing new faults.

### Safety

#### Definition and Scope

Safety is freedom from unacceptable risk. It is a system property that depends on the hazards present, the environment, human interaction, and the mission, so it cannot be established for a component in isolation. Risk is commonly characterized as a combination of severity and likelihood (and, in some methods, exposure and controllability):

$$\text{Risk} = f(\text{Severity}, \text{Probability of occurrence})$$

The functional form differs by method and standard. It is often applied qualitatively through risk matrices or graphs, and quantitatively through target failure rates for safety functions.

#### Safety Versus Security and Reliability

| Aspect | Reliability | Safety | Security |
| --- | --- | --- | --- |
| Concern | Continued correct function | Avoiding harm | Resisting malicious action |
| Failure source | Faults and wear | Hazardous behavior (including from correct function) | Intentional attack |
| Typical remedy | Redundancy, robustness | Hazard mitigation, safe states | Access control, encryption, hardening |

The attributes interact: a security compromise can defeat a safety function, so many modern standards and practices require considering security for safety-related systems.

#### Hazard Analysis and Risk Assessment

Safety requirements originate from hazard analysis. Widely used techniques include:

| Technique | Purpose |
| --- | --- |
| **PHA (Preliminary Hazard Analysis)** | Early identification of hazards and initial risk ranking |
| **HAZOP** | Structured guide-word review of deviations in process or data flow |
| **FMEA/FMECA** | Bottom-up analysis of component failure modes and their effects (with criticality ranking in FMECA) |
| **FTA (Fault Tree Analysis)** | Top-down analysis of combinations of causes leading to a hazardous event |
| **ETA (Event Tree Analysis)** | Forward analysis of outcomes following an initiating event |
| **STPA** | System-theoretic method focusing on unsafe control actions, useful for software and human-machine interaction |
| **CCA (Common Cause Analysis)** | Identifies shared causes that defeat independence |

Techniques are complementary. Bottom-up methods such as FMEA find component-level failure effects, while top-down and control-structure methods such as FTA and STPA better capture combinations and system-level interactions.

**Example: fault tree fragment**

```mermaid
flowchart TD
    TOP[Top Event: Robot moves while person in hazard zone]
    TOP --> G1{AND}
    G1 --> E1[Unintended motion command issued]
    G1 --> G2{OR}
    G2 --> E2[Protective field not detected]
    G2 --> E3[Stop signal not delivered to drive]
    E1 --> G3{OR}
    G3 --> E4[Planner fault]
    G3 --> E5[Corrupted setpoint]
    E2 --> E6[Scanner failure undetected]
    E2 --> E7[Scanner misconfigured]
    E3 --> E8[Safety controller failure]
    E3 --> E9[Wiring fault]
```

For independent basic events combined through gates, probabilities combine as:

$$P_{AND} = \prod_{i} P_i \qquad P_{OR} \approx \sum_{i} P_i \ \ (\text{for small } P_i)$$

The OR approximation is valid only for small, independent probabilities. Fault tree quantification depends on credible failure data and on identifying dependent events, which is the most common weakness in practice.

#### Safety Integrity and Standards

Safety requirements are commonly expressed as integrity levels tied to the required risk reduction. Frameworks commonly encountered in robotics and automation include:

| Standard | Domain and Concept (summary) |
| --- | --- |
| **IEC 61508** | Generic functional safety of electrical/electronic/programmable systems; Safety Integrity Levels (SIL 1 to 4) |
| **ISO 13849-1** | Safety-related parts of control systems in machinery; Performance Levels (PL a to e) and categories |
| **IEC 62061** | Functional safety of machinery control systems; SIL-based |
| **ISO 10218-1/-2** | Safety requirements for industrial robots and robot systems/integration |
| **ISO/TS 15066** | Collaborative robot safety requirements (technical specification) |
| **ISO 13482** | Personal care robots |
| **ISO 26262** | Automotive functional safety (relevant to some mobile and autonomous vehicles) |
| **ISO 21448 (SOTIF)** | Safety of the intended functionality, addressing hazards without a fault, relevant to perception limits |
| **ANSI/RIA R15.08** | Safety for industrial mobile robots (North American context) |

Standard numbers, editions, and scope change over time, and applicability depends on product type, market, and jurisdiction. Teams should confirm current editions and obligations with the relevant standards bodies and a qualified safety assessor. The table above is a summary and is not a substitute for the standards themselves.

For a safety function operating in high-demand or continuous mode, IEC 61508 associates each SIL with a target range of dangerous failure rate. The commonly cited continuous-mode targets, in probability of dangerous failure per hour, are approximately:

| SIL | Target dangerous failure rate per hour |
| --- | --- |
| SIL 1 | $\ge 10^{-6}$ to $< 10^{-5}$ |
| SIL 2 | $\ge 10^{-7}$ to $< 10^{-6}$ |
| SIL 3 | $\ge 10^{-8}$ to $< 10^{-7}$ |
| SIL 4 | $\ge 10^{-9}$ to $< 10^{-8}$ |

These ranges should be verified against the current edition of the standard before use in any real design.

#### Architectural Concepts for Safety

**Safe state and fail-safe design.** Define the safe state for each operating mode and ensure that loss of power, loss of signal, or detected fault leads to it. For many industrial robots the safe state is power removed from actuators with brakes applied, often implemented via a safe torque off (STO) function. A safe state may be mode-dependent: stopping is safe for an arm but not necessarily for an aerial vehicle or a vehicle on a slope.

**Separation and independence.** Isolate safety functions from non-safety functions so that failures or modifications in the latter cannot compromise the former. This limits the amount of software and hardware that must meet high integrity requirements.

**Safety controller and monitor pattern.** An independent monitor observes the primary controller and can inhibit outputs.

```mermaid
flowchart LR
    subgraph Non-Safety Domain
        PLN[Planner and Perception]
        CTRL[Main Motion Controller]
    end
    subgraph Safety Domain
        SM[Safety Monitor / Safety PLC]
        STO[Safe Torque Off]
    end
    SCAN[Safety Scanner] --> SM
    EST[E-Stop] --> SM
    ENC[Encoders] --> CTRL
    ENC --> SM
    PLN --> CTRL
    CTRL --> DRV[Drives]
    SM -- speed and position limits --> CTRL
    SM --> STO
    STO --> DRV
    DRV --> ACT[Actuators]
```

The safety domain depends on its own sensors and its own path to the drives, so a fault in the planner or main controller cannot defeat the protective function.

**Architectural patterns for safety.**

| Pattern | Description | Tradeoff |
| --- | --- | --- |
| **Single channel with diagnostics** | One channel plus self-tests and monitoring | Low cost, limited fault tolerance |
| **1oo2 (dual channel, either can trigger safe action)** | Two channels, a fault in either leads to safe state | Improves safety, reduces availability (spurious trips) |
| **2oo2** | Both channels must agree to act | Improves availability against spurious trips, reduces safety on dangerous failures |
| **2oo3 voting** | Majority vote among three channels | Balances safety and availability, higher cost and complexity |
| **Diverse redundancy** | Redundant channels using different hardware, software, or sensing principles | Reduces common-cause failures, raises development cost |
| **Monitor-actuator (checker) pattern** | A simpler, verifiable monitor constrains a complex controller | Bounds risk from complex or learned components |
| **Safety envelope / runtime assurance (simplex)** | Complex controller is used while inside a verified envelope, with a simple backup taking over otherwise | Requires a credible, verified envelope |
| **Watchdog with safe-state trigger** | Independent timer resets or shuts down on missed heartbeat | Watchdog must itself be independent and correctly configured |

The 1oo2 versus 2oo2 distinction illustrates the safety-availability tension: architectures that bias toward safe action tend to trip more often.

#### Diagnostic Coverage and Fault Metrics

Safety standards commonly use metrics that characterize how well faults are detected:

- **Diagnostic Coverage (DC):** fraction of dangerous failures detected by diagnostics.
- **Safe Failure Fraction (SFF):** fraction of failures that are either safe or detected.
- **Hardware Fault Tolerance (HFT):** number of faults a system can tolerate while still performing its safety function.
- **Common Cause Failure factor ($\beta$):** fraction of failures affecting multiple redundant channels simultaneously.

Diagnostic coverage is often expressed as:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

where $\lambda_{DD}$ is the rate of dangerous detected failures and $\lambda_{DU}$ is the rate of dangerous undetected failures.

A simplified model of a redundant pair accounting for common cause failure shows why $\beta$ dominates:

$$\lambda_{sys} \approx \lambda_{indep\text{-}pair} + \beta \lambda$$

For small $\beta$, the common-cause term $\beta \lambda$ often exceeds the probability of coincident independent failures, which explains why independence arguments and diversity receive heavy scrutiny. This is a simplified illustration, and standards provide specific calculation methods.

### Safety of Learned and Complex Components

Learned perception and planning components challenge conventional safety arguments because their behavior is data-dependent, difficult to specify exhaustively, and hard to verify by inspection. Common architectural responses:

- **Bound the consequence, not the model.** Place a simple, verifiable safety layer (speed and separation monitoring, geofencing, force limits, independent sensing) between the learned component and the actuators.
- **Define an operational design domain (ODD)** and detect when the system leaves it.
- **Use uncertainty estimation and out-of-distribution detection** as inputs to degradation and stop decisions. [Inference] The reliability of such estimators under distribution shift is itself an open concern and should not be assumed.
- **Use redundant, diverse sensing** so that a perception failure in one modality is caught by another.
- **Log inputs, outputs, and versions** for incident analysis.
- **Address SOTIF-type hazards** where the system behaves as designed but the design is inadequate for the situation.

### Quality Attribute Scenarios

Dependability requirements should be written in six-part scenario form.

**Example**

**Availability scenario:**

- Source: internal fault in the primary localization module
- Stimulus: module stops publishing pose
- Artifact: navigation stack
- Environment: normal operation, robot in transit
- Response: heartbeat monitor detects loss, standby localization takes over, robot continues at reduced speed
- Response measure: detection within 200 ms, takeover within 1 s, no mission abort

**Reliability scenario:**

- Source: environment (vibration and temperature cycling)
- Stimulus: continuous operation over the maintenance interval
- Artifact: joint drive and encoder assembly
- Environment: specified duty cycle and environmental profile
- Response: continues to meet positioning specification
- Response measure: probability of survival of at least a stated value over the maintenance interval, supported by test and field evidence

**Safety scenario:**

- Source: person entering the protective zone
- Stimulus: intrusion detected by safety scanner
- Artifact: safety controller and drive stop function
- Environment: robot moving at operational speed, planner in an arbitrary state
- Response: robot decelerates and enters a protective stop
- Response measure: stop within the distance derived from the applicable safeguarding calculation, even under injected planner faults

Each scenario names the environment and operating mode, since dependability claims are conditional on them.

### Degradation Modes and Fault Handling

A well-designed system defines operating modes and transitions in response to faults.

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Degraded: non-critical fault detected
    Degraded --> Nominal: fault cleared and verified
    Degraded --> ProtectiveStop: further fault or limit exceeded
    Nominal --> ProtectiveStop: safety function triggered
    ProtectiveStop --> Nominal: hazard removed and operator reset
    ProtectiveStop --> Fault: unrecoverable fault
    Fault --> Maintenance: technician access
    Maintenance --> Nominal: repair verified
```

Design considerations:

- **Fault classification:** distinguish faults by severity and required response (warn, degrade, stop).
- **Fault reaction time:** the time from fault occurrence to reaching the safe state must fit within the process safety time.
- **Recovery rules:** automatic restart after a fault can itself be hazardous, so restart conditions (operator acknowledgement, verified clear zone) must be defined.
- **Latent fault detection:** periodic proof tests or online diagnostics to reveal dormant failures in standby or protective components. An undetected failed backup provides false assurance.
- **Fault reporting:** clear diagnostics reduce MTTR and support maintenance.

### Analysis Workflow

A typical sequence for dependability engineering in a robotic system:

1. Define system boundary, operating modes, and operating environment.
2. Identify hazards and assess risk (PHA, HAZOP, STPA).
3. Derive safety goals and functional safety requirements, including safe states and reaction times.
4. Allocate requirements to architecture elements and assign integrity levels.
5. Select tactics and patterns (redundancy, diversity, monitors, isolation).
6. Analyze failure behavior (FMEA, FTA, CCA) and quantify where evidence permits.
7. Verify and validate through analysis, testing, fault injection, and field evidence.
8. Build the safety case linking claims, arguments, and evidence.
9. Monitor operation, feed back incidents and field data, and update the analysis.

### Verification and Validation

| Method | Purpose |
| --- | --- |
| **Fault injection** | Confirm detection and reaction when faults are introduced (sensor dropout, corrupted messages, killed processes, delayed responses) |
| **Hardware-in-the-loop and software-in-the-loop testing** | Exercise fault handling with real or simulated hardware |
| **Simulation-based scenario testing** | Cover dangerous or rare situations safely |
| **Accelerated life and environmental testing** | Estimate reliability of hardware under stress |
| **Chaos-style testing for distributed systems** | Verify recovery behavior of fleet and cloud components |
| **Proof testing** | Periodically verify that protective functions work |
| **Field data analysis** | Compare observed failure rates to predictions |
| **Safety case review** | Independent assessment of claims and evidence |

Results depend on test coverage and the fidelity of the test environment, and tests can show the presence of faults but cannot prove their absence. Verification should be repeated after changes to software, hardware, configuration, or the operating environment.

### The Safety Case

A safety case is a structured argument, supported by evidence, that a system is acceptably safe for a given application and environment. A common structure links claims, arguments, and evidence, often expressed in Goal Structuring Notation (GSN).

```mermaid
flowchart TD
    G0["Claim: The robot cell is acceptably safe in its intended environment"]
    G0 --> G1["Claim: All identified hazards are mitigated"]
    G0 --> G2["Claim: Safety functions meet required integrity"]
    G0 --> G3["Claim: Residual risk is acceptable"]
    G1 --> E1["Evidence: Hazard analysis and risk assessment"]
    G2 --> E2["Evidence: FMEA, FTA, diagnostic coverage calculations"]
    G2 --> E3["Evidence: Fault injection and timing test results"]
    G3 --> E4["Evidence: Residual risk review and operating instructions"]
```

The strength of a safety case depends on the quality of evidence and the validity of its assumptions. Assumptions about the environment, operator behavior, and independence of channels should be stated explicitly and monitored in operation.

### Tradeoffs with Other Quality Attributes

| Conflict | Description |
| --- | --- |
| Safety vs. availability | Conservative fail-safe behavior causes more stops; 1oo2 trips more than 1oo1 |
| Safety vs. performance | Speed limits, monitoring overhead, and redundancy reduce throughput and add latency |
| Reliability vs. cost | Higher-grade components and redundancy raise unit cost |
| Redundancy vs. complexity | Added channels, voters, and synchronization introduce new failure modes |
| Safety vs. modifiability | Certified components and safety cases make change expensive; separation of safety and non-safety code limits the impact |
| Safety vs. autonomy | Learned or adaptive behavior is harder to bound and certify |
| Availability vs. security | Automatic updates and remote access increase exposure; strict controls slow recovery |
| Diagnostics vs. availability | More thorough self-tests improve safety but can cause nuisance faults |

These decisions should be captured in architectural decision records, with the hazard analysis and reasoning that motivated them.

### Worked Example: Autonomous Mobile Robot Dependability Design

**Example**

**System:** an autonomous mobile robot (AMR) transporting loads in a shared warehouse with people.

**Selected dependability drivers (illustrative):**

| ID | Driver | Attribute |
| --- | --- | --- |
| D-1 | Robot must stop before contact with a person detected in its path | Safety |
| D-2 | Fleet must complete at least a target fraction of scheduled missions per shift | Availability |
| D-3 | Drive and battery subsystems must meet a target survival probability over a maintenance interval | Reliability |
| D-4 | A single sensor loss must not cause an unsafe state or a full mission abort | Safety and availability |

**Architecture decisions:**

1. **Independent safety domain:** a safety-rated laser scanner connected directly to a safety controller that can command STO on the drives, independent of the navigation computer (addresses D-1).
2. **Speed and separation monitoring:** the safety controller enforces speed limits tied to protective and warning field sizes, using stopping distance derived from vehicle mass and braking performance.
3. **Redundant localization:** LiDAR-based and visual/wheel-odometry-based estimates with a consistency monitor; disagreement triggers degraded speed (addresses D-4).
4. **Graceful degradation:** loss of a non-critical sensor reduces speed and disables some behaviors while the robot completes its trip to a maintenance point (addresses D-2 and D-4).
5. **Watchdogs and heartbeats:** navigation, perception, and fleet-communication processes publish heartbeats; missed heartbeats trigger recovery or degraded mode.
6. **Fleet-level recovery:** if a robot fails, the fleet manager reassigns its mission and routes other robots around it (addresses D-2).
7. **Condition monitoring:** motor current, temperature, and battery state-of-health trended to schedule maintenance before failure (addresses D-3).
8. **Hot-swappable battery and modular drive units:** reduce $MTTR$ (addresses D-2).

The stopping-distance requirement can be estimated in simplified form as:

$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2a}$$

where $v$ is vehicle speed, $t_{react}$ is the total reaction time (detection, processing, and actuation delay), and $a$ is the guaranteed deceleration. The protective field must be at least this large, plus margins and allowances specified by the applicable standards. The formula assumes constant deceleration on a known surface, and real designs must account for load variation, floor conditions, brake wear, and measurement uncertainty.

**Illustrative numbers:** at $v = 1.5\ \text{m/s}$, $t_{react} = 0.15\ \text{s}$, and $a = 1.0\ \text{m/s}^2$:

$$d_{stop} = 1.5 \times 0.15 + \frac{1.5^2}{2 \times 1.0} = 0.225 + 1.125 = 1.35\ \text{m}$$

This shows that deceleration dominates at higher speeds, which is why speed limits tied to field size are a common architectural tactic. Values are illustrative and must be derived from the actual vehicle, hazard analysis, and applicable standards.

**Verification plan:**

- Fault injection on the navigation computer (crash, hang, corrupted output) while the stop path is exercised.
- Measurement of the full detection-to-halt time and stopping distance across load and floor conditions.
- Sensor dropout and inconsistency scenarios for the localization monitor.
- Long-duration soak testing to expose latent faults and gather reliability evidence.
- Fleet-level failure and reassignment tests.

### Monitoring and Operational Feedback

Dependability claims rest on assumptions that must be checked during operation.

- **Health monitoring:** track fault counts, restarts, diagnostic results, temperature, and wear indicators.
- **Field failure analysis:** compare observed failure rates and near-misses to predictions and update models.
- **Incident and near-miss reporting:** feed operational learning back into hazard analysis.
- **Change impact analysis:** assess how software updates, new sensors, or new environments affect the safety case and reliability estimates.
- **Over-the-air update safety:** staged rollout, rollback capability, and integrity checks so an update cannot silently degrade safety functions.

### Common Pitfalls

- Treating reliability and safety as the same property.
- Assuming redundancy guarantees independence, and ignoring common-cause failures such as shared power, software, or environment.
- Replicating identical software in redundant channels and expecting protection against design defects.
- Using average failure rates without regard to the bathtub curve and wear-out behavior.
- Defining no safe state, or a safe state that is not safe in every mode.
- Neglecting latent failures in standby or protective components, giving false confidence.
- Adding voters, monitors, and switches that become single points of failure.
- Allowing non-safety software to share resources with, or modify, safety functions.
- Automatic restart after a fault without checking that the hazard has been removed.
- Basing probabilistic claims on unvalidated failure data or unstated assumptions.
- Relying on a learned component's confidence output as a safety mechanism without independent validation.
- Focusing on component failures while ignoring hazards that arise from correct but inadequate behavior (SOTIF-type hazards).
- Treating the safety case as a one-time document rather than a maintained artifact.
- Ignoring security threats that could defeat safety functions.
- Applying standards from memory or from summaries rather than the current normative text and an accredited assessment where required.

### Conclusion

Availability, reliability, and safety are complementary but distinct dependability attributes that must be designed into a robotic or automated system through architecture. Availability is improved by reducing failure frequency and, often more cost-effectively, by shortening recovery time through detection, redundancy, and graceful degradation. Reliability is achieved through robust design, redundancy, diversity, and defensive engineering, with different models for random hardware failures and systematic software faults. Safety demands hazard-driven requirements, defined safe states, independence between safety and non-safety functions, credible diagnostics, and a structured safety case, with special attention to common-cause failures and to learned components whose behavior is hard to bound. Because these attributes conflict with one another and with performance and cost, the architect must make tradeoffs explicit, ground them in hazard analysis and applicable standards, and validate the outcome through analysis, fault injection, and operational feedback.

**Related Topics**

- Hazard analysis methods: PHA, HAZOP, FMEA, FTA, and STPA
- Functional safety standards: IEC 61508, ISO 13849, IEC 62061, and ISO 10218
- SOTIF (ISO 21448) and safety of learned components
- Fault tolerance patterns: redundancy, voting, and diverse design
- Common cause failure analysis and independence arguments
- Runtime assurance and safety monitor architectures
- Safety cases and Goal Structuring Notation
- Predictive maintenance and condition monitoring
- Fleet-level resilience and recovery strategies
- Security and safety co-engineering