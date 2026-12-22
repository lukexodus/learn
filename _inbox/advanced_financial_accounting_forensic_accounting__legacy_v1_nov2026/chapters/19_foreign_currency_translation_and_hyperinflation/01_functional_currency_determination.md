## Functional Currency Determination


### Scope and Core Definitions

Functional currency is the starting point for foreign currency accounting. It decides which items count as foreign currency exposures, where exchange differences are reported, how financial statements are translated for consolidation, and whether hyperinflation accounting applies. This topic covers the IFRS framework (IAS 21 *The Effects of Changes in Foreign Exchange Rates*, with IAS 29 and IFRIC 16 where relevant) and the US GAAP framework (ASC 830 *Foreign Currency Matters*), together with practical evidence, special fact patterns, changes of functional currency, and forensic risks.

| Term | Meaning |
| --- | --- |
| **Functional currency** | The currency of the primary economic environment in which the entity operates (IAS 21.8; ASC 830-10-20). US GAAP adds that this is normally the currency in which the entity primarily generates and expends cash. |
| **Presentation currency (IFRS) / reporting currency (US GAAP)** | The currency in which financial statements are presented. Under IFRS it may be any currency (IAS 21.17). It is a presentation choice, whereas functional currency is a fact-based determination. |
| **Foreign currency** | Any currency other than the entity's functional currency. |
| **Foreign operation (IFRS)** | A subsidiary, associate, joint arrangement, or branch whose activities are based or conducted in a country or currency other than those of the reporting entity (IAS 21.8). |
| **Foreign entity (US GAAP)** | An operation (subsidiary, division, branch, joint venture, and so on) whose financial statements are prepared in a currency other than the reporting entity's reporting currency and are consolidated, combined, or equity-accounted by the reporting entity (ASC 830-10-20). |
| **Spot rate / closing rate** | The exchange rate for immediate delivery, and the spot rate at the end of the reporting period. |
| **Remeasurement (US GAAP)** | Converting amounts from a currency other than the functional currency into the functional currency. Gains and losses go to net income. |
| **Translation** | Converting functional-currency financial statements into the presentation or reporting currency. Differences accumulate in OCI. |
| **Hyperinflationary economy** | An economy with very high general price increases. IAS 29.3 lists characteristics, including cumulative inflation over three years approaching or exceeding 100%. ASC 830-10-45-11 treats cumulative three-year inflation of approximately 100% or more as highly inflationary. |

**Key Points**

- Functional currency is **determined**, not elected. It must reflect the underlying transactions, events, and conditions of the entity (IAS 21.9-13).
- Each entity in a group determines its own functional currency. A group as such does not have a functional currency.
- IFRS gives **priority to primary indicators** (sales prices and costs) and uses other indicators as supporting evidence. US GAAP lists six categories of indicators without a formal hierarchy, and requires management to select the currency that most faithfully portrays the economic results.
- Once determined, functional currency is **not changed** unless the underlying facts change. Changes are applied **prospectively**.
- An entity in a hyperinflationary economy **cannot avoid** hyperinflation accounting by adopting a different functional currency, such as its parent's, under IFRS (IAS 21.14).
- The same economic facts can produce different reported earnings under different functional currency conclusions, so the judgment deserves forensic attention.

### Why the Conclusion Matters

| Dimension | Consequence of the functional currency conclusion |
| --- | --- |
| Foreign currency items | Any monetary item not denominated in the functional currency is remeasured at the closing rate, with exchange differences in profit or loss (IAS 21.23, 21.28; ASC 830-20-35-1). |
| Non-monetary items | Items carried at historical cost are measured at the functional-currency amount on the transaction date and are not retranslated (IAS 21.23(b)). |
| Where gains and losses appear | Transaction differences go to profit or loss. Translation differences on consolidation go to OCI, held in the foreign currency translation reserve or the cumulative translation adjustment (CTA). |
| Hedge accounting | Foreign currency risk is defined relative to the functional currency. A net investment hedge can only hedge differences between the functional currencies of the foreign operation and the parent (IFRIC 16.10). |
| Hyperinflation | Applies when the functional currency is that of a hyperinflationary economy (IAS 29; ASC 830-10-45-11). |
| Deferred tax | If a non-monetary asset's tax base is in a different currency, exchange movements create temporary differences under IFRS (IAS 12.41). US GAAP generally prohibits recognizing deferred tax on certain such differences (ASC 740-10-25-3(f)). |
| Goodwill and fair value adjustments | Treated as assets of the foreign operation and translated at the closing rate (IAS 21.47). |
| Disposal | The accumulated translation reserve is reclassified to profit or loss on disposal of the foreign operation (IAS 21.48; ASC 830-30-40). |
| Covenants, KPIs, bonuses | Reported EBITDA, leverage, and earnings per share depend on whether exchange differences sit in profit or loss or OCI. |

### Framework Under IFRS (IAS 21)

