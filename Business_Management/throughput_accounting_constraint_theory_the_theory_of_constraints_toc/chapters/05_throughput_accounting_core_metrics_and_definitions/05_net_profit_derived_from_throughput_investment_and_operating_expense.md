## Net Profit derived from Throughput, Investment, and Operating Expense

### Definition

Net Profit (NP) in Throughput Accounting (TA) is the absolute monetary surplus the organization generates in a period after covering all costs of running the operation. It is calculated exclusively from Throughput (T) and Operating Expense (OE):

$$NP = T - OE$$

Throughput is the total money the system generates through sales in the period, computed as the sum, across every unit sold, of Selling Price minus Totally Variable Cost:

$$T = \sum (P_i - TVC_i)$$

Operating Expense is all money spent converting Investment into Throughput during the period — labor, rent, utilities, depreciation, interest, and administrative costs — that is not classified as Totally Variable Cost.

Investment (I) does not appear directly in the NP formula. Investment enters the picture only indirectly, and only once NP is calculated, as the denominator for Return on Investment ($ROI = NP / I$). This distinction is a frequent point of confusion: NP measures profitability in absolute terms for the period; Investment measures the capital base tied up in the system that made that profitability possible. NP is derived strictly from T and OE — nothing else.

### Why Investment Is Excluded from the Direct NP Calculation

**[Inference]** Investment represents money already committed to an asset (inventory, equipment, facilities) that sits inside the system rather than money flowing through the period's sales and operating activity. Including it directly in the NP calculation would conflate a stock measurement (capital tied up, measured at a point in time) with a flow measurement (money generated and spent during a period). TA deliberately separates these: NP answers "how much profit did the system generate this period," while ROI — which does use Investment — answers "how efficiently did the system use its capital base to generate that profit." Mixing the two into a single formula would make it impossible to distinguish a genuinely more profitable operation from one that simply used more capital to get the same result.

### Step-by-Step Derivation

**Key Points**

1. Identify every unit sold in the reporting period and its Selling Price ($P$).
2. Identify the Totally Variable Cost ($TVC$) for each unit — costs that would not have been incurred had that specific unit not been produced and sold (raw materials, per-unit purchased components, sales commissions).
3. Calculate Throughput per unit: $T_{unit} = P - TVC$.
4. Sum $T_{unit}$ across all units sold in the period to get Total Throughput ($T$).
5. Total all Operating Expense incurred in the same period ($OE$) — this includes labor, rent, utilities, depreciation, and all other sustaining costs not captured in TVC.
6. Subtract: $NP = T - OE$.

### Example

A print shop sells 2,000 custom banners in a month at $40 each. Totally Variable Cost per banner (vinyl, ink, mounting hardware, per-unit shipping) is $14.

**Step 1–4: Calculate Throughput**

$$T_{unit} = 40 - 14 = \$26 \text{ per banner}$$



$$T = 2{,}000 \times 26 = \$52{,}000$$

**Step 5: Total Operating Expense for the month**

| OE Category | Amount |
| --- | --- |
| Wages (all staff, salaried and hourly) | $18,000 |
| Rent | $4,500 |
| Utilities | $1,200 |
| Equipment depreciation | $2,300 |
| Admin/software subscriptions | $800 |
| **Total OE** | **$26,800** |

**Step 6: Net Profit**

$$NP = 52{,}000 - 26{,}800 = \$25{,}200$$

