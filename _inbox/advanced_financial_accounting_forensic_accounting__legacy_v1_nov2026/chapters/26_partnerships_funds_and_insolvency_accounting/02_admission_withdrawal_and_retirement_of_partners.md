## Admission, Withdrawal, and Retirement of Partners


### Overview

A change in the membership of a partnership (admission, withdrawal, retirement, or death) ends the old ownership relationship and starts a new one, even when the business continues without interruption. The accounting task is to measure what each partner is entitled to at the change date, move the correct amounts between **partner capital accounts**, and record any cash, notes, or other consideration paid.

Two concepts recur throughout. The **bonus method** reallocates capital among partners and leaves total capital unchanged. The **goodwill method** recognizes implied goodwill, which raises total capital.

**Key Points**

- A new partner can enter by **purchasing an existing partner's interest** (a personal transaction between individuals) or by **investing in the partnership** (a transaction with the entity).
- On a **purchase**, the entity only transfers capital between accounts. The price the buyer pays the seller never reaches the partnership's books.
- On an **investment**, total partnership assets increase, and the new partner's capital credit may equal, exceed, or fall short of the amount invested.
- A **retirement or withdrawal** requires a cutoff date, income allocation to that date, an agreed revaluation (if any), and a settlement computed under the agreement.
- Whenever the amount paid or credited differs from book capital, the difference is settled by a **bonus** or by **goodwill** (or by asset revaluation).
- The price implied by each transaction is the evidence a forensic accountant tests for consistency across the entity's history.

### Legal and Reporting Framework

| Concept | Typical rule | Note |
| --- | --- | --- |
| Consent to admission | All existing partners must consent unless the agreement says otherwise | Admission without consent is a red flag |
| Dissolution vs. dissociation | Older statutes (UPA 1914) treat a change in membership as dissolution. RUPA (1997) uses **dissociation** and a mandatory buyout, so the business continues | Jurisdiction-specific; verify the governing statute |
| Buyout price (RUPA §701(b)) | Amount distributable if all assets were sold at the greater of liquidation value or going-concern value, plus interest from dissociation | Applies absent an agreed formula |
| Liability of an incoming partner for prior obligations | Generally limited to partnership property or the capital invested (RUPA §306(b); Philippine Civil Code Art. 1826) | Verify the current statute and any contrary stipulation |
| Liability of a departing partner | Remains liable for obligations incurred before departure, and for later obligations if third parties lack notice | Notice and release are evidence in disputes |

**Reporting framework notes**

- U.S. GAAP and IFRS contain no dedicated standard for these events. Recognizing goodwill or revaluing assets to fair value on a change in ownership is generally **not supported in general-purpose statements** absent a business combination. The bonus method is the safer default there. Goodwill and revaluation are common in tax-basis or other special-purpose statements.
- Under IFRS (IAS 32), partner interests may be classified as liabilities unless the puttable-instrument exception applies. An amount owed to a retired partner is a liability once the obligation is fixed.
- A non-interest-bearing or below-market note issued to a retired partner raises imputed-interest questions (ASC 835-30 under U.S. GAAP). Outcomes depend on the facts.

### Notation

| Symbol | Meaning |
| --- | --- |
| $K_o$ | Total capital of existing partners before admission |
| $I$ | Amount (fair value) invested by the new partner |
| $s$ | Fraction of total capital and profits granted to the new partner |
| $p_j$ | Profit share of partner $j$, expressed as a fraction summing to 1 |
| $K_r$ | Book capital of the retiring partner |
| $P$ | Payment (total settlement) to the retiring partner |

### Admission of a Partner

#### Decision Flow

```mermaid
flowchart TD
    A["New partner to be admitted"] --> B{"Route of admission"}
    B -- "Purchase from existing partner(s)" --> C["Transfer capital between partner accounts"]
    C --> D["Price paid personally; entity books unaffected by price"]
    B -- "Investment in the partnership" --> E["Revalue assets first if agreed"]
    E --> F["Compute old capital, investment, and agreed interest"]
    F --> G{"Compare I/s with K_o/(1-s)"}
    G -- "Equal" --> H["Credit new partner with amount invested"]
    G -- "I/s greater: new partner pays a premium" --> I{"Method"}
    I -- "Bonus" --> J["Credit old partners with bonus, total capital unchanged"]
    I -- "Goodwill" --> K["Record goodwill for old partners, total capital increases"]
    G -- "I/s smaller: new partner receives a benefit" --> L{"Method"}
    L -- "Bonus" --> M["Debit old partners, credit new partner"]
    L -- "Goodwill" --> N["Record goodwill for new partner, total capital increases"]
    H --> O["Update profit ratios and capital schedule"]
    J --> O
    K --> O
    M --> O
    N --> O
    D --> O
```

