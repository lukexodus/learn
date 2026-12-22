## Lower of Cost and Net Realizable Value

The lower of cost and net realizable value (LCNRV) rule is a subsequent-measurement requirement for inventory. Inventory is initially recorded at cost. At each reporting date it is carried at the lesser of that cost and the amount the entity expects to realize from selling it, net of the further costs needed to complete and sell it. The rule keeps inventory from being carried at more than its expected recoverable amount, so losses are recognized in the period the decline in value occurs rather than in the period of sale.

### Conceptual Foundation

**Key Points**

- Inventory is an asset because it is expected to generate future economic benefit. When expected proceeds fall below carrying cost, the excess is not recoverable and no longer meets the asset definition.
- Causes of cost exceeding NRV include physical deterioration, obsolescence, falling selling prices, and increased costs of completion or sale.
- The rule is asymmetric. Declines are recognized immediately, but recoveries are recognized only to a limited extent (IFRS) or not at all (US GAAP).
- The rule is a measurement test applied after cost has been determined by a cost formula (specific identification, FIFO, weighted average, LIFO under US GAAP only).

### Governing Standards and Scope

| Dimension | IFRS (IAS 2) | US GAAP (ASC 330-10) |
| --- | --- | --- |
| Measurement basis | Lower of cost and NRV for all inventory | Lower of cost and NRV for inventory measured under FIFO or average cost (since ASU 2015-11) |
| LIFO and retail inventory method | LIFO prohibited; retail method permitted only if the result approximates cost | Lower of cost or market (LCM) retained for LIFO and the retail inventory method |
| Reversal of write-downs | Required when circumstances change, capped at the original write-down | Prohibited; write-down creates a new cost basis (interim-period exception) |
| Grouping | Item by item normally; similar or related items may be grouped | Individual item, major category, or total, depending on circumstances |
| Exemptions | Commodity broker-traders at fair value less costs to sell; producers of agricultural and forest products, and minerals, at NRV under industry practice | Certain agricultural, mining, and commodity inventories at NRV under established industry practice |
| Related loss on purchase commitments | Onerous contract analysis under IAS 37 | Loss recognized on firm, noncancelable purchase commitments |

Behavior may vary by standard version, jurisdiction, and entity-specific elections. ASU 2015-11 became effective for public entities for fiscal years beginning after December 15, 2016.

### Core Definitions and Formulas

**Net realizable value (NRV)** is the estimated selling price in the ordinary course of business, less the estimated costs of completion and the estimated costs necessary to make the sale. NRV is entity-specific and differs from fair value, which is a market-participant measure.

$$NRV = ESP - CTC - CTS$$

where $ESP$ is the estimated selling price, $CTC$ the estimated costs to complete, and $CTS$ the estimated costs to sell (commissions, freight-out, packaging, and other directly attributable disposal costs).

$$Carrying\ Amount = \min(Cost,\ NRV)$$



$$Write\text{-}down = \max(0,\ Cost - NRV)$$

**Lower of cost or market (US GAAP, LIFO and retail method only)**

- **Replacement cost ($RC$)**: current cost to purchase or reproduce the item.
- **Ceiling**: NRV.
- **Floor**: NRV less a normal profit margin ($NPM$).
- **Market**: the middle value of the three amounts above.

$$Market = \operatorname{median}(RC,\ NRV_{ceiling},\ NRV - NPM)$$



$$Carrying\ Amount = \min(Cost,\ Market)$$

### Decision Logic

```mermaid
flowchart TD
    A["Identify inventory item or group"] --> B{"Reporting framework"}
    B -->|"IFRS"| C["Estimate NRV"]
    B -->|"US GAAP"| D{"Cost method used"}
    D -->|"FIFO or Average Cost"| C
    D -->|"LIFO or Retail Method"| E["Compute Market: median of RC, ceiling, floor"]
    C --> F{"NRV below Cost?"}
    E --> G{"Market below Cost?"}
    F -->|"Yes"| H["Write down to NRV and recognize loss"]
    F -->|"No"| I["Carry at Cost"]
    G -->|"Yes"| J["Write down to Market and recognize loss"]
    G -->|"No"| I
    H --> K{"Framework"}
    J --> L["New cost basis, no reversal"]
    K -->|"US GAAP"| L
    K -->|"IFRS"| M["Reassess each period and reverse up to original write-down"]
```

