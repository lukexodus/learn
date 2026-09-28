## Defining Throughput as the Rate of Generating Money Through Sales

### Formal Definition

**Throughput ($T$)** is the foundational measure of Throughput Accounting, the management accounting system underlying the Theory of Constraints (TOC). It is formally defined as **the rate at which the system generates money through sales**. The critical qualifier is "through sales": Throughput is generated only at the moment a unit is sold to an external customer — not when it is produced, moved between internal stages, or placed into finished-goods inventory.

The standard computational formula is:

$$T = \text{Sales Revenue} - \text{Totally Variable Cost} \, (TVC)$$

**Totally Variable Cost (TVC)** consists strictly of costs that vary directly and proportionally with each individual unit sold — typically raw materials, purchased components, and per-unit costs such as sales commissions or third-party shipping tied to that specific unit. Labor, rent, depreciation, utilities, and most overhead are explicitly **excluded** from TVC, because in the short run these costs do not scale in direct proportion to one additional unit sold.

### Throughput as a Rate, Not a Total or a Static Margin

**Key Points**

- Throughput is expressed as a **rate over time** (e.g., dollars per day, dollars per week), not as a cumulative period total or a fixed per-unit figure. This framing directs management attention toward the *speed* of money generation, which is the quantity directly bounded by the system's constraint.
- This differs from traditional accounting measures such as gross margin or contribution margin, which are typically reported as static, period-end totals rather than as an ongoing velocity tied to constraint throughput capacity.
- Because Throughput is a rate, it can be directly compared against the constraint's processing rate (units per unit time), enabling the calculation of Throughput-per-constraint-unit — the central prioritization metric used in the Exploit step of the Five Focusing Steps.

### Distinguishing Throughput from Related Concepts

- **Throughput vs. Revenue:** Revenue does not account for the totally variable cost required to produce the unit sold. Throughput nets this out, isolating the money the system actually generates and retains toward covering Operating Expense and generating profit.
- **Throughput vs. Gross Profit / Gross Margin:** Traditional gross margin typically deducts a broader cost base, including allocated labor and overhead, from revenue. Throughput deliberately excludes these, treating them instead as Operating Expense ($OE$) — managed separately as a largely fixed, period-based figure rather than allocated per unit.
- **Throughput vs. Production Output:** A unit that is manufactured but not yet sold generates **zero** Throughput, regardless of the labor or machine time invested. [Inference] This is likely the single most consequential distinction between Throughput Accounting and cost accounting, since cost-accounting systems commonly treat finished-goods production as value-adding irrespective of an actual sale, whereas Throughput Accounting classifies unsold production as Investment ($I$), not Throughput.

### Position Within the Three Core Throughput Accounting Measures

Throughput is one of three measures describing a system's financial performance in TOC:

- **Throughput ($T$)** — the rate of generating money through sales, as defined above.
- **Investment/Inventory ($I$)** — money the system has invested in items it intends to sell, including raw materials, work-in-process, finished goods, and (under some formulations) capital assets such as machinery and buildings.
- **Operating Expense ($OE$)** — money spent converting Investment into Throughput, including labor, rent, utilities, and depreciation.

These combine into the primary decision-making outcome measures:

$$\text{Net Profit } (NP) = T - OE$$



$$\text{Return on Investment } (ROI) = \frac{NP}{I}$$



$$\text{Productivity} = \frac{T}{OE}$$



$$\text{Inventory Turns} = \frac{T}{I}$$

Because $NP$, $ROI$, Productivity, and Inventory Turns are all direct functions of $T$, an accurate definition and measurement of Throughput is foundational to every downstream Throughput Accounting calculation and decision rule.

### Diagram: Throughput's Position in the T-I-OE Model

```mermaid
flowchart LR
    A[Sales Revenue] --> C{Subtract Totally
Variable Cost}
    C --> T[Throughput T
rate of money generated]
    T --> NP[Net Profit = T minus OE]
    OE[Operating Expense] --> NP
    T --> ROI[ROI = NP divided by I]
    I[Investment / Inventory] --> ROI
    T --> PROD[Productivity = T divided by OE]
    T --> TURNS[Inventory Turns = T divided by I]
```

