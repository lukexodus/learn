## Foreign Currency Transactions and Monetary versus Nonmonetary Items


### Scope and Purpose

A **foreign currency transaction** is a transaction that is denominated, or requires settlement, in a currency other than the entity's functional currency. Accounting for these transactions rests on one classification decision: whether each resulting balance is **monetary** or **nonmonetary**. That decision determines which exchange rate is applied at each reporting date and whether exchange differences reach profit or loss.

This reference covers:

- Functional currency determination and exchange rate terminology
- The IFRS (IAS 21, IFRIC 22) and US GAAP (ASC 830) frameworks
- The monetary versus nonmonetary test and its gray areas
- Worked journal entries for payables, receivables, borrowings, inventory, advances, and fair-value investments
- Intragroup balances and net investment exceptions
- IFRS versus US GAAP differences
- Forensic accounting techniques for detecting foreign currency manipulation

> Accounting treatments below reflect the standards as generally understood at the time of writing. Application can vary by jurisdiction, standard version, and entity-specific facts, so confirm against the currently effective text.

### Foundational Concepts

**Functional currency.** The currency of the primary economic environment in which the entity operates. Every entity measures its own transactions in this currency.

**Presentation currency.** The currency in which financial statements are presented. It may differ from the functional currency. Translating a foreign operation's results into a presentation currency is a separate process, called translation, from the transaction accounting covered here.

**Foreign currency.** Any currency other than the entity's functional currency.

**Exchange rate vocabulary:**

| Term | Definition | Typical use |
| --- | --- | --- |
| Spot rate | Rate for immediate delivery | Initial recognition |
| Closing rate | Spot rate at the end of the reporting period | Retranslating monetary items |
| Historical rate | Rate on the date a transaction or item was originally recognized | Nonmonetary items at cost |
| Average rate | Mean rate over a period | Practical approximation for transactions when rates do not fluctuate significantly |
| Forward rate | Contractual rate for future delivery | Derivatives and hedge accounting |

**Quotation convention used in this reference.** Rates are expressed as units of functional currency per one unit of foreign currency (direct quotation). For a USD-functional entity dealing in EUR, a rate of 1.10 means USD 1.10 per EUR 1.

**Exchange difference formula.** For a foreign currency amount $FC$ moving from rate $S_0$ to rate $S_1$:

$$\Delta = FC \times (S_1 - S_0)$$

- For a monetary **asset**, $\Delta > 0$ is a gain.
- For a monetary **liability**, $\Delta > 0$ is a loss.

### Governing Standards

| Framework | Source | Core content |
| --- | --- | --- |
| IFRS | IAS 21 *The Effects of Changes in Foreign Exchange Rates* | Functional currency, initial recognition, subsequent measurement, exchange differences, translation |
| IFRS | IFRIC 22 *Foreign Currency Transactions and Advance Consideration* | Which rate applies when advance payments are received or paid |
| IFRS | IFRS 9 *Financial Instruments* | Derivatives and hedge accounting; classification of debt and equity instruments at fair value; embedded derivatives |
| IFRS | IAS 29 *Financial Reporting in Hyperinflationary Economies* | Restatement when the functional currency is hyperinflationary |
| IFRS | Amendments to IAS 21, *Lack of Exchangeability* | Estimating a spot rate when a currency cannot be exchanged (effective for annual periods beginning on or after 1 January 2025) |
| US GAAP | ASC 830 *Foreign Currency Matters* (especially 830-20 on transactions) | Functional currency, remeasurement, transaction gains and losses |
| US GAAP | ASC 815 / ASC 321 / ASC 320 | Derivatives and hedging; equity securities; debt securities |

### Functional Currency Determination

Functional currency must be determined before any transaction can be classified as "foreign."

**IAS 21 primary indicators** (the currency that mainly influences):

1. Sales prices of goods and services
2. Labor, material, and other costs of providing goods and services

**IAS 21 secondary indicators:**

