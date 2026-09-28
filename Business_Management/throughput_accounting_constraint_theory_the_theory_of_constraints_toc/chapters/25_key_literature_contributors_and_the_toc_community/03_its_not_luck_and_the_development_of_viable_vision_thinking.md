## It's Not Luck and the Development of Viable Vision Thinking

### Background Refresher

*It's Not Luck* (1994) is Eliyahu Goldratt's sequel to *The Goal*, continuing the story of plant manager Alex Rogo — now promoted to division vice president — as he confronts a new class of problem: a group of struggling divisions where the constraint is not a single physical bottleneck but a complex web of marketing, distribution, and organizational-policy issues. The book introduces the **Thinking Processes**, a suite of logical diagramming tools (Current Reality Tree, Evaporating Cloud, Future Reality Tree, and related tools) designed to apply constraint-based reasoning to problems that are not primarily physical-capacity problems, and its narrative and analytical groundwork is widely regarded within the TOC community as a direct conceptual precursor to the later, more fully codified **Viable Vision** strategic growth methodology.

### Key Points

- Where *The Goal* addressed physical production bottlenecks, *It's Not Luck* addresses **policy constraints** and **market constraints** — situations where the limiting factor is a rule, a mindset, or insufficient market demand rather than insufficient physical capacity.
- The book introduces the **Evaporating Cloud** (also called the Conflict Resolution Diagram), a structured technique for surfacing the hidden assumptions underlying an apparent dilemma or trade-off, with the explicit goal of finding a "win-win" injection that resolves the conflict rather than compromising between its two horns.
- The narrative's central business problem — turning around underperforming divisions by fundamentally rethinking market offering and distribution strategy rather than by conventional cost-cutting — is the direct conceptual seed of what Goldratt later formalized as **Viable Vision**: using freed capacity and a decisive, hard-to-replicate market offer (later termed a Mafia Offer) to drive dramatic Throughput growth.

### The Evaporating Cloud (Conflict Resolution Diagram)

The Evaporating Cloud structures a dilemma as a five-box logical diagram:

- **D** and **D'**: two seemingly incompatible actions or positions (the two "horns" of the conflict — e.g., "increase inventory" vs. "reduce inventory").
- **B** and **C**: the underlying needs each action is meant to satisfy (e.g., B = "ensure product availability," C = "minimize carrying cost").
- **A**: the common objective both needs ultimately serve (e.g., "maximize company profitability").

The technique's core move is to surface the **assumptions** connecting each arrow in the diagram (e.g., the assumption connecting B to D might be "the only way to ensure availability is to hold more inventory") and then challenge those assumptions directly, looking for an **injection** — a new idea or capability that invalidates the assumption and allows both underlying needs (B and C) to be satisfied simultaneously, "evaporating" the apparent conflict rather than forcing a compromise between D and D'.

