## Levels of Autonomy and Automation


### Purpose and Framing

"How autonomous is this system?" is one of the most consequential and most frequently misunderstood questions in robotics and automation architecture. The answer determines the allocation of functions between human and machine, the sensing and computing architecture, the safety case, the regulatory pathway, the operator's role, the communications requirements, and the test and validation burden. Because "automated," "autonomous," "unmanned," "intelligent," and "self-driving" are often used loosely, multiple **level frameworks** have been developed to describe the degree of machine independence in a structured way.

This reference defines the core terminology, surveys the principal level frameworks (Sheridan-Verplank, Parasuraman-Sheridan-Wickens, SAE J3016, ALFUS, NASA/Proud, ISA/industrial models, and others), explains the architectural implications of each level, and provides a practical method for specifying and verifying an autonomy level for a real system.

**Key Points**

- **Automation** executes predefined logic; **autonomy** involves independent decision-making under uncertainty toward goals. The two are related but not identical.
- Autonomy is **multi-dimensional**: a system can be highly autonomous in perception and low in planning, or autonomous in one operating condition and supervised in another. A single scalar "level" is a simplification.
- Frameworks differ in purpose: some describe **human-machine function allocation** (Sheridan-Verplank), some describe **information-processing stages** (Parasuraman et al.), some describe **who is responsible** (SAE J3016), and some describe **mission and environmental complexity** (ALFUS).
- Autonomy level is always defined relative to a specified **Operational Design Domain (ODD)** and **task**; a level claim without an ODD is incomplete.
- Higher autonomy shifts the burden from human operation to system verification, fallback design, and assurance evidence.
- Human factors issues (automation bias, mode confusion, skill degradation, out-of-the-loop performance problems) grow as automation rises and the human becomes a supervisor.

---

### 1. Terminology

| Term | Definition |
| --- | --- |
| **Automation** | Use of control systems and technology to perform functions with reduced human intervention, typically following predefined rules or sequences |
| **Autonomy** | Capacity of a system to make and execute decisions to achieve goals in uncertain or changing conditions, with limited or no external control |
| **Automatic** | Behavior that follows a fixed rule-response mapping (for example, a thermostat) |
| **Autonomic** | Self-managing behavior of a system regarding internal state (self-configuration, self-healing), borrowed from the biological nervous system |
| **Semi-autonomous** | Autonomy for some functions or conditions, with human involvement for others |
| **Supervisory control** | Human intermittently programs and monitors a system that closes the control loop by itself |
| **Human-in-the-loop (HITL)** | Human must approve or perform actions for the loop to close |
| **Human-on-the-loop (HOTL)** | System acts on its own; human monitors and can intervene or veto |
| **Human-out-of-the-loop (HOOTL)** | System operates without a human supervising in real time |
| **Teleoperation** | Human remotely controls a machine; the human closes the decision loop |
| **Shared control** | Human and machine simultaneously contribute to control commands, blended by an arbitration policy |
| **Adjustable autonomy** | Autonomy level can be changed dynamically by human or system |
| **Mixed-initiative** | Either human or machine may take the initiative in planning and decision-making |
| **Operational Design Domain (ODD)** | The specific conditions under which a system is designed to operate (environment, speed, weather, geography, time, traffic, infrastructure) |
| **Dynamic Driving/Control Task (DDT / DCT)** | The real-time operational and tactical functions required to operate a machine (used here as an analogy for real-time control tasks) |
| **Minimal Risk Condition (MRC)** | A stable, stopped or safe state that a system achieves when it can no longer continue its task |
| **Fallback** | The response to a system failure or ODD exit, executed by the human or by the system |
| **Autonomy vs. Intelligence** | Autonomy concerns independence of operation; intelligence concerns quality of reasoning and learning. A simple system can be autonomous in a narrow domain; a sophisticated learning system may still be closely supervised |

**Key distinction**: An industrial robot repeating a taught welding path is **automated but not autonomous**. It cannot adapt its goals or resolve unexpected situations. A robot vacuum that maps a room, chooses a cleaning path, recovers from being stuck, and returns to dock exhibits **narrow autonomy** within a bounded task and domain.

---

### 2. Autonomy as a Multi-Dimensional Property

A single number hides the fact that autonomy varies across functional dimensions and contexts.

