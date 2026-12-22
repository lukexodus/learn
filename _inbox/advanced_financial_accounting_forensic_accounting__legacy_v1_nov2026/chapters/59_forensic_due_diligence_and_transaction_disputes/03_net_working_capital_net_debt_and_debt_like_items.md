## Net Working Capital, Net Debt, and Debt Like Items


### Purpose and Framework

In most private M&A transactions the headline price is an **Enterprise Value (EV)**, the value of the operating business independent of its financing. The buyer pays an **Equity Price** to the seller. The two are connected by a series of balance sheet adjustments, which are among the most litigated areas of transaction disputes because small classification or measurement differences move the price dollar for dollar.

$$\text{Equity Price} = EV - \text{Net Debt} - \text{Debt-Like Items} + \left(\text{Closing NWC} - \text{Target NWC}\right)$$

This is the **cash-free, debt-free, normalized working capital** basis. The buyer receives a business with no financial debt, no surplus cash, and a normal level of working capital to fund day-to-day trading.

Forensic accountants are engaged in these matters to:

- Test whether balances at the pricing date are complete, accurate, and properly classified.
- Detect manipulation, such as window dressing before completion.
- Quantify the disputed items and the price effect.
- Support or challenge positions before an independent expert, arbitrator, or court.

**Key Points**

- Every balance sheet item should land in exactly one bucket: cash, financial debt, debt-like, working capital, or none (handled by warranty, indemnity, or insurance).
- Items classified inconsistently between the peg, the completion statement, and the EBITDA used to derive EV are the main source of double counting or leakage.
- Treatment depends on contract wording, governing law, and the accounting framework. The material below describes common practice and is not legal advice.

### Core Definitions

| Term | Definition | Core Question |
| --- | --- | --- |
| Enterprise Value | Value of the operating business, independent of capital structure | What is the business worth on a cash-free, debt-free basis? |
| Net Working Capital (NWC) | Operating current assets less operating current liabilities, excluding cash, debt, and debt-like items | Is the business delivered with enough working capital to operate? |
| Net Debt | Financial borrowings and finance-like obligations less cash and cash equivalents | What is owed to financiers net of free cash? |
| Debt-Like Item | Non-operating or non-recurring obligation, or a finance-like obligation, that will require a cash outflow and is not captured in NWC or Net Debt | Would a rational buyer treat this as a reduction in price? |
| Cash-Like Item | Non-operating asset convertible to cash at or near completion | Is the asset free, accessible, and non-operational? |
| NWC Peg (Target) | Agreed normal level of NWC used as the benchmark for the price adjustment | What level of NWC did the buyer price in? |
| Collar | Band around the peg within which no adjustment is made | Is the variance big enough to trigger an adjustment? |

### Net Working Capital

#### Definition and Formula

$$NWC = \left(AR + Inv + PPD\right) - \left(AP + Acc + DR + OPL\right)$$

Where $AR$ is trade receivables, $Inv$ is inventory, $PPD$ is prepayments and other operating receivables, $AP$ is trade payables, $Acc$ is operating accruals, $DR$ is deferred revenue (if included in NWC), and $OPL$ is other operating payables.

**Reported NWC** is taken directly from the balance sheet. **Adjusted NWC** (diligence-adjusted) removes cash, debt, tax balances, and non-operating or non-recurring items, and corrects errors in cut-off, provisioning, and policy application. Peg and completion NWC must be computed on the same adjusted basis.

#### Typical Inclusions and Exclusions

| Balance | Usual Treatment | Forensic Considerations |
| --- | --- | --- |
| Trade receivables (net of bad debt provision) | Include | Ageing, disputed invoices, credit notes issued after period end, factoring, related-party balances |
| Inventory (net of obsolescence provision) | Include | Count roll-forward, costing method consistency, capitalized overheads, consignment, slow-moving stock |
| Prepayments | Include operating prepayments | Prepaid items with no future benefit to the buyer, such as prepaid transaction costs |
| Trade payables | Include | Cut-off, unrecorded liabilities, stretched payment terms, supplier finance programs |
| Operating accruals | Include recurring accruals | Under-accrual, accrued bonuses (often contested), accrued capex |
| Deferred revenue | Contested (NWC or debt-like) | Cost to serve, multi-year prepayments, revenue recognition policy |
| Income tax and deferred tax | Usually excluded | Handled as debt-like or via tax indemnity |
| VAT, sales tax, payroll taxes | Often included if recurring, but definitions vary | Deferrals and arrears are typically debt-like |
| Intercompany and related-party balances | Settled or excluded at completion | Non-arm's-length terms, unsettled loans |
| Cash, overdrafts, borrowings | Excluded (in Net Debt) | Classification into payables to avoid debt |
| Provisions | Depends on nature | Operating (such as warranty) vs non-recurring (such as restructuring or litigation) |

