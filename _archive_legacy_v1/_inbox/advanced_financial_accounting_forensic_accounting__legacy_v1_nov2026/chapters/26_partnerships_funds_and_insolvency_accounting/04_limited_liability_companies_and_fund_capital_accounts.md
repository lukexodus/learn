## Limited Liability Companies and Fund Capital Accounts


### Overview

A limited liability company (LLC) is a statutory entity that combines a liability shield for its owners (members) with contractual flexibility over governance, economics, and tax treatment. A multi-member LLC is taxed as a partnership by default. Its accounting therefore centers on **member capital accounts**: running balances that record each member's contributions, allocated income and loss, and distributions.

Investment funds (hedge funds, private equity, venture, real estate, and credit funds) are commonly organized as LLCs or limited partnerships. Their capital accounts are the core control record of the fund. They determine what each investor owns, what fees and carried interest the manager earns, how much is distributed or redeemed, and what is reported on tax forms.

**Key Points**

- A capital account is not one number. A single investor can have a **GAAP (fair-value) capital account**, a **§704(b) book capital account**, a **tax-basis capital account**, and an **outside basis**, and these routinely differ.
- Allocations are driven by the **operating agreement**, not by ownership percentages alone. Preferred returns, high-water marks, fee classes, and waterfalls all change who gets what.
- In **open-ended (hedge-style) funds**, capital accounts are re-priced at each subscription and redemption date and income is allocated pro rata, with performance allocations crystallizing per investor.
- In **closed-end (private-equity-style) funds**, investors commit capital, fund it through calls, and receive distributions through a **waterfall** (return of capital, preferred return, catch-up, carried-interest split).
- Carried interest is accrued in fund financial statements using a **hypothetical liquidation at fair value**, and it can be clawed back if early distributions prove excessive.
- The sum of all capital accounts must tie to net assets. Failure to tie out is the most basic forensic indicator of misstatement.
- Forensic risk concentrates at valuation, allocation methodology, fee computation, capital-call and distribution sourcing, and the reconciliation of book to tax capital.

### Legal and Reporting Framework

#### LLC Characteristics

Statutes differ by state and country, and the operating agreement generally controls. Verify the governing statute and the executed agreement before relying on any default rule.

| Attribute | Typical treatment |
| --- | --- |
| Liability shield | Members and managers are generally not liable for LLC debts solely because of their status. Exceptions include personal guarantees, a person's own tortious conduct, fraudulent transfers, and veil piercing (commingling, undercapitalization, disregard of formalities; standards vary by jurisdiction) |
| Governance | Member-managed or manager-managed, set by the operating agreement |
| Fiduciary duties | Default duties exist but are often modifiable. Delaware permits duties to be expanded, restricted, or eliminated, but not the implied covenant of good faith and fair dealing (Del. Code tit. 6, §18-1101(c)) |
| Economic vs. governance rights | A transferee may receive only economic rights (distributions) unless admitted as a member |
| Creditor of a member | Often limited to a **charging order** against distributions, with details varying by state |
| Distribution limits | Del. §18-607: no distribution to the extent that, after it, liabilities (excluding member-interest liabilities and certain nonrecourse liabilities) exceed the fair value of assets. A member who knowingly receives a prohibited distribution is liable, generally for three years unless the agreement says otherwise |
| Equity forms | Units, classes, series, and **profits interests** (rights to future appreciation only) |
| Series LLC | Some states allow internal series with ring-fenced assets and liabilities. Recognition in other states and in bankruptcy remains uncertain |

#### Tax Classification (U.S. Illustration)

| Entity | Default classification | Elections |
| --- | --- | --- |
| Domestic LLC with two or more members | Partnership | May elect association (corporation) status on Form 8832, and S-corporation status on Form 2553 if eligible |
| Domestic single-member LLC | Disregarded entity | May elect association status |
| Foreign eligible entity with all members having limited liability | Association (corporation) | May elect otherwise |

Treas. Reg. §301.7701-3 governs these "check-the-box" rules. Publicly traded partnership rules (IRC §7704) can override partnership status. Rules differ by jurisdiction and change over time.

#### Financial Reporting Framework

| Topic | U.S. GAAP | IFRS |
| --- | --- | --- |
| Operating LLC | ASC 272 (Limited Liability Entities) addresses presentation of members' equity and disclosure of limited-liability features. Pass-through entities generally record no federal income tax unless subject to entity-level tax | No LLC-specific standard. Equity vs. liability classification follows IAS 32 |
| Investment fund | ASC 946: investments at fair value (ASC 820), statement of assets and liabilities, statement of operations, statement of changes in net assets, schedule of investments, financial highlights | IFRS 10 investment-entity exception (consolidation not required); fair value through profit or loss (IFRS 9, IFRS 13) |
| Investor interests | Generally equity, with a redemption payable recognized as a liability once the redemption is effective and the amount is fixed or determinable. Practice varies | Redeemable units are liabilities unless the puttable-instrument exception in IAS 32.16A–16B is met. Funds with redemption features commonly end up reporting units as liabilities |
| Fund-of-funds valuation | NAV per share practical expedient available (ASC 820-10-35-59) | No equivalent expedient |
| Carried interest (fund level) | Incentive allocation recorded as a reallocation of capital to the general partner based on a hypothetical liquidation | Similar economic result, with presentation per IAS 32 classification |
| Carried interest (manager level) | Accounting is a judgment area (revenue guidance vs. equity-method-type guidance), and practice varies | Judgment (IFRS 15 vs. IAS 28/IFRS 9 analogies) |
| Organization and offering costs | Organization costs generally expensed. Offering costs are generally deferred and amortized (commonly over 12 months) or charged to capital per the agreement. Verify policy | Per IFRS 9/IAS 32 transaction-cost guidance |
| Liquidation | Liquidation basis (ASC 205-30) when liquidation is imminent | Non-going-concern basis disclosure under IAS 1 |

### Fund Structures and Capital Terminology