#### Indicator Hierarchy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 530" width="920" height="530" role="img" aria-label="IAS 21 functional currency indicator hierarchy (svg_diagram)">
<title>IAS 21 Functional Currency Indicator Hierarchy (svg_diagram)</title>
<rect width="920" height="530" fill="#ffffff" />
<text x="460" y="28" font-family="Arial, sans-serif" font-size="17" font-weight="bold" text-anchor="middle" fill="#1a1a1a">IAS 21 Functional Currency Indicator Hierarchy (svg_diagram)</text>
<rect x="20" y="45" width="880" height="115" rx="8" fill="#eaf2fb" stroke="#2b5c8a" />
<text x="460" y="68" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Tier 1: Primary indicators (IAS 21.9), given priority</text>
<rect x="35" y="82" width="420" height="62" rx="6" fill="#ffffff" stroke="#2b5c8a" />
<text x="245" y="106" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Currency that mainly influences sales prices</text>
<text x="245" y="124" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">(and whose competitive forces and regulations set them)</text>
<rect x="465" y="82" width="420" height="62" rx="6" fill="#ffffff" stroke="#2b5c8a" />
<text x="675" y="106" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Currency that mainly influences labour,</text>
<text x="675" y="124" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">material, and other costs of providing goods and services</text>
<line x1="460" y1="160" x2="460" y2="183" stroke="#444444" stroke-width="2" marker-end="url(#arf)" />
<rect x="20" y="185" width="880" height="105" rx="8" fill="#eaf7ee" stroke="#2f7d4a" />
<text x="460" y="208" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Tier 2: Secondary indicators (IAS 21.10), supporting evidence</text>
<rect x="35" y="222" width="420" height="52" rx="6" fill="#ffffff" stroke="#2f7d4a" />
<text x="245" y="253" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Currency in which funds from financing are generated</text>
<rect x="465" y="222" width="420" height="52" rx="6" fill="#ffffff" stroke="#2f7d4a" />
<text x="675" y="253" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Currency in which operating receipts are usually retained</text>
<line x1="460" y1="290" x2="460" y2="313" stroke="#444444" stroke-width="2" marker-end="url(#arf)" />
<rect x="20" y="315" width="880" height="115" rx="8" fill="#fff5e0" stroke="#b07a10" />
<text x="460" y="338" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Tier 3: Additional factors for a foreign operation (IAS 21.11)</text>
<rect x="35" y="352" width="200" height="62" rx="6" fill="#ffffff" stroke="#b07a10" />
<text x="135" y="377" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Extension of the parent</text>
<text x="135" y="395" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">or autonomous?</text>
<rect x="250" y="352" width="200" height="62" rx="6" fill="#ffffff" stroke="#b07a10" />
<text x="350" y="377" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Share of transactions</text>
<text x="350" y="395" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">with the parent</text>
<rect x="465" y="352" width="200" height="62" rx="6" fill="#ffffff" stroke="#b07a10" />
<text x="565" y="377" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Cash flows directly affect</text>
<text x="565" y="395" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">parent, freely remittable?</text>
<rect x="680" y="352" width="205" height="62" rx="6" fill="#ffffff" stroke="#b07a10" />
<text x="782" y="377" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Debt serviced without</text>
<text x="782" y="395" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">funds from the parent?</text>
<line x1="460" y1="430" x2="460" y2="452" stroke="#444444" stroke-width="2" marker-end="url(#arf)" />
<rect x="20" y="454" width="880" height="48" rx="8" fill="#fbeaea" stroke="#a33a3a" />
<text x="460" y="474" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">If indicators are mixed and the answer is not obvious (IAS 21.12):</text>
<text x="460" y="492" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">use judgment to select the currency that most faithfully represents the economic effects of the underlying transactions</text>
<text x="460" y="520" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">US GAAP (ASC 830-10-55-3 to 55-7) assesses six indicator categories with no stated hierarchy.</text>
</svg>

#### Indicator Detail

