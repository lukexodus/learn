## Illustrative Case Examples of Viable Vision in Practice


### Background Refresher

**Viable Vision** is a strategic growth methodology developed by Eliyahu Goldratt, built on the premise that a company can grow to a scale where its net profit approaches or exceeds its current total revenue within four to five years, by systematically removing market and internal constraints using Theory of Constraints (TOC) principles. It typically layers a **Mafia Offer** (a value proposition so decisive that competitors cannot easily match it) on top of constraint-focused operational discipline. The case examples below illustrate how these principles have been described as applied across different industries. [Inference: publicly available details of these cases vary in depth and rigor; the qualitative mechanisms described are consistently reported in TOC literature, but precise, independently audited financial figures are not always available.]

### Key Points

- Viable Vision case studies are typically structured around three concurrent moves: (1) eliminating an internal capacity or policy constraint, (2) exploiting freed capacity through a Mafia Offer that competitors structurally cannot replicate, and (3) reconfiguring the sales and distribution model to capture the resulting demand without recreating the original constraint.
- The pattern across sectors is that dramatic revenue and profit growth followed from **increasing Throughput** (selling more, faster, with shorter lead times) rather than from cutting Operating Expense — consistent with TOC's core prioritization of Throughput over cost-cutting.
- A recurring mechanism across cases is inventory-and-lead-time reduction being used simultaneously as an internal efficiency gain (freed cash, freed capacity) and an external market differentiator (faster delivery than competitors), producing a single change that satisfies two of the Five Focusing Steps at once.

### Case 1 — Make-to-Stock Manufacturing (Furniture / Consumer Goods)

**Context**: Traditional make-to-stock manufacturers commonly carried finished-goods inventory equal to several months of sales, while retailers still frequently stocked out of individual SKUs due to poor mix forecasting.

**Constraint identified**: The internal constraint was not machine capacity but a **policy constraint** — large batch sizes driven by long changeover times, which forced infrequent, large production runs and therefore poor responsiveness to actual retailer demand by SKU.

**TOC intervention**:

1. Reduced batch sizes and increased production run frequency, shrinking the "rope" length in Drum-Buffer-Rope terms and lowering total system Work-In-Process.
2. Replaced forecast-driven push replenishment with a pull system based on actual retailer sell-through, replenishing retailers more frequently in smaller quantities.
3. Offered retailers a **Mafia Offer**: guaranteed availability (e.g., ship within a very short window, often cited as under a day to a few days depending on the case) with the manufacturer bearing the inventory risk rather than the retailer.

**Result pattern**: Retailers who adopted the offer saw fewer stockouts and were incentivized to expand shelf space for the manufacturer's product, since the manufacturer — not the retailer — now carried the risk of overstock. This produced a compounding effect: more shelf space → more sales exposure → more Throughput, without a proportional rise in the manufacturer's own inventory, because production was now paced closer to real consumption.

### Case 2 — Business-to-Business Industrial Supplier

**Context**: An industrial component supplier competed on price in a commoditized market with long, unreliable lead times common across the industry (weeks to months).

**Constraint identified**: The market constraint was that customers over-ordered and stockpiled components specifically *because* delivery reliability was poor industry-wide, tying up customers' own working capital and creating a self-reinforcing cycle of large, infrequent orders.

**TOC intervention**: The supplier restructured internal production scheduling around a Drum-Buffer-Rope model prioritizing reliable, short lead times over unit-cost optimization, then offered a Mafia Offer of guaranteed short and highly reliable delivery windows, allowing customers to shift from large safety-stock orders to smaller, more frequent orders.

**Result pattern**: Because competitors' cost structures and scheduling philosophies were built around long production runs and economies of scale per batch, they could not match the reliability guarantee without fundamentally re-engineering their own operations — creating the "decisive competitive edge" that defines a true Mafia Offer (an offer competitors cannot easily copy, rather than merely a discount).

### Case 3 — Project-Based / Engineering Environment

**Context**: Engineering and project-based organizations (e.g., capital equipment or custom fabrication) traditionally suffered from chronic project delays driven by multitasking across concurrent projects and local due-date pressure at each task.

**Constraint identified**: The constraint was the **project management method itself** — specifically, bad multitasking, where resources split attention across multiple projects and tasks queued up waiting for resources rather than resources waiting for work.

**TOC intervention**: Adoption of **Critical Chain Project Management (CCPM)**, which:

- Removes individual task safety margins and pools them into a single project buffer at the end of the chain (and feeding buffers where non-critical paths merge into the critical chain).
- Enforces resource scheduling discipline to eliminate bad multitasking, so a resource fully finishes a task on one project before switching to another.
- Uses buffer consumption (fraction of buffer used vs. fraction of critical chain complete) as the primary project-health signal rather than individual task due dates.

**Result pattern**: Organizations applying CCPM in Viable Vision engagements reported materially shorter project completion times and improved due-date performance, which then became the basis for a Mafia Offer to customers: contractually guaranteed delivery dates with penalty/bonus clauses that competitors — still running traditional critical-path scheduling with padded task estimates — could not safely offer.

### Diagram: Common Structural Pattern Across Cases (svg_diagram)

```mermaid
flowchart LR
    A["Identify internal/policy constraint (svg_diagram)"] --> B["Apply TOC solution<br/>(DBR, CCPM, or pull replenishment)"]
    B --> C["Free hidden capacity /<br/>reduce lead time & WIP"]
    C --> D["Construct Mafia Offer<br/>using freed capacity as differentiator"]
    D --> E["Competitors cannot replicate<br/>without restructuring own operations"]
    E --> F["Throughput growth outpaces<br/>Operating Expense growth"]
    F --> G["Net Profit approaches<br/>historical Total Revenue (Viable Vision)"]
```

### Common Failure Modes Observed Across Cases

- **Premature Mafia Offer**: Extending the guarantee to customers before the internal constraint is genuinely stabilized, causing the company to over-promise on reliability it cannot yet consistently deliver.
- **Sales capacity becoming the new constraint**: Once the operational constraint is broken and the Mafia Offer succeeds, sales and distribution capacity frequently becomes the next binding constraint — consistent with the TOC principle that breaking one constraint always surfaces the next one in the chain, and requiring the Five Focusing Steps to be re-applied rather than treated as a one-time project.
- **Reversion to local-efficiency metrics**: Middle management continuing to be measured on local efficiency (machine utilization, individual task due dates) can undo the batch-size and multitasking reforms central to the intervention, since local optimization is frequently in direct tension with system-wide Throughput as defined by Throughput Accounting.

### Next Steps

- **Related Topics**: The Mafia Offer construction process and the "irresistible offer" criteria; Critical Chain Project Management buffer sizing methods (Cut-and-Paste Method vs. Root-Square-Error Method); the Five Focusing Steps as a repeatable cycle across successive constraints; Strategy and Tactics (S&T) trees as the formal planning artifact underlying a Viable Vision engagement; distinguishing a genuine Mafia Offer from a simple price discount