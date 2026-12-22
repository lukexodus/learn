## Reorganization Accounting and Fresh Start Reporting under ASC 852


### Overview and Scope

ASC 852 (Reorganizations) governs how an entity reports its financial position and results while it is in Chapter 11 of the U.S. Bankruptcy Code, and whether it adopts a new accounting basis when it emerges. It has two connected regimes:

1. **Reorganization accounting** applies from the petition date until emergence. The entity remains on its historical cost basis but reports prepetition claims, reorganization costs, and interest differently so that users can see the effect of the proceeding.
2. **Fresh start reporting** applies on emergence only if two criteria are met. The emerging entity then restates its assets and liabilities to values derived from the plan's *reorganization value*, eliminates predecessor equity, and begins a new reporting entity (the Successor).

This reference covers presentation, measurement, a full fresh-start worked example with journal entries, a Python reperformance model, comparison with alternatives (quasi-reorganization, troubled debt restructuring, liquidation basis, IFRS), and forensic analysis of the high-judgment inputs.

### Core Terminology

| Term | Definition |
| --- | --- |
| Debtor-in-possession (DIP) | A Chapter 11 debtor that continues to operate its business under court supervision |
| Petition date | The date the voluntary (or involuntary) petition is filed. Reorganization accounting begins here |
| Liabilities subject to compromise (LSTC) | Prepetition liabilities that may be settled at amounts different from their recorded amounts through the plan |
| Liabilities not subject to compromise | Postpetition liabilities, fully secured prepetition claims, and other amounts expected to be paid in full |
| Allowed claim | A claim the court has accepted (or is expected to accept) in a specific amount |
| Reorganization items | Revenues, expenses, gains, losses, and provisions resulting directly from the reorganization, reported separately from operations |
| Reorganization value | The value attributed to the reconstituted entity's assets, approximating what a willing buyer would pay for those assets immediately after restructuring |
| Plan equity value | Value of the emerging entity's equity implied by the plan. Equals reorganization value less the emerging entity's liabilities |
| Predecessor / Successor | The entity before and after the fresh-start date. Financial statements for the two periods are separated by a visible dividing line and are not comparable |
| Exit financing | New debt or equity issued at or near emergence, often funding cash distributions under the plan |
| Cancellation of debt (COD) income | Tax income from debt discharged for less than its adjusted issue price. Generally excluded in bankruptcy in exchange for attribute reduction (IRC §108) |
| Quasi-reorganization | A non-bankruptcy equity restatement under ASC 852-20 that eliminates a deficit without a legal reorganization |

### Authoritative Guidance Map

**US GAAP**

- **ASC 852-10:** Reorganization accounting and fresh start reporting. Scope is Chapter 11 and similar reorganizations under the Bankruptcy Code.
- **ASC 805 (Business Combinations):** Fresh start allocates reorganization value using acquisition-method principles. Under the acquisition method, identifiable assets and liabilities are measured at fair value and any excess of the consideration-equivalent over net identifiable assets is goodwill.
- **ASC 820 (Fair Value Measurement), ASC 350 (Goodwill and Intangibles), ASC 360 (Property, Plant, and Equipment), ASC 740 (Income Taxes), ASC 842 (Leases), ASC 715 (Retirement Benefits):** Applied to individual elements, including the standard measurement exceptions carried over from ASC 805.
- **ASC 205-40 (Going Concern) and ASC 205-30 (Liquidation Basis):** Going concern evaluation. Liquidation basis applies if liquidation is imminent.
- **ASC 470-50 and 470-60 (Debt):** Extinguishment, modification, and troubled debt restructuring for out-of-court restructurings and for reorganizations that do not qualify for fresh start.
- **ASC 230 (Cash Flows), ASC 260 (EPS), ASC 450 (Contingencies):** Presentation and preconfirmation contingencies.
- **ASC 852-20 (Quasi-Reorganizations):** Non-bankruptcy comparison point.
- **SEC:** Form 8-K Item 1.03 (Bankruptcy or Receivership) and Regulation S-X presentation for registrants.

**IFRS**

IFRS has no counterpart to fresh start reporting or to a standalone reorganization standard. Entities continue on historical cost. IFRIC 19 governs debt-for-equity swaps: equity instruments issued are measured at fair value, and the difference from the extinguished liability is recognized in profit or loss. Going concern assessment falls under IAS 1.

**Legal framework that drives the accounting (U.S. Bankruptcy Code)**