#### Efficiency Metrics

These ratios help assess whether NWC at a date is representative.

$$DSO = \frac{AR}{\text{Revenue}} \times 365$$



$$DIO = \frac{Inv}{COGS} \times 365$$



$$DPO = \frac{AP}{COGS} \times 365$$



$$CCC = DSO + DIO - DPO$$

Where receivables include sales tax, revenue should be grossed up for consistency. A completion-date $DPO$ that is materially higher than the historical average, or a $DSO$ that is materially lower, are classic indicators of timing manipulation.

#### Setting the Peg

The peg should represent the normal level of NWC the business needs. Common methods:

| Method | Description | Suitable When | Limitations |
| --- | --- | --- | --- |
| Trailing 12-month average | Simple average of monthly adjusted NWC | Stable, low seasonality | Stale if the business has grown or changed |
| Shorter trailing average (3 to 6 months) | Reflects recent run-rate | Rapid growth or recent change | Seasonal distortion |
| Seasonal peg | Different pegs by completion month | Strong seasonality | More negotiation, more complexity |
| Percentage of revenue | $\overline{NWC\%} \times$ forward revenue | Growing or shrinking business | Requires reliable forecast |
| Management or forecast based | Budget-driven | Newly formed or carved-out businesses | Subjectivity |

$$P = \frac{1}{12}\sum_{m=1}^{12} NWC_m$$



$$P_{\text{growth}} = \left(\frac{1}{12}\sum_{m=1}^{12}\frac{NWC_m}{Rev_m^{LTM}}\right) \times Rev^{\text{normalized}}$$

**Collar mechanics.** With peg $P$, closing NWC $N_C$, and collar $c$ (tipping basket):

$$\Delta_{NWC} = \begin{cases} 0 & \text{if } |N_C - P| \le c \\ N_C - P & \text{if } |N_C - P| > c \end{cases}$$

A deductible-style collar adjusts only for the excess beyond $c$. The contract wording determines which applies.

#### Quality of NWC Considerations

- **Seasonality and intra-month swings:** a month-end balance may differ sharply from the monthly average. Daily or weekly data can show the pattern.
- **Non-recurring items:** one-off large orders, customer prepayments, and recoveries distort individual months.
- **Business changes:** acquisitions, disposals, product mix shifts, and changes in credit terms alter normal NWC. Peg data should be pro forma adjusted.
- **Policy consistency:** changes in bad debt, obsolescence, or capitalization policy during the peg period distort the trend.
- **Currency and inflation:** FX moves and price inflation change nominal NWC without changing the working capital need.

### Net Debt

#### Definition

$$\text{Net Debt} = \text{Financial Debt} - \text{Cash and Cash Equivalents}$$

#### Financial Debt Components

| Component | Notes |
| --- | --- |
| Bank loans, term loans, revolving credit drawings | Principal outstanding at completion |
| Bonds, notes, debentures, convertible instruments | Face value or accreted amount, depending on contract |
| Bank overdrafts | Usually included and not netted against unrelated cash unless contractually pooled |
| Accrued and unpaid interest | Through completion date, including capitalized or PIK interest |
| Early repayment and breakage costs | Prepayment fees, swap termination costs, make-whole premiums |
| Finance and capital lease obligations | Depends on lease accounting basis (see below) |
| Shareholder and related-party loans | Typically repaid or deducted at completion |
| Factoring, invoice discounting, receivables securitization | Debt if with recourse or if the receivable is derecognized but risk remains |
| Supplier finance and reverse factoring balances | Debt-like when extended terms are financing in substance |
| Derivative liabilities (hedges) | Mark-to-market on financing hedges |
| Guarantees drawn, letters of credit drawn | Only when drawn or crystallized |

#### Cash Adjustments

Reported cash is rarely equal to cash the buyer can use.

