## Changes in Ownership Without Loss of Control


### Overview

A parent can change its ownership percentage in a subsidiary without gaining or losing control. Common cases are buying more shares from the noncontrolling interest (NCI), selling some shares to outside investors while keeping control, or the subsidiary issuing or repurchasing its own shares.

Under the **economic entity view**, the consolidated statements report the group as one entity with two groups of owners: the owners of the parent and the NCI. A transaction between the group and the NCI is a transaction **between owners**. It is not an earnings event, so it is an **equity transaction**. No gain or loss reaches profit or loss, no goodwill is recognized or remeasured, and no assets or liabilities are revalued.

*Refresher on the NCI:* The NCI is the equity in a subsidiary not attributable to the parent. It is presented within consolidated equity, separately from equity attributable to the owners of the parent. At acquisition it is measured at fair value (US GAAP, and IFRS option) or at the proportionate share of identifiable net assets (IFRS option only). Under the **full goodwill method** the NCI carrying amount includes the NCI's share of goodwill.

**Key Points**

- A change in ownership that leaves control intact is an equity transaction (IFRS 10.23 and B96; ASC 810-10-45-23).
- The NCI is **adjusted to reflect its new relative interest**. The difference between that adjustment and the fair value of consideration paid or received goes **directly to equity attributable to owners of the parent**.
- No gain, loss, goodwill, or remeasurement of the subsidiary's net assets arises.
- Transaction costs of the equity transaction and related tax effects are recorded in equity, not in profit or loss.
- Accumulated OCI items, such as the cumulative translation adjustment, are re-attributed between the parent and the NCI. They are not reclassified to profit or loss.
- The new ownership percentage applies to attribution from the transaction date onward.
- Cash flows are classified as **financing** (IAS 7.42A; ASC 230).
- The contrast cases are different. Gaining control in stages produces a remeasurement through profit or loss, and losing control produces deconsolidation with a gain or loss.
- Paragraph references and wording vary by standard version and jurisdiction. Verify them against the framework currently applicable to the reporting entity.

### Standards Framework

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Principle | IFRS 10.23: ownership changes without loss of control are equity transactions | ASC 810-10-45-23: same principle |
| Adjusting the NCI and parent equity | IFRS 10 B96 | ASC 810-10-45-23 |
| Re-attribution of accumulated OCI | IFRS 10 B96 and IAS 21.48C (exchange differences re-attributed to NCI, not reclassified) | ASC 810-10-45-24 (AOCI adjusted for the change in ownership) |
| Income tax effects | IAS 12.61A: tax on items recognized in equity goes to equity | ASC 740-20-45-11(c): tax effects of transactions with shareholders go to equity |
| Transaction costs | IAS 32 equity transaction costs: deducted from equity | Charged to equity (APIC) |
| Cash flow classification | IAS 7.42A: financing | ASC 230: financing |
| Disclosure | IFRS 12.18: schedule of effects on equity attributable to owners of the parent | ASC 810-10-50-1A(d): schedule of effects on parent equity |
| Series of transactions that results in loss of control | IFRS 10 B97: assess whether to treat the arrangements as one transaction | ASC 810-10-40: loss-of-control guidance applies |

*Refresher on loss of control versus retained control:* Loss of control requires deconsolidation. The subsidiary's assets, liabilities, and NCI are derecognized, any retained interest is remeasured to fair value, and the gain or loss goes to profit or loss. The equity treatment below applies **only** while control continues.

### Types of Transactions

| Transaction | Effect on parent % | Effect on NCI % | Cash flow of the group |
| --- | --- | --- | --- |
| Parent buys shares from NCI holders | Increases | Decreases | Outflow |
| Parent sells shares to outsiders and keeps control | Decreases | Increases | Inflow |
| Subsidiary issues new shares to outsiders | Decreases (dilution) | Increases | Inflow |
| Subsidiary issues new shares to the parent only | Increases (if not pro rata) | Decreases | Internal (no group cash flow) |
| Subsidiary buys back shares from NCI holders | Increases | Decreases | Outflow |
| Subsidiary buys back shares from the parent | Decreases | Increases | Internal (no group cash flow) |
| Exercise of subsidiary-level options or convertibles | Varies | Varies | Varies |

### Decision Flow