| Tier | Indicator | Evidence to examine | Typical reading |
| --- | --- | --- | --- |
| Primary (IAS 21.9(a)) | Currency that mainly influences sales prices, which is often the currency in which prices are denominated and settled, and the currency of the country whose competitive forces and regulations mainly determine prices | Price lists, customer contracts, tender documents, regulated tariffs, competitor pricing, invoicing currency analysis | Commodity sold at a USD-benchmarked price points to USD. Regulated local utility tariffs point to the local currency. |
| Primary (IAS 21.9(b)) | Currency that mainly influences labour, material, and other costs | Payroll currency, supplier invoices, fixed-asset purchase contracts, energy and logistics costs | Predominantly local labour and materials points to the local currency. Imported inputs priced in a hard currency point to that currency. |
| Secondary (IAS 21.10(a)) | Currency in which funds from financing activities are generated | Currency of borrowings, bonds issued, equity raised | Local-currency debt supports the local currency. Group financing in euro supports the euro. |
| Secondary (IAS 21.10(b)) | Currency in which receipts from operating activities are usually retained | Bank account balances by currency, cash-pooling arrangements, treasury sweeps | Customer receipts converted promptly into local currency to fund local costs support the local currency. |
| Foreign operation (IAS 21.11(a)) | Extension of the reporting entity's operations or significant autonomy | Governance, management reporting lines, delegated authority, pricing and procurement independence | A sales office that sells only the parent's products at the parent's prices is an extension of the parent. |
| Foreign operation (IAS 21.11(b)) | Proportion of transactions with the reporting entity | Intragroup sales, purchases, service charges, royalties as a share of totals | High proportions point to the parent's currency. |
| Foreign operation (IAS 21.11(c)) | Whether cash flows directly affect the reporting entity's cash flows and are readily available for remittance | Cash sweeps, dividend and remittance restrictions, intragroup settlement terms | Cash swept regularly to the parent points to the parent's currency. |
| Foreign operation (IAS 21.11(d)) | Whether cash flows suffice to service debt without funds from the reporting entity | Debt service coverage, parent guarantees, support letters | Dependence on the parent for debt service points to the parent's currency. |

The standard states that primary indicators are considered first and that the secondary indicators and foreign operation factors provide additional supporting evidence (IAS 21.9-11). When the indicators are mixed and the functional currency is not obvious, management applies judgment to select the currency that most faithfully represents the economic effects of the underlying transactions, events, and conditions (IAS 21.12).

#### Consistency With the Underlying Facts

- The functional currency "reflects the underlying transactions, events and conditions that are relevant to it" and does not change unless they change (IAS 21.13).
- A currency is not functional merely because it is the currency of the reporting entity's stock exchange listing, its parent, its shareholders, or its reporting preference.
- A group may therefore have subsidiaries with different functional currencies, and each is assessed on its own facts.

### Framework Under US GAAP (ASC 830)

ASC 830-10-55-3 to 55-7 lists economic factors that management considers, individually and collectively. The guidance does not rank them. If the indicators are mixed and the functional currency is not obvious, management uses judgment to determine the functional currency that most faithfully portrays the economic results and the effects of exchange rate changes on the entity.

| Indicator category | Points toward the foreign (local) currency | Points toward the parent's (reporting) currency |
| --- | --- | --- |
| Cash flow | Cash flows are primarily in the foreign currency and do not directly affect the parent's cash flows | Cash flows directly affect the parent's cash flows on a current basis |
| Sales price | Prices are not primarily responsive to short-term exchange rate changes and are determined by local competition or local regulation | Prices are primarily responsive to exchange rate changes and are determined by worldwide competition or international prices |
| Sales market | The sales market is mainly local, or sales contracts are denominated in the local currency | The sales market is mainly in the parent's country, or sales contracts are denominated in the parent's currency |
| Expense | Labour, materials, and other costs are primarily local | Production costs or services are primarily obtained from the parent's country |
| Financing | Financing is primarily denominated in the foreign currency and is serviced by the entity's own operations | Financing is primarily from the parent or denominated in the parent's currency, or debt service obligations are met by the parent |
| Intra-entity transactions | Low volume of transactions with the parent and no extensive interrelationship | High volume of transactions and extensive interrelationship with the parent |

**Treatment depending on the conclusion (ASC 830-10-45 and 830-30):**

- **Functional currency is the foreign currency:** the entity's books are kept in that currency, or remeasured into it if kept in another currency. The financial statements are then **translated** to the reporting currency using the current rate method. Translation adjustments go to OCI.
- **Functional currency is the reporting currency of the parent:** the entity's foreign-currency books are **remeasured** into the reporting currency. Monetary items use the current rate, nonmonetary items use historical rates, and the resulting gains and losses go to net income (ASC 830-10-45-17).
- **Distinct and separable operations:** US GAAP allows different functional currencies for different distinct and separable operations within one legal entity, such as divisions or branches.

### Determination Workflow

```mermaid
flowchart TD
    A["Identify the entity or distinct operation being assessed"] --> B["Gather evidence: sales, costs, financing, cash retention, intragroup flows"]
    B --> C{"IFRS: do primary indicators (sales prices and costs) point to one currency?"}
    B --> F["US GAAP: assess the six indicator categories (ASC 830-10-55) with no hierarchy"]
    C -- "Yes" --> D["Check secondary indicators and foreign operation factors for consistency"]
    C -- "No, mixed" --> G["Weigh secondary indicators and foreign operation factors; apply judgment (IAS 21.12)"]
    D --> E["Functional currency determined and documented"]
    G --> E
    F --> H["Select the currency that most faithfully portrays economic results"]
    H --> E
    E --> I{"Is it the currency of a hyperinflationary economy?"}
    I -- "Yes, IFRS" --> J["Restate under IAS 29, then translate at the closing rate (IAS 21.42)"]
    I -- "Yes, US GAAP" --> K["Parent's reporting currency is the functional currency; remeasure (ASC 830-10-45-11)"]
    I -- "No" --> L["Apply transaction accounting and translate to the presentation or reporting currency"]
    J --> M["Reassess when underlying transactions, events, or conditions change"]
    K --> M
    L --> M
```

