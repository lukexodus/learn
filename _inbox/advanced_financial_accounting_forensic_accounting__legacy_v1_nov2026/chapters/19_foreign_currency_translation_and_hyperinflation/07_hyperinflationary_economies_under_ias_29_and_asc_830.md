## Hyperinflationary Economies under IAS 29 and ASC 830


### Scope and Purpose

This topic covers how a reporting entity decides that the economy of its functional currency is hyperinflationary (IFRS) or highly inflationary (US GAAP). It then covers how the financial statements are restated or remeasured, how they are consolidated and translated, and how the entity exits the regime. The two frameworks use different mechanisms:

- **IFRS (IAS 29, IAS 21.42–43, IFRIC 7)** keeps the local functional currency but restates all figures into the measuring unit current at the reporting date, using a general price index.
- **US GAAP (ASC 830-10-45-11 onward, ASC 830-10-55)** abandons the local currency as the functional currency and remeasures the foreign entity as if its functional currency were the parent's reporting currency.

The topic matters in forensic accounting because several inputs are matters of judgement:

- the timing of the hyperinflation conclusion
- the choice of price index
- the choice of exchange rate where several legal rates exist
- the classification of items as monetary or non-monetary

Each can move large amounts between profit or loss, equity, and OCI. Paragraph references are indicative, and wording may vary by edition and jurisdiction, so verify them against the version applied.

### Foundational Concepts Refresher

- **Functional currency**: the currency of the primary economic environment in which an entity operates. Each group entity determines its own.
- **Monetary items**: cash and assets or liabilities to be received or paid in a fixed or determinable number of currency units, such as receivables, payables, and most loans. They lose purchasing power as prices rise.
- **Non-monetary items**: items without a fixed currency claim, such as inventory, property, plant and equipment (PP&E), intangibles, and equity. They are generally assumed to preserve purchasing power.
- **Closing-rate (translation) method**: assets and liabilities are translated at the closing rate and income and expenses at transaction-date or average rates. The resulting difference accumulates in the foreign currency translation reserve (FCTR), called the cumulative translation adjustment (CTA) under US GAAP.
- **Temporal (remeasurement) method**: monetary items are translated at the current rate and non-monetary items at historical rates, and the resulting gains and losses go to net income.
- **General price index**: an index reflecting changes in general purchasing power, such as a consumer price index (CPI). IAS 29 prefers that all entities reporting in the currency of one economy use the same index.

The cumulative inflation rate over three years can be computed from annual rates or from index levels:

$$\pi_{3y}=\prod_{t=1}^{3}(1+\pi_t)-1=\frac{I_{T}}{I_{T-3}}-1$$

The restatement factor for an amount arising at time $t$ is:

$$RF_t=\frac{I_{close}}{I_t}$$

### Identifying a Hyperinflationary Economy

#### IFRS: Qualitative Indicators (IAS 29.3)

IAS 29 does not define hyperinflation or set a bright-line rate. It lists characteristics that may indicate it:

1. The population prefers to hold wealth in non-monetary assets or a relatively stable foreign currency, and local currency is invested immediately to preserve purchasing power.
2. The population thinks of monetary amounts in terms of a stable foreign currency, and prices may be quoted in it.
3. Credit sales and purchases are priced to compensate for expected purchasing-power loss, even over short credit periods.
4. Interest rates, wages, and prices are linked to a price index.
5. Cumulative inflation over three years is approaching or exceeds 100%.

The IFRS Interpretations Committee's July 2025 agenda decision on assessing indicators of hyperinflationary economies reported that stakeholders do not conclude an economy is hyperinflationary on the basis of a single indicator, such as the cumulative inflation rate. In practice, entities use IMF World Economic Outlook (WEO) data together with the qualitative factors. [bdo](https://www.bdo.global/en-gb/insights/ifrs-and-corporate-reporting/2026/ifrb-2026-04-hyperinflationary-economies-update-h1-2026)

IAS 29 applies from the **beginning of the reporting period** in which hyperinflation is identified (IAS 29.4). Because the opening statement of financial position is restated, the entity presents financial statements as if the economy had always been hyperinflationary (IFRIC 7).