```mermaid
flowchart TD
    AUT[System Autonomy] --> DIM1[Functional Dimension]
    AUT --> DIM2[Context Dimension]
    AUT --> DIM3[Human Interaction Dimension]
    AUT --> DIM4[Temporal Dimension]
    DIM1 --> F1[Perception and Situation Awareness]
    DIM1 --> F2[Planning and Decision Making]
    DIM1 --> F3[Action and Control Execution]
    DIM1 --> F4[Health Monitoring and Fault Recovery]
    DIM1 --> F5[Learning and Adaptation]
    DIM2 --> C1[Environmental Complexity]
    DIM2 --> C2[Mission Complexity]
    DIM2 --> C3[Operational Design Domain]
    DIM3 --> H1[Who initiates]
    DIM3 --> H2[Who monitors]
    DIM3 --> H3[Who is the fallback]
    DIM4 --> T1[Decision time horizon]
    DIM4 --> T2[Mission duration without contact]
```

Common independent axes used in specification:

| Axis | Low End | High End |
| --- | --- | --- |
| **Perception autonomy** | Human interprets raw sensor feeds | System builds and maintains a world model, detects and classifies objects, estimates state |
| **Decision/planning autonomy** | Human plans every step | System selects goals, plans routes, replans on failure |
| **Execution autonomy** | Human commands every actuator | System executes closed-loop control with no input |
| **Fault-management autonomy** | Human diagnoses and recovers | System detects, isolates, and recovers, or degrades gracefully |
| **Communication independence** | Continuous link required | Fully disconnected operation over long durations |
| **Environmental complexity handled** | Structured, static, predictable | Unstructured, dynamic, adversarial |
| **Mission complexity handled** | Single simple task | Multi-goal, multi-agent, long-horizon missions |

**Example**: A planetary rover typically has **high execution autonomy** (closed-loop wheel and arm control, hazard avoidance) and **moderate planning autonomy** (operators upload command sequences; the rover autonomously navigates between waypoints) while having **very low communication independence** for high-level goals due to the ground-in-the-loop planning cycle and communication delay.

---

### 3. Major Level Frameworks

#### 3.1 Sheridan-Verplank Ten Levels of Automation

Proposed by Sheridan and Verplank (1978) for human-computer decision allocation in teleoperation. It describes how decision authority is shared as automation increases.

| Level | Description |
| --- | --- |
| 1 | Computer offers no assistance; human does everything |
| 2 | Computer offers a complete set of decision/action alternatives |
| 3 | Computer narrows the selection down to a few |
| 4 | Computer suggests one alternative |
| 5 | Computer executes that suggestion if the human approves |
| 6 | Computer allows the human limited time to veto before automatic execution |
| 7 | Computer executes automatically, then necessarily informs the human |
| 8 | Computer informs the human after execution only if asked |
| 9 | Computer informs the human after execution only if it decides to |
| 10 | Computer decides everything and acts autonomously, ignoring the human |

**Interpretation**: Levels 1-4 emphasize the human as decision-maker; levels 5-7 shift toward **management by consent** and **management by exception**; levels 8-10 make the human progressively uninformed. Level 10 is rarely appropriate for safety-critical applications because it removes any oversight.

#### 3.2 Parasuraman-Sheridan-Wickens (PSW) Model: Stages and Levels

Parasuraman, Sheridan, and Wickens (2000) argued that automation should be characterized both by **information-processing stage** and **degree** within each stage. The four stages:

1. **Information acquisition** (sensing, filtering, organizing data)
2. **Information analysis** (integration, prediction, inference)
3. **Decision and action selection**
4. **Action implementation**

Each stage can be automated to a different degree. This yields a **matrix** rather than a single level.

```mermaid
flowchart LR
    S1[Stage 1<br/>Information Acquisition] --> S2[Stage 2<br/>Information Analysis]
    S2 --> S3[Stage 3<br/>Decision Selection]
    S3 --> S4[Stage 4<br/>Action Implementation]
    L1[Level: Low to High<br/>Human to Machine] -.-> S1
    L2[Level: Low to High<br/>Human to Machine] -.-> S2
    L3[Level: Low to High<br/>Human to Machine] -.-> S3
    L4[Level: Low to High<br/>Human to Machine] -.-> S4
```