**Illustration: NRV Build-Up for a Single Item**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">NRV Build-Up for Item C versus Cost (svg_diagram)</text>
<line x1="30" y1="220" x2="610" y2="220" stroke="currentColor" stroke-width="1" />
<rect x="50" y="70" width="80" height="150" fill="#4c8bf5" opacity="0.85" />
<text x="90" y="64" text-anchor="middle" font-size="12" fill="currentColor">7,500</text>
<text x="90" y="240" text-anchor="middle" font-size="12" fill="currentColor">Selling price</text>
<rect x="160" y="70" width="80" height="20" fill="#e0833a" opacity="0.85" />
<text x="200" y="64" text-anchor="middle" font-size="12" fill="currentColor">-1,000</text>
<text x="200" y="240" text-anchor="middle" font-size="12" fill="currentColor">Costs to complete</text>
<rect x="270" y="90" width="80" height="15" fill="#e0833a" opacity="0.85" />
<text x="310" y="84" text-anchor="middle" font-size="12" fill="currentColor">-750</text>
<text x="310" y="240" text-anchor="middle" font-size="12" fill="currentColor">Costs to sell</text>
<rect x="380" y="105" width="80" height="115" fill="#3aa876" opacity="0.85" />
<text x="420" y="99" text-anchor="middle" font-size="12" fill="currentColor">5,750</text>
<text x="420" y="240" text-anchor="middle" font-size="12" fill="currentColor">NRV</text>
<rect x="490" y="100" width="80" height="120" fill="#8a8f98" opacity="0.85" />
<text x="530" y="94" text-anchor="middle" font-size="12" fill="currentColor">6,000</text>
<text x="530" y="240" text-anchor="middle" font-size="12" fill="currentColor">Cost</text>
<text x="320" y="278" text-anchor="middle" font-size="13" fill="currentColor">Write-down = Cost - NRV = 6,000 - 5,750 = 250</text>
</svg>

### Level of Application: Item, Category, or Total

- **IFRS (IAS 2)**: Write-downs are normally made item by item. Grouping is allowed only for items that relate to the same product line, have similar purposes or end uses, are produced and marketed in the same geographical area, and cannot practicably be evaluated separately. Writing down on the basis of a whole classification, such as all finished goods or all inventory of an operating segment, is not appropriate.
- **US GAAP**: The rule may be applied to each item, to major categories, or to the total, depending on circumstances, provided the policy is applied consistently. Item-by-item application yields the most conservative result and is generally required for tax purposes under the US lower-of-cost-or-market tax method, subject to jurisdictional rules.

The choice of unit materially affects the amount recognized, because gains on some items offset losses on others only when items are aggregated.

### Estimating Net Realizable Value

**Evidence hierarchy and timing**

1. Use the most reliable evidence available when the estimate is made: price lists, recent transaction prices, and signed contracts.
2. Consider price or cost fluctuations after the reporting date only to the extent they confirm conditions that existed at the reporting date. Under IAS 10, such events are adjusting events. A price decline caused by a post-period event that arose after the reporting date is non-adjusting.
3. Reassess NRV at the end of every reporting period.

**Firm sales contracts**

Inventory held to satisfy a firm sales contract is measured at the contract price. Any quantity held in excess of the contract quantity is measured using general selling prices.

**Raw materials and supplies**

Materials held for use in production are not written down below cost if the finished goods they will be incorporated into are expected to sell at or above cost. If a decline in material prices indicates that the cost of the finished goods will exceed NRV, the materials are written down to NRV. Replacement cost may be the best available measure of the NRV of the materials.

**Costs to complete and sell**

Include only costs that are directly attributable and reasonably predictable. Exclude general overhead, post-sale warranty costs recognized separately, and allocated corporate selling costs that would not be avoided if the item were not sold.