#### US GAAP: Quantitative Threshold (ASC 830-10-45-11 and ASC 830-10-55-24 onward)

- An economy is highly inflationary when its **cumulative inflation over a three-year period is approximately 100% or more**. The standard describes the threshold as approximately 100% or more over three years. [ey](https://www.ey.com/en_us/technical/accountinglink/us-week-in-review-15-january-2026)
- The determination starts by calculating cumulative inflation for the three years preceding the beginning of the reporting period, including interim periods. Where the calculation exceeds 100%, the economy is treated as highly inflationary in all instances. [thecaq](https://www.thecaq.org/wp-content/uploads/2026/01/FINAL-IPTF-Q4-2025-Inflation-Document-1-9-26.pdf)
- Where the calculation is below 100%, historical trends and other facts are considered. The ASC 830 implementation guidance illustrates several fact patterns:
  - **Case A**: three-year cumulative inflation exceeds 100%.
  - **Case B**: it exceeded 100% in recent years but has fallen to between roughly 70% and 100%.
  - **Case C**: a discrete spike pushes the cumulative rate above 100% temporarily.
- The Center for Audit Quality's (CAQ's) International Practices Task Force (IPTF) periodically publishes discussion documents that compile IMF-based inflation data and sort countries into these categories. These are not authoritative standards, and registrants remain responsible for monitoring inflation in countries where they have operations.

**Example 1: Three-Year Cumulative Inflation (Hypothetical)**

| Economy | Year 1 | Year 2 | Year 3 | Cumulative (3 years) | Preliminary reading |
| --- | --- | --- | --- | --- | --- |
| A | 40% | 55% | 60% | $1.40\times1.55\times1.60-1=247.2\%$ | Exceeds 100%: highly inflationary under US GAAP, strong IAS 29 indicator |
| B | 20% | 25% | 28% | $1.20\times1.25\times1.28-1=92.0\%$ | Below 100% but approaching it: judgement and trend analysis required |
| C | 5% | 6% | 4% | $1.05\times1.06\times1.04-1=15.8\%$ | Not indicated |

#### Decision Flow

```mermaid
flowchart TD
    A[Entity with foreign operation or local functional currency] --> B[Collect annual inflation data for last three years]
    B --> C{Cumulative three-year inflation about 100 percent or more?}
    C -- Yes --> D{Reporting framework}
    C -- No, between 70 and 100 percent --> E[Assess trend, qualitative indicators, reliability of data]
    C -- No, well below 100 percent --> F[Not hyperinflationary. Continue monitoring]
    E --> D
    D -- IFRS --> G[Apply IAS 29 from start of period of identification]
    D -- US GAAP --> H[Remeasure as if functional currency is reporting currency from start of following period]
    G --> I[Restate to year-end measuring unit, then translate at closing rate if presentation currency differs]
    H --> J[Remeasurement gains and losses in net income. CTA frozen in equity]
    I --> K[Reassess each reporting date for cessation]
    J --> K
```

#### Status Snapshot as at Mid-2026 (Time-Sensitive)

The list of affected economies changes with each IMF forecast and is published by the major audit firms and the IPTF. Verify it at each reporting date.

- A BDO update based on the IMF's April 2026 WEO lists ten economies expected to be hyperinflationary at 30 June 2026: Argentina, Haiti, Iran, Lebanon, Malawi, South Sudan, Sudan, Türkiye, Venezuela, and Zimbabwe. [bdo](https://www.bdo.global/en-gb/insights/ifrs-and-corporate-reporting/2026/ifrb-2026-04-hyperinflationary-economies-update-h1-2026)
- The same update treats Burundi and Sierra Leone as no longer hyperinflationary from 30 June 2026, and lists Angola, Egypt, Myanmar, Nigeria, and Syria on a watchlist. [bdo](https://www.bdo.global/en-gb/insights/ifrs-and-corporate-reporting/2026/ifrb-2026-04-hyperinflationary-economies-update-h1-2026)
- Another firm's alert likewise reports ten countries where IAS 29 should apply from 30 June 2026. Firms may differ on individual economies, which reflects the judgemental nature of the assessment. [rcgt](https://www.rcgt.com/globalassets/1.-member-firms/raymond-chabot/media/202611/07/adviser-alert_hyperinflationary-countries_update_june-2026_final_p.pdf)
- The US GAAP (IPTF) list is built on a different test and can differ from the IFRS lists. An EY summary of the CAQ's late-2025 document noted that Egypt no longer had a three-year cumulative rate above 100%. [ey](https://www.ey.com/content/dam/ey-unified-site/ey-com/en-us/technical/accountinglink/documents/ey-wir-01-15-2026.pdf)

### The IAS 29 Restatement Model

#### Core Principles

- The primary financial statements of an entity whose functional currency is hyperinflationary, whether on a historical cost or current cost basis, are stated in the **measuring unit current at the end of the reporting period** (IAS 29.8).
- Comparatives and any information for earlier periods are also restated to that measuring unit (IAS 29.8). Current-period comparatives therefore change every period.
- Restatement requires judgement. Consistency of method across periods matters more than the precision of the resulting amounts (IAS 29.9).
- The restatement of items uses the change in the general price index between the date an amount arose (or was last measured) and the reporting date.

#### Historical Cost Statements: Item-by-Item Treatment

| Item | Treatment |
| --- | --- |
| Monetary items (cash, receivables, payables, most borrowings) | Not restated, because they are already expressed in the current measuring unit (IAS 29.12) |
| Index-linked assets and liabilities | Adjusted per the agreement and presented at the adjusted amount (IAS 29.13) |
| Non-monetary items carried at amounts current at the reporting date (fair value, net realisable value) | Not restated |
| Non-monetary items carried at cost or cost less depreciation (PP&E, intangibles, inventory at cost, right-of-use assets) | Cost and accumulated depreciation restated from the acquisition date using the price index |
| Recoverable amount | Restated carrying amounts are written down if they exceed recoverable amount, or net realisable value for inventory (IAS 29.19, IAS 36, IAS 2) |
| Borrowing costs | The part of interest that compensates for inflation is not capitalised, because the asset is already restated [verify against the edition applied] |
| Opening equity (first period of application) | Components other than retained earnings and revaluation surplus are restated from contribution dates. Revaluation surplus is eliminated, and restated retained earnings is derived from the other restated balances (IAS 29.24) |
| Equity in later periods | All components restated from the beginning of the period, or from the contribution date if later (IAS 29.25) |
| Statement of profit or loss and OCI | All items restated from the date of the underlying transaction to the reporting date |
| Net monetary position | The gain or loss is recognised in profit or loss. It is presented separately and related to items such as interest and exchange differences |
| Statement of cash flows | All items expressed in the measuring unit current at the reporting date. Monetary effects are presented as a reconciling item |
| Deferred tax | Restatement creates temporary differences between restated carrying amounts and tax bases, and IAS 12 applies |

#### Net Monetary Position Gain or Loss

Holding net monetary assets during inflation produces a purchasing-power loss. Holding net monetary liabilities produces a gain. With $NM_0$ as opening net monetary assets and $F_t$ as the net change in monetary assets at time $t$:

$$G_{NMP}=-\left[NM_0\left(\frac{I_1}{I_0}-1\right)+\sum_t F_t\left(\frac{I_1}{I_t}-1\right)\right]$$

A positive $G_{NMP}$ is a gain and a negative value is a loss. The equation is a simplified presentation. Practical computations usually use monthly index data.

#### Consolidation Within and Across Currencies

- A hyperinflationary parent restates the financial statements of each hyperinflationary subsidiary using the **subsidiary's own country index** before consolidation. Statements with different reporting dates are restated to the consolidated reporting date.
- A hyperinflationary parent with a non-hyperinflationary subsidiary restates the consolidated statements. The subsidiary's amounts enter the restatement as the parent's functional-currency amounts, which is a recurring source of complexity [Inference: group structure and the currency of intragroup balances drive the detailed mechanics].
- Where the investee under the equity method reports in a hyperinflationary currency, its statements are restated first and then equity-accounted.

#### Translation into a Different Presentation Currency (IAS 21.42–43)

When the functional currency is hyperinflationary and the presentation currency is not:

- The entity first applies IAS 29, then translates **all** amounts (assets, liabilities, equity, income, and expenses) at the **closing rate** of the latest reporting date (IAS 21.42(a)).
- When the target presentation currency is that of a non-hyperinflationary economy, comparative amounts are those previously presented as current-year amounts. They are **not** re-translated or adjusted for later price or exchange-rate changes (IAS 21.42(b)).
- The restatement of opening net assets and the move in the closing rate create a translation difference recognised in OCI and accumulated in the FCTR. Presentation of these components can vary in practice [Inference].

#### Ceasing to Be Hyperinflationary

- The entity stops applying IAS 29. The amounts expressed in the measuring unit current at the end of the previous reporting period become the basis of the carrying amounts in later statements (IAS 29.38).
- For translation into a non-hyperinflationary presentation currency, the entity uses the amounts restated to the price level at the date it stopped restating as the starting historical-cost amounts (IAS 21.43).

#### Disclosures (IAS 29.39)

- The fact that the statements and comparatives were restated for general purchasing-power changes.
- Whether the statements are based on historical cost or current cost.
- The identity and level of the price index at the reporting date and its movement in the current and previous period.
- Related disclosures: IAS 1 judgements, IAS 21 FCTR reconciliation, and IAS 12 for deferred tax effects.

#### Interaction With Other IFRS Standards

| Standard | Relevant effect under IAS 29 |
| --- | --- |
| IFRS 9 | Financial assets and liabilities at amortised cost or fair value are monetary or already current. Equity instruments at fair value are not restated. |
| IFRS 15 | Contract assets and liabilities need classification as monetary or non-monetary, depending on whether they are settled in cash or in goods or services. |
| IFRS 16 | Lease liabilities are monetary (not restated). Right-of-use assets are non-monetary (restated). |
| IAS 19 | Obligations are generally monetary. Discount and inflation assumptions are affected. |
| IAS 36 | Restated carrying amounts feed the impairment test, and the discount rate must be consistent with restated cash flows. |
| IAS 12 | Restatement creates new temporary differences and affects deferred tax. IFRIC 7 addresses the opening deferred tax items. |
| IFRS 3 | Goodwill and acquired non-monetary assets are restated from the acquisition date. |

### Worked Examples under IAS 29 and IAS 21

#### Example 2: Restating PP&E

**Facts**

- An asset costs LC 1,000,000 and was acquired two years ago when the index was 100. The index at the reporting date is 180.
- Depreciation is straight-line over 10 years with no residual value. Accumulated depreciation is LC 200,000.

**Calculation**

| Item | Nominal (LC) | Factor | Restated (LC) |
| --- | --- | --- | --- |
| Cost | 1,000,000 | 1.80 | 1,800,000 |
| Accumulated depreciation | (200,000) | 1.80 | (360,000) |
| Carrying amount | 800,000 |  | 1,440,000 |
| Annual depreciation charge | 100,000 |  | 180,000 |

If recoverable amount is LC 1,300,000, an impairment of LC 140,000 is recognised ($1{,}440{,}000-1{,}300{,}000$).

#### Example 3: Net Monetary Position and the Equity Identity

**Facts**

- Opening net monetary assets are LC 500, and opening equity equals them (there are no non-monetary items).
- The index is 100 at 1 January, 120 at 30 June, and 150 at 31 December.
- A net monetary inflow of LC 200 arises on 30 June from operations.

**Calculation**

- Opening net monetary assets restated: $500\times\frac{150}{100}=750$.
- Mid-year income restated: $200\times\frac{150}{120}=250$.
- Net monetary loss: $G_{NMP}=-\left[500\times0.50+200\times0.25\right]=-300$.
- Total comprehensive result in profit or loss: $250-300=-50$.

**Output**

| Component | Amount (LC) |
| --- | --- |
| Opening equity restated | 750 |
| Restated income | 250 |
| Net monetary position loss | (300) |
| Closing equity | 700 |
| Closing net monetary assets (nominal, not restated) | 700 |

Closing equity equals closing nominal net monetary assets. This identity is a useful reasonableness check on any restatement model.

#### Example 4: Translating a Hyperinflationary Subsidiary (Hypothetical)

**Facts**

- The parent's presentation currency is USD. The subsidiary's functional currency is hyperinflationary (HYC).
- Opening net assets were HYC 4,000,000, reported previously at HYC 40 per USD (USD 100,000).
- The opening restatement factor is 1.50. Restated profit for the year, including the net monetary position, is HYC 600,000. The closing rate is HYC 55 per USD.

**Calculation**

| Step | HYC | USD |
| --- | --- | --- |
| Opening net assets restated | 6,000,000 | 109,091 |
| Profit for the year (at closing rate) | 600,000 | 10,909 |
| Closing net assets | 6,600,000 | 120,000 |
| Opening net assets previously reported |  | 100,000 |
| Translation difference to OCI |  | 9,091 |

The movement in net assets is $120{,}000-100{,}000=20{,}000$, made up of profit of 10,909 and OCI of 9,091.

### The ASC 830 Remeasurement Model

#### Mechanics

- ASC 830 requires a foreign entity in a highly inflationary economy to remeasure its financial statements using the parent's reporting currency. The remeasurement applies from the beginning of the reporting period following the period in which the economy becomes highly inflationary, and this includes interim periods. [ey](https://ey.com/en_us/technical/accountinglink/us-week-in-review-30-july-2026)
- The functional currency is deemed to be the reporting currency (USD for a US parent). The translated amounts at the date of change become the **new accounting basis** for non-monetary items, and prior periods are not restated.
- The CTA previously accumulated is **not** removed from equity. It remains until sale or complete or substantially complete liquidation of the foreign entity (ASC 830-30-40-1).
- Remeasurement gains and losses are recognised in **net income**, not OCI.

| Item | Rate used |
| --- | --- |
| Monetary assets and liabilities (cash, receivables, payables, debt) | Current (closing) rate |
| Non-monetary items (inventory at cost, PP&E, intangibles, prepaid expenses, equity) | Historical rates, starting from the new accounting basis |
| Revenue and expense | Average rate, or transaction-date rate |
| Expenses tied to non-monetary items (depreciation, amortisation, cost of sales) | Historical rate of the related asset |
| Remeasurement difference | Net income (ASC 830-10-45-17) |

Additional points:

- **Impairment and lower of cost and net realisable value** are tested in the reporting currency after remeasurement. A devaluation can therefore produce an impairment in USD that was not present in local currency.
- **Deferred taxes**: ASC 740-10-25-3(f) prohibits recognising deferred tax on differences related to non-monetary assets and liabilities remeasured from local currency at historical rates, and on exchange-rate changes or indexing for tax purposes, in this situation [verify scope for the facts].
- **Multiple exchange rates**: where several legal rates exist, such as official and alternative rates, the entity must judge which rate applies to remeasurement and to the settlement of dividends. This is a recurring SEC comment-letter topic [Inference].
- **Exiting**: when the economy ceases to be highly inflationary, the functional currency reverts to the local currency. The reporting-currency amounts at the date of change become the new local-currency basis through translation at that date's rate, and prior periods are not restated [verify detailed paragraph references].

#### Example 5: Remeasurement of a Foreign Entity (Hypothetical)

**Facts**

- A subsidiary's economy becomes highly inflationary on 1 January Year 2. The rate at 31 December Year 1 is LC 20 per USD, and the closing rate at 31 December Year 2 is LC 40 per USD. The average rate is LC 30.
- Opening balances in LC: cash 2,000,000, inventory 3,000,000, net PP&E 10,000,000, payables 1,500,000.
- Depreciation for Year 2 is LC 1,000,000. There are no other transactions.

**Calculation**

| Line | LC | Rate | USD |
| --- | --- | --- | --- |
| Cash (opening) | 2,000,000 | 20 | 100,000 |
| Inventory (opening, new basis) | 3,000,000 | 20 | 150,000 |
| Net PP&E (opening, new basis) | 10,000,000 | 20 | 500,000 |
| Payables (opening) | (1,500,000) | 20 | (75,000) |
| Opening net assets |  |  | 675,000 |
| Cash (closing) | 2,000,000 | 40 | 50,000 |
| Payables (closing) | (1,500,000) | 40 | (37,500) |
| Depreciation expense | 1,000,000 | 20 (historical) | (50,000) |
| Net PP&E (closing) | 9,000,000 | 20 (historical) | 450,000 |

- Net monetary assets in LC: 500,000.
- Remeasurement loss: $\frac{500{,}000}{20}-\frac{500{,}000}{40}=25{,}000-12{,}500=12{,}500$, recognised in net income.
- Depreciation uses the historical rate of 20, giving USD 50,000. Using the average rate of 30 would have given USD 33,333 and understated the charge.

**Output**

- Closing net assets: $50{,}000+150{,}000+450{,}000-37{,}500=612{,}500$.
- Reconciliation: $675{,}000-50{,}000-12{,}500=612{,}500$.

### IAS 29 and ASC 830 Compared

| Aspect | IFRS (IAS 29, IAS 21) | US GAAP (ASC 830) |
| --- | --- | --- |
| Trigger | Judgemental, with cumulative three-year inflation approaching or exceeding 100% as one indicator | Approximately 100% or more cumulative over three years, with case-based guidance for lower or volatile data |
| Functional currency | Remains the local currency | Deemed to be the parent's reporting currency |
| Method | Restate to current purchasing power with a price index, then translate | Remeasure (temporal method) with no index restatement |
| Non-monetary items | Restated by index from acquisition | Held at historical rates from the new accounting basis |
| Effect on earnings | Net monetary position gain or loss in profit or loss | Remeasurement gains and losses in net income |
| Translation differences | OCI and FCTR after translation at closing rate | Prior CTA frozen in equity until sale or liquidation |
| Comparatives | Restated (local functional currency), or kept as previously presented when the presentation currency is non-hyperinflationary | Not restated |
| Start date | Start of the period in which hyperinflation is identified | Start of the period following the period it becomes highly inflationary |
| Exit | Last restated amounts become the new basis (IAS 29.38) | Last reporting-currency amounts become the basis for the local-currency basis |
| Deferred tax | Recognised on temporary differences created by restatement | Generally not recognised for specific non-monetary remeasurement differences (ASC 740-10-25-3(f)) |

### Reporting Flow (Illustration)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Hyperinflationary Subsidiary Reporting Paths (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Hyperinflationary Subsidiary Reporting Paths (svg_diagram)</text>
<rect x="30" y="140" width="150" height="80" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="105" y="170" text-anchor="middle" font-weight="bold" fill="#111111">Local statutory</text>
<text x="105" y="190" text-anchor="middle" fill="#111111">financial statements</text>
<text x="105" y="208" text-anchor="middle" fill="#111111">(local currency)</text>
<rect x="260" y="55" width="230" height="80" rx="8" fill="#e6f4ea" stroke="#188038" />
<text x="375" y="80" text-anchor="middle" font-weight="bold" fill="#111111">IFRS path: IAS 29</text>
<text x="375" y="100" text-anchor="middle" fill="#111111">Restate with price index to</text>
<text x="375" y="118" text-anchor="middle" fill="#111111">closing measuring unit</text>
<rect x="260" y="225" width="230" height="80" rx="8" fill="#fff4e5" stroke="#b45309" />
<text x="375" y="250" text-anchor="middle" font-weight="bold" fill="#111111">US GAAP path: ASC 830</text>
<text x="375" y="270" text-anchor="middle" fill="#111111">Remeasure to reporting</text>
<text x="375" y="288" text-anchor="middle" fill="#111111">currency (temporal method)</text>
<rect x="570" y="55" width="180" height="80" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="660" y="80" text-anchor="middle" font-weight="bold" fill="#111111">Translate at closing</text>
<text x="660" y="100" text-anchor="middle" fill="#111111">rate (IAS 21.42)</text>
<text x="660" y="118" text-anchor="middle" fill="#111111">Difference to OCI</text>
<rect x="570" y="225" width="180" height="80" rx="8" fill="#fde8e8" stroke="#b91c1c" />
<text x="660" y="250" text-anchor="middle" font-weight="bold" fill="#111111">Group consolidation</text>
<text x="660" y="270" text-anchor="middle" fill="#111111">Remeasurement result</text>
<text x="660" y="288" text-anchor="middle" fill="#111111">in net income</text>
<line x1="180" y1="165" x2="258" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="180" y1="195" x2="258" y2="255" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="490" y1="95" x2="568" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="490" y1="265" x2="568" y2="265" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
</svg>

### Forensic Perspective

#### Incentives and Manipulation Patterns

- **Delaying the conclusion**: relying on a single indicator or on outdated or unreliable inflation data to avoid restatement, which would otherwise reduce reported profit or increase volatility.
- **Index selection and cherry-picking**: using an index, a base date, or a data source that understates inflation, or changing the index between periods without disclosure.
- **Exchange-rate selection (US GAAP and IFRS)**: choosing among multiple legal rates to reduce a remeasurement loss or a translation write-down.
- **Monetary versus non-monetary classification**: classifying items to push gains into profit or loss or to avoid losses on net monetary assets, for example treating index-linked or foreign-currency items inconsistently.
- **Net monetary position management**: shifting between monetary assets and non-monetary assets around period end to change the reported monetary gain or loss.
- **Impairment avoidance**: relying on restated carrying amounts without adequately testing recoverable amount, or using discount rates inconsistent with the restated cash flows.
- **Exit timing**: choosing the date at which the economy is declared no longer hyperinflationary to freeze a favourable carrying basis.
- **Trapped cash and dividends**: leaving large local-currency balances in an economy where their dollar value erodes, while non-GAAP "constant currency" metrics mask the effect.
- **Intragroup balances**: using intragroup loans or invoicing in a stable currency to move exposure between entities and between profit or loss, OCI, and equity.

#### Red Flags

1. Inflation data in an economy on a public watchlist is ignored, or the economy is never assessed.
2. The accounting policy note describes IAS 29 as not applicable, while trading or pricing documents quote prices in a foreign currency or index-linked terms.
3. The net monetary position gain or loss is small or inconsistent with the size of the net monetary balances and the reported inflation.
4. Closing equity does not equal the reconciliation of opening restated equity, restated income, and net monetary effects (the identity in Example 3 fails).
5. The price index or rate source changes between periods without explanation.
6. Remeasurement or translation results differ sharply between group entities with similar exposure.
7. Management quotes official exchange rates, while local treasury actually transacts at a materially different rate.
8. Disclosures omit the index, its level, or its movement.
9. Impairments are rare despite sharp devaluation of the local currency against the reporting currency.

#### Forensic Procedures

1. Independently collect inflation data (IMF WEO, national statistics, audit-firm and IPTF lists) and recompute three-year cumulative inflation for each economy where the group has operations.
2. Obtain the entity's assessment memo and test whether all IAS 29.3 indicators and the US GAAP cases were considered at each reporting date.
3. Rebuild the restatement or remeasurement for a sample of balances, using the stated index or rates, and compare with the reported amounts.
4. Re-perform the net monetary position calculation and the equity reconciliation identity.
5. Test classification of monetary and non-monetary items, including leases, contract balances, provisions, and index-linked items.
6. Compare exchange rates used in the accounts with rates actually obtained in banking records, treasury confirmations, and dividend remittances.
7. Review impairment tests for consistency of discount rates, growth rates, and restated carrying amounts.
8. Check disclosures and non-GAAP measures against the financial statements.

**Example 6: Screening Script for Inflation Monitoring**

```python
import numpy as np
import pandas as pd

def screen_economies(df: pd.DataFrame,
                     hyper_threshold: float = 1.00,
                     watch_floor: float = 0.70) -> pd.DataFrame:
    """
    df columns: country, y1, y2, y3 (annual inflation as decimals, oldest to newest)
    Returns the three-year cumulative inflation and a preliminary screening flag.
    The thresholds are screening parameters, not standard-setting rules.
    """
    out = df.copy()
    out["cum_3y"] = (1 + out[["y1", "y2", "y3"]]).prod(axis=1) - 1
    conditions = [
        out["cum_3y"] >= hyper_threshold,
        out["cum_3y"] >= watch_floor,
    ]
    choices = ["EXCEEDS_100", "WATCHLIST_70_100"]
    out["flag"] = np.select(conditions, choices, default="NOT_INDICATED")
    return out

data = pd.DataFrame({
    "country": ["A", "B", "C"],
    "y1": [0.40, 0.20, 0.05],
    "y2": [0.55, 0.25, 0.06],
    "y3": [0.60, 0.28, 0.04],
})
print(screen_economies(data))
```

**Output**

| country | cum_3y | flag |
| --- | --- | --- |
| A | 2.472 | EXCEEDS_100 |
| B | 0.920 | WATCHLIST_70_100 |
| C | 0.158 | NOT_INDICATED |

The flags are screening aids only. A flagged economy requires an assessment of qualitative indicators and data reliability, and an unflagged economy can still be hyperinflationary under IAS 29 on qualitative grounds.

### Common Errors and Misconceptions

1. Treating the 100% three-year figure as a mandatory trigger under IAS 29. It is one indicator, and the assessment is judgemental.
2. Treating the IFRS list and the US GAAP (IPTF) list as identical. The tests and the dates differ.
3. Restating monetary items. Cash, receivables, payables, and most debt are already in the current measuring unit.
4. Not restating comparatives under IAS 29 when the presentation currency is hyperinflationary, or re-translating comparatives when the presentation currency is a non-hyperinflationary currency.
5. Presenting the net monetary position as a pure financing item. It is a profit or loss item that must be disclosed.
6. Applying the average rate to depreciation under ASC 830. Depreciation uses the historical rate of the related asset.
7. Recording ASC 830 remeasurement differences in OCI rather than net income.
8. Reclassifying the existing CTA to earnings when an economy becomes highly inflationary. It remains in equity until sale or liquidation.
9. Applying index restatement within a US GAAP reporting package.
10. Ignoring the deferred tax consequences of IAS 29 restatement, or recognising deferred tax on ASC 740-10-25-3(f) items.

**Conclusion**

IAS 29 and ASC 830 solve the same problem, which is that historical-cost figures in a rapidly depreciating currency mislead users, but by different routes. IAS 29 keeps the local functional currency and restates everything into current purchasing power, while ASC 830 moves the foreign entity onto the reporting currency and remeasures it. Both depend on judgemental inputs: the assessment date, the index, the exchange rate, and the monetary or non-monetary classification. Those inputs make the area a high-risk one for earnings management and misstatement. Sound practice combines independent inflation monitoring at each reporting date, documented assessments, reproducible restatement or remeasurement models with reconciliation checks, and disclosure of indices, rates, and judgements. The list of affected economies and the details of requirements may vary by reporting date, framework version, and jurisdiction, so confirm them at each reporting date.

**Related Topics**

- Functional currency determination and indicators (IAS 21.9–12, ASC 830-10-55)
- Net investment in foreign operations and intragroup loans
- IFRIC 7 and first-time restatement mechanics, including deferred tax
- Translation of foreign operations and the FCTR roll-forward
- IAS 36 impairment testing in volatile currencies
- Hedge accounting for foreign currency exposures (IFRS 9, ASC 815)
- Multiple exchange rates, currency controls, and lack of exchangeability (IAS 21 amendments)
- Constant-currency and other non-GAAP measures in highly inflationary markets
- Fraud risk assessment and earnings management detection in multinational groups