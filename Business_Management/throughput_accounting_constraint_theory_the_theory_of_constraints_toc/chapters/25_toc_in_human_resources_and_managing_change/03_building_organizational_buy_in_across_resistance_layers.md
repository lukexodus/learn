## Building Organizational Buy-In Across Resistance Layers

### Background Refresher

Eliyahu Goldratt's **Layers of Resistance** (sometimes called the "Six Layers of Buy-In" or the "Levels of Resistance to Change") is a structured framework describing the sequence of objections a person or organization typically raises when confronted with a proposed change, derived from the same Thinking Processes tradition as the Current Reality Tree and Evaporating Cloud introduced in *It's Not Luck*. The framework's central premise is that resistance is not a single monolithic obstacle but a predictable sequence of distinct concerns, each of which must be addressed on its own terms before the person will genuinely move to the next layer — attempting to answer a later-layer objection while an earlier layer remains unresolved typically fails to produce real buy-in, even if the person nominally agrees to proceed.

### Key Points

- The layers are addressed **sequentially**, in the order a person naturally raises them, and skipping ahead (for example, presenting a detailed implementation plan to someone who has not yet agreed there is a real problem) is one of the most common reasons change initiatives fail to gain genuine commitment.
- Each layer requires a different type of evidence or reasoning to resolve — logical proof of a problem's existence for early layers, versus practical demonstration of feasibility and safety for later layers — meaning the same argument that resolves one layer will not resolve another.
- Genuine buy-in requires the person to reach each layer's resolution through their **own** reasoning where possible (consistent with the Socratic teaching method modeled throughout the Goldratt business-novel tradition), since a person who is simply told the answer at each layer is more likely to raise the same objection again later, having never internalized the underlying logic.

### The Layers of Resistance, In Sequence

**1. Disagreement on the problem**

The person does not yet accept that the undesirable effects being discussed constitute a real, significant problem, or does not agree on what the problem actually is. Attempting to propose a solution before resolving this layer typically produces disengagement, since the person sees no reason to change something they do not believe is broken.

*Resolution approach*: Present the Current Reality Tree logic connecting observed undesirable effects back to a shared root cause, ideally letting the person help construct or verify the causal chain themselves rather than presenting it as a finished conclusion.

**2. Disagreement on the direction of the solution**

The person may now accept there is a real problem, but disagrees with the general direction proposed to solve it (e.g., agreeing that lead times are too long, but believing the solution is hiring more staff rather than reducing batch sizes).

*Resolution approach*: Use Evaporating Cloud-style analysis to surface the underlying assumptions behind the disagreement, looking for the injection that satisfies both parties' underlying needs rather than arguing for one direction over the other on authority alone.

**3. Disagreement that the solution will produce the full desired effect ("Yes, but...")**

The person now agrees with the general direction, but doubts it will fully solve the problem or worries it introduces new negative side effects.

*Resolution approach*: Walk through a Future Reality Tree, logically tracing the proposed solution (injection) forward to its consequences, explicitly checking for and addressing any "negative branches" the person raises before they escalate to distrust of the whole plan.

**4. There are risks or downsides in implementing the solution**

The person accepts the solution will work in principle, but is concerned about specific negative side effects that implementation might introduce, distinct from doubting the core logic.

*Resolution approach*: Identify each specific risk as a "negative branch" off the Future Reality Tree and develop a targeted "trimming" injection addressing that specific risk, rather than a general reassurance.

**5. There are obstacles that will prevent implementation**

The person now agrees the plan is sound and the risks are manageable, but believes there are practical obstacles (resource availability, organizational politics, timing) that will prevent it from actually being executed.

*Resolution approach*: Use a **Prerequisite Tree**, which maps each anticipated obstacle to a specific intermediate objective that overcomes it, sequencing these intermediate objectives into an actionable path.

**6. Unverbalized fear**

Even after all prior layers are logically resolved, a residual, often unstated personal or emotional resistance can remain — commonly rooted in fear of personal loss (status, job security, competence being questioned) rather than any remaining logical objection to the plan itself.

*Resolution approach*: This layer generally cannot be resolved through further logical argumentation, since it is not fundamentally a logical objection; it requires direct, honest conversation, reassurance, and sometimes structural changes (role clarity, incentive alignment) addressing the specific personal concern.

### Diagram: The Layers of Resistance Sequence (svg_diagram)

```mermaid
flowchart TD
    A["Layer 1: Disagreement<br/>on the problem (svg_diagram)"] --> B["Layer 2: Disagreement on<br/>direction of solution"]
    B --> C["Layer 3: Doubt solution produces<br/>full desired effect ('Yes, but...')"]
    C --> D["Layer 4: Perceived risks<br/>or downsides in the solution"]
    D --> E["Layer 5: Obstacles preventing<br/>implementation"]
    E --> F["Layer 6: Unverbalized<br/>personal fear"]
    F --> G["Genuine buy-in achieved"]
```

