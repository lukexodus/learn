## Remeasurement Using the Temporal Method

Remeasurement is the process of restating an entity's accounting records from a currency that is not its functional currency into its functional currency. The temporal method is the set of rate-assignment rules used to do this. Each balance is converted at the exchange rate that matches the **date and basis on which the item is measured**, so the converted amounts equal what the entity would have recorded had it kept its books in the functional currency from the start. In US GAAP, the Foreign Currency Matters topic (ASC 830) requires this approach. The method's name and mechanics are distinctive to US GAAP.

### Definition and Scope

**Remeasurement** (also called *conversion* in older literature) applies in two situations under US GAAP:

1. **Books kept in a non-functional currency.** A foreign subsidiary, branch, or investee records transactions in local currency (LC), but its functional currency is the parent's reporting currency (for a US parent, the US dollar, USD).
2. **Highly inflationary economies.** The entity's local currency is that of a highly inflationary economy, so the reporting currency is deemed the functional currency and the books are remeasured.

Two related terms are easy to confuse:

| Term | Purpose | Where gain or loss goes |
| --- | --- | --- |
| **Remeasurement** (temporal method) | Restate LC records into the functional currency | Net income |
| **Translation** (current rate method) | Convert functional-currency statements into a different reporting currency | Cumulative translation adjustment (CTA) in other comprehensive income |

Both can occur in sequence. If an entity's books are in a third currency, remeasure first into the functional currency, then translate into the reporting currency.

### Authoritative Framework

**US GAAP (ASC 830):**

- ASC 830-10 sets functional currency indicators, translation, and remeasurement rules.
- ASC 830-20 covers foreign currency transactions.
- ASC 830-30 covers translation of financial statements.
- ASC 830-740 covers income tax consequences.

Verify specific paragraph references against the current Codification, because paragraph numbering is updated over time.

**IFRS (IAS 21):** IAS 21 does not use the label "temporal method." It reaches a similar result through the functional currency approach (see the IFRS Perspective section below).

### Functional Currency Determination (Refresher)

The **functional currency** is the currency of the primary economic environment in which the entity operates, usually the one in which it generates and expends cash. Indicators evaluated under ASC 830-10-55 include:

- Cash flow indicators: whether cash flows are in LC and independent of the parent's cash flows, or directly affect the parent's cash flows.
- Sales price indicators: whether prices respond to exchange rate changes and worldwide competition or to local conditions.
- Sales market indicators: whether the active market is local or the parent's country, or whether sales are denominated in the parent's currency.
- Expense indicators: whether costs are primarily local or sourced from the parent's country.
- Financing indicators: whether debt is denominated in LC or relies on parent funding.
- Intra-entity transaction indicators: the volume of transactions with the parent and the degree of operational interrelation.

When the indicators point toward the parent's currency (the foreign entity is an extension of the parent's operations), the temporal method applies. When they point toward LC (a relatively self-contained entity), the current rate method applies.

### Conceptual Logic of the Temporal Method

The method preserves each item's **measurement basis**:

- Items carried at **past exchange prices** (historical cost) keep the exchange rate in effect when they arose.
- Items carried at **current or future exchange prices** (money, money claims, fair values) are converted at the rate for the measurement date.

This makes the balance sheet's rate depend on the *attribute being measured* rather than on the item's maturity (current versus noncurrent). Because monetary items are converted at the current rate but nonmonetary items are not, a **net monetary exposure** arises. The remeasurement gain or loss is the economic consequence of holding a net monetary asset or liability position while exchange rates move.

### Monetary vs Nonmonetary Classification

| Category | Examples | Rate applied |
| --- | --- | --- |
| **Monetary assets** | Cash, accounts and notes receivable, allowance for doubtful accounts (contra), loans receivable | Current (closing) rate |
| **Monetary liabilities** | Accounts payable, accrued liabilities, notes and bonds payable, lease liabilities, income taxes payable | Current (closing) rate |
| **Nonmonetary, historical cost** | Inventory at cost, prepaid expenses, property, plant and equipment, accumulated depreciation, intangibles, deferred charges, deferred revenue | Historical rate (rate on the date the item was acquired or incurred) |
| **Nonmonetary, at fair value or market** | Inventory written down to net realizable value, equity securities at fair value | Rate on the valuation date |
| **Equity** | Common stock, additional paid-in capital | Historical rate (issuance date) |

