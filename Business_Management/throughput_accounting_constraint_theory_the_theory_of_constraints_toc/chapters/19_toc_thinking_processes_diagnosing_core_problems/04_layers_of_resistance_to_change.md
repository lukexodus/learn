## Layers of Resistance to Change


### Overview

The **Layers of Resistance** (also called the **Six Layers of Resistance**, or in some formulations extended to a **Buy-In Process**) is a framework within the Theory of Constraints Thinking Processes describing the sequence of objections a person or organization raises, often unconsciously and in order, when presented with a proposed change. The framework's premise is that resistance is not a single obstacle to overcome but a series of distinct concerns, each of which must be addressed before the next becomes visible — attempting to answer a later-layer concern before an earlier one is resolved typically fails, because the listener has not yet accepted the premise the later answer depends on.

This framework is directly operational: it is used to sequence how a solution derived from the Thinking Processes (via a Current Reality Tree, Evaporating Cloud, and Future Reality Tree) is *presented and negotiated* with stakeholders, rather than being a standalone diagnostic tool for the problem itself.

### Key Points

- **Resistance is layered, not monolithic.** People do not resist a change for one reason; they pass through a sequence of concerns, and each layer must be satisfied before genuine agreement can be reached.
- **Order matters.** Presenting a solution's benefits (a later layer) before the audience agrees the problem is real and significant (an earlier layer) generates resistance that looks like disagreement with the solution but is actually unresolved disagreement with an earlier layer.
- **Each layer maps to a Thinking Process tool** used to construct the case being presented, so the layers also function as a checklist for what analytical work must exist before a change is proposed.
- **The framework anticipates objections as legitimate, not as obstruction.** TOC treats resistance as rational and informative — it signals which logical layer is not yet solid, not that the audience is being difficult.

### The Six Layers of Resistance

#### Layer 1: Disagreement on the Problem

**Underlying question**: "Is there really a problem here?"

The audience does not yet believe there is a significant problem to be solved. If people close to the system do not agree a UDE (Undesirable Effect) is real, serious, and worth solving, no proposed solution will be seriously considered, regardless of its quality. Presenting a problem statement backed by a Current Reality Tree is the direct countermeasure — showing the causal chain from the audience's own stated UDEs to the identified core problem.

#### Layer 2: Disagreement on the Direction of the Solution

**Underlying question**: "Even if there's a problem, is this the right direction to solve it?"

Once the problem is accepted as real, the audience may disagree with the general direction proposed (e.g., "reduce batch sizes" or "change the incentive structure") even before seeing the specifics. This layer is addressed by presenting the core conflict (via an Evaporating Cloud) and the challenged assumption that the direction is built on, so the audience can evaluate the logic of the direction rather than reacting to an unexplained directive.

#### Layer 3: Disagreement that the Solution Will Fully Solve the Problem

**Underlying question**: "Even if the direction is right, will this specific solution actually work?"

The audience may accept the general direction but doubt the specific injection (proposed solution) achieves the stated goal. A Future Reality Tree, tracing the causal chain from the proposed injection through to the elimination of the original UDEs, is the countermeasure — it makes the claim of sufficiency explicit and checkable.

#### Layer 4: Fear that the Solution Will Introduce New Negative Consequences

**Underlying question**: "Even if it solves the problem, what new problems will it create?"

This is one of the most common and most legitimate layers of resistance, and TOC treats it as a valid technical objection rather than mere reluctance. The countermeasure is the **Negative Branch Reservation (NBR)**: for each raised concern, a logic branch is built connecting the injection to the feared negative outcome, and the branch is "trimmed" — either by showing the fear does not logically follow, or by adding a supplementary injection that prevents the negative branch from materializing.

#### Layer 5: Disagreement That Obstacles Can Be Overcome

**Underlying question**: "Even if the solution and its side effects are handled, can we actually implement this given real-world obstacles?"

Here the audience accepts the solution conceptually but doubts its practical feasibility given known implementation obstacles (resources, skills, timing, dependencies). The countermeasure is a **Prerequisite Tree**, which identifies each obstacle explicitly and defines the intermediate objective that overcomes it, sequencing obstacles rather than treating them as blanket reasons for rejection.

#### Layer 6: Unverbalized Fear (Resistance Not Yet Articulated)

**Underlying question**: often never explicitly asked; manifests as vague reluctance, delay, or passive non-cooperation despite apparent agreement at every prior layer.