#### Route 1: Purchase of an Existing Interest

The buyer deals with one or more existing partners directly. The partnership records only a reclassification within equity.

**Example: Purchase of a Fractional Interest**

Partners A and B have capital of $120,000 and $80,000 and share profits 60:40. D buys one-quarter of each partner's interest, paying A $42,000 and B $28,000 personally ($70,000 total).

| Account | Debit | Credit |
| --- | --- | --- |
| A, Capital (25% × $120,000) | $30,000 |  |
| B, Capital (25% × $80,000) | $20,000 |  |
| D, Capital |  | $50,000 |

Results:

- Capital after the entry: A $90,000, B $60,000, D $50,000 (total unchanged at $200,000).
- Profit shares: A gives up 25% of 60% = 15 points and B gives up 25% of 40% = 10 points. The new ratio is A 45%, B 30%, D 25%.
- The price of $70,000 for a 25\% interest implies a business value of $70{,}000 / 0.25 = 280{,}000$ against book capital of $200,000. That $80,000 excess is **not** recorded unless the partners also agree to revalue assets or record goodwill.
- Each seller's personal gain or loss depends on the capital sold and the price received.

If D buys from only one partner, only that partner's capital account is debited, and D's profit share comes out of that partner's share unless the agreement provides otherwise.

#### Route 2: Investment in the Partnership

The new partner contributes cash or other assets to the entity, so total net assets increase. Non-cash contributions are measured at agreed fair value, net of liabilities assumed.

**Pre-admission revaluation (optional):** if assets are carried at amounts far from fair value, the partners may revalue them before admission so that old partners receive the gain or loss in their old profit ratio.

**Example: Revaluation Before Admission**

Land has a book value of $100,000 and a fair value of $130,000. A and B share 60:40.

| Account | Debit | Credit |
| --- | --- | --- |
| Land | $30,000 |  |
| A, Capital |  | $18,000 |
| B, Capital |  | $12,000 |

Capital becomes A $138,000 and B $92,000, totaling $230,000. If D then invests $115,000 for a one-third interest, the total is $345,000 and D's share is $115,000, so no bonus or goodwill arises.

#### Formulas for Investment Admissions

Compare the amount invested with the new partner's proportional share of old capital. The investment is **in line** when:

$$\frac{I}{s} = \frac{K_o}{1-s}$$

**Bonus method** (total capital is old capital plus investment):

$$T = K_o + I, \qquad K_N = sT, \qquad B = K_N - I$$

If $B>0$, the new partner receives a bonus from the old partners, charged in their profit ratio. If $B<0$, the old partners receive a bonus.

**Goodwill to old partners** (new partner pays a premium):

$$T^{*} = \frac{I}{s}, \qquad GW = T^{*} - (K_o + I), \qquad K_N = I$$

**Goodwill to new partner** (new partner brings value beyond cash, or pays a discount):

$$T^{*} = \frac{K_o}{1-s}, \qquad K_N = sT^{*}, \qquad GW = K_N - I$$

Goodwill is credited to old partners in their profit ratio in the first case and to the new partner in the second.

**Example: New Partner Pays a Premium (Capital $200,000, A:B 60:40)**

D invests $130,000 for a one-third interest.

| Item | Bonus method | Goodwill method (old partners) |
| --- | --- | --- |
| Total capital after admission | $330,000 | $130{,}000 / (1/3) = 390{,}000$ |
| D's capital | $110,000 (1/3 × $330,000) | $130,000 |
| Bonus or goodwill | Bonus to old partners $20,000 | Goodwill $60,000 |
| A, Capital after | $132,000 (+$12,000) | $156,000 (+$36,000) |
| B, Capital after | $88,000 (+$8,000) | $104,000 (+$24,000) |