### Recording the Write-Down

| Method | Entry | Effect |
| --- | --- | --- |
| Direct | Dr Cost of Goods Sold (or Loss on Inventory Write-down); Cr Inventory | Reduces the inventory account directly; the original cost is not visible on the ledger |
| Allowance | Dr Loss on Inventory Write-down; Cr Allowance to Reduce Inventory to NRV | Preserves gross cost; allowance is a contra-asset |

Under IAS 2, the write-down is recognized as an expense in the period it occurs. Under US GAAP, the loss is typically included in cost of goods sold unless it is abnormal or substantial and unusual, in which case separate presentation and disclosure is appropriate.

### Worked Examples

**Example 1: Item-by-Item, Category, and Total Application**

All amounts are in USD. Selling costs are per unit.

| Item | Qty | Unit Cost | Total Cost | ESP/Unit | CTC/Unit | CTS/Unit | NRV/Unit | Total NRV | Carrying Amount | Write-down |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A | 100 | 50 | 5,000 | 70 | 0 | 5 | 65 | 6,500 | 5,000 | 0 |
| B | 200 | 40 | 8,000 | 45 | 0 | 8 | 37 | 7,400 | 7,400 | 600 |
| C | 50 | 120 | 6,000 | 150 | 20 | 15 | 115 | 5,750 | 5,750 | 250 |
| D | 300 | 10 | 3,000 | 9 | 0 | 2 | 7 | 2,100 | 2,100 | 900 |
| **Total** |  |  | 22,000 |  |  |  |  | 21,750 | 20,250 | 1,750 |

**Output**

| Application level | Computation | Write-down |
| --- | --- | --- |
| Item by item | 0 + 600 + 250 + 900 | 1,750 |
| Category (A and B: cost 13,000, NRV 13,900; C and D: cost 9,000, NRV 7,850) | 0 + 1,150 | 1,150 |
| Total (cost 22,000, NRV 21,750) | 22,000 - 21,750 | 250 |

Journal entry under the allowance method (item-by-item basis):



```
Dr  Loss on Inventory Write-down                 1,750
    Cr  Allowance to Reduce Inventory to NRV             1,750
```

**Example 2: Firm Sales Contract**

An entity holds 1,000 units at a cost of 30 per unit. General ESP is 28 with costs to sell of 3. A firm contract covers 400 units at 36 with costs to sell of 3.

| Component | Units | Cost | NRV | Carrying Amount | Write-down |
| --- | --- | --- | --- | --- | --- |
| Contracted (36 - 3 = 33 per unit) | 400 | 12,000 | 13,200 | 12,000 | 0 |
| Uncontracted (28 - 3 = 25 per unit) | 600 | 18,000 | 15,000 | 15,000 | 3,000 |
| **Total** | 1,000 | 30,000 | 28,200 | 27,000 | 3,000 |

The unrealized margin on the contracted units cannot offset the loss on the uncontracted units, because each quantity is evaluated at its own measurement basis.

**Example 3: Raw Materials Written Down Because Finished Goods Fall Below Cost**

- Materials on hand: cost 100,000.
- Estimated conversion costs to complete: 50,000.
- Estimated selling costs: 10,000.
- Expected selling price of the finished goods: 140,000.

Finished goods cost would be 150,000 (100,000 + 50,000), which exceeds their NRV of 130,000 (140,000 - 10,000). The materials are therefore written down to the amount supportable by the finished goods:

$$NRV_{materials} = 140000 - 50000 - 10000 = 80000$$

Write-down = 100,000 - 80,000 = 20,000.

**Example 4: Reversal Treatment under IFRS and US GAAP**

Year 1: cost 10,000, NRV 7,000, so a 3,000 write-down is recognized.

| Year 2 scenario (item still on hand) | IFRS carrying amount | IFRS reversal | US GAAP carrying amount |
| --- | --- | --- | --- |
| NRV rises to 9,000 | 9,000 | 2,000 | 7,000 |
| NRV rises to 12,000 | 10,000 (capped at original cost) | 3,000 | 7,000 |