| Provision | Relevance |
| --- | --- |
| §362 | Automatic stay halts collection and enforcement, which supports the interest cut-off judgment |
| §365 | Assumption or rejection of executory contracts and leases, creating rejection damages claims |
| §502 | Allowance of claims. §502(b)(6) caps landlord rejection claims at the greater of one year's rent or 15% (not exceeding three years) of the remaining term |
| §503(b)(9) | Administrative priority for goods received within 20 days before the petition |
| §507 | Priority of claims |
| §1129 | Plan confirmation requirements, including the best-interests test and absolute priority rule |
| §1141 | Effect of confirmation and discharge |
| §547, §548, §544(b) | Preference and fraudulent transfer avoidance, relevant to forensic review |

**Verification note:** Codification paragraph numbers should be confirmed against the current FASB Codification before citation in a work product.

### Chapter 11 Timeline and Accounting Phases

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 280" width="900" height="280" role="img" aria-label="Chapter 11 accounting timeline">
<title>Chapter 11 Accounting Timeline (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Chapter 11 Accounting Timeline (svg_diagram)</text>
<rect x="30" y="60" width="190" height="60" fill="#8c8c8c" />
<rect x="220" y="60" width="300" height="60" fill="#4e79a7" />
<rect x="520" y="60" width="150" height="60" fill="#f28e2b" />
<rect x="670" y="60" width="200" height="60" fill="#59a14f" />
<text x="125" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Prepetition</text>
<text x="125" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Historical-cost GAAP</text>
<text x="370" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">In Chapter 11</text>
<text x="370" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Reorganization accounting</text>
<text x="595" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">Confirmed, awaiting</text>
<text x="595" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">effective date</text>
<text x="770" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Successor</text>
<text x="770" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">New basis if fresh start</text>
<line x1="220" y1="120" x2="220" y2="150" stroke="#222222" stroke-width="1.5" />
<line x1="520" y1="120" x2="520" y2="150" stroke="#222222" stroke-width="1.5" />
<line x1="670" y1="120" x2="670" y2="150" stroke="#222222" stroke-width="1.5" />
<text x="220" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Petition date</text>
<text x="520" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Plan confirmed</text>
<text x="670" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Effective date</text>
<text x="30" y="205" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Petition date: reorganization accounting starts; LSTC reclassified; interest cut-off assessed</text>
<text x="30" y="227" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Confirmation: plan binds creditors; fresh-start criteria evaluated; reorganization value measured</text>
<text x="30" y="249" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Effective date: fresh start adopted if both criteria met; Predecessor and Successor periods separated</text>
</svg>

### Reorganization Accounting During Chapter 11

#### Applicability and Going Concern

Reorganization accounting begins on the petition date and continues until the plan becomes effective. Financial statements continue on a going concern basis unless liquidation becomes imminent, in which case ASC 205-30 liquidation basis applies. Management must still evaluate substantial doubt under ASC 205-40. A Chapter 11 filing is itself a strong indicator, and the evaluation typically turns on the likelihood of plan confirmation.

#### Balance Sheet Presentation

- **LSTC** is reported as a single, separately captioned line (or presented in the notes by component) apart from liabilities not subject to compromise and from postpetition liabilities.
- **Postpetition liabilities** (trade payables incurred after filing, DIP financing, accrued postpetition professional fees) are classified by normal current and noncurrent criteria.
- **Fully secured prepetition claims** expected to be paid in full are not subject to compromise. Undersecured claims are bifurcated: the secured portion remains outside LSTC and the unsecured portion is within it [Inference: bifurcation approach varies in practice depending on collateral valuation].
- **Stockholders' equity** continues to be presented unchanged until emergence.

#### Measurement of LSTC

LSTC is recorded at the **expected amount of the allowed claim**, even if it is expected to be settled for less. Discounts, premiums, and debt issuance costs on prepetition debt are adjusted so the net carrying amount equals the expected allowed claim. The adjustment is a reorganization item.

**Example**

At the petition date, senior notes have principal of $580 million, prepetition accrued interest of $20 million, and unamortized debt issuance costs of $8 million. The expected allowed claim is $600 million (principal plus prepetition interest). A leased location with an ROU asset of $28 million and a lease liability of $38 million is rejected, and the expected rejection claim is $50 million. Professional fees of $15 million accrue during the quarter.

| Event | Account | Debit | Credit |
| --- | --- | --- | --- |
| Adjust debt to expected allowed claim | Reorganization items, net (write-off of issuance costs) | $8 |  |
|  | Unamortized debt issuance costs |  | $8 |
| Reclassify prepetition debt | Senior notes | $580 |  |
|  | Accrued interest | $20 |  |
|  | Liabilities subject to compromise: senior notes |  | $600 |
| Lease rejection | Lease liability | $38 |  |
|  | Reorganization items, net (lease rejection) | $40 |  |
|  | Right-of-use asset |  | $28 |
|  | Liabilities subject to compromise: rejection claims |  | $50 |
| Postpetition professional fees | Reorganization items, net (professional fees) | $15 |  |
|  | Accrued professional fees (not subject to compromise) |  | $15 |

*Amounts in USD millions.*

**Key Points**

- The senior notes line no longer appears in debt. It sits in LSTC at the claim amount, so the claim may exceed or fall short of earlier carrying value.
- Contractual interest on the notes is not accrued (see the interest section below), but its amount is disclosed.
- Claim estimates must be updated as claims are filed, disputed, and allowed. Changes flow through reorganization items.

#### Income Statement: Reorganization Items

Revenues, expenses (including professional fees), realized gains and losses, and provisions for losses that result from the reorganization are reported **separately as reorganization items**, within continuing operations and before income taxes, outside the operating results of the ongoing business.

| Typically a reorganization item | Typically *not* a reorganization item |
| --- | --- |
| Legal, financial advisory, and committee professional fees directly related to the case | Ordinary legal fees for ongoing business operations |
| Adjustments to expected allowed claims (write-off of discounts, premiums, issuance costs) | Normal interest on postpetition debt that will be paid |
| Gains or losses on rejection or settlement of contracts and leases | Ordinary operating impairments unrelated to the proceeding [Inference: judgment required] |
| DIP and exit financing fees expensed (practice varies on capitalization) | Routine restructuring of business operations not caused by the case |
| Interest income earned on cash accumulated because of the proceeding | Interest on cash used in normal treasury operations |
| U.S. Trustee fees |  |
| Gain on settlement of LSTC and fresh-start adjustments (in the final Predecessor period) |  |
| Retention and key-employee programs directly resulting from the case (practice varies) |  |

#### Interest Expense

Interest expense on prepetition debt is reported only to the extent it will be paid during the proceeding or is probable to be an allowed priority, secured, or unsecured claim. When contractual interest is not accrued, disclose the amount not recorded.

For the senior notes above, with a coupon of 8% on $580 million of principal and 9 months in Chapter 11:

$$\text{Interest not accrued} = 580 \times 0.08 \times \frac{9}{12} = \$34.8 \text{ million}$$

#### Cash Flows

Reorganization-related cash receipts and payments are disclosed separately. Practice generally presents professional fees paid and interest received on case-related cash within operating activities, and DIP proceeds, repayments, and exit financing within financing activities. Classification should follow ASC 230 and the separate-disclosure requirement of ASC 852-10-45 [Inference: confirm presentation against current guidance for the specific fact pattern].

#### Assets, DIP Financing, and Executory Contracts

- **Assets** remain at historical cost. Impairment of long-lived assets and goodwill is tested under ASC 360 and ASC 350, and the filing is often an impairment trigger.
- **DIP financing** is postpetition debt, usually with super-priority and adequate-protection features. A "roll-up" that converts prepetition lender claims into DIP loans requires judgment on whether it is a modification or extinguishment of the prepetition debt.
- **Executory contracts and leases** that are rejected generate claims recorded in LSTC. Contracts that are assumed must be cured, and cure costs become liabilities at the time of assumption.
- **Preconfirmation contingencies** are accounted for under ASC 450 using the best estimate of the amount ultimately allowed.

#### Debtor-in-Possession Financial Statements and Consolidation

When a parent consolidates both debtor and non-debtor subsidiaries, consolidated statements remain primary. Condensed combined financial statements of the entities in reorganization are disclosed in the notes, with investments in non-filing subsidiaries presented on an equity or cost basis. This lets users distinguish the legal entities exposed to the proceeding.

#### Required Disclosures During the Case

- Description of the proceeding, its status, and the expected plan outline
- Components of LSTC, and reorganization items by nature
- Contractual interest not accrued
- Going concern evaluation and any substantial doubt conclusion
- Condensed combined statements of the debtor entities
- Terms of DIP financing and adequate protection

### Fresh Start Reporting

#### Decision Flow

```mermaid
flowchart TD
    A["Plan confirmed or conditions precedent satisfied"] --> B{"Reorganization value less than postpetition liabilities plus allowed claims?"}
    B -- "No" --> N["Fresh start not permitted: continue historical basis"]
    B -- "Yes" --> C{"Existing voting holders receive less than 50% of new voting shares?"}
    C -- "No" --> N
    C -- "Yes" --> F["Adopt fresh start"]
    F --> G["Determine reorganization value"]
    G --> H["Allocate to assets at fair value; excess to goodwill"]
    H --> I["Record gain on settlement of LSTC and fresh-start adjustments in Predecessor period"]
    I --> J["Eliminate predecessor equity; begin Successor period"]
```

#### Criteria

Both conditions must be met (ASC 852-10-45-19):

1. The **reorganization value** of the emerging entity's assets immediately before confirmation is **less than** the total of postpetition liabilities and allowed claims. This means the entity is insolvent on a reorganization-value basis.
2. Holders of existing voting shares immediately before confirmation receive **less than 50%** of the voting shares of the emerging entity. This means there is a change in control.

Failing either test means no fresh start. The entity continues on its historical basis.

#### Adoption Date

Fresh start is adopted as of the confirmation date or, if later, the date on which all material conditions precedent to the plan becoming binding are satisfied (the effective or emergence date). Practice allows a convenience date, such as the nearest month-end, if applying it rather than the actual effective date has no material effect.

#### Determining Reorganization Value

Reorganization value is the value of the reconstituted entity's assets, plus the expected net realizable value of assets disposed of before reconstitution. It is usually derived from the valuation underlying the plan (often presented in the disclosure statement as a range) using:

- Discounted cash flows from plan projections
- Guideline public company multiples
- Precedent transactions

Relationships:

$$RV = EV_{operating} + A_{non\text{-}operating}$$



$$E_{plan} = RV - L_{post}$$

where $A_{non\text{-}operating}$ includes excess cash and other non-operating assets, $L_{post}$ is the emerging entity's liabilities (new debt, reinstated and assumed liabilities), and $E_{plan}$ is the plan equity value.

#### Allocation and Measurement

Reorganization value is allocated to assets using acquisition-method principles. Assets are measured at fair value (ASC 820), with the standard ASC 805 exceptions: deferred taxes under ASC 740, employee benefit obligations under ASC 715, and leases under ASC 842.

$$GW = RV - \sum_{k} FV_k$$

where $FV_k$ is the fair value of each identifiable asset and $GW$ is goodwill (the portion of reorganization value not attributable to identifiable assets). Goodwill is then assigned to reporting units under ASC 350.

Liabilities other than deferred taxes are measured at the present value of amounts to be paid, at appropriate current rates, consistent with fair-value measurement of assumed liabilities. If identifiable net assets at fair value would exceed reorganization value, which is uncommon, confirm the required treatment against the current Codification before concluding. Practice has not followed a bargain-purchase gain model in every case [Inference].

#### Settlement of Liabilities Subject to Compromise

$$G_{LSTC} = LSTC - \left(Cash + FV_{new\ equity} + FV_{new\ debt} + FV_{other}\right)$$

The gain is a reorganization item in the Predecessor period. Equity issued to creditors is measured at the plan equity value or fair value of the new equity.

#### Equity Reset and Presentation

- Predecessor equity, including accumulated deficit and accumulated other comprehensive income, is eliminated.
- Successor equity starts at plan equity value, with retained earnings at zero.
- The Predecessor's final period includes the gain on settlement of LSTC and net fresh-start adjustments as reorganization items.
- Statements are presented with Predecessor and Successor periods separated by a distinct line, and the notes state that results are not comparable. The Successor's EPS history restarts.
- Comparative balance sheet columns often present: Predecessor pre-emergence, reorganization adjustments, fresh-start adjustments, and Successor.

A simplified identity holds when predecessor equity is wholly eliminated, no taxes or other equity instruments are involved, and successor equity is booked separately:

$$G_{LSTC} + FSA = -E_{pre}$$

where $FSA$ is the net fresh-start adjustment and $E_{pre}$ is the Predecessor equity (deficit) before emergence.

#### When Fresh Start Is Not Met

The entity continues on its historical cost basis. Debt discharge gains are recognized under the guidance for extinguishment and restructuring (ASC 470-50 and 470-60) and reported as reorganization items. Equity issued to creditors is measured at fair value. Tax attribute reductions (below) still occur. Predecessor equity is not reset, and no Successor period arises.

#### Tax Considerations

- COD income is generally excluded from taxable income in bankruptcy (IRC §108(a)(1)(A)) in exchange for reducing tax attributes in order: net operating losses, general business credits, minimum tax credits, capital loss carryovers, asset basis, passive activity losses and credits, and foreign tax credits (§108(b)). A §108(b)(5) election can apply the reduction to depreciable basis first.
- Ownership change limits under IRC §382 may restrict post-emergence use of remaining NOLs, subject to special bankruptcy rules in §382(l)(5) and (l)(6).
- Deferred taxes at emergence are measured under ASC 740 on the new book and tax basis differences. A valuation allowance assessment is part of the fresh-start balance sheet. The worked example below ignores taxes for clarity.

#### Post-Emergence Accounting Consequences

- Inventory step-ups flow through cost of sales as the inventory turns.
- PP&E write-downs reduce future depreciation, which raises reported margins relative to Predecessor results.
- Identified intangibles are amortized over their useful lives, and goodwill is tested under ASC 350.
- Contract liability measurement at fresh start (for example under ASC 606 principles, as amended by ASU 2021-08 for business combinations) may be applied in fresh start; practice varies [Inference].

### Worked Example: Fresh Start Balance Sheet

**Example**

Facts (USD millions). The entity has filed Chapter 11. At the effective date, immediately before emergence:

- **Assets:** cash $40, accounts receivable $120, inventory $150, PP&E net $400, intangibles net $30, other assets $60. Total $800.
- **Liabilities not subject to compromise:** DIP loan $100, accrued professional fees and administrative claims $60, postpetition payables and accruals $110. Total $270.
- **LSTC:** senior notes $600, unsecured trade claims $150, lease rejection claims $50. Total $800.
- **Equity (deficit):** common stock and APIC $250, accumulated deficit ($520). Net ($270).

Plan terms:

1. The DIP loan is repaid in cash from proceeds of a new $260 exit term loan issued at par.
2. Administrative claims of $60 are paid in cash.
3. Noteholders receive 95% of new common stock. Trade and lease rejection claimants receive $40 in cash and 5% of new common stock.
4. Plan equity value is $500. Old equity receives nothing.

Valuation results: operating enterprise value of $770 plus $100 of post-emergence cash gives reorganization value of $870. Fair values of identifiable assets: receivables $115, inventory $160, PP&E $300, intangibles $90, other assets $55.

**Step 1: Test the criteria**

- Test 1: Postpetition liabilities ($100 + $60 + $110 = $270) plus allowed claims ($800) = $1,070. Reorganization value of $870 is less than $1,070. Met.
- Test 2: Old shareholders receive 0% of voting shares. Met.

**Step 2: Derive amounts**

- Post-emergence cash: $40 + $260 − $100 − $60 − $40 = $100
- Post-emergence liabilities: $110 + $260 = $370
- Check: $RV = E_{plan} + L_{post} = 500 + 370 = 870$
- Goodwill: $GW = 870 - (100 + 115 + 160 + 300 + 90 + 55) = 870 - 820 = 50$
- Gain on settlement of LSTC: $G_{LSTC} = 800 - (40 + 500) = 260$

**Step 3: Journal entries (Predecessor effective date)**

| Entry | Account | Debit | Credit |
| --- | --- | --- | --- |
| Exit financing | Cash | $260 |  |
|  | Exit term loan |  | $260 |
| Repay DIP | DIP loan | $100 |  |
|  | Cash |  | $100 |
| Pay administrative claims | Accrued professional fees and administrative claims | $60 |  |
|  | Cash |  | $60 |
| Settle LSTC | Liabilities subject to compromise | $800 |  |
|  | Cash |  | $40 |
|  | Successor common stock |  | $500 |
|  | Gain on settlement of LSTC (reorganization item) |  | $260 |
| Fresh-start revaluation | Inventory | $10 |  |
|  | Intangibles | $60 |  |
|  | Goodwill | $50 |  |
|  | Accounts receivable |  | $5 |
|  | PP&E |  | $100 |
|  | Other assets |  | $5 |
|  | Fresh start adjustments, net (reorganization item) |  | $10 |
| Eliminate Predecessor equity | Common stock and APIC | $250 |  |
|  | Accumulated deficit |  | $250 |

Check the debit and credit totals of the fresh-start revaluation: debits $10 + $60 + $50 = $120, and credits $5 + $100 + $5 + $10 = $120.

**Output**

| Line item | Predecessor before emergence | Plan adjustments | Fresh-start adjustments | Successor |
| --- | --- | --- | --- | --- |
| Cash | $40 | $60 | $0 | $100 |
| Accounts receivable | $120 | $0 | ($5) | $115 |
| Inventory | $150 | $0 | $10 | $160 |
| PP&E, net | $400 | $0 | ($100) | $300 |
| Intangibles, net | $30 | $0 | $60 | $90 |
| Other assets | $60 | $0 | ($5) | $55 |
| Goodwill | $0 | $0 | $50 | $50 |
| **Total assets** | **$800** | **$60** | **$10** | **$870** |
| DIP loan | $100 | ($100) |  | $0 |
| Accrued professional fees and administrative claims | $60 | ($60) |  | $0 |
| Postpetition payables and accruals | $110 | $0 |  | $110 |
| Exit term loan | $0 | $260 |  | $260 |
| Liabilities subject to compromise | $800 | ($800) |  | $0 |
| **Total liabilities** | **$1,070** | **($700)** |  | **$370** |
| Predecessor equity (deficit), net | ($270) | $260 | $10 | $0 |
| Successor common stock | $0 | $500 |  | $500 |
| **Total liabilities and equity** | **$800** | **$60** | **$10** | **$870** |

*Amounts in USD millions. Plan adjustments for cash: +$260 − $100 − $60 − $40 = +$60.*

**Key Points**

- The Predecessor's final-period reorganization items total $270 (gain of $260 plus fresh-start adjustments of $10), which exactly equals the $270 deficit that is eliminated.
- Goodwill is the residual between reorganization value and identifiable asset fair values, so it moves dollar-for-dollar with the valuation conclusion.
- Test 1 headroom is $200 ($1,070 − $870), so the criteria are not close to the threshold.
- PP&E is written down and intangibles are stepped up, which changes the Successor's future cost structure.

#### Post-Emergence Earnings Effect of the Revaluation

Assume straight-line methods and a 10-year remaining life for PP&E and the intangible step-up (illustrative).

| Item | Revaluation | Annual effect on pre-tax earnings |
| --- | --- | --- |
| PP&E | ($100) | +$10 (lower depreciation) |
| Intangible step-up | +$60 | −$6 (additional amortization) |
| Net recurring effect |  | **+$4 per year** |
| Inventory step-up | +$10 | One-time −$10 through cost of sales as inventory turns |

### Python Implementation

The model reperforms the fresh-start test, the plan adjustments, the valuation sensitivity, and the contractual interest computation. It is simplified: no income taxes, no other equity instruments, and a single class of LSTC consideration. Results depend on the stated inputs.

```python
# All amounts in USD millions (simplified: no income taxes, no other equity instruments)
pre_cash = 40
book = {"Accounts receivable": 120, "Inventory": 150, "PP&E, net": 400,
        "Intangibles, net": 30, "Other assets": 60}
fair = {"Accounts receivable": 115, "Inventory": 160, "PP&E, net": 300,
        "Intangibles, net": 90, "Other assets": 55}

dip, admin_claims, post_ap = 100, 60, 110   # liabilities not subject to compromise
lstc = 800                                   # liabilities subject to compromise
exit_loan = 260                              # new term loan issued for cash at par
cash_to_unsecured = 40
plan_equity_value = 500
old_holder_share = 0.0

pre_assets = pre_cash + sum(book.values())
pre_liabs = dip + admin_claims + post_ap + lstc
pre_equity = pre_assets - pre_liabs

post_cash = pre_cash + exit_loan - dip - admin_claims - cash_to_unsecured
post_liabs = post_ap + exit_loan
reorg_value = plan_equity_value + post_liabs
goodwill = reorg_value - (post_cash + sum(fair.values()))

test1 = reorg_value < (dip + admin_claims + post_ap) + lstc
test2 = old_holder_share < 0.50

gain_lstc = lstc - (cash_to_unsecured + plan_equity_value)
assets_after_plan = pre_assets + exit_loan - dip - admin_claims - cash_to_unsecured
fresh_start_net = reorg_value - assets_after_plan

print(f"Predecessor equity (deficit) before emergence: {pre_equity:,}")
print(f"Post-emergence cash: {post_cash}")
print(f"Post-emergence liabilities: {post_liabs}")
print(f"Reorganization value: {reorg_value}")
print(f"Goodwill: {goodwill}")
print(f"Test 1 (RV < postpetition liabilities + allowed claims): {test1}")
print(f"Test 2 (old holders receive < 50% of voting shares): {test2}")
print(f"Gain on settlement of LSTC: {gain_lstc}")
print(f"Net fresh start adjustments: {fresh_start_net}")
print(f"Predecessor equity after adjustments: {pre_equity + gain_lstc + fresh_start_net}")

# Sensitivity of operating enterprise value (770 base)
for pct in (-0.05, 0.0, 0.05):
    op_ev = 770 * (1 + pct)
    rv = op_ev + post_cash
    eq = rv - post_liabs
    gw = rv - (post_cash + sum(fair.values()))
    g = lstc - (cash_to_unsecured + eq)
    fsa = rv - assets_after_plan
    print(f"EV {pct:+.0%}: equity {eq:7.1f} | gain {g:6.1f} | FSA {fsa:6.1f} | goodwill {gw:5.1f}")

# Contractual interest not accrued during the case
principal, rate, months = 580, 0.08, 9
print(f"Contractual interest not accrued: {principal * rate * months / 12:.1f}")
```

**Output**

```text
Predecessor equity (deficit) before emergence: -270
Post-emergence cash: 100
Post-emergence liabilities: 370
Reorganization value: 870
Goodwill: 50
Test 1 (RV < postpetition liabilities + allowed claims): True
Test 2 (old holders receive < 50% of voting shares): True
Gain on settlement of LSTC: 260
Net fresh start adjustments: 10
Predecessor equity after adjustments: 0
EV -5%: equity   461.5 | gain  298.5 | FSA  -28.5 | goodwill  11.5
EV +0%: equity   500.0 | gain  260.0 | FSA   10.0 | goodwill  50.0
EV +5%: equity   538.5 | gain  221.5 | FSA   48.5 | goodwill  88.5
Contractual interest not accrued: 34.8
```

### Alternatives and Related Frameworks

| Situation | Accounting |
| --- | --- |
| Chapter 11 and both fresh-start criteria met | Reorganization accounting, then fresh start at emergence |
| Chapter 11 but criteria not met | Reorganization accounting, then historical basis continues with gain on discharge recognized |
| Out-of-court debt restructuring | Debtor applies ASC 470-50 or 470-60 (troubled debt restructuring), with no new basis |
| Quasi-reorganization (ASC 852-20) | Equity restatement and optional asset revaluation without bankruptcy, requiring board and, typically, shareholder approval |
| Liquidation imminent or Chapter 7 | Liquidation basis (ASC 205-30): net assets in liquidation at expected proceeds |
| IFRS reporter | No fresh start. IFRIC 19 for debt-for-equity swaps. Historical cost continues |

### Presentation and Disclosure Checklist for Fresh Start

- Columnar reconciliation showing Predecessor balances, reorganization adjustments, fresh-start adjustments, and Successor balances
- Explanatory notes for each adjustment, including the gain on settlement of LSTC and the amount of debt forgiven
- Principal assumptions and methods used to determine reorganization value, and why fresh start was or was not applied
- Allocation of reorganization value to assets and the basis for goodwill
- Fair value measurement hierarchy information for significant assets
- Tax effects, including attribute reductions and valuation allowance conclusion
- Predecessor and Successor periods, with a statement that results are not comparable
- Plan terms: securities issued, exit financing, warrants, management incentive plan
- Subsequent events and post-emergence contingencies (disputed claims reserve)

### Forensic Accounting Perspective

Fresh start combines negotiated values, estimation, and fixed timing. Small valuation changes shift large amounts between the gain on settlement, goodwill, and post-emergence earnings.

#### Quantified Illustration: The Valuation Choice

The sensitivity above shows that a 5% change in operating enterprise value (about $38.5 million) moves plan equity value, goodwill, and the split between "gain on settlement" and "fresh-start adjustments" by the same amount. The total Predecessor reorganization gain stays at $270 million in every case, because it equals the eliminated deficit. The choice of point within the valuation range therefore does not change Predecessor net income, but it changes:

- Recognized goodwill (and later impairment exposure)
- The strike price and value of management incentive equity
- Creditor recovery percentages and perceived recoveries
- The size of the "fresh-start adjustments" line users may read as operating performance

#### Red Flags

| Area | Red flag | Why it matters |
| --- | --- | --- |
| Reorganization value | Value in the fresh-start model differs from the disclosure statement without explanation | Possible selective use of a favorable point in the range |
| Discount rate and projections | Projections more conservative than internal budgets or lender models | Low value depresses reported equity and may favor insiders receiving equity |
| Criteria test | Reorganization value sits very close to the liabilities-plus-claims threshold | Outcome of Test 1 may be engineered |
| Claims | Booked LSTC differs from the claims register without a documented reconciliation | Misstated allowed claims and gain |
| Interest | Interest accrued on unsecured prepetition debt, or contractual interest not disclosed | Misstated expense and disclosure gap |
| Classification | Operating costs reported as reorganization items, or the reverse | Distorts operating margin and covenants |
| Revaluation | Aggressive PP&E write-downs, large receivable or inventory haircuts, or heavy reserves | Lower depreciation and later reserve releases lift Successor earnings |
| Intangibles | Disproportionate value allocated to indefinite-lived intangibles and goodwill | Avoids amortization in Successor period |
| Cut-off | Convenience-date effective date shifts transactions between Predecessor and Successor | Moves expense or income across the black line |
| Equity issuance | Fair value of new equity differs materially from plan equity value or early trading price | Misstated gain on settlement |
| Management incentives | Awards struck at the plan equity value just before an expected re-rating | Transfers value to management |
| Insider claims | Related-party claims classified or settled on favorable terms | Possible inequitable treatment |
| Pre-petition transfers | Insider payments or unusual transfers in the 90 days or one year before filing | Potential preference or fraudulent transfer exposure (§547, §548) |
| Tax | Attribute reduction omitted, or valuation allowance released at emergence | Misstated deferred tax asset |

#### Reperformance Procedures

1. Obtain the plan, disclosure statement, confirmation order, and any plan supplements, and identify the effective date and conditions precedent.
2. Recompute both fresh-start criteria from the claims register and plan consideration.
3. Reconcile booked LSTC to the claims agent's register by creditor class, separating filed, scheduled, disputed, unliquidated, and duplicate claims.
4. Compare the reorganization value used for fresh start with the valuation in the disclosure statement, and reperform key DCF inputs. Test projections against historical performance and lender forecasts.
5. Test each fresh-start fair value (inventory, PP&E, intangibles, receivables) against independent appraisals, and recalculate goodwill as the residual.
6. Reperform the plan adjustments and tie the sources and uses of cash to bank statements and the funds-flow memorandum.
7. Verify the identity $G_{LSTC} + FSA = -E_{pre}$ in a simplified setting, and explain any reconciling difference (taxes, other equity effects).
8. Recompute contractual interest not accrued and trace to the credit agreements and disclosures.
9. Analyze reorganization items for classification, and examine professional fee invoices against fee applications on the docket.
10. Review monthly operating reports, schedules of assets and liabilities, and statements of financial affairs for unusual transactions and insider payments.
11. Evaluate post-emergence trends: depreciation and amortization run-rate, reserve releases, and goodwill impairment testing.
12. Check the tax provision for COD attribute reduction, §382 limitations, and valuation allowance support.

### Common Pitfalls

- Treating the 50% test as based on economic value instead of voting shares.
- Evaluating Test 1 with book values instead of reorganization value.
- Leaving prepetition interest accruing on unsecured debt.
- Reporting LSTC at expected settlement value instead of expected allowed claim.
- Omitting debt issuance cost write-offs when adjusting debt to the allowed claim.
- Classifying fully secured or reinstated liabilities as LSTC.
- Ignoring post-confirmation conditions precedent when fixing the adoption date.
- Recording goodwill before measuring identifiable intangibles.
- Forgetting deferred tax effects of the revaluation.
- Presenting Predecessor and Successor results as comparable without clear separation and disclosure.

### Accuracy Notes and Limitations

- The worked example uses simplified assumptions (no income taxes, a single class of consideration, no disputed-claims reserve). Real plans include multiple classes, warrants, rights offerings, backstop fees, and escrow accounts that change the entries.
- The treatment of a case where identifiable fair values exceed reorganization value is not settled in this reference and must be confirmed against the current Codification [Inference].
- Cash flow classification of reorganization items and the treatment of financing fees vary by fact pattern and company policy [Inference].
- Whether contract liabilities in fresh start follow the ASU 2021-08 approach is applied differently in practice [Inference].
- Codification paragraph references, tax provisions, and Bankruptcy Code sections should be verified against current text. This is not legal or tax advice.
- Code behavior may vary with the Python version and floating-point handling.

**Conclusion**

ASC 852 gives Chapter 11 debtors a two-stage framework. During the case, reorganization accounting isolates prepetition claims in LSTC at expected allowed amounts, stops interest accruals that will not be paid, and separates reorganization items from operations. At emergence, fresh start applies only when reorganization value falls below postpetition liabilities and allowed claims and old shareholders receive less than half of the new voting shares. It resets the balance sheet to reorganization value, records the settlement gain and revaluation in the Predecessor period, and begins a new Successor entity. Forensic work should concentrate on the valuation inputs, claims reconciliation, adoption-date cut-off, and the revaluation choices that shape post-emergence earnings.

**Related Topics**

- Reorganization value and enterprise valuation methods (DCF, comparables, precedent transactions)
- Liabilities subject to compromise: claims reconciliation and bar dates
- DIP financing structures, roll-ups, and adequate protection
- Executory contract and lease rejection accounting under ASC 842
- Plan classification, absolute priority, and recovery analysis
- Debt modification, extinguishment, and troubled debt restructuring (ASC 470)
- Quasi-reorganization accounting (ASC 852-20)
- Liquidation basis accounting (ASC 205-30)
- Tax consequences of bankruptcy: COD income, §108 attribute reduction, §382 limitations
- Preference, fraudulent transfer, and equitable subordination analysis
- Goodwill and intangible allocation under ASC 805 and ASC 350
- Forensic review of monthly operating reports and schedules of assets and liabilities