Bonus method entry: Debit Cash $130,000. Credit D, Capital $110,000, A, Capital $12,000, B, Capital $8,000.

Goodwill method entry: Debit Cash $130,000 and Goodwill $60,000. Credit A, Capital $36,000, B, Capital $24,000, D, Capital $130,000.

**Example: New Partner Receives a Benefit (Same Old Capital)**

D invests $40,000 for a 20% interest.

| Item | Bonus method | Goodwill method (new partner) |
| --- | --- | --- |
| Total capital after admission | $240,000 | $200{,}000 / 0.80 = 250{,}000$ |
| D's capital | $48,000 | $50,000 |
| Bonus or goodwill | Bonus to D $8,000 | Goodwill $10,000 to D |
| A, Capital after | $115,200 (−$4,800) | $120,000 |
| B, Capital after | $76,800 (−$3,200) | $80,000 |

Bonus method entry: Debit Cash $40,000, A, Capital $4,800, B, Capital $3,200. Credit D, Capital $48,000.

Goodwill method entry: Debit Cash $40,000 and Goodwill $10,000. Credit D, Capital $50,000.

**Reporting caution:** goodwill credited to a partner for expertise or reputation, without a transaction in which an identifiable business is acquired, is difficult to support in general-purpose statements. Prefer the bonus method there, and use the goodwill method only where the framework and the agreement allow.

#### Admission Checklist

1. Obtain written consent of all partners and the amended agreement.
2. Fix the effective date and perform a cutoff of income, drawings, and accruals.
3. Decide on revaluation of assets and recognition of unrecorded liabilities.
4. Measure the new partner's contribution at fair value.
5. Record the bonus or goodwill entry and reset profit and loss ratios.
6. Notify third parties, and update the capital schedule and tax elections.

### Withdrawal and Retirement of a Partner

#### Routes

| Route | Source of payment | Entity-level effect |
| --- | --- | --- |
| Sale to an outsider | Buyer, personally | Capital transferred to the buyer's account (purchase route) |
| Sale to remaining partners | Remaining partners, personally | Capital transferred to their accounts, profit ratios change |
| Buyout by the partnership | Partnership assets, notes, or both | Total capital decreases by the payment, adjusted for any goodwill recognized |

#### Process

```mermaid
flowchart TD
    A["Retirement or withdrawal agreed or triggered"] --> B["Fix cutoff date and close books to that date"]
    B --> C["Allocate income or loss to date under profit ratios"]
    C --> D["Revalue assets and recognize liabilities if agreed"]
    D --> E["Compute retiring partner's settlement under agreement"]
    E --> F{"Settlement vs. adjusted capital"}
    F -- "Above" --> G{"Method"}
    G -- "Bonus" --> H["Charge excess to remaining partners in relative profit ratio"]
    G -- "Goodwill" --> I["Record goodwill, then pay retiring partner"]
    F -- "Equal" --> J["Pay at book capital"]
    F -- "Below" --> K["Credit remaining partners with the difference"]
    H --> L["Record payment: cash, note, or both"]
    I --> L
    J --> L
    K --> L
    L --> M["Set new profit ratios, update capital schedule and tax filings"]
```

#### Determining the Settlement Amount

The settlement normally comes from the agreement, which may fix a formula, a valuation date, a valuer, and a payment schedule. A general build-up for retiring partner $r$ is:

$$S = K_r + \Pi_r - D_r + R_r + G_r$$

where $\Pi_r$ is the share of income to the cutoff date, $D_r$ is drawings to date, $R_r$ is the share of agreed revaluation, and $G_r$ is the share of agreed goodwill.

**Example: Settlement Build-Up**

C (20% profit share) retires on September 30. A, B, and C share profits 50:30:20 and hold capital of $120,000, $80,000, and $50,000.

| Component | Basis | Amount for C |
| --- | --- | --- |
| Opening capital | Ledger | $50,000 |
| Share of income to date (interim closing) | 20% × $150,000 | $30,000 |
| Drawings to date | Ledger | ($12,000) |
| Revaluation of inventory | 20% × $15,000 unrealized gain | $3,000 |
| Agreed goodwill | 20% × $40,000 | $8,000 |
| **Settlement** |  | **$79,000** |

Settlement terms: $25,000 paid in cash and $54,000 by a note payable in three annual installments of $18,000. Entries:

| Step | Account | Debit | Credit |
| --- | --- | --- | --- |
| Income to date | Income Summary | $150,000 |  |
|  | A, Capital |  | $75,000 |
|  | B, Capital |  | $45,000 |
|  | C, Capital |  | $30,000 |
| Drawings | C, Capital | $12,000 |  |
|  | C, Drawings |  | $12,000 |
| Revaluation | Inventory | $15,000 |  |
|  | A, Capital |  | $7,500 |
|  | B, Capital |  | $4,500 |
|  | C, Capital |  | $3,000 |
| Goodwill | Goodwill | $40,000 |  |
|  | A, Capital |  | $20,000 |
|  | B, Capital |  | $12,000 |
|  | C, Capital |  | $8,000 |
| Settlement | C, Capital | $79,000 |  |
|  | Cash |  | $25,000 |
|  | Notes Payable to C |  | $54,000 |

If the agreement instead requires proration of annual income rather than an interim closing, C's share of income to date changes, and the choice of method affects the settlement.

#### Valuing Goodwill: Excess-Earnings Approach

Many agreements use a formula such as:

$$GW = \frac{\bar{E} - r \cdot NIA}{c}$$

where $\bar{E}$ is average adjusted earnings after reasonable partner compensation, $NIA$ is net identifiable assets, $r$ is the normal rate of return, and $c$ is the capitalization rate. A multiple-of-excess-earnings variant is $GW = n \times (\bar{E} - r \cdot NIA)$.

**Example: Sensitivity of a Goodwill Formula**

Average adjusted earnings are $55,000, net identifiable assets are $250,000, and the normal return is 10% ($25,000). Excess earnings are $30,000.

| Method | Parameter | Goodwill |
| --- | --- | --- |
| Capitalized excess earnings | $c = 20\%$ | $150,000 |
| Multiple of excess earnings | $n = 3$ years | $90,000 |

The two accepted-looking formulas differ by $60,000 (roughly 67% above the lower value). Small changes in the earnings base, partner compensation, or capitalization rate swing the result, so these parameters deserve scrutiny.

#### Settlement Methods: Retirement Above or Below Book

**Example Data**

Capital is A $120,000, B $80,000, and C $50,000 (total $250,000). Profit shares are A 50%, B 30%, C 20%. C retires.

**Case 1: Paid at book value ($50,000).** Debit C, Capital $50,000. Credit Cash $50,000.

**Case 2: Paid $62,000, bonus method.** The $12,000 excess is charged to remaining partners in their relative profit ratio (50:30 = 5:3).

| Account | Debit | Credit |
| --- | --- | --- |
| C, Capital | $50,000 |  |
| A, Capital ($12{,}000 \times 5/8$) | $7,500 |  |
| B, Capital ($12{,}000 \times 3/8$) | $4,500 |  |
| Cash |  | $62,000 |

Remaining capital: A $112,500 and B $75,500 (total $188,000, which equals $250,000 less $62,000).

The bonus charged to the remaining partners is:

$$X_j = (P - K_r)\cdot \frac{p_j}{\sum_{k \ne r} p_k}$$

**Case 3: Paid $62,000, total (full) goodwill method.** The payment implies a value for the entire business, and goodwill is shared among all partners (including C) in the profit ratio:

$$V = \frac{P}{p_r} = \frac{62{,}000}{0.20} = 310{,}000, \qquad GW = V - \sum K = 310{,}000 - 250{,}000 = 60{,}000$$

| Account | Debit | Credit |
| --- | --- | --- |
| Goodwill | $60,000 |  |
| A, Capital (50%) |  | $30,000 |
| B, Capital (30%) |  | $18,000 |
| C, Capital (20%) |  | $12,000 |

C's capital is now $62,000. Pay it out (Debit C, Capital $62,000; Credit Cash $62,000). Remaining capital: A $150,000 and B $98,000.