| Adjustment | Direction | Rationale |
| --- | --- | --- |
| Restricted or pledged cash (collateral, escrow, guarantees) | Reduces cash | Not freely available |
| Trapped cash (exchange controls, repatriation tax cost) | Reduces cash (fully or net of cost) | Not freely distributable |
| Outstanding cheques and payments issued but not cleared | Reduces cash | Book cash overstated relative to obligations settled |
| Deposits in transit and uncleared receipts | Increases or neutral | Verify against subsequent bank clearing |
| Cash held on behalf of customers or clients | Reduces cash | Not the company's money |
| Minimum operating cash | Often reduces cash or is argued within NWC | Business cannot operate on zero cash |
| Cash pooling and notional netting | Gross vs net presentation | Offset rights must be assessed |
| Petty cash, cash in tills | Usually included, if verifiable | Often small, but needs counting |

#### Leases

| Framework or Basis | Treatment | Consistency Rule |
| --- | --- | --- |
| IFRS 16 | All qualifying leases recognized as lease liabilities. Rent is replaced by depreciation and interest, so EBITDA is higher | If EBITDA used for valuation is post-IFRS 16, lease liabilities are generally treated as debt-like |
| US GAAP ASC 842 (finance leases) | Finance lease liabilities recognized and treated like debt | Include in net debt |
| US GAAP ASC 842 (operating leases) | Liability on balance sheet, but lease cost remains within operating expense | Typically excluded from net debt if rent remains in EBITDA |
| "Frozen GAAP" or pre-IFRS 16 basis | Operating lease rent stays in EBITDA, and only finance leases are debt | Consistent with pre-IFRS 16 valuation multiples |

The key principle is **consistency between the EBITDA that drives EV and the debt definition**. Treating lease liabilities as debt while valuing on EBITDA that is already burdened by rent double-counts the lease cost.

### Debt-Like Items

#### Evaluation Criteria

An item is a strong candidate for debt-like treatment when most of the following hold:

1. It relates to a period before completion.
2. It is non-recurring, non-operating, or financing in nature.
3. It will probably or certainly require a cash outflow after completion.
4. It is not captured in the NWC definition or the peg.
5. The associated cost has been excluded from adjusted EBITDA (so EV does not already reflect it).
6. It can be measured with reasonable reliability.

#### Categories and Typical Positions

| Category | Examples | Typical Buyer Position | Typical Seller Counter-Position |
| --- | --- | --- | --- |
| Employee-related | Unfunded pension deficit, accrued bonuses, holiday pay, severance, deferred compensation, cash-settled share awards, employer payroll taxes on these | Full amount including employer taxes | Tax-effect, or treat recurring bonuses as NWC |
| Tax | Income tax payable, uncertain tax positions, deferred or arrears tax, VAT deferrals, pre-completion tax audits | Full amount for liabilities relating to pre-completion periods | Cover via tax indemnity, not price |
| Deferred and contingent consideration | Earn-outs, deferred purchase price on prior acquisitions, vendor loan notes | At expected or maximum payable amount | Probability-weighted or fair value |
| Litigation and claims | Settlement agreed or probable losses | Provision plus costs | Covered by warranty or indemnity |
| Transaction-related | Seller advisory fees, change-of-control bonuses, retention payments, D&O tail premium | Full amount if unpaid at completion | Often agreed, but scope disputed |
| Capex-related | Capex creditors, deferred or overdue maintenance capex | Unpaid amounts, and sometimes an underinvestment adjustment | Not a liability, so no adjustment |
| Restructuring and onerous contracts | Committed restructuring, unfavorable contracts | Full cash cost | Business-as-usual cost |
| Asset retirement and environmental | Decommissioning, site restoration, remediation | Discounted or undiscounted cost | Covered by indemnity |
| Customer-related | Customer deposits and refunds due, loyalty and gift card liabilities, deferred revenue cost to serve | Cash received but obligation unsatisfied | Normal NWC component |
| Related-party | Unpaid dividends declared, management fees, unsettled balances | Full amount | Settled at or before completion |
| Aged or stretched payables | Payables beyond normal terms | Overdue amount | Already captured within NWC |
| Derivative and hedging | Out-of-the-money non-financing derivatives | Fair value liability | Operational hedge belongs in NWC |

#### Measurement Bases