### Matching Thinking Processes Tools to Each Layer

| Layer | Nature of Resistance | Corresponding Thinking Processes Tool |
| --- | --- | --- |
| 1: Problem disagreement | Logical — does the problem exist? | Current Reality Tree |
| 2: Direction disagreement | Logical — is this the right general approach? | Evaporating Cloud |
| 3: "Yes, but" (full effect doubt) | Logical — will it actually work as intended? | Future Reality Tree |
| 4: Risk/downside concerns | Logical — what new problems does this create? | Future Reality Tree negative-branch trimming |
| 5: Implementation obstacles | Practical — can this actually be executed? | Prerequisite Tree |
| 6: Unverbalized fear | Emotional/personal — not resolvable by logic alone | Direct conversation, reassurance, incentive/role redesign |

### Example: Introducing Drum-Buffer-Rope Scheduling to a Skeptical Plant Team

A plant manager wants to introduce Drum-Buffer-Rope scheduling, replacing the team's traditional practice of running every machine at maximum local utilization.

- **Layer 1**: Floor supervisors initially do not accept that "keeping every machine busy" is actually a problem — it is stated as a company objective. Resolution requires walking through the mismatch between high local utilization and poor on-time delivery performance using actual delivery data, letting supervisors connect the undesirable effect (late shipments) back to excess non-constraint production tying up material ahead of the real bottleneck.
- **Layer 2**: Once supervisors accept there is a real problem, some propose "hire more people" as the solution direction, rather than the manager's proposed direction of subordinating non-constraint schedules to the bottleneck's pace. An Evaporating Cloud analysis surfaces that both proposals share the underlying need "meet delivery dates reliably," and that subordinating schedules can meet this need without the added headcount cost.
- **Layer 3**: Supervisors ask whether slowing down non-constraint machines will actually improve delivery performance, or just create idle-looking workstations that look bad on inspection. A Future Reality Tree traces the logic: reduced non-constraint WIP reduces queue time ahead of the bottleneck, which reduces total cycle time, which improves on-time delivery — addressing the doubt directly.
- **Layer 4**: A supervisor raises the specific risk that idle non-constraint machines will be flagged by upper management's existing utilization-variance reports as a performance problem. This is trimmed by proactively adjusting the reporting metrics used for those specific machines before rollout.
- **Layer 5**: An obstacle is raised that the current scheduling software cannot easily represent buffer-based priorities. A Prerequisite Tree sequences a manual buffer-tracking spreadsheet as an interim step, ahead of a longer-term software configuration change.
- **Layer 6**: A senior supervisor's quieter resistance turns out to be rooted in a fear that reduced local-utilization emphasis will make his historically strong utilization-variance track record look worse by comparison to peers — resolved only through a direct conversation and an adjustment to how his performance is evaluated going forward, not through any further logical argument. [Inference: this scenario illustrates the general framework's application; the specific objections, sequence, and resolution details in any real rollout would depend on the actual people and organizational context involved.]

### Common Pitfalls in Applying the Layers of Resistance

- **Jumping to implementation planning before Layer 1 is resolved**: Presenting a detailed rollout schedule to a team that has not yet agreed a problem exists typically produces surface-level compliance without genuine commitment, and the unresolved Layer 1 objection frequently resurfaces later as passive resistance during execution.
- **Treating Layer 6 as solvable through more data or logic**: Continuing to present additional analysis or evidence to someone whose true resistance is an unverbalized personal fear will not resolve it, and can even increase frustration on both sides, since the stated objections at that point are frequently not the real objection.
- **Assuming one resolved layer generalizes across all stakeholders**: Different individuals or groups within the same change initiative may be at different layers simultaneously; treating the whole organization as uniformly at, say, Layer 3 when some individuals remain unconvinced at Layer 1 can cause a change program to stall unexpectedly among a subset of stakeholders even after apparent broad agreement.

### Related Topics

- Current Reality Tree, Evaporating Cloud, and Future Reality Tree construction methods within the Thinking Processes suite
- Prerequisite Tree and Transition Tree as implementation-sequencing tools
- It's Not Luck and the Development of Viable Vision Thinking, as the originating context for the Thinking Processes suite
- Designing incentive and bonus structures aligned with system-wide Throughput, relevant to resolving Layer 6-style fear rooted in existing metrics
- Identifying skill and people constraints, as a related organizational-change diagnostic process