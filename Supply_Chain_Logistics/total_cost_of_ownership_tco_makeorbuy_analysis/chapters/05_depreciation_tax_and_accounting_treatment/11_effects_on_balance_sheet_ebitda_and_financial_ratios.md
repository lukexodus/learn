## Effects on Balance Sheet, EBITDA, and Financial Ratios

### Overview

Make-or-Buy decisions carry financial statement consequences beyond the underlying NPV/TCO cash flow comparison — the choice between capitalizing a Make option's assets versus expensing a Buy option's service fees affects reported EBITDA, balance sheet leverage, and a range of financial ratios used by lenders, investors, and internal capital allocation processes. While these accounting-driven metrics should generally not override a sound NPV-based decision, they are frequently relevant secondary considerations, particularly where debt covenants, credit ratings, or reported performance metrics carry real financial or contractual consequences.

**Key Points**

- A Make option's capital expenditure and depreciation, and a Buy option's operating expense, produce systematically different effects on reported EBITDA, total assets, and leverage ratios — even when the two options have identical after-tax NPV.
- These accounting effects are presentation and reporting consequences, not economic value differences — a rigorous Make-or-Buy analysis should not let EBITDA optics override a sound NPV-based decision, but should document these effects as relevant secondary considerations, particularly where debt covenants or credit ratings are affected.
- Because lease accounting standards (IFRS 16, ASC 842) now require most leases on the balance sheet, some of the historical accounting-driven bias favoring "Buy via operating lease" for balance sheet optics has been reduced, though not eliminated (see Lease Accounting Under IFRS 16 and ASC 842).

### Impact on EBITDA

EBITDA (Earnings Before Interest, Taxes, Depreciation, and Amortization) is calculated by adding back depreciation, amortization, interest, and taxes to net income. This calculation structurally favors capital-intensive Make options over expense-based Buy options, because:

- **Make option**: Capital expenditure is not expensed through the income statement at all (it appears on the balance sheet); only depreciation appears in operating expenses, and depreciation is added back in the EBITDA calculation — meaning the capital cost has essentially no negative impact on reported EBITDA.
- **Buy option**: Vendor/service fees are typically recorded as a direct operating expense, which reduces EBITDA dollar-for-dollar.

$$EBITDA_{Make} = Revenue - (Operating\ Costs\ excluding\ Depreciation)$$



$$EBITDA_{Buy} = Revenue - Operating\ Costs\ (including\ full\ vendor\ fee)$$

**Key Points**

- For two options with identical total after-tax NPV, choosing Make will generally report **higher EBITDA** than choosing Buy, purely because the capital cost bypasses the EBITDA calculation while the equivalent Buy cost does not.
- This effect can create an incentive misalignment when management compensation, valuation multiples, or credit agreements are tied to EBITDA — a Make option may be favored for EBITDA optics reasons unrelated to its true underlying economic value relative to Buy.

### Worked Example — EBITDA Impact Comparison

**Scenario:** Both options provide identical operational output. Make involves $500,000 capital equipment (10-year straight-line depreciation, $50,000/year) plus $40,000/year incremental operating costs. Buy costs $95,000/year as a vendor fee, structured to have approximately equivalent after-tax NPV to Make over the 10-year horizon (illustrative assumption for this comparison).

**Annual EBITDA impact:**

| Option | Cost Excluded from EBITDA Calculation | Cost Included in EBITDA Calculation | Effective Impact on EBITDA |
| --- | --- | --- | --- |
| Make | $50,000 depreciation | $40,000 operating costs | -$40,000 |
| Buy | $0 | $95,000 vendor fee | -$95,000 |

**Output**

Despite having roughly comparable total after-tax economic cost, Make reduces reported EBITDA by only **$40,000/year**, while Buy reduces it by the full **$95,000/year** — a $55,000/year difference in reported EBITDA driven entirely by accounting presentation, not by the options' true underlying cost.

**Key Points**

- This divergence between EBITDA impact and true economic cost is a well-recognized limitation of EBITDA as a performance metric, and is a specific reason analysts and lenders often examine capital expenditure separately (e.g., via EBITDA minus CapEx, or free cash flow metrics) rather than relying on EBITDA alone when evaluating Make-heavy versus Buy-heavy cost structures.

### Impact on the Balance Sheet

| Balance Sheet Effect | Make Option | Buy Option |
| --- | --- | --- |
| Total assets | Increases (capitalized asset recorded) | Generally unaffected (or increases modestly if a lease-based Buy requires ROU asset recognition) |
| Total liabilities | May increase if debt-financed | Generally unaffected (or increases if lease-based, per IFRS 16/ASC 842) |
| Depreciation/amortization expense | Recognized over asset's useful life | None (or ROU asset depreciation if lease-based) |
| Working capital impact | Possible increase (inventory, spare parts) | Generally lower |

**Key Points**

- A capital-intensive Make option increases both total assets and (if debt-financed) total liabilities, which can affect asset turnover ratios, return on assets, and leverage-based covenant calculations.
- A Buy option structured as a traditional service contract (rather than a lease) typically has minimal balance sheet impact, though this historical advantage has narrowed considerably for lease-structured Buy options under current lease accounting standards.

