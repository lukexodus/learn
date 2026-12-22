## Elimination of Intercompany Balances and Transactions


### Scope and Purpose

Consolidated financial statements present a parent and its subsidiaries as a **single economic entity**. A group cannot owe money to itself, earn revenue from itself, or make a profit by selling to itself. Every **intercompany** (intragroup, intra-entity) balance and transaction between members of the consolidated group is therefore removed so that the statements show only dealings with parties outside the group.

A **noncontrolling interest (NCI)** is the equity in a subsidiary not attributable to the parent. It affects how upstream eliminations are attributed. A **deferred tax** adjustment arises when an elimination creates a difference between the carrying amount of an asset in the consolidated statements and its tax base.

This topic covers the authoritative requirements, the categories of items to eliminate, the mechanics for each category, multi-year effects, tax and NCI consequences, reconciliation processes, and forensic risks.

**Key Points**

- Intragroup assets, liabilities, equity, income, expenses and cash flows are eliminated **in full**, whether or not the subsidiary is wholly owned.
- Eliminating intragroup revenue and cost of sales is **not enough** when goods or assets remain in the group. **Unrealized profit** in closing inventory and transferred non-current assets must also be removed.
- Unrealized profit is realized, and the elimination reverses, as the asset is consumed (depreciation) or sold outside the group.
- Downstream (parent to subsidiary) eliminations are borne by the parent's owners. Upstream (subsidiary to parent) eliminations are generally shared with NCI.
- Elimination entries create temporary differences that require deferred tax.
- Both sides of every intercompany item must agree before elimination. Differences that cannot be explained are a control failure and a fraud indicator.
- Details depend on facts, the reporting framework, and the version of each standard. Verify paragraph references against the current text.

### Authoritative Basis

**IFRS**

- **IFRS 10.B86(c)** requires a parent to eliminate in full intragroup assets and liabilities, equity, income, expenses and cash flows relating to transactions between group entities. Profits or losses on intragroup transactions recognized in assets, such as inventory and fixed assets, are eliminated in full. The paragraph adds that intragroup losses may indicate an impairment that must be recognized in the consolidated statements, and that IAS 12 applies to the temporary differences arising from the elimination.
- **IFRS 10.B87** requires uniform accounting policies. Balances and transactions only match if both parties measure them on the same basis.
- **IAS 21.45** states that exchange differences on intragroup monetary items are not eliminated. They remain in profit or loss, except where the item is part of the net investment in a foreign operation, in which case they go to other comprehensive income (OCI).
- **IAS 28.28** and **IFRS 11** limit eliminations for associates, joint ventures and joint operations to the investor's share.
- **IAS 24.4** states that intragroup related-party transactions are eliminated in consolidated statements and not disclosed there.

**US GAAP**

- **ASC 810-10-45-1** requires elimination of intra-entity balances and transactions, including open account balances, security holdings, sales and purchases, interest, dividends, and profit or loss on assets remaining in the group.
- **ASC 810-10-45-18** allows the elimination of intra-entity income or expense to be allocated between the parent and NCI.
- **ASC 740-10-25-3(e)** defers income taxes paid on intra-entity profits in inventory. **ASU 2016-16** requires recognition of the income tax consequences of intra-entity transfers of assets other than inventory when the transfer occurs.
- **ASC 830-20-35-3** has the exception for foreign currency intra-entity balances of a long-term investment nature, similar to IAS 21.
- **ASC 850-10-50-1** exempts eliminated transactions from related-party disclosure in the consolidated statements.
- **Regulation S-X Rule 3A-02** applies to SEC registrants, which eliminates intercompany items in consolidated statements.

### Categories of Intercompany Items