### Worked Example

**Example**

A manufacturer sells a finished product for $500 per unit. Each unit requires $180 of purchased raw materials and $20 of a per-unit shipping cost paid to a third-party carrier. Direct labor to assemble the unit is $60 per unit on a cost sheet, but this labor is drawn from a fixed weekly payroll regardless of exact unit count produced, so under the standard TOC definition it is **not** classified as Totally Variable Cost.

$$TVC = \$180 \text{ (materials)} + \$20 \text{ (per-unit shipping)} = \$200$$



$$T_{\text{per unit}} = \$500 - \$200 = \$300$$

If the system sells 40 units in a given week:

$$T_{\text{weekly}} = 40 \times \$300 = \$12{,}000 \text{ per week}$$

The $60 per-unit labor figure, despite its "per unit" appearance on a cost sheet, is excluded from $TVC$ because it does not scale directly with each individual unit in the short run — it is instead a component of $OE$, subtracted separately when computing Net Profit. [Unverified] Whether a specific labor cost qualifies as truly variable versus fixed for Throughput Accounting purposes can depend on the underlying employment arrangement (e.g., piece-rate versus salaried), and practitioners are generally advised to evaluate this against the actual short-run cost behavior of their own operation rather than applying a single fixed rule.

### Why the "Through Sales" Qualifier Matters

**Key Points**

- A build-to-stock item sitting in a warehouse, however fully finished, contributes **$0** to Throughput until an actual external sales transaction occurs. This prevents a common cost-accounting distortion in which building excess inventory to "absorb" fixed overhead is mistakenly treated as improving financial performance.
- Throughput's dependency on an external sale ties the measure directly to genuine market demand: a resource can run at full physical utilization yet contribute nothing to increased $T$ if its output is not being sold — for example, overproduction beyond market demand, or manufacture of a component never assembled into a sellable end product.
- This qualifier links Throughput Accounting directly to the Five Focusing Steps' emphasis on constraint management: the constraint limits the rate of *sales-generating* output, not merely the rate of *production* output, and the two rates coincide only when every unit produced is also sold.

### Common Misapplications

- **Treating intercompany or intra-system transfers as Throughput.** If one internal division "sells" to another division within the same overall enterprise, no money has entered the system from an external source, so no true system-level Throughput has been generated — only an internal redistribution.
- **Including all "variable-looking" costs in TVC.** Costs that appear per-unit (e.g., piece-rate bonuses, certain packaging costs) must be evaluated for whether they truly scale with each additional unit sold in the short run; costs that are actually stepped or capacity-driven (e.g., a supervisor's fixed salary, equipment depreciation) belong in $OE$, even where a cost-accounting system has allocated them on a per-unit basis for other reporting purposes.
- **Confusing high Throughput-per-unit with high total Throughput.** Because $T$ is a rate, a product with large per-unit Throughput but low sales volume relative to constraint time consumed can generate less total Throughput than a lower-margin product that moves through the constraint faster — this is the basis for the Throughput-per-constraint-unit prioritization used in the Exploit step of the Five Focusing Steps.

### Conclusion

Throughput is defined narrowly and deliberately as the rate at which a system generates money **through actual sales**, net of only those costs that vary directly and proportionally with each unit sold. This definition intentionally excludes production activity, inventory accumulation, and most labor and overhead from the calculation — a foundational departure from traditional cost accounting that underlies every subsequent Throughput Accounting decision rule, including constraint identification, product-mix prioritization, and capital investment evaluation.

**Related Topics**

- Totally Variable Cost (TVC): classification rules and edge cases
- Investment/Inventory ($I$) as a distinct Throughput Accounting measure
- Operating Expense ($OE$) and its treatment of labor and overhead
- Net Profit, Return on Investment, Productivity, and Inventory Turns formulas
- Throughput-per-constraint-unit as a product-mix decision rule
- Cost accounting versus Throughput Accounting: contrasting decision frameworks