| Term | Meaning |
| --- | --- |
| Capital commitment | The maximum amount an investor has agreed to contribute. Not recorded as an asset, but disclosed |
| Capital call (drawdown) | A request for part of the commitment, usually for investments, fees, or expenses |
| Unfunded commitment | Commitment less contributions called (plus any recallable distributions) |
| Contributed capital | Cumulative capital called and paid |
| GP / managing member | The party that controls the fund and typically earns carried interest and often commits its own capital |
| Management fee | A recurring fee, typically a percentage of commitments (investment period) or invested capital or NAV (afterward) |
| Preferred return (hurdle) | A minimum return to investors before the GP participates in profits, often compounded annually |
| Catch-up | A tier in which the GP receives a disproportionate share until it holds its target share of total profit |
| Carried interest / incentive allocation | The GP's performance-based share of profit |
| High-water mark | The investor's prior peak NAV, which must be recovered before a performance allocation is earned again |
| Clawback | GP obligation to return excess carried interest if final results do not support amounts already distributed |
| Equalization | Mechanisms that ensure each investor bears the correct performance allocation when subscribing at different times |

```mermaid
flowchart LR
    INV["Investors: limited members"] -- "Commitments and capital calls" --> FUND["Fund LLC"]
    GPE["Managing member or GP entity"] -- "GP commitment" --> FUND
    FUND -- "Invests capital" --> PORT["Portfolio investments at fair value"]
    PORT -- "Proceeds and income" --> FUND
    FUND -- "Management fee" --> MGR["Investment manager"]
    FUND -- "Distributions by waterfall" --> INV
    FUND -- "Carried interest or incentive allocation" --> GPE
    ADM["Administrator and auditor"] -. "Capital account records and NAV" .-> FUND
```

### Capital Accounts: Types and Roll-Forward

| Measure | Basis | Primary use | Typical source of differences |
| --- | --- | --- | --- |
| GAAP (fair-value) capital | Fair value of net assets allocated per the agreement | Financial statements, investor statements, redemptions | Unrealized gains and losses are included |
| §704(b) book capital | Fair value at contribution and at each "book-up," then maintained under Treas. Reg. §1.704-1(b)(2)(iv) | Testing substantial economic effect of allocations, and liquidation distributions | Book-ups, book depreciation, and accounting-policy differences from GAAP |
| Tax-basis capital | Cash and adjusted tax basis of property contributed, plus tax income, less tax deductions and distributions | Schedule K-1, Item L (required on the tax-basis method for tax years beginning 2020 or later) | No unrealized gains, and tax timing differences |
| Outside basis | Tax capital plus the partner's share of partnership liabilities, adjusted for other items | Gain or loss on distributions and sale, loss limitation (IRC §704(d)) | Liabilities, §754 adjustments, and §743(b) adjustments |
| Unit-based NAV | NAV per unit multiplied by units held | Open-ended and retail-style funds | Fees and classes expressed in per-unit terms |

#### Roll-Forward

For member $i$ over a period:

$$K_{i,\text{end}} = K_{i,\text{beg}} + C_i - D_i + A_i - \Pi_i$$

where $C_i$ is contributions or subscriptions, $D_i$ is distributions or redemptions, $A_i$ is net income or loss allocated (after fees and expenses), and $\Pi_i$ is the performance or incentive allocation charged to $i$ and credited to the GP.

The tie-out identity that the administrator and auditor must satisfy is:

$$\sum_i K_{i,\text{end}} + \text{GP incentive and capital balances} + \text{other equity} = \text{Total assets} - \text{Total liabilities}$$

#### Pro Rata Allocation Weights

With opening balances as the base, the weight for member $i$ is:

$$w_i = \frac{K_{i,\text{beg}}}{\sum_j K_{j,\text{beg}}}$$

When capital flows occur mid-period, funds use either an **interim closing of the books** at each flow date or a **weighted-average capital** convention:

$$w_i = \frac{\sum_d K_{i,d}\, n_d}{\sum_j \sum_d K_{j,d}\, n_d}$$

where $n_d$ is the number of days the balance $K_{i,d}$ is outstanding. The two methods give different results when returns are uneven across the period.

```mermaid
flowchart TD
    A["Open period: opening capital by member"] --> B["Record contributions, subscriptions, redemptions, distributions with effective dates"]
    B --> C{"Book-up event: contribution, redemption, admission, grant of interest?"}
    C -- "Yes" --> D["Revalue assets to fair value and allocate unrealized gain or loss to existing members"]
    C -- "No" --> E["Continue to allocation"]
    D --> E
    E --> F["Allocate income, gains, losses, deductions per agreement: fees, expenses, special items"]
    F --> G["Apply preferred return, hurdle, high-water mark, or hypothetical liquidation for carry"]
    G --> H["Compute closing capital by member"]
    H --> I{"Sum of capital accounts equals net assets?"}
    I -- "No" --> J["Investigate: cut-off, valuation, fee, allocation errors"]
    J --> F
    I -- "Yes" --> K["Issue statements and reconcile book capital to tax capital for K-1"]
```

### LLC Formation and Member Interests

#### Measuring Contributions

1. **Cash** is credited at face amount.
2. **Property** is credited to the member's §704(b) capital account at fair value, net of liabilities the LLC assumes. The LLC's tax basis in the property carries over from the contributing member (IRC §723), and the member's outside basis equals cash plus adjusted basis of property (IRC §722), net of assumed liabilities and adjusted for the member's share of LLC liabilities.
3. **Services** do not create capital unless a capital interest is granted. A **profits interest** carries no right to existing capital.

The disguised-sale rules (IRC §707(a)(2)(B)) can recharacterize a contribution followed closely by a distribution to the contributor (within a presumed two-year window) as a sale.

#### Profits Interests

A profits interest entitles the holder only to appreciation above a **distribution threshold** (the value at grant). Under the U.S. safe harbors (Rev. Proc. 93-27 and Rev. Proc. 2001-43), receipt of a profits interest for services is generally not a taxable event if the conditions are met. Verify current guidance, because compensatory-interest rules remain subject to change.

**Example: Profits Interest with Book-Up**

An LLC is worth $5,000,000 at grant. Members A ($3,000,000) and B ($2,000,000) hold the capital. Employee C receives a 10\% profits interest with a $5,000,000 threshold. The LLC books up its assets to fair value at grant (a revaluation event under Treas. Reg. §1.704-1(b)(2)(iv)(f)).

| Test at grant | Result |
| --- | --- |
| Hypothetical sale at $5,000,000 | Proceeds go first to A and B to return $5,000,000 of capital. C receives $0, consistent with a profits interest |

Three years later the LLC is sold for $9,000,000.