**Example**: A collision-warning system might have **high automation at stages 1-2** (sensing and threat assessment), **low automation at stage 3** (advisory only, human decides), and **no automation at stage 4** (human brakes). A fully automated emergency braking system adds high automation at stages 3-4 but only in a narrow situation.

Parasuraman et al. also proposed evaluation criteria for choosing automation levels: **human performance consequences** (mental workload, situation awareness, complacency, skill degradation), **automation reliability**, and **costs of decision/action outcomes**.

#### 3.3 SAE J3016 Levels of Driving Automation (On-Road Vehicles)

SAE J3016 defines six levels (0-5) for **on-road motor vehicles**. Although specific to driving, its logic (who performs the sustained control, who monitors the environment, who is the fallback, and the ODD) is widely borrowed.

| Level | Name | Sustained Lateral/Longitudinal Control | Object and Event Detection and Response (OEDR) | Fallback | ODD |
| --- | --- | --- | --- | --- | --- |
| 0 | No Driving Automation | Driver | Driver | Driver | n/a |
| 1 | Driver Assistance | Driver and system (one axis) | Driver | Driver | Limited |
| 2 | Partial Driving Automation | System | Driver | Driver | Limited |
| 3 | Conditional Driving Automation | System | System | Fallback-ready user | Limited |
| 4 | High Driving Automation | System | System | System | Limited |
| 5 | Full Driving Automation | System | System | System | Unlimited |

Key insights from this framework:

- The **boundary between Level 2 and Level 3** marks the transfer of **monitoring responsibility** from the human to the system.
- At **Level 3**, the human must be ready to take over upon request, which raises hand-over timing and human-factors challenges.
- At **Level 4**, the system handles fallback within its ODD, so no human attention is required inside the ODD.
- The J3016 levels describe **roles**, not performance quality or safety level. A higher level number does not imply a safer system.

#### 3.4 ALFUS (Autonomy Levels for Unmanned Systems)

The NIST-developed ALFUS framework (used in defense and unmanned systems contexts) describes autonomy across three axes:

| Axis | Content |
| --- | --- |
| **Human Independence (HI)** | The extent to which the system operates without operator intervention (operator workload, interaction frequency) |
| **Mission Complexity (MC)** | Difficulty of the mission: number and type of tasks, decision-making requirements, collaboration |
| **Environmental Complexity (EC)** | Difficulty of the operating environment: terrain, obstacles, weather, threats, dynamics |

Each axis is scored (commonly 0-10) and a **Contextual Autonomous Capability (CAC)** is derived from these three dimensions. This treats autonomy as a function of *what* the system is asked to do, *where*, and *how much help it needs*, rather than an absolute number.

#### 3.5 Proud, Hart, and Mrozinski (NASA) Autonomy Levels

Proud et al. proposed a six-level scale (A0-A6, sometimes presented as levels 1-6) tied to the OODA loop (Observe, Orient, Decide, Act) and tailored to spacecraft and aerospace.

| Level | Name | Description (paraphrased) |
| --- | --- | --- |
| 1 | Remote control | Human performs all functions; machine executes commands |
| 2 | Real-time fault diagnosis | System diagnoses faults; human decides recovery |
| 3 | Fault adaptive | System adapts to and recovers from some faults |
| 4 | Onboard planning and execution (goal-based) | System plans and executes to achieve human-provided goals |
| 5 | Mission-level autonomy with human oversight | System manages mission-level decisions with minimal human input |
| 6 | Fully autonomous | Human oversight is not required |

Precise wording varies across sources; verify against the original publication before citing in a formal document.

#### 3.6 Robotics and Industrial Autonomy Models

Several practical scales are used in industrial and service robotics. They are typically vendor- or organization-specific rather than universally standardized.

**A commonly used conceptual ladder for robots**

| Level | Name | System Behavior | Human Role |
| --- | --- | --- | --- |
| L0 | Manual / direct teleoperation | Machine mirrors operator commands | Operator controls every action |
| L1 | Assisted teleoperation | Stabilization, limits, virtual fixtures | Operator controls; system assists |
| L2 | Task-level (supervised) automation | System executes pre-programmed tasks | Operator selects, starts, and monitors tasks |
| L3 | Conditional autonomy | System handles nominal cases and adapts locally; requests help for exceptions | Human handles exceptions on request |
| L4 | High autonomy within an ODD | System operates independently, handles most faults, and reaches a safe state when needed | Human supervises remotely, occasionally |
| L5 | Full autonomy | System handles all conditions within its mission with no human help | None during operation |