**Key Points**

- Classification turns on whether the item will be settled in a fixed number of currency units (monetary) or is a claim on goods, services, or residual interests (nonmonetary).
- Deferred income taxes require judgment. Deferred tax balances are generally remeasured at the current rate. However, ASC 740 prohibits recognizing deferred taxes on differences caused by exchange rate changes or tax indexing when the tax basis is in LC and the item is remeasured at historical rates (ASC 740-10-25-3).
- Deferred revenue (unearned revenue) is typically treated as nonmonetary and remeasured at the historical rate unless the entity expects to settle it with cash refunds.
- Classification of unusual items (such as certain prepaid assets, advances, or contract balances) depends on the facts. Behavior may vary by instrument terms.

### Rate Assignment Rules

**Balance sheet**

| Item | Rate |
| --- | --- |
| Monetary items | Current rate (closing rate at the balance sheet date) |
| Nonmonetary items carried at past cost | Historical rate |
| Nonmonetary items carried at fair value | Rate on the date of the fair value measurement |
| Capital stock and paid-in capital | Historical rate |
| Retained earnings | Rollforward: beginning balance (in USD) plus net income (USD) less dividends at the declaration-date rate |

**Income statement**

| Item | Rate |
| --- | --- |
| Revenues and expenses incurred evenly through the period | Weighted-average rate (or actual transaction-date rates) |
| Cost of goods sold | Historical rates applicable to beginning inventory and purchases, per the cost-flow assumption (beginning inventory at historical rate, plus purchases at transaction-date or average rate, less ending inventory at its historical rate) |
| Depreciation and amortization | Historical rate of the underlying asset |
| Write-offs of prepaid expenses | Historical rate of the prepaid asset |
| Revenue recognized from deferred revenue | Historical rate of the deferred revenue liability |
| Gains and losses from sale of nonmonetary assets | Historical rate of the asset for its carrying amount; transaction-date rate for proceeds |

**Key Points**

- Using a weighted-average rate for revenues and most expenses is a practical expedient allowed when it approximates the result of using transaction-date rates.
- Weighted-average rates are inappropriate if the transactions are highly concentrated or if rates fluctuate heavily in a non-linear pattern. In that case, use shorter-period averages or actual rates [Inference: the materiality threshold for abandoning a single annual average is a matter of judgment].

### Step-by-Step Procedure

1. **Determine the functional currency** and confirm that remeasurement (not translation) is required.
2. **Verify the LC trial balance** is prepared under US GAAP (convert local GAAP differences first).
3. **Classify** each account as monetary, nonmonetary at historical cost, or nonmonetary at fair value.
4. **Compile the historical rate layers** for nonmonetary items (acquisition dates for equipment, inventory purchase dates, capital issuance).
5. **Remeasure the balance sheet:** monetary items at the closing rate and nonmonetary items at historical rates.
6. **Remeasure the income statement** using average rates, with historical rates for expenses tied to nonmonetary assets.
7. **Roll forward retained earnings** in USD, remeasuring dividends at the declaration-date rate.
8. **Compute the remeasurement gain or loss** as the balancing figure.
9. **Prove the gain or loss** independently using a net monetary position analysis.
10. **Report** the gain or loss in net income, and make required disclosures.

```mermaid
flowchart TD
    A["Local-currency books"] --> B{"Is local currency the functional currency?"}
    B -- "Yes" --> C["Translate with current rate method"]
    C --> C1["Gain or loss to CTA in OCI"]
    B -- "No: USD is functional" --> D["Remeasure with temporal method"]
    B -- "Highly inflationary economy" --> D
    D --> E{"Classify each account"}
    E -- "Monetary" --> F["Convert at current rate"]
    E -- "Nonmonetary at cost" --> G["Convert at historical rate"]
    E -- "Nonmonetary at fair value" --> H["Convert at valuation-date rate"]
    F --> I["Remeasured USD balance sheet"]
    G --> I
    H --> I
    D --> J["Convert income statement at average or historical rates"]
    I --> K["Compute remeasurement gain or loss as balancing figure"]
    J --> K
    K --> L["Include in net income"]
```

### Remeasurement Gain or Loss: Mechanics and Proof