The shop generated $25,200 in Net Profit for the month. Notice that Investment (the value of the shop's printing equipment, held inventory of blank vinyl stock, etc.) played no role in this calculation — it would only be introduced afterward if calculating ROI for the same period.

### Sensitivity of NP to Each Input

**Key Points**

- NP rises when $T$ rises with $OE$ held constant — achieved either by selling more units, raising price, or lowering TVC per unit (e.g., negotiating cheaper raw material costs).
- NP rises when $OE$ falls with $T$ held constant — achieved by reducing sustaining costs (renegotiating rent, reducing non-constraint overtime, cutting discretionary spending) without reducing the system's ability to generate Throughput.
- NP falls if a decision increases OE by more than it increases T — a common trap when adding capacity or headcount at a non-constraint resource, which raises OE without proportionally raising system Throughput (since a non-constraint resource, by definition, is not what limits system output).
- Because Investment does not appear in the formula, an action that reduces excess inventory (a typical Theory of Constraints improvement) has no direct effect on NP, but it does improve ROI, since $I$ (the denominator of ROI) shrinks while NP is unaffected.

### Diagram: Derivation Flow from T and OE to NP (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
\<style\>
text { font-family: Arial, sans-serif; }
.box { fill: #eef3fa; stroke: #2b5f9e; stroke-width: 1.5; }
.op { fill: #fdf3e0; stroke: #b8860b; stroke-width: 1.5; }
.res { fill: #e8f5e9; stroke: #2e7d32; stroke-width: 1.5; }
.lbl { font-size: 13px; fill: #222; }
.small { font-size: 11px; fill: #555; }
.title { font-size: 15px; font-weight: bold; fill: #111; }
\</style\>

<text x="350" y="24" text-anchor="middle" class="title">Net Profit Derivation (svg_diagram)</text>

<rect x="40" y="60" width="180" height="55" rx="6" class="box" />
<text x="130" y="83" text-anchor="middle" class="lbl">Per-unit Sales</text>
<text x="130" y="99" text-anchor="middle" class="small">P - TVC, summed</text>
<rect x="40" y="150" width="180" height="55" rx="6" class="op" />
<text x="130" y="173" text-anchor="middle" class="lbl">Operating Expense</text>
<text x="130" y="189" text-anchor="middle" class="small">labor, rent, depreciation</text>
<line x1="220" y1="87" x2="330" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arrowhead)" />
<rect x="330" y="95" width="120" height="45" rx="6" class="box" />
<text x="390" y="122" text-anchor="middle" class="lbl">Throughput (T)</text>
<line x1="220" y1="177" x2="330" y2="145" stroke="#333" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="450" y1="118" x2="530" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="220" y1="177" x2="530" y2="170" stroke="#333" stroke-width="1.5" marker-end="url(#arrowhead)" />
<rect x="530" y="140" width="140" height="55" rx="6" class="res" />
<text x="600" y="163" text-anchor="middle" class="lbl">Net Profit</text>
<text x="600" y="179" text-anchor="middle" class="small">NP = T - OE</text>
<rect x="330" y="230" width="140" height="45" rx="6" fill="#f5f5f5" stroke="#888" stroke-width="1.2" stroke-dasharray="4,3" />
<text x="400" y="257" text-anchor="middle" class="small">Investment (I) — used</text>
<text x="400" y="270" text-anchor="middle" class="small" y2="270">only for ROI, not NP</text>
</svg>

### Common Pitfalls

- Including a portion of Investment (e.g., an "asset usage charge" or capital allocation) inside the OE calculation, which corrupts NP by injecting a stock-based figure into what should be a pure period flow calculation.
- Reporting NP per product line by allocating OE across products using arbitrary drivers (headcount, floor space, machine hours) — this reintroduces the same overhead-allocation distortion TA was designed to eliminate; product-level decisions should instead use Throughput per unit of constraint, not an allocated NP.
- Confusing NP with cash flow: NP is an accounting profitability measure for the period and does not account for timing differences such as accounts receivable collection delays or capital expenditure outlays.
- Treating a rising T alone as evidence of improving NP without checking whether OE grew even faster in the same period, which would cause NP to fall despite higher Throughput.

### Related Topics

- Return on Investment (ROI) and Investment (I) valuation under Throughput Accounting
- Productivity (T / OE) as a companion global measurement
- Operating Expense classification boundaries and common misclassification errors
- Throughput per unit of constraint time ($T/CU$) for product-mix decisions
- The Five Focusing Steps of the Theory of Constraints and their link to increasing NP