Under IFRS the reversal is recognized as a reduction of the inventory expense in the period of reversal:



```
Dr  Allowance to Reduce Inventory to NRV         2,000
    Cr  Cost of Goods Sold                               2,000
```

Under US GAAP, the Year 1 write-down establishes a new cost basis of 7,000. The recovery appears as higher gross margin when the item is sold. The only exception is interim reporting, where a recovery of a loss recognized in an earlier interim period of the same fiscal year is recognized as a gain, not exceeding previously recognized losses.

**Example 5: Lower of Cost or Market under LIFO or Retail Method**

| Scenario | Cost | RC | Ceiling (NRV) | Floor (NRV - NPM) | Market (median) | Carrying Amount |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 100 | 85 | 95 | 80 | 85 | 85 |
| 2 | 100 | 70 | 95 | 80 | 80 | 80 |
| 3 | 100 | 105 | 90 | 75 | 90 | 90 |
| 4 | 100 | 110 | 120 | 100 | 110 | 100 |

In Scenario 2 the floor limits the write-down, and in Scenario 3 the ceiling limits market. In Scenario 4 market exceeds cost, so cost is retained.

**Example 6: Firm Purchase Commitment (US GAAP)**

An entity has a noncancelable commitment to buy 10,000 units at 12 per unit. At year-end the market price is 10 per unit, and the decline is not expected to be recovered by selling prices.



```
Dr  Loss on Purchase Commitment                  20,000
    Cr  Estimated Liability on Purchase Commitment       20,000
```

Under IFRS, the equivalent analysis is an onerous contract assessment under IAS 37 (provision measured at the lower of the cost of fulfilling the contract and the cost of exiting it). Behavior may vary depending on whether the commitment is hedged.

### Presentation, Disclosure, and Tax Effects

**Disclosure (IAS 2)**

- Accounting policies, including the cost formula used.
- Total carrying amount by classification (merchandise, supplies, materials, work in progress, finished goods).
- Carrying amount of inventory carried at fair value less costs to sell.
- Amount of inventory recognized as an expense during the period.
- Amount of any write-down and any reversal, and the circumstances that led to the reversal.
- Carrying amount of inventory pledged as security for liabilities.

**Disclosure (US GAAP)**

- The basis of inventory measurement and the cost method used.
- Substantial and unusual losses from the application of the rule, separately where material.
- Significant estimates and, for LIFO entities, the effects of liquidations where relevant.

**Tax considerations**

A book write-down is usually not immediately deductible for tax in many jurisdictions until the inventory is disposed of or qualifies under specific tax rules. The difference is a deductible temporary difference that gives rise to a deferred tax asset subject to recoverability assessment. Rules vary by jurisdiction, so tax treatment should be confirmed against local law.

### Common Application Errors

- Estimating NRV from list prices rather than prices actually achieved after discounts and rebates.
- Omitting costs to complete for work-in-progress inventory.
- Netting gains on one item against losses on others when the framework requires item-level evaluation.
- Reversing write-downs under US GAAP, or reversing amounts beyond the original write-down under IFRS.
- Ignoring post-reporting-date sales that provide evidence of NRV at the reporting date.
- Using fair value rather than entity-specific NRV.
- Applying LCNRV to LIFO inventory under US GAAP instead of the LCM test.

### Forensic Accounting Perspective

Inventory is among the most frequently manipulated balance sheet areas because the valuation depends heavily on management judgment. LCNRV creates opportunities in both directions.

**Manipulation schemes**

| Scheme | Mechanism | Effect |
| --- | --- | --- |
| Failure to write down | Slow-moving, obsolete, or damaged items are carried at full cost | Inflated assets and earnings |
| Optimistic NRV inputs | Stale price lists, ignoring discounts, understating costs to sell | Understated write-downs |
| Big bath | Excess write-downs in a poor year lower the cost base | Boosts future margins when the written-down inventory is sold |
| Cookie-jar reserves | Overstated allowance is released into income in later periods (under IFRS via reversal; under US GAAP via sales of written-down items or reserve adjustments) | Income smoothing |
| Boundary manipulation | Shifting items between groups or categories to offset losses with unrealized gains | Understated write-downs |
| Phantom or overstated inventory | Fictitious quantities or inflated costs, which then evade the NRV test | Overstated assets |