The remeasurement gain or loss arises because monetary items are converted at the closing rate while the transactions that created them were recorded at earlier rates. It can be proven independently of the balancing figure using the entity's **net monetary position** (NMP), defined as monetary assets minus monetary liabilities, in LC.

Let $S$ denote the exchange rate in USD per unit of LC, $S_{0}$ the rate at the start of the period, $S_{1}$ the closing rate, and $S_{t}$ the rate when each monetary flow occurred. Then:

$$G = \text{NMP}_{0}\,(S_{1}-S_{0}) + \sum_{t}\Delta\text{NMP}_{t}\,(S_{1}-S_{t})$$

A positive $G$ is a gain; a negative $G$ is a loss.

**Directional rules** (for a depreciating LC, meaning $S_{1} < S_{0}$):

| Position | LC depreciates | LC appreciates |
| --- | --- | --- |
| Net monetary **assets** | Loss | Gain |
| Net monetary **liabilities** | Gain | Loss |

The intuition is that net monetary assets are claims on LC that buy fewer USD as LC weakens, while net monetary liabilities are obligations that become cheaper to repay in USD terms.

### Worked Example

**Example**

A US parent (reporting currency USD) owns a foreign subsidiary whose functional currency is the USD but whose books are kept in foreign currency units (FC). All amounts below are in FC unless stated; exchange rates are quoted as USD per FC. The case is simplified for teaching purposes.

**Facts:**

- On January 1, Year 1, the subsidiary issued common stock for FC 1,000,000, borrowed FC 450,000 (long-term debt), and purchased equipment for FC 1,000,000 cash. Equipment has a 10-year life, straight-line, no salvage value.
- Ending inventory of FC 400,000 (FIFO) was acquired in the fourth quarter. There was no beginning inventory.
- Dividends of FC 50,000 were declared during the year.

**Exchange rates (USD per FC):**

| Date or period | Rate |
| --- | --- |
| January 1, Year 1 (stock issuance, equipment purchase, borrowing) | 0.50 |
| Average for Year 1 | 0.46 |
| Fourth-quarter inventory purchase date | 0.42 |
| Dividend declaration date | 0.43 |
| December 31, Year 1 (closing) | 0.40 |

**Subsidiary income statement for Year 1 (FC):**

| Line item | FC |
| --- | --- |
| Sales | 2,000,000 |
| Cost of goods sold (purchases 1,700,000 less ending inventory 400,000) | 1,300,000 |
| Depreciation | 100,000 |
| Other operating expenses | 400,000 |
| Income before taxes | 200,000 |
| Income tax expense | 50,000 |
| Net income | 150,000 |

**Subsidiary balance sheet at December 31, Year 1 (FC):**

| Account | FC |
| --- | --- |
| Cash | 200,000 |
| Accounts receivable | 300,000 |
| Inventory | 400,000 |
| Equipment | 1,000,000 |
| Accumulated depreciation | (100,000) |
| **Total assets** | **1,800,000** |
| Accounts payable | 250,000 |
| Long-term debt | 450,000 |
| Common stock | 1,000,000 |
| Retained earnings | 100,000 |
| **Total liabilities and equity** | **1,800,000** |

**Output** (remeasured income statement, in USD)

| Line item | FC | Rate | USD |
| --- | --- | --- | --- |
| Sales | 2,000,000 | 0.46 (average) | 920,000 |
| Purchases | 1,700,000 | 0.46 (average) | 782,000 |
| Less ending inventory | (400,000) | 0.42 (historical) | (168,000) |
| Cost of goods sold | 1,300,000 | — | 614,000 |
| Depreciation | 100,000 | 0.50 (historical) | 50,000 |
| Other operating expenses | 400,000 | 0.46 (average) | 184,000 |
| Income tax expense | 50,000 | 0.46 (average) | 23,000 |
| Income before remeasurement gain |  |  | 49,000 |
| **Remeasurement gain** |  |  | **10,500** |
| **Net income** |  |  | **59,500** |

**Output** (remeasured balance sheet at December 31, Year 1, in USD)

