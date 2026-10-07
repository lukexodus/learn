## Requirements Elicitation and Management in Agile Robotics


### Overview

Requirements elicitation and management in agile robotics addresses a structural tension: agile methodology favors evolving requirements discovered incrementally through working software, while robotics systems carry hard constraints — physical dynamics, safety envelopes, power budgets, real-time timing — that must be identified early because they are expensive or impossible to change late in development. Effective requirements practice in this domain blends agile's iterative discovery with upfront capture of the physical constraints that function as non-negotiable boundary conditions.

### Why Robotics Requirements Differ from Pure Software Requirements

**Key Points**

- Pure software requirements are frequently renegotiable late into development because code has low marginal cost of change; a subset of robotics requirements (mechanical envelope, actuator torque limits, sensor field-of-view, power draw) are expensive or physically impossible to change once hardware is fabricated
- Safety and regulatory requirements (functional safety limits, certification standards) often cannot be treated as backlog items subject to reprioritization — they function as constraints on the solution space rather than negotiable features
- Requirements span multiple disciplines simultaneously: a single user-facing capability (e.g., "the robot picks and places a 2kg object") decomposes into mechanical (gripper force/reach), electrical (actuator power budget), and software (grasp planning, perception) sub-requirements that must be individually elicited and cross-checked for consistency

### Categorizing Requirements by Volatility

A practical technique is separating requirements into tiers by how much they are expected to change during development, since this determines which requirements need early, rigorous elicitation versus which can be discovered iteratively.

| Tier | Description | Example | Elicitation Approach |
| --- | --- | --- | --- |
| Fixed/physical constraints | Hard physical or regulatory limits, expensive to violate | Payload capacity, safety-rated force limits, IP rating | Elicited upfront via stakeholder interviews, standards review, physical testing |
| Architectural constraints | Decisions that ripple broadly if changed later | Communication bus choice, coordinate frame conventions, power architecture | Elicited early via cross-discipline design review |
| Feature-level requirements | User-facing capability details | Specific UI workflow, optional sensor modality | Elicited iteratively via backlog refinement and stakeholder demos |
| Tunable parameters | Values expected to be adjusted through testing | Control loop gains, perception confidence thresholds | Discovered through iterative testing, not elicited as fixed requirements |

```mermaid
flowchart TD
    A[Fixed Physical Constraints] -->|Elicited upfront, rarely revisited| E[System Boundary]
    B[Architectural Constraints] -->|Elicited early, revisited only with major review| E
    C[Feature-Level Requirements] -->|Elicited iteratively per sprint| E
    D[Tunable Parameters] -->|Discovered through testing, continuously refined| E
```

### Elicitation Techniques

#### 1. Cross-Disciplinary Requirements Workshops

**Key Points**

