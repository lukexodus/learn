## Totally Variable Cost and Its Role in Throughput Calculation

### Formal Definition

**Totally Variable Cost (TVC)** is the cost category subtracted directly from Sales Revenue to compute Throughput ($T$) in Throughput Accounting, the management accounting system underlying the Theory of Constraints (TOC). TVC is formally defined as **the cost that varies in direct, one-to-one proportion with each individual unit sold**, and only that cost. If producing and selling one additional unit does not require incurring the cost, or if the cost does not scale linearly with unit volume, it does not qualify as TVC — regardless of how it may be labeled or allocated in a conventional cost-accounting system.

The standard components of TVC typically include:

- **Raw materials** consumed directly in the unit sold.
- **Purchased components or subassemblies** incorporated into the unit.
- **Per-unit sales commissions**, where the commission structure scales directly with each unit sold.
- **Per-unit shipping or freight costs** paid to third parties for that specific unit's delivery.
- **Import duties or per-unit royalties**, where applicable, that scale directly with each unit.

### TVC's Role in the Throughput Formula

TVC is the sole cost subtracted from Sales Revenue in the defining formula of Throughput:

$$T = \text{Sales Revenue} - TVC$$

This positions TVC as the gatekeeping cost category in Throughput Accounting: everything that is **not** TVC is, by the binary classification used in this system, treated as Operating Expense ($OE$) — a period-based cost subtracted later, at the system level, when computing Net Profit ($NP = T - OE$). Because $T$ is the primary rate used to identify and prioritize work through the system's constraint, an accurate TVC classification directly determines the accuracy of every downstream Throughput-based decision.

### The Strict Test for TVC Classification

**Key Points**

- The test for whether a cost belongs in TVC is not whether it is commonly called "variable cost" in general business usage, but whether it scales **linearly and directly** with each individual unit sold, with no exceptions for costs that are merely correlated with volume in the aggregate.
- **Direct labor is the most frequently misclassified cost.** Even when direct labor is nominally assigned a per-unit standard cost on a manufacturing cost sheet, if the actual labor expense (e.g., a salaried or hourly workforce paid regardless of the exact unit count produced within a shift) does not literally increase by that exact amount for one additional unit, it is $OE$, not TVC. [Inference] This distinction is one of the most consequential departures from traditional cost accounting, since most standard costing systems assign labor as a variable, per-unit cost by convention, whereas TOC requires this convention to be tested against actual short-run cost behavior before including it in TVC.
- **Piece-rate labor is a genuine exception.** If workers are paid strictly per unit produced (a true piece-rate wage), that specific labor cost does scale one-to-one with unit volume and qualifies as TVC.
- **Step-fixed costs are excluded.** A cost that increases only after crossing a volume threshold (e.g., needing to hire one additional supervisor once production exceeds a certain batch size) is not linearly proportional to each unit and is generally treated as $OE$, since it does not vary continuously with every single unit sold.

### Diagram: TVC's Position in the Throughput Calculation Chain

```mermaid
flowchart TD
    SR[Sales Revenue per Unit] --> SUB{Subtract Totally
Variable Cost}
    RM[Raw Materials] --> TVC[Totally Variable Cost - TVC]
    PC[Purchased Components] --> TVC
    COM[Per-Unit Sales Commission] --> TVC
    SHIP[Per-Unit Shipping] --> TVC
    TVC --> SUB
    SUB --> T[Throughput - T, per unit or per period]
    T --> NP[Net Profit = T minus OE]
    LAB[Salaried or Fixed-Shift Labor] -.->|Excluded from TVC| OE[Operating Expense - OE]
    OE --> NP
```

### Distinguishing TVC from Related Cost Concepts

- **TVC vs. Traditional "Variable Cost":** Traditional cost accounting often classifies a broader set of costs as "variable," including direct labor and variable overhead allocated on a per-unit basis, based on statistical correlation with volume across a range of output levels. TVC is narrower and stricter — it requires a cost to scale in exact, direct proportion with each individual unit, not merely to correlate with volume in aggregate.
- **TVC vs. Direct Cost:** "Direct cost" in traditional accounting typically means a cost that can be traced to a specific product or job, which may include direct labor hours logged against that job. TVC additionally requires that the cost be truly variable per unit, not merely traceable — a directly-traced but fixed-salary labor cost is a direct cost but not a TVC.
- **TVC vs. Marginal Cost:** TVC is conceptually close to the economic concept of marginal cost — the cost of producing one additional unit — but is applied specifically within the Throughput Accounting framework to compute $T$, rather than as a general economic optimization tool.