### Evidence and Documentation

A functional currency memo is the primary audit and forensic exhibit. It should be prepared for each significant entity at inception, on acquisition, and on any trigger event.

1. **Entity profile:** legal form, business model, products, markets, and the reasons for existence within the group.
2. **Currency mix data:** revenue and cost by currency, quantified for a representative period. For currency $c$, the shares are

$$w^{rev}_{c}=\frac{R_{c}}{\sum_{k}R_{k}},\qquad w^{cost}_{c}=\frac{C_{c}}{\sum_{k}C_{k}}$$

3. **Price-setting analysis:** the currency in which competitive forces and regulation determine prices, which is not always the invoicing currency.
4. **Financing and cash analysis:** debt and equity currencies, bank balances by currency, and treasury sweeps.
5. **Intragroup analysis:** share of transactions with affiliates and the currency of transfer pricing, cost-plus charges, management fees, and royalties.
6. **Judgment narrative:** which indicators were given most weight, why, and what contrary evidence was considered.
7. **Conclusion and sign-off,** with a statement of the events that would prompt reassessment.

Quantitative shares are an aid, not a rule. Neither IAS 21 nor ASC 830 sets numerical thresholds, so conclusions should rest on the whole fact pattern.

### Special Fact Patterns

| Fact pattern | Considerations | Common practice |
| --- | --- | --- |
| Commodity producers (oil, gas, metals) | Output is priced in a benchmark currency, while many costs are local | USD is common where the benchmark price dominates. Substantial local costs can complicate the conclusion [Inference: entity-specific]. |
| Shipping and aviation | Revenue, fuel, and vessel or aircraft costs are often in USD, with some local-currency crew and overhead | Commonly USD for shipping. Airlines vary with route and revenue mix. |
| Sales subsidiaries distributing the parent's products | High intragroup purchases, limited autonomy, parent-set pricing | Often the parent's currency, if the entity is an extension of the parent. |
| Autonomous local manufacturers | Local labour and materials, local sales, local financing | Typically the local currency. |
| Holding companies | Cash flows are dividends, interest, and financing. The functional currency usually follows the currency of the investments and financing | Often tied to the main subsidiaries or to financing currency. Evidence should be documented. |
| Treasury and financing vehicles | Funds raised and lent in specific currencies | Usually the currency in which funds are generated and lent. |
| Captive service centers on cost-plus remuneration | Costs are local, remuneration is cost-plus and may be billed in the parent's currency | Judgment-intensive. The cost base often dominates, but billing currency can also be influential [Inference]. |
| Investment funds | Subscriptions, redemptions, and distributions in a defined currency | Often the currency of investor subscriptions and distributions, assessed against the investment portfolio. |
| Start-ups without revenue | Few operating indicators | Rely on financing currency and expected cost base. Reassess when trading begins. |
| Economies that use another country's currency as legal tender | The local currency may not exist or may be marginal | Usually the currency in circulation. |
| Branches | A branch can be a foreign operation | A branch may have a functional currency different from its legal entity's. Judgment is required on which indicators apply. |
| Associates and joint ventures | The investee determines its own functional currency | The investor translates equity-accounted results as for a foreign operation. |
| Pegged or managed currencies | The peg may change or fail | Test the peg risk and reassess on regime change. |

### Worked Examples

#### Example 1: Assessing Mixed Indicators Under IFRS

**Example**

Northwind Components S.A. is a Polish subsidiary of Alder Group AG, a German parent reporting in EUR. For the year:

- Revenue: 60% from export customers invoiced in EUR at prices set in competitive euro-area markets, and 40% domestic sales in PLN.
- Costs: all labour in PLN. Materials are 55% local (PLN) and 45% EUR. Overheads are in PLN. Overall, roughly 75% of costs are in PLN.
- Financing: a EUR 12 million intragroup loan. There is no local bank debt.
- Receipts: EUR export receipts are converted into PLN monthly to pay payroll and local suppliers, and little EUR cash is retained.
- Operations: local management sets production schedules and procurement. Intragroup sales are about 10% of revenue. The entity services the loan interest from its own cash flows and can pay dividends.

| Indicator | Reading | Points toward |
| --- | --- | --- |
| Sales prices (primary) | 60% priced by euro-area competition. 40% domestic. | EUR (mixed) |
| Costs (primary) | About 75% PLN | PLN |
| Financing (secondary) | Intragroup loan in EUR | EUR |
| Retention of receipts (secondary) | Converted to PLN and not retained | PLN |
| Autonomy (IAS 21.11(a)) | Local management with significant autonomy | PLN |
| Intragroup proportion (IAS 21.11(b)) | About 10% | PLN |
| Remittability of cash flows (IAS 21.11(c)) | Cash flows are mostly local and dividends are available | PLN (moderately) |
| Debt service (IAS 21.11(d)) | Served from local operations | PLN |