**Mobile-robot fleet contexts** often add a dimension of **fleet-level autonomy**: individual robots may be autonomous, while task allocation is centralized (fleet manager) or decentralized (peer negotiation).

**Industrial automation maturity models** (for example, in Industry 4.0 literature) describe progression from manual to computerized, connected, visible, transparent, predictive, and adaptive stages. These describe *organizational and system capability maturity*, not human-machine function allocation, and should not be conflated with autonomy levels.

#### 3.7 Other Domain-Specific Scales

| Domain | Framework | Notes |
| --- | --- | --- |
| **Maritime** | IMO Maritime Autonomous Surface Ships (MASS) degrees 1-4 | Degree 1: automated processes with seafarers on board; Degree 2: remotely controlled with seafarers on board; Degree 3: remotely controlled without seafarers; Degree 4: fully autonomous |
| **Aviation / UAS** | Various (for example, EASA/FAA operational categories, remote pilot vs. autonomous) | Regulation is more often based on **operation risk category** than on abstract levels |
| **Rail** | GoA (Grades of Automation) 0-4 per IEC 62290 | GoA1 manual with ATP; GoA2 semi-automatic (driver present); GoA3 driverless with attendant; GoA4 unattended train operation |
| **Surgical robotics** | Yang et al. medical robotics autonomy levels 0-5 | 0: no autonomy; 1: robot assistance; 2: task autonomy; 3: conditional autonomy; 4: high autonomy; 5: full autonomy |
| **Space** | ECSS-E-ST-70-11C mission execution autonomy levels E1-E4 | E1: mission execution from ground control; E2: execution of preplanned onboard operations; E3: execution of adaptive onboard operations; E4: goal-oriented mission execution |
| **Agriculture, mining, construction** | Vendor and industry association scales | Often adapt SAE-style tiers; no single standard |

Levels are defined by different bodies with different criteria; **level numbers are not interchangeable across domains**. "Level 4" in road vehicles is not equivalent to "level 4" in a surgical or space framework.

---

### 4. Comparing Frameworks

| Framework | What It Measures | Number of Levels | Primary Use |
| --- | --- | --- | --- |
| **Sheridan-Verplank** | Allocation of decision authority between human and computer | 10 | Human-machine interaction, teleoperation |
| **PSW stage-by-level model** | Degree of automation across four information-processing stages | Varies (per-stage scale) | Human factors analysis and design |
| **SAE J3016** | Responsibilities (control, monitoring, fallback) and ODD for driving | 6 (0-5) | On-road vehicles, regulatory communication |
| **ALFUS** | Human independence, mission complexity, environmental complexity | 3 axes, scored | Unmanned systems specification and testing |
| **Proud/NASA** | Autonomy in OODA loop stages for aerospace | 6 | Spacecraft and aerospace |
| **ECSS E1-E4** | Onboard mission execution autonomy | 4 | European space missions |
| **IMO MASS** | Crew presence and remote control | 4 degrees | Maritime |
| **IEC 62290 GoA** | Train operation responsibility | 5 (GoA0-4) | Rail |
| **Yang et al. medical** | Autonomy of medical robots | 6 (0-5) | Surgical and medical robotics |

**Selecting a framework**: Use the framework closest to your domain and stakeholders' vocabulary (for example, SAE J3016 for road vehicles; ECSS for European spacecraft), and supplement it with the PSW stage-by-level matrix or ALFUS axes for a rigorous internal specification.

---

### 5. Architectural Implications by Autonomy Level

Autonomy level drives the **system architecture**, the **infrastructure**, and the **assurance strategy**.

