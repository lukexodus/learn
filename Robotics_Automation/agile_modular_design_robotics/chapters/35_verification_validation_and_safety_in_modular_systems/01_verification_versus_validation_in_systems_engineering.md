## Verification Versus Validation in Systems Engineering


### Overview

Verification and validation (V&V) are two distinct, complementary questions systems engineering asks about a delivered system, frequently conflated in casual usage despite addressing fundamentally different failure modes. Verification asks **"did we build the system right?"** — does the implementation correctly satisfy its specified requirements. Validation asks **"did we build the right system?"** — do those requirements, even if perfectly satisfied, actually meet the real-world need the system was intended to address. A system can pass every verification check while failing validation entirely, and this distinction is the organizing principle behind why this curriculum treats testing tiers (unit, integration, SIL, HIL) as verification activities distinct from field trials and stakeholder acceptance, which are validation activities.

### The Formal Distinction

```mermaid
flowchart TD
    A[Stakeholder Need] --> B[Requirements Specification]
    B --> C[System Implementation]
    C --> D{Verification: Does Implementation Satisfy Requirements?}
    D -- Yes --> E{Validation: Do Requirements Actually Satisfy the Stakeholder Need?}
    D -- No --> F[Verification Failure - Implementation Defect]
    E -- Yes --> G[System Is Both Verified and Validated]
    E -- No --> H[Validation Failure - Requirements Were Wrong or Incomplete]
```

The critical structural insight is that these two questions are checked against different references: verification checks the implementation against the *requirements document*, while validation checks the requirements (and by extension the implementation) against the *actual stakeholder need* — a reference that exists independently of, and may not be perfectly captured by, whatever the requirements document says.

### Why a System Can Pass Verification and Still Fail Validation

Consider a modular robot with a requirement stating "the robot shall navigate to a specified waypoint within 0.5 meters of accuracy." A rigorous verification process (unit tests, SIL scenario suites, HIL trials) can conclusively confirm the implementation meets this requirement. Yet if the actual operational need was for the robot to navigate reliably in a crowded warehouse aisle where 0.5 meters of positional slack causes frequent shelf collisions, the requirement itself was insufficient — the system is fully verified and simultaneously invalid for its intended use.

$$\text{Verified} \iff \text{Implementation} \models \text{Requirements}$$



$$\text{Validated} \iff \text{Requirements} \models \text{Stakeholder Need}$$

These are logically independent propositions: neither implies the other. A system engineering process that only ever asks the first question (verification) has no mechanism to catch a defect in the requirements themselves — this is precisely why validation must be pursued as an explicitly distinct activity, not assumed to follow automatically from rigorous verification.

### Verification Activities

Verification activities are, by definition, checkable against a written specification without necessarily requiring judgment about real-world adequacy — this is why they map cleanly onto the automatable testing tiers covered throughout this curriculum:

| Verification Activity | Checked Against |
| --- | --- |
| Unit testing | Component-level functional requirements |
| Integration testing | Interface contracts between modules |
| Software-in-the-loop testing | Behavioral requirements against simulated plant |
| Hardware-in-the-loop testing | Timing and electrical-interface requirements |
| Requirement traceability review (as in MBSE) | Formal requirement-to-design-to-test linkage |

The common thread across this table is that each activity has a clear, largely objective pass/fail criterion derivable directly from a written requirement — a property that makes verification well-suited to automation and continuous regression testing, as covered extensively elsewhere in this curriculum.

### Validation Activities

Validation activities, by contrast, inherently require reference back to the real-world context and stakeholders the system serves, and are correspondingly harder to fully automate:

- **Field trials in representative operating conditions**: deploying the system into (or a close approximation of) its actual intended operating environment, since a specification's fidelity to the real environment is itself part of what's being checked.
- **Stakeholder/user acceptance review**: the actual intended users or operators assess whether the system meets their operational need, providing a check against the real need that no internal specification review can substitute for.
- **Operational scenario walkthroughs with domain experts**: subject-matter experts (e.g., end operators, safety reviewers) evaluate whether the specified requirements themselves — not just the implementation's conformance to them — adequately capture what the system needs to do.
- **Longitudinal field performance monitoring**: since some validation questions (does this system actually reduce operator workload, does it hold up across seasonal environmental variation) can only be answered by observing real deployed operation over time, connecting directly to the RoboOps telemetry and health monitoring infrastructure covered elsewhere in this curriculum.

