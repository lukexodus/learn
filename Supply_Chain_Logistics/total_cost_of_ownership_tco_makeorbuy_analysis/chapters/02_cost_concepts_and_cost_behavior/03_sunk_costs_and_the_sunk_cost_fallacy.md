## Sunk Costs and the Sunk Cost Fallacy

### Overview

Sunk cost treatment is a critical correctness rule in TCO and make-or-buy analysis: costs already incurred and irrecoverable must be excluded from forward-looking decision models, regardless of their magnitude. Violating this rule — the sunk cost fallacy — is one of the most common sources of biased decision-making in procurement and system replacement decisions.

### Definition

**Sunk Cost**: A cost that has already been incurred and cannot be recovered regardless of any future decision. Sunk costs are irrelevant to forward-looking decisions because no available choice can change them.

**Key test**: A cost is sunk if and only if it remains identical across *every* option currently under consideration, including the option of doing nothing further. If a cost differs depending on which future option is chosen, it is not sunk — it is a relevant (differential) cost.

### Sunk Cost Fallacy

**Definition**: The cognitive and organizational bias of continuing to invest in, or factoring into a decision, a cost that has already been incurred and cannot be recovered — typically to avoid "wasting" the prior investment, even when doing so leads to a worse forward-looking outcome.

**Common manifestation in TCO/make-or-buy contexts**: Continuing to invest in an in-house-built system because of the development cost already spent, even when a competing option (e.g., a commercial platform) now has a lower forward-looking TCO.

### Why Sunk Costs Must Be Excluded

A correctly constructed TCO or make-or-buy model compares only the **incremental future costs** of each available option. Since a sunk cost is identical regardless of which option is chosen going forward, including it in the comparison:

1. Adds the same constant to every option's total, which cannot change the ranking, but
2. Creates a psychological anchor that biases decision-makers toward the option that "justifies" the prior spend, even when the model's own math shows no effect on the ranking

$$\text{TCO}_{\text{Option A}} = \text{Sunk Cost} + \text{Future Cost}_A$$



$$\text{TCO}_{\text{Option B}} = \text{Sunk Cost} + \text{Future Cost}_B$$

Since Sunk Cost is constant across both, the ranking is determined entirely by $\text{Future Cost}_A$ vs. $\text{Future Cost}_B$. Correct practice omits the Sunk Cost term entirely rather than including it as a constant, both for mathematical clarity and to avoid it functioning as an anchoring bias in stakeholder discussions.

### Distinguishing Sunk Costs from Relevant Costs

| Cost | Sunk? | Reasoning |
| --- | --- | --- |
| Development spend already paid for an in-house system | Yes | Cannot be recovered regardless of whether development continues, is abandoned, or the system is replaced |
| Remaining development cost to finish the in-house system | No | Only incurred if the "continue building" option is chosen — differs across options |
| Original license fee paid for software being replaced | Yes | Already spent; unaffected by the decision to keep or replace the software |
| Cost to migrate data off the software being replaced | No | Only incurred if the "replace" option is chosen |
| A vendor contract's non-refundable setup fee, already paid | Yes | Cannot be recovered under any future option |
| A vendor contract's ongoing monthly fee | No | Depends on whether the "continue with vendor" option is chosen going forward |

### Common Pitfalls in Practice

#### 1. "We've already spent $X, we can't stop now"

The classic verbal signature of the sunk cost fallacy. The correct question is never "how much have we spent," but "what is the best use of resources from this point forward, given current information."

#### 2. Confusing Sunk Costs with Committed Future Costs

A signed contract with a cancellation penalty is *not* fully sunk — the cancellation penalty itself is a relevant cost that differs between the "continue" and "cancel" options, and must be included in the forward-looking comparison. Only the portion of spend that is truly irrecoverable under all options is sunk.

#### 3. Escalation of Commitment in Organizational Settings

Sunk cost fallacy is amplified in group and political decision contexts, where abandoning a project may be perceived as an admission of past error by a specific stakeholder, creating incentive to continue investment beyond the point that a purely forward-looking analysis would support. [Inference] This organizational dynamic is well-documented in decision science literature, though its magnitude varies by organizational culture and is not directly measurable within a cost model itself.

#### 4. Depreciated Asset Book Value Confusion

The remaining book value of a partially depreciated asset (per accounting records) is a sunk cost for operational decision-making purposes, even though it still appears on the balance sheet. Continuing to use an asset solely because it has "remaining book value" left to depreciate is a sunk cost fallacy applied to accounting treatment.

### Illustrative Diagram: Sunk Cost Exclusion in Decision Modeling (svg_diagram)

```mermaid
flowchart TD
    A[Total Historical and Future Spend] --> B{Is this cost identical across all options under consideration, including doing nothing further?}
    B -->|Yes: identical regardless of choice| C[Sunk Cost]
    B -->|No: differs by option chosen| D[Relevant Differential Cost]
    C --> E[Exclude from forward-looking TCO comparison]
    D --> F[Include in forward-looking TCO comparison]
    E --> G[Final Decision Model]
    F --> G
```

**Example**

An organization has spent $200,000 over 18 months building an in-house document management system. A commercial platform now available would cost $120,000 to license and deploy over the remaining project timeline, with lower projected 5-year maintenance costs than finishing the in-house build.

- The $200,000 already spent is **sunk** — it cannot be recovered whether the organization finishes the in-house build, switches to the commercial platform, or abandons the project entirely. It must be excluded from the forward-looking comparison.
- The **relevant costs** are: the estimated remaining cost to finish and maintain the in-house system, versus the $120,000 plus maintenance cost of switching to the commercial platform.
- If the remaining in-house cost is now demonstrably higher than switching, the correct decision is to switch — regardless of how much has already been invested. Citing the $200,000 already spent as a reason to continue is the sunk cost fallacy in its canonical form.

**Key Points**

- A cost is sunk only if it is identical across every option under consideration, including doing nothing further
- Sunk costs must be excluded from forward-looking TCO and make-or-buy comparisons, since they cannot influence which option is genuinely cheaper going forward
- Contract cancellation penalties and remaining committed spend are relevant costs, not sunk costs — they differ depending on which option is chosen
- The sunk cost fallacy is amplified in organizational settings by escalation of commitment and reluctance to admit past decisions were suboptimal given new information

**Related Topics**

- Escalation of Commitment in Organizational Decision-Making
- Opportunity Cost and Its Role in Make-or-Buy Analysis
- Differential (Relevant) Cost Analysis Techniques
- Contract Exit and Cancellation Cost Modeling
- Depreciation Methods and Book Value vs. Economic Value
- Behavioral Biases in Financial Decision-Making