| Account | FC | Rate | USD |
| --- | --- | --- | --- |
| Cash | 200,000 | 0.40 (current) | 80,000 |
| Accounts receivable | 300,000 | 0.40 (current) | 120,000 |
| Inventory | 400,000 | 0.42 (historical) | 168,000 |
| Equipment | 1,000,000 | 0.50 (historical) | 500,000 |
| Accumulated depreciation | (100,000) | 0.50 (historical) | (50,000) |
| **Total assets** |  |  | **818,000** |
| Accounts payable | 250,000 | 0.40 (current) | 100,000 |
| Long-term debt | 450,000 | 0.40 (current) | 180,000 |
| Common stock | 1,000,000 | 0.50 (historical) | 500,000 |
| Retained earnings (59,500 net income less 21,500 dividends) |  |  | 38,000 |
| **Total liabilities and equity** |  |  | **818,000** |

Dividends are remeasured at the declaration-date rate: $50{,}000 \times 0.43 = 21{,}500$ USD.

**Proof of the remeasurement gain using the net monetary position**

The subsidiary's net monetary position was zero immediately after the January 1 events (stock issuance and borrowing provided cash that was used for equipment, with the debt offsetting the remaining cash). During the year, net monetary flows were:

| Flow | FC | Rate when incurred | $S_{1}-S_{t}$ | Effect (USD) |
| --- | --- | --- | --- | --- |
| Sales (inflow) | +2,000,000 | 0.46 | −0.06 | −120,000 |
| Purchases (outflow) | −1,700,000 | 0.46 | −0.06 | +102,000 |
| Other operating expenses (outflow) | −400,000 | 0.46 | −0.06 | +24,000 |
| Income taxes (outflow) | −50,000 | 0.46 | −0.06 | +3,000 |
| Dividends (outflow) | −50,000 | 0.43 | −0.03 | +1,500 |
| **Total gain** |  |  |  | **+10,500** |

The proof matches the balancing figure of 10,500. The ending net monetary position is a net liability of FC 200,000 (200,000 + 300,000 − 250,000 − 450,000). Holding a net monetary liability while FC depreciated produces a gain, consistent with the directional rules.

**Conclusion**

Remeasured net income is USD 59,500, of which USD 10,500 is the unrealized remeasurement gain. Net income before the gain (USD 49,000) reflects operating results converted at historical and average rates.

### Comparison with the Current Rate Method

| Feature | Temporal method (remeasurement) | Current rate method (translation) |
| --- | --- | --- |
| Functional currency | Parent's (reporting) currency | Local currency |
| Balance sheet exposure | Net monetary position | Net assets (equity) |
| Nonmonetary assets | Historical rate | Current rate |
| Revenues and expenses | Average rate; historical for related items | Average (or transaction-date) rate for all |
| Gain or loss destination | Net income | CTA in OCI, recycled on disposal or liquidation |
| Effect on ratios | Distorts margins and ratios because of mixed rates | Preserves LC ratios |
| Equity at historical rates | Yes | Yes (contributed capital) |

In the worked example, the exposure under the temporal method is the FC 200,000 net monetary liability, whereas under the current rate method it would be the FC 1,100,000 of net assets. The same exchange rate movement therefore produces different measured gains and losses.

### Special Issues

**Inventory and lower of cost or net realizable value (LCNRV).** The write-down test compares cost and market value in the **functional currency**. A write-down can therefore occur in the remeasured amounts even if none is needed in the local-currency books, or the reverse. Once a write-down is recorded, the written-down amount becomes the new historical-cost basis [Inference: apply the guidance in ASC 830-10-45 and ASC 330 together, and verify current treatment].

**Cost-flow assumptions.** FIFO, LIFO, and weighted-average methods determine which historical rate layers sit in ending inventory and cost of goods sold. LIFO generally requires tracking multiple historical rate layers over time.

**Property, plant and equipment.** Maintain a rate layer per acquisition date. Accumulated depreciation and depreciation expense use the same historical rate as the underlying asset, so the net book value ratio is preserved.

**Deferred income taxes.** Under ASC 740-10-25-3, no deferred tax is recognized for differences arising from exchange rate changes or tax indexing in the situation described above. Deferred taxes on other temporary differences are remeasured at the current rate. Presentation of the remeasurement effect on deferred tax balances (within deferred tax expense or within the remeasurement gain or loss) may depend on accounting policy [Unverified: confirm against ASC 830-740].