- The currency in which financing is raised
- The currency in which operating receipts are retained
- For a foreign operation, its degree of autonomy, the volume of intragroup transactions, whether its cash flows directly affect the parent's, and whether its cash flows are sufficient to service its debt

**US GAAP (ASC 830-10-55-5) economic indicators:** cash flow, sales price, sales market, expense, financing, and intra-entity transactions and arrangements.

Functional currency is not a free choice. It is determined from facts and applied consistently. A change is accounted for prospectively and only when underlying conditions change.

### The Accounting Model: Two-Transaction Approach

Under both IFRS and US GAAP, a foreign currency purchase or sale on credit is treated as two events:

1. **The operating transaction** (purchase, sale, borrowing), recorded at the spot rate on the transaction date.
2. **The financing/settlement decision**, which exposes the entity to exchange rate changes until the monetary balance is settled.

Exchange differences from the second event are generally recognized in profit or loss. They are **not** added to the cost of the purchased asset or deducted from the sales revenue, so the recorded cost or revenue stays fixed at the transaction-date rate. The rival one-transaction approach, which adjusts cost or revenue for later rate movements, is not used. IAS 23 has a narrow exception for borrowing costs, noted in the comparison table below.

```mermaid
flowchart TD
    A[Identify functional currency of entity] --> B{Transaction denominated in a different currency?}
    B -- No --> Z[Record in functional currency]
    B -- Yes --> C[Initial recognition at spot rate on transaction date]
    C --> D{At reporting date: classify item}
    D -- Monetary --> E[Retranslate at closing rate]
    D -- Nonmonetary at historical cost --> F[Keep historical rate]
    D -- Nonmonetary at fair value --> G[Translate at rate on date fair value measured]
    E --> H[Exchange difference to profit or loss unless an exception applies]
    G --> I[FX component follows where the fair value change is recognized]
    F --> J[No exchange difference except via NRV or impairment comparison]
    H --> K[Settlement: difference between settlement rate and last carrying rate to profit or loss]
```

### Monetary versus Nonmonetary Items

#### Definition

Under IAS 21, **monetary items** are units of currency held, plus assets and liabilities to be received or paid in a **fixed or determinable number of units of currency**. The essential feature is a right to receive, or an obligation to deliver, a fixed or determinable number of currency units. US GAAP uses an equivalent concept: amounts fixed in terms of currency units by contract or otherwise. **Nonmonetary items** lack that feature. Their ultimate monetary value depends on prices, use, or future economic events.

#### Classification Test

Ask: *"Will the entity receive or pay a fixed or determinable number of currency units, regardless of price changes in the underlying item?"*

- **Yes:** monetary. Retranslate at the closing rate.
- **No:** nonmonetary. Measure at the historical rate if carried at cost, or at the rate on the date fair value was determined if carried at fair value.

#### Classification Table

| Item | Classification | Rationale |
| --- | --- | --- |
| Cash and bank deposits | Monetary | Units of currency held |
| Trade receivables and payables | Monetary | Fixed settlement amount |
| Loans and bonds payable | Monetary | Fixed principal and interest |
| Lease liabilities | Monetary | Fixed or determinable payments |
| Accrued expenses payable in cash | Monetary | Cash obligation |
| Dividends payable in cash | Monetary | Fixed cash obligation once recognized |
| Employee benefits payable in cash; provisions to be settled in cash | Monetary | Cash settlement |
| Debt instruments at FVOCI or amortized cost | Monetary | Fixed or determinable cash flows |
| Inventories | Nonmonetary | Value depends on market prices |
| Property, plant, and equipment | Nonmonetary | Recovered through use |
| Right-of-use assets | Nonmonetary | Right to use an asset |
| Intangible assets and goodwill | Nonmonetary | No fixed currency claim |
| Equity investments | Nonmonetary | Residual interest |
| Investments in associates and joint ventures | Nonmonetary | Equity-type interests |
| Prepaid expenses and advances to suppliers for goods or services | Nonmonetary | Settled by delivery of goods or services |
| Contract liabilities and deferred income | Nonmonetary | Settled by delivering goods or services |
| Share capital and other equity | Nonmonetary | Equity items |
| Provisions settled by delivering a nonmonetary asset | Nonmonetary | No fixed currency settlement |