| Category | Examples | Elimination |
| --- | --- | --- |
| Balance sheet | Trade receivables and payables, loans and accrued interest, deposits, advances, guarantees recognized as liabilities, lease balances | Remove both sides. |
| Income statement | Intragroup sales and purchases, interest, management fees, royalties, rent, commissions, recharges | Remove income and expense. |
| Unrealized profit | Intragroup inventory, equipment, property, intangible assets still held | Remove profit from the asset and from earnings. |
| Equity | Parent's investment in subsidiary versus subsidiary's equity, subsidiary's holding of parent shares | Eliminate against equity. Treat parent shares held as treasury shares. |
| Dividends | Dividends paid by a subsidiary to the parent or another group member | Remove dividend income against dividends declared. |
| Financial instruments | Group member holding bonds issued by another member | Remove asset and liability. Recognize extinguishment gain or loss. |
| Cash flows | Intragroup loans, dividends, purchases, cash pooling | Remove from the consolidated cash flow statement. |
| Foreign currency | Intragroup monetary items in a foreign currency | Eliminate the balances. Exchange differences generally remain. |

### Elimination Workflow

```mermaid
flowchart TD
    A["1. Map intragroup relationships and counterparties"] --> B["2. Collect confirmed balances and transactions from each entity"]
    B --> C["3. Match both sides and reconcile differences"]
    C --> D["4. Adjust for transit items, cut-off, FX rate differences, errors"]
    D --> E["5. Eliminate balance sheet items"]
    E --> F["6. Eliminate income statement items"]
    F --> G["7. Calculate and eliminate unrealized profit in inventory and non-current assets"]
    G --> H["8. Reverse prior-period unrealized profit that is now realized"]
    H --> I["9. Record deferred tax on eliminations"]
    I --> J["10. Allocate eliminations between parent and NCI"]
    J --> K["11. Eliminate dividends, investments and intragroup cash flows"]
    K --> L["12. Validate: intercompany accounts net to zero after elimination"]
```

The sequence is logical rather than strictly chronological. Consolidation systems normally perform several steps in parallel.

### Diagram: Eliminated and Retained Flows

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 340" width="620" height="340" role="img">
<title>Intragroup and External Flows in Consolidation (svg_diagram)</title>
<text x="310" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Intragroup and External Flows in Consolidation (svg_diagram)</text>
<rect x="20" y="40" width="580" height="200" rx="10" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="310" y="58" text-anchor="middle" font-size="11" fill="currentColor">Consolidation boundary: flows inside are eliminated</text>
<rect x="240" y="70" width="140" height="50" rx="8" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="310" y="100" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Parent P</text>
<rect x="50" y="170" width="140" height="50" rx="8" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="120" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Subsidiary S1</text>
<rect x="430" y="170" width="140" height="50" rx="8" fill="#ffd9b3" stroke="#1a1a1a" />
<text x="500" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Subsidiary S2</text>
<line x1="270" y1="120" x2="150" y2="168" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="170" y="136" text-anchor="middle" font-size="10" fill="currentColor">Loan, goods</text>
<line x1="350" y1="120" x2="470" y2="168" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="450" y="136" text-anchor="middle" font-size="10" fill="currentColor">Management fee</text>
<line x1="190" y1="195" x2="428" y2="195" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="310" y="188" text-anchor="middle" font-size="10" fill="currentColor">Sale of inventory (unrealized profit risk)</text>
<line x1="120" y1="240" x2="120" y2="288" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="500" y1="240" x2="500" y2="288" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<rect x="160" y="290" width="300" height="36" rx="8" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="310" y="313" text-anchor="middle" font-size="12" fill="#1a1a1a">External customers and suppliers: retained</text>
</svg>

### Elimination of Intragroup Balances

#### Receivables, Payables, Loans and Accrued Interest

Each balance is removed against its counterpart. If the two sides differ, the difference must be resolved before elimination (see the reconciliation section).

**Example**

Parent P lends 200 CU to Subsidiary S at 5% on 1 January. By 31 December, S has paid 6 CU of interest and accrued 4 CU. P also has a trade receivable of 60 CU from S.