**Intercompany balances.** Intra-entity monetary balances create remeasurement gains and losses that do **not** eliminate on consolidation, since they affect consolidated net income. Long-term investment-type intra-entity balances whose settlement is not planned or anticipated are an exception: for those, ASC 830-20 directs gains and losses to CTA when translating, which is relevant only when translation applies.

**Hedges and derivatives.** Hedging relationships (ASC 815) can offset remeasurement exposure. A net investment hedge applies to translated net assets, not to remeasured entities. Forward contracts or foreign currency debt may economically hedge a net monetary position [Inference: hedge designation depends on documentation and effectiveness criteria].

**Dividends.** Remeasure at the declaration-date rate. If the dividend is paid later at a different rate, the difference is a foreign currency transaction gain or loss on the monetary dividend payable.

### Hyperinflationary Economies

When the local economy is **highly inflationary**, US GAAP treats the reporting currency as the functional currency, which forces remeasurement using the temporal method.

**Definition.** An economy is highly inflationary when cumulative inflation over three years is approximately 100% or more. That equals an average of about 26% per year when compounded:

$$(1+i)^{3} = 2 \;\Rightarrow\; i = 2^{1/3}-1 \approx 0.26$$

**Mechanics:**

- The reporting-currency amounts of nonmonetary items at the date of change become their accounting basis going forward, and previously accumulated translation adjustments in equity are not recycled until a sale or liquidation.
- Subsequent period remeasurement then follows the standard temporal method.
- Designations are monitored by authoritative bodies, such as the AICPA's International Practices Task Force, and change over time. Examples have included Venezuela, Argentina, and Turkey in recent years [Unverified: confirm current status before applying].

**Key Points**

- Under US GAAP, the hyperinflation remedy is remeasurement into USD; under IFRS, IAS 29 requires restating statements for a general price index before translation. The two frameworks produce different results for the same economy.
- A change into or out of hyperinflationary status is a change in functional currency treatment requiring careful date-specific analysis.

### IFRS Perspective

IAS 21 uses the functional currency approach without a named temporal method:

- **Foreign currency transactions (IAS 21.21–.23):** monetary items are reported at the closing rate, nonmonetary items measured at historical cost at the transaction-date rate, and nonmonetary items at fair value at the rate when fair value was determined.
- **Exchange differences (IAS 21.28):** differences on settlement or on reporting monetary items at closing rates are recognized in profit or loss.
- **Presentation currency differences:** translating functional-currency statements into a different presentation currency uses closing rates for assets and liabilities and transaction-date (or average) rates for income and expenses, with differences in OCI.
- **Hyperinflation (IAS 29 and IAS 21.42):** statements of a hyperinflationary entity are restated using a general price index, then translated at the closing rate.
- **Functional currency hierarchy:** IAS 21 distinguishes primary and secondary indicators, and when indicators are mixed, management gives priority to the primary indicators [Inference: judgment-dependent].

Practical result: the remeasurement of an entity's monetary balances in IFRS profit or loss closely mirrors the US GAAP temporal method for transactions, but IFRS does not prescribe a standalone remeasurement of a foreign subsidiary into the parent's currency.

### Disclosure Requirements

Under ASC 830 and related guidance, entities should disclose (verify against current requirements):

- The **aggregate transaction gain or loss** included in net income for the period, including remeasurement amounts.
- The functional currency determination basis where significant judgment is exercised.
- The **rate changes** after the balance sheet date, when material.
- Accounting policies for foreign currency translation and remeasurement.
- For highly inflationary subsidiaries, the effect and the timing of the change in treatment, and amounts of related net monetary positions where material.
- Disclosures under ASC 815 for any derivatives used to hedge exposure.

### Forensic Accounting Perspective

Remeasurement is a recurring source of earnings manipulation risk because it involves judgment (functional currency, classification), discretionary inputs (rates), and a balancing figure that can conceal errors or intentional misstatements.

