## Surfacing and Articulating Underlying Assumptions

### Overview

Surfacing and articulating underlying assumptions is the pivotal analytical step within the Evaporating Cloud (Conflict Resolution Diagram) process that transforms a dilemma from an apparently unsolvable trade-off into a solvable problem. The Evaporating Cloud's five-entity structure — the common objective (A), two necessary conditions (B and C), and two conflicting actions (D and D') connected by necessity-based "in order to...I must" logic — establishes *what* the conflict is, but the cloud does not resolve itself. Resolution comes only from identifying the specific unstated belief propping up one of the cloud's connecting arrows and then invalidating or circumventing that belief through a targeted **injection**.

This step is where the Evaporating Cloud earns its name: a conflict that seemed structurally necessary "evaporates" once a hidden assumption sustaining it is shown to be false, avoidable, or true only under conditions that no longer need to apply.

### Why Assumptions, Not Arrows, Are the Target

Every arrow in the cloud is a compressed causal claim, and a compressed claim always rests on unstated premises that make it seem self-evidently true. The discipline of assumption-surfacing exists because people evaluate the arrows themselves as obviously correct — "of course I need D to get B" — without noticing the premises that would have to hold for that necessity claim to actually be true.

$$\text{B} \rightarrow \text{D} \quad \text{is valid only if} \quad \text{Assumption}_1 \wedge \text{Assumption}_2 \wedge \ldots \wedge \text{Assumption}_n \text{ hold}$$

**Key Points**

- Directly attacking the conflict ("just do less of D and less of D'") produces compromise, not resolution, because it leaves the underlying assumptions — and therefore the underlying logic making D and D' seem incompatible — completely intact.
- An injection that successfully invalidates a genuine assumption removes the *reason* the conflict existed, rather than merely splitting the difference between two competing demands.
- This mirrors the broader Thinking Process principle of applying rigorous logic validation — comparable in spirit to the Categories of Legitimate Reservation used on Current Reality Tree cause-effect statements — but applied here specifically to *necessity* logic rather than *sufficiency* logic.

### The Verbalization Technique: "In Order To... I Must... Because..."

The standard technique for surfacing assumptions is to verbalize each arrow of the cloud as a complete sentence using the formal necessity-logic template, then explicitly ask "why" or "because of what" the stated necessity holds. Each answer to that "why" is a candidate assumption.

$$\text{"In order to have [right-side entity], I must have [left-side entity], because } \_\_\_\_\_\text{."}$$

**Example — verbalizing the B → D arrow:**

"In order to have [minimized changeover costs], I must [run large batch sizes], **because** changeover time is fixed and cannot be reduced without new equipment."

The clause filling in the blank is the surfaced assumption. Critically, the sentence is often found to support *multiple* independent "because" completions, meaning a single arrow can rest on several stacked assumptions that must each be examined separately.

### The Five Arrows and Their Assumption Types

```mermaid
flowchart LR
    A[A: Common Objective] -->|assumption: why B needed for A| B[B: Need]
    A -->|assumption: why C needed for A| C[C: Need]
    B -->|assumption: why D needed for B| D[D: Want]
    C -->|assumption: why D' needed for C| Dp[D': Want]
    D -.->|assumption: why D and D' cannot coexist| Dp
```

| Arrow | What the Assumption Explains | Typical Assumption Character |
| --- | --- | --- |
| A ← B | Why the need B is genuinely required to achieve the objective A | Often about what "success" structurally requires |
| A ← C | Why the need C is genuinely required to achieve the objective A | Often about what "success" structurally requires |
| B ← D | Why the specific action D is the only way (or best way) to satisfy need B | Often about a perceived lack of alternatives |
| C ← D' | Why the specific action D' is the only way (or best way) to satisfy need C | Often about a perceived lack of alternatives |
| D ↔ D' | Why D and D' cannot be pursued together | Often about scarcity — time, budget, capacity, or organizational policy |

**Key Points**

- The **D ↔ D' conflict arrow** is frequently the richest source of assumptions because it must explain not one necessity relationship but the *incompatibility* between two actions — this typically involves assumptions about resource constraints, timing, or mutually exclusive policies.
- Assumptions on the B ← D and C ← D' arrows often reveal a hidden belief that D (or D') is the *only* viable path to the need, when in fact alternative actions may exist that were never considered because D had become habitual or "obviously correct" through organizational custom.
- Assumptions on the A ← B and A ← C arrows are typically the most abstract and hardest to surface, since they concern why a need is fundamental to the objective at all, rather than concerning a specific tactical choice.

### Facilitation Process for Surfacing Assumptions

```mermaid
flowchart TD
    A[Select one arrow of the completed cloud] --> B[Verbalize as: In order to have right side, I must have left side, because ___]
    B --> C[Generate first candidate assumption]
    C --> D{Does this assumption fully explain the necessity, or are there more reasons?}
    D -->|More reasons exist| E[Generate additional candidate assumption for same arrow]
    E --> D
    D -->|Assumption set feels complete| F[Move to next arrow]
    F --> G{All five arrows processed?}
    G -->|No| A
    G -->|Yes| H[Full assumption inventory compiled]
    H --> I[Test each assumption: is it actually true, always true, necessarily true?]
    I --> J[Select assumption most vulnerable to invalidation]
    J --> K[Derive injection that breaks that specific assumption]
```

