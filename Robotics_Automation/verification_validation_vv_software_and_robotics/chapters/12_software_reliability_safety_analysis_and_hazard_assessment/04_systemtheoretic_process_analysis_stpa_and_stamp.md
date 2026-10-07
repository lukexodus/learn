## System-Theoretic Process Analysis (STPA) and STAMP


### Conceptual Foundation

System-Theoretic Accident Model and Processes (STAMP) is an accident causality model that treats safety as a control problem rather than a failure-prevention problem. Instead of viewing accidents as chains of component failures (the traditional reliability-engineering view), STAMP frames accidents as the result of inadequate control over a system's behavior — control actions that were missing, wrong, poorly timed, or improperly executed, and feedback that was missing or incorrect. This model was developed to address the limitations of chain-of-events models (e.g., Fault Tree Analysis, FMEA) when applied to complex, software-intensive, and human-in-the-loop systems, where accidents frequently arise from unsafe interactions between components that are all individually functioning "as designed."

System-Theoretic Process Analysis (STPA) is the hazard analysis technique built on top of STAMP. It is used early in the system lifecycle (though it can also be applied retrospectively) to identify the causes of hazards — including software logic errors, human-automation interaction problems, and organizational/component-interaction issues that classical techniques such as FTA and FMEA are not designed to find.

**Key Points**

- STAMP is the causality *model*; STPA is the analysis *method* derived from it.
- Accidents are modeled as inadequate enforcement of safety constraints on system behavior, not solely as component failures.
- STPA explicitly covers component interaction accidents, software errors, and human/organizational factors — not just hardware failure.
- Widely applied in aerospace (NASA, FAA-adjacent programs), automotive (ISO 26262/SOTIF-adjacent work), defense, medical devices, and increasingly autonomous robotics.

### Why STAMP Departs from Chain-of-Events Models

Classical models (e.g., Swiss Cheese, fault trees) represent an accident as a linear sequence of failure events: $A \rightarrow B \rightarrow C \rightarrow \text{accident}$. This works well for accidents caused by component breakage but struggles with:

1. **Software** — software does not "fail" in a physical wear-out sense; it executes an erroneous *specification* correctly. There is no component failure to trace.
2. **Human factors** — operator behavior is adaptive and context-dependent, not a discrete failure mode.
3. **Complex interactions** — accidents where every component performed within specification, but the interactions among components produced an unsafe system state (system-level emergent behavior).

STAMP instead models systems as hierarchical control structures. Every level of the hierarchy has a controller that imposes constraints on the process below it via control actions, and receives feedback from that process to update its internal model of the process state. An accident occurs when this control structure fails to enforce the required safety constraints.

### The Control Structure

The foundational structural element in STAMP is the **control loop**, consisting of:

- **Controller** — issues control actions based on its internal *process model* (the controller's belief about the current state of the controlled process).
- **Controlled Process** — the physical or logical process being regulated.
- **Actuators** — translate control actions into physical/logical effects on the process.
- **Sensors** — translate the process's actual state into feedback for the controller.
- **Process Model** — the controller's internal, potentially imperfect, representation of the process state, control algorithm, and environment.

$$\text{Unsafe Control Action (UCA)} \iff \text{Control Action} \times \text{Context} \rightarrow \text{Hazardous System State}$$

A textual diagram of a single control loop:

```mermaid
flowchart TD
    C["Controller
(Process Model)"] -->|Control Action| A[Actuator]
    A --> P[Controlled Process]
    P --> S[Sensor]
    S -->|Feedback| C
```

Real systems are modeled as **hierarchies** of such control loops, where a higher-level controller (e.g., regulatory body, system engineering process, or supervisory software) issues constraints downward to lower-level controllers (e.g., an autopilot, an embedded controller, an operator), and feedback flows upward (e.g., incident reports, sensor telemetry, status logs).

```mermaid
flowchart TD
    R[Regulatory / Organizational Level] -->|Policies, Standards| M[Management / System Engineering]
    M -->|Requirements, Design Constraints| SW[Software / Automation Controller]
    SW -->|Control Actions| PHY[Physical Process / Actuators]
    PHY -->|Sensor Feedback| SW
    SW -->|Status Reports, Logs| M
    M -->|Audits, Incident Reports| R
```

### The Four Types of Unsafe Control Actions (UCA)

STPA's central analytical device is identifying, for each control action in the structure, the conditions under which it becomes unsafe. Four canonical categories are used:

| Type | Description | Example (robotics) |
| --- | --- | --- |
| **Not Providing** | A required control action is not given, leading to a hazard | Braking command not issued when obstacle detected |
| **Providing (Incorrect/Unsafe)** | A control action is given, but it is hazardous in that context | Braking command issued while robot arm is mid-weld |
| **Wrong Timing / Order** | Control action given too early, too late, or out of sequence | Gripper release command issued before the arm reaches drop position |
| **Wrong Duration** | Control action stopped too soon or applied too long | Motor torque command continues after joint limit reached |

Each identified UCA is documented in a structured format, generally:

> *"[Controller] [does not provide / provides / provides too early or too late / stops too soon or applies too long] [control action] [in context], leading to [hazard]."*

**Example**

For an autonomous mobile robot (AMR) with a "stop" control action issued by a supervisory safety controller:

- **UCA-1 (Not Providing):** The safety controller does not issue a Stop command when a human is detected within the minimum safe distance, leading to collision.
- **UCA-2 (Providing Incorrect):** The safety controller issues a Stop command while the AMR is on an active railway crossing, leading to secondary collision.
- **UCA-3 (Wrong Timing):** The safety controller issues the Stop command after the AMR has already entered the hazard zone, leading to collision.
- **UCA-4 (Wrong Duration):** The safety controller releases the Stop command before the human has cleared the hazard zone, leading to collision.

### STPA Step-by-Step Process

STPA is typically executed in four steps (per Leveson & Thornberry's formulation):

**Step 0 — Define Purpose of the Analysis**

- Identify losses (unacceptable outcomes, e.g., loss of life, mission failure, environmental damage).
- Identify system-level hazards (system states that, combined with worst-case environmental conditions, lead to a loss).
- Identify system-level safety constraints (the inverse of hazards — what the system must enforce to avoid them).

**Step 1 — Model the Control Structure**

- Construct the hierarchical control structure diagram identifying every controller, controlled process, actuator, sensor, and the control actions/feedback exchanged between them.

**Step 2 — Identify Unsafe Control Actions (UCAs)**

- For each control action in the structure, systematically examine the four UCA types described above.
- Translate each UCA into a corresponding safety constraint the design must satisfy.

**Step 3 — Identify Loss Scenarios**

- For each UCA, work backward to identify the **causal factors** — flaws in the process model, faulty feedback, inadequate control algorithm logic, sensor delays/failures, actuator faults, or environmental disturbances — that could cause that UCA to occur.
- This step also considers scenarios where a control action is provided correctly but is **not executed as intended** (e.g., actuator degradation).

A generic causal-factor checklist commonly used at Step 3 includes:

- Inadequate/incorrect process model in the controller (e.g., stale sensor data)
- Missing or delayed feedback
- Feedback with excessive time lag
- Inadequate control algorithm (design/implementation flaw)
- Conflicting control actions from multiple controllers
- Actuator/component degradation over time
- Unidentified or unhandled external disturbances

### Worked Example: Robotic Surgical Arm

**System:** A robot-assisted surgical arm with a supervisory safety monitor and a haptic feedback controller.

**Loss (Step 0):** L-1: Patient injury.

**Hazard (Step 0):** H-1: Surgical instrument makes unintended contact with tissue outside the planned trajectory.

**Safety Constraint (Step 0):** SC-1: The instrument shall not deviate from the surgeon-approved trajectory beyond a defined tolerance.

**Control Action under analysis:** "Enable Motion" issued by the Supervisory Safety Monitor to the Motion Controller.

**UCA Table (Step 2):**

| # | Type | UCA | Linked Hazard |
| --- | --- | --- | --- |
| UCA-1 | Not Providing | Safety Monitor does not disable motion when force feedback exceeds threshold | H-1 |
| UCA-2 | Providing | Safety Monitor enables motion during a haptic sensor fault (unknown tissue proximity) | H-1 |
| UCA-3 | Wrong Timing | Safety Monitor disables motion after tissue contact has already occurred | H-1 |
| UCA-4 | Wrong Duration | Safety Monitor re-enables motion before surgeon re-confirms trajectory after a pause | H-1 |

**Loss Scenario for UCA-1 (Step 3):**

- The haptic feedback sensor reports force values with a 200ms lag under high computational load, so the Safety Monitor's process model believes force is within tolerance when it is not (**inadequate/stale process model**).
- **[Inference]** This scenario assumes the safety monitor uses periodic polling rather than interrupt-driven sensor fusion; the actual causal mechanism depends on the specific implementation architecture, which should be verified against the real system's control software.

### STPA Applied to Software-Only Systems

Because STPA does not require a physical failure mode to generate a hazard cause, it is directly applicable to pure software architectures (e.g., microservice orchestration, cyber-physical middleware, or a document/records-management workflow engine) by treating each software module as a "controller" issuing "control actions" (API calls, state transitions, database writes) to a "controlled process" (a downstream service, a data store, or a workflow state).

**Example — Software Context:** In a legislative/document workflow system, a "Publish Record" control action issued by an approval-workflow controller to a records-repository controlled process could have the UCA: *"Workflow controller issues Publish Record before the required approval-signature feedback is received, leading to publication of an unapproved document."* This directly parallels the physical robotics UCA structure and demonstrates STPA's core value proposition: **the same causal framework applies whether the "actuator" moves a robotic joint or writes a database row.**

### STPA vs. FTA vs. FMEA

| Aspect | FTA | FMEA | STPA |
| --- | --- | --- | --- |
| Direction | Top-down (deductive) | Bottom-up (inductive) | Top-down, control-structure-based |
| Causality Model | Chain of events / Boolean logic | Component failure modes | Inadequate control / constraint violation |
| Covers software logic errors | Poorly | Poorly | Directly |
| Covers human/organizational factors | Limited | Limited | Directly (as controllers) |
| Covers component-interaction accidents (no failures) | No | No | Yes |
| Output | Fault tree, minimal cut sets | FMEA worksheet, RPN | UCA table, safety constraints, loss scenarios |

**[Unverified]** Comparative claims that STPA finds "more" hazards than FTA/FMEA on a given system are dataset- and analyst-dependent; several published case studies (e.g., NASA's STPA handbook examples) report broader hazard coverage, but this should not be generalized as a guaranteed quantitative outcome across all systems.

### Tooling and Practical Application

- STPA is largely a structured manual/team-based analysis technique rather than an automated one; the primary "tooling" consists of structured spreadsheets or dedicated software such as **A-STPA** (open-source, from the Technical University of Munich's Institute of Aeronautics) and **SafetyHAT**, which help construct the control structure diagrams and manage UCA/loss-scenario tables.
- The MIT Partnership for a Systems Approach to Safety (PSAS) maintains the canonical STPA Handbook, which most industrial applications reference for terminology and worksheet templates.
- STPA is frequently integrated into a V&V lifecycle by feeding identified safety constraints directly into requirements specifications, which are then traced through verification test cases (linking hazard analysis output to formal V&V artifacts such as requirements-based test suites).

### Illustration: STPA Analysis Pipeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" font-family="sans-serif">
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">STPA Analysis Pipeline (svg_diagram)</text>
<rect x="10" y="60" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#4a7ab5" />
<text x="80" y="85" text-anchor="middle" font-size="11" fill="#1a1a1a">Step 0</text>
<text x="80" y="100" text-anchor="middle" font-size="10" fill="#1a1a1a">Losses / Hazards /</text>
<text x="80" y="112" text-anchor="middle" font-size="10" fill="#1a1a1a">Constraints</text>
<rect x="180" y="60" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#4a7ab5" />
<text x="250" y="85" text-anchor="middle" font-size="11" fill="#1a1a1a">Step 1</text>
<text x="250" y="100" text-anchor="middle" font-size="10" fill="#1a1a1a">Control Structure</text>
<text x="250" y="112" text-anchor="middle" font-size="10" fill="#1a1a1a">Model</text>
<rect x="350" y="60" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#4a7ab5" />
<text x="420" y="85" text-anchor="middle" font-size="11" fill="#1a1a1a">Step 2</text>
<text x="420" y="100" text-anchor="middle" font-size="10" fill="#1a1a1a">Unsafe Control</text>
<text x="420" y="112" text-anchor="middle" font-size="10" fill="#1a1a1a">Actions (UCA)</text>
<rect x="520" y="60" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#4a7ab5" />
<text x="590" y="85" text-anchor="middle" font-size="11" fill="#1a1a1a">Step 3</text>
<text x="590" y="100" text-anchor="middle" font-size="10" fill="#1a1a1a">Loss Scenarios</text>
<text x="590" y="112" text-anchor="middle" font-size="10" fill="#1a1a1a">(Causal Factors)</text>
<path d="M150 90 H178" stroke="#4a7ab5" stroke-width="2" marker-end="url(#arrow)" />
<path d="M320 90 H348" stroke="#4a7ab5" stroke-width="2" marker-end="url(#arrow)" />
<path d="M490 90 H518" stroke="#4a7ab5" stroke-width="2" marker-end="url(#arrow)" />
<rect x="180" y="160" width="480" height="70" rx="6" fill="#fef3e0" stroke="#c98a1a" />
<text x="420" y="182" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">Feeds into V&amp;V Lifecycle</text>
<text x="420" y="200" text-anchor="middle" font-size="10" fill="#1a1a1a">Safety constraints → Requirements → Test Cases → Verification Evidence</text>
<path d="M590 120 V158" stroke="#c98a1a" stroke-width="2" marker-end="url(#arrow2)" />
</svg>

### Conclusion

STPA/STAMP reframes safety analysis around the enforcement of constraints within a hierarchical control structure rather than the prevention of component breakage. Its four-step process — defining losses/hazards/constraints, modeling the control structure, identifying unsafe control actions, and tracing loss scenarios to causal factors — allows it to uncover software logic defects, human-automation interaction issues, and multi-component interaction hazards that event-chain techniques such as FTA and FMEA are structurally unable to detect. This makes it especially relevant to modern cyber-physical and robotic systems, as well as pure software workflow systems, where "failure-free" accidents caused entirely by design and interaction flaws are increasingly common.

**Related Topics**

- Formal specification of safety constraints (e.g., translating STPA constraints into temporal logic for model checking)
- Fault Tree Analysis (FTA) and Failure Mode and Effects Analysis (FMEA) as comparative baseline techniques
- Hazard and Operability Study (HAZOP) and its guideword-based analysis method
- Safety Requirements traceability from STPA constraints into V&V test case design
- Human-Automation Interaction hazard analysis
- ISO 26262 / SOTIF and their relationship to control-theoretic hazard analysis in automotive systems