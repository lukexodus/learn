## Sufficiency Assumptions Linking Tactics to Strategy

### Position Within the S&T Tree Node

Every node in a Strategy and Tactics (S&T) Tree pairs a **Strategy** (the *what*) with a **Tactic** (the *how*) and attaches explicit assumptions justifying the pairing. Where **Necessary Assumptions** justify why a strategy is required by the level above it, and **Parallel Assumptions** capture concurrent conditions the tactic depends on without producing, **Sufficiency Assumptions (SA)** answer a distinct and narrower question: *"Why does this specific tactic, once executed, fully deliver the strategy stated at this level?"*

Sufficiency Assumptions are the logical bridge connecting execution (the tactic) to outcome (the strategy). They are the assumption category most directly responsible for the tree's practical validity, since a tree can have perfectly justified strategies (sound Necessary Assumptions) and still fail in execution if the chosen tactics are not actually sufficient to produce those strategies.

### Definition and Logical Form

A Sufficiency Assumption is structurally a **sufficiency-based causality** statement, asserting that execution of the tactic is enough, on its own or combined with stated Parallel Assumptions, to produce the strategy:

$$\text{Tactic}_N \ \text{(executed as specified)} \ \Rightarrow \ \text{Strategy}_N \ \text{(achieved)}$$

This mirrors the sufficiency logic used in Future Reality Trees, where an injection is validated by demonstrating that it, combined with existing reality, produces a desired effect. In the S&T Tree, the Sufficiency Assumption performs the same validation role but is localized to a single strategy-tactic pair rather than an entire causal chain.

Unlike Necessary Assumptions, which are framed negatively (*"without this, the parent fails"*), Sufficiency Assumptions are framed positively and constructively (*"because of this tactic, the strategy is achieved"*) — they must demonstrate a complete causal path from action to outcome, not merely the absence of an obstacle.

### The Sufficiency Test

A well-formed Sufficiency Assumption must survive three distinct logical tests, each corresponding to a Category of Legitimate Reservation (CLR) check commonly applied during tree review:

| Test | Question | CLR Correspondence |
| --- | --- | --- |
| **Completeness** | Does the tactic, as stated, address every element required to produce the strategy, or does it rely on unstated additional actions? | Cause Insufficiency |
| **Exclusivity of claimed effect** | Could the stated strategy result from something other than this tactic, making the causal claim untestable or coincidental? | Cause-Effect Reversal / Tautology |
| **Alternative sufficiency** | Are there other tactics that would also be sufficient, and if so, has this one been selected on an explicit basis (cost, speed, risk, resource availability)? | Additional Cause (in the tactic-selection sense) |

A Sufficiency Assumption that fails the Completeness test typically indicates the tactic is under-specified — additional detail or a companion Parallel Assumption is needed. A Sufficiency Assumption that fails the Exclusivity test indicates the strategy-tactic link may be spurious or is being justified after the fact rather than derived through the logic.

### Example: Full Node with Sufficiency Assumption

| Component | Content |
| --- | --- |
| Strategy | Achieve near-100% due-date performance without increasing operating expense |
| Tactic | Implement Drum-Buffer-Rope (DBR) scheduling with a strategically placed protective capacity buffer at the identified constraint |
| Sufficiency Assumption (SA-1) | Pacing all order release to the constraint's consumption rate, combined with a time buffer sized to absorb normal statistical fluctuation upstream, prevents constraint starvation and downstream late shipments without requiring additional capacity investment. |
| Sufficiency Assumption (SA-2) | Buffer Management reporting (green/yellow/red zone tracking) provides sufficient early warning to intervene before buffer penetration causes an actual due-date miss. |

Note that this node uses **two** Sufficiency Assumptions rather than one — this is standard practice when a single tactic relies on more than one independent causal mechanism to fully produce the strategy. SA-1 justifies the scheduling mechanism; SA-2 justifies the control mechanism that catches deviations before they become failures. Neither alone is sufficient; the tree records both explicitly rather than treating the tactic as a monolithic, unexamined block.

### Distinguishing Sufficiency from Necessary and Parallel Assumptions

```mermaid
flowchart TD
    Parent["Parent Level Strategy"]
    Strategy["This Level: Strategy"]
    Tactic["This Level: Tactic"]
    NA["Necessary Assumption
Why must this Strategy exist?
(upward, to Parent)"]
    SA["Sufficiency Assumption
Why does this Tactic deliver
the Strategy? (upward, to Strategy)"]
    PA["Parallel Assumption
What concurrent condition
does the Tactic depend on?
(lateral, to environment/sibling)"]

    NA -->|justifies| Strategy
    Strategy -->|required for| Parent
    SA -->|justifies| Tactic
    Tactic -->|produces, per SA| Strategy
    PA -.->|concurrent with| Tactic
```

