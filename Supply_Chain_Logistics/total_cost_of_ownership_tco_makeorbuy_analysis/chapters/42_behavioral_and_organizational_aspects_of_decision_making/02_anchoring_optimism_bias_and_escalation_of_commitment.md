## Anchoring, Optimism Bias, and Escalation of Commitment


### Overview

Anchoring, Optimism Bias, and Escalation of Commitment form a closely linked sequence of cognitive and behavioral phenomena that together explain a common pathological pattern in Total Cost of Ownership (TCO) and Make-or-Buy decisions: an initial underestimate becomes entrenched, subsequent evidence of cost overrun is discounted or rationalized, and the organization continues committing resources well past the point a fresh, unbiased evaluation would recommend stopping. This topic examines these three phenomena in depth as a connected causal chain, building on the broader bias taxonomy introduced in Cognitive Biases in Cost and Sourcing Decisions.

### Anchoring: The Initial Distortion

**Definition and Mechanism**

Anchoring occurs when an initial numerical reference point disproportionately influences subsequent judgments, even when that reference point is arbitrary, incomplete, or known to be unreliable. The anchor need not be deliberately misleading — a rough early estimate, a competitor's publicized figure, or even an unrelated number can measurably shift subsequent cost judgments.

**Anchoring in Procurement and Cost Estimation**

- An early, low-fidelity budget estimate (often produced before detailed requirements are known) frequently becomes the reference point against which all later, more accurate estimates are judged — a later, more rigorous estimate that comes in higher is often perceived as "scope creep" or "poor vendor performance" rather than as a correction of an unreliable initial anchor.
- In vendor negotiation, the first quote received can anchor the perceived reasonable price range for all subsequent quotes, independent of each vendor's actual cost structure or value proposition.

### Optimism Bias: The Systematic Amplifier

**Definition and Mechanism**

As introduced in Cognitive Biases in Cost and Sourcing Decisions, optimism bias is the tendency to underestimate costs, timelines, and risks for one's own plans. When combined with anchoring, optimism bias tends to compound the initial distortion: an anchor set during early, optimistic planning is rarely a neutral arbitrary number — it is frequently itself a product of optimistic assumptions about scope, complexity, and risk, making the anchor systematically biased low rather than randomly biased.

**The Planning Fallacy**

A specific, well-documented manifestation of optimism bias in which people underestimate the time and cost required to complete a task, even when they have specific knowledge that similar past tasks have taken longer, illustrating that this pattern is not solely due to inexperience — it persists among practitioners with direct relevant experience.

### Escalation of Commitment: The Behavioral Consequence

**Definition and Mechanism**

Escalation of commitment (sometimes called the sunk cost effect, though the two are related but distinct concepts) is the tendency to increase investment in a failing course of action, justified by prior investment already made, rather than by a forward-looking assessment of the action's future prospects. Distinguishing features relative to the simple sunk cost fallacy include:

- **Self-justification**: continued investment is partly driven by a psychological need to justify the original decision, particularly when the original decision-maker is still involved and personally identified with the choice.
- **Public commitment effects**: publicly announced or organizationally visible decisions are more prone to escalation, since reversing course carries a visible reputational cost distinct from the pure financial cost of the misallocated investment.
- **Completion effect**: proximity to a perceived completion point (e.g., "we're 80% done") can itself drive continued investment, independent of whether the remaining 20% still represents a good forward-looking use of resources.

### The Causal Chain in Make-or-Buy and TCO Contexts

```mermaid
flowchart TD
    A[Early Low-Fidelity Cost Estimate] --> B[Anchoring: Estimate Becomes Reference Point]
    B --> C[Optimism Bias: Anchor Itself Systematically Understates True Cost]
    C --> D[Decision Made / Project Initiated Based on Anchored Estimate]
    D --> E[Actual Costs Emerge, Exceeding Anchor]
    E --> F{Organizational Response}
    F -->|Rational Re-evaluation| G[Fresh Forward-Looking Assessment]
    F -->|Escalation of Commitment| H[Continue Investment to Justify Prior Spend]
    H --> I[Further Cost Overrun]
    I --> F
    G --> J[Objective Continue/Stop Decision]
```

### Quantitative Illustration of Anchoring Persistence

Empirical anchoring research commonly models the influence of an anchor on a final judgment as a partial adjustment process, where the final estimate $F$ reflects incomplete adjustment away from the anchor $A$ toward the true or updated value $V$:

$$F = A + \alpha (V - A), \quad 0 < \alpha < 1$$

Where $\alpha$ represents the degree of adjustment made away from the anchor toward the more accurate value — insufficient adjustment (a low $\alpha$) means the final estimate remains closer to the original, potentially unreliable, anchor than the evidence would support. [Speculation: this formalization illustrates the conceptual mechanism documented in behavioral economics research; the specific value of $\alpha$ in any given real-world estimation process is not something that can be assumed or calculated without empirical measurement specific to that context.]

### Mitigation Techniques Specific to This Chain

**Delaying Anchor Exposure**

- Structuring the estimation process so that independent, detailed estimates are developed before exposure to early rough figures, competitor pricing, or budget ceilings — directly addresses anchoring at its source rather than attempting to correct for it after the fact.

**Reference Class Forecasting (Outside View)**

- As introduced in Cognitive Biases in Cost and Sourcing Decisions, grounding estimates in the actual historical outcomes of comparable prior projects counters optimism bias by substituting an empirical "outside view" for an optimistic case-specific "inside view."

**Pre-Committed Decision Criteria and Exit Points**

- Establishing objective, quantitative stop/continue criteria *before* a project begins (e.g., "if costs exceed X% of original budget with less than Y% of scope delivered, trigger mandatory re-evaluation") removes the escalation decision from in-the-moment judgment, which is precisely when escalation of commitment is most likely to override rational assessment.

**Rotating Decision Ownership**

- Assigning re-evaluation or continue/stop decisions to individuals who were not the original decision-makers reduces the self-justification component of escalation of commitment, since the psychological need to defend a prior choice is weaker for someone who did not make it.

**Explicit Forward-Looking Reframing**

- Structuring re-evaluation discussions explicitly around "given only future costs and benefits from this point forward, is continuing the best option?" rather than "how much have we already spent?" directly targets the sunk-cost dimension of escalation.

### Key Points

- **Anchoring and optimism bias frequently compound rather than operate independently** in real-world cost estimation — an early anchor is rarely a neutral random number, but is itself typically a product of optimistic early-stage assumptions, meaning correcting for one without addressing the other leaves the combined distortion largely intact.
- **Escalation of commitment is distinct from a simple, rational decision to continue an investment that remains genuinely worthwhile** — the defining feature is that the continuation decision is driven by prior sunk investment and self-justification rather than by a fresh, favorable forward-looking assessment; distinguishing the two requires an explicit, prior-investment-blind re-evaluation.
- **Publicly visible and organizationally prominent Make-or-Buy decisions are more susceptible to escalation** due to reputational stakes for the original decision-makers, making rotating decision ownership and pre-committed exit criteria particularly valuable for high-visibility procurement or systems-development commitments.
- Pre-committed, quantitative stop/continue criteria are most effective when established *before* a project begins and its associated optimism bias and anchoring effects have taken hold — attempting to establish objective criteria mid-project is itself vulnerable to the same biases the criteria are meant to counteract.
- This bias chain has particular relevance to long-horizon, high-investment Make-or-Buy decisions such as major systems development or infrastructure procurement, where the multi-year time horizon provides extended opportunity for cost overrun, re-evaluation, and potential escalation at multiple decision points along the way.

### Example

An organization developing an in-house document management system originally estimates the project at a fixed early-stage budget and timeline based on a rough scoping exercise — an anchor that, as is common with early estimates, reflects optimistic assumptions about integration complexity and did not account for legacy data migration challenges later discovered. Eighteen months in, having spent significantly beyond the original estimate with the system still substantially incomplete, the original project sponsors face a choice: commission a truly independent, prior-investment-blind assessment of the remaining cost to completion versus switching to a vendor Buy alternative, or continue investing based partly on the difficulty of justifying the sunk cost publicly. Applying pre-committed exit criteria established before the project began (which specify defined cost-and-progress thresholds triggering mandatory external re-evaluation) and rotating the re-evaluation decision to stakeholders outside the original project team increases the likelihood that the eventual continue/stop decision reflects the genuine forward-looking merits of each remaining option rather than the momentum of prior investment and public commitment.

### Related Topics

- Cognitive Biases in Cost and Sourcing Decisions
- Reference Class Forecasting and the Planning Fallacy
- Pre-Mortem Analysis and Structured Risk Identification Techniques
- Groupthink and Organizational Decision-Making Dynamics
- Governance Structures for Major Project Stage-Gate Reviews