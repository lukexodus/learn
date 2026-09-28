## Defining Operating Expense in Throughput Terms

### Formal Definition

**Operating Expense ($OE$)** is the third of the three core Throughput Accounting measures underlying the Theory of Constraints (TOC). It is formally defined as **all the money the system spends turning Investment ($I$) into Throughput ($T$)**. Unlike Totally Variable Cost, which scales directly and proportionally with each unit sold, $OE$ captures costs that are incurred to operate the system as a whole over a given period, largely independent of the exact volume produced or sold within normal operating ranges.

The definition explicitly includes:

- **Direct and indirect labor** — wages and salaries for production workers, supervisors, administrative staff, and management, regardless of whether their compensation is nominally structured as "per unit" on a cost sheet.
- **Rent and facility costs** — lease payments, property taxes, and facility maintenance.
- **Utilities** — electricity, water, gas, and similar costs required to run operations.
- **Depreciation** — the periodic expensing of capital assets over their useful life, tracked as an operating cost even though the assets themselves are counted in Investment/Inventory ($I$).
- **Interest and financing costs**, insurance, and other period-based expenses required to sustain the system's operating capacity.

### Why Nearly All Costs Other Than TVC Fall Into $OE$

**Key Points**

- Throughput Accounting recognizes only two cost categories at the point of a sale: **Totally Variable Cost (TVC)**, which is subtracted from Sales Revenue to compute Throughput, and **Operating Expense**, which covers everything else required to run the system for a given period.
- This binary classification is a deliberate simplification relative to traditional cost accounting, which often further subdivides costs into direct labor, direct overhead, indirect overhead, and various allocation pools. TOC treats this finer subdivision as unnecessary and, in many cases, actively misleading for decision-making, because allocated overhead per unit implies a false sense of precision about how a specific product "causes" a specific share of fixed costs.
- A cost qualifies as $OE$ rather than TVC specifically because it does **not** vary in direct, one-to-one proportion with each additional unit sold in the short run — even if it is nominally labeled "variable" or "per-unit" in a conventional costing system. A salaried production worker's wages, for example, do not increase if one additional unit is produced during a shift, so this cost is $OE$, not TVC, regardless of how it might be allocated on a per-unit cost sheet.

### Operating Expense's Position Among the Three Core Measures

$OE$ operates alongside the other two Throughput Accounting measures:

- **Throughput ($T$)** — the rate at which the system generates money through sales:

$$T = \text{Sales Revenue} - \text{Totally Variable Cost}$$

- **Investment/Inventory ($I$)** — money invested in materials, work-in-process, finished goods, and capital assets.

These three measures combine into the primary decision-making outcome formulas:

$$\text{Net Profit } (NP) = T - OE$$



$$\text{Return on Investment } (ROI) = \frac{NP}{I}$$



$$\text{Productivity} = \frac{T}{OE}$$

$OE$ appears as a direct subtraction from $T$ in the Net Profit formula and as the denominator in Productivity, meaning that **reducing $OE$ while holding $T$ constant directly increases both $NP$ and Productivity** — though TOC generally cautions that indiscriminate $OE$ cutting (e.g., layoffs that reduce capacity needed to protect the constraint) can inadvertently reduce $T$ by more than the $OE$ savings, producing a net loss in $NP$.

### Diagram: Operating Expense's Position in the T-I-OE Model

```mermaid
flowchart TD
    LAB[Labor: direct and indirect] --> OE[Operating Expense - OE]
    RENT[Rent and Facility Costs] --> OE
    UTIL[Utilities] --> OE
    DEP[Depreciation of Capital Assets] --> OE
    FIN[Interest, Insurance, Financing Costs] --> OE
    T[Throughput - T] --> NP[Net Profit = T minus OE]
    OE --> NP
    T --> PROD[Productivity = T divided by OE]
    OE --> PROD
    I[Investment / Inventory - I] -.->|Capital assets generate depreciation, tracked as OE| OE
```

### Distinguishing Operating Expense from Related Concepts

- **$OE$ vs. Totally Variable Cost (TVC):** TVC is deducted at the point of the sales calculation itself, directly reducing Sales Revenue to arrive at $T$. $OE$ is deducted afterward, from $T$, to arrive at Net Profit. The distinguishing test is whether the cost scales in direct, one-to-one proportion with each additional unit sold — TVC does, $OE$ does not.
- **$OE$ vs. Investment/Inventory ($I$):** $I$ represents money currently held by the system in a form intended for future sale (materials, work-in-process, finished goods) or in productive capacity (capital assets). $OE$ represents money that is **spent and consumed** in the process of operating the system — it does not remain as an asset on the books. Depreciation is the connective link between the two: a capital asset is counted in $I$ at its original purchase price, while its periodic depreciation expense is counted in $OE$.
- **$OE$ vs. Traditional "Fixed Costs":** $OE$ is conceptually similar to fixed costs in traditional accounting but is defined more broadly and used differently in decision-making. Traditional cost accounting frequently allocates a share of fixed overhead to each unit produced to compute a "fully loaded" per-unit cost; Throughput Accounting deliberately avoids this allocation, treating $OE$ as a single period-level figure subtracted only once, at the system level, from total $T$.