| Aspect | Low (Manual/Assisted) | Medium (Supervised/Conditional) | High (High/Full Autonomy) |
| --- | --- | --- | --- |
| **Sensing** | Basic proprioception; operator views raw feeds | Task-relevant perception; operator-oriented displays | Redundant, diverse exteroceptive perception; world model |
| **Computing** | Modest, real-time control | Moderate onboard planning; some decision support | Substantial onboard compute; possibly heterogeneous (CPU/GPU/accelerators) |
| **Software** | Deterministic control loops | Task sequencers, behavior trees, state machines | Full sense-plan-act stack, diagnostics, fault management, possibly learning-based components |
| **Communications** | Continuous, low-latency link | Intermittent link tolerated | Link optional; robust degraded-mode operation |
| **Safety architecture** | Human is primary safety authority; E-stop | Safety-rated monitors, shared responsibility | Safety case for machine-as-primary-safety-authority; redundancy, safe stop, MRC |
| **Human interface** | Direct control (joystick, pendant) | Supervisory dashboards, approve/veto | Mission-level tasking, exception handling, remote assistance |
| **Verification & validation** | Component tests | System and scenario tests | Scenario-based testing, simulation at scale, statistical evidence, formal methods where feasible |
| **Fallback** | Human | Human on request, or system safe stop | System-executed MRC |
| **Cybersecurity** | Lower exposure | Moderate | High: attack consequences amplified by machine authority |

---

### 6. Reference Architecture for Adjustable Autonomy

A common design pattern supports **multiple autonomy modes** and transitions among them.

```mermaid
flowchart TD
    subgraph Human[Human Layer]
        OP[Operator / Supervisor]
        HMI[Human Interface<br/>Tasking, Monitoring, Override]
    end
    subgraph Arb[Autonomy Management Layer]
        MODE[Mode Manager<br/>State machine]
        ARB[Command Arbitration<br/>Blend or Select]
        ODDM[ODD Monitor]
        HM[Health and Fault Monitor]
    end
    subgraph Cog[Cognition Layer]
        PERC[Perception and World Model]
        PLAN[Task and Motion Planning]
        DEC[Decision Making]
    end
    subgraph Exec[Execution Layer]
        CTRL[Real-Time Control]
        ACT[Actuators]
        SENS[Sensors]
    end
    subgraph Safe[Independent Safety Layer]
        SAFE[Safety Monitor / Safety PLC]
        MRC[Minimal Risk Condition Handler]
    end
    OP <--> HMI
    HMI <--> MODE
    MODE --> ARB
    HMI --> ARB
    ODDM --> MODE
    HM --> MODE
    PERC --> DEC
    DEC --> PLAN
    PLAN --> ARB
    ARB --> CTRL
    CTRL --> ACT
    SENS --> PERC
    SENS --> CTRL
    SENS --> SAFE
    SAFE --> ACT
    SAFE --> MRC
    HM --> SAFE
```

**Design principles**

1. **Explicit mode management**: model autonomy modes (for example, MANUAL, ASSISTED, SUPERVISED, AUTONOMOUS, SAFE_STOP) as a formal state machine with defined transitions and guards.
2. **Independent safety layer**: safety functions (speed limiting, protective stops, geofencing) should not depend on the same software that makes autonomous decisions; independence reduces common-cause failure.
3. **ODD monitoring**: continuously evaluate whether current conditions remain inside the ODD; trigger handover, degradation, or MRC when they do not.
4. **Command arbitration**: define exactly how human and autonomous commands are combined (priority, blending, veto) to avoid ambiguity.
5. **Transparency**: expose mode, intent, and confidence to the human to avoid **mode confusion**.
6. **Graceful degradation**: define intermediate states between full function and safe stop.

---

### 7. Mode Transitions and Handover

Transitions between autonomy modes are among the most hazardous events.

**Types of transitions**

| Transition | Trigger | Key Risk |
| --- | --- | --- |
| **Human-initiated engage** | Operator selects autonomous mode | System not ready or ODD not satisfied |
| **System-initiated request to intervene** | ODD exit imminent, fault, low confidence | Insufficient time for human to regain situation awareness |
| **Human override** | Operator takes control | Conflicting simultaneous commands; abrupt behavior change |
| **System-initiated fallback (MRC)** | Critical failure | Stopping in a hazardous location; not all systems can stop instantly (aircraft, ships, trains) |
| **Degraded-mode transition** | Sensor or actuator loss | Unclear reduced capabilities |

**Human takeover time model**: The time available for handover should exceed the time the human needs to perceive the request, regain situation awareness, decide, and act:

$$T_{available} \geq T_{perceive} + T_{orient} + T_{decide} + T_{act} + T_{margin}$$

**Example**: A supervised mobile robot requests help when its perception confidence drops. If a remote operator needs approximately 8 seconds to review camera feeds and choose an action, and the robot can safely wait in a stopped state indefinitely, then the handover design is straightforward (stop, then request help). If the robot cannot safely stop (for example, a moving vehicle on a slope), then either the available time must exceed the operator's needs, or the system must be designed to reach an MRC without human input.