### Worked Example

**Example**

A consumer electronics assembler sells a finished unit for $220. The cost structure per unit includes:

- $65 in purchased circuit boards and components.
- $8 in packaging materials consumed per unit.
- $12 in third-party shipping cost, billed per unit shipped.
- $15 in assembly labor, based on a standard cost sheet — but the assembly workforce is paid a fixed weekly salary regardless of exact daily unit count.

Applying the strict TVC test:

$$TVC = \$65 \text{ (components)} + \$8 \text{ (packaging)} + \$12 \text{ (shipping)} = \$85$$

The $15 labor figure is excluded from TVC because the actual cost does not increase for one additional unit produced within the workers' fixed shift — it is classified as $OE$ instead.

$$T_{\text{per unit}} = \$220 - \$85 = \$135$$

If a traditional cost-accounting approach had instead included the $15 labor figure in a "variable cost" calculation, the reported contribution margin per unit would be understated at $120 rather than the correct Throughput figure of $135 — a distortion that compounds when this figure is used to rank products by Throughput-per-constraint-unit for scheduling priority.

### TVC's Role in Product-Mix and Constraint Decisions

**Key Points**

- Throughput Accounting's central product-mix decision rule ranks products by **Throughput-per-constraint-unit** — that is, $T$ divided by the amount of constraint capacity (e.g., machine-minutes) each unit consumes — not by total $T$ per unit alone. Because $T$ itself depends entirely on accurate TVC classification, any TVC misclassification directly corrupts this prioritization.
- Overstating TVC (by incorrectly including a fixed cost) understates $T$ for a given product, potentially causing it to be deprioritized on the constraint even though its true contribution to system profit is higher than reported.
- Understating TVC (by excluding a cost that genuinely does scale per unit, such as a real piece-rate wage or a per-unit royalty) overstates $T$, potentially causing a product to be prioritized on the constraint that does not, in fact, generate as much system-level profit as it appears to.

### Common Misapplications

- **Including allocated fixed overhead in TVC.** Spreading rent, supervisory salaries, or equipment depreciation across units and labeling the resulting per-unit figure as "variable cost" is a direct violation of the TVC test and inflates the apparent cost of goods sold while understating $T$.
- **Treating standard-cost labor rates as automatically variable.** Many manufacturing cost systems assign a standard labor cost per unit for budgeting and pricing purposes; this standard rate should not be assumed to equal true TVC without verifying whether the underlying labor cost actually scales per unit in the short run.
- **Ignoring genuinely variable non-material costs.** Per-unit sales commissions, credit card processing fees on a per-transaction basis, or per-unit royalty payments are sometimes overlooked in TVC calculations because they are not "production" costs, even though they meet the strict linear-scaling test and should be included.
- **Applying a single TVC figure across products with materially different cost structures.** Using an averaged or blended TVC rate across a diverse product line can misstate $T$ for individual products, distorting the Throughput-per-constraint-unit ranking used for scheduling priority.

### Conclusion

Totally Variable Cost is the narrowly and strictly defined cost category — limited to costs that scale in exact, linear proportion with each individual unit sold — that is subtracted directly from Sales Revenue to compute Throughput. Its correct classification is foundational to Throughput Accounting because every downstream calculation, including Net Profit, Return on Investment, and especially Throughput-per-constraint-unit product-mix prioritization, depends on $T$ being measured accurately. [Unverified] The exact boundary between TVC and Operating Expense for a given cost item can require case-by-case judgment based on the specific short-run cost behavior of an organization's labor and contractual arrangements, rather than a fixed universal list of qualifying cost types.

**Related Topics**

- Throughput ($T$) as the rate of generating money through sales
- Operating Expense ($OE$) and the treatment of labor and overhead
- Throughput-per-constraint-unit as the core product-mix decision rule
- Net Profit, Return on Investment, and Productivity formulas
- Cost accounting variable-cost classification versus Throughput Accounting's TVC test
- Marginal cost as a related economic concept