**Output**

The primary indicators are mixed, so IAS 21.12 applies. The cost base, cash retention, autonomy, low intragroup volume, and self-funded debt service together point to **PLN**. The entity should document that EUR pricing in export markets and EUR financing were considered and weighed. A different fact pattern, such as a predominantly EUR cost base or a high share of intragroup sales, could support EUR. This is a judgment and not a formula, and a reasonable alternative conclusion needs its own supporting evidence.

#### Example 2: How the Conclusion Moves Gains Between Profit or Loss and OCI

**Example**

A subsidiary holds only cash of USD 500,000, funded by equity contributed at the opening date. The group presentation currency is USD. Rates are quoted as MXN per USD: opening 17.00, average 17.50, closing 18.00.

**Case A: functional currency is MXN.** The USD cash is a foreign currency monetary item.

- Opening: MXN 8,500,000 (500,000 × 17.00).
- Closing: MXN 9,000,000 (500,000 × 18.00).
- Exchange gain recognized in profit or loss: MXN 500,000, which is USD 28,571 at the average rate of 17.50.

**Case B: functional currency is USD.** The USD cash is a functional-currency item, so no exchange difference arises.

| Step | Case A (MXN functional) in USD | Case B (USD functional) in USD |
| --- | --- | --- |
| Opening net assets | 500,000 | 500,000 |
| Exchange gain in profit or loss | 28,571 | 0 |
| Translation difference in OCI | (28,571) | 0 |
| Closing net assets | 500,000 | 500,000 |

The OCI movement can be verified with the translation identity below, where rates are quoted as presentation currency per unit of functional currency ($r$), $NA_0$ is opening net assets, $NI$ is profit, $D$ is distributions, and $K$ is capital contributions. The terms $\bar r$, $r_D$, and $r_K$ are the rates used for profit, distributions, and contributions:

$$\Delta CTA = NA_{0}(r_{1}-r_{0}) + NI(r_{1}-\bar r) - D(r_{1}-r_{D}) + K(r_{1}-r_{K})$$

With $r_0 = 1/17$, $r_1 = 1/18$, and $\bar r = 1/17.5$, the movement is $8{,}500{,}000 \times (1/18 - 1/17) + 500{,}000 \times (1/18 - 1/17.5) = -27{,}778 - 794 = -28{,}571$.

**Output**

The functional currency conclusion changes reported profit by USD 28,571 with an equal and opposite OCI amount. Total comprehensive income is the same in both cases. This is why the judgment matters for earnings quality and for forensic review.

#### Example 3: Change in Functional Currency

**Example**

Harbor Marine Ltd. has a GBP functional currency until 31 December Year 1. On 1 January Year 2, long-term charter contracts, fuel, and vessel costs become predominantly USD-based, and management documents that the underlying conditions have changed. The entity moves to a USD functional currency prospectively. The rate on 1 January Year 2 is 1.25 USD per GBP.

| Item | GBP at 31 Dec Year 1 | USD at 1 Jan Year 2 | Treatment after the change |
| --- | --- | --- | --- |
| Vessels (net carrying amount) | 8,000,000 | 10,000,000 | New historical cost, depreciated going forward |
| Inventory (bunkers) | 400,000 | 500,000 | New historical cost |
| Cash (GBP) | 600,000 | 750,000 | Foreign currency monetary item |
| Borrowings (GBP term loan) | (3,000,000) | (3,750,000) | Foreign currency monetary item |
| **Net assets** | **6,000,000** | **7,500,000** |  |

At 31 December Year 2 the rate is 1.20 USD per GBP (ignoring flows during the year):

| Item | Closing USD | Exchange difference in profit or loss |
| --- | --- | --- |
| GBP loan: 3,000,000 × 1.20 = 3,600,000 vs 3,750,000 | 3,600,000 | Gain of 150,000 |
| GBP cash: 600,000 × 1.20 = 720,000 vs 750,000 | 720,000 | Loss of 30,000 |
| **Net exchange gain** |  | **120,000** |

**Output**

- No restatement of Year 1 or earlier periods occurs (IAS 21.35-37; ASC 830-10-45-7 to 45-9).
- The USD amounts for non-monetary items on the change date become their historical cost.
- Previously recognized translation differences in equity are not reclassified to profit or loss until disposal of the foreign operation.
- The fact and reason for the change are disclosed (IAS 21.54).
- Whether gross cost and accumulated depreciation are translated separately or only the net carrying amount is translated is a presentation point where practice may vary [Inference].

### Reassessment Triggers and Change Accounting

**Facts and events that may change the underlying conditions:**

- A shift in the currency of pricing, such as new long-term contracts in another currency
- A significant change in the cost base, such as relocating production or changing suppliers
- A refinancing into a different currency
- A restructuring of intragroup flows, such as centralizing procurement or invoicing
- Acquisition, disposal, or integration of the entity into another business unit
- Changes in the exchange regime, such as dollarization, devaluation, loss of a peg, or introduction of capital controls
- A change in the economy's hyperinflationary status