**Case 4: Paid $62,000, partial (retiring partner's) goodwill method.** Only the retiring partner's share of goodwill is recorded: $GW = P - K_r = 12{,}000$. Debit Goodwill $12,000, credit C, Capital $12,000, then pay $62,000. Remaining capital stays at A $120,000 and B $80,000. This approach recognizes only the purchased portion of goodwill, and many frameworks view the full-goodwill approach as less defensible than the bonus method for general-purpose reporting.

**Case 5: Paid below book ($42,000).** The $8,000 difference is credited to the remaining partners as a bonus.

| Account | Debit | Credit |
| --- | --- | --- |
| C, Capital | $50,000 |  |
| Cash |  | $42,000 |
| A, Capital ($8{,}000 \times 5/8$) |  | $5,000 |
| B, Capital ($8{,}000 \times 3/8$) |  | $3,000 |

Remaining capital: A $125,000 and B $83,000.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 200" width="640" height="200" role="img">
<title>Funding of a 62,000 Retirement Payment, Bonus Method (svg_diagram)</title>
<text x="20" y="26" font-family="sans-serif" font-size="14" font-weight="bold">Funding of a 62,000 Retirement Payment, Bonus Method (svg_diagram)</text>
<text x="20" y="46" font-family="sans-serif" font-size="11">Scale: 1 px = 200 USD</text>
<text x="20" y="86" font-family="sans-serif" font-size="12">Payment</text>
<rect x="100" y="70" width="250" height="26" fill="#4e79a7" />
<rect x="350" y="70" width="37.5" height="26" fill="#f28e2b" />
<rect x="387.5" y="70" width="22.5" height="26" fill="#e15759" />
<text x="420" y="88" font-family="sans-serif" font-size="12">62,000 total</text>
<rect x="100" y="130" width="12" height="12" fill="#4e79a7" />
<text x="118" y="140" font-family="sans-serif" font-size="11">C's book capital 50,000</text>
<rect x="270" y="130" width="12" height="12" fill="#f28e2b" />
<text x="288" y="140" font-family="sans-serif" font-size="11">A's bonus charge 7,500</text>
<rect x="440" y="130" width="12" height="12" fill="#e15759" />
<text x="458" y="140" font-family="sans-serif" font-size="11">B's bonus charge 4,500</text>
</svg>

#### Remaining Partners Buying the Interest

When the continuing partners buy the retiree's interest personally, the entity only reclassifies capital and no entity cash moves.

**Example:** A and B buy C's interest equally for $62,000 in total ($31,000 each, paid personally).

| Account | Debit | Credit |
| --- | --- | --- |
| C, Capital | $50,000 |  |
| A, Capital |  | $25,000 |
| B, Capital |  | $25,000 |

Capital becomes A $145,000 and B $105,000. Each partner's profit share rises by half of C's 20%, so the new ratio is A 60% and B 40%.

The **gaining ratio** of each remaining partner is:

$$g_j = p_j' - p_j$$

Here $g_A = 0.60 - 0.50 = 0.10$ and $g_B = 0.40 - 0.30 = 0.10$. The gaining ratio is used to apportion goodwill or a bonus when partners buy the retiree out in agreed proportions.

#### Special Situations

| Situation | Treatment |
| --- | --- |
| Withdrawing partner has a **capital deficiency** | The partner contributes the shortfall, or it is charged against the remaining partners in their relative profit ratio if the partner cannot pay. Statutory rules and the agreement govern |
| **Installment or deferred payments** | Record a note or loan payable to the retired partner. Consider imputed interest, security, and subordination terms |
| **Contingent payments** (for example, a share of future profits) | Record when the contingency resolves, or per the framework's rules for contingent obligations, and document the formula |
| **Retired partner continues to receive profit share** | Classify as a continuing allocation rather than a buyout. This affects both the books and the tax return |
| **Death of a partner** | Close books at the date of death, credit the estate's account with capital plus accrued income, and settle per the agreement. Life insurance proceeds are used under cross-purchase or entity-purchase arrangements, and the accounting differs by structure |
| **Dispute over valuation** | Statutory default or the agreement's appraisal mechanism governs, often with interest running on the amount owed |

### Capital Schedule After Change

A statement of partners' capital before and after each change keeps the continuing record reconcilable.

|  | A | B | C | D | Total |
| --- | --- | --- | --- | --- | --- |
| Capital before admission | $120,000 | $80,000 |  |  | $200,000 |
| Bonus to old partners | $12,000 | $8,000 |  |  | $20,000 |
| D's credit |  |  |  | $110,000 | $110,000 |
| **Capital after** | **$132,000** | **$88,000** |  | **$110,000** | **$330,000** |

### Tax Overlay (U.S. Illustration)

| Event | Provision | Key effect |
| --- | --- | --- |
| Sale of interest to buyer | IRC §741, §751 | Gain or loss is generally capital, but "hot assets" (unrealized receivables, inventory) create ordinary income |
| Buyer's outside basis | IRC §742 | Cost basis, plus the buyer's share of partnership liabilities |
| Inside basis adjustment for buyer | IRC §743(b) | Applies only if a §754 election is in effect or there is a substantial built-in loss |
| Contribution on admission | IRC §721, §704(c) | No recognition on contribution. Built-in gain or loss is allocated back to the contributor |
| Book-up of capital accounts at admission | Treas. Reg. §1.704-1(b)(2)(iv)(f) | Revaluation creates reverse §704(c) layers |
| Liquidation of retiring partner's interest | IRC §736 | Splits payments between §736(b) (for the partner's property interest) and §736(a) (distributive share or guaranteed payment) |
| Taxable year of retiring partner | IRC §706(c)(2)(A) | The partnership year closes for a partner whose entire interest terminates |
| Liabilities | IRC §752 | Change in share of liabilities is a deemed contribution or distribution |