*Human response times vary by individual, workload, and interface design; use empirical measurements from representative operators rather than assumed averages.*

---

### 8. Human Factors of Automation

Higher automation does not remove humans; it changes their role and creates characteristic failure modes.

| Issue | Description | Mitigation |
| --- | --- | --- |
| **Automation bias / complacency** | Over-reliance on automated outputs; reduced vigilance | Calibrated trust, periodic engagement, uncertainty display |
| **Mode confusion** | Operator believes the system is in a different mode than it is | Clear mode annunciation, consistent behavior, constrained mode logic |
| **Out-of-the-loop performance problem** | Operator loses situation awareness and manual skills while monitoring | Meaningful roles, training, simulator practice, adaptive engagement |
| **Skill degradation** | Manual skills atrophy | Recurrent training, occasional manual operation |
| **Lumberjack effect** | Higher automation improves nominal performance, but failures are more severe when they occur because the human is less prepared | Fail-safe designs, degraded mode support |
| **Ironies of automation (Bainbridge)** | Designers automate what they can, leaving humans the hard residual tasks with less practice | Task allocation analysis, human-centered design |
| **Trust calibration** | Trust may be too high (misuse) or too low (disuse) | Transparency, explainability, performance feedback |
| **Workload paradox** | Automation may reduce workload in easy conditions and increase it in complex ones | Adaptive automation, workload-sensitive interfaces |

---

### 9. Function Allocation Method

**Function allocation** decides which functions are done by human, machine, or both. A structured approach:

1. **Decompose the mission** into functions (for example, navigate, detect obstacles, pick item, verify quality, handle exception).
2. **Classify each function** by information-processing stage (acquire, analyze, decide, act).
3. **Evaluate candidates** against criteria: reliability, speed, accuracy, cost, safety consequence, regulatory constraints, human capability, and workload.
4. **Assign an automation degree per function**, using the PSW stage-by-level matrix.
5. **Define human roles** explicitly (operator, supervisor, exception handler, maintainer).
6. **Verify with simulation or trials**, and iterate.

**Example**: warehouse mobile manipulator

| Function | Stage | Allocation | Rationale |
| --- | --- | --- | --- |
| Localization and navigation | Acquire/Analyze/Act | Automated (high) | Well-understood, high-frequency, cheap to automate |
| Item detection | Analyze | Automated with confidence score | Vision models effective for common SKUs |
| Grasp planning for known SKUs | Decide | Automated | Repeatable |
| Grasp for unknown/damaged items | Decide | Human assist via remote operator (exception) | Automation reliability lower; consequence moderate |
| Safety-zone violation | Act | Automated safety stop | Time-critical; human cannot respond quickly enough |
| Task prioritization | Decide | Fleet manager, human override | Business rules change frequently |
| Fault diagnosis | Analyze | System proposes; technician confirms | Complex, low frequency |

---

### 10. Specifying and Verifying an Autonomy Level

An autonomy claim should be a **testable specification**, not a marketing statement.

**Specification template**

```plaintext
Autonomy Specification (example)
----------------------------------------------------------
System:              Autonomous inspection robot IR-3
Framework reference: PSW stage-by-level plus ALFUS axes
ODD:
  Environment:       Indoor industrial hall, flat concrete
  Lighting:          >= 150 lux
  Obstacles:         Static and dynamic (pedestrians, forklifts)
  Speed limit:       <= 1.2 m/s
  Temperature:       5-40 C
  Connectivity:      Wi-Fi coverage >= 90 % of route (not required for operation)
Stage-level allocation:
  Information acquisition:   High (fully automated)
  Information analysis:      High (anomaly detection with confidence score)
  Decision selection:        Medium (system proposes inspection actions;
                             human approves non-routine deviations)
  Action implementation:     High (autonomous navigation and sensing)
Human role:          Remote supervisor, exception handler
Fallback:            System-executed stop in place (MRC) on ODD exit or
                     critical fault; remote operator assist within 10 min
Autonomy claim:      Supervised autonomy (conditional) within ODD
Assurance evidence:  Scenario test suite, safety case, field trial data
```

**Verification approaches**