| Basis | When Used | Issue |
| --- | --- | --- |
| Book value (carrying amount) | Where accounting basis is accepted | May understate where provisions are aggressive or inadequate |
| Fair value or present value | Long-dated obligations (pensions, earn-outs, AROs) | Discount rate selection |
| Tax-effected (after tax shield) | Deductible items such as pension contributions, bonuses, settlements | Whether the shield is realizable and when |
| Probability-weighted | Contingent items | Subjective probabilities |
| Maximum exposure | Buyer position on uncertain items | Seller will argue over-reach |
| Cost to serve | Deferred revenue | Estimating a margin-free cost |

$$\text{Debt-Like (tax-effected)} = \text{Gross Liability} \times (1 - t)$$

For example, a gross pension deficit of 4.20 with a tax rate $t = 25\%$ gives $4.20 \times 0.75 = 3.15$.

#### Notable Items in More Detail

**Pensions.** Valuation basis (accounting standard, funding basis, or buy-out basis) can produce very different deficits. Contested points include discount rate, tax-effecting, treatment of recurring contributions that are already in EBITDA, and multiemployer withdrawal exposure.

**Deferred revenue.** There are three common approaches: (a) full balance stays in NWC with the peg set accordingly; (b) only the cost to deliver the remaining obligation is debt-like; (c) the entire balance is debt-like (aggressive, mostly buyer-side). The choice interacts with the peg and with the revenue recognition policy.

**Earn-outs and deferred consideration.** The buyer typically wants the amount ultimately payable. The seller may seek probability-weighted fair value. If an earn-out is contingent on employment, it may be compensation rather than consideration.

**Accrued bonuses.** If the annual bonus is a normal recurring accrual and the peg includes it, treating it as debt-like requires restating the peg to exclude it, or else the buyer gets a double deduction.

### Classification Framework and Double Counting

```mermaid
flowchart TD
    A[Identify balance sheet item] --> B{Is it cash or a cash equivalent?}
    B -- Yes --> C{Free and accessible at Completion?}
    C -- Yes --> D[Cash - deduct from debt]
    C -- No --> E[Trapped or restricted - exclude from cash or treat as debt-like]
    B -- No --> F{Is it a borrowing or financing obligation?}
    F -- Yes --> G[Net Debt - financial debt]
    F -- No --> H{Part of the normal recurring trading cycle and included in the peg?}
    H -- Yes --> I[Net Working Capital]
    H -- No --> J{Non-recurring, non-operating or finance-like with probable cash outflow?}
    J -- Yes --> K[Debt-like item - deduct from equity price]
    J -- No --> L[Exclude from price - handle via warranty, indemnity or insurance]
```

**Principles for Avoiding Double Counting**

- **One bucket per item.** An item in debt-like cannot also reduce NWC, and the peg must be built on the same definition as the closing statement.
- **EBITDA consistency.** Let $EV = M \times EBITDA_{adj}$ with multiple $M$.
  - If a cost is added back to $EBITDA_{adj}$ as non-recurring, any unpaid portion at completion should be debt-like.
  - If a cost remains in $EBITDA_{adj}$ as recurring, a debt-like deduction for the same cost double counts it.
- **Peg and closing consistency.** Reclassifying an item between NWC and debt-like requires restating the peg history.
- **Cash vs payables.** Delayed payments pull cash up and payables up. Adjusting both without netting overstates the correction.
- **Wording hierarchy.** Specific inclusions and exclusions in the definitions typically override general catch-all language.

### Price Adjustment Mechanisms

#### Completion Accounts vs Locked Box

| Feature | Completion Accounts | Locked Box |
| --- | --- | --- |
| Price fixed by | Closing balance sheet, adjusted post-completion | Historical balance sheet at a "locked box date" |
| NWC, net debt, debt-like at completion | Measured and trued up | Fixed at the locked box date |
| Economic risk from locked box date | Buyer from completion | Buyer from locked box date (via ticker and leakage protection) |
| Dispute focus | Accounting policies, measurement, classification | Leakage definition and permitted leakage |
| Seller protection from manipulation | Buyer verifies closing numbers | Buyer relies on leakage covenants and warranties |

For a locked box, the seller may be compensated through a **ticker** (a daily or periodic equity return):

$$\text{Ticker} = P_{eq} \times r \times \frac{d}{365}$$