| Tier | Amount | A (60%) | B (40%) | C |
| --- | --- | --- | --- | --- |
| 1: Return of capital to A and B | $5,000,000 | $3,000,000 | $2,000,000 |  |
| 2: Appreciation split 90% to A and B and 10% to C | $4,000,000 | $2,160,000 | $1,440,000 | $400,000 |
| **Total** | $9,000,000 | $5,160,000 | $3,440,000 | $400,000 |

C's capital account after allocating the $4,000,000 book gain is $400,000, matching its distribution.

### Section 704(b) Capital Accounts and Allocations (U.S. Illustration)

Rules differ by jurisdiction and change over time. This section illustrates the U.S. partnership-tax rules, which also govern multi-member LLCs and most funds.

#### Capital Account Adjustments

| Increases | Decreases |
| --- | --- |
| Cash contributed | Cash distributed |
| Fair value of property contributed (net of liabilities assumed or taken subject to) | Fair value of property distributed (net of liabilities) |
| Allocations of income and gain, including tax-exempt income | Allocations of loss and deduction |
|  | Nondeductible, noncapitalizable expenditures |

#### Substantial Economic Effect

An allocation is respected only if it has substantial economic effect or is consistent with the partners' interests in the partnership.

| Requirement | Meaning | Forensic check |
| --- | --- | --- |
| 1. Capital accounts maintained under the regulations | Required adjustments recorded on time | Recompute roll-forwards from source data |
| 2. Liquidating distributions follow positive capital balances | Final cash is paid per capital accounts, not per a separate sharing ratio | Compare the liquidation clause to the capital account ledger |
| 3. Deficit restoration obligation (DRO) or qualified income offset (QIO) | A member with a deficit must restore it, or the agreement must automatically allocate income to eliminate unexpected deficits (alternate test) | Verify the clause exists, and test deficit balances at each period end |

Additional rules apply to **substantiality** (allocations must not merely shift tax burden without changing economics) and to **nonrecourse deductions** (Treas. Reg. §1.704-2), which require a minimum gain chargeback. When an allocation fails the tests, the IRS reallocates according to the **partners' interests in the partnership** (PIP), which considers the overall economic arrangement.

#### Book-Ups and Section 704(c)

When a new member is admitted, a member redeems, or an interest is granted for services, the LLC may **book up** (revalue) assets to fair value and allocate the unrealized gain or loss to existing members' capital. This creates a difference between book and tax basis. Allocations of tax items must address the difference (IRC §704(c) for contributed property, and "reverse §704(c)" for book-ups) using the traditional method, the traditional method with curative allocations, or the remedial method. Securities partnerships may apply aggregate approaches to reverse §704(c) allocations (Treas. Reg. §1.704-3(e)(3)); verify eligibility.

**Example: Reverse §704(c) After a Book-Up**

Member X holds securities with a tax basis of $1,000,000 and a fair value of $1,400,000. Member Y contributes $1,400,000 cash, and the LLC books up to fair value.

|  | X | Y | Total |
| --- | --- | --- | --- |
| Book capital after book-up | $1,400,000 | $1,400,000 | $2,800,000 |
| Tax capital | $1,000,000 | $1,400,000 | $2,400,000 |

The LLC sells the securities for $1,600,000 and shares profits equally.

| Item | X | Y | Total |
| --- | --- | --- | --- |
| Book gain ($1,600,000 less book value $1,400,000), shared 50:50 | $100,000 | $100,000 | $200,000 |
| Tax gain ($1,600,000 less basis $1,000,000) | $500,000 | $100,000 | $600,000 |
| Of which reverse §704(c) built-in gain | $400,000 |  |  |
| **Book capital after sale** | $1,500,000 | $1,500,000 | $3,000,000 |
| **Tax capital after sale** | $1,500,000 | $1,500,000 | $3,000,000 |

X bears the $400,000 pre-admission appreciation for tax. Without the §704(c) allocation, Y would be taxed on gain that economically accrued before Y joined.

**Example: Ceiling Rule Distortion and the Remedial Method**

Member A contributes equipment with a fair value of $100,000 and a tax basis of $40,000. Member B contributes $100,000 cash. Both share equally. Both book and tax depreciation use five-year straight-line.

| Per year | A | B | Total |
| --- | --- | --- | --- |
| Book depreciation | $10,000 | $10,000 | $20,000 |
| Tax depreciation available |  |  | $8,000 |
| Traditional method: tax depreciation allocated | $0 | $8,000 | $8,000 |
| Shortfall to B (the ceiling rule) |  | ($2,000) |  |
| Remedial method: tax deduction to B |  | $10,000 ($8,000 actual plus $2,000 remedial) |  |
| Remedial method: remedial income to A | $2,000 |  |  |

The traditional method leaves B with $2,000 less annual deduction than B's book share, so B's tax capital drifts above book capital. The remedial method cures this with offsetting notional items, at the price of income for A.

#### Target Allocations

Many modern LLC agreements, especially those with waterfalls, allocate book income so that each member's capital account equals what the member would receive if the LLC liquidated at book value and distributed per the waterfall. This is the same computation as hypothetical liquidation at book value (HLBV), covered below.

### Open-Ended Fund Capital Accounts (Hedge-Fund Style)

In an open-ended fund, investors subscribe and redeem on set dates at NAV. Income is allocated across capital accounts each period, usually monthly.

#### Capital Account vs. Unitized Models

| Feature | Capital account model | Unitized (NAV per unit) model |
| --- | --- | --- |
| Tracking | Dollar balance per investor | Units times NAV per unit by class or series |
| Fee computation | Per-investor allocation, including high-water mark | Per-class or per-series, with equalization or series roll-up |
| Subscriptions | Added to capital at the effective date | Units issued at NAV per unit |
| Tax allocation | Directly from capital account allocations | Requires a layering or allocation methodology |
| Typical use | Private funds taxed as partnerships | Funds with many investors, offshore funds, retail-style structures |

#### Mid-Period Flows: Interim Closing vs. Average Capital