```mermaid
flowchart TD
    A[Change in parent ownership of a subsidiary] --> B{Does the parent keep control afterward?}
    B -->|No| C[Loss of control: deconsolidate, gain or loss in profit or loss, remeasure retained interest]
    B -->|Yes, and control was already held| D[Equity transaction between owners]
    B -->|Yes, but control is newly obtained| E[Business combination achieved in stages: remeasure previous interest, recognize goodwill]
    D --> F[Compute new NCI percentage and carrying amount]
    F --> G[Adjust NCI to its new relative interest]
    G --> H[Difference vs consideration goes to parent equity]
    H --> I[Re-attribute accumulated OCI between parent and NCI]
    I --> J[Charge transaction costs and tax effects to equity]
    J --> K[Apply new percentage to attribution of income from transaction date]
    K --> L[Disclose effects on parent equity and classify cash flows as financing]
```

### Core Formulas

Let $NA$ be the subsidiary's net assets at consolidated carrying amounts, including recognized goodwill under the full goodwill method. Let $P\%$ be the parent's ownership percentage.

**NCI carrying amount (simplifying assumption of proportionate allocation)**

$$NCI = (1 - P\%) \times NA$$

[Inference: Under the full goodwill method, NCI goodwill is not always strictly proportional to ownership. The proportionate allocation is a common simplification that practice applies when no better basis exists.]

**Adjustment to parent equity**

$$\Delta E_P = F - \Delta NCI$$

- $F$ is the group's net cash flow from the transaction, after transaction costs. It is positive for receipts and negative for payments.
- $\Delta NCI$ is the change in the NCI carrying amount. It is negative when the parent acquires NCI shares.
- A negative $\Delta E_P$ reduces equity attributable to owners of the parent.

**Net assets after a subsidiary-level issuance or repurchase**

$$NA_{after} = NA_{before} + F$$

For transactions between the parent and the NCI, $NA_{after} = NA_{before}$.

**Parent purchase from NCI (shortcut)**

$$\text{NCI derecognized} = NCI_{before} \times \frac{\text{Percentage points acquired}}{NCI\%_{before}}$$

**Income attribution in a year with a mid-year change**

$$NI_{NCI} = NCI\%_{pre} \times NI_{pre} + NCI\%_{post} \times NI_{post}$$