where $P_{eq}$ is the equity price, $r$ is the annual rate agreed, and $d$ is the days from the locked box date to completion. **Leakage** (value extracted by the seller side, such as dividends, fees, and unusual payments between the locked box date and completion) is typically recoverable pound for pound or dollar for dollar.

#### Completion Accounts Timeline

```mermaid
sequenceDiagram
    participant S as Seller
    participant B as Buyer
    participant E as Independent Expert
    S->>B: Estimated completion statement before Completion
    Note over S,B: Price paid on estimates
    B->>S: Draft completion accounts within agreed days
    S->>B: Notice of disagreement within agreed days
    B->>S: Negotiation period
    S->>E: Unresolved items referred
    B->>E: Unresolved items referred
    E->>S: Determination on disputed items only
    E->>B: Determination on disputed items only
    Note over S,B: Cash true-up payment
```

#### Accounting Principles Hierarchy

Purchase agreements typically rank the standards for preparing the completion statement. A common structure:

1. **Specific policies** set out in the agreement (highest priority).
2. **Consistency** with the accounting policies and practices applied in a reference set of accounts.
3. **Applicable GAAP** (IFRS, US GAAP, local GAAP) to the extent not addressed by 1 and 2.

Disputes frequently arise over **whether consistency overrides GAAP** when the historical practice itself is non-compliant, and over **whether a change in estimate is a legitimate update or a disguised policy change**.

#### Subsequent Events and Hindsight

- Under IAS 10 and ASC 855, events after the balance sheet date that provide evidence of conditions existing at that date are "adjusting" (recognized), and events reflecting conditions arising afterward are "non-adjusting" (disclosed).
- Contracts specify a **look-back window** (for example, information available until the completion statement is delivered). Whether information arriving after completion can be used is a frequent point of contention.

#### Drafting Points That Drive Disputes

- Definition of "Indebtedness" with broad catch-alls (such as "any other obligation of a financial nature").
- Cut-off time of completion (for example, end of the day before completion) and treatment of transactions on the completion date itself.
- Treatment of cash sweeps, loan repayments, and bonus payments made on completion.
- Whether an illustrative NWC statement is attached and whether it prevails over text.
- Express "no double counting" clause.
- Permitted vs prohibited use of hindsight.
- Whether the expert acts as **expert** (narrow, final, limited review) or **arbitrator** (full reasoned process with appeal limits).

### Forensic Analysis and Red Flags

#### Common Manipulation Patterns

| Pattern | Mechanism | Detection |
| --- | --- | --- |
| Accelerated collections | Discounts for early payment, collection pushes before completion | Period-end spikes in cash receipts, unusual credit terms |
| Delayed disbursements | Holding payments until after completion | Post-completion payment surges, rising DPO |
| Channel stuffing and early shipment | Pulling revenue forward | Large period-end sales, high post-period returns and credit notes |
| Bill-and-hold | Recognition without delivery | Warehouse and shipping records |
| Receivables and inventory under-provisioning | Understated bad debt or obsolescence | Ageing, subsequent write-offs, sell-through analysis |
| Under-accrual or unrecorded liabilities | Omitted invoices, bonuses, or settlements | Search for unrecorded liabilities, legal letters |
| Capex deferral | Delaying maintenance to boost cash | Capex vs depreciation, asset condition review |
| Reclassifying debt as payables | Supply chain finance or extended terms | Terms analysis, bank or platform confirmations |
| Off-balance sheet financing | Factoring, sale-leaseback, guarantees | Contract review, board minutes, bank confirmations |
| Cash window dressing | Round-trip transfers, kiting, temporary related-party deposits | Bank reconciliation, transfer testing around cut-off |
| Provision release | Releasing reserves to inflate NWC or EBITDA | Roll-forward of provisions, journal entry testing |
| Policy drift | Gradual change in estimates | Compare methodology across periods |

#### Procedures

1. **Reconciliations:** bank to ledger, sub-ledger to general ledger, intercompany to counterpart.
2. **Cut-off testing:** sales, purchases, receipts, and disbursements for several days either side of the pricing date.
3. **Search for unrecorded liabilities:** examine subsequent payments (typically 60 to 90 days after the pricing date).
4. **Ageing analysis and subsequent receipts:** test recoverability.
5. **Inventory:** count observation, roll-forward or roll-back, net realizable value, movement analysis.
6. **Debt confirmation and covenant review:** loan agreements, side letters, waivers, hedging contracts.
7. **Contract review:** change-of-control, earn-out, retention, guarantee, and take-or-pay clauses.
8. **Board minutes and legal correspondence:** claims, regulatory matters, tax audits.
9. **Journal entry analytics:** manual entries near period end, round amounts, reversals shortly after completion.
10. **Monthly and daily trend analysis:** identify unusual movements around the pricing date.