#### Gray Areas Requiring Judgment

| Item | Considerations |
| --- | --- |
| Convertible bonds | Split accounting: the liability component is monetary and the equity component is nonmonetary. |
| Deferred tax assets and liabilities | IAS 21 does not provide an explicit classification; practice varies. [Inference] Many entities measure deferred tax in the functional currency of the entity to which it relates, so the monetary label matters less than the underlying temporary difference. |
| Contract assets | Classification depends on whether the right is to a fixed or determinable amount of consideration. [Inference] Practice varies. |
| Cash-settled share-based payment liabilities | The settlement amount depends on share price and is variable. [Inference] Treatment depends on the entity's accounting policy and facts. |
| Deposits and security deposits | Refundable cash deposits are monetary. Deposits that will be applied against the price of goods or services are generally nonmonetary. |
| Derivatives | Generally outside IAS 21 and measured under IFRS 9 (or ASC 815); hedge accounting rules govern the exchange component. |
| Commodities and precious metals held as inventory | Nonmonetary. |

#### Related Rules on Carrying Amounts

When a nonmonetary item is carried at the lower of two amounts, **each amount is translated at its own appropriate rate**:

- Inventory: cost at the historical rate, net realizable value (NRV) at the rate on the date NRV was determined
- Impairment: carrying amount at the historical rate, recoverable amount at the rate on the date recoverable amount was determined

This means a write-down can arise in the functional currency even when none arises in the foreign currency, and the reverse can also happen.

### Measurement Rules by Category

| Category | Initial recognition | At each reporting date | Exchange difference |
| --- | --- | --- | --- |
| Monetary items | Spot rate at transaction date | Closing rate | Profit or loss (exceptions below) |
| Nonmonetary at historical cost | Spot rate at transaction date | Remain at the historical rate | None |
| Nonmonetary at fair value | Spot rate at transaction date | Rate on the date fair value was measured | Recognized where the fair value gain or loss is recognized (profit or loss or OCI) |
| Settlement of a monetary item | Not applicable | Settlement rate versus last carrying rate | Profit or loss |

For practical reasons, an average rate for a week or month may approximate the transaction-date rate, provided rates do not fluctuate significantly.

### Recognition of Exchange Differences

**General rule.** Exchange differences on monetary items are recognized in profit or loss in the period they arise, whether from settlement or from retranslation at the closing rate.

**Principal exceptions:**

| Exception | IFRS treatment | US GAAP treatment |
| --- | --- | --- |
| Hedge of a net investment in a foreign operation | Effective portion in OCI | Reported in the cumulative translation adjustment (OCI) |
| Cash flow hedges (effective portion) | OCI, with later reclassification | OCI, with later reclassification |
| Monetary item forming part of a net investment (settlement neither planned nor likely in the foreseeable future) | Separate financial statements: profit or loss. Consolidated: OCI. | Intra-entity transactions of a long-term-investment nature: OCI (CTA) |
| Debt instruments at FVOCI (IFRS) or available-for-sale debt (US GAAP) | Exchange difference on amortized cost to profit or loss; remaining fair value change to OCI | Same principle: foreign currency gain or loss on amortized cost to earnings, remainder to OCI |
| Equity instruments designated at FVOCI (IFRS only) | Entire change, including the FX component, in OCI | Not available; equity securities with readily determinable fair values go through net income |

### Worked Examples

All examples assume a **USD-functional** entity. Rates are USD per 1 EUR.

#### Example 1: Purchase of Inventory on Credit

**Example**