$NI_{pre}$ and $NI_{post}$ are the subsidiary's adjusted income before and after the transaction date.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" font-family="Arial, sans-serif" font-size="12">
<title>Equity Transaction Split on Purchase of NCI Shares (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold">Equity Transaction Split on Purchase of NCI Shares (svg_diagram)</text>
<rect x="30" y="90" width="180" height="80" fill="#e8f0fe" stroke="#333" />
<text x="120" y="122" text-anchor="middle">Consideration paid</text>
<text x="120" y="142" text-anchor="middle">(cash outflow)</text>
<text x="120" y="160" text-anchor="middle">80,000</text>
<rect x="290" y="60" width="200" height="60" fill="#fce8e6" stroke="#333" />
<text x="390" y="86" text-anchor="middle">NCI carrying amount</text>
<text x="390" y="104" text-anchor="middle">derecognized: 52,500</text>
<rect x="290" y="150" width="200" height="60" fill="#fff4e5" stroke="#333" />
<text x="390" y="176" text-anchor="middle">Excess charged to parent</text>
<text x="390" y="194" text-anchor="middle">equity: 27,500</text>
<line x1="210" y1="115" x2="288" y2="95" stroke="#333" stroke-width="2" marker-end="url(#eqarr)" />
<line x1="210" y1="145" x2="288" y2="175" stroke="#333" stroke-width="2" marker-end="url(#eqarr)" />
<rect x="560" y="90" width="170" height="80" fill="#e6f4ea" stroke="#333" />
<text x="645" y="122" text-anchor="middle">No gain or loss</text>
<text x="645" y="142" text-anchor="middle">No goodwill</text>
<text x="645" y="160" text-anchor="middle">No remeasurement</text>
<line x1="490" y1="90" x2="558" y2="115" stroke="#333" stroke-width="2" marker-end="url(#eqarr)" />
<line x1="490" y1="180" x2="558" y2="148" stroke="#333" stroke-width="2" marker-end="url(#eqarr)" />
</svg>

### Worked Example 1: Parent Buys Additional Shares from the NCI

**Example**

*Facts* (amounts in currency units, CU)

- P owns 80% of S. The NCI holds 20%.
- S's net assets at consolidated carrying amounts, including recognized goodwill (full goodwill method), are 1,050,000.
- The NCI carrying amount is therefore $20\% \times 1{,}050{,}000 = 210{,}000$.
- P buys another 5% of S's shares from NCI holders for 80,000 cash. Transaction costs are ignored.

*Computation*

- NCI derecognized: $210{,}000 \times \frac{5\%}{20\%} = 52{,}500$
- Excess of consideration over NCI derecognized: $80{,}000 - 52{,}500 = 27{,}500$

*Consolidated journal entry*

| Account | Debit | Credit |
| --- | --- | --- |
| Noncontrolling interest | 52,500 |  |
| Additional paid-in capital (equity attributable to parent) | 27,500 |  |
| Cash |  | 80,000 |

*Check using the general formula*

$$\Delta E_P = -80{,}000 - (-52{,}500) = -27{,}500$$

**Output**

| Measure | Before | After |
| --- | --- | --- |
| Parent ownership | 80% | 85% |
| NCI percentage | 20% | 15% |
| NCI carrying amount | 210,000 | 157,500 ($15\% \times 1{,}050{,}000$) |
| Parent's share of S net assets | 840,000 | 892,500 |
| Goodwill recognized | Unchanged | Unchanged |
| Profit or loss effect | None | None |

*Interpretation:* The group paid 80,000 for a claim whose carrying amount was 52,500. The 27,500 premium reduces equity attributable to the parent. It is not goodwill and not an expense.

*Parent's separate-entity books:* If P uses the cost method, it records Dr Investment in S 80,000; Cr Cash 80,000. On consolidation, the worksheet eliminates the investment and recognizes the NCI and equity adjustments shown above. If P uses the equity method, its own books mirror the consolidated entry.

*Presentation of the parent-equity effect (ASC 810-10-50-1A(d) style schedule, assuming net income attributable to the parent of 150,000):*

| Item | CU |
| --- | --- |
| Net income attributable to parent | 150,000 |
| Decrease in APIC from purchase of 5% of S shares | (27,500) |
| Change from net income attributable to parent and transfers to NCI | 122,500 |

### Worked Example 2: Parent Sells Shares While Keeping Control, with AOCI Re-Attribution and Costs

**Example**

*Facts*

- P owns 90% of S. S's net assets at consolidated carrying amounts, including goodwill, are 2,000,000. The NCI carrying amount is $10\% \times 2{,}000{,}000 = 200{,}000$.
- S's functional currency differs from the group's. The cumulative translation adjustment (CTA) is a 40,000 credit in consolidated equity. It is split 36,000 in the parent's accumulated OCI and 4,000 in the NCI.
- P sells 10 percentage points of S to outside investors for 260,000 fair value. Transaction costs are 5,000. Tax effects are ignored.
- P keeps 80%, so control continues.

*Step 1: NCI after the transaction*

- Target NCI: $20\% \times 2{,}000{,}000 = 400{,}000$
- Increase in NCI: $400{,}000 - 200{,}000 = 200{,}000$

*Step 2: Re-attribute the CTA*

- Parent's CTA was 36,000 for a 90% holding. Selling 10 of those 90 percentage points moves $36{,}000 \times \frac{10}{90} = 4{,}000$ to the NCI.
- After the transaction: NCI CTA = 8,000 ($20\% \times 40{,}000$); parent CTA = 32,000.
- The 4,000 stays in OCI and is **not** reclassified to profit or loss.

*Step 3: Adjustment to parent equity*

- Net proceeds: $260{,}000 - 5{,}000 = 255{,}000$
- $\Delta E_P = 255{,}000 - 200{,}000 = +55{,}000$

*Consolidated journal entry*

| Account | Debit | Credit |
| --- | --- | --- |
| Cash (net of costs) | 255,000 |  |
| Accumulated OCI, CTA (parent) | 4,000 |  |
| Noncontrolling interest |  | 200,000 |
| Additional paid-in capital (equity attributable to parent) |  | 59,000 |

**Output**

- No gain on sale is recognized. The 55,000 net credit lands in equity attributable to the parent: +59,000 in APIC, less the 4,000 moved out of the parent's CTA.
- The NCI of 200,000 includes the 4,000 of re-attributed CTA.
- Transaction costs of 5,000 reduce the credit to equity. They are not an expense.
- If a current tax charge arose on the sale, it would be recorded in equity as well (IAS 12.61A; ASC 740-20-45-11(c)).
- Financing cash inflow: 255,000.

### Worked Example 3: Subsidiary Issues Shares to Outsiders (Dilution)

**Example**

*Facts*

- P owns 80,000 of S's 100,000 shares (80%). S's net assets at consolidated carrying amounts are 1,000,000.
- S issues 25,000 new shares to outsiders at 14 per share, raising 350,000.
- P's holding is now $\frac{80{,}000}{125{,}000} = 64\%$. P keeps control.

*Computation*

- Net assets after: $1{,}000{,}000 + 350{,}000 = 1{,}350{,}000$
- NCI before: $20\% \times 1{,}000{,}000 = 200{,}000$
- NCI after: $36\% \times 1{,}350{,}000 = 486{,}000$
- $\Delta NCI = 286{,}000$
- $\Delta E_P = 350{,}000 - 286{,}000 = +64{,}000$

*Consolidated journal entry*

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | 350,000 |  |
| Noncontrolling interest |  | 286,000 |
| Additional paid-in capital (equity attributable to parent) |  | 64,000 |

*Proof:* The parent's share of net assets rises from $80\% \times 1{,}000{,}000 = 800{,}000$ to $64\% \times 1{,}350{,}000 = 864{,}000$, an increase of 64,000.

**Output**

- The parent's percentage falls from 80% to 64%, but its share of net assets rises because the shares were issued at a price above the carrying amount per share.
- Had the shares been issued below carrying amount per share, the adjustment would be a **debit** to parent equity.
- No dilution gain is recognized in profit or loss.

### Worked Example 4: Subsidiary Repurchases Shares from the NCI

**Example**

*Facts*

- P owns 70,000 of S's 100,000 shares (70%). The NCI holds 30,000 shares. S's net assets at consolidated carrying amounts are 1,000,000.
- S repurchases 10,000 shares from NCI holders at 20 per share, paying 200,000. The shares are cancelled.
- P now holds $\frac{70{,}000}{90{,}000} = 77.78\%$.

*Computation*

- Net assets after: $1{,}000{,}000 - 200{,}000 = 800{,}000$
- NCI before: $30\% \times 1{,}000{,}000 = 300{,}000$
- NCI after: $\frac{20{,}000}{90{,}000} \times 800{,}000 = 177{,}778$
- $\Delta NCI = -122{,}222$
- $\Delta E_P = -200{,}000 - (-122{,}222) = -77{,}778$

*Consolidated journal entry*

| Account | Debit | Credit |
| --- | --- | --- |
| Noncontrolling interest | 122,222 |  |
| Additional paid-in capital (equity attributable to parent) | 77,778 |  |
| Cash |  | 200,000 |

*Proof:* The parent's share of net assets falls from $700{,}000$ to $77.78\% \times 800{,}000 = 622{,}222$, a decrease of 77,778.

### Worked Example 5: Mid-Year Change and Attribution

**Example**

*Facts*

- P owns 80% of S until 30 September and 90% afterward.
- S's adjusted income for the year is 120,000, earned evenly. Income before 30 September is 90,000 (9 months) and after is 30,000 (3 months).

*Computation*

| Period | Adjusted income | NCI % | NCI income | Parent % | Parent income |
| --- | --- | --- | --- | --- | --- |
| 1 Jan to 30 Sep | 90,000 | 20% | 18,000 | 80% | 72,000 |
| 1 Oct to 31 Dec | 30,000 | 10% | 3,000 | 90% | 27,000 |
| **Year** | **120,000** |  | **21,000** |  | **99,000** |

*Notes:*

- Time-apportioning is an approximation. If the subsidiary's actual income before and after the transaction date is available, use it.
- Consolidated profit of 120,000 (before other group items) is unchanged by the transaction. Only the split changes.
- Dividends declared before and after the date are attributed using the percentages in force at declaration.

### Goodwill and the Proportionate Method (IFRS)

**Full goodwill method**

- The NCI carrying amount includes NCI goodwill, so the NCI adjustment uses the consolidated net assets including goodwill, as in the examples above.
- Goodwill itself is never remeasured by the transaction.

**Proportionate share method (IFRS only)**

- The NCI carries no goodwill. After a parent sale or a subsidiary dilution, the NCI is adjusted to its new percentage of identifiable net assets.
- [Inference: Practice varies on whether the NCI should pick up a share of goodwill after the transaction. The common approach is to keep goodwill with the parent and record the difference in parent equity. Apply the accounting policy consistently and disclose it.]

### Options, Puts, and Other Instruments

- **Call options held by the parent** over NCI shares are considered in assessing control, and the NCI is measured on **present ownership interests** (IFRS 10 B89 and B90). Potential voting rights generally do not change the attribution unless they give present access to returns.
- **Written put options over NCI shares** are typically financial liabilities under IAS 32.23. Subsequent accounting shows diversity in practice, such as remeasurement through profit or loss versus equity. [Inference: Disclose the policy and apply it consistently.] Under US GAAP, SEC registrants usually classify redeemable NCI in temporary equity (ASC 480-10-S99-3A).
- **Subsidiary-level share-based payments and convertibles** change the NCI when exercised or converted. The same equity-transaction mechanics apply to the dilution.

### Series of Transactions and Contrast Cases

| Scenario | Control afterward | Accounting | Profit or loss effect | Goodwill effect |
| --- | --- | --- | --- | --- |
| Parent buys more from NCI | Retained | Equity transaction | None | None |
| Parent sells part and keeps control | Retained | Equity transaction | None | None |
| Subsidiary issues or repurchases shares, control retained | Retained | Equity transaction | None | None |
| Obtaining control in stages | Newly obtained | Business combination: remeasure previously held interest through profit or loss | Gain or loss on previously held interest | New goodwill recognized |
| Loss of control | Lost | Deconsolidate; remeasure retained interest | Gain or loss recognized | Goodwill derecognized |

- If several sales occur close together and are linked in substance, assess whether they are one arrangement that results in loss of control (IFRS 10 B97). If so, the first steps are not treated as equity transactions.
- A sale of shares combined with a repurchase agreement or guaranteed return may be a **financing arrangement** rather than a sale. Apply the substance-over-form analysis to the arrangement as a whole.

### Tax Effects

- Current tax on a gain from selling subsidiary shares to the NCI, or deferred tax arising on the transaction, is recognized in equity because the underlying item is an equity transaction.
- Deferred tax on outside basis differences in the subsidiary is reassessed. A change in ownership percentage can change whether the temporary difference is expected to reverse in the foreseeable future.
- Withholding taxes on distributions and transfer taxes (such as stamp duty) on the share transfer are transaction costs or taxes that follow the same equity treatment where they relate to the equity transaction. [Inference: Classification can vary by jurisdiction. Confirm the local tax treatment.]

### Presentation and Disclosure

**Statement of changes in equity**

- The NCI column shows the adjustment from the ownership change as a separate line, with the opposite entry in the parent-equity columns.

**Statement of financial position**

- NCI remains within equity, separately from equity attributable to owners of the parent.

**Statement of profit or loss and OCI**

- No gain or loss from the ownership change. Attribution of profit and OCI uses the new percentages from the transaction date.

**Statement of cash flows**

- Purchases and sales of NCI interests without loss of control are financing flows (IAS 7.42A; ASC 230).
- Transaction costs paid are financing outflows.

**Disclosures**

- A schedule showing the effects of changes in the parent's ownership interest on equity attributable to the parent (IFRS 12.18; ASC 810-10-50-1A(d)).
- The consideration paid or received and the carrying amount of NCI adjusted.
- Summarized financial information for subsidiaries with material NCI (IFRS 12.12 and B10).

### Consolidation Worksheet Workflow

1. Confirm that control is retained after the transaction, including the effect of any options, agreements, and linked transactions.
2. Identify the transaction type, the counterparties, the date, and the cash or other consideration.
3. Measure the fair value of consideration and separate out transaction costs.
4. Compute the subsidiary's net assets at consolidated carrying amounts, including goodwill under the full method.
5. Compute the new NCI percentage and the NCI carrying amount after the transaction.
6. Derive $\Delta NCI$ and the adjustment to parent equity ($\Delta E_P = F - \Delta NCI$).
7. Re-attribute accumulated OCI items (such as the CTA) between the parent and the NCI.
8. Record tax effects and transaction costs in equity.
9. Update the attribution percentages for income, OCI, and dividends from the transaction date.
10. Prepare the equity schedule, classify cash flows as financing, and complete the disclosures.
11. Reconcile: the NCI roll-forward and the proof formula must agree to the post-transaction balances.

### Common Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Recognizing a gain or loss on a sale or purchase of NCI shares | Profit misstated | Record the difference directly in parent equity |
| Recognizing goodwill on buying more shares from the NCI | Assets overstated | No goodwill arises when control is already held |
| Remeasuring the subsidiary's assets to fair value | Net assets misstated | No remeasurement without a change in control |
| Using fair value of the shares as the NCI adjustment | Wrong equity split | Adjust the NCI by its **carrying amount**, not the transaction price |
| Not re-attributing the CTA and other AOCI | OCI and NCI misallocated | Re-attribute proportionately and keep it in OCI |
| Recycling the CTA through profit or loss | Profit misstated | Reclassification applies only on loss of control or disposal of a foreign operation |
| Capitalizing or expensing transaction costs | Equity and profit misstated | Charge to equity |
| Applying the new percentage from the start of the year | Wrong income attribution | Apply it from the transaction date |
| Ignoring tax effects of the equity transaction | Equity and deferred tax misstated | Record tax in equity |
| Treating a sale with a buy-back as a sale | Financing disguised as equity | Assess the substance of the whole arrangement |
| Classifying cash flows as investing | Cash flow misclassified | Classify as financing |
| Using direct percentages in multi-tier groups | Wrong effective interest | Use effective ownership through the chain |

### Forensic Accounting Perspective

Ownership-change transactions give management room to move amounts between profit or loss and equity, and between the controlling and noncontrolling owners. A gain recognized in profit or loss is a common red flag when the transaction should have been recorded in equity.

**Typical schemes and distortions**

- **Misclassifying equity transactions as gains:** recording a premium on a sale of subsidiary shares as income instead of equity.
- **Related-party counterparties:** selling NCI shares to friendly or controlled investors at inflated prices to book a premium or raise cash.
- **Disguised financing:** sale of a minority stake combined with a buy-back, put, or guarantee that makes the arrangement a borrowing in substance.
- **Valuation inflation:** non-cash consideration, such as assets or shares of another entity, valued aggressively to support a premium.
- **Dilution timing:** a subsidiary issuing shares near period-end to shift losses to the NCI or to hit equity covenants.
- **Missing AOCI re-attribution:** leaving the CTA or hedge reserves unadjusted so that parent equity looks higher.
- **Transaction cost capitalization:** moving costs into assets instead of equity.
- **Linked-transaction splitting:** structuring a loss of control as several small sales to avoid recognizing a deconsolidation gain or loss.

**Analytical red flags**

- Large credits to APIC or "other reserves" labeled as ownership changes without supporting documents.
- Counterparties that are related parties or newly formed entities.
- Prices that differ materially from recent valuations or from comparable transactions.
- Round-number prices and transactions timed close to period-end or covenant tests.
- Cash proceeds that do not agree to bank records.
- Side letters, options, or repurchase terms attached to the share transfer.
- NCI balances that do not reconcile to ownership percentage times net assets.
- Cash flow statements that show these transactions in investing or operating activities.

**Recalculation tests**

$$\Delta E_P^{expected} = F - \left[(1 - P\%_{after}) \times NA_{after} - (1 - P\%_{before}) \times NA_{before}\right]$$



$$NCI_{after}^{expected} = (1 - P\%_{after}) \times NA_{after}$$

Compare the expected values with the recorded entries. A difference points to a wrong percentage, a wrong net asset base, a missed adjustment, or a gain recorded in profit or loss.

**Procedures an investigator may apply**

1. Obtain the share transfer agreements, board minutes, and any side letters, and read them for put, call, buy-back, and guarantee terms.
2. Identify the counterparties and test for related-party relationships.
3. Agree consideration to bank records and test the valuation of any non-cash consideration.
4. Recompute the NCI adjustment and the parent equity adjustment independently.
5. Test whether the transaction was classified correctly as an equity transaction, a financing, or a loss of control.
6. Test the re-attribution of accumulated OCI and the treatment of transaction costs and tax.
7. Review the attribution of income, OCI, and dividends from the transaction date.
8. Compare the classification of cash flows and the equity schedule with the underlying entries.
9. Review journal entries to equity and NCI accounts posted around the transaction date.

### Practice Problems

**Problem 1 (parent buys from NCI).** P owns 60% of S. The NCI (40%) has a carrying amount of 400,000, including goodwill. P buys another 10% of S for 130,000 cash. Record the transaction.

**Solution.**

- NCI derecognized: $400{,}000 \times \frac{10\%}{40\%} = 100{,}000$
- Excess: $130{,}000 - 100{,}000 = 30{,}000$, debited to parent equity.
- Entry: Dr NCI 100,000; Dr Parent equity 30,000; Cr Cash 130,000.
- After: P owns 70%. The NCI is 300,000.

**Problem 2 (parent sale, control retained).** P owns 100% of S. S's net assets at consolidated carrying amounts are 800,000. P sells 20% of S to outsiders for 250,000. Record the transaction.

**Solution.**

- NCI recognized: $20\% \times 800{,}000 = 160{,}000$
- Credit to parent equity: $250{,}000 - 160{,}000 = 90{,}000$
- Entry: Dr Cash 250,000; Cr NCI 160,000; Cr Parent equity 90,000.
- No gain on sale is recognized, because P keeps control.

**Problem 3 (subsidiary issuance).** P owns 60,000 of S's 80,000 shares (75%). S's net assets are 900,000. S issues 20,000 new shares to outsiders for 15 each. Compute the NCI adjustment and the parent equity adjustment.

**Solution.**

- Proceeds: $20{,}000 \times 15 = 300{,}000$. Net assets after: 1,200,000.
- P's new percentage: $\frac{60{,}000}{100{,}000} = 60\%$.
- NCI before: $25\% \times 900{,}000 = 225{,}000$. NCI after: $40\% \times 1{,}200{,}000 = 480{,}000$. $\Delta NCI = 255{,}000$.
- $\Delta E_P = 300{,}000 - 255{,}000 = +45{,}000$
- Proof: $60\% \times 1{,}200{,}000 - 75\% \times 900{,}000 = 720{,}000 - 675{,}000 = 45{,}000$.

**Problem 4 (mid-year attribution).** P owns 70% of S until 31 August and 85% afterward. S's adjusted income for the year is 240,000, earned evenly. Compute NCI and parent income.

**Solution.**

- Income for 8 months: 160,000. Income for 4 months: 80,000.
- NCI: $30\% \times 160{,}000 + 15\% \times 80{,}000 = 48{,}000 + 12{,}000 = 60{,}000$
- Parent: $70\% \times 160{,}000 + 85\% \times 80{,}000 = 112{,}000 + 68{,}000 = 180{,}000$
- Total: 240,000.

**Problem 5 (conceptual).** P sells 15% of S for 300,000 while keeping control. The NCI adjustment is 220,000 and transaction costs are 10,000. P's accountant records a 80,000 gain in profit or loss. Identify the errors and give the correct entry.

**Solution.**

- Errors: the transaction is an equity transaction, so no gain is recognized. The transaction costs are charged to equity, not expensed.
- Net proceeds: $300{,}000 - 10{,}000 = 290{,}000$. Parent equity credit: $290{,}000 - 220{,}000 = 70{,}000$.
- Entry: Dr Cash 290,000; Cr NCI 220,000; Cr Parent equity 70,000.

**Conclusion**

A change in ownership that leaves control intact is an equity transaction between the group's owners. The NCI is adjusted to its new relative interest at carrying amount, and the difference with the consideration goes directly to equity attributable to the parent. No gain, loss, goodwill, or remeasurement results. Accumulated OCI is re-attributed, transaction costs and taxes follow the equity treatment, new percentages apply from the transaction date, and cash flows are financing. Correct accounting depends on confirming that control continues, computing the NCI adjustment on carrying amounts, and applying the same logic to purchases, sales, and subsidiary-level issuances or repurchases. The recalculation tests expose misclassified gains, related-party pricing, and disguised financings in forensic work.

**Related Topics**

- Business combinations achieved in stages and remeasurement of previously held interests
- Loss of control, deconsolidation, and measurement of retained interests
- Noncontrolling interest measurement, attribution, and presentation
- Full goodwill versus partial goodwill and impairment allocation
- Put and call options over noncontrolling interests
- Cumulative translation adjustment and foreign operation disposals
- Income tax effects of consolidation adjustments
- Forensic analysis of related-party share transactions and equity reserve movements