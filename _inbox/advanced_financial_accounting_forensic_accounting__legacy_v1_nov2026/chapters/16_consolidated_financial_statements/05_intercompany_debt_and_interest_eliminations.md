## Intercompany Debt and Interest Eliminations


### Scope and Core Principle

Consolidated financial statements present a parent and its subsidiaries as a **single economic entity**. A group cannot owe money to itself or earn interest from itself. When one group member lends to another, the lender records a receivable and interest income, and the borrower records a payable and interest expense. From the group's viewpoint, the transaction only moves resources between pockets. Every intragroup debt balance, interest flow and related cash flow is therefore removed in consolidation.

The following terms are used throughout.

- **Intercompany (intragroup) debt**: loans, notes, bonds, trade payables and receivables, cash-pooling balances and similar obligations between group members.
- **Elimination**: a consolidation adjustment that removes both sides of an intragroup item. It is made in the consolidation worksheet, not in the legal entities' own ledgers.
- **Noncontrolling interest (NCI)**: the equity in a subsidiary not attributable to the parent. It matters here because intragroup interest changes each entity's reported profit, and therefore the profit attributed to NCI.
- **Functional currency**: the currency of the primary economic environment in which an entity operates. Intragroup loans in a currency other than an entity's functional currency create exchange differences.
- **Net investment in a foreign operation**: an item whose settlement is neither planned nor likely in the foreseeable future and which, in substance, forms part of the entity's investment in a foreign operation.

**Key Points**

- Intragroup receivables, payables, loans, accrued interest, interest income and interest expense are eliminated **in full**, whether or not the subsidiary is wholly owned.
- Eliminating intragroup interest does **not** change consolidated profit, because income and expense of equal amounts are removed. It also does **not** change the profit attributed to NCI, which is based on the subsidiary's reported profit after intragroup interest.
- Unlike unrealized profit on inventory or fixed assets, debt and interest normally generate no profit to defer. Problems arise when the two sides **disagree**, when **foreign exchange**, **withholding tax**, **capitalized interest** or **credit losses** are involved, or when debt is **bought back**, **forgiven** or **converted**.
- Exchange differences on intragroup monetary items generally **remain** in consolidated profit or loss. The exception is a loan that forms part of a net investment in a foreign operation.
- A group member buying the group's external bonds is an extinguishment at the consolidated level, so a gain or loss is recognized.
- Unreconciled intercompany loan accounts, circular loans and unexplained interest are common forensic red flags.
- Details depend on facts, the reporting framework, and the version of each standard. Verify paragraph references against the current text.

### Authoritative Basis

**IFRS**

- **IFRS 10.B86(c)** requires elimination in full of intragroup assets and liabilities, equity, income, expenses and cash flows relating to transactions between group entities.
- **IFRS 10.B87** requires uniform accounting policies. Balances only match if both parties measure them on a consistent basis.
- **IFRS 9** (including 3.3.1 and 3.3.3) governs derecognition of a financial liability and the gain or loss on extinguishment. From the consolidated perspective, a group member's purchase of the group's own debt is an extinguishment.
- **IFRS 9 impairment (expected credit losses)** applies to intragroup loans in the separate statements of the lender. The allowance has no place in the consolidated statements.
- **IAS 21.15 and 21.32** deal with monetary items that form part of a net investment. **IAS 21.45** states that exchange differences on intragroup monetary items are not eliminated and remain in profit or loss, except as the net investment rules require.
- **IAS 32.42** governs offsetting of financial assets and liabilities in a statement of financial position. Intragroup balances are eliminated rather than offset.
- **IFRIC 19** deals with extinguishing financial liabilities with equity instruments. It does not apply when the creditor is also a shareholder acting in that capacity, which covers many intragroup swaps (IFRIC 19.3).
- **IAS 23** governs capitalization of borrowing costs. At group level, capitalization is based on the group's external borrowing costs.
- **IAS 24.4** states that intragroup related-party transactions are eliminated in consolidated statements and need not be disclosed there. They remain disclosable in separate statements.

**US GAAP**