- Requirements workshops bringing together mechanical, electrical, software, and safety stakeholders simultaneously surface conflicting assumptions early (e.g., a mechanical engineer assuming a sensor's field of view that the perception team has not validated is achievable)
- A useful format is presenting a proposed capability and explicitly asking each discipline "what does this require from you, and what does this constrain for you?" rather than assuming requirements flow one-directionally from a single systems engineer

#### 2. Physical Prototyping as an Elicitation Tool

**Key Points**

- Low-fidelity physical mockups (3D-printed fixtures, breadboard electronics) surface requirements that are difficult to discover through discussion alone — ergonomic issues, unexpected mechanical interferences, sensor placement occlusions
- This mirrors the agile principle of preferring working artifacts over comprehensive upfront documentation, applied to physical rather than purely software prototypes

#### 3. Operational Scenario Walkthroughs

Describing the robot's intended operating environment and use scenario in narrative form (a "day in the life" walkthrough) before writing formal requirements surfaces edge cases and environmental constraints (lighting conditions, floor surface variation, human proximity) that a feature list alone would miss.

#### 4. Standards and Regulatory Review

**Key Points**

- Applicable safety standards (e.g., functional safety and risk-assessment standards for the relevant robot class and application domain) should be reviewed during elicitation, not discovered during certification testing, since safety requirements often constrain architecture decisions that are costly to retrofit
- Regulatory requirements typically belong in the "fixed constraints" tier and should be elicited via direct consultation with a safety or compliance specialist rather than inferred by engineering teams alone

### Requirements Representation for Agile Robotics

#### User Stories with Physical Acceptance Criteria

Standard agile user story format ("As a [role], I want [capability], so that [benefit]") is retained, but acceptance criteria for robotics stories frequently require physical, measurable, testable conditions rather than purely functional ones.

**Example**

> As an operator, I want the robot to stop within 200ms of an obstacle entering the safety zone, so that personnel are protected during shared workspace operation.
>
> Acceptance criteria: Stop distance measured at maximum rated speed does not exceed [specified value] under [specified test conditions]; verified via physical test, not simulation alone.

#### Non-Functional Requirements as First-Class Backlog Items

**Key Points**

- Non-functional requirements (latency budgets, power consumption limits, thermal limits, mean-time-between-failure targets) should be tracked as explicit backlog items with acceptance criteria, not left as implicit assumptions, since they are easy to silently violate through incremental feature work
- A common technique is a dedicated "constraints" section of the backlog, reviewed at every sprint planning session to check whether new feature work risks violating an existing non-functional constraint

### Requirements Traceability

**Key Points**

- Requirements traceability links a stated requirement to the specific design decisions, test cases, and verification evidence that demonstrate it has been satisfied — critical in robotics where safety requirements often require documented evidence for certification or liability purposes
- A traceability matrix (even a lightweight spreadsheet or tagged backlog items) mapping requirement → implementing module → verifying test avoids the common failure of a requirement being implicitly assumed satisfied without explicit verification
- Traceability becomes progressively more valuable as system complexity grows; a small research prototype may tolerate informal tracking, while a certified commercial or defense robotics program typically requires formal traceability as a contractual or regulatory deliverable [Inference — the specific threshold at which formal traceability becomes necessary is program- and domain-specific rather than governed by a universal rule]

```mermaid
flowchart LR
    A[Requirement] --> B[Implementing Module/Component]
    B --> C[Verification Test]
    C --> D[Evidence/Test Report]
    D --> A
```

### Managing Requirements Change Within an Agile Cadence

**Key Points**

- Fixed/physical-constraint-tier requirement changes should trigger a formal change review (analogous to the interface change review process used for module interfaces), since they may invalidate already-completed mechanical or electrical work
- Feature-tier requirement changes can be absorbed into normal backlog reprioritization without special process, consistent with standard agile practice
- A requirements change's "blast radius" — how many already-built modules or completed sprints it invalidates — should be explicitly estimated before acceptance, since robotics rework costs (re-fabrication, re-certification) can be substantially higher than equivalent software rework

### Requirements Prioritization Techniques

| Technique | Description | Best Fit |
| --- | --- | --- |
| MoSCoW (Must/Should/Could/Won't) | Simple categorical prioritization | Early-stage scoping, stakeholder alignment |
| Weighted Shortest Job First (WSJF) | Prioritizes by cost-of-delay divided by job size | Programs with multiple competing feature requests and constrained capacity |
| Kano model | Distinguishes basic, performance, and delight requirements | User-facing capability prioritization, less applicable to fixed physical constraints |
| Risk-based prioritization | Prioritizes requirements whose violation carries the highest safety/cost risk | Safety-critical and certification-driven programs |

### Common Anti-Patterns

**Key Points**

- **Treating all requirements as equally negotiable backlog items**: ignores that a subset of robotics requirements are physical constraints with high cost-of-change, leading to expensive late-stage rework when a "deprioritized" physical constraint turns out to have been assumed by already-completed mechanical work
- **Deferring safety/regulatory requirement elicitation until late development**: safety standards often constrain architecture; discovering a compliance requirement after architecture is fixed can force a costly redesign
- **No traceability between requirements and verification evidence**: leaves the team unable to demonstrate — to a customer, regulator, or internal safety reviewer — that a stated requirement was actually satisfied
- **Eliciting requirements from a single discipline's perspective**: a systems engineer or product owner eliciting requirements without direct input from mechanical, electrical, and software leads risks embedding assumptions one discipline cannot actually satisfy

**Related Topics**

- Managing dependencies between disciplines within a sprint
- Risk management and hazard analysis for agile robotics programs
- Definition of Done for hardware-software co-developed systems
- Modular Open Systems Approach (MOSA) principles
- Metrics and velocity tracking in hardware-inclusive agile teams
- Functional safety standards and certification processes for robotics