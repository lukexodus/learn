## Fault Tree Analysis (FTA)


### Overview

Fault Tree Analysis (FTA) is a deductive, top-down safety and reliability analysis technique that begins with a specified undesired system-level event — the **top event** — and systematically decomposes it backward through intermediate causes into the combinations of lower-level component failures, human errors, or environmental conditions that could produce it, represented graphically as a tree of logic gates connecting basic events to the top event. Originally developed at Bell Labs in 1962 for Minuteman missile launch control system safety analysis and subsequently standardized (notably in IEC 61025), FTA is structurally the **inverse reasoning direction** of Failure Mode and Effects Analysis: where FMEA reasons inductively, bottom-up, from individual component failure modes to their system-level effects, FTA reasons deductively, top-down, from a specified hazardous system-level event back to the combinations of causes that could produce it. Within V&V, this complementary directionality makes FTA and FMEA a standard paired analysis approach, and FTA's explicit Boolean-logic structure gives it a direct formal connection to the SAT/SMT-based and model-checking techniques covered in the preceding chapter.

### Top-Down Deductive Structure

```mermaid
graph TD
    A["TOP EVENT:<br/>Robot collides with human operator"] --> B["OR Gate"]
    B --> C["AND Gate:<br/>Obstacle detection fails"]
    B --> D["AND Gate:<br/>Detection succeeds but response fails"]
    C --> E["Basic Event:<br/>Sensor hardware fault"]
    C --> F["Basic Event:<br/>Perception software misclassifies obstacle"]
    D --> G["Basic Event:<br/>Emergency stop command not issued in time"]
    D --> H["Basic Event:<br/>Actuator fails to execute stop command"]
```

**Key Points**

- The **top event** is a precisely defined, single undesired system-level occurrence (e.g., "robot collides with human operator," "unintended actuator motion during maintenance mode") — precision in top-event definition is critical, since an ambiguously stated top event produces an analysis that does not clearly map onto a specific, actionable hazard.
- The tree is constructed by repeatedly asking "what could directly cause this event?" at each level, connecting the causes to the event above via logic gates, and continuing this decomposition until reaching **basic events** — component-level failures, human errors, or external conditions that are not further decomposed, typically because they represent the level at which independent failure-rate data or elementary probability estimates are available.

### Logic Gates: The Formal Boolean Structure

FTA's defining formal characteristic is that intermediate events are connected to their causes via standard Boolean logic gates, giving the fault tree a direct, precise mathematical semantics — a structural connection to the Boolean satisfiability foundations covered under SAT and SMT Solving Foundations in the previous chapter.

- **AND gate**: The output event occurs only if *all* input events occur simultaneously — used where multiple independent failures or conditions must jointly hold to produce the higher-level event (e.g., "detection succeeds but response fails" requires both that detection worked correctly *and* the response mechanism separately failed).
- **OR gate**: The output event occurs if *any* input event occurs — used where multiple independent causal pathways each individually suffice to produce the higher-level event (e.g., the top event in the diagram above occurs via *either* the detection-failure pathway *or* the response-failure pathway).
- **Voting/K-out-of-N gate**: The output event occurs if at least $k$ of $N$ input events occur — used to model redundant systems where a specified minimum number of redundant channels must fail before the higher-level event occurs (e.g., "at least 2 of 3 redundant sensors report a false reading").
- **Inhibit gate**: A conditional variant of AND, where the output occurs only if the input event occurs *and* an additional specified conditioning event or state also holds — used to represent failures that are only hazardous under specific circumstances.

**Key Points**

- This gate structure means a fault tree is, formally, a Boolean expression over the basic events — the top event's occurrence condition can be written out algebraically as a Boolean formula combining basic events via AND/OR, directly analogous to the CNF/Boolean-formula representations underlying SAT solving covered under SAT and SMT Solving Foundations, and this formal equivalence is precisely what enables the quantitative and qualitative analysis techniques described next.

### Qualitative Analysis: Minimal Cut Sets

A **cut set** is a combination of basic events whose simultaneous occurrence is sufficient to cause the top event. A **minimal cut set (MCS)** is a cut set that contains no smaller subset that is itself already sufficient — removing any single basic event from a minimal cut set means the remaining events are no longer sufficient to cause the top event on their own.