- 1 December 20X1: Entity buys inventory from a European supplier for EUR 100,000 on credit. Spot rate: 1.10.
- 31 December 20X1: Closing rate 1.15. Inventory is still on hand.
- 31 January 20X2: Entity settles the payable. Spot rate: 1.12.

**Output** (journal entries in USD)

| Date | Entry | Debit | Credit |
| --- | --- | --- | --- |
| 1 Dec 20X1 | Inventory | 110,000 |  |
|  | Accounts payable (EUR 100,000 × 1.10) |  | 110,000 |
| 31 Dec 20X1 | Foreign exchange loss | 5,000 |  |
|  | Accounts payable (EUR 100,000 × (1.15 − 1.10)) |  | 5,000 |
| 31 Jan 20X2 | Accounts payable (carrying amount) | 115,000 |  |
|  | Cash (EUR 100,000 × 1.12) |  | 112,000 |
|  | Foreign exchange gain |  | 3,000 |

The inventory remains at USD 110,000 because it is nonmonetary and carried at historical cost. Net exchange effect over the life of the payable is a loss of USD 2,000 (5,000 loss in 20X1, 3,000 gain in 20X2), which equals settlement amount minus initial recorded amount:

$$100{,}000 \times (1.12 - 1.10) = 2{,}000$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="290" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Foreign Currency Payable Lifecycle (svg_diagram)</text>
<line x1="60" y1="120" x2="700" y2="120" stroke="#444444" stroke-width="3" />
<circle cx="120" cy="120" r="9" fill="#1f77b4" />
<circle cx="380" cy="120" r="9" fill="#d62728" />
<circle cx="640" cy="120" r="9" fill="#2ca02c" />
<text x="120" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">1 Dec 20X1</text>
<text x="120" y="102" text-anchor="middle" font-size="12" fill="#333333">Transaction date</text>
<text x="380" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">31 Dec 20X1</text>
<text x="380" y="102" text-anchor="middle" font-size="12" fill="#333333">Reporting date</text>
<text x="640" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">31 Jan 20X2</text>
<text x="640" y="102" text-anchor="middle" font-size="12" fill="#333333">Settlement date</text>
<text x="120" y="155" text-anchor="middle" font-size="12" fill="#111111">Rate 1.10</text>
<text x="120" y="172" text-anchor="middle" font-size="12" fill="#111111">Payable USD 110,000</text>
<text x="120" y="189" text-anchor="middle" font-size="12" fill="#111111">Inventory USD 110,000</text>
<text x="380" y="155" text-anchor="middle" font-size="12" fill="#111111">Closing rate 1.15</text>
<text x="380" y="172" text-anchor="middle" font-size="12" fill="#111111">Payable USD 115,000</text>
<text x="380" y="189" text-anchor="middle" font-size="12" fill="#111111">Inventory stays USD 110,000</text>
<text x="640" y="155" text-anchor="middle" font-size="12" fill="#111111">Settlement rate 1.12</text>
<text x="640" y="172" text-anchor="middle" font-size="12" fill="#111111">Cash paid USD 112,000</text>
<text x="640" y="189" text-anchor="middle" font-size="12" fill="#111111">Payable cleared</text>
<text x="250" y="225" text-anchor="middle" font-size="12" font-weight="bold" fill="#d62728">Remeasurement loss USD 5,000</text>
<text x="510" y="225" text-anchor="middle" font-size="12" font-weight="bold" fill="#2ca02c">Settlement gain USD 3,000</text>
<text x="380" y="262" text-anchor="middle" font-size="12" fill="#333333">EUR 100,000 payable; USD functional currency; net loss USD 2,000</text>
</svg>

#### Example 2: Inventory Carried at Lower of Cost and NRV

**Example**

- Inventory purchased for EUR 50,000 when the rate was 1.10. Historical cost in USD: 55,000.
- At the reporting date, NRV is EUR 46,000 and the rate is 1.15.

**Output**

- NRV in USD: $46{,}000 \times 1.15 = 52{,}900$
- Write-down: $55{,}000 - 52{,}900 = 2{,}100$