- **ASC 810-10-45-1** requires elimination of intra-entity balances and transactions, including open account balances, intra-entity security holdings, interest, and dividends.
- **ASC 405-20 and ASC 470-50** govern extinguishment of liabilities. From the consolidated perspective, a subsidiary's purchase of the parent's debt is a constructive extinguishment, and a gain or loss is recognized.
- **ASC 470-50-40-2** notes that extinguishment transactions between related parties may in substance be capital transactions. Debt forgiven by a shareholder is generally treated as a contribution to capital.
- **ASC 830-20-35-3** requires exchange differences on foreign currency transactions of a long-term investment nature between entities consolidated in the statements to be reported in other comprehensive income (OCI). Other intragroup exchange differences are reported in earnings.
- **ASC 835-30** (imputation of interest) has scope exceptions that include transactions between a parent and its subsidiaries. [Inference] Check the current text, as the exceptions are specific.
- **ASC 835-20** governs capitalization of interest. In consolidated statements it is based on the consolidated entity's external borrowing.
- **ASC 326 (CECL)** applies in a lender's separate statements. The allowance on intragroup loans is eliminated in consolidation.
- **ASC 850-10-50-1** exempts eliminated transactions from related-party disclosure in the consolidated statements.
- **Regulation S-X Rule 3A-02** applies to SEC registrants and requires elimination of intercompany items.

### Types of Intercompany Debt and Related Items

| Item | Lender or holder records | Borrower or issuer records | Consolidation treatment |
| --- | --- | --- | --- |
| Term loan or note | Loan receivable, interest income | Loan payable, interest expense | Remove both sides. |
| Accrued interest | Interest receivable | Interest payable | Remove both sides. |
| Trade balances | Trade receivable | Trade payable | Remove both sides. |
| Intragroup bonds, bought from external holders | Investment in bonds, interest income | Bonds payable, interest expense | Treat as extinguishment. Recognize gain or loss. |
| Intragroup bonds, held from issue | Investment in bonds | Bonds payable | Remove both sides. |
| Cash pooling | Receivable from or deposit with pool leader | Payable or overdraft within the pool | Remove intragroup legs. Assess external bank offsetting at group level. |
| Below-market or interest-free loan | Loan at fair value, plus an investment or contribution | Loan at fair value, plus equity contribution | Remove loan, unwinding of discount, and the contribution against the investment. |
| Convertible loan or preference shares held within the group | Asset, investment | Liability or equity | Remove both sides. Evaluate effect on ownership and NCI on conversion. |
| Guarantees | Guarantee fee income or asset | Guarantee liability or expense | Remove intragroup guarantee assets, liabilities, fees. |
| Intragroup lease liabilities | Lease receivable or asset | Lease liability, right-of-use asset | Remove both sides, plus lease income and expense. |
| Credit loss allowance on intragroup loans | Loss allowance, impairment expense | None | Remove the allowance and expense. |
| Capitalized intragroup interest | Interest income | Interest included in the cost of an asset | Remove income and the capitalized amount. Recompute group capitalization. |

### Elimination Workflow

```mermaid
flowchart TD
    A["1. List all intragroup financing arrangements and counterparties"] --> B["2. Obtain agreed balances: principal, accrued interest, rates, currency, maturity"]
    B --> C["3. Match both sides and investigate differences"]
    C --> D["4. Correct transit items, accrual basis, day-count, FX rates, recording errors in the entities' books"]
    D --> E["5. Eliminate principal and accrued interest"]
    E --> F["6. Eliminate interest income and interest expense"]
    F --> G{"Special items present?"}
    G -- "Foreign currency loans" --> H["Keep FX differences in profit or loss, or move to OCI if net investment"]
    G -- "Bonds bought from outside the group" --> I["Recognize extinguishment gain or loss"]
    G -- "Capitalized intragroup interest" --> J["Remove capitalized amount, recompute group capitalization"]
    G -- "Credit loss allowance" --> K["Remove allowance and expense"]
    G -- "Withholding tax" --> L["Keep external tax cost in consolidated tax expense"]
    G -- "Forgiveness or conversion" --> M["Assess equity effect and NCI reallocation"]
    H --> N["7. Review tax effects and NCI attribution"]
    I --> N
    J --> N
    K --> N
    L --> N
    M --> N
    N --> O["8. Validate: intercompany debt and interest accounts net to zero after elimination"]
```

The order is logical rather than strictly sequential. Consolidation systems normally run several steps together.

### Basic Elimination: Loans, Accrued Interest and Interest Flows

**Example**

Parent P lends Subsidiary S 2,000 CU at 5% a year from 1 January. During the year S pays 60 CU of interest in cash, and 40 CU remains accrued at year-end. P is also owed 150 CU by S for services. All balances agree.

$$\text{Interest for the year} = 2{,}000 \times 5\% = 100 \text{ CU}$$

**Consolidation entries (CU)**



