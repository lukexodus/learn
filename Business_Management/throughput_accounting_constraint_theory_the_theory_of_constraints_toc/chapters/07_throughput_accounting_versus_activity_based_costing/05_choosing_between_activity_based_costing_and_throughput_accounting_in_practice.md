## Choosing between Activity Based Costing and Throughput Accounting in practice


### Overview

The comparative and critique material developed across this chapter — Core Principles of Activity Based Costing, Where Activity Based Costing improves on absorption costing, TOC critiques of cost driver allocation logic, and Comparing Activity Based Costing and Throughput Accounting on product mix — establishes that the two frameworks answer different questions and can produce contradictory guidance on the same decision. This section synthesizes that material into a practical selection framework: which framework to apply for which class of business decision, and how organizations can combine both rather than treating the choice as exclusive.

### The Two Frameworks Answer Different Questions

**Key Point**: The apparent conflict between ABC and Throughput Accounting dissolves substantially once it is recognized that ABC is fundamentally a **cost attribution** system (answering "what does this activity, product, or customer cost, on average, over the long run?") while Throughput Accounting is fundamentally a **short-run decision** system (answering "what should we do right now, given our current binding constraint?"). Most of the apparent contradictions documented in this chapter arise specifically when ABC's long-run average cost figures are applied to short-run decisions they were not designed to inform.

### Decision-Class Mapping

```mermaid
flowchart TD
    A[Business decision requiring cost/profit analysis] --> B{What is the decision horizon and nature?}
    B -->|Short-run: this week's or month's product mix under a known constraint| C[Use Throughput Accounting: T per CU ranking]
    B -->|Short-run: accept/reject a special order or discount| D[Use Throughput Accounting: Throughput vs TVC and opportunity cost]
    B -->|Short-run: make or buy a specific component| E[Use Throughput Accounting: opportunity cost of constraint time]
    B -->|Long-run: which product lines to retain, expand, or discontinue| F[Use ABC: fully allocated cost and customer/product profitability]
    B -->|Long-run: pricing strategy and list price setting| G[Use ABC informed by cost causation, validated against constraint economics]
    B -->|Process improvement: identify non-value-added activity| H[Use ABC: activity-level cost visibility]
    B -->|Capacity investment: elevate a constraint| I[Use Throughput Accounting: incremental Throughput vs incremental OE]
    B -->|Customer or channel profitability analysis| J[Use ABC: activity-based tracing to customer-facing activities]
```

### Framework Selection Criteria in Detail

**Use Throughput Accounting when:**

- A binding constraint has been identified and the decision concerns how to allocate that constraint's scarce capacity across competing products, orders, or uses.
- The decision horizon is short enough that most overhead can reasonably be treated as fixed Operating Expense unaffected by the decision (this week's mix, this order, this sourcing choice).
- The question is fundamentally about **opportunity cost** — what is sacrificed elsewhere in the system by committing scarce resource time to this use.
- Rapid, low-overhead decision-making is required and the organization has reliable data on Throughput per unit and constraint-time consumption per product, which is typically far cheaper to maintain than a full activity-driver cost model.

**Use Activity Based Costing when:**

- The decision horizon is long enough that overhead costs are genuinely variable with the decision — plant investment, product line discontinuation with associated headcount and facility changes, multi-year pricing strategy.
- The goal is understanding cost *causation* for process improvement, activity elimination, or operational efficiency initiatives, independent of any single capacity-constrained decision.
- Customer, channel, or service-line profitability must be assessed, an application area (per Where Activity Based Costing improves on absorption costing) that Throughput Accounting's constraint-focused framework does not natively address.
- No single resource is meaningfully capacity-constrained, so the T/CU ranking mechanism has no binding constraint to rank against and ABC's fully allocated figures carry no risk of contradicting a constraint-optimal mix that does not exist.

### Why Neither Framework Should Be Used Universally

**Risk of using ABC alone for short-run decisions**: As demonstrated numerically under Comparing Activity Based Costing and Throughput Accounting on product mix, ABC's fully allocated margin ranking can select a product mix that generates materially less system Throughput than the T/CU-optimal mix, because ABC's activity drivers (setups, transactions, or other batch/product-level measures) do not necessarily correlate with actual constraint-minute consumption. An organization relying exclusively on ABC-derived margins for weekly or monthly mix decisions risks leaving profit on the table systematically, not occasionally.

**Risk of using Throughput Accounting alone for long-run decisions**: Throughput Accounting's treatment of nearly all overhead as fixed Operating Expense is explicitly a short-run simplification. Applied naively to long-run decisions — should we discontinue this product line permanently, should we invest in a new facility, what should our five-year pricing strategy be — this simplification breaks down, because over a long enough horizon most costs classified as "fixed" for short-run purposes are in fact adjustable, and understanding *which* activities and cost drivers are generating those costs (ABC's core strength) becomes essential to making the long-run decision well. [Inference: the specific horizon at which fixed-cost assumptions should be revisited is context-dependent on the organization's actual cost structure and is not fixed by either framework's theory.]

