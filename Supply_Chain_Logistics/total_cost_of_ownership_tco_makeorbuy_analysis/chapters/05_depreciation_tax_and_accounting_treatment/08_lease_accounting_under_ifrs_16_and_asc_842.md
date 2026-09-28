## Lease Accounting Under IFRS 16 and ASC 842

### Overview

IFRS 16 and ASC 842 are the current international and U.S. lease accounting standards, both requiring lessees to recognize substantially all leases on the balance sheet as a right-of-use (ROU) asset paired with a corresponding lease liability. For Make-or-Buy analysis, these standards are directly relevant whenever a Buy option involves leasing equipment, facilities, or other assets rather than direct capital purchase — the balance sheet and cash flow mechanics of a lease now closely resemble those of an owned, financed asset, which has implications for how "Buy via lease" should be modeled relative to "Make via outright purchase."

**Key Points**

- Both standards require lessees to recognize a right-of-use asset and a corresponding lease liability at lease commencement for virtually all leases, eliminating most off-balance-sheet operating lease treatment that existed under prior standards.
- IFRS 16 applies internationally under IFRS reporting; ASC 842 applies to U.S. GAAP reporting entities — while conceptually aligned, the two standards differ in specific mechanics, particularly regarding lessee expense recognition patterns.
- These standards govern financial reporting treatment; the underlying cash flow economics of a lease (actual payment timing and amounts) are unaffected by the accounting standard and remain the correct basis for Make-or-Buy NPV/TCO cash flow analysis — but the accounting treatment affects reported earnings and balance sheet metrics that may matter for other decision-making purposes (covenants, capital ratios, etc.).

### Core Recognition Mechanics

At lease commencement, a lessee recognizes:

$$Lease\ Liability = PV(Future\ Lease\ Payments)$$

