## Formal and Semi-Formal Requirements Notations


### Position Relative to Natural-Language Requirements

Every requirements technique covered so far in this chapter (elicitation, specification quality, ambiguity/testability analysis, traceability) has implicitly assumed natural-language requirement statements, refined through discipline (EARS templates, atomic decomposition, quantification) but still fundamentally expressed as English sentences. Formal and semi-formal notations represent a different strategy for addressing the same underlying problem — ambiguity and untestability — not through disciplined natural-language authoring, but by replacing or supplementing natural language with a notation that has mathematically or structurally precise semantics, eliminating entire classes of ambiguity by construction rather than by careful wording.

### The Formality Spectrum

```mermaid
flowchart LR
    A["Unstructured<br/>Natural Language"] --> B["Structured Natural Language<br/>(EARS, boilerplates)"]
    B --> C["Semi-Formal Notations<br/>(UML, SysML, state machines,<br/>decision tables)"]
    C --> D["Formal Notations<br/>(Z, VDM, temporal logic,<br/>model checking specifications)"]
```

Moving rightward along this spectrum trades authoring accessibility (natural language requires no specialized notation training; formal notations require mathematical/logical training) for precision and tool-supported analysis capability (formal notations can, in many cases, be automatically checked for internal consistency, completeness relative to a defined property, or even automatically verified against a design model — analyses that are difficult or impossible to fully automate against natural-language text regardless of how disciplined the authoring template).

### Semi-Formal Notations

Semi-formal notations use a defined graphical or structured syntax with agreed (but not fully mathematically axiomatized) semantics — precise enough to substantially reduce ambiguity and support partial tool-based analysis, without requiring the full mathematical formalism of Z or VDM.

**State machine diagrams / Statecharts**: Already introduced under Design-Phase Verification Activities as a design-verification target; as a *requirements* notation, a state machine can specify required system behavior directly (every state, every transition, every triggering event) rather than only being used to verify an already-produced design — when used at the requirements phase, the state machine itself *is* the requirement, and design-phase verification then checks that the detailed design correctly implements the specified state machine rather than independently deriving state behavior from prose.

**Decision tables**: A tabular notation enumerating every combination of input conditions and the corresponding required action, explicitly forcing completeness (every condition combination must have a specified row) in a way that prose is prone to leaving implicit gaps in, as discussed under state-machine completeness checking.

| Obstacle Detected | Battery Level | Operator Override | Required Action |
| --- | --- | --- | --- |
| No | Normal | No | Continue task |
| Yes | Normal | No | Stop and reroute |
| Yes | Normal | Yes | Continue task (override) |
| No | Low | No | Return to charge after task |
| Yes | Low | No | Stop immediately, return to charge |
| Yes | Low | Yes | **Undefined — gap** |

The final row's absence (or explicit "undefined" marking) is precisely the kind of completeness gap that decision-table notation makes visually obvious in a way equivalent prose ("the robot shall stop for obstacles unless overridden, and shall return to charge when battery is low...") tends to obscure until a reader or reviewer carefully enumerates every combination by hand — decision tables externalize that enumeration as a structural requirement of the notation itself.

