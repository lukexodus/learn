## Critiques of Static Function Allocation

### Definition of Static Function Allocation

**Static function allocation** refers to the design practice of assigning each system function permanently to either the human or the machine at design time, based on a fixed comparison of intrinsic capabilities, with no provision for the allocation to change during operation. The Fitts List / MABA-MABA framework ("Men Are Better At / Machines Are Better At") is the paradigmatic example: each function receives a single, fixed assignment based on a snapshot comparison of human and machine capability at the time of system design.

### Critique 1: The Leftover Principle

**Key Points**

- Static allocation methods frequently default to what is termed the **"leftover principle"**: functions are allocated to automation wherever technically and economically feasible, and whatever functions remain — because they are too difficult, too rare, or too costly to automate — are left to the human by default rather than by deliberate design.
- This produces systems in which the human's job design is not intentionally engineered but is instead an unplanned residue of automation engineering decisions, frequently resulting in a job composed of the most unpredictable, highest-consequence, and lowest-frequency tasks — precisely the conditions least conducive to sustained human vigilance and skill maintenance.
- This critique is central to the **"ironies of automation"** analysis (Bainbridge, 1983): because routine tasks are automated first, the human is left supervising a system and intervening only for rare, difficult exceptions, while simultaneously losing the regular practice needed to perform those exceptions well.

### Critique 2: Failure to Account for Joint System Performance

**Key Points**

- Static allocation compares human and machine capability as though each function will be performed by one agent operating independently, rather than modeling how a function might be better performed through **combined or collaborative** human-machine action.
- This critique, associated with later human factors researchers including Kirlik and with the broader **joint cognitive systems** perspective (Hollnagel and Woods), argues that the correct unit of analysis is not "human versus machine" per function, but the performance of the *joint human-machine system* as a whole.
- A function allocated entirely to a machine because the machine is faster or more precise in isolation may nonetheless produce worse joint-system outcomes if it removes the human's situational awareness needed to catch rare machine errors — a systemic effect invisible to a function-by-function static comparison.

### Critique 3: Neglect of Dynamic Context

**Key Points**

- Static allocation is fixed at design time and cannot adapt to conditions that vary during operation: operator workload, fatigue, system confidence, environmental complexity, or task criticality.
- The same function may be well-suited to automation under low-workload, routine conditions but poorly suited to automation under high-workload, off-nominal conditions where human situational awareness and judgment are most needed — a mismatch a static allocation cannot resolve because it applies uniformly regardless of context.
- This critique directly motivated the development of **adaptive** and **adjustable automation**, in which the allocation of a function between human and machine changes dynamically in response to real-time operating conditions rather than remaining fixed.

### Critique 4: Neglect of Second-Order Human Effects

**Key Points**

- Static allocation frameworks, including the original Fitts List, evaluate functions based on *task performance capability* alone, without accounting for second-order effects of automation on the human operator over time: skill fade from disuse, vigilance decrement from monitoring-only roles, complacency from sustained reliable automation performance, and loss of situational awareness from reduced active engagement.
- These effects mean a function correctly allocated to a machine based on a snapshot capability comparison can, over the operational life of the system, degrade the human's ability to perform the *complementary* functions still allocated to them — an interaction effect that static, function-by-function allocation methods do not model.

### Critique 5: Rapid Capability Obsolescence

**Key Points**

- Because static allocation decisions are made once based on the technology available at design time, they become outdated as machine capability evolves — a function allocated to humans because machines could not yet perform it may become automatable within the system's operational lifespan, but the static allocation provides no mechanism for revisiting the assignment without a full redesign cycle.
- This is a particularly acute concern for functions involving pattern recognition and probabilistic judgment, historically allocated to humans under classical Fitts List logic but increasingly addressable by modern statistical and machine learning methods — the *content* of any historical static allocation table decays even where the *method* remains conceptually referenced.

### Comparative Summary of Static vs. Dynamic Allocation Logic

| Dimension | Static Allocation | Response in Dynamic/Adaptive Allocation |
| --- | --- | --- |
| Timing of decision | Fixed at design time | Continuously re-evaluated during operation |
| Basis for allocation | Snapshot capability comparison | Real-time context (workload, criticality, confidence) |
| Unit of analysis | Individual function, individual agent | Joint human-machine system performance |
| Residual human role | Leftover / unplanned by-product | Deliberately engineered, workload-balanced |
| Handling of second-order effects | Not addressed | Explicit design target (skill retention, vigilance) |
| Responsiveness to changing machine capability | None without redesign | Can incorporate updated capability at runtime |

```mermaid
flowchart TD
    A[Static Function Allocation] --> B[Leftover Principle: unplanned residual human tasks]
    A --> C[Independent-agent comparison, ignores joint system effects]
    A --> D[Fixed at design time, ignores dynamic operating context]
    A --> E[Ignores second-order effects: skill fade, vigilance decrement]
    A --> F[Becomes outdated as machine capability advances]
    B --> G[Motivates: Adaptive / Dynamic Function Allocation]
    C --> H[Motivates: Joint Cognitive Systems perspective]
    D --> G
    E --> G
```

### Adaptive Function Allocation as the Principal Response

**Key Points**

- **Adaptive automation** (also termed dynamic function allocation) directly addresses the static-allocation critiques by allowing the division of function between human and machine to shift during operation, triggered by measured or inferred operator state (e.g., physiological workload indices, performance monitoring) or by system-detected task criticality.
- Design approaches within adaptive allocation include: **critical-event-triggered** adaptation (automation level changes upon detection of a specific triggering condition), **performance-based** adaptation (allocation adjusts based on measured human performance decrement), and **operator-invoked** adaptation (the human explicitly requests a change in automation level).
- [Inference] While adaptive allocation directly addresses the dynamic-context and leftover-principle critiques, it introduces its own human factors challenges — most notably the risk that operators cannot reliably track which allocation state is currently active, recreating a mode-confusion-type problem structurally similar to the flight-deck automation mode confusion documented in aviation human factors research.

### Conclusion

Critiques of static function allocation converge on a shared theme: allocating functions individually, once, and purely on the basis of isolated capability comparison neglects the emergent, dynamic, and longitudinal properties of real human-machine systems. The leftover principle, neglect of joint-system performance, failure to adapt to changing context, disregard for second-order human effects, and rapid technological obsolescence collectively motivated the shift from static frameworks like the Fitts List toward adaptive, context-sensitive, and joint-cognitive-systems-based approaches to function allocation in modern human factors and ergonomics practice.

**Related Topics**

- The Fitts List and the MABA-MABA framework
- Adaptive and adjustable automation design triggers
- Joint cognitive systems theory (Hollnagel and Woods)
- Bainbridge's "Ironies of Automation"
- Mode confusion and automation state awareness
- Vigilance decrement and automation-induced skill fade