### Impact on Financial Ratios

```mermaid
flowchart TD
    A[Make-or-Buy decision] --> B{Option chosen?}
    B -- Make: capital asset --> C[Increases total assets
and possibly total debt]
    B -- Buy: operating expense --> D[Minimal balance sheet impact
unless lease-structured]
    C --> E[Effects on ratios:
lower ROA short-term,
higher leverage ratios,
higher EBITDA]
    D --> F[Effects on ratios:
lower EBITDA,
unaffected or modest
leverage impact]
    E --> G[Document both economic NPV
and ratio effects for
decision-makers]
    F --> G
```

| Ratio | Effect of Make (capital-intensive) | Effect of Buy (expense-based) |
| --- | --- | --- |
| EBITDA margin | Higher (depreciation excluded) | Lower (full expense included) |
| Debt-to-EBITDA (leverage covenant metric) | Can appear more favorable due to EBITDA inflation, but may worsen if debt-financed | Generally more conservative/accurate reflection of cash cost |
| Return on Assets (ROA) | Lower in early years (higher asset base, income not yet reflecting full benefit) | Less affected, since minimal assets added |
| Asset turnover ratio | Decreases (higher asset base for similar revenue) | Largely unaffected |
| Free cash flow (as reported) | Reduced by capital expenditure in the year(s) incurred | Reduced by operating expense each period, more evenly distributed |
| Interest coverage ratio | May decrease if debt-financed | Generally unaffected unless lease-related interest is recognized |

**Key Points**

- Debt-to-EBITDA, a common lending covenant metric, can be paradoxically improved by choosing a capital-intensive Make option financed with the same or similar debt as an equivalent Buy commitment, purely because EBITDA is inflated by excluding depreciation — this is a case where the metric's structure, not genuine credit risk, drives the apparent improvement, and lenders and covenant-setters are often aware of and adjust for this dynamic.
- Free cash flow (cash from operations minus capital expenditures) is generally considered a more economically meaningful metric than EBITDA alone for comparing Make and Buy options, since it captures the actual cash impact of capital spending that EBITDA excludes.

### Why This Matters for the Make-or-Buy Recommendation

- **Primary decision basis remains NPV/TCO**: The core Make-or-Buy recommendation should be driven by after-tax NPV or EAC comparison (see Net Present Value and Equivalent Annual Cost and Annualized Comparisons), not by which option produces more favorable reported metrics.
- **Secondary disclosure of financial statement effects**: A complete Make-or-Buy analysis should explicitly disclose the expected EBITDA, balance sheet, and key ratio effects of each option as supplementary information, particularly when the organization operates under debt covenants sensitive to these metrics.
- **Avoiding metric-driven bias**: Decision-makers should be alert to the risk of favoring a Make option primarily because it improves reported EBITDA or leverage ratios, when the underlying after-tax economic cost may not actually favor Make — this is a documented behavioral bias in corporate capital allocation.

**Key Points**

- Some organizations explicitly incorporate covenant headroom or reported metric targets as a constraint (not the primary objective) in Make-or-Buy decision frameworks — for example, screening out an NPV-superior option if it would breach a binding debt covenant, while still using NPV as the primary ranking criterion among covenant-compliant alternatives.
- Transparency about the distinction between "true economic cost" (NPV/TCO) and "reported financial statement impact" (EBITDA, ratios) is essential to prevent decision-makers from inadvertently substituting a reporting-optics objective for genuine value maximization.

### Common Pitfalls

- **Selecting a Make option primarily because it improves reported EBITDA**, without confirming the underlying after-tax NPV genuinely favors Make once capital costs and their financing are properly accounted for.
- **Ignoring balance sheet and leverage ratio effects entirely**, when these can have real contractual consequences (covenant compliance, credit rating implications) independent of the NPV comparison.
- **Treating EBITDA as equivalent to free cash flow or true economic cost**, when EBITDA's exclusion of depreciation and capital expenditure can materially misstate a capital-intensive option's true cash cost.
- **Failing to disclose financial statement effects transparently to decision-makers**, allowing an implicit, undisclosed bias toward whichever option "looks better" on standard reported metrics.
- **Overlooking the narrowing (but not elimination) of Buy-side balance sheet advantages** under current lease accounting standards, when historically off-balance-sheet operating leases provided a more pronounced EBITDA/leverage advantage than they do today.

### Conclusion

The choice between Make and Buy carries systematic, predictable effects on reported EBITDA, balance sheet composition, and key financial ratios — effects driven by accounting presentation conventions (capitalization versus expensing) rather than by genuine differences in economic value. While the primary Make-or-Buy recommendation should remain grounded in after-tax NPV or EAC analysis, a complete and transparent evaluation should explicitly document these secondary financial statement effects, particularly for organizations operating under debt covenants or performance metrics sensitive to EBITDA, leverage, or return-on-assets calculations.

**Related Topics**

- Capitalization vs Expensing Rules
- After Tax Cash Flow Analysis
- Lease Accounting Under IFRS 16 and ASC 842
- Net Present Value (NPV) as Primary Decision Criterion
- Weighted Average Cost of Capital and Hurdle Rates
- Depreciation Tax Shield
- Lease vs Buy Analysis