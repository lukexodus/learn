## Downstream and Upstream Unrealized Profit Attribution

### Overview

Consolidated financial statements present a parent and its subsidiaries as a **single economic entity**. A sale of inventory or a fixed asset between members of the group is therefore not a transaction with an outside party. Any profit on that sale is not realized from the group's perspective until the asset is sold outside the group or consumed in operations.

Two questions arise:

1. **Elimination:** How much intragroup profit must be removed from consolidated assets and income?
2. **Attribution:** Which equity holders (the controlling interest or the non-controlling interest, NCI) bear the elimination?

The elimination is always **100%** of the unrealized profit. The attribution depends on the **direction** of the sale.

**Key Points**

- Both IFRS 10 (paragraph B86(c)) and US GAAP (ASC 810-10-45-1) require intragroup profits and losses to be eliminated in full.
- **Downstream sale** (parent → subsidiary): the elimination is attributed entirely to the controlling interest.
- **Upstream sale** (subsidiary → parent): the elimination is shared between the controlling interest and the NCI in proportion to their ownership of the **selling** subsidiary.
- **Lateral sale** (subsidiary → subsidiary): the elimination is attributed to the **selling** subsidiary and shared between the controlling interest and that subsidiary's NCI.
- Total consolidated net income is the same under any attribution method. Only its split between controlling interest and NCI changes.
- Behavior and wording differ by standard version and jurisdiction. Verify against the framework currently applicable to the reporting entity.

### Definitions

| Term | Direction | Seller | Buyer | Who bears the elimination |
| --- | --- | --- | --- | --- |
| Downstream | Parent → Subsidiary | Parent | Subsidiary | 100% controlling interest |
| Upstream | Subsidiary → Parent | Subsidiary | Parent | Controlling interest and NCI, pro rata to ownership of the selling subsidiary |
| Lateral | Subsidiary → Subsidiary | Selling subsidiary | Buying subsidiary | Controlling interest and the selling subsidiary's NCI, pro rata |

**Unrealized profit** is the profit recorded by the seller on an intragroup transfer that still sits in the buyer's balance sheet at the reporting date, typically as ending inventory or as a fixed asset carried above the group's original cost.

**Realized profit** is the portion of that profit that has later been confirmed by one of the following:

- A sale of the inventory to an outside party.
- Depreciation or amortization of the transferred fixed asset.
- Disposal of the fixed asset outside the group.

### Conceptual Rationale

The consolidated statements are the group's, so a sale between two group members is like moving goods from one pocket to another. No profit is earned until the item leaves the group.

The seller's NCI holders own part of the seller's earnings. If the seller is a subsidiary, the deferral of its profit reduces earnings that NCI holders are entitled to share. If the seller is the parent, the NCI in the subsidiary has no claim on the parent's profit, so the parent's shareholders bear the whole deferral.