**Example**: A classic Evaporating Cloud used in TOC training addresses the tension between "produce in large batches to minimize changeover cost" (D) and "produce in small batches to respond quickly to actual demand" (D'). The underlying assumption tying large batches to cost minimization is that changeover time is fixed and must be amortized over many units. An injection challenging this assumption — investing in setup-time reduction (SMED-style quick-changeover techniques) — can make small batches economically viable without the traditional cost penalty, evaporating the conflict rather than settling for a compromise batch size that serves neither need well.

### Diagram: Evaporating Cloud Structure (svg_diagram)

```mermaid
flowchart LR
    A["A: Common Objective<br/>(svg_diagram)"] --> B["B: Need"]
    A --> C["C: Need"]
    B --> D["D: Action / Position"]
    C --> D2["D': Opposing Action / Position"]
    D -.->|"Conflict"| D2
```

### From Policy Constraints to Market Constraints — the Book's Narrative Arc

Across the novel, Alex Rogo's divisions progress through a recognizable sequence that mirrors the broader TOC diagnostic path:

1. **Physical constraints already addressed**: The divisions in question have largely already solved their internal manufacturing bottleneck problems (building on the prior novel's lessons), yet remain unprofitable — establishing narratively that removing a physical constraint alone does not guarantee business success if a constraint remains elsewhere in the system.
2. **Surfacing policy constraints**: Internal rules (e.g., pricing policies, sales-commission structures, product-line decisions based on fully-allocated cost) are identified as the next binding constraint, requiring Thinking Processes tools rather than physical scheduling tools to resolve.
3. **Confronting the market constraint directly**: Ultimately, the book frames the deepest constraint as **insufficient market demand** relative to the division's freed-up production capacity — and the solution is not to shrink the organization to match demand, but to construct a new market offering compelling enough to grow demand to match the newly-available capacity.

This progression — physical constraint resolved, policy constraint resolved, market constraint addressed via a decisive new offer — is structurally identical to the pattern later formalized as Viable Vision's core sequence, even though *It's Not Luck* does not yet use that specific terminology.

### Diagram: Constraint Progression Mirrored in Later Viable Vision Methodology (svg_diagram)

```mermaid
flowchart TD
    A["Physical/production constraint<br/>(resolved via Five Focusing Steps) (svg_diagram)"] --> B["Policy constraint<br/>(resolved via Evaporating Cloud<br/>and Thinking Processes)"]
    B --> C["Market constraint<br/>(insufficient demand vs. freed capacity)"]
    C --> D["Construct a decisive market offer<br/>using freed capacity as differentiator"]
    D --> E["Later formalized terminology:<br/>the Mafia Offer (Viable Vision)"]
```

### Connections to the Later Viable Vision Methodology

| Element in *It's Not Luck* | Later Formalization in Viable Vision |
| --- | --- |
| Divisions have resolved physical bottlenecks but remain unprofitable due to market/policy constraints | Explicit Viable Vision premise: internal constraint removal alone is insufficient; the market constraint must be directly targeted |
| A compelling new market offer is constructed to absorb freed production capacity | The **Mafia Offer**: a value proposition structured so competitors cannot easily replicate it |
| Policy constraints (e.g., pricing, commission structures) are surfaced and resolved via Evaporating Cloud | Viable Vision engagements formally use Strategy and Tactics (S&T) trees, which build on Thinking-Processes-style logical structuring to sequence organizational change |
| The narrative frames success as company-wide transformation, not incremental local improvement | Viable Vision's stated ambition — Net Profit approaching historical Total Revenue within roughly four to five years — reflects the same order-of-magnitude ambition modeled narratively in this book |

[Inference: the direct historical lineage described here — that *It's Not Luck*'s narrative logic was a deliberate conceptual precursor Goldratt later formalized as Viable Vision — reflects the consistent thematic and sequential parallel between the two, as commonly discussed in TOC secondary literature; it is presented as an interpretive connection rather than a claim that Goldratt explicitly labeled the novel's content as a draft of the later methodology at the time of writing.]

### The Thinking Processes Suite Introduced Across the Book

Beyond the Evaporating Cloud, *It's Not Luck* introduces or previews the broader Thinking Processes toolkit, later elaborated in subsequent TOC literature:

- **Current Reality Tree**: A logical diagram mapping observed undesirable effects back to their root-cause core problem(s), used before attempting a solution to ensure the true root cause — rather than a symptom — is being addressed.
- **Future Reality Tree**: Used to logically verify, before implementation, that a proposed injection (solution) will actually produce the desired effects and will not introduce new negative side effects.
- **Prerequisite Tree and Transition Tree**: Tools for sequencing the practical implementation steps and obstacles involved in executing a chosen solution, translating a validated Future Reality Tree into an actionable plan.

### Common Pitfalls in Applying This Book's Concepts

- **Using the Evaporating Cloud to justify a predetermined solution**: The technique is intended to surface and challenge genuine underlying assumptions; using it mechanically to retroactively justify a solution already decided upon undermines its diagnostic value and frequently fails to produce a durable win-win resolution.
- **Skipping the Current Reality Tree and jumping to injections**: Proposing solutions (injections) before mapping the actual causal chain of undesirable effects risks solving a symptom rather than the true constraint, a pitfall the book's narrative explicitly dramatizes through Alex Rogo's early missteps before he masters the tools.
- **Treating policy and market constraint resolution as a one-time event**: As with physical constraints, resolving one policy or market constraint typically surfaces the next limiting factor, consistent with the general TOC principle that constraint removal is an iterative, ongoing process rather than a single terminal fix.

### Related Topics

- The Goal and the Goldratt Business Novel Tradition, as the originating narrative format
- Illustrative Case Examples of Viable Vision in Practice, showing the fully formalized later methodology
- Current Reality Tree and Future Reality Tree construction methods within the broader Thinking Processes suite
- The Mafia Offer construction process and criteria for genuine market-offer differentiation
- Strategy and Tactics (S&T) trees as the planning artifact used in modern Viable Vision engagements