**Rules on changes:**

- **IFRS:** a change is applied prospectively from the date of change, and all items are translated at the spot rate on that date (IAS 21.35-37). Management preference or short-term fluctuations are not grounds for change.
- **US GAAP:** the change is allowed only when significant changes in economic facts and circumstances clearly indicate that the functional currency has changed. Previously issued financial statements are not restated (ASC 830-10-45-7). The translated amounts for nonmonetary assets at the change date become their new accounting basis, and CTA remains in AOCI until sale or liquidation of the investment (ASC 830-10-45-7 to 45-9; ASC 830-30-40).
- **Presentation currency changes are different:** under IFRS, a change in presentation currency is a change in accounting policy applied retrospectively under IAS 8 and restates comparatives. A functional currency change is not retrospective.

### Hyperinflationary Economies and Functional Currency

**Refresher:** a hyperinflationary economy is one with very high inflation, where the local currency loses purchasing power quickly. IAS 29 lists characteristics, including cumulative three-year inflation approaching or exceeding 100% (IAS 29.3(e)). US GAAP applies a more rule-based threshold of approximately 100% or more over three years (ASC 830-10-45-11).

The cumulative three-year rate is

$$I_{cum}=\prod_{t=1}^{3}(1+i_{t})-1$$

| Treatment | IFRS | US GAAP |
| --- | --- | --- |
| Functional currency of an entity in a hyperinflationary economy | Determined using IAS 21 as usual, and **cannot be replaced** by the parent's currency to avoid restatement (IAS 21.14) | The **parent's reporting currency** is deemed the functional currency (ASC 830-10-45-11) |
| Accounting consequence | Restate the financial statements using a general price index (IAS 29), then translate at the closing rate (IAS 21.42) | Remeasure foreign-currency books into the reporting currency, with remeasurement gains and losses in net income |
| Threshold | Judgment based on several characteristics, including the 100% indicator | Bright-line three-year cumulative inflation of about 100% |
| Exiting hyperinflation | IAS 21.43 and IAS 29 | The exchange rate at the date of change becomes the new accounting basis for the functional currency |

**Example**

Annual inflation is 40%, 30%, and 25% over three consecutive years:

$$I_{cum}=1.40\times1.30\times1.25-1=1.275\ \Rightarrow\ 127.5\%$$

The economy is highly inflationary under the ASC 830 threshold. If the rates were 20%, 25%, and 30%:

$$I_{cum}=1.20\times1.25\times1.30-1=0.95\ \Rightarrow\ 95\%$$

This is below 100%. The result is a near-threshold case, so the choice of price index, the trend, and forecasts require careful documentation. Under IAS 29, the other characteristics are also considered, so a 95% figure does not by itself settle the assessment. Practitioner groups publish monitoring lists, and current status should be checked against current sources.

### Interaction With Translation, Net Investments, Hedging, and Tax

#### Transaction Accounting in the Functional Currency (IFRS)

- Initial recognition uses the spot rate at the transaction date (IAS 21.21).
- At the end of each period, foreign currency monetary items use the closing rate. Non-monetary items at historical cost use the transaction date rate. Non-monetary items at fair value use the rate when fair value was determined (IAS 21.23).
- Exchange differences on monetary items go to profit or loss (IAS 21.28). When a gain or loss on a non-monetary item is in OCI, the exchange component is also in OCI (IAS 21.30).

#### Translation to the Presentation Currency (IFRS)

For any entity, regardless of its functional currency, translation to a different presentation currency uses the following procedures (IAS 21.39):

- Assets and liabilities at the closing rate.
- Income and expenses at the rates on the transaction dates, or an average rate if it approximates them.
- Resulting exchange differences in OCI.

#### Net Investment in a Foreign Operation

- A monetary item receivable from or payable to a foreign operation, with settlement neither planned nor likely in the foreseeable future, forms part of the net investment (IAS 21.15).
- In consolidated statements, exchange differences on that item are recognized in OCI and reclassified on disposal (IAS 21.32).
- Other intragroup monetary items create exchange differences that are not eliminated on consolidation and stay in profit or loss (IAS 21.45).
- US GAAP has an analogous exception for intra-entity foreign currency transactions of a long-term-investment nature (ASC 830-20-35-3).
- Designating or re-designating balances as "long-term investment" has direct earnings effects, which makes it a forensic focus.

#### Hedging

- A hedge of a net investment can be designated only for differences between the functional currency of the foreign operation and the parent's functional currency (IFRIC 16.10). A hedge of translation into a presentation currency alone does not qualify.

#### Deferred Tax

- If a non-monetary asset's tax base is in a different currency from the functional currency, IFRS recognizes deferred tax for temporary differences that arise from exchange movements (IAS 12.41).
- US GAAP does not recognize deferred tax for certain differences arising when historical-rate remeasurement applies and the tax basis is in local currency (ASC 740-10-25-3(f)).