```mermaid
flowchart TD
    A[Intragroup transfer with unrealized profit at period end] --> B{Who is the seller?}
    B -->|Parent| C[Downstream sale]
    B -->|Subsidiary| D{Who is the buyer?}
    D -->|Parent| E[Upstream sale]
    D -->|Another subsidiary| F[Lateral sale]
    C --> G[100% of deferral reduces controlling interest]
    E --> H[Deferral shared: controlling interest and NCI of seller subsidiary]
    F --> I[Deferral shared: controlling interest and NCI of selling subsidiary]
    G --> J[NCI share of subsidiary income unchanged]
    H --> K[NCI share of subsidiary income reduced]
    I --> K
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="Arial, sans-serif" font-size="13">
<title>Attribution of Unrealized Profit by Direction (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold">Attribution of Unrealized Profit by Direction (svg_diagram)</text>
<rect x="40" y="60" width="130" height="50" fill="#e8f0fe" stroke="#333" />
<text x="105" y="90" text-anchor="middle">Parent (Seller)</text>
<rect x="300" y="60" width="130" height="50" fill="#e8f0fe" stroke="#333" />
<text x="365" y="90" text-anchor="middle">Subsidiary (Buyer)</text>
<line x1="170" y1="85" x2="298" y2="85" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="234" y="78" text-anchor="middle">Downstream</text>
<rect x="480" y="60" width="200" height="50" fill="#e6f4ea" stroke="#333" />
<text x="580" y="82" text-anchor="middle">100% to controlling</text>
<text x="580" y="100" text-anchor="middle">interest</text>
<rect x="40" y="170" width="130" height="50" fill="#fff4e5" stroke="#333" />
<text x="105" y="200" text-anchor="middle">Parent (Buyer)</text>
<rect x="300" y="170" width="130" height="50" fill="#fff4e5" stroke="#333" />
<text x="365" y="193" text-anchor="middle">Subsidiary</text>
<text x="365" y="210" text-anchor="middle">(Seller)</text>
<line x1="298" y1="195" x2="172" y2="195" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="234" y="188" text-anchor="middle">Upstream</text>
<rect x="480" y="170" width="200" height="70" fill="#fce8e6" stroke="#333" />
<text x="580" y="193" text-anchor="middle">Shared pro rata:</text>
<text x="580" y="211" text-anchor="middle">controlling interest and</text>
<text x="580" y="229" text-anchor="middle">NCI of seller subsidiary</text>
</svg>

### Standards Framework

**IFRS**

- IFRS 10 B86(c) requires intragroup assets, liabilities, equity, income, expenses, and cash flows to be eliminated in full. It also requires that profits or losses resulting from intragroup transactions recognized in assets, such as inventory and fixed assets, be eliminated in full.
- IFRS 10 does not prescribe a separate, explicit allocation rule for the elimination. Prevailing practice attributes it to the seller's owners, which is the seller-based method used here. [Inference: based on common practice and the attribution principles of IFRS 10 B94.]
- IAS 12 governs the tax effect. Deferred tax is generally computed using the **buyer's** tax rate, because the temporary difference arises in the buyer's tax jurisdiction.

**US GAAP**

- ASC 810-10-45-1 requires intra-entity balances and transactions to be eliminated.
- ASC 810-10-45-18 states that the elimination of intra-entity profit or loss may be allocated between the parent and NCI. The seller-based allocation (upstream shared, downstream to parent) is the prevailing application.
- For intra-entity **inventory** transfers, the income taxes paid by the seller are deferred. ASU 2016-16 retained the exception in ASC 740-10-25-3(e) for inventory but eliminated it for most other assets. [Verify the current codification text before applying.]

### Core Formulas

**Unrealized profit in ending inventory**

$$U = I_{end} \times GPR$$

- $I_{end}$ is the ending inventory still held, measured at the intragroup transfer price.
- $GPR$ is the seller's gross profit rate on the intragroup sale, expressed as a percentage of the transfer price.

$$GPR = \frac{\text{Transfer price} - \text{Seller's cost}}{\text{Transfer price}}$$

**Adjusted subsidiary net income**

$$NI_S^{adj} = NI_S - U_{up}^{end} + U_{up}^{beg}$$

- $U_{up}^{end}$ is upstream unrealized profit deferred at the end of the year.
- $U_{up}^{beg}$ is upstream unrealized profit from the prior year that is realized this year.

**Net income attributable to the NCI**

$$NI_{NCI} = NCI\% \times NI_S^{adj}$$

**Net income attributable to the controlling interest**

$$NI_{ctrl} = NI_P^{own} + P\% \times NI_S^{adj} - U_{down}^{end} + U_{down}^{beg}$$

- $NI_P^{own}$ is the parent's own net income, excluding income from the investment in the subsidiary.
- $P\% = 1 - NCI\%$.

**Total consolidated net income**

$$NI_{cons} = NI_P^{own} + NI_S - U^{end} + U^{beg}$$

The total deferral $U$ is the same regardless of direction. Direction changes only the split between $NI_{ctrl}$ and $NI_{NCI}$.

### Worked Example 1: Downstream Inventory Sale

**Facts** (all amounts in currency units, CU)

- P owns 80% of S, so the NCI is 20%.
- In Year 1, P sells inventory to S for 100,000. The inventory cost P 60,000.
- At Year 1 year-end, S still holds 30% of the goods, which is 30,000 at transfer price. S sells the rest to outsiders.
- In Year 2, S sells the remaining goods to outsiders.
- Net income before any adjustments:

| Item | Year 1 | Year 2 |
| --- | --- | --- |
| P own net income (excluding investment income) | 200,000 | 210,000 |
| S net income | 50,000 | 60,000 |

**Step 1: Gross profit rate**

$$GPR = \frac{100{,}000 - 60{,}000}{100{,}000} = 40\%$$

**Step 2: Unrealized profit at end of Year 1**

$$U = 30{,}000 \times 40\% = 12{,}000$$

**Step 3: Attribution (downstream means 100% to controlling interest)**

| Year 1 | Amount |
| --- | --- |
| P own net income | 200,000 |
| Share of S net income (80% × 50,000) | 40,000 |
| Less: unrealized profit (downstream, 100% to P) | (12,000) |
| **Controlling interest net income** | **228,000** |
| NCI (20% × 50,000, unaffected) | 10,000 |
| **Consolidated net income** | **238,000** |

**Year 2 (realization)**

| Year 2 | Amount |
| --- | --- |
| P own net income | 210,000 |
| Share of S net income (80% × 60,000) | 48,000 |
| Add: realized profit from Year 1 | 12,000 |
| **Controlling interest net income** | **270,000** |
| NCI (20% × 60,000) | 12,000 |
| **Consolidated net income** | **282,000** |

**Worksheet elimination entries**

Year 1:

| Account | Debit | Credit |
| --- | --- | --- |
| Sales revenue | 100,000 |  |
| Cost of goods sold |  | 88,000 |
| Inventory |  | 12,000 |

Check: the combined cost of goods sold is 60,000 (P's cost, recorded at the intragroup sale) plus 70,000 (S's cost, 70% × 100,000, recorded at its external sales), or 130,000. The correct group cost is 70% × 60,000 = 42,000. The entry removes 130,000 − 42,000 = 88,000.

Year 2 (beginning retained earnings adjustment, 100% to parent):

| Account | Debit | Credit |
| --- | --- | --- |
| Retained earnings, P (beginning) | 12,000 |  |
| Cost of goods sold |  | 12,000 |

### Worked Example 2: Upstream Inventory Sale

**Facts**

Same figures as Example 1, except S is the seller and P is the buyer. S sells goods costing 60,000 to P for 100,000, and P holds 30% of them at Year 1 year-end. S's reported net income is 50,000 in Year 1 and 60,000 in Year 2. Unrealized profit is again 12,000.

**Year 1 attribution**

| Item | Amount |
| --- | --- |
| S reported net income | 50,000 |
| Less: unrealized profit | (12,000) |
| **Adjusted S net income** | **38,000** |
| NCI (20% × 38,000) | 7,600 |
| Controlling share of S (80% × 38,000) | 30,400 |
| P own net income | 200,000 |
| **Controlling interest net income** | **230,400** |
| **Consolidated net income** | **238,000** |

**Year 2 attribution**

| Item | Amount |
| --- | --- |
| S reported net income | 60,000 |
| Add: realized profit from Year 1 | 12,000 |
| **Adjusted S net income** | **72,000** |
| NCI (20% × 72,000) | 14,400 |
| Controlling share of S (80% × 72,000) | 57,600 |
| P own net income | 210,000 |
| **Controlling interest net income** | **267,600** |
| **Consolidated net income** | **282,000** |

**Worksheet elimination entries**

Year 1:

| Account | Debit | Credit |
| --- | --- | --- |
| Sales revenue | 100,000 |  |
| Cost of goods sold |  | 88,000 |
| Inventory |  | 12,000 |

Year 2 (beginning equity adjustment shared pro rata):

| Account | Debit | Credit |
| --- | --- | --- |
| Retained earnings, P (beginning), 80% | 9,600 |  |
| Non-controlling interest, 20% | 2,400 |  |
| Cost of goods sold |  | 12,000 |

**Equity-method investment income on the parent's books**

- Year 1: $80\% \times (50{,}000 - 12{,}000) = 30{,}400$
- Year 2: $80\% \times (60{,}000 + 12{,}000) = 57{,}600$

### Side-by-Side Comparison

| Measure (Year 1) | Downstream | Upstream | Difference |
| --- | --- | --- | --- |
| Unrealized profit eliminated | 12,000 | 12,000 | 0 |
| Consolidated net income | 238,000 | 238,000 | 0 |
| NCI net income | 10,000 | 7,600 | (2,400) |
| Controlling interest net income | 228,000 | 230,400 | +2,400 |

The 2,400 shift equals $20\% \times 12{,}000$, which is the NCI's share of the deferred profit.

### Lateral Sales

When subsidiary S1 sells to subsidiary S2, the profit belongs to the selling subsidiary S1.

- The deferral reduces S1's adjusted income.
- It is shared between the controlling interest and S1's NCI.
- S2's NCI is not affected by the deferral, because the profit was not S2's.

**Example**

- P owns 90% of S1 and 70% of S2.
- S1 sells to S2 and the unrealized profit is 10,000.
- Attribution of the deferral: controlling interest bears 9,000 and S1's NCI bears 1,000.

### Intragroup Fixed Asset Transfers

When the transferred asset is depreciable, the unrealized gain is released over the asset's remaining useful life through depreciation, rather than on a single resale.

**Facts**

- On 1 January Year 1, P sells equipment to S for 100,000. The equipment's carrying amount in P's books was 80,000, so the gain is 20,000.
- Remaining useful life is 5 years, straight-line, with no residual value.
- Excess annual depreciation recorded by S:

$$\frac{20{,}000}{5} = 4{,}000$$

**Year 1 elimination (downstream)**

| Account | Debit | Credit |
| --- | --- | --- |
| Gain on sale of equipment | 20,000 |  |
| Equipment (net, restoring original carrying amount) |  | 20,000 |
| Accumulated depreciation | 4,000 |  |
| Depreciation expense |  | 4,000 |

**Year 1 attribution (downstream):** the unrealized gain deferred at year-end is $20{,}000 - 4{,}000 = 16{,}000$, and the whole 16,000 reduces controlling interest.

**Year 2 elimination (downstream)**

| Account | Debit | Credit |
| --- | --- | --- |
| Retained earnings, P (beginning, 20,000 − 4,000) | 16,000 |  |
| Accumulated depreciation (4,000 × 2 years) | 8,000 |  |
| Equipment |  | 20,000 |
| Depreciation expense |  | 4,000 |

Check: debits of 24,000 equal credits of 24,000.

**If the sale were upstream:** the retained earnings debit and the income effect are allocated between the controlling interest and the NCI by their ownership of the selling subsidiary. In Year 2 that is 80% × 16,000 = 12,800 to retained earnings and 20% × 16,000 = 3,200 to NCI. The NCI also shares in the annual 4,000 realization each year.

### Income Tax Effects

**Under IFRS (IAS 12):**

- The deferral creates a deductible temporary difference in the buyer's tax jurisdiction.
- A deferred tax asset is recognized at the buyer's tax rate, subject to recoverability.
- With a 25% buyer rate, the tax effect on 12,000 of unrealized profit is $12{,}000 \times 25\% = 3{,}000$.

| Account | Debit | Credit |
| --- | --- | --- |
| Deferred tax asset | 3,000 |  |
| Income tax expense |  | 3,000 |

- After-tax unrealized profit is 9,000.
- In an upstream sale, the NCI's share of the after-tax deferral is $20\% \times 9{,}000 = 1{,}800$.

**Under US GAAP (inventory):**

- Income taxes the seller has already paid on the intra-entity profit are deferred as a prepaid tax, using the seller's actual taxes.
- A deferred tax asset is not computed at the buyer's rate for intra-entity inventory profit.
- Confirm the treatment against the current codification, because the rules for non-inventory assets changed under ASU 2016-16.

### Consolidation Worksheet Workflow

1. Identify all intragroup transactions from the intercompany account reconciliations.
2. For each transaction, determine the direction (downstream, upstream, or lateral) and the selling entity.
3. Compute the unrealized profit at transfer price, using the seller's gross profit rate and the buyer's remaining holdings.
4. Compute the realization of the opening unrealized profit.
5. Prepare elimination entries for the income statement, the balance sheet, and the opening equity adjustment.
6. Attribute the deferral and the realization using the seller-based rule.
7. Compute adjusted subsidiary income, NCI, and controlling interest net income.
8. Recognize the tax effect.
9. Reconcile consolidated net income to its components as a final check.

### Common Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Computing unrealized profit on cost instead of transfer price | Wrong deferral amount | Apply the gross profit rate to ending inventory at transfer price |
| Allocating a downstream deferral to the NCI | Misstated NCI and controlling interest | Downstream is 100% to the controlling interest |
| Allocating an upstream deferral only to the parent | NCI overstated | Share by NCI percentage of the selling subsidiary |
| Eliminating only the unrealized portion of intragroup sales | Consolidated revenue and cost of goods sold overstated | Eliminate **all** intragroup sales and purchases |
| Forgetting to realize prior-year deferrals | Income misstated across periods | Reverse the opening deferral in the year of external sale |
| Not adjusting NCI for upstream realization | NCI income misstated | Include realized upstream profit in adjusted subsidiary income |
| Ignoring the tax effect | Deferred tax and income tax expense misstated | Apply the framework-specific tax treatment |
| Using the buyer's gross margin instead of the seller's | Wrong profit rate | Use the seller's margin on the intragroup sale |

### Forensic Accounting Perspective

Intragroup transactions are a recognized area of manipulation risk because they are controlled by management and not validated by an independent counterparty.

**Typical schemes**

- **Period-end loading:** shipping inventory to a related entity near the reporting date to record seller profit, then omitting or under-eliminating the unrealized portion on consolidation.
- **Transfer pricing manipulation:** setting intragroup prices to shift profit to a lower-tax jurisdiction or to a subsidiary with large NCI, to alter reported results for different stakeholders.
- **Misdirected attribution:** treating an upstream deferral as downstream (or the reverse) to shift income between controlling and non-controlling interests.
- **Understated elimination:** eliminating only the "realized" portion or using an understated margin, which inflates consolidated income and assets.
- **Unreconciled intercompany accounts:** persistent balance differences that mask unmatched intragroup sales.
- **Round-tripping:** goods or services moving through related parties to create apparent third-party revenue.

**Analytical red flags**

- Intragroup sales rising sharply near period-end.
- Intragroup gross margins that differ markedly from external margins.
- Inventory days at a buyer subsidiary that are higher than at comparable entities.
- Intercompany receivable and payable accounts that fail to reconcile.
- Differences between segment disclosures and consolidated eliminations.
- Related-party disclosures that do not match the elimination detail.

**Illustrative test**

$$\text{Expected deferral} = I_{end}^{intra} \times GPR_{seller}$$

Compare this recomputed amount with the deferral recorded in the consolidation worksheet. A material shortfall points to an under-eliminated or mis-attributed amount.

**Procedures an investigator may apply**

1. Obtain complete intercompany transaction listings from both counterparties and reconcile them.
2. Trace year-end intragroup shipments to buyer inventory counts and subsequent external sales.
3. Recompute the unrealized profit using the seller's actual margin on the transferred lots.
4. Test the direction classification and the attribution applied to each deferral.
5. Re-perform the NCI and controlling interest income calculations.
6. Compare intragroup pricing with arm's-length benchmarks and with transfer pricing documentation.
7. Review journal entries posted at or after period-end to intercompany accounts.

### Practice Problems

**Problem 1 (downstream).** P owns 75% of S. P sells goods costing 40,000 to S for 50,000, and S holds 40% of them at year-end. S's net income is 30,000. Find the unrealized profit, the NCI income, and the effect on controlling interest.

**Solution.**

- Gross profit rate: $\frac{50{,}000 - 40{,}000}{50{,}000} = 20\%$
- Ending inventory at transfer price: $40\% \times 50{,}000 = 20{,}000$
- Unrealized profit: $20{,}000 \times 20\% = 4{,}000$
- Downstream, so 100% reduces controlling interest.
- NCI income: $25\% \times 30{,}000 = 7{,}500$, unaffected by the deferral.
- Controlling interest effect: reduced by 4,000.

**Problem 2 (upstream).** Using the data from Problem 1, assume S is the seller and P is the buyer.

**Solution.**

- Unrealized profit remains 4,000.
- Adjusted S income: $30{,}000 - 4{,}000 = 26{,}000$
- NCI income: $25\% \times 26{,}000 = 6{,}500$
- Controlling share of S: $75\% \times 26{,}000 = 19{,}500$
- Controlling interest bears $75\% \times 4{,}000 = 3{,}000$ of the deferral, and the NCI bears $1{,}000$.

**Problem 3 (tax).** Using Problem 2, apply a buyer tax rate of 30% under IFRS. Find the deferred tax asset and the after-tax NCI share of the deferral.

**Solution.**

- Deferred tax asset: $4{,}000 \times 30\% = 1{,}200$
- After-tax deferral: $4{,}000 - 1{,}200 = 2{,}800$
- NCI share: $25\% \times 2{,}800 = 700$

### Conclusion

Intragroup profit must always be eliminated in full on consolidation. How the deferral is split between the controlling interest and the NCI depends on who sold the asset. A downstream sale is borne entirely by the controlling interest. An upstream or lateral sale is shared with the seller's NCI in proportion to ownership. Correct attribution requires four steps: classify the direction, compute the unrealized profit at the seller's margin, record the later realization, and apply the framework-specific tax treatment. In forensic work, the same mechanics provide a recalculation test for detecting under-eliminated profit, misdirected attribution, and manipulated intragroup pricing.

**Related Topics**

- Intragroup elimination of sales, purchases, and intercompany balances
- Intragroup transfers of depreciable and amortizable assets
- Intragroup loans, bonds, and interest elimination
- Consolidation under the equity method versus the cost method on the parent's books
- Non-controlling interest measurement (proportionate share versus fair value)
- Deferred taxes on consolidation adjustments
- Transfer pricing and related-party transaction disclosure (IAS 24 and ASC 850)
- Forensic analysis of related-party transactions and consolidation manipulation