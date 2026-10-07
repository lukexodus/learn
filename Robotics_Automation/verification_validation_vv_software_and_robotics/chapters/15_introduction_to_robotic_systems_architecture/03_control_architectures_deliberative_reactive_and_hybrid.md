## Control Architectures: Deliberative, Reactive, and Hybrid


### Overview

Robot control architectures define how sensing, planning, and action are organized into a software system that governs robot behavior. The three canonical paradigms — deliberative, reactive, and hybrid — represent different trade-offs between responsiveness, predictability, and the ability to reason about long-horizon goals. This distinction is foundational to Verification & Validation (V&V) because each paradigm demands a fundamentally different testing strategy: deliberative systems are validated primarily through plan correctness and world-model accuracy, while reactive systems are validated through behavioral testing across environmental conditions.

### Deliberative Architectures

Deliberative (or "sense-plan-act," SPA) architectures process sensor data into a world model, reason over that model to generate a plan, and then execute the plan sequentially.

```mermaid
flowchart LR
    SENSE[Sense] --> MODEL[Build World Model]
    MODEL --> PLAN[Plan]
    PLAN --> ACT[Act]
    ACT -->|Loop| SENSE
```

**Characteristics**

- Relies on an internal representation (map, object list, state estimate) that is assumed accurate at planning time.
- Planning algorithms include classical AI search (A*, STRIPS-style planners), motion planning (RRT, PRM), and task planners (Hierarchical Task Networks).
- High predictability and explainability — the plan can be inspected and its rationale traced.

**Limitations**

- Slow to react to unexpected changes, since a new plan cycle is required after each perception update.
- Performance is bounded by the accuracy and completeness of the world model — a stale or incorrect model produces a plan that is correct with respect to the model but wrong with respect to reality.

[Inference] The "sense-plan-act" cycle's real-world latency is dominated by the planning step's computational complexity, which is why classical deliberative robots historically struggled in dynamic environments.

### Reactive Architectures

Reactive architectures map sensor inputs directly to actuator outputs without an intervening world model, typically using a set of concurrent behaviors.

**Subsumption Architecture** (Brooks, 1986) is the canonical reactive design: behaviors are organized in layers of increasing abstraction, where higher layers can *subsume* (override) the outputs of lower layers, but lower layers continue running independently as safety-critical reflexes (e.g., obstacle avoidance).

```mermaid
flowchart TD
    S1[Sensors] --> B1[Layer 0: Avoid Obstacles]
    S1 --> B2[Layer 1: Wander]
    S1 --> B3[Layer 2: Explore]
    B3 -->|Subsumes| B2
    B2 -->|Subsumes| B1
    B1 --> A1[Actuators]
```

**Characteristics**

- No global world model; behavior emerges from the interaction of simple, tightly coupled sense-act loops.
- Extremely fast response time, well suited to dynamic, unpredictable environments.
- Difficult to guarantee or verify global task completion, since there is no explicit plan to inspect — emergent behavior must be validated empirically across scenario coverage rather than proven from a plan trace.

### Hybrid Architectures

Hybrid (three-layer) architectures combine deliberative and reactive elements to capture the strengths of both: long-horizon reasoning where time permits, and fast reflexive response where required.

```mermaid
flowchart TD
    subgraph Deliberative["Deliberative Layer"]
        PLN[Long-Term Planner]
    end
    subgraph Executive["Sequencing / Executive Layer"]
        SEQ[Plan Sequencer - Task Monitor]
    end
    subgraph Reactive["Reactive Layer"]
        BEH[Reflexive Behaviors - Obstacle Avoidance, Safety Interlocks]
    end
    PLN --> SEQ
    SEQ --> BEH
    BEH -->|Sensor Feedback| SEQ
    SEQ -->|Replan Trigger| PLN
```

**Three-Layer Structure**

1. **Deliberative layer**: Generates a high-level plan (e.g., task sequence, global path) on a slow timescale.
2. **Sequencing/executive layer**: Decomposes the plan into executable steps, monitors execution, and triggers replanning on failure or significant deviation.
3. **Reactive layer**: Executes low-level, high-frequency reflexive behaviors (obstacle avoidance, balance recovery) that can preempt the current plan step for safety.

**Key Points**

- The executive layer is often the most complex to verify, since it must correctly detect plan-execution failures and decide when reactive behavior should override deliberative intent.
- Modern implementations frequently use behavior trees or finite state machines at the sequencing layer instead of a rigid three-layer stack, though the underlying deliberative/reactive separation of concerns persists.

### Comparison Table

| Property | Deliberative | Reactive | Hybrid |
| --- | --- | --- | --- |
| Response latency | High | Low | Mixed (low at reactive layer) |
| World model required | Yes | No | Yes (at deliberative layer only) |
| Predictability/explainability | High | Low | Medium |
| Robustness to dynamic environments | Low | High | High |
| Verification approach | Plan-trace / model-accuracy validation | Scenario-based behavioral testing | Layer-specific testing + integration testing across layer boundaries |

### V&V Considerations by Architecture

- **Deliberative**: Validate the world-model estimator (localization/mapping accuracy) and the planner's correctness against known solvable/unsolvable test cases; regression-test planner outputs against a reference plan library.
- **Reactive**: Since no explicit plan exists, validation relies on systematic scenario coverage (e.g., varying obstacle density, sensor noise injection) and statistical characterization of emergent behavior (success rate, collision rate) rather than formal proof.
- **Hybrid**: Requires testing at layer boundaries specifically — e.g., verifying that a reactive safety override correctly interrupts and later correctly resumes a deliberative plan step, and that replanning triggers fire under the intended failure conditions without spurious activation.

[Unverified] The specific latency thresholds separating "fast enough for reactive control" from "too slow" are application- and dynamics-dependent, and should be derived from the target platform's control bandwidth requirements rather than assumed as a fixed number.

**Next Steps**

- Subsumption Architecture Implementation Patterns
- Behavior Trees and Finite State Machines for Robot Task Sequencing
- World Model Construction: SLAM and State Estimation
- Motion Planning Algorithms (RRT, PRM, A*)
- Scenario-Based Testing for Emergent Reactive Behavior
- Formal Verification Techniques for Hybrid Control Systems