```
(1) Loan
Dr Loan payable (S)                 200
   Cr Loan receivable (P)                  200

(2) Accrued interest
Dr Interest payable (S)               4
   Cr Interest receivable (P)                4

(3) Interest for the year (5% x 200 = 10)
Dr Interest income (P)               10
   Cr Interest expense (S)                  10

(4) Trade balance
Dr Trade payable (S)                 60
   Cr Trade receivable (P)                  60
```

**Output:** Consolidated assets and liabilities fall by 264 CU each. Consolidated profit is unchanged, because income and expense of 10 CU are removed together. The consolidated cash flow statement also excludes the loan advance and the interest paid.

#### Reciprocal Share Ownership

A subsidiary holding shares in its parent is not an outside investment. The shares are presented in consolidated equity as treasury shares at cost, and the subsidiary's investment asset is removed (IAS 32.33, ASC 810-10-45-5). Dividends on those shares are eliminated.

### Elimination of Intragroup Sales and Purchases

#### Goods Sold Entirely Outside the Group

If the buyer has resold all the goods to external customers by the reporting date, the group has realized the profit. Only revenue and cost of sales are adjusted, so that consolidated revenue shows the external price and consolidated cost of sales shows the original cost to the group.

**Example**

P sells goods costing 400 CU to S for 500 CU. S resells all of them to customers for 650 CU.

| (CU) | P | S | Aggregate | Elimination | Consolidated |
| --- | --- | --- | --- | --- | --- |
| Revenue | 500 | 650 | 1,150 | (500) | 650 |
| Cost of sales | (400) | (500) | (900) | 500 | (400) |
| **Profit** | **100** | **150** | **250** | **0** | **250** |



```
Dr Revenue (P)                      500
   Cr Cost of sales (S)                     500
```

**Output:** Consolidated profit of 250 CU equals the external selling price (650) less the group's original cost (400).

#### Goods Partly Retained: Unrealized Profit in Inventory

If some intragroup goods remain in the buyer's closing inventory, they are carried at the transfer price, which includes the seller's profit. That profit has not been earned from outside parties, so it is removed.