**Example (illustrative SQL for subsequent disbursement testing)**

Table and column names are hypothetical and must be adapted to the actual ERP schema.

```sql
-- Payments made after the pricing date that relate to services or goods
-- received on or before the pricing date and absent from the payables ledger.
SELECT d.vendor_id,
       d.invoice_no,
       d.payment_date,
       d.service_period_end,
       d.amount
FROM ap_disbursements d
LEFT JOIN ap_ledger_at_completion l
       ON l.vendor_id = d.vendor_id
      AND l.invoice_no = d.invoice_no
WHERE d.payment_date BETWEEN DATE '2026-10-01' AND DATE '2026-12-31'
  AND d.service_period_end <= DATE '2026-09-30'
  AND l.invoice_no IS NULL
ORDER BY d.amount DESC;
```

### Worked Example

**Example**

Target Co is acquired on a cash-free, debt-free basis at a headline EV of 120.00 (all amounts in millions of the transaction currency). The pricing date is 30 September 2026. The peg is the trailing 12-month average of adjusted monthly NWC.

#### Peg Calculation

| Month | Oct-25 | Nov-25 | Dec-25 | Jan-26 | Feb-26 | Mar-26 | Apr-26 | May-26 | Jun-26 | Jul-26 | Aug-26 | Sep-26 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Adjusted NWC | 14.2 | 15.1 | 16.4 | 15.8 | 14.9 | 14.5 | 14.0 | 13.8 | 14.3 | 14.6 | 15.0 | 15.4 |

$$P = \frac{178.0}{12} = 14.83$$

#### Closing NWC: Seller Draft vs Buyer Adjusted

| Line | Seller | Buyer Adjustment | Buyer |
| --- | --- | --- | --- |
| Trade receivables (net) | 21.50 | (0.60) additional provision on aged disputed balances | 20.90 |
| Inventory (net) | 12.30 | (0.45) obsolescence per existing policy | 11.85 |
| Prepayments and other receivables | 2.10 | – | 2.10 |
| Trade payables | (13.40) | – | (13.40) |
| Accruals | (5.30) | (0.35) goods received not invoiced (cut-off) | (5.65) |
| Deferred revenue | (1.80) | – | (1.80) |
| **NWC** | **15.40** | **(1.40)** | **14.00** |

NWC adjustment: seller $15.40 - 14.83 = +0.57$; buyer $14.00 - 14.83 = -0.83$.

#### Net Debt

| Item | Seller | Buyer |
| --- | --- | --- |
| Term loan | 28.00 | 28.00 |
| Revolving credit facility | 6.50 | 6.50 |
| Finance lease liabilities | 2.20 | 2.20 |
| Accrued interest | 0.35 | 0.35 |
| Shareholder loan | 3.00 | 3.00 |
| Early repayment fee (1.0% of term loan) | – | 0.28 |
| Gross debt | 40.05 | 40.33 |
| Cash (buyer: 9.80 less 0.90 restricted less 0.40 outstanding payments) | (9.80) | (8.50) |
| **Net debt** | **30.25** | **31.83** |

#### Debt-Like Items

| Item | Seller | Buyer |
| --- | --- | --- |
| Unfunded pension deficit (seller tax-effected at 25% on 4.20) | 3.15 | 4.20 |
| Accrued bonuses (excluded from the NWC definition; seller argues not Indebtedness) | – | 1.10 |
| Income tax payable | 1.60 | 1.60 |
| Deferred consideration on prior acquisition | 2.00 | 2.00 |
| Litigation provision (probable loss) | – | 0.75 |
| Unpaid seller transaction costs and change-of-control payments | 1.40 | 1.40 |
| Capex creditors | – | 0.50 |
| Payables stretched beyond normal terms | – | 0.70 |
| **Total** | **8.15** | **12.25** |

The buyer's 0.70 for stretched payables is claimed as debt-like **instead of** an NWC adjustment. Making both claims would double count.