```
(1) Loan principal
Dr Loan payable (S)                2,000
   Cr Loan receivable (P)                  2,000

(2) Accrued interest
Dr Interest payable (S)               40
   Cr Interest receivable (P)                40

(3) Interest income and expense
Dr Interest income (P)               100
   Cr Interest expense (S)                  100

(4) Trade balance
Dr Trade payable (S)                 150
   Cr Trade receivable (P)                  150
```

**Output:** Consolidated assets and liabilities each fall by 2,190 CU (2,000 + 40 + 150). Consolidated profit is unchanged because income and expense of 100 CU are removed together. The consolidated cash flow statement excludes the loan advance and the 60 CU interest paid, because both are internal transfers.

### Reconciling Differences Before Elimination

Elimination only works when both counterparties agree on the amounts. Differences are corrected in the entity records or by documented adjustments. They are never absorbed into a plug account.

**Example: Interest Accrual Mismatch**

P lent S 1,000 CU at 6% on 1 October. At 31 December:

- P accrues interest on an actual/365 basis: 1,000 × 6% × 92 ÷ 365 = 15.12 CU.
- S accrues on a 30/360 basis: 1,000 × 6% × 90 ÷ 360 = 15.00 CU.

The 0.12 CU difference is small but shows a basis mismatch. The loan agreement defines the correct basis. If it specifies actual/365, S corrects its accrual to 15.12 CU. Both sides then eliminate at the same amount.

**Typical causes of differences**

| Cause | Example | Resolution |
| --- | --- | --- |
| Cash in transit | Repayment sent on 30 December, received on 3 January | Record cash in transit at the receiver, reducing the loan. |
| Different accrual bases | Day-count or compounding differences | Align both books to the loan agreement. |
| Rate differences | Foreign currency balances translated at different rates | Retranslate both at the same group closing rate. |
| Cut-off | Invoice or interest recorded in different periods | Adjust the entity that is wrong, based on documents. |
| Recording errors | Wrong account, double posting | Correct at source. |
| Disputes or unrecorded items | One party denies the balance | Escalate and investigate. The difference may signal fictitious items. |

### Interest-Free and Below-Market Intragroup Loans

When a parent lends to a subsidiary at a below-market rate (or interest-free), the separate statements of each entity may measure the loan at fair value, with the difference treated as an investment by the parent and a capital contribution in the subsidiary. In consolidation, the loan, the discount unwinding and the contribution and investment all cancel.

**Example (IFRS framework in the separate statements)**

P lends S 1,000 CU interest-free, repayable in three years. The market rate for a similar loan is 8%.

$$\text{Fair value} = \frac{1{,}000}{(1.08)^3} = \frac{1{,}000}{1.259712} \approx 793.83 \text{ CU}$$

The difference of 206.17 CU is treated as an additional investment in S (P's books) and a capital contribution (S's books).

| Year | Opening balance | Unwinding at 8% | Closing balance |
| --- | --- | --- | --- |
| 1 | 793.83 | 63.51 | 857.34 |
| 2 | 857.34 | 68.59 | 925.93 |
| 3 | 925.93 | 74.07 | 1,000.00 |

**Initial entries in the separate statements**



```
P:  Dr Loan receivable (at fair value)     793.83
    Dr Investment in S                      206.17
       Cr Cash                                      1,000.00

S:  Dr Cash                               1,000.00
       Cr Loan payable (at fair value)              793.83
       Cr Capital contribution (equity)             206.17
```

**Consolidation entries at the end of Year 1**



```
(1) Loan balance
Dr Loan payable (S)                       857.34
   Cr Loan receivable (P)                           857.34

(2) Unwinding of discount
Dr Interest income (P)                     63.51
   Cr Interest expense (S)                           63.51

(3) Contribution against the additional investment
Dr Capital contribution (S equity)        206.17
   Cr Investment in S (P)                           206.17
```

**Output:** Nothing from the arrangement remains in the consolidated statements. Under US GAAP, the imputed interest rules in ASC 835-30 have scope exceptions for transactions between parent and subsidiary, so the loan is generally carried at face value without unwinding. [Inference] Confirm the treatment applicable to the specific arrangement.

### Intragroup Bonds Purchased from External Holders

When a group member buys the group's own bonds from outside investors, the group has effectively repaid part of its external debt. The consolidated statements recognize an extinguishment gain or loss for the difference between the liability's carrying amount and the price paid (IFRS 9.3.3.3, ASC 470-50-40-2 and ASC 405-20).

**Example**