```mermaid
flowchart TD
    A[Validation Activities] --> B[Field Trials in Representative Conditions]
    A --> C[Stakeholder/User Acceptance Review]
    A --> D[Domain Expert Scenario Walkthroughs]
    A --> E[Longitudinal Field Performance Monitoring]
    B --> F[Feeds Back Into Requirements Revision]
    C --> F
    D --> F
    E --> F
```

### The Feedback Relationship Between Validation and Requirements

A key structural property of validation is that its findings feed *backward* into the requirements specification, closing a loop that pure verification (which only ever checks forward, from requirements to implementation) cannot close on its own:

```mermaid
flowchart LR
    A[Requirements v1] --> B[Implementation]
    B --> C[Verification Against Requirements v1]
    C -- Pass --> D[Validation Against Stakeholder Need]
    D -- Fail --> E[Requirements Revision]
    E --> F[Requirements v2]
    F --> B
```

This feedback loop is the formal justification for iterative, agile development in a systems engineering context (connecting to the MBSE and agile iteration content covered earlier in this curriculum): since validation failures can only be discovered by exposing the system, or a representative model of it, to real-world conditions and stakeholder judgment, a development process that defers all validation to a single late-stage acceptance event delays this feedback until it is maximally expensive to act on.

### Verification and Validation Across the Modular Testing Stack

Mapping V&V onto the specific testing tiers covered throughout this curriculum clarifies where each properly belongs:

| Testing Tier | Primarily Verification or Validation? | Rationale |
| --- | --- | --- |
| Unit tests | Verification | Checks implementation against component-level spec |
| SIL / simulation regression | Verification (primarily) | Checks behavior against modeled requirements; validity of the *model itself* is a validation question |
| HIL testing | Verification | Checks real-hardware behavior against timing/interface requirements |
| Field canary deployment | Validation (primarily) | Exposes system to genuine, unmodeled real-world conditions and stakeholder-relevant outcomes |
| RoboOps longitudinal monitoring | Validation | Assesses whether deployed system continues meeting actual operational need over time, not just spec conformance |

The SIL row's caveat is important: a simulation-based regression suite verifies behavior against the simulator's model of reality, but whether that *model* is itself an adequate stand-in for reality is a validation question about the simulation model — this is precisely the concern raised under SIL testing approaches regarding sensor/environment model fidelity, reframed here in formal V&V terms.

### Common Failure Patterns From Conflating V&V

- **Treating "all tests pass" as equivalent to "the system is ready"**: a fully green verification test suite says nothing about whether the underlying requirements correctly capture the real operational need — this conflation is the single most common practical failure mode this distinction exists to prevent.
- **Deferring all validation to a single late acceptance milestone**: discovering a requirements-level defect only at final acceptance, after extensive verification-driven development against the flawed requirement, is dramatically more costly to correct than discovering it early through iterative field exposure.
- **Treating a validation failure as a verification bug**: when field trials reveal the system doesn't meet the real need despite passing all specified tests, incorrectly diagnosing this as an implementation defect (and attempting to "fix" the code) rather than a requirements defect (which needs requirements revision) misdirects engineering effort entirely.
- **No formal mechanism to route validation findings back into requirements**: performing field trials and acceptance review without a structured process for updating the requirements specification based on findings allows the same validation gap to persist across subsequent development iterations.

**Related Topics:**

- Requirement traceability and MBSE support for closing the validation feedback loop
- Simulation model fidelity as a validation concern distinct from SIL verification
- Field canary deployment as a validation activity within fleet-wide rollout strategy
- Stakeholder acceptance criteria design for modular robotic systems
- Longitudinal RoboOps monitoring as continuous, post-deployment validation
- Iterative/agile requirements revision cycles informed by validation feedback