## Defining Throughput as the Rate of Generating Money

### Formal Definition

**Throughput ($T$)** is the foundational measure of Throughput Accounting, the management accounting system underlying the Theory of Constraints (TOC). It is formally defined as **the rate at which the system generates money through sales**. The critical qualifier in this definition is "through sales" — Throughput is generated only when a unit is sold to an external customer, not when it is produced, transferred between departments, or added to finished-goods inventory.

The standard computational formula is:

$$T = \text{Sales Revenue} - \text{Totally Variable Cost} \, (TVC)$$

Where **Totally Variable Cost (TVC)** refers strictly to costs that vary directly and proportionally with each individual unit sold — most commonly raw materials, purchased components, and per-unit sales commissions or shipping costs directly tied to that specific unit. Labor, rent, depreciation, utilities, and most overhead are explicitly **excluded** from TVC in the standard TOC formulation, because these costs do not typically vary in direct proportion to a single additional unit sold in the short run.

### Throughput as a Rate, Not a Total

**Key Points**

- Throughput is expressed as a **rate over time** (e.g., dollars per day, dollars per week), not as a cumulative total or a per-unit static figure. This framing is deliberate: it forces attention onto the *speed* at which money is generated, which is the variable directly bounded by the system's constraint.
- This rate-based framing distinguishes Throughput from traditional accounting concepts like gross margin or contribution margin, which are typically reported as static, period-end totals rather than as an ongoing velocity measure tied to constraint capacity.
- Because Throughput is a rate, it is directly comparable to the constraint's processing rate (units/time), which allows Throughput Accounting to compute Throughput-per-constraint-unit — the central prioritization metric used in the Exploit step of the Five Focusing Steps.

### Distinguishing Throughput from Related Concepts

- **Throughput vs. Revenue:** Revenue alone does not account for the totally variable cost required to produce the unit sold; Throughput nets this out, isolating the money the system actually generates and retains toward covering Operating Expense and producing profit.
- **Throughput vs. Gross Profit / Gross Margin:** Traditional gross margin typically subtracts a broader set of costs, including allocated labor and overhead, from revenue. Throughput deliberately excludes these, treating them instead as part of Operating Expense ($OE$), which is managed separately as a largely fixed, period-based figure rather than allocated per unit.
- **Throughput vs. Production Output:** A unit that is manufactured but not yet sold generates **zero** Throughput, regardless of how much labor or machine time was invested in it. This is a deliberate and often counter-intuitive design choice: producing inventory does not, by itself, generate Throughput; only the sales transaction does. [Inference] This distinction is likely the single most consequential difference between Throughput Accounting and cost accounting, since cost accounting systems often treat finished-goods production as value-adding regardless of whether a sale has occurred, whereas Throughput Accounting treats unsold production as Investment ($I$), not Throughput.

### Position Within the Three Core Throughput Accounting Measures

Throughput is one of three measures that together describe a system's financial performance in TOC:

- **Throughput ($T$)** — the rate of generating money through sales, as defined above.
- **Investment/Inventory ($I$)** — all the money the system has invested in things it intends to sell, including raw materials, work-in-process, finished goods, and also capital assets such as machinery and buildings under some formulations.
- **Operating Expense ($OE$)** — all the money the system spends turning Investment into Throughput, including labor, rent, utilities, and depreciation.

These combine into the primary financial outcome measures used for decision-making:

$$\text{Net Profit } (NP) = T - OE$$



$$\text{Return on Investment } (ROI) = \frac{NP}{I}$$



$$\text{Productivity} = \frac{T}{OE}$$



$$\text{Inventory Turns} = \frac{T}{I}$$

Because $NP$, $ROI$, Productivity, and Inventory Turns are all direct functions of $T$, accurately defining and measuring Throughput is foundational to every downstream Throughput Accounting decision-making calculation.

### Diagram: Throughput's Position in the T-I-OE Model

```mermaid
flowchart LR
    A[Sales Revenue] --> C{Subtract Totally
Variable Cost}
    C --> T[Throughput T
rate of money generated]
    T --> NP[Net Profit = T - OE]
    OE[Operating Expense] --> NP
    T --> ROI[ROI = NP / I]
    I[Investment / Inventory] --> ROI
    T --> PROD[Productivity = T / OE]
    T --> TURNS[Inventory Turns = T / I]
```