**Key Points**

- Minimal cut set analysis is the qualitative core of FTA: it identifies every distinct combination of basic-event failures that could independently trigger the top event, directly revealing the system's failure-pathway structure — a top event reachable via a minimal cut set of size 1 (a **single-point failure**) represents a substantially more concerning risk than one only reachable via minimal cut sets requiring multiple simultaneous independent failures, since single-point failures require no coincident failure combination at all.
- Computing minimal cut sets from a fault tree's Boolean structure is, formally, closely related to converting a Boolean formula to disjunctive normal form and then minimizing redundant terms — for large, complex trees this computation itself can become combinatorially expensive, directly analogous to the SAT-solving complexity concerns discussed under SAT and SMT Solving Foundations, and industrial FTA tools apply algorithmic techniques (including, in some implementations, BDD-based representations directly analogous to the symbolic model checking techniques covered under Model Checking Tools) to manage this computational cost at scale.
- Identifying single-point failures (minimal cut sets of size 1) via this analysis is a direct, structured way of surfacing exactly the kind of "highest-severity, least-redundancy" risk that FMEA's severity rating aims to capture from the opposite analytical direction — making single-point-failure identification a natural cross-check between the two techniques.

### Quantitative Analysis: Top Event Probability

Where basic-event failure probabilities are known (from historical reliability data, physics-of-failure models, or vendor-supplied component reliability figures), FTA can compute the **probability of the top event** by propagating basic-event probabilities up through the gate structure.

For an OR gate with independent input events of probability $p_1, p_2, \ldots, p_n$:

$$P(\text{OR output}) = 1 - \prod_{i=1}^{n}(1 - p_i)$$

For an AND gate with independent input events:

$$P(\text{AND output}) = \prod_{i=1}^{n} p_i$$

**Example**: Using the diagram's structure with illustrative basic-event probabilities — sensor hardware fault $p=0.001$, perception misclassification $p=0.005$ (AND gate for "detection fails," treating these as the events whose *absence* would prevent detection failure, so detection failure requires the AND of both underlying issues in this simplified illustration) — combined with the "response fails" branch (stop command not issued $p=0.002$, actuator fails $p=0.0015$, similarly AND-combined), the OR-combined top event probability can be computed directly via the formulas above.

**Key Points**

- This quantitative propagation assumes basic events are **statistically independent** — a critical and frequently scrutinized assumption, since **common cause failures** (a single underlying condition, such as a power supply fault or a shared software defect, simultaneously affecting multiple nominally independent components) violate this independence assumption and can cause naive quantitative FTA to substantially *underestimate* top-event probability if not explicitly modeled.
- **Common cause failure (CCF) analysis** extends basic FTA specifically to address this: shared underlying causes are modeled as additional explicit basic events feeding into multiple branches of the tree (rather than being implicitly assumed independent), or via dedicated CCF quantification models (such as the beta-factor method) that adjust computed probabilities to account for the non-independence — this is a standard, expected extension in rigorous safety-critical FTA rather than an optional refinement, since undetected common-cause dependencies are a frequently cited root cause of real-world safety incidents that naive independent-event fault trees would have systematically underestimated.

### FTA vs. FMEA: Complementary Directionality

| Aspect | FTA | FMEA |
| --- | --- | --- |
| Reasoning direction | Top-down, deductive (event → causes) | Bottom-up, inductive (component → effects) |
| Starting point | A specified undesired top event | Individual component failure modes |
| Output | Minimal cut sets, top-event probability | Ranked failure modes (RPN/Action Priority) |
| Best suited for | Analyzing specific, known hazardous scenarios in depth | Systematically surveying all component-level failure modes |
| Formal structure | Explicit Boolean logic gate tree | Tabular, per-failure-mode scoring |
| Common cause sensitivity | Requires explicit CCF modeling to avoid underestimation | Less directly exposed to CCF, since analysis is per-component |

**Key Points**