| Entry | Debit | Credit |
| --- | --- | --- |
| Inventory write-down expense | 2,100 |  |
| Inventory |  | 2,100 |

In EUR terms the write-down would be EUR 4,000, but in USD terms it is only 2,100, because the euro strengthened and partly offsets the decline. The cost is compared with NRV after each is translated at its own rate (cost at 1.10, NRV at 1.15).

#### Example 3: Foreign Currency Borrowing with Interest

**Example**

- 1 January 20X1: Entity borrows EUR 1,000,000 at 5% annual interest, paid on 31 December. Spot rate: 1.10.
- Average rate for 20X1: 1.14. Closing and payment-date rate on 31 December: 1.18.

**Output**

| Date | Entry | Debit | Credit |
| --- | --- | --- | --- |
| 1 Jan 20X1 | Cash | 1,100,000 |  |
|  | Loan payable |  | 1,100,000 |
| During 20X1 | Interest expense (EUR 50,000 × 1.14) | 57,000 |  |
|  | Interest payable |  | 57,000 |
| 31 Dec 20X1 | Interest payable | 57,000 |  |
|  | Foreign exchange loss (EUR 50,000 × (1.18 − 1.14)) | 2,000 |  |
|  | Cash (EUR 50,000 × 1.18) |  | 59,000 |
| 31 Dec 20X1 | Foreign exchange loss (EUR 1,000,000 × (1.18 − 1.10)) | 80,000 |  |
|  | Loan payable |  | 80,000 |

The loan is carried at USD 1,180,000. Total exchange loss for 20X1 is USD 82,000.

#### Example 4: Advance Consideration (IFRIC 22)

IFRIC 22 addresses transactions where an entity pays or receives advance consideration in a foreign currency and recognizes a **nonmonetary** prepayment asset or contract liability before the related asset, expense, or income. The date of the transaction for the related item is the date the nonmonetary item was initially recognized. If there are multiple payments, a date is determined for each. It does not apply where the related item is measured at fair value, or to income taxes and insurance contracts.

**Example**

- 1 March: Customer pays an advance of EUR 200,000 toward a EUR 300,000 order. Rate: 1.08.
- 31 March: Reporting date, rate 1.10.
- 1 June: Goods delivered, rate 1.12. The remaining EUR 100,000 is billed on delivery.

**Output**

| Date | Entry | Debit | Credit |
| --- | --- | --- | --- |
| 1 Mar | Cash (EUR 200,000 × 1.08) | 216,000 |  |
|  | Contract liability |  | 216,000 |
| 31 Mar | No entry: the contract liability is nonmonetary and remains at USD 216,000 |  |  |
| 1 Jun | Contract liability | 216,000 |  |
|  | Accounts receivable (EUR 100,000 × 1.12) | 112,000 |  |
|  | Revenue |  | 328,000 |

Revenue is the sum of the advance portion at the advance date rate (216,000) and the balance at the delivery date rate (112,000). The receivable is monetary and is retranslated at subsequent closing rates until settled.

US GAAP has no interpretation equivalent to IFRIC 22. Deferred income is generally treated as nonmonetary under ASC 830, so a similar result is common, but practice may vary.

#### Example 5: Equity Investment Designated at FVOCI (IFRS)

**Example**

- Purchase of foreign equity shares for EUR 100,000 at 1.10 (USD 110,000), irrevocably designated at FVOCI.
- At year-end, fair value is EUR 108,000 and the closing rate is 1.15.

**Output**

- Carrying amount: $108{,}000 \times 1.15 = 124{,}200$
- Total change: $124{,}200 - 110{,}000 = 14{,}200$, recognized in OCI

| Component | Calculation | USD |
| --- | --- | --- |
| Change in fair value (EUR) | $8{,}000 \times 1.15$ | 9,200 |
| Exchange effect on opening balance | $100{,}000 \times (1.15 - 1.10)$ | 5,000 |
| **Total OCI** |  | **14,200** |