**UML/SysML (Unified Modeling Language / Systems Modeling Language)**: Diagrammatic notations with defined (if not fully axiomatized) semantics for structural relationships (class diagrams, block definition diagrams), behavior (sequence diagrams, activity diagrams, state machine diagrams), and requirements themselves (SysML's dedicated requirement diagram type, which can represent and trace requirement relationships — derive, satisfy, verify — as first-class typed elements rather than informal prose cross-references). SysML's requirement diagrams provide a semi-formal, tool-supported alternative to the RTM table format discussed under Requirements Traceability Matrices, representing the same underlying relationships as a queryable model rather than a document.

**Use case diagrams and formalized use case templates**: A structured template capturing actor, preconditions, main success scenario, and alternate/exception flows as explicitly enumerated fields — semi-formal in that the template structure is fixed and machine-parseable even though the content within each field remains natural language; this format is specifically effective at surfacing the off-nominal/exception-flow completeness gaps discussed under Requirements-Phase Verification Activities, since the template dedicates an explicit, mandatory field to exception flows rather than leaving their inclusion to author discretion.

### Formal Notations

Formal notations are grounded in mathematical logic or set theory, with semantics precise enough to support automated theorem-proving, model checking, or formal equivalence analysis — used predominantly at the highest integrity levels, where the cost of formal specification is justified by the consequence of an undetected defect.

**Z notation**: A formal specification language based on set theory and first-order predicate logic, used to specify system state and operations as mathematical schemas with explicit pre- and post-conditions — historically used in high-assurance systems (notably including some railway and avionics applications) where a mathematically checkable specification of system behavior is required before implementation begins.

**VDM (Vienna Development Method)**: A formal specification and design method similarly grounded in set theory and logic, historically applied in high-integrity software development, providing model-based formal specifications that can, in principle, be refined step-by-step toward an implementation with each refinement step formally checkable against the specification it refines.

**Temporal logic (LTL — Linear Temporal Logic, CTL — Computation Tree Logic)**: Formal notations specifically designed to express requirements about behavior *over time* — properties such as "an emergency-stop signal shall eventually result in a safe-stop state" (a liveness property) or "the system shall never enter states X and Y simultaneously" (a safety property) — expressed with mathematically precise operators (always, eventually, until, next) rather than the ambiguity-prone natural-language temporal phrases ("eventually," "immediately," "always") flagged as an ambiguity risk under Requirements Testability and Ambiguity Analysis. Temporal logic requirements are the typical input format for **model checking** tools, which can exhaustively verify (not merely test-sample) whether a formal design model satisfies a temporal-logic-expressed requirement across all reachable system states.

$$\Box(\text{emergency\_stop} \rightarrow \Diamond\, \text{safe\_state})$$

This LTL formula reads: "it is always the case ($\Box$) that if emergency_stop occurs, then eventually ($\Diamond$) safe_state is reached" — a precise, model-checkable formalization of a liveness requirement that natural language could express only with residual ambiguity about the meaning of "eventually" (within what time bound? guaranteed, or merely typical?), illustrating formal notation's specific value proposition: eliminating exactly the ambiguity class that natural-language temporal requirements are most prone to.

### Trade-offs: When Formal/Semi-Formal Notation Is Justified

**Key Points**

- **Authoring and review cost**: Formal notations require specialized training for both authors and reviewers (including, critically, the stakeholders who must validate that the formal specification actually reflects their operational need — a formal notation is only as good as its correspondence to real intent, and a mathematically precise but wrong specification is still wrong); this cost is generally justified only where the consequence of an undetected requirements ambiguity is severe, consistent with the rigor-allocation principle covered under Integrity Levels and Rigor Allocation.
- **Tool-supported analysis capability**: The primary payoff of formal notation is enabling exhaustive, automated analysis (model checking's ability to check a property across all reachable states, not merely sampled test cases) — a capability with no equivalent in natural-language requirements regardless of authoring discipline, since natural language cannot be exhaustively, automatically analyzed against a design model.
- **Stakeholder validation gap risk**: A significant, frequently under-discussed risk of formal notations is that domain stakeholders (as opposed to requirements engineers) often cannot directly read and validate formal specifications, creating a translation step (natural language elicitation → formal specification) where a translation error is itself an unverified, potentially ambiguity-reintroducing step — mitigated by maintaining a natural-language "shadow" version alongside the formal specification specifically for stakeholder validation purposes, with the two kept synchronized, though this synchronization is itself an ongoing maintenance burden.
- **Partial/selective formalization is common practice**: Rather than formalizing an entire requirement set, mature high-integrity programs frequently apply formal or semi-formal notation selectively — to the highest-criticality subset of requirements (safety functions, state-machine-governed control logic) while leaving lower-criticality requirements in disciplined structured natural language — directly mirroring the selective-rigor-allocation pattern discussed under Integrity Levels and Rigor Allocation, applied here specifically to notation choice rather than test coverage criteria.

### Formal/Semi-Formal Notation Relevance to Robotics

**Key Points**

- **State machine notation is disproportionately common in robotics requirements** specifically because robot control logic is frequently naturally state-based (operating modes, fault states, task phases) — the semi-formal state machine notation introduced above and previously discussed under design verification is, in practice, one of the most widely applied semi-formal notations in robotics requirements engineering, precisely because it matches the domain's natural behavioral structure closely.
- **Temporal logic and model checking for safety-relevant control logic**: Given the prevalence of timing- and sequencing-relevant safety requirements in robotics (e.g., "the system shall never simultaneously energize both the forward and reverse drive actuators"), formal temporal-logic specification combined with model checking is an increasingly applied technique for the highest-criticality subset of robotics control software, particularly where the underlying control logic is itself a finite or boundedly-parameterized state machine amenable to exhaustive model checking. [Inference] The specific prevalence of formal methods adoption varies considerably across robotics sub-industries and individual organizations' engineering maturity; this reflects general practice in high-integrity robotics development rather than a universally mandated technique.

### Example: Same Requirement Across the Formality Spectrum

**Natural language (unstructured)**: *"The robot should stop quickly if something gets in its way, unless it's told to keep going."*

**Structured natural language (EARS)**: *"While in autonomous navigation mode, when an obstacle is detected within 0.5m of the robot's path, the system shall transition to Stopped state within 200ms, unless an active operator-override command is present."*

**Semi-formal (decision table excerpt)**:

| Obstacle < 0.5m | Operator Override Active | Required State Transition |
| --- | --- | --- |
| Yes | No | → Stopped (within 200ms) |
| Yes | Yes | Remain in current state |
| No | (either) | Remain in current state |

**Formal (temporal logic)**:

$$\Box\big((\text{obstacle\_close} \land \lnot \text{override}) \rightarrow \Diamond_{\leq 200ms}\, \text{state} = \text{Stopped}\big)$$

**Progression analysis**: Each successive representation removes a specific ambiguity present in the prior form — the EARS version quantifies "quickly" (200ms) and "something gets in its way" (0.5m obstacle detection) and clarifies the override exception's precedence; the decision table makes the condition combinations exhaustively explicit and machine-checkable for completeness; the temporal logic formula makes the timing bound and the always/eventually relationship mathematically precise and model-checkable against a formal design model — illustrating that formality is not a binary choice but a spectrum, with each step trading authoring/review cost for a specific, targeted reduction in a specific ambiguity class.

### Related Topics

- Requirements Testability and Ambiguity Analysis
- Requirements Elicitation and Specification Quality
- Design-Phase Verification Activities — State Machine Verification
- Model Checking and Formal Verification Techniques
- SysML Requirement Diagrams and Model-Based Systems Engineering
- Integrity Levels and Rigor Allocation
- Requirements Traceability Matrices