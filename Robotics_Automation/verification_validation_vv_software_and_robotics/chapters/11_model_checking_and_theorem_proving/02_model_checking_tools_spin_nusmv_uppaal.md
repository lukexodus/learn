## Model Checking Tools (SPIN, NuSMV, UPPAAL)

### Overview

SPIN, NuSMV, and UPPAAL are three of the most established and widely used model checking tools, each embodying a distinct combination of modeling formalism, verification algorithm, and target application domain from the general principles introduced under Principles of Model Checking. SPIN represents the explicit-state, automata-theoretic approach to LTL verification of concurrent/distributed protocols; NuSMV represents symbolic, BDD-based CTL verification of general reactive systems; and UPPAAL extends model checking to real-time systems via timed automata, directly operationalizing the MTL-style timing properties covered under Temporal Logic. Within V&V, understanding each tool's specific modeling language, algorithmic strengths, and practical scope is what makes the abstract model checking principles concretely applicable to real specification and verification tasks.

### SPIN: Explicit-State LTL Model Checking

SPIN (Simple Promela Interpreter), developed by Gerard Holzmann at Bell Labs, is the canonical explicit-state model checker, purpose-built for verifying concurrent and distributed system designs — particularly communication protocols — against LTL properties.

**Modeling language — Promela (Process Meta Language)**:

```promela
mtype = { REQUEST, GRANT, RELEASE };
chan channel = [1] of { mtype };

active proctype Sender() {
  channel ! REQUEST;
  channel ? GRANT;
  printf("Access granted\n");
  channel ! RELEASE;
}

active proctype Arbiter() {
  mtype msg;
  do
  :: channel ? REQUEST ->
       channel ! GRANT;
       channel ? RELEASE
  od
}

ltl safety { [] (channel?[REQUEST] -> <> channel?[GRANT]) }
```

**Key Points**

- Promela models concurrent processes (`proctype`), asynchronous or synchronous message-passing channels (`chan`), and nondeterministic choice (`do`/`od` guarded loops) directly — this maps naturally onto the interleaving-semantics composition of Kripke structures described generally under Principles of Model Checking, with Promela providing the concrete syntax for specifying each process's individual state machine.
- LTL properties are embedded directly in the model file (the `ltl` block above), and SPIN compiles the combined verification problem — system model plus negated property, following the automata-theoretic approach covered under Principles of Model Checking — into a specialized C verifier program, which is then compiled and executed to perform the actual exhaustive search, a distinctive "generate-and-compile" architecture that trades upfront compilation time for highly optimized verification execution.
- SPIN implements **partial order reduction** as a core, automatic optimization (introduced generally under Principles of Model Checking) — since Promela's process-interleaving model is exactly the scenario partial order reduction targets, this is one of SPIN's most significant practical scalability advantages for protocol verification specifically.

**Typical SPIN use cases**: Communication protocol correctness (mutual exclusion, deadlock freedom, message ordering guarantees), distributed algorithm verification, and — relevantly for robotics — verification of inter-node communication protocols and coordination logic where the primary concern is discrete message-passing correctness rather than continuous dynamics or explicit timing bounds.

### NuSMV: Symbolic CTL Model Checking

NuSMV (a reimplementation and extension of the original SMV, the historical pioneer of BDD-based symbolic model checking) verifies systems described in its own SMV modeling language against CTL (and, in extended form, LTL) properties using BDD-based symbolic fixpoint computation, as introduced under Principles of Model Checking.

**Modeling language — SMV**:



```
MODULE main
VAR
  battery_level : {full, low, critical};
  mode : {normal, return_to_dock, docked};

ASSIGN
  init(battery_level) := full;
  init(mode) := normal;

  next(battery_level) := case
    battery_level = full : {full, low};
    battery_level = low : {low, critical};
    battery_level = critical : critical;
    TRUE : battery_level;
  esac;

  next(mode) := case
    battery_level = critical & mode = normal : return_to_dock;
    mode = return_to_dock : {return_to_dock, docked};
    TRUE : mode;
  esac;

SPEC AG (battery_level = critical -> AF mode = docked)
```