P issued bonds at par with a carrying amount of 1,000 CU, a 5% coupon, and five years to maturity. At the start of Year 1, S buys bonds with a face value of 400 CU in the market for 380 CU. S accretes the discount straight-line (4 CU a year, a simplification for illustration; the effective interest method would apply in practice).

**Consolidation entry at the purchase date**



```
Dr Bonds payable (P)                       400
   Cr Investment in bonds (S)                       380
   Cr Gain on extinguishment                         20
```

**Year 1 income statement items in the entities' books**

- S: interest income = coupon 20 + accretion 4 = 24 CU.
- P: interest expense on the 400 CU = 20 CU.

**Consolidation entry at the end of Year 1** (S's investment is carried at 384 CU)



```
Dr Bonds payable (P)                       400
Dr Interest income (S)                      24
   Cr Investment in bonds (S)                       384
   Cr Interest expense (P)                           20
   Cr Gain on extinguishment                         20
```

**Output:** Consolidated profit for Year 1 shows a gain of 20 CU and no interest on the repurchased bonds. The aggregate of the entities' interest (24 income less 20 expense, a net of 4 CU) is removed, so total consolidated profit is 20 CU (4 − 4 + 20). In Year 2, the opening retained earnings adjustment is 16 CU (the 20 CU gain less the 4 CU of net interest already in the entities' retained earnings), and the net interest of 4 CU is again removed from profit. Cumulatively, consolidated profit shows the 20 CU gain only once, at the purchase date.

If the bonds are bought at a premium, the extinguishment is a loss, and the later entries are mirrored.

### Foreign Currency Intragroup Loans

Intragroup monetary balances in a currency that differs from an entity's functional currency create exchange differences in that entity's profit or loss. Eliminating the balance does not eliminate the exchange difference.

#### Case 1: Loan in the Borrower's Functional Currency

P's functional currency is USD. S's functional currency is EUR. P lends S EUR 1,000. P translates the receivable and records an exchange difference. S has no exchange difference, because the loan is in its own functional currency.

|  | Start | End |
| --- | --- | --- |
| EUR/USD rate | 1.10 | 1.20 |
| P's receivable (USD) | 1,100 | 1,200 |

- P records an exchange gain of 100 USD in profit or loss.
- S's liability remains EUR 1,000. When S's statements are translated into USD, the liability rises from 1,100 to 1,200. For this illustration, assume no other net assets in S, so the translation produces a loss of 100 USD in OCI (the translation reserve).

**Consolidation entries (USD)**



```
Dr Loan payable (S, translated)        1,200
   Cr Loan receivable (P)                       1,200
```

**Output:** The P&L gain of 100 USD remains in consolidated profit. The translation loss of 100 USD remains in OCI. Total equity is unaffected, but the gross presentation is not offset in profit or loss. [Inference] This split is a recognized consequence of the rules, and groups often disclose it.

#### Case 2: Loan Forming Part of the Net Investment

If settlement is neither planned nor likely in the foreseeable future, the loan forms part of the net investment in S. In the consolidated statements, the exchange difference is recognized in OCI rather than profit or loss (IAS 21.32, ASC 830-20-35-3).



```
Dr Foreign exchange gain (P&L)            100
   Cr Foreign currency translation reserve (OCI)    100
```

**Output:** The P&L gain disappears from consolidated profit and is replaced by an OCI credit that offsets the translation debit arising on S's liability. Net OCI for this item is nil. The amount is recycled to profit or loss on disposal of the foreign operation, in line with the applicable standard.

#### Case 3: Both Parties Share the Same Functional Currency Different from the Loan Currency

If P and S both use USD as functional currency and the loan is denominated in EUR, P records an exchange gain and S records an equal exchange loss, so the two offset in aggregate. Consolidation removes the balances and both exchange differences net to zero. The exception arises only if the two entities translate at different rates or record at different times.

### Withholding Tax on Intragroup Interest

Interest paid across borders is often subject to withholding tax. The borrower withholds part of the interest and remits it to the tax authority, and the lender receives the net amount.

**Example**

S pays P interest of 100 CU. Withholding tax is 10%.



```
P:  Dr Cash                                 90
    Dr Withholding tax (tax expense or recoverable)  10
       Cr Interest income                           100

S:  Dr Interest expense                    100
       Cr Cash                                       90
       Cr Tax payable to the authority               10
```

**Consolidation entry**



```
Dr Interest income (P)                     100
   Cr Interest expense (S)                          100
```