**Example: Sale of an Interest and Basis Adjustment**

Assume C's outside basis is $55,000 (capital $50,000 plus a 20% share of $25,000 of partnership liabilities, or $5,000). C sells the interest to an outsider for $62,000 in cash, and the buyer takes over C's $5,000 liability share.

| Item | Amount |
| --- | --- |
| Amount realized ($62,000 + $5,000 liability relief) | $67,000 |
| Less: outside basis | ($55,000) |
| Gain (before splitting out §751 amounts) | $12,000 |

With a §754 election, the buyer's basis of $67,000 exceeds the buyer's share of inside basis ($55,000), so a positive §743(b) adjustment of $12,000 is available. It is allocated to the partnership's assets and affects only that buyer. In a retirement settlement, goodwill or capital-intensive-business status can change the §736 classification. Rules differ by jurisdiction and change over time, so verify current law before applying.

### Implementation Script

The following Python functions reproduce the investment and retirement calculations. They use `decimal.Decimal` to avoid binary floating-point rounding, and the behavior of other numeric types may vary.

```python
from decimal import Decimal as D, ROUND_HALF_UP

CENT = D("0.01")

def q(x):
    return x.quantize(CENT, rounding=ROUND_HALF_UP)

def split(amount, ratios):
    """Allocate amount by ratio weights; any rounding residual goes to the first key."""
    total = sum(ratios.values())
    out = {k: q(amount * v / total) for k, v in ratios.items()}
    first = next(iter(out))
    out[first] += amount - sum(out.values())
    return out

def admit_by_investment(capitals, ratios, investment, share, method):
    old_total = sum(capitals.values())
    caps = dict(capitals)
    if method == "bonus":
        new_cap = q(share * (old_total + investment))
        bonus = new_cap - investment          # >0: old partners give; <0: old partners receive
        for k, v in split(bonus, ratios).items():
            caps[k] -= v
        entry = {"bonus_to_new_partner": bonus}
    elif method == "goodwill_old":
        implied_total = investment / share
        gw = q(implied_total - (old_total + investment))
        if gw < 0:
            raise ValueError("Negative goodwill: use the bonus method or write down assets")
        for k, v in split(gw, ratios).items():
            caps[k] += v
        new_cap = investment
        entry = {"goodwill": gw}
    elif method == "goodwill_new":
        implied_total = old_total / (1 - share)
        new_cap = q(share * implied_total)
        gw = new_cap - investment
        entry = {"goodwill": gw}
    else:
        raise ValueError(method)
    caps["NEW"] = new_cap
    return caps, entry

def retire(capitals, ratios, retiring, payment, method):
    caps = dict(capitals)
    book = caps[retiring]
    remaining = {k: v for k, v in ratios.items() if k != retiring}
    if method == "bonus":
        diff = payment - book                 # >0: remaining partners bear; <0: they gain
        for k, v in split(diff, remaining).items():
            caps[k] -= v
        entry = {"bonus_to_retiring_partner": diff}
    elif method == "goodwill_full":
        retiring_share = ratios[retiring] / sum(ratios.values())
        implied_value = payment / retiring_share
        gw = q(implied_value - sum(capitals.values()))
        if gw < 0:
            raise ValueError("Negative goodwill: use the bonus method or write down assets")
        for k, v in split(gw, ratios).items():
            caps[k] += v
        assert caps[retiring] == payment, "retiring capital must equal payment"
        entry = {"goodwill_recognized": gw}
    elif method == "goodwill_partial":
        gw = payment - book
        caps[retiring] += gw
        entry = {"goodwill_recognized": gw}
    else:
        raise ValueError(method)
    del caps[retiring]
    return caps, entry

def show(title, caps, entry):
    print(title)
    print("  capitals:", ", ".join(f"{k}={v:,.2f}" for k, v in caps.items()))
    print("  entry:   ", ", ".join(f"{k}={v:,.2f}" for k, v in entry.items()))

third = D(1) / D(3)
old = {"A": D("120000"), "B": D("80000")}
old_ratio = {"A": D("60"), "B": D("40")}

show("Admit: invest 130,000 for 1/3, bonus method",
     *admit_by_investment(old, old_ratio, D("130000"), third, "bonus"))
show("Admit: invest 130,000 for 1/3, goodwill to old partners",
     *admit_by_investment(old, old_ratio, D("130000"), third, "goodwill_old"))
show("Admit: invest 40,000 for 20%, bonus method",
     *admit_by_investment(old, old_ratio, D("40000"), D("0.20"), "bonus"))
show("Admit: invest 40,000 for 20%, goodwill to new partner",
     *admit_by_investment(old, old_ratio, D("40000"), D("0.20"), "goodwill_new"))

three = {"A": D("120000"), "B": D("80000"), "C": D("50000")}
three_ratio = {"A": D("50"), "B": D("30"), "C": D("20")}
for method, pay in [("bonus", "62000"), ("goodwill_full", "62000"),
                    ("goodwill_partial", "62000"), ("bonus", "42000")]:
    show(f"Retire C: paid {int(pay):,}, {method}",
         *retire(three, three_ratio, "C", D(pay), method))
```