#### Exchangeability

IAS 21 was amended for lack of exchangeability, effective for annual periods beginning on or after 1 January 2025. The amendments specify how to assess whether a currency is exchangeable and how to estimate a spot rate when it is not. They do not change the functional currency indicators. They do affect measurement and disclosure when a functional or foreign currency is not exchangeable.

### Disclosure Requirements

| Area | IFRS | US GAAP |
| --- | --- | --- |
| Exchange differences | Amount recognized in profit or loss (excluding those on financial instruments at FVTPL) and net exchange differences in OCI with a reconciliation of the translation reserve (IAS 21.52) | Aggregate transaction gains and losses in income (ASC 830-20-50) and an analysis of changes in CTA (ASC 830-30-50) |
| Functional and presentation currency | State the presentation currency. When it differs from the functional currency, state that fact, the functional currency, and the reason for the different presentation currency (IAS 21.53) | Reporting currency and accounting policy for foreign currency translation, which registrants typically disclose in significant accounting policies |
| Change in functional currency | Disclose the fact and the reason for a change in the functional currency of the reporting entity or a significant foreign operation (IAS 21.54) | Disclosure of the change and its effects as part of significant accounting policies |
| Significant judgments | Judgments in determining functional currency in the significant judgments disclosure (IAS 1 and its successor) | Critical accounting estimates and policies for registrants |
| Hyperinflation | IAS 29.39 | ASC 830 and SEC reporting practice |

### IFRS and US GAAP Comparison

| Topic | IFRS (IAS 21) | US GAAP (ASC 830) |
| --- | --- | --- |
| Definition | Currency of the primary economic environment | Same, with emphasis on where the entity primarily generates and expends cash |
| Indicator structure | Primary indicators first, then secondary and foreign operation factors | Six indicator categories, no stated hierarchy |
| Mixed indicators | Judgment (IAS 21.12) | Judgment based on most faithful portrayal of economic results |
| Unit of assessment | Each entity | Each foreign entity, including distinct and separable operations |
| Process when functional currency is not the books' currency | Transactions accounted for in the functional currency under IAS 21.21-23 | Remeasurement under ASC 830-10-45-17 |
| Change in functional currency | Prospective (IAS 21.35-37) | Prospective, no restatement (ASC 830-10-45-7) |
| Hyperinflationary economy | IAS 29 restatement and then translation | Parent's currency becomes the functional currency |
| Hyperinflation threshold | Multiple characteristics, including 100% cumulative inflation | About 100% cumulative inflation over three years |
| Presentation currency | Any currency (IAS 21.17) | Reporting currency chosen by the entity, typically USD for US registrants |
| Deferred tax on exchange effects on non-monetary assets | Recognized when tax base is in another currency (IAS 12.41) | Prohibited for certain historical-rate remeasurement differences (ASC 740-10-25-3(f)) |
| Net investment hedges | IFRIC 16 | ASC 815 and ASC 830-20-35-3 |

### Forensic Accounting Perspective

#### Why Functional Currency Attracts Manipulation

The conclusion is a judgment based on contracts and cash flows that outsiders cannot easily observe. It affects:

- whether gains and losses fall in profit or loss or OCI,
- the measurement of non-monetary assets after a change,
- whether hyperinflation accounting applies,
- deferred tax,
- covenant and KPI calculations, and
- the size of the CTA recycled on disposal.

Management can also time a change or re-designate balances around expected devaluations.

#### Red Flags and Corresponding Tests

| Red flag | Possible scheme | Forensic procedure |
| --- | --- | --- |
| Functional currency changed shortly before a devaluation or near a hyperinflation threshold | Avoiding exchange losses in profit or loss, or avoiding hyperinflation accounting | Compare change date to rate movements and inflation data. Review board minutes, contracts, and evidence that underlying conditions changed. Confirm IAS 21.14 was respected. |
| Conclusion rests on invoicing currency alone, with the cost base ignored | One-indicator rationale for a preferred outcome | Re-perform the indicator analysis using payroll, supplier, and treasury data |
| Similar subsidiaries have different functional currencies with no documented difference | Selective conclusions to shift exchange effects | Compare entity profiles, contracts, and memos. Test for consistency across the group. |
| Documentation cites reporting convenience, listing, or parent preference | Conclusion not based on IAS 21.9-12 or ASC 830-10-55 | Review the memo. Treat statements such as "to simplify consolidation" as a deficiency. |
| Intragroup balances re-designated as long-term investment after losses accrue | Moving exchange losses from profit or loss to OCI | Review intragroup agreements, repayment history, and settlement plans. Test whether settlement is truly neither planned nor likely. |
| Frequent changes in functional currency | Opportunistic changes and non-monetary reset effects | Review each trigger event and compare new historical cost to fair values for step-ups. |
| Large exchange gains in profit or loss while peers report them in OCI | Aggressive functional currency conclusion | Peer benchmarking of exchange differences and CTA to profit before tax |
| Use of favourable or unofficial exchange rates without support | Misstated translation or remeasurement | Verify rates to official sources, settlement evidence, and bank statements. Consider the exchangeability amendments. |
| Hyperinflation not applied for an economy with high inflation | Understating restatement effects | Compute cumulative inflation from official and independent indices. Check consistency with peers and monitoring lists. |
| CTA balances unreconciled or recycled inconsistently on disposal | Gain or loss manipulation at exit | Re-perform the CTA roll-forward and recycling on disposal |

