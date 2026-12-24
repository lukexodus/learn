## Building a Prerequisite Tree to Surface Obstacles

### Overview

The Prerequisite Tree (PRT) is the Thinking Process tool that addresses the third fundamental TOC change question — **"How to cause the change?"** — by systematically identifying every obstacle standing between the current state and full implementation of a validated injection, and sequencing the **intermediate objectives** needed to overcome each obstacle in a logically ordered path. Where the Current Reality Tree diagnoses the core problem and the Evaporating Cloud (supported by the Future Reality Tree and Negative Branch Reservation) validates an injection as the right direction for change, the Prerequisite Tree is the practical implementation-planning tool that converts an approved injection into an executable sequence of achievable steps.

The PRT's distinguishing feature is that it does not begin by asking how to succeed — it begins by deliberately asking what will get in the way, treating obstacle identification as the primary analytical act rather than an afterthought to be handled reactively once implementation is already underway.

### Position in the Thinking Process Sequence

$$\text{Injection (validated via Evaporating Cloud, FRT, NBR)} \;\rightarrow\; \text{Prerequisite Tree (sequence implementation)} \;\rightarrow\; \text{Transition Tree (detailed action steps)}$$

**Key Points**

- The PRT assumes the injection itself has already been validated as logically sound and free of unresolved negative branches; its job is not to re-examine whether the injection is a good idea, but to determine the practical path to achieving it.
- This tool is especially valuable for injections that appear daunting or "impossible" at first glance — large organizational changes, capital investments, or shifts requiring significant behavioral or policy change — because it breaks an overwhelming objective into a series of individually achievable intermediate objectives.
- The PRT complements, but is distinct from, the more granular **Transition Tree**, which specifies the detailed, step-by-step actions needed to achieve each individual intermediate objective once the PRT has established the overall sequence.

### The Core Logic: Obstacles Produce Intermediate Objectives

The PRT's foundational technique is a deliberately structured brainstorming and logic-verification process: for the overarching injection (the final goal of the tree), stakeholders list every **obstacle** that could prevent it from being achieved, and for each obstacle, they formulate a corresponding **Intermediate Objective (IO)** — a specific, achievable condition that, if reached, overcomes that particular obstacle.

$$\text{Obstacle} \;\longrightarrow\; \text{Intermediate Objective that overcomes it}$$

**Key Points**

- Every genuine obstacle should produce at least one corresponding Intermediate Objective; if an obstacle cannot be matched with any conceivable IO, this may indicate the obstacle needs to be broken down further into smaller, more specific components, each of which can be addressed individually.
- Obstacles are not filtered out or minimized during this stage — the deliberate discipline of the PRT is to surface *every* plausible obstacle, including ones that might seem embarrassing, politically sensitive, or difficult to voice, since an obstacle left unsurfaced does not disappear; it simply resurfaces unexpectedly during implementation.
- IOs are stated as conditions or states to be achieved, not as specific action steps — "the maintenance team is trained in the new changeover procedure" is an IO, while "schedule and deliver three training sessions" is closer to the level of detail found in the subsequent Transition Tree.

### Step-by-Step Construction Process

```mermaid
flowchart TD
    A[Start with the validated injection as the overarching goal] --> B[Brainstorm: what obstacles could prevent achieving this goal?]
    B --> C[List every plausible obstacle, without filtering for difficulty or sensitivity]
    C --> D[For each obstacle, formulate a corresponding Intermediate Objective that overcomes it]
    D --> E{Can this obstacle be matched to an achievable IO?}
    E -->|No, obstacle too large or vague| F[Break the obstacle into smaller sub-obstacles]
    F --> D
    E -->|Yes| G[Add the IO to the tree]
    G --> H[Identify sequencing: does achieving this IO depend on first achieving another IO?]
    H --> I[Arrange IOs in logical dependency order from current reality toward the goal]
    I --> J{All identified obstacles addressed with a sequenced IO?}
    J -->|No| B
    J -->|Yes| K[Complete Prerequisite Tree: sequenced path from current reality to injection]
```

**Key Points**

- Obstacle brainstorming typically works best as a group facilitation exercise involving people who will actually be responsible for implementation, since they are often best positioned to identify realistic obstacles that a purely top-down planning exercise might overlook.
- Some IOs have clear dependency relationships with others — achieving one IO may be a genuine prerequisite for attempting a second IO — and these dependencies must be explicitly identified and used to establish the tree's sequencing, rather than assuming all IOs can be pursued simultaneously or in arbitrary order.
- The completed tree visually traces a path from the organization's current reality, through a logically ordered series of IOs, arriving finally at the fully implemented injection — providing a project-planning-like structure but one derived from systematic obstacle analysis rather than conventional task decomposition.

### Tree Structure and Notation

```mermaid
flowchart BT
    CR["Current Reality"] --> IO1["IO 1: overcomes Obstacle A"]
    CR --> IO2["IO 2: overcomes Obstacle B"]
    IO1 --> IO3["IO 3: overcomes Obstacle C (requires IO 1 first)"]
    IO2 --> IO3
    IO3 --> IO4["IO 4: overcomes Obstacle D"]
    IO4 --> GOAL["Injection Fully Implemented"]
```

**Key Points**

