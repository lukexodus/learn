## Intercompany Inventory and Fixed Asset Transfers


### Scope and Core Principle

Consolidated financial statements present a parent and its subsidiaries as a **single economic entity**. When one group member sells inventory or a fixed asset to another, the group has not yet earned a profit. A profit exists only when the asset is sold to an outside party, or when the asset's economic benefits are consumed through use.

The following terms are used throughout.

- **Transfer price**: the price charged between group members.
- **Unrealized profit (or gain)**: the part of the seller's profit that remains inside the group because the buyer still holds the asset.
- **Downstream transfer**: the parent sells to a subsidiary. **Upstream transfer**: a subsidiary sells to the parent or to another subsidiary (a lateral transfer is treated like upstream when the seller has NCI).
- **Noncontrolling interest (NCI)**: the equity in a subsidiary not attributable to the parent.
- **Deferred tax**: tax recognized on the difference between an asset's carrying amount in the consolidated statements and its tax base.

The consolidated statements must show each asset at the **group's original cost basis** (the seller's carrying amount), and must report profit only as it is realized through external sales or depreciation.

**Key Points**

- Intragroup revenue and cost of sales are eliminated in full. Unrealized profit in the buyer's closing inventory and in transferred non-current assets is also eliminated in full.
- Unrealized profit in inventory reverses in the next period when the goods are sold externally. Unrealized gains on depreciable assets reverse gradually through lower depreciation.
- Land and other non-depreciable assets keep the unrealized gain eliminated until the asset leaves the group or is impaired.
- Impairment and net realizable value tests are made at **group** carrying amounts, not at the buyer's transfer-price amounts.
- Eliminations create temporary differences that need deferred tax, and the tax rules differ between IFRS and US GAAP.
- Downstream eliminations fall on the parent's owners. Upstream eliminations are normally shared with NCI.
- Details depend on facts, the reporting framework and the version of each standard. Verify paragraph references against the current text.

### Authoritative Basis

**IFRS**

- **IFRS 10.B86(c)** requires elimination in full of intragroup assets, liabilities, equity, income, expenses and cash flows. It also requires elimination in full of profits or losses on intragroup transactions recognized in assets such as inventory and fixed assets. Intragroup losses may indicate an impairment that must be recognized in the consolidated statements, and IAS 12 applies to temporary differences arising from the elimination.
- **IAS 2** requires inventory at the lower of cost and net realizable value (NRV). Applied on consolidation, "cost" means the group's cost.
- **IAS 16 and IAS 36** govern depreciation and impairment of transferred property, plant and equipment, assessed from the group's perspective.
- **IAS 12** (including paragraphs 15–24 and 47) governs deferred tax on the elimination. Practice measures it using the buyer's tax base and tax rate.
- **IAS 28.28** limits elimination of profit on transactions with associates and joint ventures to the investor's interest (downstream) or investor's share (upstream).

**US GAAP**

- **ASC 810-10-45-1** requires elimination of intra-entity profit or loss on assets remaining within the consolidated group.
- **ASC 810-10-45-18** permits allocation of the elimination of intra-entity income or expense between the parent and NCI.
- **ASC 330** requires inventory at the lower of cost and NRV (or cost and market for LIFO and the retail method).
- **ASC 740-10-25-3(e)** defers the income taxes paid on intra-entity profits in inventory until the inventory is sold outside the group.
- **ASU 2016-16** requires the income tax consequences of intra-entity transfers of assets other than inventory to be recognized when the transfer occurs.
- **ASC 360** governs impairment of long-lived assets, assessed using consolidated carrying amounts.
- **ASC 323-10-35-7** limits elimination of profit on transactions with equity-method investees to the investor's ownership share.

### Part A: Intercompany Inventory Transfers

#### Mechanics

When goods are sold within the group, three situations can arise at the reporting date.