### Hybrid and Sequential Approaches Used in Practice

Organizations do not need to choose exclusively; the two frameworks can be applied sequentially or in parallel, each informing different parts of the same overall decision process:

- **ABC for cost transparency, TOC for the ranking decision**: Maintain ABC's activity-level cost visibility for understanding true cost causation, non-value-added activity, and long-run pricing floors — but when a binding constraint is identified, switch to T/CU ranking for the specific mix decision, treating ABC's output as informational rather than as the mix-decision rule itself.
- **ABC-informed constraint identification**: ABC's activity-level data on setup times, batch sizes, and product complexity can help *identify* which resource is likely to become the binding constraint under a proposed mix change, even though the subsequent mix-ranking decision itself should use T/CU rather than ABC margins.
- **Throughput Accounting for operational decisions, ABC for strategic decisions**: A common practical split treats week-to-week and month-to-month operational decisions (mix, special orders, make-or-buy) as the domain of Throughput Accounting, while quarterly or annual strategic reviews (product line rationalization, capital investment, pricing architecture) draw on ABC's fuller cost picture. [Inference: this split reflects a synthesis of the general management-accounting literature's treatment of the two frameworks as complementary rather than a single canonical prescribed protocol.]
- **Using ABC data as an input to Throughput Accounting's TVC definition**: In organizations with complex outsourced processing or variable service costs, ABC's activity-driver logic can help correctly classify which costs are genuinely "totally variable" for Throughput Accounting purposes, rather than defaulting to a narrow materials-only definition of TVC.

### Comparative Decision Matrix

| Decision Type | Recommended Framework | Rationale |
| --- | --- | --- |
| Weekly/monthly product mix under known constraint | Throughput Accounting | Provably optimal ranking against actual scarce resource (see T/CU methodology) |
| Special order acceptance | Throughput Accounting | Marginal, opportunity-cost-based evaluation avoids fully-absorbed-cost rejection errors |
| Make or buy | Throughput Accounting | Correctly distinguishes constraint-consuming vs. non-constraining components |
| Product line discontinuation (long-run) | Activity Based Costing | Requires understanding true, causally-traced cost structure over a horizon where overhead is genuinely variable |
| Customer/channel profitability | Activity Based Costing | Extends activity tracing beyond manufacturing to customer-facing activities |
| Process improvement / non-value-added activity elimination | Activity Based Costing | Activity-level visibility unavailable in Throughput Accounting's aggregated Operating Expense treatment |
| Capacity investment ("elevate the constraint") | Throughput Accounting | Compares incremental Throughput against incremental Operating Expense directly |
| List pricing strategy (multi-year) | Activity Based Costing, validated against constraint economics | Long-run cost causation matters, but should be sanity-checked against short-run constraint reality |

### Implementation Considerations

- **Data infrastructure overlap**: Both frameworks require underlying operational data — time studies, routing information, cost driver volumes — that substantially overlaps. Organizations implementing either framework often find the incremental data requirement to support the other is smaller than expected, favoring a hybrid approach over a strict either/or choice.
- **Organizational and cultural fit**: ABC's granular, product-level cost detail fits organizations with strong cost-center accountability structures and diverse, complex product lines. Throughput Accounting's system-level, constraint-focused view fits organizations emphasizing operations and flow management, and is often adopted alongside broader Theory of Constraints operational practices such as Drum-Buffer-Rope scheduling.
- **Risk of maintaining two parallel systems**: Running both frameworks concurrently increases reporting complexity and risks confusing decision-makers if the two systems' outputs are presented without clear guidance on which applies to which decision — the decision-class mapping above exists specifically to prevent this confusion by assigning each decision type to one primary framework.

**Related Topics**

- Time-Driven Activity Based Costing as a lower-maintenance hybrid approach
- Drum-Buffer-Rope scheduling and its relationship to Throughput Accounting's operational philosophy
- Long-run versus short-run cost relevance as a general management accounting principle
- Building a combined data infrastructure to support both frameworks simultaneously
- Organizational change management when transitioning between costing paradigms