This final layer represents concerns the person has not consciously articulated or is unwilling to state directly — often personal or emotional (fear of loss of status, fear of being blamed if it fails, fear of increased personal workload or exposure). Because it is unverbalized, it cannot be countered with a logic tree directly; it typically requires direct conversation, trust-building, and sometimes a **Transition Tree** that makes the personal implementation path (including the person's own role and safeguards) concrete and visible. [Inference: this sixth layer is less formally codified with a single named TOC tool than Layers 1-5, and different TOC practitioners describe its resolution somewhat differently — some fold it into extended buy-in or "layer of resistance" discussions rather than treating it as a distinct analytical deliverable.]

### Illustrative Diagram: Layers and Corresponding Thinking Process Tools

```mermaid
flowchart TD
    L1[Layer 1: Disagree on<br/>the Problem] -->|Resolved by| T1[Current Reality Tree]
    L2[Layer 2: Disagree on<br/>Direction of Solution] -->|Resolved by| T2[Evaporating Cloud /<br/>Conflict Resolution Diagram]
    L3[Layer 3: Doubt Solution<br/>Fully Solves Problem] -->|Resolved by| T3[Future Reality Tree]
    L4[Layer 4: Fear of New<br/>Negative Consequences] -->|Resolved by| T4[Negative Branch<br/>Reservation]
    L5[Layer 5: Doubt Obstacles<br/>Can Be Overcome] -->|Resolved by| T5[Prerequisite Tree]
    L6[Layer 6: Unverbalized<br/>Fear] -->|Resolved by| T6[Transition Tree /<br/>Direct Dialogue]

    L1 --> L2 --> L3 --> L4 --> L5 --> L6
    style L6 fill:#f96,stroke:#333
```

### Diagnostic Application: Reading Resistance in Practice

A practical use of the framework is diagnostic: when a stakeholder objects to a proposed change, the objection's content indicates which layer is actually active, even if the stated objection is phrased differently.

| Stated objection | Likely actual layer |
| --- | --- |
| "I don't see why this is a priority right now." | Layer 1 — problem not yet accepted as significant |
| "I'm not sure attacking it this way makes sense." | Layer 2 — direction disputed |
| "That sounds nice, but I don't think it goes far enough." | Layer 3 — sufficiency doubted |
| "What happens to [X] if we do this?" | Layer 4 — feared side effect |
| "We tried something like this before and it stalled because of [Y]." | Layer 5 — implementation obstacle |
| Verbal agreement but consistent delay, non-engagement, or passive non-compliance | Layer 6 — unverbalized fear |

A common implementation mistake is responding to a Layer 4 or Layer 5 objection with more Layer 1 or Layer 2 material (re-explaining why the problem matters), which does not address the actual concern and can be perceived as dismissive.

### Example: Applying the Layers in a Change Initiative

**Scenario**: A plant manager proposes moving from local efficiency metrics to Throughput-based scheduling (Drum-Buffer-Rope), addressed to department supervisors.

1. **Layer 1**: Supervisors are shown a Current Reality Tree connecting chronic overtime, expediting, and late deliveries to the uniform-efficiency-metric root cause; they agree these UDEs are real and costly.
2. **Layer 2**: An Evaporating Cloud is presented showing the conflict between "protect local efficiency" and "protect flow," with the challenged assumption that all resources must be measured identically; supervisors accept that a differentiated approach (constraint vs. non-constraint) is the right direction.
3. **Layer 3**: A Future Reality Tree shows how Drum-Buffer-Rope scheduling, subordinating non-constraints to the constraint's drum beat, is projected to eliminate the specific UDEs listed; supervisors confirm the logic addresses their stated problems.
4. **Layer 4**: A supervisor raises: "If non-constraint machines run below 100% utilization on purpose, won't that look bad in our reports and won't we get blamed?" A Negative Branch Reservation is built, and the injection is supplemented with a change to the reporting metric itself (removing standalone utilization reporting for non-constraints), trimming the branch.
5. **Layer 5**: Supervisors note that buffer sizes and the constraint schedule require a new information system; a Prerequisite Tree sequences the software rollout, training, and pilot period as intermediate objectives.
6. **Layer 6**: Despite agreement at every prior stage, one supervisor remains quietly disengaged; a direct conversation reveals an unverbalized fear of being personally blamed if the pilot period shows short-term disruption — addressed through an explicit safeguard (a defined pilot evaluation window with agreed success criteria) rather than a logic tree.

### Common Pitfalls

- **Skipping layers to save time**: presenting the Future Reality Tree (Layer 3 material) to an audience that has not yet accepted the problem (Layer 1) typically produces resistance that looks irrational but is simply premature.
- **Treating Layer 4 objections as obstruction**: fear of negative side effects is often the most technically valid objection in the sequence and should be treated as a design input, not a morale problem.
- **Assuming silence or verbal agreement means all layers are cleared**: Layer 6 specifically describes agreement at the verbal level, coexisting with unresolved resistance that only surfaces as implementation stalls.

### Next Steps

- Evaporating Cloud (Conflict Resolution Diagram): construction and assumption-surfacing technique
- Future Reality Tree: validating sufficiency and building negative branch checks
- Negative Branch Reservation: trimming techniques and worked examples
- Prerequisite Tree and Transition Tree for implementation sequencing
- Categories of Legitimate Reservation as the shared logic standard across all Thinking Process tools
- Facilitation techniques for surfacing Layer 6 (unverbalized) resistance