| Method | Purpose |
| --- | --- |
| **Scenario-based simulation** | Explore large numbers of situations and edge cases cheaply |
| **Hardware-in-the-loop (HIL) testing** | Validate control and sensor integration under emulated conditions |
| **Closed-course / controlled-site testing** | Validate against physical reality in a safe environment |
| **Field trials** | Collect operational data in the real ODD |
| **Fault injection** | Test fault detection, fallback, and MRC behavior |
| **Formal verification / runtime monitoring** | Prove or monitor properties of critical decision logic where feasible |
| **Statistical safety evidence** | Estimate failure rates; note that demonstrating very low failure rates through testing alone requires very large exposure [Inference: the required miles/hours grow rapidly as the target failure rate decreases] |

**Metrics commonly tracked**

| Metric | Meaning |
| --- | --- |
| **Disengagement / intervention rate** | Frequency of human takeovers per unit distance/time/task |
| **Mean time between interventions (MTBI)** | Average operating time between required human interventions |
| **Task success rate** | Fraction of tasks completed without assistance |
| **Human workload / interventions per robot-hour** | Operator effort per robot; determines supervisor-to-robot ratio |
| **ODD coverage** | Fraction of specified conditions actually tested |

**Supervisor-to-robot ratio estimate**

If each robot requires an intervention on average every $\text{MTBI}$ hours, each intervention takes $T_i$ hours of operator time, the maximum number of robots one operator can support (at utilization $\rho \leq 1$) is approximately:

$$N_{robots} \approx \frac{\rho\,\text{MTBI}}{T_i}$$

**Example**: $\text{MTBI} = 2$ h, $T_i = 3$ min $= 0.05$ h, target utilization $\rho = 0.6$:

$$N_{robots} \approx \frac{0.6 \times 2}{0.05} = 24 \text{ robots per operator}$$

**Output**

```plaintext
Estimated robots per operator: 24 (at 60 % operator utilization)
```

This ignores queueing effects from simultaneous requests; a queueing model (for example, an M/M/c approximation) gives a more realistic estimate with response-time targets. Results vary with real intervention distributions.

---

### 11. Safety, Regulation, and Assurance Considerations

- **Responsibility allocation**: Higher autonomy shifts legal and safety responsibility toward the manufacturer and operator organization; definitions vary by jurisdiction.
- **Functional safety standards** (for example, ISO 13849 and IEC 61508 families) address random and systematic failures of safety functions; they do not by themselves address the **performance limitations of perception and decision algorithms** in open environments.
- **SOTIF (Safety Of The Intended Functionality, ISO 21448)** addresses hazards arising from functional insufficiencies and foreseeable misuse in the absence of faults, which is directly relevant to perception- and ML-based autonomy in road vehicles; similar reasoning is applied by analogy in other domains.
- **UL 4600** provides a safety-case framework for the evaluation of autonomous products, requiring structured argumentation and evidence [verify current edition and scope before citing].
- **Machinery and robot standards** (ISO 10218, ISO 3691-4 for driverless industrial trucks, ISO 13482 for personal care robots) define requirements for specific robot types; autonomy claims interact with risk assessment obligations.
- **Machine learning components** raise assurance challenges (data coverage, distributional shift, explainability); domain-specific guidance is evolving [Inference: standards and regulatory expectations continue to change and vary by region].

Regulatory treatment of autonomy differs widely between road vehicles, aviation, maritime, rail, medical devices, and industrial machinery; consult applicable regulators and standards for each project.

---

### 12. Worked Example: Classifying Three Systems

**Example**

| System | Description | Framework Classification |
| --- | --- | --- |
| **A. Robot welding cell** | 6-axis arm repeats a taught weld path; a human loads parts and presses start | Automated, not autonomous. PSW: action implementation high; acquisition, analysis, and decision essentially none (fixed program). Sheridan-Verplank equivalent around level 5-7 for execution; no adaptive decision. |
| **B. Warehouse AMR fleet** | AMRs localize, plan paths, avoid people, and get tasks from a fleet manager; a remote operator resolves stuck robots | Supervised/conditional autonomy within a defined ODD (comparable to a "Level 3-4" in the conceptual robot ladder). PSW: high automation at all four stages for nominal cases; human handles exceptions. |
| **C. Teleoperated bomb-disposal robot** | Operator controls drive and manipulator with live video; robot provides stabilization and limit stops | Assisted teleoperation (L1). Sheridan-Verplank level 1-2. PSW: low acquisition/analysis/decision automation; moderate action-implementation assistance. |