**Key Points**

- SMV models state variables (`VAR`) and their transition behavior (`ASSIGN` with `next(...)` expressions), with `{full, low}`-style set notation directly encoding **nondeterministic** transitions — a state can transition to any value in the set, letting the model represent unresolved implementation choices or environmental uncertainty explicitly, directly reflecting the "abstract model permits multiple behaviors" concept central to refinement (covered under Refinement and Stepwise Formal Development).
- The `SPEC` keyword introduces a CTL formula to be verified directly against the model — the example above (`AG (battery_level = critical -> AF mode = docked)`) states "on every execution, whenever battery becomes critical, on every possible continuation the robot eventually reaches docked mode," directly using the CTL path-quantifier syntax (`AG`, `AF`) introduced under Temporal Logic.
- NuSMV's BDD-based symbolic engine computes the CTL fixpoints described under Principles of Model Checking automatically and exhaustively across the entire state space defined by the model's variable domains — for models where variable domains and transition structure keep BDD sizes manageable, this provides genuinely exhaustive, unbounded verification without the depth-bound caveat of bounded model checking.
- NuSMV additionally supports a **bounded model checking mode** using an underlying SAT solver (directly connecting to the SAT/SMT Solving Foundations topic) as an alternative to pure BDD-based verification — offering a practical illustration of how the same tool can expose both heavyweight (unbounded symbolic) and lightweight (bounded, SAT-based) verification modes, as discussed under Lightweight versus Heavyweight Formal Methods.