- Unlike the Current Reality Tree's strict sufficiency-based "if...then" logic or the Evaporating Cloud's necessity-based "in order to...I must" logic, the Prerequisite Tree uses a related but implementation-focused necessity framing: "in order to achieve [the goal or a later IO], I must first achieve [this IO], because [obstacle] stands in the way."
- The tree's branching structure reflects genuine dependency, not merely convenient grouping; two IOs shown as parallel, independent branches indicates they can be pursued concurrently, while a sequential arrangement indicates one must be substantially achieved before the next becomes attainable.
- A completed PRT often reveals that several IOs can, in fact, be pursued in parallel rather than strictly sequentially, which is valuable project-planning information that a simple obstacle list, without the tree's explicit dependency mapping, would not surface as clearly.

### Worked Example

Continuing the manufacturing scenario where the validated injection is "implement Single-Minute Exchange of Die (SMED) changeover reduction, combined with higher-durability tooling and a revised maintenance schedule."

**Obstacles surfaced through brainstorming:**

- The maintenance team currently lacks training in SMED methodology.
- Capital budget has not been allocated for higher-durability tooling.
- Production scheduling currently has no mechanism for the smaller, more frequent batch sizes SMED would enable.
- Some production supervisors are skeptical that changeover time can genuinely be reduced without new equipment.

**Corresponding Intermediate Objectives:**

- IO 1: The maintenance team completes SMED methodology training.
- IO 2: Capital budget for higher-durability tooling is approved and allocated.
- IO 3: Production scheduling software or procedures are updated to support smaller, more frequent batch releases.
- IO 4: A pilot changeover-reduction demonstration is conducted and its results are shared with skeptical supervisors.

**Sequencing logic:** IO 4 (the pilot demonstration) is identified as a genuine prerequisite for IO 2 (capital budget approval), since supervisors and budget decision-makers are more likely to approve tooling investment after seeing a successful pilot result rather than being asked to approve funding purely on projected estimates. IO 1 (training) can proceed in parallel with the pilot preparation, since training does not depend on the pilot's outcome. IO 3 (scheduling system updates) is identified as dependent on IO 1, since the scheduling changes are best designed in consultation with a maintenance team that already understands the new changeover procedure.

```mermaid
flowchart BT
    CR[Current Reality: standard changeover process] --> IO1[IO 1: Maintenance team trained in SMED]
    CR --> IO4[IO 4: Pilot changeover demonstration conducted]
    IO1 --> IO3[IO 3: Scheduling updated for smaller batches]
    IO4 --> IO2[IO 2: Capital budget approved for tooling]
    IO2 --> GOAL[Injection: SMED + durable tooling + revised maintenance fully implemented]
    IO3 --> GOAL
```

### Why Surfacing Obstacles Deliberately Matters

**Key Points**

- Conventional implementation planning often proceeds directly from a decided-upon solution to a task list, implicitly assuming obstacles will be handled reactively as they arise; the PRT inverts this by making obstacle identification the explicit starting point of the planning process itself.
- Deliberately surfacing politically sensitive or uncomfortable obstacles — such as stakeholder skepticism, resistance to change, or unclear ownership — during a structured PRT session is often more productive than allowing these obstacles to surface informally and disruptively partway through implementation.
- [Inference] Because the PRT explicitly names each obstacle and pairs it with a corresponding IO, the resulting plan tends to build stronger stakeholder buy-in than a task list alone, since participants can see that the specific concerns they raised were directly incorporated into the sequenced plan rather than dismissed or left unaddressed.

### Relationship to the Transition Tree

**Key Points**

- Once the Prerequisite Tree establishes the sequenced set of Intermediate Objectives, the **Transition Tree** takes each IO and specifies the detailed, granular action steps required to achieve it, along with the specific effects each action is expected to produce — essentially applying Current Reality Tree-style sufficiency logic at a much finer level of implementation detail.
- The PRT answers "what stands in the way, and in what order must we clear it?" while the Transition Tree answers "exactly what actions, in what detail, will achieve each of these cleared obstacles?" — the two tools operate at different levels of granularity within the same overall implementation planning sequence.

### Common Pitfalls

- **Filtering out uncomfortable or politically sensitive obstacles during brainstorming:** Suppressing obstacles that are inconvenient to name does not make them disappear; it typically causes them to surface unexpectedly and disruptively later, when they are harder to address proactively.
- **Stating Intermediate Objectives as action steps rather than achieved conditions:** IOs phrased at the level of specific tasks blur the distinction between the PRT and the subsequent Transition Tree, and can obscure the tree's dependency logic, which is easier to establish when IOs are framed as states or conditions.
- **Assuming all Intermediate Objectives can proceed in parallel:** Failing to explicitly identify genuine dependency relationships between IOs can result in an implementation plan that attempts to pursue dependent steps out of order, leading to wasted effort or premature action.
- **Treating obstacle brainstorming as a one-person exercise:** Obstacles are often best surfaced by the people who will actually be responsible for implementation; a PRT constructed without their direct input risks missing obstacles that only become apparent from an operational, on-the-ground perspective.
- **Skipping the PRT and moving directly from injection to task list:** Bypassing explicit obstacle analysis in favor of a conventional task list forfeits the PRT's core value — surfacing and sequencing around genuine implementation barriers before they are encountered reactively during execution.

**Next Steps**

- Negative Branch Reservations and Trimming Side Effects
- Constructing a Future Reality Tree
- Injections as Conflict-Breaking Solutions
- Transition Tree: detailed action-step planning
- Categories of Legitimate Reservation for logic checking
- Testing Injections Against the Current Reality Tree
- Structure of the Evaporating Cloud diagram