The critical distinction for practitioners: **Necessary Assumptions can be true even if the tactic is wrong** (the strategy may still be genuinely required even if this particular tactic fails to achieve it), while **Sufficiency Assumptions are what fail first** when a tactic is executed correctly but the strategy is not achieved. This makes Sufficiency Assumptions the primary diagnostic target during post-implementation review of an underperforming branch: if the strategy was not achieved despite faithful tactic execution, the Sufficiency Assumption — not the Necessary Assumption — is where the logical break occurred.

### Sufficiency and the Strategy-to-Tactic Handoff

Because the S&T Tree propagates downward via $\text{Tactic}_N \Rightarrow \text{Strategy}_{N+1}$, a weak Sufficiency Assumption at level $N$ does not merely risk the strategy at level $N$ — it corrupts the strategy inherited by every subordinate branch at level $N+1$, since those branches are built on the assumption that level $N$'s strategy is genuinely being achieved. This makes Sufficiency Assumption review a **cascading-risk concern**: errors here propagate downward through the tree rather than remaining locally contained, in contrast to a Parallel Assumption failure, which typically affects only the branch in which it appears plus whichever sibling branch supplies the dependency.

$$\text{Weak SA at level } N \ \Rightarrow \ \text{Strategy}_N \text{ not reliably achieved} \ \Rightarrow \ \text{All Strategy}_{N+1} \text{ branches inherit an unreliable foundation}$$

### Evaluating Alternative Tactics via Sufficiency

Because more than one tactic can often be sufficient to achieve a given strategy, the Sufficiency Assumption is also the node where **tactic selection rationale** is recorded — not merely that the chosen tactic works, but why it was chosen over viable alternatives. This typically involves an implicit or explicit comparison along dimensions such as:

- **Resource cost** — capital, headcount, or operating expense required to execute the tactic
- **Time to effect** — how quickly the tactic produces the strategy once execution begins
- **Risk profile** — the tactic's sensitivity to Parallel Assumption failures or external disruption
- **Reversibility** — the cost of abandoning the tactic if the Sufficiency Assumption proves false during execution

[Inference] TOC practitioner literature does not always require this comparative rationale to be written into the tree itself; some implementations record only the selected tactic's Sufficiency Assumption and treat alternative-tactic comparison as background analysis conducted during tree construction rather than a permanent artifact of the tree — this varies by organizational documentation standard rather than being fixed by TOC theory.

### Common Defects in Sufficiency Assumptions

**Circular sufficiency** — The Sufficiency Assumption restates the strategy in different words rather than providing an independent causal mechanism (e.g., Tactic: "Improve due-date performance"; SA: "This improves due-date performance because the tactic is designed to improve due-date performance"). This fails the CLR Tautology check and provides no actual verification value.

**Partial sufficiency treated as complete** — The Sufficiency Assumption addresses only one contributing factor while additional unstated factors are required for the strategy to actually be achieved (e.g., a DBR scheduling tactic's Sufficiency Assumption addresses scheduling but silently ignores a known material-supply variability issue that could independently cause due-date misses regardless of scheduling discipline).

**Unfalsifiable sufficiency** — The Sufficiency Assumption is phrased so vaguely that no observable outcome could disconfirm it, removing its value as a pre-execution checkpoint and as a post-implementation diagnostic target.

**Key Points**

- Sufficiency Assumptions justify that a tactic, once executed, actually produces the strategy above it — distinct from Necessary Assumptions (which justify why the strategy is required) and Parallel Assumptions (which flag concurrent, tactic-independent conditions).
- A node may require multiple Sufficiency Assumptions when the tactic relies on more than one independent causal mechanism to fully deliver the strategy.
- Because tactics become strategies at the next level down, a weak Sufficiency Assumption propagates unreliability downward through every dependent branch of the tree, making it the primary target for post-implementation root-cause review of an underperforming branch.

**Related Topics**

- Necessary Assumptions and Parallel Assumptions as complementary S&T Tree logic categories
- Category of Legitimate Reservation checks applied to Sufficiency Assumption review
- Future Reality Tree sufficiency logic as the conceptual ancestor of tactic-level SA structure
- Buffer Management as a real-time sufficiency-verification mechanism for DBR-based tactics
- Post-implementation branch review and root-cause attribution within the S&T Tree