If the shares were classified at FVTPL, the whole USD 14,200 would be recognized in profit or loss. Under US GAAP (ASC 321), equity securities with readily determinable fair values are also measured through net income.

#### Example 6: Debt Instrument at FVOCI (IFRS)

**Example**

- Purchase of a EUR 100,000 bond at par at 1.10 (USD 110,000). Interest and credit losses are ignored for simplicity.
- At year-end, fair value is EUR 98,000 and the closing rate is 1.15.

**Output**

| Component | Calculation | USD |
| --- | --- | --- |
| Amortized cost retranslated | $100{,}000 \times 1.15$ | 115,000 |
| Exchange gain on amortized cost (profit or loss) | $115{,}000 - 110{,}000$ | 5,000 |
| Fair value in USD | $98{,}000 \times 1.15$ | 112,700 |
| Fair value adjustment (OCI) | $112{,}700 - 115{,}000$ | (2,300) |

Because a debt instrument is monetary, the exchange component on amortized cost goes through profit or loss, and only the remaining fair value movement goes to OCI.

### Intragroup Balances and Net Investment

**Refresher: net investment in a foreign operation.** This is the reporting entity's interest in the net assets of a foreign operation. It includes monetary items receivable from or payable to the foreign operation whose settlement is neither planned nor likely in the foreseeable future.

**Intragroup monetary items.** An intragroup monetary asset or liability in a foreign currency creates exchange differences that **do not eliminate on consolidation**, because the currency exposure is real for the entity holding the balance. They remain in consolidated profit or loss, unless the balance forms part of the net investment, in which case:

- In the **individual financial statements** of the lender or borrower, the exchange difference is recognized in profit or loss (IFRS).
- In the **consolidated financial statements**, the exchange difference is recognized in OCI and accumulated in a translation reserve, reclassified to profit or loss on disposal of the foreign operation.

**Judgment point.** Whether settlement is "planned or likely" is a matter of management intent and evidence. It is a common area of earnings management, addressed in the forensic section.

### IFRS versus US GAAP Comparison

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Initial measurement | Spot rate at transaction date | Spot rate at transaction date |
| Monetary items at reporting date | Closing rate; difference to profit or loss | Current rate; difference to net income |
| Nonmonetary at historical cost | Historical rate | Historical rate (remeasurement uses historical rates for inventory at cost, PP&E, prepaid expenses, deferred income, equity) |
| Long-term intra-entity loans | Net investment treatment: OCI on consolidation | Long-term-investment nature: OCI (CTA) |
| Advance consideration | IFRIC 22 | No specific equivalent; generally nonmonetary |
| Equity investments at fair value | FVOCI election available (no recycling) | Net income for securities with readily determinable fair values |
| Capitalized exchange differences on borrowings | IAS 23 permits capitalization to the extent regarded as an adjustment to interest costs | No equivalent provision [Inference] |
| Deferred taxes on rate-driven differences | IAS 12 requires recognition | ASC 740-10-25-3(f) prohibits recognition for differences arising from remeasuring assets and liabilities at historical rates |
| Inventory valuation | Lower of cost and NRV | Lower of cost and NRV (FIFO/average); lower of cost or market (LIFO/retail) |
| Disclosures | Net exchange differences in profit or loss and in OCI | Aggregate transaction gain or loss in income |

### Connection to Hyperinflation

When an entity's functional currency becomes hyperinflationary, the monetary versus nonmonetary distinction determines restatement:

- **IFRS (IAS 29):** Monetary items are not restated because they are already stated in the current measuring unit. Nonmonetary items carried at cost are restated using a general price index. Items carried at current values are not restated. The gain or loss on the net monetary position goes to profit or loss. Cumulative three-year inflation approaching or exceeding 100% is among the quantitative indicators.
- **US GAAP:** Where cumulative inflation over three years reaches or exceeds 100%, the economy is highly inflationary. The reporting currency of the parent is used as the functional currency, and balances are remeasured with nonmonetary items at historical rates.