**Output**

```plaintext
Admit: invest 130,000 for 1/3, bonus method
  capitals: A=132,000.00, B=88,000.00, NEW=110,000.00
  entry:    bonus_to_new_partner=-20,000.00
Admit: invest 130,000 for 1/3, goodwill to old partners
  capitals: A=156,000.00, B=104,000.00, NEW=130,000.00
  entry:    goodwill=60,000.00
Admit: invest 40,000 for 20%, bonus method
  capitals: A=115,200.00, B=76,800.00, NEW=48,000.00
  entry:    bonus_to_new_partner=8,000.00
Admit: invest 40,000 for 20%, goodwill to new partner
  capitals: A=120,000.00, B=80,000.00, NEW=50,000.00
  entry:    goodwill=10,000.00
Retire C: paid 62,000, bonus
  capitals: A=112,500.00, B=75,500.00
  entry:    bonus_to_retiring_partner=12,000.00
Retire C: paid 62,000, goodwill_full
  capitals: A=150,000.00, B=98,000.00
  entry:    goodwill_recognized=60,000.00
Retire C: paid 62,000, goodwill_partial
  capitals: A=120,000.00, B=80,000.00
  entry:    goodwill_recognized=12,000.00
Retire C: paid 42,000, bonus
  capitals: A=125,000.00, B=83,000.00
  entry:    bonus_to_retiring_partner=-8,000.00
```

### Forensic Accounting Perspective

Changes in membership are high-risk events because they fix valuations that determine who gains and who loses, and because documentation is often created after the fact.

#### Red Flags and Procedures