```mermaid
flowchart LR
    A[C: Teleoperated EOD Robot<br/>L1 Assisted Teleop] --> B[A: Welding Cell<br/>Automated, not autonomous]
    B --> C[B: Warehouse AMR Fleet<br/>L3-L4 Supervised Autonomy]
    C --> D[Hypothetical:<br/>Fully Autonomous Mission Robot<br/>L5]
    style A fill:#eee,stroke:#333
    style B fill:#eee,stroke:#333
    style C fill:#eee,stroke:#333
    style D fill:#eee,stroke:#333
```

Note that system A appears "more automated" than system C in terms of human effort, yet neither is highly autonomous. This demonstrates why **automation** (reduced human effort in execution) and **autonomy** (independent decision-making under uncertainty) must be evaluated separately.

---

### 13. Design Guidelines

1. **State the ODD first.** Every autonomy claim must be scoped to explicit environmental, operational, and mission conditions.
2. **Use stage-by-level allocation rather than a single number** for internal specifications; use domain-standard levels for external communication.
3. **Define human roles and workload** as first-class requirements, including operator training, staffing ratios, and interface design.
4. **Design the fallback before the nominal behavior.** Determine what the minimal risk condition is and whether the system can always reach it.
5. **Separate safety from decision logic** to preserve independence and to simplify assurance.
6. **Instrument for measurement.** Log interventions, disengagements, ODD exits, confidence values, and faults to support metric tracking and continuous improvement.
7. **Plan for adjustable autonomy**, allowing the level to be lowered (for example, during commissioning, in bad conditions, or after a fault) and raised as evidence accumulates.
8. **Avoid ambiguous marketing terms** ("self-driving," "fully autonomous") in requirements and user-facing documentation; specify observable behavior.
9. **Incrementally expand the ODD** based on evidence rather than claiming general autonomy at the outset.

---

### 14. Common Pitfalls

- Equating **automation with autonomy**, leading to mismatched safety cases and operator expectations.
- Using a **single scalar level** to describe a system whose perception, planning, and execution autonomy differ.
- Claiming a level **without an ODD**, making the claim untestable.
- Assuming **higher level equals safer or better**; levels describe responsibility allocation, not performance or safety integrity.
- **Ignoring the handover problem** at conditional-autonomy levels, where human readiness is often overestimated.
- Treating the human as a **backup for design gaps** without analyzing workload, response time, and skill retention.
- Failing to design **degraded modes**, forcing a binary choice between full operation and shutdown.
- **Cross-framework confusion**: assuming that "Level 4" means the same across road, space, maritime, rail, and medical contexts.
- Neglecting **remote-operator infrastructure** (latency, bandwidth, staffing, cybersecurity) for systems that rely on remote assistance.
- Over-relying on **demonstration evidence** rather than systematic scenario coverage and statistically meaningful data.

*Frameworks, standards, and regulatory requirements evolve; verify against current published versions and applicable jurisdictions.*

---

### Conclusion

Levels of autonomy and automation provide a shared vocabulary for describing how decision authority, monitoring responsibility, and fallback duties are divided between humans and machines. No single scale suffices: Sheridan-Verplank captures decision allocation, PSW captures stage-wise automation, SAE J3016 captures responsibility and ODD for driving, and ALFUS captures mission and environmental complexity. A rigorous architecture specifies autonomy per function and stage, bounds it with an explicit ODD, defines human roles and handover mechanics, isolates safety functions, and backs every claim with verification evidence. Treating autonomy as a measurable, scoped, and adjustable property rather than a marketing label is essential for building trustworthy robotic and automated systems.

---

### Related Topics

- Operational Design Domain (ODD) specification and monitoring
- Human-robot interaction and supervisory control interfaces
- Function allocation and human factors engineering
- Behavior trees, finite state machines, and mode management
- Safety cases, SOTIF, UL 4600, and functional safety (ISO 13849, IEC 61508)
- Fault detection, isolation, and recovery (FDIR) and minimal-risk-condition design
- Teleoperation, shared control, and remote assistance architectures
- Scenario-based testing, simulation, and verification of autonomous systems
- Fleet management and multi-robot task allocation
- Trust, transparency, and explainability in autonomous systems