**Output:** The interest elimination is for the gross amount. The 10 CU paid to the tax authority is an external payment and stays in the consolidated statements: as income tax expense if not creditable, or as a tax asset if P can credit it against its own tax. The consolidated cash flow statement shows the 10 CU in taxes paid, and removes the 90 CU that moved between the entities.

### Interest Capitalized by the Borrower

If a subsidiary capitalizes intragroup interest into the cost of a qualifying asset (for example, a plant under construction), the lender's interest income and the borrower's capitalized amount do not match a real external cost. At the group level, borrowing costs eligible for capitalization are based on the **group's external borrowing**, not on internal charges (IAS 23, ASC 835-20).

**Example**

S capitalizes 30 CU of interest on a loan from P into a plant under construction. P records 30 CU of interest income.

- The 30 CU in S's asset behaves like unrealized profit, because it includes P's income that the group has not earned from outside parties.
- Consolidation removes the income and the capitalized amount:



```
Dr Interest income (P)                      30
   Cr Property, plant and equipment (S)             30
```

- Later depreciation on the 30 CU is reversed over the asset's useful life, as with any unrealized intragroup profit in a depreciable asset.
- The group then recomputes capitalization using its external borrowings and the qualifying expenditures. Where external interest on funds used for the asset exists, that amount is capitalized instead. [Inference] Practice differs for groups where external financing is raised centrally and lent down, so the group policy should document how capitalization is determined.

### Credit Losses on Intragroup Loans

A lender may recognize an expected credit loss (IFRS 9) or a CECL allowance (ASC 326) on an intragroup loan in its separate statements. In consolidation, the loan and the borrower's liability both disappear. The allowance and related expense have no consolidated counterpart and are removed. The borrower's financial difficulty is reflected through the borrower's own assets and results, which are already consolidated.

**Example**

P has a loan receivable of 500 CU from S, with an allowance of 30 CU. P's net receivable is 470 CU. S shows a loan payable of 500 CU.



```
Dr Loan payable (S)                        500
   Cr Loan receivable, gross (P)                    500
Dr Loan loss allowance (P)                  30
   Cr Credit loss expense (P)                        30
```

**Output:** Consolidated profit increases by 30 CU compared with the aggregate figures, because P's expense is reversed. The investment in S may still be tested for impairment in P's separate statements, but the investment is eliminated on consolidation. [Inference] If S's operations are impaired, goodwill and S's assets are tested in the consolidated statements instead.

### Forgiveness and Conversion of Intragroup Debt

#### Forgiveness by the Parent