| Red flag | Why it matters | Forensic test |
| --- | --- | --- |
| Frequent or unexplained changes in functional currency | Shifts exchange effects between net income and OCI to smooth or boost earnings | Reperform the functional currency indicator analysis; compare to peers and prior periods; review board and audit committee minutes |
| Remeasurement gains consistently offset operating weakness | Gains may be used to mask poor operating performance | Compare the gain with the NMP-based expectation; trend analysis |
| Large remeasurement gain or loss inconsistent with net monetary position and rate move | Possible rate misapplication, misclassification, or plug-figure abuse | Recompute using $G = \text{NMP}_{0}(S_{1}-S_{0}) + \sum \Delta\text{NMP}_{t}(S_{1}-S_{t})$ |
| Use of non-market or inconsistent exchange rate sources | Cherry-picked rates alter gains or losses | Tie rates to independent sources (central bank, recognized financial data providers) and test consistency across periods |
| Reclassifying monetary items as nonmonetary (e.g., deposits, long-term receivables, deferred revenue) | Moves balances from current to historical rate and changes recognized gains or losses | Examine contracts and settlement terms for each reclassified balance |
| Unsupported historical rate layers for inventory, equipment, and capital | Misstated COGS, depreciation, and equity | Re-trace layers to source documents, invoices, and capital registers |
| Intercompany loans recorded with ambiguous settlement terms | Gains or losses moved between net income and CTA based on "permanent investment" claims | Review legal agreements, repayment history, and management intent |
| Avoidance or delay of hyperinflation designation | Overstated nonmonetary asset values and understated inflation effects | Compare cumulative inflation data from published indices to the company's conclusions |
| Retained earnings that do not roll forward | Indicates plug entries or hidden adjustments | Recalculate retained earnings from the opening balance, net income, and dividends at declaration-date rates |

**Analytical procedures** include comparing the gain or loss to the expected result from the net monetary position and rate change, benchmarking effective COGS rates against the average rate, and checking that the remeasured balance sheet balances without unexplained residuals.

### Common Errors

- Remeasuring all balance sheet items at the closing rate (confusing remeasurement with translation).
- Using the average rate for depreciation instead of the historical rate of the asset.
- Treating inventory at cost as monetary.
- Posting the remeasurement gain or loss to CTA in OCI instead of net income.
- Ignoring the LCNRV test in functional currency terms.
- Using the closing rate for dividends instead of the declaration-date rate.
- Omitting the net monetary position proof, leaving the balancing figure unvalidated.
- Recognizing deferred taxes on exchange-rate-driven temporary differences prohibited by ASC 740-10-25-3.

### Practice Problems

1. **Rate selection.** State the rate (current, historical, or average) for: (a) allowance for doubtful accounts, (b) prepaid insurance, (c) deferred revenue, (d) bonds payable, (e) amortization of a patent, (f) sales revenue.

   *Answer:* (a) current; (b) historical; (c) historical (nonmonetary, unless refundable in cash); (d) current; (e) historical; (f) average.
2. **Gain or loss direction.** A subsidiary holds a constant net monetary liability of FC 500,000 all year. FC depreciates from 0.20 to 0.18 USD per FC. Compute the remeasurement gain or loss.

   *Answer:* $G = (-500{,}000)\times(0.18-0.20) = +10{,}000$ USD, a gain.
3. **Conceptual.** Explain why a subsidiary with large net monetary assets generally reports remeasurement losses when its local currency depreciates, and whether the gain or loss affects net income or OCI.

   *Answer:* Net monetary assets are LC claims that convert into fewer USD at lower rates, producing a loss recognized in net income under the temporal method.

**Key Points**

- The temporal method retains each item's measurement basis by converting monetary items at the current rate and nonmonetary items at historical rates.
- Remeasurement gains and losses flow through net income, not OCI.
- The gain or loss is a balancing figure that must be proven using the net monetary position.
- Exposure under the temporal method is the net monetary position; under the current rate method it is net assets.
- Hyperinflation under US GAAP triggers remeasurement into the reporting currency; IFRS requires index restatement before translation.
- Forensic risk centers on functional currency judgments, classification, rate sources, historical layers, and plug figures.

**Related Topics**

- Current Rate Method and Cumulative Translation Adjustment
- Functional Currency Assessment and Changes
- Foreign Currency Transactions and Hedging (ASC 830-20 and ASC 815)
- Net Investment Hedges
- Hyperinflationary Accounting under IAS 29 and ASC 830
- Foreign Currency Effects on Consolidation and Intercompany Eliminations
- Income Taxes on Foreign Operations (ASC 740 and ASC 830-740)
- Forensic Analysis of Currency-Related Earnings Management