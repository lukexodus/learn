## Necessary Assumptions and Parallel Assumptions

### Position Within the S&T Tree Node

Every node of the Strategy and Tactics (S&T) Tree pairs a **Strategy** (the *what*) with a **Tactic** (the *how*), and attaches a set of explicit assumptions that justify why the pairing is logically sound. These assumptions are not documentation overhead — they are the load-bearing logic that permits the tree to be audited before execution, using the same Categories of Legitimate Reservation (CLR) rigor applied to other TOC Thinking Processes tools. Two of the assumption categories — **Necessary Assumptions (NA)** and **Parallel Assumptions (PA)** — govern the *justification of the strategy itself and its surrounding conditions*, distinct from **Sufficiency Assumptions (SA)**, which justify that the chosen tactic actually delivers the strategy above it.

This entry treats Necessary Assumptions and Parallel Assumptions together because both function as *precondition-type* logic — they establish what must be true for the strategy to be a valid, required element of the tree — whereas Sufficiency Assumptions are *outcome-type* logic, establishing that the tactic, once executed, produces the strategy.

### Necessary Assumptions (NA)

**Definition**

A Necessary Assumption answers the question: *"Why is achieving this strategy required in order for the parent-level strategy to be achieved?"* It is the logical justification for the branch's existence within the tree. If no valid necessity assumption can be articulated for a node, the node does not belong in the tree — its strategy is not actually required for the level above to succeed, and effort directed at it will not contribute to system-level goal achievement.

**Logical Form**

The Necessity Assumption is structurally a **necessity-based causality** statement, taking the general form:

$$\text{IF NOT}\ (\text{Strategy}_N) \Rightarrow \text{Parent Strategy}_{N-1}\ \text{cannot be achieved}$$

This mirrors the necessity logic used in Prerequisite Trees, where each intermediate objective is justified by the obstacle it removes. In the S&T Tree, the "obstacle" framing is implicit: the Necessary Assumption typically states the obstacle, limitation, or unmet condition that would prevent the parent strategy from being realized if this particular strategy were absent.

**Function in Tree Verification**

Necessary Assumptions are the primary target of **Category of Legitimate Reservation** scrutiny under **Cause Insufficiency** and **Additional Cause** checks: a reviewer asks whether the stated necessity is genuinely the limiting factor, or whether other unaddressed factors could equally prevent the parent strategy from being achieved. A tree with weak or missing Necessary Assumptions is vulnerable to **scope creep in reverse** — branches that consume organizational resources without being logically required for the goal.

**Example**

| Level | Strategy | Necessary Assumption |
| --- | --- | --- |
| Parent | Generate a decisive competitive edge via reliable due-date performance | — |
| Child | Achieve near-100% due-date performance without increasing operating expense | Without near-100% due-date reliability, the market will not perceive the due-date-performance edge as decisive, since the edge is defined by consistency, not occasional performance. |

The Necessary Assumption here explicitly states *why* the child strategy cannot be dropped or substituted — it names the specific failure mode of the parent (a diluted, non-decisive edge) that would result from its absence.

### Parallel Assumptions (PA)

**Definition**

A Parallel Assumption answers a different question: *"What conditions must hold at the same time as this tactic's execution, but which are not themselves produced by this tactic?"* Parallel Assumptions capture **external or sibling-branch dependencies** — preconditions the tactic relies upon without asserting responsibility for creating them.

Parallel Assumptions are distinguished from Necessary Assumptions along the axis of *what they justify*: a Necessary Assumption justifies the existence of the strategy itself (upward-looking, toward the parent); a Parallel Assumption justifies a condition the tactic depends on that exists *alongside* it (lateral-looking, toward the environment or other branches).

**Typical Sources of Parallel Assumptions**

- **Sibling branch dependencies**: A tactic in the Operations branch may assume that the Sales branch has independently delivered a stable, forecastable order pattern — a condition produced elsewhere in the tree, not by this node.
- **Environmental preconditions**: Market conditions, regulatory context, or resource availability that the tactic assumes but does not itself establish or control.
- **Resource and enabling-condition preconditions**: Availability of trained personnel, existing infrastructure, or budget authorization that must be true concurrently with tactic execution but are treated as given rather than as outputs of this branch.

**Example**

| Level | Tactic | Parallel Assumption |
| --- | --- | --- |
| Operations | Implement Drum-Buffer-Rope scheduling with a strategically placed protective capacity buffer | Sales maintains order-release discipline consistent with the constraint's release schedule (a condition delivered by the Sales branch of the tree, not by Operations). |

If the Parallel Assumption fails — e.g., Sales continues releasing orders in a pattern incompatible with DBR pacing — the Operations tactic can fail to deliver its strategy even though Operations executed its own tactic correctly. This is precisely why Parallel Assumptions must be made explicit: they flag cross-branch coupling that would otherwise be invisible within a single branch's local logic.