**Typical NuSMV use cases**: Hardware circuit verification (SMV's original domain), general finite-state reactive system design verification, and — relevantly for robotics — verification of discrete mode-arbitration and supervisory control logic modeled as finite-state systems, such as the battery-management mode-switching example above.

### UPPAAL: Timed Automata Model Checking

UPPAAL, developed jointly at Uppsala and Aalborg universities, extends model checking beyond the untimed Kripke-structure model to **timed automata** — finite automata augmented with real-valued clock variables that increase continuously and can be reset or compared against bounds — directly enabling verification of the quantitative timing properties (MTL-style deadlines) that plain LTL/CTL structurally cannot express, as established under Temporal Logic.

**Modeling formalism — timed automata with clocks**:

UPPAAL models are constructed graphically or via its textual format as networks of timed automata, each with locations (states), edges (transitions) guarded by clock constraints, and clock resets on edges.



```
// Conceptual UPPAAL timed automaton structure for an emergency stop
// Location: Idle --[obstacle_detected]--> Alerting
// Alerting has invariant: clock_x <= 100  (must leave within 100ms)
// Edge Alerting --[clock_x >= 0]--> Halted, with reset clock_x := 0
// Location: Halted (motors stopped)

// UPPAAL query language property:
// A[] (Alerting --> clock_x <= 100)   // safety: never exceed timing bound
// E<> Halted                          // liveness: Halted is reachable
```

**Key Points**

- **Clock constraints** on edges (guards) and locations (invariants) directly encode timing requirements — an invariant `clock_x <= 100` on a location formally means the automaton *must* leave that location before the clock exceeds 100 (time units), while a guard `clock_x >= 0` on an outgoing edge constrains *when* that transition may legally fire — this pairing of invariants (upper bounds forcing progress) and guards (lower bounds permitting transitions) is the core mechanism by which timed automata express both "must happen by deadline" and "cannot happen before minimum delay" requirements simultaneously.
- UPPAAL's query language is a timed extension of CTL, directly supporting queries structurally analogous to the MTL bounded operators introduced under Temporal Logic (e.g., verifying a location is reached within a bounded time, or that a timing invariant is never violated across all reachable states) — UPPAAL is, in practice, the most commonly cited tool implementation for the MTL/timed-automata verification techniques discussed conceptually in that topic.
- The underlying verification algorithm reasons about *zones* — symbolic regions of clock-value space represented via difference-bound matrices — rather than enumerating individual real-valued clock states, a symbolic representation technique conceptually analogous to (though technically distinct from) the BDD-based symbolic state representation used by NuSMV, again illustrating the general "represent state sets compactly rather than enumerating them" strategy from Principles of Model Checking applied to a continuous-time domain.

**Typical UPPAAL use cases**: Real-time embedded system verification, communication protocol timing analysis, and — directly relevant to robotics — verification of hard real-time deadline requirements in control loops, actuator response-time guarantees, and timed safety interlocks (e.g., the emergency-stop timing example above), making UPPAAL a natural complement to SPIN/NuSMV-style discrete-logic verification wherever timing quantification specifically matters.

### Comparative Summary

| Tool | Modeling Language | Algorithm | Logic | Key Strength |
| --- | --- | --- | --- | --- |
| SPIN | Promela | Explicit-state, automata-theoretic, partial order reduction | LTL | Concurrent protocol / distributed algorithm verification |
| NuSMV | SMV | Symbolic, BDD-based fixpoint (+ SAT-based BMC mode) | CTL (and LTL) | General reactive/hardware finite-state system verification |
| UPPAAL | Timed automata | Symbolic zone-based (difference-bound matrices) | Timed CTL-like queries | Real-time/timing deadline verification |

```mermaid
graph TD
    A[Verification Need] --> B{Property Type?}
    B -->|Concurrent protocol correctness,<br/>message ordering, deadlock freedom| C[SPIN — Promela + LTL]
    B -->|General finite-state reactive logic,<br/>branching-time reachability| D[NuSMV — SMV + CTL]
    B -->|Hard real-time deadlines,<br/>timing bounds, clock constraints| E[UPPAAL — Timed Automata]
    C --> F[Exhaustive verification within modeled scope]
    D --> F
    E --> F
```

### Selecting a Tool for Robotics V&V Tasks

**Key Points**

- Given robotics systems' typical architecture — discrete supervisory/coordination logic plus real-time control constraints plus inter-node message passing — a comprehensive formal verification effort commonly draws on **more than one** of these tools for different subsystems: SPIN or NuSMV for discrete node-coordination and mode-arbitration logic (as discussed under Model Checking and connecting to ROS node-graph verification covered under ROS and ROS2 Testing Frameworks), and UPPAAL specifically wherever explicit real-time deadline verification is required.
- [Inference] Because none of these three tools natively models continuous control dynamics, their practical robotics role remains scoped to the discrete or timed-discrete subsystems consistent with the hybrid-system scalability limitation discussed under Formal Methods Adoption Challenges and Scalability and Principles of Model Checking — verifying, for instance, a PID controller's continuous stability properties would generally require a different, control-theoretic or hybrid-automata-specific technique rather than any of these three tools directly, though the exact boundary of applicability continues to shift as hybrid-systems-focused model checking research matures.

### Common Pitfalls

- Selecting SPIN for a problem that fundamentally requires branching-time reasoning (e.g., "there exists a recovery path") or NuSMV for a problem that fundamentally requires linear-trace reasoning, without first identifying whether the property is inherently LTL-style or CTL-style, as discussed under Temporal Logic
- Attempting to model explicit timing/deadline requirements in SPIN or NuSMV's untimed formalisms via workarounds (e.g., manually modeling a "tick" counter), rather than using UPPAAL's native timed-automata support, often producing a substantially larger and less faithful model than necessary
- Underestimating the Promela/SMV modeling effort required to accurately abstract a real system — a model checking result is only as trustworthy as the fidelity of the hand-constructed model, a caveat inherited directly from the general Kripke-structure-abstraction concern raised under Principles of Model Checking
- Assuming these tools scale to full robotic software stacks without applying the mitigation techniques (partial order reduction, abstraction, compositional verification, bounded checking) covered under Principles of Model Checking, leading to state-space-explosion-driven verification failures on realistically sized models

### Related Topics

- Principles of Model Checking
- Temporal Logic (LTL, CTL, MTL)
- SAT and SMT Solving Foundations
- Formal Methods Adoption Challenges and Scalability
- ROS and ROS2 Testing Frameworks
- Theorem Proving and Proof Assistants (Coq, Isabelle/HOL)