#### Equity Price Bridge

|  | Seller | Buyer |
| --- | --- | --- |
| Enterprise Value | 120.00 | 120.00 |
| Less: Net Debt | (30.25) | (31.83) |
| Less: Debt-Like Items | (8.15) | (12.25) |
| NWC adjustment | +0.57 | (0.83) |
| **Equity Price** | **82.17** | **75.09** |

Disputed amount: $82.17 - 75.09 = 7.08$.

| Source of Gap | Amount |
| --- | --- |
| NWC ($0.57 - (-0.83)$) | 1.40 |
| Net debt (breakage 0.28, restricted cash 0.90, outstanding payments 0.40) | 1.58 |
| Debt-like (pension 1.05, bonuses 1.10, litigation 0.75, capex 0.50, stretched payables 0.70) | 4.10 |
| **Total** | **7.08** |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 380" width="680" height="380" role="img">
<title>Seller Draft EV to Equity Bridge (svg_diagram)</title>
<text x="340" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Seller Draft EV to Equity Bridge, USD m (svg_diagram)</text>
<line x1="30" y1="330" x2="650" y2="330" stroke="currentColor" stroke-width="1" />
<rect x="40" y="90" width="80" height="240" fill="#4a6fa5" />
<rect x="170" y="90" width="80" height="60.5" fill="#c0504d" />
<rect x="300" y="150.5" width="80" height="16.3" fill="#c0504d" />
<rect x="430" y="165.66" width="80" height="1.14" fill="#4f9d69" />
<rect x="560" y="165.66" width="80" height="164.34" fill="#4a6fa5" />
<line x1="120" y1="90" x2="170" y2="90" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="250" y1="150.5" x2="300" y2="150.5" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="380" y1="166.8" x2="430" y2="166.8" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="510" y1="165.66" x2="560" y2="165.66" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<text x="80" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">120.00</text>
<text x="210" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">(30.25)</text>
<text x="340" y="144" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">(8.15)</text>
<text x="470" y="158" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">+0.57</text>
<text x="600" y="158" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">82.17</text>
<text x="80" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Enterprise Value</text>
<text x="210" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Net Debt</text>
<text x="340" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Debt-Like Items</text>
<text x="470" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">NWC Adjustment</text>
<text x="600" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Equity Price</text>
</svg>

#### Reproducing the Bridge in Code

```python
from statistics import mean

monthly_nwc = [14.2, 15.1, 16.4, 15.8, 14.9, 14.5, 14.0, 13.8, 14.3, 14.6, 15.0, 15.4]
peg = round(mean(monthly_nwc), 2)

def bridge(ev, nwc_closing, peg, debt, cash, debt_like):
    net_debt = sum(debt.values()) - cash
    dl_total = sum(debt_like.values())
    nwc_adj = nwc_closing - peg
    equity = ev - net_debt - dl_total + nwc_adj
    return {
        "net_debt": round(net_debt, 2),
        "debt_like": round(dl_total, 2),
        "nwc_adj": round(nwc_adj, 2),
        "equity": round(equity, 2),
    }

EV = 120.00

seller_debt = {"term_loan": 28.00, "rcf": 6.50, "finance_leases": 2.20,
               "accrued_interest": 0.35, "shareholder_loan": 3.00}
buyer_debt = {**seller_debt, "breakage_fee": 0.28}

seller_dl = {"pension_tax_effected": 3.15, "income_tax": 1.60,
             "deferred_consideration": 2.00, "transaction_costs": 1.40}
buyer_dl = {"pension_gross": 4.20, "bonuses": 1.10, "income_tax": 1.60,
            "deferred_consideration": 2.00, "litigation": 0.75,
            "transaction_costs": 1.40, "capex_creditors": 0.50,
            "stretched_payables": 0.70}

s = bridge(EV, 15.40, peg, seller_debt, 9.80, seller_dl)
b = bridge(EV, 14.00, peg, buyer_debt, 9.80 - 0.90 - 0.40, buyer_dl)

print("Peg:   ", peg)
print("Seller:", s)
print("Buyer: ", b)
print("Gap:   ", round(s["equity"] - b["equity"], 2))
```

**Output**

```text
Peg:    14.83
Seller: {'net_debt': 30.25, 'debt_like': 8.15, 'nwc_adj': 0.57, 'equity': 82.17}
Buyer:  {'net_debt': 31.83, 'debt_like': 12.25, 'nwc_adj': -0.83, 'equity': 75.09}
Gap:    7.08
```