1. **All goods sold externally.** The group has realized the profit. Only the intragroup sale and purchase (revenue and cost of sales) are eliminated.
2. **Some goods remain in the buyer's inventory.** The buyer carries them at the transfer price, which includes the seller's profit. That profit is removed from closing inventory and from the current period's earnings.
3. **Goods from a previous period were sold this period.** The profit deferred last period is released into this period's earnings.

The unrealized profit is calculated using the seller's gross margin on the transfer price.

$$\text{Unrealized profit} = \text{Closing intragroup inventory at transfer price} \times \frac{\text{Transfer price} - \text{Seller's cost}}{\text{Transfer price}}$$

When the seller prices at a markup on cost, the margin on transfer price is the markup divided by one plus the markup.

$$\text{Margin on transfer price} = \frac{\text{Markup}}{1 + \text{Markup}}$$

For example, a 25% markup on cost equals a 20% margin on transfer price.

```mermaid
flowchart TD
    A["Intragroup transfer of goods"] --> B["Eliminate intragroup sale and purchase in full"]
    B --> C{"Does the buyer still hold any of the goods at period end?"}
    C -- "No, all sold externally" --> D["No unrealized profit. Profit is realized."]
    C -- "Yes" --> E["Compute unrealized profit: closing stock at transfer price x seller margin"]
    E --> F{"Further processed or combined with other costs?"}
    F -- "Yes" --> G["Isolate the seller's profit embedded in remaining units"]
    F -- "No" --> H["Use margin on units still held"]
    G --> I["Check NRV against group cost"]
    H --> I
    I --> J["Reduce inventory and earnings by unrealized profit, record deferred tax"]
    J --> K["Allocate to parent and NCI if upstream"]
    K --> L["Next period: release opening unrealized profit as goods are sold"]
```

#### Case 1: Multi-Period Downstream Transfer

Parent P sells goods to its subsidiary S at a margin of 20% on the transfer price. Both entities have a 25% tax rate.

|  | Year 1 | Year 2 |
| --- | --- | --- |
| Intragroup sales (transfer price, CU) | 500 | 600 |
| Seller's cost (CU) | 400 | 480 |
| Held by S at year-end (transfer price, CU) | 100 | 150 |
| Unrealized profit at year-end (20%) | 20 | 30 |
| Deferred tax at 25% | 5 | 7.5 |

**Year 1 consolidation entries (CU)**



```
(1) Eliminate intragroup sales and purchases
Dr Revenue                          500
   Cr Cost of sales                         500

(2) Eliminate unrealized profit in closing inventory
Dr Cost of sales                     20
   Cr Inventory                              20

(3) Deferred tax on the elimination
Dr Deferred tax asset                 5
   Cr Income tax expense                      5
```

The Year 1 net effect on consolidated profit is a reduction of 15 CU (20 less 5 tax).

**Year 2 consolidation entries (CU)**



```
(1) Eliminate intragroup sales and purchases
Dr Revenue                          600
   Cr Cost of sales                         600

(2) Release opening unrealized profit (goods sold externally in Year 2)
Dr Opening retained earnings         15
Dr Income tax expense                 5
   Cr Cost of sales                          20

(3) Eliminate unrealized profit in closing inventory
Dr Cost of sales                     30
   Cr Inventory                              30

(4) Deferred tax asset at year-end (30 x 25%)
Dr Deferred tax asset               7.5
   Cr Income tax expense                    7.5
```

**Output:** The Year 2 net effect on consolidated profit is 7.5 CU lower (credit of 20 and debit of 30 in cost of sales, with tax of 5 charged and 7.5 credited). The consolidated opening retained earnings reflect the 15 CU net elimination from Year 1. The total at year-end is 22.5 CU (30 less 7.5 tax), which equals the net unrealized profit at that date. Consolidated closing inventory is 120 CU (150 less 30), the group's own cost for those goods. Because the transfer is downstream, the whole adjustment is borne by the parent's owners.

#### Case 2: Upstream Transfer with NCI

Subsidiary S, 75% owned by P, sells goods to P at a transfer price of 400 CU with a cost of 300 CU (margin 25% on transfer price). P holds goods with a transfer price of 120 CU at year-end. S's reported profit is 200 CU. The tax rate is 25%.

| Step | Amount (CU) |
| --- | --- |
| Unrealized profit (120 x 25%) | 30.00 |
| Deferred tax (25%) | (7.50) |
| Net elimination | 22.50 |
| S's adjusted profit (200 less 22.50) | 177.50 |
| NCI share (25% x 177.50) | 44.375 |
| Parent's share (75% x 177.50) | 133.125 |

**Cross-check:** NCI's share of S's reported profit is 50 CU. Less its 5.625 CU share of the net elimination (25% x 22.50), NCI is left with 44.375 CU. The parent bears 16.875 CU. The allocation follows ASC 810-10-45-18, which permits the elimination to be shared between parent and NCI. IFRS 10 does not specify the allocation, and practice follows the same proportional approach. [Inference] Apply the policy consistently and disclose it if material.

**Output:** Consolidated profit attributable to NCI is reduced by its proportionate share of the unrealized profit that S recognized.

#### Case 3: Goods Further Processed by the Buyer

If the buyer adds costs and then sells only part of the finished product, the seller's profit is carried in the proportion of the transferred material that remains in inventory.

**Example**

P (seller margin 20% on transfer price) sells raw material to S for 60 CU (P's cost 48 CU). S adds conversion costs of 40 CU, producing finished goods with a cost of 100 CU in S's books. S sells half externally.

- Finished goods remaining: 50 CU in S's books.
- The transferred material content in the remaining stock: 50% x 60 = 30 CU.
- Unrealized profit: 30 x 20% = 6 CU.

**Check:** the group's cost of the remaining goods is (48 + 40) x 50% = 44 CU. S's book value of 50 CU less unrealized profit of 6 CU gives 44 CU. The calculation therefore works.

#### Case 4: Multi-Stage Transfers

If goods pass through several group entities, each stage's profit is eliminated.

**Example**

P produces goods at a cost of 100 CU and sells to S for 130 CU. S sells the goods to T, another group entity, for 170 CU. T holds all the goods at year-end.

- P's profit: 30 CU. S's profit: 40 CU. Total intragroup profit: 70 CU.
- T carries the goods at 170 CU. The group's cost is 100 CU.
- Eliminate 70 CU from inventory and earnings, plus the intragroup sales and purchases at both stages.

#### Case 5: Inventory Write-Downs and NRV

Buyer and group measure NRV the same way, but their **costs** differ. The group's carrying amount is the lower of the **group's cost** (the seller's cost) and NRV.

**Example**

P sells goods to S for 100 CU (P's cost 80 CU). S still holds all of them at year-end.

| NRV at year-end | S's carrying amount | Group's correct carrying amount | Consolidation treatment |
| --- | --- | --- | --- |
| 110 | 100 (cost) | 80 (cost, below NRV) | Eliminate unrealized profit of 20. |
| 90 | 90 (S writes down 10) | 80 (cost, below NRV) | Eliminate profit of 20 and reverse S's write-down of 10. Net reduction of inventory is 10. |
| 70 | 70 (S writes down 30) | 70 (NRV, below cost of 80) | No inventory adjustment. S's 30 write-down less P's 20 profit equals the group's real 10 loss. |

**Entries for NRV of 90 CU**



```
Dr Cost of sales                     20
   Cr Inventory                              20     (eliminate unrealized profit)
Dr Inventory                         10
   Cr Cost of sales                          10     (reverse buyer's write-down not required by group)
```

**Output:** Consolidated inventory is 80 CU, which is the group's cost and below the NRV of 90 CU.

#### Case 6: Tax on Inventory Eliminations

The tax treatment differs between the frameworks.

|  | IFRS (IAS 12) | US GAAP (ASC 740-10-25-3(e)) |
| --- | --- | --- |
| Basis | Temporary difference between the consolidated carrying amount and the buyer's tax base | Income tax paid by the seller on the intra-entity profit is deferred |
| Rate | Buyer's tax rate | Seller's tax rate |
| Presentation | Deferred tax asset | Prepaid tax (deferred charge), generally not remeasured for later rate changes |

**Example**

Unrealized profit is 20 CU. The seller's tax rate is 30%. The buyer's tax rate is 20%.

- **IFRS:** deferred tax asset = 20 x 20% = 4 CU.
- **US GAAP:** deferred charge = 20 x 30% = 6 CU.

#### Foreign Currency and Other Complications

- If seller and buyer have different functional currencies, the unrealized profit is measured and translated into the group's presentation currency. The rate used for the elimination follows the rate used to translate the buyer's inventory. [Inference] Practice varies, so a consistent policy is needed.
- **Associates and joint ventures.** If P sells inventory to a 30% associate for a profit of 100 CU and the associate holds all the goods, P eliminates 30% x 100 = 30 CU from its investment carrying amount and income. The remaining 70 CU is recognized, because it is attributable to the unrelated investors (IAS 28.28, ASC 323-10-35-7).
- **Interim reporting.** Unrealized profit is recalculated at each reporting date using the margin and goods on hand at that date.

### Part B: Intercompany Fixed Asset Transfers

#### Mechanics

When a group entity sells property, plant, equipment (PPE) or intangible assets to another group entity, the seller records a gain or loss. The consolidated statements must:

1. Eliminate the gain or loss on the transfer.
2. Restore the asset to the seller's original carrying amount, by adjusting cost and accumulated depreciation.
3. Adjust the buyer's depreciation so that it is based on the group's original carrying amount.
4. Release the unrealized gain through lower depreciation over the remaining life, or on external disposal.

$$\text{Unrealized gain} = \text{Transfer price} - \text{Seller's carrying amount at the transfer date}$$



$$\text{Excess depreciation} = \text{Buyer's depreciation} - \text{Depreciation on the group's original carrying amount}$$

If the buyer and the group use the same method and remaining life, the excess depreciation each year equals the unrealized gain divided by the remaining life.

$$\text{Unrealized gain remaining after } n \text{ years} = \text{Gain} \times \left(1 - \frac{n}{L}\right)$$

where $L$ is the remaining useful life at the transfer date.

#### Case 1: Upstream Transfer of Depreciable Equipment with NCI

On 1 July of Year 1, Subsidiary S (70% owned by P, NCI 30%) sells a machine to P. S's records show cost 300 CU, accumulated depreciation 120 CU, and carrying amount 180 CU. The transfer price is 240 CU. The remaining life from the transfer date is six years for both entities (straight-line, no residual value). The tax rate is 25%.

- Unrealized gain: 240 − 180 = 60 CU
- P's annual depreciation: 240 ÷ 6 = 40 CU
- Group depreciation on the original basis: 180 ÷ 6 = 30 CU
- Excess depreciation: 10 CU per year (5 CU for the six months of Year 1)

**Schedule of unrealized gain (CU)**

| Year-end | Excess depreciation in the year | Unrealized gain remaining | Group carrying amount | P's carrying amount |
| --- | --- | --- | --- | --- |
| Year 1 | 5 | 55 | 165 | 220 |
| Year 2 | 10 | 45 | 135 | 180 |
| Year 3 | 10 | 35 | 105 | 140 |
| Year 4 | 10 | 25 | 75 | 100 |
| Year 5 | 10 | 15 | 45 | 60 |
| Year 6 | 10 | 5 | 15 | 20 |
| 30 June Year 7 | 5 | 0 | 0 | 0 |

**Year 1 consolidation entries (CU)**



```
(1) Eliminate gain and restore the asset to the group's original cost basis
Dr Gain on disposal (S)              60
   Cr Property, plant and equipment          60

   Presentation using the gross method:
Dr Accumulated depreciation (S's)   120  -- reinstated on the group's books
   Cr ... (gross cost and accumulated depreciation are restated so that
           cost is 300 and accumulated depreciation is 120 at transfer)

(2) Correct depreciation (P charged 20 for six months; group basis is 15)
Dr Accumulated depreciation           5
   Cr Depreciation expense                    5

(3) Deferred tax: unrealized gain 60 x 25%, less unwind 5 x 25%
Dr Deferred tax asset              13.75
   Cr Income tax expense                  13.75
```

The gross-method presentation in entry (1) is shown for clarity: eliminate the 60 CU gain against PPE (net), and present cost and accumulated depreciation at their original group amounts (300 and 120) rather than at the buyer's recorded amounts (240 and 20 at the end of Year 1). The net PPE adjustment at the end of Year 1 is 55 CU (60 less 5).

**Tax treatment.** Under IFRS, the deferred tax asset arises because the buyer's tax base (assumed to be 220 CU at the end of Year 1, with tax depreciation equal to book depreciation) exceeds the group's carrying amount (165 CU), a deductible difference of 55 CU at 25%, or 13.75 CU. Under US GAAP for non-inventory assets, ASU 2016-16 requires the tax consequences to be recognized when the transfer occurs, and the buyer recognizes deferred tax on the difference between its tax basis and the consolidated carrying amount, so the result converges with IFRS in this fact pattern. [Inference] The outcome depends on the jurisdiction's tax rules and on whether the seller's gain is currently taxable.

**NCI allocation for Year 1 (upstream)**

| Item | CU |
| --- | --- |
| Gain eliminated | (60.00) |
| Tax effect on the gain | 15.00 |
| Excess depreciation released | 5.00 |
| Tax effect on the release | (1.25) |
| **Net reduction in S's profit for attribution** | **(41.25)** |
| Borne by NCI (30%) | (12.375) |
| Borne by owners of the parent (70%) | (28.875) |

In each later year, the release of 10 CU of excess depreciation less 2.5 CU of tax increases S's adjusted profit by 7.5 CU, shared 30% to NCI and 70% to the parent.

**Output:** The consolidated statements carry the machine at the group's original cost basis and depreciate it at 30 CU a year. The 60 CU gain emerges gradually through lower depreciation, and none of it is recognized until it is realized. The effect on consolidated cumulative profit is nil over the six-year life.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img">
<title>Unrealized Gain Remaining at Each Year-End (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Unrealized Gain Remaining at Each Year-End (CU) (svg_diagram)</text>
<line x1="50" y1="260" x2="600" y2="260" stroke="currentColor" stroke-width="1" />
<rect x="70" y="95" width="50" height="165" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="95" y="88" text-anchor="middle" font-size="12" fill="currentColor">55</text>
<text x="95" y="278" text-anchor="middle" font-size="11" fill="currentColor">Y1</text>
<rect x="140" y="125" width="50" height="135" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="165" y="118" text-anchor="middle" font-size="12" fill="currentColor">45</text>
<text x="165" y="278" text-anchor="middle" font-size="11" fill="currentColor">Y2</text>
<rect x="210" y="155" width="50" height="105" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="235" y="148" text-anchor="middle" font-size="12" fill="currentColor">35</text>
<text x="235" y="278" text-anchor="middle" font-size="11" fill="currentColor">Y3</text>
<rect x="280" y="185" width="50" height="75" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="305" y="178" text-anchor="middle" font-size="12" fill="currentColor">25</text>
<text x="305" y="278" text-anchor="middle" font-size="11" fill="currentColor">Y4</text>
<rect x="350" y="215" width="50" height="45" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="375" y="208" text-anchor="middle" font-size="12" fill="currentColor">15</text>
<text x="375" y="278" text-anchor="middle" font-size="11" fill="currentColor">Y5</text>
<rect x="420" y="245" width="50" height="15" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="445" y="238" text-anchor="middle" font-size="12" fill="currentColor">5</text>
<text x="445" y="278" text-anchor="middle" font-size="11" fill="currentColor">Y6</text>
<line x1="490" y1="260" x2="540" y2="260" stroke="#1a1a1a" stroke-width="3" />
<text x="515" y="248" text-anchor="middle" font-size="12" fill="currentColor">0</text>
<text x="515" y="278" text-anchor="middle" font-size="11" fill="currentColor">Y7 (June)</text>
<text x="320" y="306" text-anchor="middle" font-size="11" fill="currentColor">Opening gain of 60 is released through excess depreciation of 10 a year (5 in the first and last half-years)</text>
</svg>

#### Case 2: Non-Depreciable Assets (Land)

S sells land to P for 500 CU. S's carrying amount is 350 CU. The unrealized gain is 150 CU.



```
Dr Gain on disposal (S)             150
   Cr Land                                  150
```

The gain stays eliminated for as long as the land remains in the group, because there is no depreciation to release it. It is recognized when the land is sold to an outside party, at which point the consolidated gain equals the external proceeds less the group's original carrying amount of 350 CU. If P later impairs the land, the impairment test uses the group's carrying amount (350 CU), not P's recorded cost of 500 CU.

#### Case 3: Intragroup Transfer Resulting from Manufacture

If the parent manufactures equipment that a subsidiary capitalizes, the parent's sales profit is embedded in the subsidiary's PPE.

**Example**

P manufactures a machine at a cost of 90 CU and sells it to S for 120 CU. S capitalizes it at 120 CU with a ten-year life.



```
Dr Revenue (P)                      120
   Cr Cost of sales (P)                      90
   Cr Property, plant and equipment          30
```

The unrealized profit of 30 CU is released at 3 CU per year (30 ÷ 10) through reduced depreciation.



```
Dr Accumulated depreciation           3
   Cr Depreciation expense                    3
```

The entry requires a reclassification from inventory (a current asset for P) to PPE (for S). The tax treatment may differ because the asset is inventory in the seller's hands. [Inference] The classification of the transfer for tax accounting under ASC 740 can be judgmental and should be analyzed for each case.

#### Case 4: Transfer at a Loss and Impairment

If the transfer price is below the seller's carrying amount, the loss is eliminated and the asset is restored to the group's carrying amount. The elimination is not made, however, if the loss shows that the asset is impaired. IFRS 10.B86(c) and ASC 360 require the loss to be recognized in consolidation if the recoverable amount (or the fair value, under the US GAAP recoverability test) is below the group's carrying amount.

**Example**

P sells a machine with a carrying amount of 80 CU to S for 60 CU, and the machine's recoverable amount is 60 CU.

- The 20 CU loss is **not** eliminated, because it represents a real decline in value.
- If the recoverable amount is 80 CU or higher, the 20 CU loss is eliminated and the machine stays at 80 CU. Depreciation is then adjusted for the difference.

#### Case 5: External Sale or Disposal of the Transferred Asset

When the buyer sells the transferred asset to an outside party, the remaining unrealized gain is realized. The consolidated gain or loss on disposal equals the external proceeds less the group's carrying amount at that date (the original cost less depreciation on the group's basis).

**Example (continuing Case 1)**

P sells the machine to an outsider on 1 January of Year 4 (after 2.5 years, with 3.5 years remaining) for 150 CU.

- P's carrying amount at that date: 240 − 100 = 140 CU. P records a gain of 10 CU.
- Group carrying amount: 180 − 75 = 105 CU. The consolidated gain is 150 − 105 = 45 CU.
- Remaining unrealized gain at the sale date: 60 − 25 = 35 CU.
- The consolidation adjustment: Dr opening retained earnings (net of tax) and increase the Year 4 gain by 35 CU, which brings the gain from 10 CU to 45 CU.

#### Other Points on Asset Transfers

- **Estimates.** If the buyer assigns a different remaining life from the seller, the group depreciates the original carrying amount over the group's best estimate of the remaining life. The excess depreciation is then the buyer's charge less the group's charge. The two estimates should be the same at consolidation.
- **Intangible assets.** The same approach applies, using amortization rather than depreciation.
- **Revaluation model (IAS 16).** If the buyer applies revaluation, a revaluation recorded in the buyer's books after transfer is assessed against the group's cost basis, and any related surplus is adjusted in consolidation.
- **Sale and leaseback within the group.** The gain, the right-of-use asset, the lease liability and the lease income and expense are all eliminated. [Inference] The detailed treatment depends on the lease classification and should be analyzed case by case.
- **Associates and joint ventures.** Only the investor's share of the unrealized gain is eliminated (IAS 28.28, ASC 323-10-35-7).

### Summary of Elimination Entries

| Transfer | Entry at transfer or period-end | Later periods |
| --- | --- | --- |
| Inventory, all sold externally | Dr Revenue, Cr Cost of sales (transfer price) | None |
| Inventory, partly held | Add: Dr Cost of sales, Cr Inventory (unrealized profit) | Release opening profit: Dr Opening retained earnings, Cr Cost of sales |
| Depreciable asset | Dr Gain, Cr PPE (gain). Restore original cost and accumulated depreciation. | Dr Accumulated depreciation, Cr Depreciation expense (excess depreciation each year) |
| Land | Dr Gain, Cr Land | Realized only on external sale or impairment |
| Deferred tax | Dr Deferred tax asset, Cr Income tax expense (framework-specific) | Unwind as profit is realized |
| Upstream with NCI | Allocate the net elimination between parent and NCI | Allocate the release in the same proportions |

### Comparison of IFRS and US GAAP

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Elimination requirement | In full (IFRS 10.B86(c)) | In full (ASC 810-10-45-1) |
| Allocation of upstream elimination to NCI | Not specified. Practice allocates proportionally. | Permitted (ASC 810-10-45-18) |
| Deferred tax on inventory profit | Buyer's tax base and rate (IAS 12) | Seller's tax deferred at seller's rate (ASC 740-10-25-3(e)) |
| Deferred tax on non-inventory assets | Buyer's tax base and rate (IAS 12) | Recognized at transfer (ASU 2016-16) |
| Inventory measurement | Lower of cost and NRV (IAS 2) | Lower of cost and NRV, or cost and market for LIFO and retail method (ASC 330) |
| Cost formula | LIFO prohibited | LIFO permitted |
| Intragroup loss | Consider impairment (IFRS 10.B86(c)) | Consider impairment under ASC 330 and ASC 360 |
| Associates and joint ventures | Investor's interest or share eliminated (IAS 28.28) | Investor's ownership share eliminated (ASC 323-10-35-7) |

### Forensic Accounting Perspective

Transfers of inventory and fixed assets within a group are a recognized area for earnings management and concealment, because the transferred asset can move value and profit between entities, periods, and tax jurisdictions.

**Common patterns**

- **Year-end loading of group stock.** A subsidiary sells goods to an affiliate near period-end to record revenue and profit while the goods remain inside the group. The risk is greater if the elimination of unrealized profit is omitted or understated.
- **Inflated transfer pricing.** High intragroup margins move profit into entities with tax advantages, covenant headroom or minority shareholders, and increase the unrealized profit that must be eliminated.
- **Missing or understated eliminations.** The unrealized profit calculation uses the wrong margin, the wrong units on hand, or ignores goods in transit and further-processed goods.
- **Inventory write-downs hidden by transfer.** Slow-moving or obsolete goods are sold within the group at inflated prices, deferring the write-down.
- **Asset gains.** A group entity sells an asset to another at an inflated price to book a gain, then reports the gain in profit. If consolidated statements fail to eliminate it, profit and assets are overstated. Historical reporting frauds have included sales of assets to related, unconsolidated entities that were not independent in substance.
- **Depreciation manipulation.** The buyer resets the asset basis or useful life after transfer, reducing depreciation or inflating asset values. The consolidated statements should retain the group's original basis.
- **Circular movements.** An asset is sold to an affiliate and then sold back, or moved through several entities, so that gains are recorded at each step.
- **Fixed asset register inconsistencies.** The same physical asset appears in two registers, or the seller keeps depreciating an asset that was sold.

**Procedures**

1. Obtain a list of all intragroup inventory and asset transfers during the period and for a reasonable period before and after the reporting date.
2. Match the seller's sales records to the buyer's purchase and receiving records, quantities and dates. Test goods in transit.
3. Observe inventory counts, identify intragroup stock (for example by supplier code or product source), and recompute the unrealized profit from count data and standard margins.
4. Compare intragroup margins with external margins for similar products, and review transfer pricing documentation.
5. Test NRV and obsolescence on intragroup stock using the group's cost.
6. For fixed assets, trace each transferred asset by tag, serial number or location. Reconcile the seller's disposal to the buyer's addition.
7. Compare transfer prices with independent valuations. Examine unusual gains on disposal and the timing of transfers.
8. Recompute excess depreciation, deferred tax and the allocation to NCI. Check that the release schedule agrees with the asset's remaining life.
9. Review journal entries posted to elimination and adjustment accounts, particularly manual, late or round-sum entries (consistent with ISA 240 and PCAOB AS 2401).
10. Evaluate related party disclosures (IAS 24, ASC 850) in the separate statements of group entities, and procedures on related parties (ISA 550, PCAOB AS 2410). Consider component auditor instructions (ISA 600, PCAOB AS 2101).

### Controls and Documentation Checklist

- A group policy on transfer pricing, documentation and approval of intragroup asset transfers
- A system flag or code to identify intragroup inventory and assets by seller and buyer
- A schedule of intragroup inventory at the reporting date, by product, with seller's margin
- A schedule of intragroup fixed asset transfers with transfer price, seller's carrying amount, remaining life and release pattern
- Independent calculation of unrealized profit, excess depreciation, deferred tax and NCI allocation, with preparer and reviewer sign-off
- Reconciliation of intercompany sales and purchases, balances and asset registers
- Evidence supporting internal control over financial reporting for the consolidation process

### Common Pitfalls

- Eliminating revenue and cost of sales but leaving unrealized profit in closing inventory
- Applying the markup to the transfer price, or the margin to the cost, so the unrealized profit is miscalculated
- Failing to release the prior period's unrealized profit when goods are sold externally
- Not adjusting depreciation after an asset transfer, or using the buyer's basis as the group's basis
- Eliminating a gain on land but forgetting that it is only realized on external sale
- Testing impairment or NRV on the buyer's transfer-price amount rather than the group's carrying amount
- Using the wrong tax rate or tax base for the deferred tax, or ignoring the US GAAP inventory and non-inventory differences
- Allocating all upstream eliminations to the parent
- Eliminating an intragroup loss that actually signals impairment
- Eliminating the full profit on transactions with associates or joint ventures

### Recent Developments

- The core consolidation elimination requirements for unrealized profit have been stable for many years. [Unverified] Standard-setters may have active projects touching consolidation or related areas, so check current IASB and FASB work plans.
- ASU 2016-16 remains the principal US GAAP change on income taxes for intra-entity transfers of assets other than inventory.

**Conclusion**

Intragroup transfers of inventory and fixed assets leave the group's total assets unchanged, so the consolidated statements must carry each asset at the group's original cost and recognize profit only when the group realizes it. For inventory, unrealized profit in closing stock is removed and later released as the goods are sold. For fixed assets, the gain is eliminated and then released through lower depreciation or on external disposal. Deferred tax, NCI allocation, NRV and impairment tests must all be performed at the group level. Forensic review focuses on transfer pricing, year-end transfers, missing eliminations and any gap between the seller's and buyer's records.

**Related Topics**

- Elimination of intercompany balances and transactions
- Consolidation procedures and uniform accounting policies
- Noncontrolling interests: measurement, attribution and changes in ownership
- Deferred taxes on consolidation adjustments (IAS 12, ASC 740)
- Inventory valuation: NRV, LIFO, and cost formulas (IAS 2, ASC 330)
- Impairment of long-lived assets (IAS 36, ASC 360)
- Equity method accounting and transactions with associates and joint ventures (IAS 28, ASC 323)
- Transfer pricing and tax risk in intragroup transactions
- Related party disclosures (IAS 24, ASC 850)
- Journal entry testing and fraud detection in the financial close (ISA 240, PCAOB AS 2401)