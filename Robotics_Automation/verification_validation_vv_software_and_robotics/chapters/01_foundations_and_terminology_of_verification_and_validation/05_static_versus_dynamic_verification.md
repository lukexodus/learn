## Static versus Dynamic Verification

### Overview

Verification techniques divide into two fundamental categories based on whether they require executing the system under examination: **static verification**, which analyzes an artifact without running it, and **dynamic verification**, which requires actual execution against specific inputs. This distinction cuts across nearly every V&V technique and determines what classes of defects each approach can and cannot detect, which is why mature V&V programs deliberately combine both rather than relying on either exclusively.

### Static Verification

**Static verification** examines an artifact — source code, design documents, requirements specifications, or models — without executing it. It relies on inspection, analysis, or symbolic reasoning applied directly to the artifact's structure or text.

**Common static techniques:**

- **Formal reviews and inspections**: Structured, often multi-person examination of an artifact against a checklist or set of criteria. Fagan inspections (formalized by Michael Fagan at IBM in 1976) are the canonical example, involving defined roles (moderator, author, reviewer, recorder) and a structured meeting process to systematically surface defects.
- **Walkthroughs**: Less formal than inspections, typically author-led presentations of an artifact to peers for feedback.
- **Static analysis**: Automated tool-based analysis of source code without execution, checking for patterns such as null pointer dereferences, buffer overflows, unreachable code, type mismatches, or violations of coding standards. Tools in this category include linters, style checkers, and dedicated static analyzers.
- **Formal methods / formal verification**: Mathematical techniques that prove properties about a system using logic and formal specification languages, without any execution. This includes model checking (exhaustively exploring a finite-state model's reachable states to verify properties) and theorem proving (constructing mathematical proofs that code satisfies a formal specification).
- **Requirements and design traceability analysis**: Checking that every requirement maps to at least one design element and vice versa, purely by document cross-referencing.

### Dynamic Verification

**Dynamic verification** requires actually executing the system, component, or model with concrete inputs and observing the resulting behavior or outputs.

**Common dynamic techniques:**

- **Unit testing**: Executing individual functions or modules in isolation against known inputs and expected outputs.
- **Integration testing**: Executing combined modules or subsystems together to verify their interactions.
- **System testing**: Executing the complete, integrated system against end-to-end scenarios.
- **Simulation-based testing** (especially relevant in robotics): Executing a system model or the actual control software within a simulated environment, observing behavior under simulated sensor inputs and physical dynamics.
- **Hardware-in-the-Loop (HIL) testing**: Executing real hardware components connected to a simulated environment for the remaining system, allowing dynamic verification of hardware/software interaction without a fully physical deployment.
- **Fuzz testing**: Automatically generating large volumes of random or semi-random inputs and executing the system against them to surface crashes or unexpected behavior.
- **Fault injection testing**: Deliberately introducing faults (sensor dropout, communication delay, actuator failure) during execution to verify the system's response to abnormal conditions.

### Comparative Table

| Dimension | Static Verification | Dynamic Verification |
| --- | --- | --- |
| Requires execution? | No | Yes |
| Timing in lifecycle | Can occur as soon as an artifact exists (requirements, design, code) | Requires a runnable artifact (compiled code, buildable model, physical prototype) |
| Coverage completeness | Can, in principle, cover *all* possible execution paths (formal methods) or the entire artifact text (review) | Limited to the specific inputs/scenarios actually executed; cannot exhaustively cover infinite input spaces |
| Defect types caught | Design flaws, spec ambiguities, coding standard violations, certain classes of logic errors provable via formal methods | Runtime behavior, timing/performance issues, integration failures, environment-dependent behavior |
| Cost profile | Lower marginal execution cost; scales with artifact size and reviewer/tool effort | Requires test infrastructure (test benches, simulators, HIL rigs); cost scales with number of scenarios |
| Confidence type | Deductive/exhaustive (for formal methods) or reviewer-judgment-based (for inspections) | Empirical/inductive; confidence bounded by scenario coverage achieved |

### Complementary Nature Diagram

```mermaid
flowchart LR
    Artifact["Development Artifact
(Requirements / Design / Code / Model)"]

    Artifact --> Static["Static Verification"]
    Artifact --> Dynamic["Dynamic Verification"]

    Static --> S1["Reviews & Inspections"]
    Static --> S2["Static Analysis Tools"]
    Static --> S3["Formal Methods
(Model Checking, Theorem Proving)"]

    Dynamic --> D1["Unit / Integration / System Testing"]
    Dynamic --> D2["Simulation-Based Testing"]
    Dynamic --> D3["Hardware-in-the-Loop Testing"]
    Dynamic --> D4["Fault Injection / Fuzz Testing"]

    S1 --> Confidence["Combined Verification Confidence"]
    S2 --> Confidence
    S3 --> Confidence
    D1 --> Confidence
    D2 --> Confidence
    D3 --> Confidence
    D4 --> Confidence
```

### Why Neither Approach Alone Suffices

**Static verification's limitations:**

- Formal methods, while capable of exhaustive proof for the properties they model, typically only cover a formally specified subset of system behavior; unmodeled aspects (e.g., precise real-time timing behavior, physical hardware interactions) fall outside what the formal model captures.
- Reviews and inspections are limited by reviewer expertise, attention, and time; subtle defects, especially those involving complex runtime state interactions, are notoriously difficult to catch by reading code alone.
- Static analysis tools are prone to both false positives (flagging non-issues, causing alert fatigue) and false negatives (missing genuine defects outside their pattern-matching capability).

**Dynamic verification's limitations:**

- Testing can only ever sample a finite subset of the possible input space; as the aphorism attributed to Edsger Dijkstra states, testing can show the presence of defects but never their absence, since exhaustive testing of all possible input combinations is generally computationally infeasible for any non-trivial system.
- Dynamic testing requires the artifact to already be executable, meaning defects introduced early (in requirements or design) are only caught once implementation has already occurred — later, and thus costlier, per the defect cost escalation principle.
- Environment-dependent behavior (e.g., a robot's response to a rare sensor fault combination) may require an impractically large number of test executions to surface by chance, whereas a formal safety property proof, if feasible, can rule out entire classes of failure without needing to enumerate them.

### Domain-Specific Application

**In Software Engineering**: Static analysis tools are commonly integrated directly into CI/CD pipelines, running automatically on every commit (a shift-left practice), while dynamic testing (unit/integration/system tests) runs in parallel test stages. Formal methods are typically reserved for safety- or security-critical components (cryptographic protocol implementations, safety interlocks) due to the specialized expertise and computational cost required to construct formal proofs.

**In Robotics**: Static verification of control algorithms often includes formal stability analysis (e.g., proving Lyapunov stability of a control law mathematically, without simulation) alongside code-level static analysis of the embedded control software. Dynamic verification is particularly central in robotics due to the difficulty of formally modeling all physical interactions; simulation-based dynamic testing (in physics engines modeling contact dynamics, sensor noise, and actuator behavior) and HIL testing are heavily emphasized specifically because purely static/formal analysis of a robot's full physical interaction with an unstructured environment is often intractable. [Inference] This is a key reason robotics V&V programs typically allocate proportionally more effort to dynamic/simulation-based techniques relative to formal static methods, compared to, for example, avionics software V&V under DO-178C, where formal methods and static analysis carry comparatively more institutional weight.

### Example: Applying Both to a Single Component

Consider verifying a robot's emergency-stop (E-stop) safety interlock, specified to guarantee the robot halts within 200ms of an E-stop signal:

- **Static verification**: A formal model-checking tool is used to prove that the interlock's finite-state machine has no reachable state in which an E-stop signal is receivable but ignored — a property proven exhaustively across all possible states, without ever running the actual robot.
- **Static verification (review)**: A safety engineer manually inspects the interlock's source code against the design specification to confirm the timeout value is correctly implemented as 200ms and not, for instance, 200 seconds due to a units error.
- **Dynamic verification**: The actual E-stop button is pressed 500 times during physical hardware testing under varying robot states (idle, mid-motion, high-speed operation), with a timer measuring actual halt latency each time, to empirically confirm real-world timing performance under the specific physical conditions the formal model may not have captured (e.g., actuator braking dynamics).

Neither technique alone would provide adequate confidence: the formal proof does not confirm the *timing* guarantee holds on real hardware with real actuator dynamics, while the 500 physical trials, however extensive, cannot prove the interlock logic is free of the specific rare-state defect that model checking exhaustively rules out.

### Key Points

- Static verification analyzes an artifact without execution; dynamic verification requires actual execution against concrete inputs.
- Static techniques can achieve exhaustive coverage of the properties they formally model (formal methods) or full-text coverage (reviews), but cannot capture real runtime/environmental behavior.
- Dynamic techniques provide empirical confidence grounded in actual execution but are fundamentally limited by the finite number of scenarios tested, out of a typically much larger possible input space.
- Mature V&V programs combine both categories deliberately, since each catches defect classes the other structurally cannot.
- Robotics V&V leans more heavily on dynamic techniques (simulation, HIL) than pure software V&V, due to the difficulty of formally modeling physical-world interaction.

### Conclusion

Static and dynamic verification are complementary rather than competing approaches, each addressing structural blind spots in the other. Static techniques offer the possibility of exhaustive or near-exhaustive coverage over the properties and artifact text they examine, while dynamic techniques offer grounded empirical evidence of actual runtime behavior that no amount of static reasoning alone can guarantee, particularly in systems (like robots) that interact with a physical, imperfectly-modeled environment. Effective V&V strategy allocates effort across both categories according to the criticality, formalizability, and environmental complexity of the system under examination.

**Related Topics**

- Formal Methods: Model Checking versus Theorem Proving
- Fagan Inspections and Structured Code Review Processes
- Hardware-in-the-Loop (HIL) and Software-in-the-Loop (SIL) Testing
- Fault Injection Testing for Safety-Critical Systems
- Static Analysis Tool Categories (Linters, Type Checkers, Symbolic Execution)
- Lyapunov Stability Analysis for Robotic Control Systems