### Presentation and Disclosure

- Exchange differences recognized in profit or loss (excluding those on financial instruments measured at FVTPL) must be disclosed under IAS 21.
- Net exchange differences recognized in OCI must be reconciled within a separate component of equity.
- The functional currency and, where different, the presentation currency must be disclosed, with reasons for any change.
- US GAAP requires disclosure of the aggregate transaction gain or loss included in income for the period.
- Neither framework prescribes a specific income statement line. Placement within operating or finance items is a policy choice that should be applied consistently and disclosed where material.
- Where a currency lacks exchangeability, the amended IAS 21 requires disclosure of the estimation approach and the exposure.

### Forensic Accounting Perspective

Foreign currency balances are attractive to manipulators because rates are external, numerous, and selectable, and because classification as monetary or nonmonetary changes whether a loss is ever recognized.

#### Common Manipulation Schemes

| Scheme | Mechanism | Detection angle |
| --- | --- | --- |
| Misclassification of monetary items as nonmonetary | Foreign currency loans recorded as "advances," "deposits," or "prepayments" so they are carried at historical rates and avoid remeasurement losses | Trace items back to contracts; test whether settlement is in cash or in goods and services |
| Rate shopping | Selecting favorable rates from different sources or dates, such as official versus parallel market rates | Recompute with a documented, independent rate source |
| Skipped or delayed period-end revaluation | Not retranslating foreign currency balances at closing | Compare carrying amounts to FC balance × closing rate |
| Abusing "long-term investment" status | Claiming intercompany loans will not be settled, to move exchange losses into OCI | Compare to repayment history, board minutes, and cash forecasts |
| Fictitious foreign sales or receivables | Receivables from counterparties in hard-to-verify jurisdictions | Confirmations, shipping documents, and customer verification |
| Backdated hedge designation | Documenting hedges after losses are known | Test dates of hedge documentation against trade records |
| Concealed trading losses | Fictitious offsetting trades or options to hide FX losses (the Allfirst/Allied Irish Banks case is widely reported to have involved about USD 691 million) | Independent confirmation of trades and limit breaches |
| Trade-based laundering and transfer pricing | Over- or under-invoicing combined with currency conversion | Compare invoice prices to market benchmarks; examine rate differences between related parties |

#### Detection Procedures

1. **Independent recalculation.** For each foreign currency monetary balance, expected carrying amount is $FC \times S_{closing}$, using rates from an independent source such as a central bank or a recognized data vendor.
2. **Analytical review.** Compare recorded exchange gains and losses with expected values derived from net currency exposures and rate movements.
3. **Journal entry testing.** Focus on manual entries to exchange gain/loss accounts, entries by senior management, postings at period end or on weekends, and round-number amounts.
4. **Rate table integrity.** Review who can edit the rate master data, whether changes are logged, and whether rates were overridden at the transaction level.
5. **Classification review.** Examine contracts underlying prepayments, deposits, and "advances" for cash-settlement features.
6. **Cutoff testing.** Check that transactions are recorded at rates for the correct date.
7. **Related party analysis.** Review settlement history and documentation behind intercompany loans claimed as long-term investment.

#### Forensic Recalculation Example

An entity carries an invoice payable of EUR 2,000,000 at USD 2,200,000 (rate 1.10). The independently sourced closing rate is 1.16.

$$\text{Expected} = 2{,}000{,}000 \times 1.16 = 2{,}320{,}000$$



$$\text{Understatement of liability} = 2{,}320{,}000 - 2{,}200{,}000 = 120{,}000$$

An unrecorded foreign exchange loss of USD 120,000 results, with a corresponding understatement of liabilities. If management has described the payable as an "advance," this is a classification red flag as well.

#### Exception Test Script