P forgives 300 CU of its loan to wholly owned S. In separate statements, P increases its investment in S and S records a capital contribution (ASC 470-50-40-2, and the IFRS equivalent treatment of a shareholder's contribution).



```
P:  Dr Investment in S                     300
       Cr Loan receivable                           300

S:  Dr Loan payable                        300
       Cr Capital contribution (equity)             300
```

Consolidation eliminates the investment against the contribution, so there is no effect on the consolidated statements.

If S is partly owned, the effect on NCI matters. For example, if NCI holds 25% and its share is measured on S's own net assets, the contribution would raise NCI by 75 CU (25% × 300 CU) and lower the parent's equity by the same amount. The consolidated net assets are unchanged. [Inference] The recognition of that transfer between owners of the parent and NCI follows the treatment of changes that do not result in loss of control (equity transaction), so the treatment should be documented for each case.

#### Debt-for-Equity Conversion

P converts a 200 CU loan to S into new shares of S, issued at fair value. S is 80% owned by P. The assumptions are:

- S's book equity before conversion: 600 CU (including the loan liability to P). NCI is measured as a proportionate share of S's book net assets, ignoring goodwill, for simplicity.
- S's equity value (fair value, pre-money): 1,000 CU.

| Item | Before | After |
| --- | --- | --- |
| P's ownership | 80% | (800 + 200) ÷ 1,200 = 83.33% |
| NCI ownership | 20% | 16.67% |
| S's book equity | 600 | 800 |
| NCI carrying amount | 20% × 600 = 120 | 16.67% × 800 = 133.33 |

**Entry for the change in NCI**



```
Dr Equity attributable to owners of the parent     13.33
   Cr Noncontrolling interest                              13.33
```

**Output:** The 200 CU loan and the related investment are eliminated. The consolidated effect is a transfer of 13.33 CU from the parent's equity to NCI, because NCI's share of S's book equity rises more than its percentage falls. No gain or loss goes through profit or loss, since the change in ownership does not involve a loss of control (IFRS 10.B96, ASC 810-10-45-23). IFRIC 19 generally does not apply, because the creditor is also the shareholder acting in that capacity.

### Intragroup Loans and Tax

- **Deductibility.** Interest is generally deductible for the borrower and taxable for the lender, so the tax effects of the transaction already appear in the entities' tax expense. The elimination of income and expense does not require a deferred tax adjustment in the ordinary case.
- **Interest limitation rules.** Thin capitalization, earnings-stripping or interest-limitation rules may disallow part of the borrower's deduction, while the lender remains taxable. The group then bears real tax cost, and deferred tax assets may arise on carryforwards. [Inference] Rules vary by jurisdiction.
- **Transfer pricing.** Interest rates must generally be arm's length. Tax authorities may adjust the interest, creating uncertain tax positions (IFRIC 23, ASC 740-10) and potential double taxation.
- **Withholding tax.** See the dedicated section above.
- **Capitalized interest and asset transfers.** These can create temporary differences that follow the rules for intragroup profit in assets.

### Cash Pooling and Cash Flows

- **Physical cash pooling.** Cash from participating entities is swept to a pool account. Each entity has an intragroup receivable from or payable to the pool leader. Those are eliminated in consolidation. The external bank account balance, if any, remains.
- **Notional pooling.** The bank offsets balances for interest purposes. Offsetting in the group's statement of financial position depends on legal right and intent to settle net (IAS 32.42, ASC 210-20). [Inference] Review the bank agreement.
- **Cash flow statement.** Intragroup loan advances, repayments, interest and dividends are removed from the consolidated cash flow statement. Only flows with external parties remain. Interest paid and received on external debt is presented consistently with the group's accounting policy.

### Segment Reporting and Disclosure

- Intersegment interest income and expense are eliminated in total consolidated figures. Segment disclosures show intersegment amounts and reconcile segment totals to consolidated amounts (IFRS 8.23, ASC 280-10-50-22).
- Intragroup related-party transactions are not disclosed in consolidated statements (IAS 24.4, ASC 850-10-50-1), but they are disclosed in the separate statements of the entities concerned.
- Where debt is converted, forgiven or bought back, disclosures about changes in ownership and equity transactions apply (IFRS 12.18 and ASC 810-10-50-1A). [Inference] Check the current disclosure requirements.

### Comprehensive Worked Example

#### Facts

Parent P owns 100% of Subsidiary S1 and 75% of Subsidiary S2. The tax rate is 25%. There are no opening intragroup balances.

| Item | Detail (CU) |
| --- | --- |
| P loan to S2 | 1,000 at 6% for the full year. Interest is 60, of which 45 was paid and 15 is accrued. |
| S1 loan to S2 | 300 at 4% for the full year. Interest of 12 was paid in full. |
| Trade balance | S2 owes P 80. |
| S2 pre-interest, pre-tax profit | 400 |
| P's other profit before tax (excluding interest from S2) | 500 |
| S1's profit before tax (excluding interest from S2) | 200 |

For simplicity, assume tax is charged at 25% on each entity's pre-tax profit, and no withholding tax or interest limitation applies.

#### Elimination Entries



```
(1) P loan to S2
Dr Loan payable (S2)                     1,000
   Cr Loan receivable (P)                         1,000

(2) S1 loan to S2
Dr Loan payable (S2)                       300
   Cr Loan receivable (S1)                          300

(3) Accrued interest (P)
Dr Interest payable (S2)                    15
   Cr Interest receivable (P)                        15

(4) Interest income and expense (60 + 12)
Dr Interest income (P)                      60
Dr Interest income (S1)                     12
   Cr Interest expense (S2)                          72

(5) Trade balance
Dr Trade payable (S2)                       80
   Cr Trade receivable (P)                           80
```

#### Profit by Entity (CU)

|  | P | S1 | S2 |
| --- | --- | --- | --- |
| Profit before interest and tax | 500 | 200 | 400 |
| Intragroup interest income / (expense) | 60 | 12 | (72) |
| Profit before tax | 560 | 212 | 328 |
| Tax at 25% | (140) | (53) | (82) |
| **Profit after tax** | **420** | **159** | **246** |

#### Consolidated Result and Attribution

| Item | CU |
| --- | --- |
| Aggregate profit after tax (420 + 159 + 246) | 825 |
| Elimination of interest income (72) and expense (72) | 0 net |
| **Consolidated profit** | **825** |
| NCI share of S2 (25% × 246) | 61.50 |
| Owners of the parent | 763.50 |

**Check on the NCI figure.** The NCI share is based on S2's profit **after** the intragroup interest expense of 72 CU. The elimination of interest does not adjust it, because the interest is a real transfer of profit from S2's shareholders (75% P, 25% NCI) to the lenders (P and S1, wholly owned). The interest paid by S2 reduces NCI's share of S2's earnings by 25% × 72 × (1 − 25% tax) = 13.50 CU and increases the earnings attributable to the parent's owners by the same amount. This is a real economic effect of the group's financing structure, and a reason why intragroup interest should be set at arm's length and monitored for fairness to minority holders.

**Output:** Consolidated assets and liabilities each fall by 1,395 CU (1,000 + 300 + 15 + 80). Consolidated profit of 825 CU equals the aggregate of the entities' profits, because interest is both income and expense inside the group. The NCI attribution of 61.50 CU reflects S2's profit after intragroup interest.

### Comparison of IFRS and US GAAP

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Core elimination | In full (IFRS 10.B86(c)) | In full (ASC 810-10-45-1) |
| Group member buying group debt externally | Extinguishment. Gain or loss in profit or loss (IFRS 9.3.3.3). | Extinguishment. Gain or loss in earnings (ASC 470-50, ASC 405-20) |
| Exchange differences on intragroup monetary items | Remain in profit or loss (IAS 21.45), except net investment items in OCI (IAS 21.32) | Remain in earnings, except items of a long-term investment nature in OCI (ASC 830-20-35-3) |
| Below-market intragroup loans | Separate statements may measure at fair value and treat the difference as investment or contribution | Imputed interest rules have scope exceptions for parent–subsidiary transactions (ASC 835-30) |
| Debt-for-equity swap with a shareholder creditor | IFRIC 19 generally not applicable. Equity transaction on NCI effects. | Forgiveness and swaps with shareholders are generally capital transactions (ASC 470-50-40-2). Equity transaction on NCI effects. |
| Capitalized borrowing costs | Group external borrowing costs (IAS 23) | Consolidated external interest (ASC 835-20) |
| Credit losses on intragroup loans | Eliminated in consolidation | Eliminated in consolidation |
| Disclosure of eliminated related-party items | Not disclosed in consolidated statements (IAS 24.4) | Not required in consolidated statements (ASC 850-10-50-1) |

### Forensic Accounting Perspective

Intercompany loan accounts are meant to disappear in consolidation, which makes them a convenient place to hide misstatement, misappropriation or manipulation of results.

**Common patterns**

- **Unreconciled intercompany loan accounts.** Differences are parked in suspense or "other" accounts for long periods without documentation.
- **Fictitious intercompany balances.** Receivables or loans are recorded to inflate assets or hide cash shortfalls, then netted against matching payables that do not exist at the counterparty.
- **Loans to unconsolidated affiliates described as intragroup.** Funds are moved to entities outside the consolidation perimeter, including related parties or insiders, but labeled as group loans to avoid scrutiny.
- **Circular financing.** Money moves in a loop through several group entities and outside parties, so that cash or revenue appears without economic substance.
- **Off-market interest and fees.** Interest rates or guarantee fees set above or below arm's length shift profit between jurisdictions, creditors or minority shareholders. In partly owned subsidiaries, excessive interest to the parent transfers value away from NCI.
- **Intragroup loans used to window-dress.** Cash is lent into an entity just before year-end to inflate cash balances or to meet covenants, and withdrawn after the reporting date.
- **Capitalized intragroup interest.** Interest charged between entities is capitalized to move expense to the balance sheet and is not removed at group level.
- **Exchange gain and loss manipulation.** Currency of denomination or timing of settlement is chosen to produce gains in profit or loss, or the net investment designation is applied inconsistently.
- **Forgiveness and swaps with side effects.** Debt forgiveness or conversion is timed to improve ratios, trigger gains, or shift value between the parent's owners and NCI.
- **Unrecorded intragroup guarantees or comfort letters** that conceal contingent liabilities.

**Procedures**

1. Obtain a complete list of intragroup financing arrangements, with signed agreements, board approvals, rates, currencies, maturities and security. Test completeness against bank confirmations and legal entity registers.
2. Obtain counterparty confirmations and match lender and borrower ledgers for principal and accrued interest. Investigate aged or recurring differences, suspense balances and repeated write-offs.
3. Recompute interest from the loan agreement (rate, day-count, compounding, fees) for each period, and compare with amounts booked by both parties.
4. Trace loan advances and repayments to bank statements. Identify any movement to parties outside the consolidation perimeter, and test whether the counterparty is in fact a group member.
5. Compare interest rates and fees with external benchmarks and transfer pricing studies. Assess the effect on NCI and on tax in each jurisdiction.
6. Test foreign currency items: the denomination currency, rates used, exchange differences, and the documentation behind any net investment designation.
7. Examine manual and top-side journal entries, particularly those posted to elimination, intercompany or suspense accounts near period-end, those with round amounts, and those with weak support (consistent with ISA 240 and PCAOB AS 2401).
8. Review year-end intragroup funding, especially large movements just before and after the reporting date.
9. Evaluate credit loss allowances on intragroup loans, capitalized interest, and the consolidated treatment of withholding tax.
10. Assess related-party procedures and disclosures in the separate statements (ISA 550, PCAOB AS 2410), and consider component auditor instructions (ISA 600, PCAOB AS 2101).

### Controls and Documentation Checklist

- A group treasury policy covering intragroup lending, pricing, currency, documentation and approval
- Standard loan agreements and a central register of all intragroup financing
- Monthly balance confirmation and reconciliation of principal and interest between counterparties, with sign-off by both parties
- Defined thresholds and escalation for unresolved differences
- Documented rate and day-count conventions, and an arm's-length pricing study
- Schedule of foreign currency intragroup loans, with the net investment designation and its documentation
- Schedule of capitalized intragroup interest and recomputation of group capitalization
- Withholding tax tracking and recoverability assessment
- Elimination journal library with preparer and independent reviewer sign-off
- Validation reports showing that intercompany debt and interest accounts net to zero after elimination
- Evidence supporting internal control over financial reporting for the consolidation process

### Common Pitfalls

- Eliminating principal but not accrued interest, or the reverse
- Plugging unexplained differences to suspense accounts instead of resolving them
- Eliminating exchange differences on intragroup loans that belong in profit or loss, or failing to move them to OCI when the loan forms part of a net investment
- Using different exchange rates for the two sides of a foreign currency loan
- Forgetting that intragroup interest changes the profit attributable to NCI, and adjusting NCI as if it were unrealized profit
- Ignoring the extinguishment gain or loss when a group member buys the group's debt from outside investors
- Leaving capitalized intragroup interest in the cost of an asset
- Failing to eliminate credit loss allowances on intragroup loans
- Treating withholding tax on intragroup interest as eliminated when it is an external cost
- Overlooking the NCI effect of debt forgiveness or conversion
- Treating loans to associates, joint ventures or other non-consolidated entities as intragroup items

### Recent Developments

- **IFRS 18 *Presentation and Disclosure in Financial Statements*** replaces IAS 1 for annual periods beginning on or after 1 January 2027. It changes the structure of the income statement, including categories for operating, investing and financing items, which may affect where interest and exchange differences appear. [Unverified] Confirm the current effective date and any amendments.
- The core elimination requirements for intragroup balances and transactions have been stable for many years. [Unverified] Standard-setters may have active projects touching consolidation, financial instruments or foreign currency, so check current IASB and FASB work plans.
- Automated intercompany matching and elimination tools are increasingly used in finance systems. [Speculation] The extent of adoption and the effect on error rates varies widely by organization.

**Conclusion**

Intercompany debt and interest eliminations remove both sides of every internal financing arrangement so that the consolidated statements reflect only dealings with outside parties. The mechanics are simple when the two sides agree. Complexity arises from mismatched records, foreign currency, withholding tax, capitalized interest, credit loss allowances, bond repurchases, forgiveness and conversions, and from the effects on NCI and tax. Reliable results depend on reconciled records, agreed pricing and documented policies. Forensic review concentrates on unexplained differences, circular or off-perimeter financing, off-market terms, and manual entries to elimination accounts.

**Related Topics**

- Elimination of intercompany balances and transactions
- Intercompany inventory and fixed asset transfers
- Consolidation procedures and uniform accounting policies
- Noncontrolling interests: measurement, attribution and changes in ownership
- Foreign currency translation and net investment hedging (IAS 21, ASC 830)
- Derecognition and extinguishment of financial liabilities (IFRS 9, ASC 405-20, ASC 470-50)
- Capitalization of borrowing costs (IAS 23, ASC 835-20)
- Expected credit losses and CECL on intragroup loans (IFRS 9, ASC 326)
- Transfer pricing, thin capitalization and interest limitation rules
- Related party disclosures (IAS 24, ASC 850)
- Consolidated statement of cash flows and cash pooling
- Journal entry testing and fraud detection in the financial close (ISA 240, PCAOB AS 2401)