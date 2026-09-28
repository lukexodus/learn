## Relevant vs Irrelevant Costs

### Overview

Relevance is the unifying decision-analysis concept that governs every cost-classification technique covered so far: sunk cost exclusion, incremental cost isolation, and marginal vs. fully-loaded treatment are all specific applications of a single underlying test — does this cost differ depending on which option is chosen? This section formalizes that test as a general framework applicable to any TCO or make-or-buy comparison.

### Definitions

**Relevant Cost**: A future cost that differs between the alternatives being evaluated. Relevant costs are decision-influencing, because their magnitude changes depending on which option is selected.

**Irrelevant Cost**: A cost that either (a) has already been incurred (sunk), or (b) will be incurred identically regardless of which alternative is chosen. Irrelevant costs cannot influence the ranking of options and should be excluded from the comparison.

### The Relevance Test

A cost is relevant to a decision if and only if both conditions hold:

1. **Future-oriented**: The cost has not yet been incurred (excludes all sunk costs)
2. **Differential**: The cost's magnitude, timing, or existence changes depending on which alternative is chosen

$$\text{Cost is Relevant} \iff (\text{Future Cost}) \land (\text{Cost}_{\text{Option A}} \neq \text{Cost}_{\text{Option B}})$$

If either condition fails, the cost is irrelevant and should be omitted from the decision model, even if it is large in absolute terms.

### Categories of Irrelevant Costs

| Category | Reason for Irrelevance | Related Item |
| --- | --- | --- |
| Sunk costs | Already incurred; cannot change under any future option | Sunk Costs and the Sunk Cost Fallacy |
| Committed costs identical across all options | Future but non-differential — will occur regardless of choice | Direct vs Indirect Costs |
| Fully-loaded shared overhead unaffected by the decision | Exists independently of whether this specific option is chosen | Direct vs Indirect Costs |
| Historical average costs not reflective of forward pricing | Backward-looking; may not represent the true future cost | Incremental and Marginal Costs |

### Categories of Relevant Costs

| Category | Reason for Relevance | Related Item |
| --- | --- | --- |
| Incremental costs unique to one option | Would not exist without choosing that option | Incremental and Marginal Costs |
| Avoidable costs eliminated by choosing an option | Represents a real cost saving specific to that choice | — |
| Opportunity costs of resources committed differently by each option | Value forgone differs by which option consumes the resource | Opportunity Costs |
| Differential marginal costs at projected volume | Per-unit cost differs between options at the same volume | Fixed, Variable, and Semi Variable Costs |

### Avoidable Costs (a Relevant Cost Subtype)

**Avoidable Cost**: A cost that will not be incurred if a particular alternative is selected, effectively functioning as a cost saving specific to that option. Avoidable costs are relevant because they differ (from "incurred" to "not incurred") based on the choice made.

**Example**: If replacing an in-house system with a commercial platform allows the organization to eliminate a maintenance contract on legacy infrastructure, that maintenance contract cost is avoidable — and therefore relevant — for the "replace" option, since it persists under the "keep" option but disappears under the "replace" option.

### Applying the Relevance Test: Worked Framework

For any cost line item under consideration in a TCO or make-or-buy comparison, apply the following sequential test:

1. **Has this cost already been paid or contractually locked in with no exit?** → If yes, irrelevant (sunk); exclude.
2. **Will this cost be identical in amount and timing under every option, including doing nothing?** → If yes, irrelevant; exclude.
3. **Does this cost only arise, change, or disappear depending on which option is chosen?** → If yes, relevant; include.
4. **Is this a non-cash economic cost representing a forgone alternative that differs by option?** → If yes, relevant (opportunity cost); include.

### Illustrative Diagram: Relevance Test Decision Flow (svg_diagram)

```mermaid
flowchart TD
    A[Cost Line Item Under Review] --> B{Already incurred or contractually locked with no exit?}
    B -->|Yes| C[Irrelevant: Sunk Cost. Exclude.]
    B -->|No| D{Identical under every option, including doing nothing?}
    D -->|Yes| E[Irrelevant: Non-Differential Cost. Exclude.]
    D -->|No| F{Does magnitude or existence change by option chosen?}
    F -->|Yes, as a new or increased cost| G[Relevant: Incremental Cost. Include.]
    F -->|Yes, as a cost eliminated| H[Relevant: Avoidable Cost. Include.]
    F -->|Represents a forgone alternative use of a resource| I[Relevant: Opportunity Cost. Include.]
```

### Common Errors in Applying Relevance

1. **Including sunk costs because they feel important** — addressed directly by the sunk cost fallacy (Item "Sunk Costs and the Sunk Cost Fallacy"); large historical spend does not make a cost relevant.
2. **Omitting avoidable costs** — failing to credit an option with the costs it eliminates understates that option's true benefit.
3. **Treating fully-loaded overhead as relevant when it is not decision-differential** — inflates the apparent cost of options that use existing shared infrastructure without adding to it.
4. **Ignoring opportunity cost as "not a real cost"** — opportunity cost has no cash flow but is genuinely relevant whenever the resource allocation differs meaningfully between options (Item "Opportunity Costs").

**Example**

An organization compares continuing to maintain an aging in-house document system versus migrating to a new platform.

- **Irrelevant**: The original $150,000 development cost of the aging system (sunk — already spent, unaffected by migrating or not).
- **Irrelevant**: The organization's general IT helpdesk cost, which supports many systems and would be identical either way (non-differential shared overhead).
- **Relevant**: The $40,000 in current annual maintenance and patching required only if the aging system is kept (avoidable if migrating).
- **Relevant**: The $60,000 one-time migration and training cost, incurred only if switching platforms (incremental to the migrate option).
- **Relevant**: The value of engineering time diverted to migration work that could otherwise support other initiatives (opportunity cost of the migrate option).

Correctly applying the relevance test isolates exactly these four items — excluding the $150,000 sunk cost and shared helpdesk overhead — as the basis for the decision.

**Key Points**

- A cost is relevant only if it is both future-oriented and differs between the alternatives being compared; otherwise it is irrelevant and should be excluded
- Sunk costs and non-differential shared costs are the two main categories of irrelevant cost, regardless of their absolute size
- Avoidable costs (eliminated by choosing an option) and opportunity costs (forgone alternative value) are relevant cost categories that are frequently under-counted
- The relevance test formalizes and unifies the sunk-cost, incremental-cost, and opportunity-cost principles into a single applicable framework for any cost line item

**Related Topics**

- Sunk Costs and the Sunk Cost Fallacy
- Incremental and Marginal Costs
- Opportunity Costs
- Direct vs Indirect Costs
- Differential (Relevant) Cost Analysis Techniques
- Avoidable Cost Identification in System Replacement Decisions