$$\text{Unrealized profit} = \text{Closing intragroup inventory at transfer price} \times \frac{\text{Transfer price} - \text{Seller's cost}}{\text{Transfer price}}$$

When the seller prices on a markup on cost, the equivalent formula is:

$$\text{Unrealized profit} = \text{Closing intragroup inventory at transfer price} \times \frac{\text{Markup}}{1 + \text{Markup}}$$

**Example**

P sells goods costing 400 CU to S for 500 CU (margin 20% of transfer price, or markup 25% on cost). S sells goods with a transfer price of 400 CU to customers for 560 CU and holds goods with a transfer price of 100 CU at year-end. The tax rate is 25%.

| (CU) | P | S | Aggregate |
| --- | --- | --- | --- |
| Revenue | 500 | 560 | 1,060 |
| Cost of sales | (400) | (400) | (800) |
| Profit | 100 | 160 | 260 |

$$\text{Unrealized profit} = 100 \times 20\% = 20 \text{ CU}$$



```
(1) Eliminate intragroup sale
Dr Revenue                          500
   Cr Cost of sales                         500

(2) Eliminate unrealized profit in closing inventory
Dr Cost of sales                     20
   Cr Inventory                              20

(3) Deferred tax on the elimination (20 x 25%)
Dr Deferred tax asset                 5
   Cr Income tax expense                      5
```

**Output:** Consolidated revenue is 560 CU, cost of sales is 320 CU (80% of the 400 CU group cost), and gross profit is 240 CU. Net profit effect of the eliminations is 15 CU (20 less 5 tax). The inventory in the consolidated balance sheet is carried at the group's cost of 80 CU (100 less 20).

#### Realization in the Following Period

The unrealized profit stays in the group's opening reserves until the goods are sold outside the group. Assume S sells the remaining inventory to customers in the next year.



```
Dr Opening retained earnings         15
Dr Income tax expense                 5
   Cr Cost of sales                          20
```

The entry increases next year's consolidated profit by 15 CU after tax, matching the profit that was deferred. The opening retained earnings adjustment reflects the net-of-tax amount deferred in the prior year. If the goods are still held at the next year-end, the elimination is carried forward in the same way, and no profit is realized.

#### Downstream vs. Upstream and NCI

- **Downstream** (parent sells to subsidiary): the unrealized profit belongs to the parent, so the whole elimination reduces profit attributable to the parent's owners.
- **Upstream** (subsidiary sells to parent): the profit was recorded by a subsidiary that has NCI. ASC 810-10-45-18 permits allocation of the elimination between the parent and NCI. IFRS 10 does not specify, and practice follows the same proportional allocation. [Inference] The policy should be applied consistently and disclosed if material.

**Example (upstream)**

S (20% NCI) sells goods to P. P holds 90 CU of them at year-end, and S's margin on the transfer price is 30%. Unrealized profit is 90 × 30% = 27 CU. After tax at 25%, the net elimination is 20.25 CU. NCI bears 20% × 20.25 = 4.05 CU. The parent's owners bear 16.20 CU.

#### Intragroup Losses

A loss on an intragroup sale is also eliminated, but the transfer may indicate impairment (IFRS 10.B86(c)). If P sells a machine with a carrying amount of 80 CU to S for 60 CU and the machine's recoverable amount really is 60 CU, the consolidated statements recognize an impairment loss of 20 CU rather than eliminating the loss. If the machine is worth 80 CU, the loss is eliminated and the asset stays at 80 CU.

### Intragroup Transfers of Non-Current Assets

The gain or loss on an intragroup transfer is eliminated, and later depreciation is restated to the group's original cost basis.

**Example**

On 1 January of Year 1, P sells equipment to S for 100 CU. P's carrying amount was 80 CU (cost 120 CU, accumulated depreciation 40 CU), so P recorded a gain of 20 CU. Both entities depreciate straight-line over a remaining life of five years. S depreciates 20 CU a year. On the group's basis, depreciation would be 80 ÷ 5 = 16 CU a year. The tax rate is 25%.

|  | End Y1 | End Y2 | End Y3 | End Y4 | End Y5 |
| --- | --- | --- | --- | --- | --- |
| Carrying amount in S's books | 80 | 60 | 40 | 20 | 0 |
| Group carrying amount | 64 | 48 | 32 | 16 | 0 |
| Cumulative adjustment to PP&E | (16) | (12) | (8) | (4) | 0 |

**Consolidation entries at the end of Year 1**



```
(1) Remove unrealized gain
Dr Gain on sale of equipment (P)     20
   Cr Property, plant and equipment          20

(2) Correct depreciation (20 charged, 16 on group basis)
Dr Accumulated depreciation           4
   Cr Depreciation expense                    4

(3) Deferred tax: group carrying 64 vs. buyer's tax base 80 (assumed 20 per year tax depreciation)
    Deductible difference 16 x 25% = 4
Dr Deferred tax asset                 4
   Cr Income tax expense                      4
```

[Inference] The deferred tax figure assumes S's tax depreciation matches its book depreciation and that P's current tax on the gain is recognized in P's separate statements. Check the facts for each jurisdiction.

**Consolidation entries at the end of Year 2**



```
(1) Carry forward opening effects
Dr Opening retained earnings         12
Dr Deferred tax asset                 4
   Cr Property, plant and equipment          16

(2) Current-year depreciation correction
Dr Accumulated depreciation           4
   Cr Depreciation expense                    4

(3) Unwind deferred tax asset
Dr Income tax expense                 1
   Cr Deferred tax asset                      1
```

**Output:** Cumulative net PP&E adjustment falls from 16 CU at the end of Year 1 to 12 CU at the end of Year 2, and reaches zero after five years. The 20 CU gain is realized in consolidated profit through lower depreciation, 4 CU a year. If S sells the equipment outside the group before then, the gain or loss is computed using the group's carrying amount.

**Tax under US GAAP.** For non-inventory assets, ASU 2016-16 requires the income tax consequences to be recognized when the transfer occurs. For inventory, ASC 740-10-25-3(e) defers the seller's tax and measures it at the seller's rate. IFRS (IAS 12) recognizes deferred tax on the temporary difference at the buyer's rate.

### Intragroup Services, Fees, Royalties and Leases

- **Management fees, royalties, commissions and interest** are income for one entity and expense for the other. Eliminate both sides.
- **Capitalized charges.** If the paying entity capitalizes the fee into an asset, such as an internally constructed asset or inventory, the seller's margin sits in that asset. Eliminate the unrealized portion as with other intragroup profit.
- **Intragroup leases.** The lessor's receivable or asset and the lessee's right-of-use asset and lease liability are eliminated. The lessee's depreciation and interest and the lessor's lease income are eliminated. A finance-type lease with a lessor profit or loss at inception is treated like a sale of an asset within the group, so the unrealized profit is removed. [Inference] Practice varies for sale-and-leaseback structures within a group, so analyze each arrangement separately.
- **Guarantees.** Intragroup financial guarantees recognized in the separate statements of the guarantor or beneficiary are eliminated in consolidation.

### Intragroup Dividends

Dividends paid within the group are a transfer of resources inside the economic entity. In consolidation:

- The parent's dividend income is eliminated against the subsidiary's dividends declared.
- The NCI's share of the dividend remains. It reduces the carrying amount of NCI.
- Dividends from pre-acquisition and post-acquisition reserves are treated the same way in consolidation. In the parent's separate statements, they may signal an impairment indicator for the investment.

**Example**

S (80% owned by P) declares a dividend of 50 CU, of which P receives 40 CU.



```
Dr Dividend income (P)               40
Dr Noncontrolling interest           10
   Cr Dividends declared (S equity)          50
```

**Output:** Consolidated profit does not include the 40 CU of dividend income. NCI is reduced by its 10 CU share. Cash received by P from S does not appear in consolidated cash flows from investing or operating activities, and the NCI's dividend appears as a financing outflow.

### Intragroup Financial Instruments

When one group member buys bonds issued by another group member from external holders, the debt is extinguished from the group's perspective. The consolidated statements recognize a gain or loss equal to the difference between the carrying amount of the liability and the amount paid (IFRS 9, ASC 405-20 and 470-50).

**Example**

P's bonds have a carrying amount of 100 CU. S buys bonds with a carrying amount of 40 CU in the market for 36 CU.



```
Dr Bonds payable (P)                 40
   Cr Investment in bonds (S)                36
   Cr Gain on extinguishment                  4
```

**Output:** The consolidated statements report a gain of 4 CU and lower debt. In later periods, the intragroup interest income and expense are eliminated and the subsidiary's accretion of the discount is reversed so that the same economic gain is not recognized twice.

### Foreign Currency Intragroup Items

Intragroup monetary balances in a currency that differs from the functional currency of one party create exchange differences in that party's profit or loss. Consolidation eliminates the balance but not the exchange difference.

- **Generally:** the exchange difference remains in consolidated profit or loss (IAS 21.45, ASC 830-20-35).
- **Exception:** if settlement is neither planned nor likely in the foreseeable future, the item forms part of the net investment in a foreign operation, and exchange differences go to OCI and accumulate in the translation reserve, together with the related NCI share.
- **Practical point:** both sides of the balance must be translated at the same closing rate. A residual difference after translation indicates a recording difference to investigate.

**Example**

Subsidiary A (functional currency GBP) owes Subsidiary B (functional currency EUR) EUR 1,000. At the start of the period, 1 EUR = 0.85 GBP, and at the end, 1 EUR = 0.88 GBP. A records a loss of GBP 30 (1,000 × 0.03) in profit or loss.

**Output:** In consolidation, the receivable and payable are eliminated, and the GBP 30 loss remains in the consolidated income statement, unless the loan is part of the net investment in a foreign operation.

### Reconciliation and Matching of Intercompany Accounts

Elimination only works when both counterparties agree on the amount. Differences are resolved before entries are posted, not by posting the difference to a plug account.

**Example: Differences in the Intercompany Matrix**

| Item | P's records (CU) | S's records (CU) | Difference | Cause | Adjustment |
| --- | --- | --- | --- | --- | --- |
| Trade balance | 60 receivable | 55 payable | 5 | Goods invoiced 30 December and received 3 January | S records inventory in transit and payable (if risks and rewards passed). |
| Cash settlement | 20 not received | 20 paid | 20 | Cash in transit at year-end | P records cash in transit against receivable. |
| EUR loan | 1,000 receivable | 1,020 payable | 20 | Different exchange rates | Retranslate both at the group closing rate. |



```
Adjustment 1 (S): Dr Inventory in transit 5; Cr Trade payable to P 5
Adjustment 2 (P): Dr Cash in transit 20; Cr Trade receivable from S 20
Adjustment 3 (S): retranslate payable at group closing rate (amount depends on rate)
```

After these adjustments, the balances match (60 and 60, nil, and agreed), and the elimination entries net to zero. Common causes of differences include timing (goods and cash in transit), different cut-off dates, rate differences, disputes over pricing or quantity, recording errors, and fictitious or unrecorded items.

### Comprehensive Worked Example

#### Facts

Parent P owns 80% of Subsidiary S. The tax rate is 25% for both. There are no opening intragroup items.

| Item | Detail (CU) |
| --- | --- |
| Downstream sale of inventory | P sold goods to S for 500 (cost 400, margin 20% of transfer price). S holds 100 at year-end. |
| Upstream sale of inventory | S sold goods to P for 300 (cost 210, margin 30% of transfer price). P holds 90 at year-end. |
| Trade balances | S owes P 60. P owes S 40. |
| Loan | P lent S 200 at 5%. Interest for the year 10, of which 4 is accrued. |
| Management fee | S paid P 30. |
| Dividend | S declared 50. P's share is 40 and NCI's is 10. |
| Reported profits | P 400 (including dividend 40, fee 30, interest 10). S 150. |

#### Elimination Entries



```
(1) Intragroup sales (500 + 300)
Dr Revenue                          800
   Cr Cost of sales                         800

(2) Downstream unrealized profit (100 x 20%)
Dr Cost of sales                     20
   Cr Inventory                              20
Dr Deferred tax asset                 5
   Cr Income tax expense                      5

(3) Upstream unrealized profit (90 x 30%)
Dr Cost of sales                     27
   Cr Inventory                              27
Dr Deferred tax asset              6.75
   Cr Income tax expense                   6.75

(4) Trade balances (60 + 40)
Dr Trade payables                   100
   Cr Trade receivables                     100

(5) Loan and accrued interest
Dr Loan payable                     200
Dr Interest payable                   4
   Cr Loan receivable                       200
   Cr Interest receivable                     4

(6) Interest income and expense
Dr Interest income                   10
   Cr Interest expense                       10

(7) Management fee
Dr Management fee income             30
   Cr Management fee expense                 30

(8) Dividend
Dr Dividend income                   40
Dr Noncontrolling interest           10
   Cr Dividends declared                     50
```

Each entry balances on its own debit and credit totals.

#### Profit Attribution

| Item | CU |
| --- | --- |
| P's reported profit | 400.00 |
| Less dividend income from S (eliminated) | (40.00) |
| Less downstream unrealized profit, net of tax (20 less 5) | (15.00) |
| **P's adjusted profit** | **345.00** |
| S's reported profit | 150.00 |
| Less upstream unrealized profit, net of tax (27 less 6.75) | (20.25) |
| **S's adjusted profit** | **129.75** |
| **Consolidated profit** (345.00 + 129.75) | **474.75** |
| Attributable to NCI (20% x 129.75) | 25.95 |
| Attributable to owners of the parent (474.75 less 25.95) | 448.80 |

The management fee and interest eliminations do not change consolidated profit, because they remove equal amounts of income and expense. Cross-check for the owners: 345.00 + 80% × 129.75 = 345.00 + 103.80 = 448.80, which agrees.

**Output:** Consolidated inventory is lower by 47 CU, deferred tax assets rise by 11.75 CU, intercompany receivables and payables of 304 CU (100 + 200 + 4) disappear, and NCI increases by 25.95 CU of profit and decreases by 10 CU of dividends.

### Associates, Joint Ventures and Special Cases

- **Associates and joint ventures (IAS 28.28, ASC 323-10-35-7).** Unrealized profit on transactions between the investor and its associate or joint venture is eliminated only to the extent of the investor's interest. The investee is not consolidated, so balances and transactions with it are not eliminated.
- **Joint operations (IFRS 11).** An operator that sells to or buys from a joint operation recognizes profit or loss only to the extent of the other parties' interests.
- **Timing of the group relationship.** Transactions before a subsidiary was acquired are external. Transactions after control is lost also become external. Pre-existing relationships between acquirer and acquiree are settled or assessed under IFRS 3.51–53 and ASC 805-10-25-20 through 25-22.
- **Partial-period subsidiaries.** Only intragroup transactions after the acquisition date are eliminated.
- **Segment reporting.** Intersegment revenues are eliminated in total consolidated revenue but are disclosed in the segment note and reconciled (IFRS 8.23, ASC 280-10-50-22).

### Comparison of IFRS and US GAAP

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Core requirement | Eliminate in full (IFRS 10.B86(c)) | Eliminate intra-entity balances and transactions (ASC 810-10-45-1) |
| Unrealized profit | Eliminated in full | Eliminated in full |
| Allocation of upstream elimination to NCI | Not specified. Practice allocates proportionally. | Permitted (ASC 810-10-45-18) |
| Deferred tax on inventory profit | Buyer's tax rate and tax base (IAS 12) | Seller's tax deferred at the seller's rate (ASC 740-10-25-3(e)) |
| Deferred tax on non-inventory transfers | Buyer's tax rate and tax base (IAS 12) | Recognized when the transfer occurs (ASU 2016-16) |
| Intragroup losses | Consider impairment (IFRS 10.B86(c)) | Consider impairment under ASC 360 and related guidance |
| Foreign currency intragroup items | Exchange differences stay in profit or loss unless part of net investment (IAS 21.45) | Same, with exception for long-term investment nature (ASC 830-20-35-3) |
| Related-party disclosure | Eliminated items not disclosed in consolidated statements (IAS 24.4) | Eliminated items need not be disclosed (ASC 850-10-50-1) |
| Reciprocal shareholdings | Treasury shares | Treasury shares |

### Forensic Accounting Perspective

Intercompany accounts are a classic place to hide misstatement because they are meant to disappear in consolidation. A balance that "should net to zero" can conceal fictitious activity, misappropriation, or profit shifting.

**Common patterns**

- **Unreconciled differences parked in suspense or "other" accounts**, sometimes for years, with no documentation.
- **Round-trip or circular transactions** between group members and outside parties that inflate revenue, assets or cash.
- **Missing eliminations**, so that intragroup sales inflate consolidated revenue and receivables.
- **Year-end sales to affiliates** (channel stuffing within the group) to recognize profit at a subsidiary while the goods remain in the group.
- **Omitted unrealized profit** on inventory or assets with high transfer markups.
- **Transfer pricing manipulation** to move profit to low-tax jurisdictions or away from entities with covenants or minority shareholders.
- **Diverted cash.** Funds are moved through "due from affiliate" balances to entities outside the consolidation, to related parties, or to insiders.
- **Selective cut-off.** Sales or transfers recorded by one party before period-end and by the counterparty after, so the receipt side is missing.
- **Intragroup debt used to manipulate leverage or earnings** through interest recharges and intragroup guarantees.

**Procedures**

1. Obtain the full intercompany matrix, and test that every pair agrees. Investigate aged and recurring differences and any write-off or netting.
2. Obtain counterparty confirmations and match the seller's sales ledger with the buyer's purchase ledger and goods receipts at unit level.
3. Compare intragroup margins with third-party margins. Recompute unrealized profit using inventory listings and physical counts of intragroup goods.
4. Examine manual and top-side journal entries, particularly those near period-end, those to elimination or difference accounts, and those with round amounts or weak support (consistent with ISA 240 and PCAOB AS 2401).
5. Trace the cash flows of intragroup loans and transfers to bank statements, and identify any movement to parties outside the group.
6. Test whether intragroup balances are being settled in practice. Long-outstanding balances without settlement or interest may signal fictitious items.
7. Review transfer pricing documentation and tax filings for consistency with elimination assumptions.
8. Check that deferred tax on eliminations, the NCI share of upstream eliminations and segment reconciliations are calculated and consistent.
9. Evaluate related-party disclosures in the separate financial statements of subsidiaries, where intragroup items are disclosed (IAS 24.4 applies to separate statements).
10. Assess group audit scoping and component auditor instructions for intercompany matters (ISA 600, PCAOB AS 2101), and related party procedures (ISA 550, PCAOB AS 2410).

### Controls and Documentation Checklist

- Group policy on intercompany pricing, settlement timing and currency
- Intercompany sub-ledgers or automated matching tools, with standard counterparty coding
- A defined monthly confirmation and reconciliation timetable, with sign-off by both parties
- Thresholds and escalation for unresolved differences
- Schedules of intragroup inventory, with margins by product, and of transferred non-current assets
- Calculation workings for unrealized profit, deferred tax and NCI allocation
- An elimination journal library with preparer and independent reviewer sign-off
- Validation reports showing that intercompany accounts net to zero after elimination
- Evidence supporting internal control over financial reporting for the consolidation process

### Common Pitfalls

- Eliminating revenue and cost of sales but forgetting unrealized profit in closing inventory
- Applying the margin to cost instead of to transfer price (or the reverse)
- Failing to reverse prior-period unrealized profit when goods are sold outside the group
- Not adjusting depreciation after an intragroup asset transfer
- Ignoring deferred tax, or using the wrong rate or basis under the applicable framework
- Charging an upstream elimination wholly to the parent instead of sharing it with NCI
- Eliminating exchange differences on intragroup balances that should remain in profit or loss
- Posting unexplained differences to suspense or "other" accounts
- Treating transactions with associates and joint ventures like intragroup items, or vice versa
- Including transactions from before the acquisition date in eliminations

### Recent Developments

- **IFRS 18 *Presentation and Disclosure in Financial Statements*** replaces IAS 1 for annual periods beginning on or after 1 January 2027. It changes the structure of the income statement and may affect how eliminated intersegment items and management-defined performance measures are presented. [Unverified] Confirm the current effective date and any amendments.
- Automation of intercompany matching and elimination is increasingly common in finance systems. [Speculation] The extent of adoption and the effect on error rates varies widely by organization.

**Conclusion**

Elimination turns the separate records of group members into a single set of statements that report only transactions with outside parties. It requires full removal of intragroup balances, income and expenses, dividends and unrealized profit, with consequential adjustments for deferred tax, NCI and exchange differences. Reliable elimination depends on reconciled, agreed intercompany records, uniform policies and tight controls. Large unexplained differences, aged intercompany balances and unsupported top-side entries are the main warning signs for forensic review.

**Related Topics**

- Consolidation procedures and uniform accounting policies
- Control assessment under IFRS 10 and ASC 810 voting interest and VIE models
- Noncontrolling interests: measurement, attribution and changes in ownership
- Deferred taxes on consolidation adjustments (IAS 12, ASC 740)
- Foreign currency translation and net investment hedging (IAS 21, ASC 830)
- Equity method accounting and eliminations for associates and joint ventures (IAS 28, ASC 323)
- Consolidated statement of cash flows and cash pooling
- Transfer pricing and tax risk in intragroup transactions
- Related party disclosures (IAS 24, ASC 850)
- Journal entry testing and fraud detection in the financial close (ISA 240, PCAOB AS 2401)