**Example:** Investor P holds $1,000,000 for a 30-day month. Investor Q adds $1,000,000 on day 16 (15 days outstanding). The fund earns $60,000 in the first half (when only P's capital exists) and $20,000 in the second half.

| Method | P | Q |
| --- | --- | --- |
| Interim closing (book-up on day 16) | $60,000 + $10,000 = $70,000 | $10,000 |
| Weighted-average capital (P 30,000,000 : Q 15,000,000 = 2:1) | $53,333.33 | $26,666.67 |
| Difference | ($16,666.67) | +$16,666.67 |

The average-capital method gives Q $16,666.67 of profit earned before Q invested. Methods must follow the agreement and be applied consistently. A convention that moves profit between investors is both an error source and a manipulation point.

#### Monthly Allocation with Management Fee, Expenses, and Performance Allocation

**Example: Monthly Allocation with a High-Water Mark**

The fund has three investors and a GP. Opening balances: X $4,000,000, Y $3,000,000, Z $1,000,000 (total $8,000,000). Terms: management fee of 0.1% of opening capital per month, fund expenses of $4,000, and a 20\% performance allocation on net profit. Gross trading gain for the month is $400,000. Z has a $60,000 loss carryforward (below its high-water mark), so Z's net profit is first applied against that carryforward.

|  | X | Y | Z | GP incentive | Total |
| --- | --- | --- | --- | --- | --- |
| Opening capital | $4,000,000 | $3,000,000 | $1,000,000 | $0 | $8,000,000 |
| Gross trading gain (50% / 37.5% / 12.5%) | $200,000 | $150,000 | $50,000 |  | $400,000 |
| Management fee | ($4,000) | ($3,000) | ($1,000) |  | ($8,000) |
| Fund expenses | ($2,000) | ($1,500) | ($500) |  | ($4,000) |
| Net profit before incentive | $194,000 | $145,500 | $48,500 |  | $388,000 |
| Incentive allocation (20% of profit above high-water mark) | ($38,800) | ($29,100) | $0 | $67,900 | $0 |
| **Closing capital** | **$4,155,200** | **$3,116,400** | **$1,048,500** | **$67,900** | **$8,388,000** |

Z's $48,500 net profit is absorbed by the loss carryforward, which leaves $11,500 still to recover before Z pays an incentive. The tie-out is $8,000,000 + $388,000 = $8,388,000.

Whether the GP's incentive allocation stays in the fund (as GP capital) or is withdrawn depends on the agreement.

#### Equalization and Series Accounting

Subscribing mid-year at NAV can cause an investor to bear (or avoid) a performance allocation that relates to periods before or after the investor joined.

| Method | How it works | Main drawback |
| --- | --- | --- |
| Equalization credit / deposit | The new investor pays or receives an adjustment so its incentive burden matches its own performance | Extra balances to track, and errors affect investors' relative returns |
| Series accounting | Each subscription date creates a separate series (own high-water mark), which is rolled up into the lead series at year end after crystallizing the performance allocation | Many series to administer, and roll-up conversions must be audited |
| Capital-account-level HWM | Each investor's own balance drives the allocation (as in the example above) | Requires per-investor ledger systems |

#### Redemptions and Side Pockets

- A redemption crystallizes the performance allocation on the redeemed amount at the redemption date.
- A redemption becomes a liability when effective and unconditional. Subscriptions received in advance are liabilities until the effective date.
- **Side pockets** segregate illiquid investments. Existing investors share, new investors do not, and redemptions do not reach the side pocket. This requires a separate capital account layer and consistent valuation.
- **Gates and suspensions** delay payment and must be applied pro rata and in accordance with the agreement.

### Closed-End Fund Capital Accounts (Private-Equity Style)

#### Commitments, Capital Calls, and Unfunded Amounts

**Example: First Close and a Capital Call**

Commitments total $100,000,000: LP A $60,000,000, LP B $39,000,000, and the GP $1,000,000. The fund calls 10% ($10,000,000) to fund a $9,000,000 investment and a $1,000,000 management fee.

|  | A | B | GP | Total |
| --- | --- | --- | --- | --- |
| Commitment | $60,000,000 | $39,000,000 | $1,000,000 | $100,000,000 |
| Called (10%) | $6,000,000 | $3,900,000 | $100,000 | $10,000,000 |
| Unfunded after call | $54,000,000 | $35,100,000 | $900,000 | $90,000,000 |

| Entry | Account | Debit | Credit |
| --- | --- | --- | --- |
| 1. Receive capital | Cash | $10,000,000 |  |
|  | A, Capital contributions |  | $6,000,000 |
|  | B, Capital contributions |  | $3,900,000 |
|  | GP, Capital contributions |  | $100,000 |
| 2. Deploy | Investments, at cost | $9,000,000 |  |
|  | Management fee expense | $1,000,000 |  |
|  | Cash |  | $10,000,000 |

Unfunded commitments are disclosed, not recorded.

**Example: Capital Account After Year-End Valuation**

At year end the investment is carried at $9,900,000 (unrealized gain $900,000). Allocation is pro rata to commitments (60% / 39% / 1%).

|  | A | B | GP | Total |
| --- | --- | --- | --- | --- |
| Contributed capital | $6,000,000 | $3,900,000 | $100,000 | $10,000,000 |
| Unrealized gain ($900,000) | $540,000 | $351,000 | $9,000 | $900,000 |
| Management fee ($1,000,000) | ($600,000) | ($390,000) | ($10,000) | ($1,000,000) |
| **Ending capital** | **$5,940,000** | **$3,861,000** | **$99,000** | **$9,900,000** |

The total equals net assets (investments $9,900,000, cash $0). No carried interest is accrued because a hypothetical liquidation at $9,900,000 does not return even the $10,000,000 of contributed capital.

#### Subsequent Closing and True-Up

A later investor that joins after capital has been called typically contributes its share of prior calls plus interest, and earlier investors receive refunds so everyone holds the same percentage of commitments.

**Example: Second Close**

LP C commits $20,000,000, so total commitments become $120,000,000. The $10,000,000 already called is re-spread by commitment share. The catch-up interest is 8% on C's contribution for 90 days (360-day basis).

|  | Commitment share | Required contribution | Previously funded | Refund | Share of interest |
| --- | --- | --- | --- | --- | --- |
| A | 50.0000% | $5,000,000.00 | $6,000,000 | $1,000,000.00 | $20,000.00 |
| B | 32.5000% | $3,250,000.00 | $3,900,000 | $650,000.00 | $13,000.00 |
| GP | 0.8333% | $83,333.33 | $100,000 | $16,666.67 | $333.33 |
| C | 16.6667% | $1,666,666.67 |  |  |  |
| **Total** | 100% | $10,000,000.00 | $10,000,000 | $1,666,666.67 | $33,333.33 |

C's catch-up interest is $1,666,666.67 × 8\% × 90/360 = $33,333.33, distributed to earlier investors in proportion to their refunds. Refunded amounts typically become unfunded commitments again (recallable), and management fees are usually charged to the later investor retroactively to the first close. Terms differ by agreement.

#### Management Fee

$$F_t = r_t \times B_t$$

where $B_t$ is committed capital during the investment period and invested capital (cost of unrealized investments) or NAV afterward. Agreements often reduce the fee by an **offset** for transaction, monitoring, and directors' fees earned by the manager. Fee waivers (the manager converts fees into GP capital) require review under the tax rules on disguised payments for services.

#### Distribution Waterfall

A typical European (whole-fund) waterfall pays investors first, and the GP earns carry only after all contributed capital and the preferred return are returned.

| Tier | Recipient | Rule |
| --- | --- | --- |
| 1. Return of capital | LPs | 100% until cumulative contributions are returned |
| 2. Preferred return | LPs | 100% until LPs receive the hurdle (for example, 8% compounded annually) |
| 3. GP catch-up | GP (all or a fraction) | Until GP has received the carry percentage of total profit distributed |
| 4. Carried interest split | LPs / GP | For example, 80% / 20% |

Preferred return with a single contribution, hurdle $h$, and $T$ years:

$$PR = C\left[(1+h)^{T} - 1\right]$$

With a catch-up percentage $g$ (the GP's share of tier-3 distributions) and carry rate $\kappa$ (with $g > \kappa$), the total tier-3 distribution is:

$$U = \frac{\kappa \cdot PR}{g - \kappa}$$

With $g = 100\%$ and $\kappa = 20\%$, $U = 0.25 \times PR$, and after the catch-up the GP holds 20% of cumulative profit.

**Example: European Waterfall with Full Catch-Up**

LPs contribute $100,000,000 at time zero and receive $200,000,000 at the end of year 5. Hurdle 8% compounded annually, 100% GP catch-up, 80/20 split. The GP's own capital is ignored for simplicity.

| Tier | Total | LPs | GP |
| --- | --- | --- | --- |
| 1. Return of capital | $100,000,000.00 | $100,000,000.00 |  |
| 2. Preferred return ($100,000,000 × (1.08^5 − 1)) | $46,932,807.68 | $46,932,807.68 |  |
| 3. Catch-up (0.25 × $46,932,807.68) | $11,733,201.92 |  | $11,733,201.92 |
| 4. Remainder 80/20 | $41,333,990.40 | $33,067,192.32 | $8,266,798.08 |
| **Total** | $200,000,000.00 | $180,000,000.00 | $20,000,000.00 |

The GP's $20,000,000 equals 20\% of the $100,000,000 total profit, which confirms the catch-up is complete. Gross IRR is 14.87%, and net IRR to LPs is 12.47%.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 250" width="640" height="250" role="img">
<title>Waterfall Distribution of 200M USD Proceeds (svg_diagram)</title>
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold">Waterfall Distribution of 200M USD Proceeds (svg_diagram)</text>
<text x="20" y="44" font-family="sans-serif" font-size="11">Scale: 1 px = 0.4M USD; bar spans 500 px for 200M USD</text>
<rect x="70" y="64" width="250" height="30" fill="#4e79a7" />
<rect x="320" y="64" width="117.33" height="30" fill="#76b7b2" />
<rect x="437.33" y="64" width="29.33" height="30" fill="#e15759" />
<rect x="466.67" y="64" width="82.67" height="30" fill="#59a14f" />
<rect x="549.33" y="64" width="20.67" height="30" fill="#f28e2b" />
<text x="20" y="84" font-family="sans-serif" font-size="12">Total</text>
<rect x="70" y="130" width="12" height="12" fill="#4e79a7" />
<text x="90" y="140" font-family="sans-serif" font-size="11">Return of capital to LPs: 100.000M USD</text>
<rect x="70" y="150" width="12" height="12" fill="#76b7b2" />
<text x="90" y="160" font-family="sans-serif" font-size="11">Preferred return to LPs: 46.933M USD</text>
<rect x="70" y="170" width="12" height="12" fill="#e15759" />
<text x="90" y="180" font-family="sans-serif" font-size="11">GP catch-up: 11.733M USD</text>
<rect x="70" y="190" width="12" height="12" fill="#59a14f" />
<text x="90" y="200" font-family="sans-serif" font-size="11">Remainder to LPs (80%): 33.067M USD</text>
<rect x="70" y="210" width="12" height="12" fill="#f28e2b" />
<text x="90" y="220" font-family="sans-serif" font-size="11">Remainder to GP (20%): 8.267M USD</text>
</svg>

#### European vs. American Waterfalls

| Feature | European (whole fund) | American (deal by deal) |
| --- | --- | --- |
| Carry begins | After all contributed capital and the preferred return are returned | After each realized deal returns its own cost (and sometimes prior realized losses) plus pref |
| Timing | Later | Earlier |
| Clawback risk | Lower | Higher, because early deals may be offset by later losses |
| Usual protections | Clawback and sometimes escrow | Clawback, loss carryforwards, and interim distribution tests |

**Example: Clawback Under Deal-by-Deal**

A fund invests $30,000,000 in each of two deals ($60,000,000 total). Deal 1 sells for $60,000,000 (profit $30,000,000), and the GP receives 20% = $6,000,000. Deal 2 later sells for $12,000,000 (loss $18,000,000).

| Item | Amount |
| --- | --- |
| Fund-level profit ($72,000,000 − $60,000,000) | $12,000,000 |
| Carry earned at fund level (20%) | $2,400,000 |
| Carry received after Deal 1 | $6,000,000 |
| **Clawback owed** | **$3,600,000** |

The preferred return and the net-of-tax limitations that many agreements apply to the clawback are ignored here. Actual clawback amounts follow the agreement.

#### Carried Interest Accrual: Hypothetical Liquidation at Fair Value

Fund financial statements accrue the GP's carry as if the fund sold all investments at reported fair value and distributed the proceeds under the waterfall on the reporting date.

**Example:** Contributed capital is $10,000,000 (two years outstanding), the investments are valued at $14,000,000, and the terms are 8% hurdle, 100% catch-up, and 20% carry.

| Tier | Amount | LPs | GP |
| --- | --- | --- | --- |
| Return of capital | $10,000,000 | $10,000,000 |  |
| Preferred return ($10,000,000 × (1.08² − 1)) | $1,664,000 | $1,664,000 |  |
| Catch-up (0.25 × $1,664,000) | $416,000 |  | $416,000 |
| Remainder ($1,920,000) at 80/20 | $1,920,000 | $1,536,000 | $384,000 |
| **Total** | $14,000,000 | $13,200,000 | $800,000 |

The accrued carry is $800,000, which equals 20\% of the $4,000,000 unrealized profit. The LPs' capital is reported at $13,200,000, and the GP's carry balance at $800,000. Accrued carry is unrealized and reverses if fair values decline.

### Hypothetical Liquidation at Book Value (HLBV)

HLBV allocates income among members by comparing each member's claim on net assets at the beginning and end of the period, assuming the entity liquidated at book value and distributed cash per the liquidation provisions. It suits structures whose cash flows differ sharply from simple ownership percentages. It is commonly applied as an accounting policy, can produce volatile results, and must reflect the investor's real economic claim.

**Example: HLBV for an Investor-Sponsor LLC**

A contributes $900,000 and B contributes $100,000. The waterfall is: (1) return of capital pro rata, (2) a 10% simple preferred return to A ($90,000 for the year), and (3) 50/50 thereafter. Net income for the year is $200,000, so net assets rise from $1,000,000 to $1,200,000.

| Tier at end of year (liquidating $1,200,000) | A | B |
| --- | --- | --- |
| 1. Return of capital ($1,000,000) | $900,000 | $100,000 |
| 2. Preferred return to A | $90,000 |  |
| 3. Remainder ($110,000) 50/50 | $55,000 | $55,000 |
| **HLBV at end of year** | **$1,045,000** | **$155,000** |
| HLBV at start of year (liquidating $1,000,000) | $900,000 | $100,000 |
| **Income allocated** | **$145,000** | **$55,000** |

Allocating by ownership (90% / 10%) would give A $180,000 and B $20,000, which ignores that B's promote earns a share of profits above the hurdle.

### Tax Capital Reporting and Reconciliation (U.S. Illustration)

- **Schedule K-1, Item L** reports each partner's capital on the tax-basis method: beginning capital, contributions, current-year net income or loss, other increases or decreases, withdrawals and distributions, and ending capital.
- **Outside basis** differs from tax capital mainly by the partner's share of liabilities (IRC §752) and any §743(b) adjustment under a §754 election.
- **Carried interest** held in connection with services is subject to a three-year holding period for long-term capital gain treatment (IRC §1061), with exceptions for certain capital interests.
- **Centralized partnership audit regime** (post-2017): the partnership representative binds the partnership, and adjustments may be assessed at the entity level unless the partnership elects to push them out to partners (IRC §6226) or elects out when eligible (IRC §6221(b)).
- **Tax-exempt and foreign investors** may be affected by unrelated business taxable income and effectively connected income, which is why parallel funds and blocker corporations are common.
- **Tax distributions** are often required by the operating agreement so members can pay tax on allocated income.

**Example: GAAP Capital to Tax Capital (Illustrative)**

| Item | Amount |
| --- | --- |
| GAAP (fair-value) capital | $1,000,000.00 |
| Less: net unrealized appreciation not yet taxed | ($180,000.00) |
| Add: organization costs expensed for book but capitalized for tax ($30,000 less $5,000 immediate deduction less 6 months of amortization on $25,000 over 180 months, or $833.33) | $24,166.67 |
| **Tax-basis capital** | **$844,166.67** |

The IRC §709 organizational-expenditure deduction (up to $5,000, phased out above $50,000 of expenditures, with the balance amortized over 180 months) is simplified here. Other book-tax differences, such as wash sales, straddles, and swap timing, would add reconciling items.

### Implementation Script

The Python code below reproduces the monthly allocation, waterfall, carry accrual, HLBV, subsequent-close true-up, and subscription-line IRR examples. It uses `decimal.Decimal` for money. Floating-point behavior in the IRR function may vary slightly across environments.

```python
from decimal import Decimal as D, ROUND_HALF_UP

CENT = D("0.01")

def q(x):
    return x.quantize(CENT, rounding=ROUND_HALF_UP)

def monthly_allocation(opening, gross_pl, fee_rate_month, expenses, perf_rate, loss_cf):
    """Pro rata monthly allocation with fee, expenses, and per-investor loss carryforward."""
    total = sum(opening.values())
    out, gp_incentive, new_cf = {}, D(0), {}
    for k, bal in opening.items():
        w = bal / total
        net = gross_pl * w - bal * fee_rate_month - expenses * w
        cf = loss_cf.get(k, D(0))
        if net >= 0:
            base = max(D(0), net - cf)
            new_cf[k] = max(D(0), cf - net)
        else:
            base = D(0)
            new_cf[k] = cf - net
        incentive = perf_rate * base
        gp_incentive += incentive
        out[k] = bal + net - incentive
    return out, gp_incentive, new_cf

def european_waterfall(contrib, proceeds, years, pref_rate, carry, catchup=None):
    pref = contrib * ((D(1) + pref_rate) ** years - D(1))
    rem = proceeds
    t1 = min(rem, contrib); rem -= t1
    t2 = min(rem, pref); rem -= t2
    cu_total = D(0)
    if catchup:
        cu_total = min(rem, carry * pref / (catchup - carry))
        rem -= cu_total
    gp_cu = (catchup or D(0)) * cu_total
    lp_cu = cu_total - gp_cu
    lp = t1 + t2 + lp_cu + (D(1) - carry) * rem
    gp = gp_cu + carry * rem
    return {"return_of_capital": t1, "preferred_return": t2,
            "catch_up_total": cu_total, "split_remainder": rem,
            "LP_total": lp, "GP_carry": gp}

def irr_single(invested, received, years):
    return (float(received) / float(invested)) ** (1.0 / years) - 1.0

def hlbv(net_assets, cap_a, cap_b, pref_a, split_a=D("0.5")):
    rem = net_assets
    t1 = min(rem, cap_a + cap_b); rem -= t1
    a = t1 * cap_a / (cap_a + cap_b)
    b = t1 * cap_b / (cap_a + cap_b)
    t2 = min(rem, pref_a); rem -= t2
    a += t2
    a += rem * split_a
    b += rem * (D(1) - split_a)
    return a, b

def subsequent_close(commitments, funded, new_name, new_commitment, rate, days, basis=360):
    total = sum(commitments.values()) + new_commitment
    called = sum(funded.values())
    req = {k: called * c / total for k, c in commitments.items()}
    req[new_name] = called * new_commitment / total
    refunds = {k: funded[k] - req[k] for k in commitments}
    interest = req[new_name] * rate * D(days) / D(basis)
    refund_total = sum(refunds.values())
    share = {k: interest * refunds[k] / refund_total for k in refunds}
    return req, refunds, interest, share

# 1. Monthly allocation
opening = {"X": D(4000000), "Y": D(3000000), "Z": D(1000000)}
caps, carry, cf = monthly_allocation(opening, D(400000), D("0.001"), D(4000),
                                     D("0.20"), {"Z": D(60000)})
print("Monthly allocation")
for k, v in caps.items():
    print(f"  {k}: ending capital {q(v):,.2f}")
print(f"  GP incentive allocation: {q(carry):,.2f}")
print(f"  Z remaining loss carryforward: {q(cf['Z']):,.2f}")
print(f"  Total equity: {q(sum(caps.values()) + carry):,.2f}")

# 2. European waterfall
print(f"Gross IRR: {irr_single(D(100000000), D(200000000), 5):.2%}")
for label, kwargs in [("With 100% catch-up", {"catchup": D(1)}), ("No catch-up", {})]:
    r = european_waterfall(D(100000000), D(200000000), 5, D("0.08"), D("0.20"), **kwargs)
    print(label)
    for k, v in r.items():
        print(f"  {k}: {q(v):,.2f}")
    print(f"  LP net IRR: {irr_single(D(100000000), r['LP_total'], 5):.2%}")

# 3. Carry accrual by hypothetical liquidation
accr = european_waterfall(D(10000000), D(14000000), 2, D("0.08"), D("0.20"), catchup=D(1))
print(f"Accrued carry (hypothetical liquidation): {q(accr['GP_carry']):,.2f}")
print(f"Net assets attributable to LPs: {q(accr['LP_total']):,.2f}")

# 4. HLBV
a0, b0 = hlbv(D(1000000), D(900000), D(100000), D(90000))
a1, b1 = hlbv(D(1200000), D(900000), D(100000), D(90000))
print(f"HLBV income allocated: A {q(a1 - a0):,.2f}, B {q(b1 - b0):,.2f}")

# 5. Subsequent close
commitments = {"A": D(60000000), "B": D(39000000), "GP": D(1000000)}
funded = {"A": D(6000000), "B": D(3900000), "GP": D(100000)}
req, refunds, interest, share = subsequent_close(commitments, funded, "C",
                                                 D(20000000), D("0.08"), 90)
print("Subsequent close")
for k in refunds:
    print(f"  {k}: required {q(req[k]):,.2f}, refund {q(refunds[k]):,.2f}, "
          f"interest {q(share[k]):,.2f}")
print(f"  C: required {q(req['C']):,.2f}")
print(f"  Interest on catch-up: {q(interest):,.2f}")

# 6. Subscription line effect on IRR
no_line = irr_single(D(10000000), D(15000000), 5)
with_line = irr_single(D(11000000), D(15000000), 3)
print(f"No credit line: IRR {no_line:.2%}, multiple {15/10:.2f}x")
print(f"With credit line: IRR {with_line:.2%}, multiple {15/11:.2f}x")
```

**Output**

```plaintext
Monthly allocation
  X: ending capital 4,155,200.00
  Y: ending capital 3,116,400.00
  Z: ending capital 1,048,500.00
  GP incentive allocation: 67,900.00
  Z remaining loss carryforward: 11,500.00
  Total equity: 8,388,000.00
Gross IRR: 14.87%
With 100% catch-up
  return_of_capital: 100,000,000.00
  preferred_return: 46,932,807.68
  catch_up_total: 11,733,201.92
  split_remainder: 41,333,990.40
  LP_total: 180,000,000.00
  GP_carry: 20,000,000.00
  LP net IRR: 12.47%
No catch-up
  return_of_capital: 100,000,000.00
  preferred_return: 46,932,807.68
  catch_up_total: 0.00
  split_remainder: 53,067,192.32
  LP_total: 189,386,561.54
  GP_carry: 10,613,438.46
  LP net IRR: 13.62%
Accrued carry (hypothetical liquidation): 800,000.00
Net assets attributable to LPs: 13,200,000.00
HLBV income allocated: A 145,000.00, B 55,000.00
Subsequent close
  A: required 5,000,000.00, refund 1,000,000.00, interest 20,000.00
  B: required 3,250,000.00, refund 650,000.00, interest 13,000.00
  GP: required 83,333.33, refund 16,666.67, interest 333.33
  C: required 1,666,666.67
  Interest on catch-up: 33,333.33
No credit line: IRR 8.45%, multiple 1.50x
With credit line: IRR 10.89%, multiple 1.36x
```

The last two lines show the subscription-line effect. The fund borrows to make an investment and calls the $10,000,000 two years later together with $1,000,000 of interest cost (5% simple). The LP then funds $11,000,000 for three years instead of $10,000,000 for five. IRR rises from 8.45% to 10.89% while the multiple of invested capital falls from 1.50x to 1.36x.

### Forensic Accounting Perspective

Capital accounts are where valuation, fees, and allocation methodology become investor-level dollars. Because the manager usually prepares or influences the inputs, they are a prime location for misappropriation, preferential treatment, and performance overstatement.

#### Red Flags and Procedures

| Red flag | Possible scheme | Procedure |
| --- | --- | --- |
| Sum of capital accounts does not tie to net assets | Misstated NAV or hidden positions | Recompute capital roll-forwards from source records and tie to the trial balance and custodian statements |
| Returns that are unusually smooth with few down months | Fabricated or smoothed performance (Ponzi-type pattern) | Test serial correlation and volatility, compare to benchmarks, and confirm positions directly with prime brokers and custodians |
| Contributions on capital accounts not traceable to bank deposits | Fictitious or round-trip capital | Bank tracing from investor to fund account, with confirmation from the investor |
| Distributions funded by new capital calls or subscriptions rather than realized proceeds | Ponzi structure or capital recycling | Prepare a source-and-use schedule by date and compare distributions to realized proceeds and income |
| Management fee base differs from the agreement, or fees charged after the investment period on the wrong base | Fee overcharging | Recompute $F = r \times B$ by period and compare to amounts charged |
| Fee offsets (transaction, monitoring, and director fees) not applied | Hidden fee income | Inspect portfolio-company agreements and fee receipts at the manager |
| Preferred return computed on the wrong dates, rate, or compounding | Carry overpayment | Rebuild the waterfall from the agreement and compare to the GP's distributions |
| Carry distributed before LPs received capital and pref (in a whole-fund waterfall) | Early carry and clawback exposure | Test each distribution against cumulative tier balances, and evaluate escrow and clawback capacity |
| Different investors receive different fee or redemption terms without disclosure | Undisclosed side letters | Obtain all side letters and test most-favored-nation provisions |
| Valuation marks stale or unsupported for illiquid assets | Overstated NAV to earn fees or attract capital | Obtain valuation memos and third-party support, and compare to subsequent sales |
| Allocation method changes (interim closing vs. average capital) or mid-period flows treated inconsistently | Shifting profit to favored investors | Reperform allocations under the agreement's stated method |
| Trade allocations favor certain accounts (cherry-picking) | Moving gains to favored funds | Compare per-account returns on same-day trades |
| Subscription line borrowings with delayed capital calls | Inflated IRR | Compare IRR and multiple, and review borrowing agreements and call timing |
| Distributions made while liabilities exceed asset fair value | Unlawful distribution, voidable transfer | Perform a solvency analysis at each distribution date, and review the applicable distribution-limit statute |
| Commingling of personal and fund funds, or undercapitalization of a single-member LLC | Support for veil piercing | Review bank activity, formalities, and intercompany balances |
| Missing or opaque beneficial-ownership information on investors | Concealed related parties or sanctioned persons | Verify KYC files. Reporting rules under the Corporate Transparency Act have been changing, so confirm current status [Unverified] |

#### Recomputation Tests

**Tie-out test:**

$$\Delta_{\text{NAV}} = \left(\sum_i K_i + \text{GP balances}\right) - \left(\text{Total assets} - \text{Total liabilities}\right)$$

A non-zero $\Delta_{\text{NAV}}$ requires explanation before any other test is relied on.

**Fee recomputation:**

$$\hat{F}_t = r_t \cdot B_t \cdot \frac{d}{360}$$

where $d$ is the days in the period and the day-count convention follows the agreement. Compare $\hat{F}_t$ to the amount charged.

**Source-and-use test for distributions:**

$$D_t \le \text{Realized proceeds}_t + \text{Current income}_t - \text{Expenses}_t - \text{Reserves}_t$$

Distributions exceeding the right side suggest return of capital funded by new money.

**Cash-to-capital test for contributions:**

$$\Delta_i = C_i^{\text{books}} - C_i^{\text{bank}}$$

**Example: Allocation Method Comparison**

In the earlier mid-period flow example, the weighted-average method moved $16,666.67 of profit from investor P to investor Q relative to an interim closing. If the agreement requires an interim closing and the administrator used the average-capital convention (or vice versa), the forensic accountant quantifies the shift per investor, determines who benefited, and checks whether the benefited investor is related to the manager.

**Example: Misallocated Performance Fee**

Using the monthly allocation example, suppose the books charge Z the 20% incentive on its full $48,500 net profit ($9,700), ignoring the loss carryforward.

|  | Contract | Booked | Variance |
| --- | --- | --- | --- |
| Z incentive allocation | $0 | $9,700 | +$9,700 overcharge |
| GP incentive total | $67,900 | $77,600 | +$9,700 |

Z's capital is understated by $9,700 and the GP's is overstated by the same amount. The forensic accountant checks the high-water mark schedule and the fund's historical NAV for Z, and whether the error recurs across investors.

**Documents to obtain:** the executed operating agreement or LPA and all amendments, side letters, subscription documents, capital call and distribution notices, investor statements, administrator capital account ledgers, bank and custodian statements, valuation policies and supporting memos, fee calculations, K-1s and the tax capital workpapers, credit facility agreements, GP and manager financial statements, and correspondence on allocations and valuations.

### Common Errors

- Treating GAAP capital, §704(b) capital, tax capital, and outside basis as interchangeable.
- Allocating income by ownership percentage when the agreement uses a waterfall or a high-water mark.
- Charging a performance allocation on gains that merely recover a prior loss below the high-water mark.
- Using a different mid-period allocation convention from the one in the agreement.
- Accruing carried interest on a simple percentage of unrealized profit instead of a hypothetical liquidation under the waterfall.
- Starting the carry before the preferred return is satisfied (whole-fund waterfall), or omitting the catch-up when required.
- Computing the preferred return as simple interest when the agreement requires compounding, or the reverse.
- Forgetting to true-up earlier investors at a subsequent closing.
- Failing to book up capital accounts at an admission, redemption, or grant of an interest, which shifts value between members.
- Omitting a DRO or QIO and then allocating losses that create deficits.
- Applying the traditional method without noticing the ceiling-rule distortion.
- Allowing distributions that violate statutory limits when liabilities exceed fair value of assets.
- Recording unfunded commitments as assets, or omitting them from disclosures.

**Conclusion**

LLC and fund capital accounts record who owns what, at which measurement basis, and under which allocation rules. The accounting task is to keep four views of capital consistent: fair-value capital for investors, §704(b) book capital for the economic-effect rules, tax capital for reporting, and outside basis for each member's tax position. Open-ended funds revolve around timing, high-water marks, and equalization. Closed-end funds revolve around commitments, true-ups, waterfalls, and clawbacks. Because managers influence valuation, fees, allocation conventions, and distribution sourcing, forensic work starts with the tie-out of capital accounts to net assets and the independent rebuild of fees, waterfalls, and contributions from the agreement and bank records.

**Related Topics**

- Master-feeder, parallel fund, and blocker structures and their capital account effects
- Fund of funds accounting and the NAV practical expedient
- Side pockets, gates, and liquidating trusts
- Investor-level IRR, MOIC, and the effect of subscription credit facilities
- Valuation of illiquid investments and Level 3 fair value testing
- Tax basis capital reporting, §754 elections, and §743(b) adjustments
- Section 1061 carried interest rules and fee waiver arrangements
- Ponzi schemes and fraudulent NAV reporting in private funds
- Partnership liquidation and installment distributions
- Veil piercing, fraudulent transfers, and insolvency of LLCs