```python
from decimal import Decimal as D

CLOSING = D("1.16")
TOLERANCE = D("1000")

balances = [
    # ref, kind, foreign currency amount, carried amount in functional currency
    ("INV-001", "liability", D("2000000"), D("2200000")),
    ("INV-002", "asset",     D("500000"),  D("575000")),
    ("INV-003", "liability", D("300000"),  D("348000")),
]

for ref, kind, fc, carried in balances:
    expected = fc * CLOSING
    diff = expected - carried            # positive means carrying amount is too low
    pnl = diff if kind == "asset" else D(0) - diff   # profit effect if the revaluation were booked
    flag = "EXCEPTION" if abs(diff) > TOLERANCE else "ok"
    print(f"{ref:8} {kind:9} expected={expected:>12,.0f} carried={carried:>12,.0f} "
          f"unbooked P&L={pnl:>10,.0f} {flag}")
```

**Output**

```plaintext
INV-001  liability expected=   2,320,000 carried=   2,200,000 unbooked P&L=  -120,000 EXCEPTION
INV-002  asset     expected=     580,000 carried=     575,000 unbooked P&L=     5,000 EXCEPTION
INV-003  liability expected=     348,000 carried=     348,000 unbooked P&L=         0 ok
```

The script flags balances where the carrying amount deviates from the foreign currency amount times the independent closing rate by more than the tolerance. The tolerance and the rate source should be set to the engagement's materiality and risk assessment.

### Common Errors

1. Retranslating nonmonetary items such as inventory or fixed assets at the closing rate.
2. Leaving contract liabilities or prepayments at the closing rate, contrary to IFRIC 22 where it applies.
3. Capitalizing exchange differences into the cost of purchased inventory or equipment (outside the narrow IAS 23 borrowing cost provision).
4. Comparing cost and NRV in foreign currency terms rather than translating each at its own rate.
5. Classifying all exchange differences as OCI for intercompany balances without evidence that settlement is neither planned nor likely.
6. Applying an average rate when rates fluctuated significantly during the period.
7. Treating the exchange component of FVOCI debt securities as OCI rather than profit or loss.
8. Treating a deposit as nonmonetary when it is refundable in cash.

**Key Points**

- Functional currency is determined first. A transaction is "foreign" only relative to it.
- Initial recognition is at the spot rate on the transaction date. For advance consideration under IFRIC 22, that date is when the nonmonetary prepayment or contract liability is recognized.
- Monetary items are retranslated at the closing rate and generate exchange differences in profit or loss, with limited exceptions (net investment, cash flow hedges, FVOCI debt exchange differences excluded from OCI).
- Nonmonetary items carried at cost stay at the historical rate. Those at fair value use the rate on the fair value measurement date, and the exchange component follows the fair value change.
- Lower-of tests compare each amount at its own rate.
- Misclassification between monetary and nonmonetary is a recurrent source of both error and manipulation.
- Under hyperinflation, the same classification governs which items are restated.
- Forensic work centers on independent rate recalculation, classification review against contracts, and testing management's intent on intercompany balances.

**Conclusion**

Foreign currency transaction accounting reduces to two disciplined questions: *which rate applies on which date*, and *is the item monetary*. The answers determine whether exchange differences are recognized and where they appear. Because those answers move income and equity, and rate selection and classification involve judgment, they receive close attention from auditors and forensic examiners.

**Related Topics**

- Functional currency determination and changes in functional currency
- Translation of foreign operations (current rate method) and the cumulative translation adjustment
- Remeasurement (temporal method) under US GAAP
- Hedge accounting for foreign currency risk: fair value, cash flow, and net investment hedges
- Foreign currency forward contracts and embedded foreign currency derivatives
- IAS 29 hyperinflation restatement and the net monetary position gain or loss
- Lack of exchangeability and estimating spot rates
- Deferred tax implications of foreign currency differences
- Audit and forensic testing of exchange gains and losses, rate master data, and intercompany balances
- Transfer pricing and trade-based money laundering involving currency conversion