#### Data Analytics

- **Currency mix testing:** sample invoices, payroll, and supplier payments to confirm that the shares $w^{rev}_c$ and $w^{cost}_c$ match the documentation.
- **Exchange gains intensity:** $FXI = |FX_{PL}| / |PBT|$ over time and relative to peers.
- **CTA roll-forward integrity:** the opening balance plus the movement from the translation identity should reconcile to the closing balance. Unexplained residuals indicate error or manipulation.
- **Timing analysis:** map functional currency changes, re-designations, and rate changes on a single timeline.

**Key Points**

- Evidence for functional currency should come from external and contractual sources, including invoices, bank confirmations, payroll records, and executed agreements, and not from management assertions alone.
- Detection effectiveness may vary by jurisdiction, industry, and the complexity of the group's structure.

### Common Pitfalls

1. Treating presentation currency, which is a free choice, as functional currency, which is a determination.
2. Defaulting to the currency of the country of incorporation, the stock exchange listing, or the parent.
3. Relying on a single indicator such as invoicing currency without analyzing costs, financing, and cash retention.
4. Ignoring the foreign operation factors when assessing a subsidiary that depends on its parent.
5. Failing to document the weighting and the contrary evidence when indicators are mixed.
6. Failing to reassess after a business model change, refinancing, or restructuring of intragroup flows.
7. Restating comparatives for a change in functional currency, which is prospective.
8. Reclassifying accumulated translation differences to profit or loss on a change of functional currency, instead of waiting for disposal of the foreign operation.
9. Adopting the parent's functional currency to avoid IAS 29 restatement, which IAS 21.14 prohibits.
10. Assuming all intragroup exchange differences go to OCI on consolidation, when only those on net investment items do.
11. Applying hedge accounting for translation into a presentation currency, which does not qualify as a net investment hedge.
12. Overlooking deferred tax effects of currency differences between functional currency and tax basis.

### Comparative Summary

| Item | IFRS | US GAAP |
| --- | --- | --- |
| Starting guidance | IAS 21.8-14 | ASC 830-10-45 and 55-3 to 55-7 |
| Primary approach | Hierarchy of indicators plus judgment | Indicator categories plus judgment |
| Change | Prospective at the spot rate on the date of change | Prospective at the rate on the date of change, no restatement |
| Hyperinflation | IAS 29 restatement, then translation | Parent's currency as functional currency |
| Transaction differences | Profit or loss | Net income |
| Translation differences | OCI | OCI (CTA in AOCI) |
| Disposal | Reclassify translation reserve to profit or loss | Release CTA into net income on sale or liquidation |
| Presentation currency | Free choice | Reporting currency chosen by the entity |

Standard paragraph references reflect the standards as commonly cited. Confirm them against the current authoritative text, including amendments and local adoption, and note that conclusions depend on specific facts.

**Conclusion**

Functional currency determination links the economics of an entity to its accounting. IFRS prioritizes sales prices and costs, then uses financing, cash retention, and the foreign operation factors as support. US GAAP weighs six categories of indicators without a stated order. Both frameworks require judgment when indicators are mixed, require reassessment only when underlying conditions change, and apply changes prospectively. Because a different conclusion can shift exchange effects between profit or loss and OCI, change the measurement of non-monetary items, trigger or avoid hyperinflation accounting, and affect deferred tax and disposal gains, the determination is a recurring focus of forensic review. Strong practice combines quantified currency-mix data, a contemporaneous judgment memo, consistent application across comparable entities, and independent verification against contracts, bank records, and payroll data.

**Related Topics**

- Transaction accounting: initial measurement, monetary versus non-monetary items, and settlement differences
- Translation of foreign operations: current rate method, average rates, and translation reserve roll-forwards
- Remeasurement and the temporal method under US GAAP
- Hyperinflationary accounting (IAS 29): price indices, restatement mechanics, and exit from hyperinflation
- Net investment in a foreign operation and hedging (IFRIC 16, ASC 815)
- Goodwill and fair value adjustments on foreign acquisitions
- Disposal of foreign operations: recycling of translation reserve, direct versus step-by-step consolidation
- Lack of exchangeability (IAS 21 amendments) and spot rate estimation
- Advance consideration and the transaction date (IFRIC 22)
- Deferred tax on foreign currency differences and outside basis differences
- Forensic analysis of exchange gains, intragroup balances, and cumulative translation adjustments