### Structural Comparison of Assumption Types

| Assumption Type | Question Answered | Directionality | Primary Failure Mode If Omitted |
| --- | --- | --- | --- |
| Necessary Assumption (NA) | Why is this strategy required for the parent to succeed? | Upward (child → parent) | Unjustified branch consumes resources without contributing to the goal |
| Parallel Assumption (PA) | What concurrent condition must hold, not produced by this tactic? | Lateral (this node → environment/sibling) | Hidden cross-branch dependency causes silent tactic failure |
| Sufficiency Assumption (SA) | Why does this tactic fully deliver the strategy above it? | Upward (tactic → strategy) | Tactic executes correctly but strategy is not achieved |

```mermaid
flowchart TD
    Parent["Parent Level Strategy"]
    Strategy["This Level: Strategy"]
    Tactic["This Level: Tactic"]
    NA["Necessary Assumption
(justifies WHY strategy is required)"]
    PA["Parallel Assumption
(justifies concurrent external/sibling condition)"]
    SA["Sufficiency Assumption
(justifies WHY tactic delivers strategy)"]
    Sibling["Sibling Branch
(independent tactic elsewhere)"]
    Env["Environmental/Resource Precondition"]

    NA -->|supports| Strategy
    Strategy -->|necessary for| Parent
    Tactic -->|delivers, per SA| Strategy
    SA -->|supports| Tactic
    PA -.->|concurrent dependency| Tactic
    Sibling -.->|may supply| PA
    Env -.->|may supply| PA
```

### Why the Distinction Matters for Tree Sufficiency

Conflating Necessary and Parallel Assumptions is a common practical error that weakens the tree's auditability:

- If a genuine **Parallel Assumption** (a sibling-branch dependency) is mislabeled as a **Necessary Assumption**, the tree implies the strategy is self-justifying when it is actually contingent on unaddressed cross-branch coordination — this can cause the coordination requirement to go unmanaged, since no explicit mechanism exists elsewhere in the tree to guarantee the sibling branch delivers what this branch assumes.
- If a genuine **Necessary Assumption** is mislabeled as merely a **Parallel Assumption**, the strategy's core justification is treated as a peripheral condition, weakening the case for why the branch belongs in the tree at all and making it a more likely candidate for being cut during resource-constrained prioritization.

[Inference] In practice, the boundary between "Parallel" and "Sufficiency" assumptions is treated inconsistently across TOC practitioner literature — some formulations merge Parallel and Sufficiency Assumptions into a single "Sufficiency" category, while Necessary Assumptions remain consistently distinct across sources; the strict three-way NA/PA/SA split described here should be treated as the more rigorous, TOCICO-aligned form rather than a universally applied convention.

### Verification Procedure

When auditing a node's Necessary and Parallel Assumptions, the standard TOC review sequence is:

1. **Isolate the Necessary Assumption** and apply the **Cause Insufficiency** check: does the absence of this strategy genuinely prevent the parent strategy, or are there other unaddressed sufficient causes?
2. **Apply the Additional Cause** check: could the parent strategy fail even with this strategy successfully achieved, due to a cause this branch does not address? If so, a sibling branch (governed by its own NA) is likely missing from the tree.
3. **Enumerate Parallel Assumptions explicitly** rather than leaving them implicit — every cross-branch or environmental dependency the tactic relies on should be written down, even if its resolution is delegated to another branch.
4. **Cross-check Parallel Assumptions against sibling branches**: for each Parallel Assumption naming a sibling-branch dependency, confirm that the referenced sibling branch's own strategy/tactic actually produces the condition being assumed. An unmatched Parallel Assumption — one that names a dependency no other branch is actually committed to delivering — indicates either a missing branch in the tree or an unmanaged organizational risk.

**Key Points**

- Necessary Assumptions justify *why a strategy must exist* by connecting its absence to the failure of the parent strategy — they are upward-facing and branch-justifying.
- Parallel Assumptions capture *concurrent conditions the tactic depends on but does not itself produce*, typically sourced from sibling branches or the external environment — they are lateral-facing and dependency-flagging.
- Unmatched Parallel Assumptions (dependencies no branch actually commits to delivering) are a common and serious S&T Tree defect, since they represent unmanaged cross-organizational risk hidden inside an apparently complete plan.

**Related Topics**

- Sufficiency Assumptions and their role in tactic validation
- Category of Legitimate Reservation (CLR) applied to S&T Tree logic audits
- Cross-branch dependency mapping in multi-functional S&T Tree deployments
- Prerequisite Tree necessity logic as the conceptual ancestor of NA structure
- Layers of Resistance (buy-in) and their relationship to assumption-level objections during tree rollout