| Red flag | Possible scheme | Procedure |
| --- | --- | --- |
| Admission or withdrawal date differs from the signed agreement, or the agreement is backdated | Shifting income or losses to or from a favorable period | Compare document metadata, signature dates, and bank activity to the claimed cutoff |
| Assets undervalued or liabilities overstated just before a partner exits | Squeezing out a retiring partner or understating the buyout | Obtain independent appraisals, and review accruals and reserves recorded near the date |
| Assets overvalued or goodwill recorded just before admission | Inflating the incoming partner's required investment or the old partners' capital | Test valuation support and related-party inputs |
| Implied business values differ widely between transactions in the same period | Selective valuation to favor insiders | Compute $V = P/s$ for each transaction and demand explanations |
| Buyout paid through consulting fees, rent, or loans to the retiree | Disguising a distribution or avoiding §736 classification | Trace payments to the agreement, and test for services actually rendered |
| New partner's capital used to pay out a retiring partner | Capital-recycling or Ponzi-type structures where new money funds old obligations | Trace the source and use of investor funds, and compare to operating cash flow |
| Retiring partner still allocated profits or still signing | Continuing interest hidden from the books or from creditors | Review K-1s, bank mandates, and contracts after the retirement date |
| Unrecorded liabilities at admission or exit | Incoming partner or retiree bears hidden risk | Search for unrecorded liabilities, subsequent disbursements, and legal claims |
| Capital accounts do not reconcile after the change | Errors or manipulation | Roll forward each partner's capital through the event |
| Non-interest-bearing note to the retiree with no support | Hidden interest or hidden discount | Review terms, security, and imputed interest |

#### Implied-Valuation Test

Every admission or buyout contains an implied value for 100% of the business:

$$V = \frac{P}{s}$$

**Example: Inconsistent Valuations**

| Transaction | Payment | Interest | Implied value |
| --- | --- | --- | --- |
| Admission of D | $130,000 | 1/3 | $390,000 |
| Retirement of C, 14 months later | $62,000 | 20\% | $310,000 |

The implied value dropped $80,000 (about 20.5%). Without a documented decline in earnings or assets, a forensic accountant would ask who negotiated each price, whether the parties were related, which valuation evidence was used, and who benefited from the lower figure.

#### Recomputation Tests

For each affected partner $i$, test the capital roll-forward across the event:

$$\Delta_i = K_{i,\text{after}} - \left(K_{i,\text{before}} + \text{allocated income} + \text{revaluation} + \text{goodwill or bonus} - \text{drawings} - \text{settlement}\right)$$

A non-zero $\Delta_i$ needs explanation. Also recompute the retiring partner's settlement from the agreement, and compare the recorded payment, the tax return (Form 1065 and K-1), and bank evidence.

**Documents to obtain:** the original and amended partnership agreements, written consents, valuation reports, board or partner minutes, closing trial balances at the cutoff date, bank statements, notes and installment schedules, K-1s and Form 8308 (where applicable), and communications between the partners about price.

### Common Errors

- Recording the price a buyer pays an existing partner in the partnership's books.
- Applying a bonus or goodwill adjustment using the wrong ratio. The old profit ratio applies to adjustments in favor of old partners, and the **relative** ratio of remaining partners applies to a retirement bonus.
- Spreading a retirement bonus across all partners, including the retiree, rather than only the remaining partners.
- Computing the full-goodwill figure from the retiring partner's percentage of capital instead of profit share.
- Recognizing goodwill in general-purpose statements without a supportable framework basis.
- Omitting income and drawings to the cutoff date before computing the settlement.
- Treating the incoming partner's contribution at the contributor's carrying amount instead of agreed fair value.
- Forgetting to update profit and loss ratios after the change.
- Ignoring outside basis, §754 elections, and §736 classification when preparing the tax filing.

**Conclusion**

Admission, withdrawal, and retirement all turn on the same question: what is each partner's interest worth at the change date, and how are differences between that value and book capital settled? A purchase changes only who holds capital. An investment changes total capital and requires a choice among equal credit, bonus, and goodwill. A retirement requires a cutoff, an income allocation, an agreed settlement formula, and a method for any excess or shortfall. Because each step depends on a valuation or a judgment that insiders can influence, forensic work centers on timing, valuation consistency, and reconciliation of capital accounts, cash, and tax filings.

**Related Topics**

- Partnership formation, capital contributions, and profit allocation
- Partnership liquidation and the safe payments schedule
- Partner capital deficiency and loss absorption in liquidation
- Death of a partner and buy-sell agreements (cross-purchase vs. entity-purchase)
- Valuation of partnership interests: discounts, control, and marketability
- Tax basis capital reporting, §754 elections, and §743(b) adjustments
- Fund investor admission, redemption, and equalization
- Partnership insolvency and treatment of partner claims