**Key Points**

- Facilitators typically work through the five arrows systematically rather than jumping directly to the conflict arrow, since assumptions on the B/C and A arrows sometimes reveal that the stated need itself is narrower than actually required, which can dissolve the conflict without even needing to touch the D ↔ D' arrow.
- A thorough session typically surfaces three to five assumptions per arrow (fifteen to twenty-five across the full cloud) before the exercise is considered reasonably complete, though the exact count varies by situation.
- Group facilitation of this step benefits from allowing each stakeholder attached to D or D' to articulate their own assumptions independently before cross-comparing, since each side of a conflict often holds assumptions the other side has never explicitly heard stated aloud.

### Testing Surfaced Assumptions for Validity

Not every surfaced assumption is actually invalid — the goal is not to attack assumptions indiscriminately but to identify which ones, upon honest examination, do not hold universally or do not hold under conditions the organization could plausibly create.

**Key Points**

- A surfaced assumption should be tested against questions such as: Is this assumption always true, or only true under current circumstances? Is this assumption based on outdated information, an unchallenged policy, or genuine physical/logical necessity? What would have to be true for this assumption to no longer hold?
- Assumptions resting on **policy** (an internal rule the organization itself created) are typically the most fruitful to challenge, since policies can be changed directly, whereas assumptions resting on genuine physical constraints are much harder — though not always impossible — to invalidate.
- [Inference] Assumptions framed around resource scarcity (time, capacity, budget) are common targets for injections because scarcity is frequently a product of current process design rather than an immutable law, making it more tractable to invalidate than assumptions grounded in physical or regulatory necessity.

### Worked Example: Continuing the Batch-Size Cloud

Using a production batch-size conflict (D: run large batches to minimize changeover cost and satisfy need B; D': run small batches to maintain short lead times and satisfy need C):

**Verbalizing the D ↔ D' arrow:**

"D and D' cannot both be pursued, **because** changeover time between product runs is fixed at several hours, so running more frequent smaller batches multiplies total changeover time and erodes available production capacity."

**Testing this assumption:** Is changeover time genuinely fixed? Investigation reveals that changeover time has never been formally studied or targeted for reduction — it has simply always taken several hours by long-standing practice, not because of an unchangeable physical limit.

**Resulting injection:** Implement a structured changeover-time reduction methodology (such as Single-Minute Exchange of Die) to substantially cut changeover duration, thereby invalidating the assumption that small batches necessarily multiply lost capacity. With changeover time reduced, small batches become viable without the previously assumed cost penalty — satisfying both B (minimized cost impact) and C (short lead times) simultaneously, evaporating the original conflict.

**Key Points**

- Note that the injection did not compromise between large and small batches; it changed the *assumption* that made the two appear incompatible, which is the qualitative signature of a properly evaporated cloud versus a mere negotiated middle ground.
- The specific assumption chosen for invalidation ("changeover time is fixed") was selected because it rested on unexamined habit rather than genuine physical necessity — a hallmark of a high-leverage assumption to target.

### Common Pitfalls

- **Stopping at the first assumption found per arrow:** A single "because" answer often understates the full set of beliefs sustaining an arrow; premature stopping risks missing the specific assumption that is actually most vulnerable to invalidation.
- **Confusing restating the arrow with explaining it:** An assumption such as "because D is necessary for B" merely repeats the original claim in different words rather than explaining the underlying reasoning — a form of circular reasoning analogous to the Tautology check applied to Current Reality Tree logic.
- **Only examining the conflict arrow (D ↔ D'):** While the conflict arrow often feels like the "real" obstacle, assumptions on the B/C or A arrows can just as often reveal a dissolving insight, and skipping them narrows the search for a viable injection unnecessarily.
- **Attacking assumptions that are genuinely true and immutable:** Not all surfaced assumptions are invalid; time spent trying to invalidate a genuine physical or regulatory constraint is generally less productive than focusing on policy-based or habit-based assumptions.
- **Allowing only one side of the conflict to surface assumptions:** In organizational or interpersonal conflicts, each party attached to D or D' typically holds distinct, non-overlapping assumptions; a facilitation process that surfaces assumptions from only one side produces an incomplete and often unresolvable analysis.

### Related Concept: The Injection

Once a target assumption is selected for invalidation, the resulting **injection** is the concrete action or condition that breaks that assumption's hold. An injection is not simply "do more of D and D' together" but rather a distinct new condition that removes the *reason* D and D' were believed incompatible — the changeover-reduction example above illustrates this distinction. Formal validation of an injection's downstream consequences is subsequently carried out using the Future Reality Tree and Negative Branch Reservation, tools that build on but are distinct from the assumption-surfacing step itself.

**Next Steps**

- Structure of the Evaporating Cloud diagram
- Deriving and selecting injections from invalidated assumptions
- Future Reality Tree: validating injection consequences
- Negative Branch Reservation for identifying injection side-effects
- Categories of Legitimate Reservation for logic checking
- Policy constraints versus physical constraints in assumption analysis
- Generic (organizational) vs. personal Evaporating Clouds