### Worked Example

**Example**

A furniture manufacturer incurs the following costs in a given week:

- $18,000 in salaried and hourly wages for production staff and supervisors.
- $4,000 in facility rent.
- $1,500 in utilities.
- $2,000 in depreciation on machinery and tools.
- $1,000 in insurance and financing costs.

$$OE_{\text{weekly}} = \$18{,}000 + \$4{,}000 + \$1{,}500 + \$2{,}000 + \$1{,}000 = \$26{,}500$$

If the same manufacturer generates $T = \$50{,}000$ per week:

$$NP = T - OE = \$50{,}000 - \$26{,}500 = \$23{,}500 \text{ per week}$$



$$\text{Productivity} = \frac{T}{OE} = \frac{\$50{,}000}{\$26{,}500} \approx 1.89$$

Note that none of the $18,000 in wages is subtracted when computing $T$ itself — even though a portion of that labor is directly involved in producing the units sold. Under Throughput Accounting, this labor cost is treated as $OE$ because it does not vary directly with each individual unit produced in the short run (the same weekly wage bill would largely apply whether the plant produced slightly more or fewer units within its normal operating range).

### The Strategic Implication: $OE$ Reduction Is Not Always Beneficial

**Key Points**

- Because $NP = T - OE$, a reduction in $OE$ appears, in isolation, to always improve Net Profit. TOC explicitly warns against this simplistic reading: if an $OE$ reduction (e.g., eliminating a shift, laying off staff, deferring maintenance) reduces the system's capacity to exploit or protect the constraint, the resulting drop in $T$ can exceed the $OE$ savings, producing a **net decrease** in $NP$ despite lower operating costs.
- This is why TOC decision-making evaluates proposed changes using the **combined effect on $\Delta T$, $\Delta I$, and $\Delta OE$** rather than optimizing any single measure in isolation — a cost-cutting decision that looks favorable on an $OE$-only basis can be financially harmful once its effect on constraint-driven $T$ is included.
- [Inference] This is one of the clearest practical contrasts between Throughput Accounting and traditional cost-cutting approaches, since cost-accounting-driven initiatives often target $OE$ reduction as an end in itself (e.g., headcount reduction targets), without a corresponding, formal check on whether the reduction touches capacity protecting the constraint.

### Common Misapplications

- **Allocating $OE$ per unit to compute a "fully loaded" product cost.** Spreading rent, depreciation, and salaried labor across units produced creates an artificial per-unit cost figure that can make an individual product appear unprofitable, even when it contributes positively to $T$ and covers its true, allocable TVC — a distortion Throughput Accounting is specifically designed to avoid.
- **Treating $OE$ reductions as costless from a $T$ perspective.** Cutting $OE$ associated with capacity that protects the constraint (e.g., reducing a maintenance budget on constraint equipment, or cutting overtime that exploits the constraint) risks reducing $T$ by more than the $OE$ saved.
- **Misclassifying a genuinely variable cost as $OE$, or vice versa.** A cost that does scale directly and proportionally with each unit sold (e.g., a per-unit sales commission) belongs in TVC, not $OE$; misclassifying it inflates $T$ and understates the true, unit-driven cost structure, distorting product-mix prioritization decisions that rely on Throughput-per-constraint-unit.

### Conclusion

Operating Expense ($OE$) captures all money spent operating the system to convert Investment into Throughput — labor, rent, utilities, depreciation, and financing costs — treated as a single period-based figure rather than allocated per unit, in deliberate contrast to traditional cost accounting's practice of spreading fixed overhead across individual units. Because $OE$ is subtracted directly from $T$ to compute Net Profit and sits in the denominator of Productivity, it is a critical lever for financial performance, but TOC explicitly cautions that $OE$ reductions must be evaluated for their effect on constraint-driven Throughput before being treated as unambiguously beneficial.

**Related Topics**

- Throughput ($T$) as the rate of generating money through sales
- Investment/Inventory ($I$) and its relationship to depreciation
- Net Profit, Return on Investment, and Productivity formulas
- Totally Variable Cost (TVC) classification rules and edge cases
- $\Delta T$, $\Delta I$, $\Delta OE$ analysis for evaluating operational decisions
- Cost accounting overhead allocation versus Throughput Accounting's treatment of $OE$