The figures are illustrative. Floating-point formatting may vary slightly by environment, and a production tool should use decimal arithmetic.

### Dispute Resolution Considerations

#### Typical Dispute Themes

- Whether an item is within the Indebtedness or NWC definition or falls under a general catch-all.
- Whether a policy is applied **consistently** or the preparer changed an estimate or method.
- Whether an issue is an **error** (correctable) or a **judgment** (not reopened).
- Use of **hindsight** and subsequent events.
- Measurement basis (book, fair value, tax-effected, probability-weighted).
- Peg composition and whether a different classification requires restating it.
- Cut-off precision on the completion date.

#### Expert Determination vs Arbitration

| Aspect | Expert Determination | Arbitration or Litigation |
| --- | --- | --- |
| Scope | Limited to referred accounting items | Broad, including contract interpretation and claims |
| Process | Streamlined and fast, often without hearings | Formal pleadings, disclosure, hearings |
| Finality | Usually binding absent manifest error or departure from mandate | Subject to appeal rights under governing law or rules |
| Reasoning | May be summary | Reasoned award or judgment |
| Typical use | Price adjustment mechanics | Breach of warranty, fraud, interpretation |

Jurisdictions differ on how far a court or tribunal will review an expert's work and on whether a price adjustment can be used to challenge the GAAP compliance of historical practices. Delaware decisions such as *Chicago Bridge & Iron Co. N.V. v. Westinghouse Electric Co. LLC* (Del. 2017) and *Penton Business Media Holdings v. Informa* (Del. Ch. 2018), and English authority on the limits of challenging expert determinations (for example *Jones v Sherwood Computer Services plc*), are commonly cited in practitioner literature. [Unverified] The characterizations of these authorities should be confirmed with counsel, and the analysis does not substitute for legal advice.

#### Preparing Evidence

- Build a **walk** from each party's equity price to the other's, itemized by contract clause.
- Link each item to source documents, contract wording, accounting policy evidence, and sensitivity of the outcome to alternative treatments.
- Separate **entitlement** (does the clause cover the item?) from **quantum** (how much?).
- Document the hierarchy-of-principles analysis for each contested item.
- Present sensitivities for items turning on judgment, such as discount rate or probability.

### Common Pitfalls

- Setting the peg from reported rather than adjusted NWC.
- Peg and completion statement prepared with different definitions.
- Treating deferred revenue, bonuses, or provisions in both NWC and debt-like.
- Ignoring the lease accounting basis relative to the EBITDA used for the multiple.
- Netting trapped or restricted cash.
- Failing to tax-effect (or tax-effecting without confirming usability of the deduction).
- Overlooking off-balance sheet financing, supplier finance, and factoring.
- Relying on a catch-all definition without testing it against specific inclusions and exclusions.
- Failing to freeze evidence early, such as bank statements, post-completion payments, and email correspondence.

**Conclusion**

Net working capital, net debt, and debt-like items convert a headline enterprise value into a final equity price. Forensic work in this area depends on disciplined classification (one bucket per item), consistency between the peg, the completion statement, and the EBITDA behind the multiple, and rigorous testing of cut-off, completeness, and measurement. Most large disputes trace back to ambiguous definitions, accounting policy hierarchy conflicts, and timing manipulation around the pricing date. A structured bridge from each side's position, supported by source evidence and contract wording, is the central tool for resolving or litigating them.

**Related Topics**

- Quality of Earnings and Adjusted EBITDA Normalization
- Locked Box Mechanisms, Leakage, and Ticker Calculations
- Accounting Principles Hierarchy: Specific Policies, Consistency, and GAAP
- Earn-Out Structures and Disputes
- Pension and Post-Retirement Obligation Valuation in Deals
- Lease Accounting (IFRS 16 and ASC 842) in Transaction Pricing
- Supplier Finance Arrangements and Disclosure Requirements
- Revenue Recognition and Deferred Revenue in Pricing
- Window Dressing, Channel Stuffing, and Period-End Manipulation
- Expert Determination, Arbitration, and Expert Witness Reporting
- Representations, Warranties, Indemnities, and W&I Insurance Interplay
- Purchase Price Allocation and Post-Acquisition Accounting