### Worked Example

**Example**

A manufacturer sells a finished product for $500 per unit. Producing each unit requires $180 of purchased raw materials and $20 of a per-unit shipping cost paid directly to a third-party carrier. Direct labor to assemble the unit is $60 per unit, but this labor is a fixed weekly payroll cost regardless of exact unit count produced that week, so it is **not** treated as Totally Variable Cost under the standard TOC definition.

$$TVC = \$180 \text{ (materials)} + \$20 \text{ (per-unit shipping)} = \$200$$



$$T_{\text{per unit}} = \$500 - \$200 = \$300$$

If the system sells 40 units in a given week:

$$T_{\text{weekly}} = 40 \times \$300 = \$12{,}000 \text{ per week}$$

Note that the $60 per-unit labor figure, despite appearing "per unit" on a cost sheet, is excluded from the $TVC$ calculation because it does not scale directly with each individual unit in the short run — it is a component of $OE$, subtracted separately when computing Net Profit, not when computing Throughput itself. [Unverified] Whether a specific labor cost qualifies as truly variable versus fixed for Throughput Accounting purposes can depend on the specific employment arrangement (e.g., piece-rate versus salaried), and practitioners are generally advised to evaluate this classification against the actual short-run cost behavior of their own operation rather than applying a blanket rule.

### Why the "Through Sales" Qualifier Matters

**Key Points**

- A build-to-stock item sitting in a warehouse, no matter how completely finished, contributes **$0** to Throughput until an actual sales transaction occurs. This prevents a common cost-accounting distortion in which building excess inventory to "absorb" fixed overhead is mistakenly treated as improving financial performance.
- Throughput's dependency on an external sale ties the measure directly to genuine market demand, which is why a resource can be running at full physical utilization yet contribute nothing to increased $T$ if the output it produces is not being sold (e.g., overproduction beyond market demand, or production of a component that is never assembled into a sellable end product).
- This qualifier is the conceptual link between Throughput Accounting and the Five Focusing Steps' emphasis on constraint management: the constraint limits the rate of *sales-generating* output, not merely the rate of *production* output, and these two rates are only equal when every unit produced is also sold.

### Common Misapplications

- **Treating intercompany or intra-system transfers as Throughput.** If one internal division "sells" to another internal division within the same overall enterprise, no money has entered the system from an external source, so no true system-level Throughput has been generated — only a redistribution.
- **Including all "variable-looking" costs in TVC.** Costs that are per-unit in appearance (e.g., piece-rate bonuses, certain packaging costs) must be evaluated for whether they truly scale with each additional unit in the short run; costs that are actually stepped or capacity-driven (e.g., a supervisor's fixed salary, equipment depreciation) belong in $OE$, not $TVC$, even if a cost-accounting system has allocated them on a per-unit basis for other reporting purposes.
- **Confusing high Throughput-per-unit with high total Throughput.** Because $T$ is a **rate**, a product with a large per-unit Throughput but low sales volume relative to constraint time consumed can generate less total Throughput than a lower-margin product that moves through the constraint faster — this is the basis for the Throughput-per-constraint-unit prioritization used in the Exploit step of the Five Focusing Steps.

### Conclusion

Throughput is defined narrowly and deliberately as the rate at which a system generates money **through actual sales**, net of only the costs that vary directly and proportionally with each unit sold. This definition intentionally excludes production activity, inventory accumulation, and most labor and overhead costs from the calculation, which is a foundational departure from traditional cost accounting and underlies every subsequent Throughput Accounting decision rule, including constraint identification, product-mix prioritization, and capital investment evaluation.

**Related Topics**

- Totally Variable Cost (TVC): classification rules and edge cases
- Investment/Inventory ($I$) as a distinct Throughput Accounting measure
- Operating Expense ($OE$) and its treatment of labor and overhead
- Net Profit, Return on Investment, Productivity, and Inventory Turns formulas
- Throughput-per-constraint-unit as a product-mix decision rule
- Cost accounting versus Throughput Accounting: contrasting decision frameworks