- FTA and FMEA are standardly used together as complementary cross-checks: FMEA's systematic bottom-up survey can surface candidate top events (high-severity failure modes worth deeper top-down FTA investigation), while FTA's top-down decomposition of a specific hazardous scenario can reveal combinations of contributing failures that a component-by-component FMEA survey, considered independently per component, might not directly connect.
- This pairing directly parallels the FMEA-to-formal-methods connection established under Failure Mode and Effects Analysis: just as FMEA's severity/occurrence ratings help prioritize which components merit heavyweight formal verification investment, FTA's minimal cut set analysis — particularly identified single-point failures — provides an equally direct, structured prioritization signal for where formal verification or design-redundancy investment is most needed.

### FTA's Formal Connection to Boolean and SAT-Based Verification

**Key Points**

- Because a fault tree's top-event condition is formally a Boolean expression over basic events (as noted above), the minimal cut set computation problem can, for complex trees, be encoded and solved using the same SAT/SMT solving techniques covered under SAT and SMT Solving Foundations in the previous chapter — asking "does a satisfying assignment of basic events exist that makes the top event true, using at most $k$ simultaneous basic-event failures" is directly analogous to a bounded-cardinality SAT query, illustrating a concrete cross-chapter connection between this reliability-analysis technique and the formal verification machinery covered earlier.
- [Inference] Some modern industrial FTA tooling reportedly leverages BDD-based (Binary Decision Diagram) representations for minimal cut set computation on large trees, directly analogous to the BDD-based symbolic model checking techniques covered under Model Checking Tools and Principles of Model Checking — both exploit the same underlying insight that compact symbolic representation of Boolean structure can avoid the combinatorial explosion of naive enumeration, though the specific algorithmic implementation details vary by tool vendor and are not uniformly documented across the FTA tooling landscape.

### FTA in Robotics and Safety-Critical Software Development

- **Collision and safety-hazard top events**: The worked diagram above (robot-human collision) is directly representative of the kind of top event FTA is applied to in robotics safety analysis — systematically decomposing a specific, named hazardous scenario (rather than surveying all possible component failures generically, as FMEA does) into the precise combination of sensing, decision, and actuation failures that could produce it.
- **Integration with safety-critical standards**: FTA is explicitly referenced within the safety assessment processes underlying the standards discussed under Formal Methods in Safety-Critical Standards — including ARP4761 (the aerospace safety assessment process referenced alongside DO-178C) and ISO 26262's hazard analysis requirements — as a standard technique for demonstrating that identified top-level hazards have been adequately decomposed and that mitigations address the actual minimal cut sets identified, not merely a generic risk assessment.
- **Single-point-failure identification driving redundancy design**: FTA's minimal-cut-set-of-size-1 identification directly informs robotic system redundancy architecture decisions (e.g., "sensor hardware fault" being a single-point failure in the worked example above would motivate adding redundant sensing, converting that branch from a size-1 to a size-2-or-greater minimal cut set) — connecting FTA's output directly to concrete design mitigation decisions rather than remaining a purely analytical exercise.

### Common Pitfalls

- Omitting common cause failure analysis and treating all basic events as statistically independent by default, risking substantial underestimation of top-event probability when shared underlying causes (power supply faults, shared software defects, environmental conditions) actually couple nominally independent branches
- Defining the top event too vaguely or too broadly, producing a tree that does not cleanly decompose into precise, actionable minimal cut sets and makes the resulting analysis difficult to translate into specific design mitigations
- Treating FTA and FMEA as redundant alternatives rather than complementary techniques, missing the cross-validation value of using FMEA's bottom-up survey to identify top events worth deeper FTA investigation, and vice versa
- Relying on quantitative top-event probability figures derived from uncertain or extrapolated basic-event probability estimates without appropriately communicating that uncertainty, potentially creating false confidence in a precise-seeming probability number that rests on much less precise underlying data

### Related Topics

- Failure Mode and Effects Analysis (FMEA)
- Hazard Analysis and Risk Assessment (HARA)
- SAT and SMT Solving Foundations
- Formal Methods in Safety-Critical Standards
- Model Checking Tools (SPIN, NuSMV, UPPAAL)
- Common Cause Failure Analysis and Redundancy Design