The lease liability is initially measured at the present value of lease payments not yet paid at the commencement date, discounted using the rate implicit in the lease (or, if that rate cannot be readily determined, the lessee's incremental borrowing rate).

The right-of-use asset is initially measured as:

$$ROU\ Asset = Lease\ Liability + Prepaid\ Lease\ Payments + Initial\ Direct\ Costs - Lease\ Incentives\ Received$$

**Key Points**

- Under IFRS 16, if the lease agreement requires the lessee to dismantle, remove, or restore the underlying asset, the estimated restoration costs must be included in the ROU asset calculation — this provision applies when the lease explicitly requires restoration, a constructive obligation exists based on past practice, or legal/regulatory requirements mandate it.
- ASC 842 handles this differently: it does not require these dismantling/restoration costs to be included in the ROU asset, instead accounting for them separately under a distinct asset retirement obligation standard — a specific point of divergence between the two frameworks relevant to lease-based Make-or-Buy comparisons involving assets with end-of-lease restoration requirements.

### Key Structural Difference: Single Model vs. Dual Model

| Aspect | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Lessee lease classification | Single model — virtually all leases treated as finance leases | Dual model — leases classified as either operating or finance leases |
| Expense recognition pattern | Effectively front-loaded (interest expense declines over time on the lease liability, combined with straight-line ROU asset depreciation) | Operating leases: straight-line total lease expense over the term; finance leases: front-loaded, similar to IFRS 16 |
| Balance sheet presentation | Lease liability and ROU asset, no separate operating/finance distinction | Both lease types on balance sheet, but expense recognition and liability classification differ |
| Exemptions | Short-term leases (≤12 months) and low-value asset leases (commonly cited threshold around $5,000 equivalent) | Short-term lease exemption available; no explicit low-value asset exemption under U.S. GAAP |

**Key Points**

- Under IFRS 16's single model, all recognized leases follow a finance-lease-like pattern, whereas ASC 842 preserves a distinction between operating leases (straight-line expense, more closely resembling the historical operating lease expense pattern for income statement purposes) and finance leases (front-loaded expense pattern) — this means the same lease can produce a different reported expense pattern depending on which standard the reporting entity follows.
- For a multinational entity or one whose Make-or-Buy analysis must consider financial statement optics under both frameworks, the ASC 842 operating-lease classification generally produces income statement results closer to legacy "off-balance-sheet" treatment (straight-line expense) despite the lease liability still appearing on the balance sheet, while IFRS 16's single model does not offer this straight-line option for lessees.

### Relevance to Make-or-Buy Analysis: Cash Flow vs. Accounting Treatment

```mermaid
flowchart TD
    A[Buy option structured
as a lease] --> B[Determine actual lease
payment schedule -
the true cash flow basis]
    A --> C[Determine applicable
accounting treatment
IFRS 16 or ASC 842]
    B --> D[Use actual payment
timing and amounts for
NPV/TCO cash flow model]
    C --> E[Recognize ROU asset and
lease liability for financial
reporting and covenant purposes]
    D --> F[Make-or-Buy cash flow
comparison unaffected by
accounting standard choice]
    E --> G[Reported balance sheet
metrics affected - relevant
for debt covenants, ratios]
    F --> H[Primary basis for
Make-or-Buy decision]
    G --> I[Secondary consideration:
financial statement impact]
```

**Key Points**

- A critical distinction for TCO/Make-or-Buy practitioners: the underlying economic cash flows of a lease (what is actually paid, and when) are entirely unaffected by which accounting standard applies or how the lease is classified — NPV and TCO analysis should be built from the actual contractual payment schedule, not from the accounting expense recognition pattern.
- However, because both standards now require lease liabilities on the balance sheet, a "Buy via lease" option no longer offers the off-balance-sheet financing appearance it may have had under prior lease accounting standards — this can affect the comparison to a "Make via purchase" (or debt-financed purchase) option from a balance sheet leverage and covenant perspective, even though the underlying cash flow economics for Make-or-Buy NPV purposes are unchanged.

### Worked Example — Right-of-Use Asset and Liability Calculation

**Illustrative lease:** 5-year equipment lease, $80,000 annual payment (paid at year-end), no purchase option, implicit rate 6%.

Lease liability = present value of five $80,000 payments discounted at 6%:

$$Lease\ Liability = \sum_{t=1}^{5} \frac{80{,}000}{(1.06)^t} = 80{,}000 \times 4.2124 = \$336{,}992$$

Assuming no initial direct costs or incentives, the ROU asset is initially recognized at the same amount: $336,992.

**Key Points**

- This example uses payment at year-end for simplicity; many real-world lease calculations (as illustrated in industry guidance) use payments at the start of each period (annuity due), which changes the discount factor structure — the specific payment timing convention in the actual lease agreement must be used, not assumed.
- The ROU asset is subsequently depreciated (typically straight-line over the lease term or useful life, whichever is appropriate) while the lease liability is reduced through an effective-interest method, with interest expense recognized separately — this produces the two standards' differing income statement patterns described above.

### Implications for the Make-or-Buy Decision Itself

- **NPV/TCO comparison remains cash-flow based**: The actual lease payment schedule, not the ROU asset/liability accounting entries, is what belongs in a Make-or-Buy NPV or EAC model — see Net Present Value and Equivalent Annual Cost and Annualized Comparisons for the correct treatment.
- **Discount rate consideration**: The rate implicit in the lease (used for ROU asset/liability accounting purposes) is a specific, contractually-derived rate and may differ from the discount rate appropriate for the broader Make-or-Buy NPV comparison (which should reflect the risk of the specific cash flow stream per Discount Rate Selection) — these two rates serve different purposes and should not be conflated.
- **Balance sheet and covenant effects**: Because both standards now require lease liabilities on the balance sheet, a lease-based Buy option's effect on reported leverage ratios, debt covenants, and other balance-sheet-based metrics should be considered as a supplementary decision factor alongside (not instead of) the primary NPV/TCO cash flow comparison.
- **Tax treatment remains separate**: Lease accounting standards govern financial reporting; the tax treatment of lease payments (fully deductible operating expense in most cases, versus the capitalized/depreciated treatment of an owned asset) follows applicable tax law, which may or may not align with the financial reporting classification (see Capitalization vs Expensing Rules and After Tax Cash Flow Analysis).

**Key Points**

- Analysts should maintain clear separation between the *accounting* treatment of a lease (which affects financial statement presentation) and the *cash flow* and *tax* treatment (which drive the actual Make-or-Buy NPV/TCO analysis) — conflating these can lead to using the wrong figures (e.g., ROU asset depreciation) in place of actual cash lease payments in a TCO model.
- The specific low-value asset exemption threshold, short-term lease exemption terms, and other detailed provisions are subject to standard-setter clarification and potential updates; current specific dollar thresholds and detailed criteria should be verified against the applicable current standard text for the reporting framework in use. [Unverified — specific numeric thresholds (e.g., low-value asset exemption amounts) and detailed exemption criteria should be confirmed against the current, applicable version of IFRS 16 or ASC 842 and any jurisdiction-specific interpretive guidance.]

### Common Pitfalls

- **Using ROU asset depreciation and imputed interest expense (accounting figures) as the cash flow basis for Make-or-Buy NPV analysis**, rather than the actual contractual lease payment schedule.
- **Assuming a lease-based Buy option is "off-balance-sheet"** under current standards, when both IFRS 16 and ASC 842 now require most leases to be recognized on the balance sheet.
- **Conflating the lease's implicit discount rate** (used for ROU asset/liability accounting measurement) **with the discount rate appropriate for the broader Make-or-Buy NPV comparison**, which should reflect the risk characteristics of the decision being evaluated.
- **Assuming IFRS 16 and ASC 842 produce identical expense recognition patterns**, when ASC 842's dual operating/finance lease model can produce a materially different (straight-line) income statement pattern compared to IFRS 16's single finance-lease-like model.
- **Overlooking jurisdiction/framework-specific exemptions** (short-term leases, low-value assets) without verifying current applicable thresholds and criteria.

### Conclusion

IFRS 16 and ASC 842 fundamentally changed lease accounting by requiring lessees to recognize a right-of-use asset and lease liability on the balance sheet for virtually all leases, eliminating most historical off-balance-sheet operating lease treatment. For Make-or-Buy TCO analysis, the essential principle is that these standards govern financial reporting presentation, not the underlying economic cash flows — the actual contractual lease payment schedule remains the correct input for NPV and EAC-based Make-or-Buy comparisons, while the accounting treatment itself becomes a secondary consideration relevant primarily to balance sheet, leverage, and covenant implications of choosing a lease-structured Buy option.

**Related Topics**

- Equivalent Annual Cost and Annualized Comparisons
- Net Present Value (NPV) as Primary Decision Criterion
- After Tax Cash Flow Analysis
- Capitalization vs Expensing Rules
- Discount Rate Selection for Cash Flows of Differing Risk
- Lease-vs-Buy Financial Modeling
- Weighted Average Cost of Capital and Hurdle Rates