Widely reported enforcement matters involving inventory overstatement or reserve manipulation include MiniScribe, Phar-Mor, Leslie Fay, and Sunbeam. Details should be verified against the primary SEC and court records before use.

**Red flags and analytics**

$$DIO = \frac{Average\ Inventory}{COGS} \times 365$$



$$Reserve\ Coverage = \frac{Allowance\ to\ Reduce\ Inventory}{Gross\ Inventory}$$

- Inventory growing faster than sales, or DIO rising without a documented business reason.
- Falling reserve coverage while aging worsens.
- Gross margin on post-year-end sales below the margin implied by carrying amounts.
- Write-downs timed around earnings targets or management compensation thresholds.
- Large unexplained reversals or reserve releases.
- Inconsistent application levels or cost-to-sell assumptions between periods.

**Subsequent sales test**

For each sampled item sold after the reporting date, compute:

$$Exception = Carrying\ Amount - (SP_{post} - CTS_{post})$$

A positive result indicates that the item was carried above its realized NRV and suggests that a write-down was needed at the reporting date, provided the post-period sale confirms conditions existing at that date.

**Worked Example: Reserve Adequacy Test**

An entity classifies inventory by age. Management applies reserve percentages. Historical disposals show the net proceeds actually realized, as a percentage of cost.

| Age bucket | Cost (USD) | Management reserve % | Management reserve | Historical net recovery % | Implied required reserve % | Implied required reserve |
| --- | --- | --- | --- | --- | --- | --- |
| 0-90 days | 4,000,000 | 0% | 0 | 100% | 0% | 0 |
| 91-180 days | 2,000,000 | 2% | 40,000 | 85% | 15% | 300,000 |
| 181-365 days | 1,000,000 | 10% | 100,000 | 60% | 40% | 400,000 |
| Over 365 days | 500,000 | 25% | 125,000 | 25% | 75% | 375,000 |
| **Total** | 7,500,000 |  | 265,000 |  |  | 1,075,000 |

**Output**

Indicated shortfall = 1,075,000 - 265,000 = 810,000. Pre-tax income and inventory would be overstated by approximately 810,000 if historical recovery rates are representative. [Inference] The result depends on whether past recovery experience is a reliable predictor of current conditions, so the test should be corroborated with item-level evidence.

**Corroborating procedures**

1. Observe the physical count and note damaged, obsolete, or slow-moving items.
2. Obtain item-level aging and movement reports, and test their completeness and accuracy.
3. Compare carrying amounts to post-year-end selling prices, net of selling costs.
4. Evaluate management's estimation methodology and consistency, and look for bias through retrospective review of prior-period estimates.
5. Test costs-to-complete assumptions against production records and budgets.
6. Review minutes, customer returns, product-quality reports, and technology or regulatory changes that affect saleability.
7. Inspect reserve movements for unusual releases or entries near period end.

**Conclusion**

LCNRV requires inventory to be carried at the lesser of cost and the amount realistically recoverable through sale. The frameworks differ mainly in reversal treatment, grouping, and the treatment of LIFO and retail-method inventories. Because the NRV inputs are estimates, they require documented evidence, consistent policies, and independent corroboration, and they are a primary target for earnings-management and fraud analysis.

**Related Topics**

- Inventory cost flow assumptions: FIFO, weighted average, specific identification, and LIFO
- LIFO liquidation and the LIFO reserve disclosure
- Retail inventory method and its LCM variants
- Inventory valuation of agricultural, mining, and commodity broker-trader inventories
- Onerous contracts and purchase commitment losses
- Events after the reporting period and adjusting versus non-adjusting classification
- Deferred taxes on inventory write-downs
- Inventory fraud schemes and audit procedures for physical existence and valuation
- Impairment of property, plant, and equipment (contrasting recoverable amount tests)