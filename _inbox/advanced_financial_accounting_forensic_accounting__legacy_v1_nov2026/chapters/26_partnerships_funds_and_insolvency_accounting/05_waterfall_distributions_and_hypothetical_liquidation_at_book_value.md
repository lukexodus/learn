## Waterfall Distributions and Hypothetical Liquidation at Book Value


### Overview and Scope

Partnerships, LLCs, investment funds, and joint ventures often distribute cash in contractually defined priorities rather than in proportion to ownership. A **distribution waterfall** is the ordered set of tiers that governs who receives cash, in what sequence, and in what proportion. **Hypothetical Liquidation at Book Value (HLBV)** is a balance-sheet approach that allocates an entity's GAAP income or loss to its investors by measuring how each investor's claim on net book assets changes over a period.

The two concepts are linked. The waterfall defines the rules of the claim, and HLBV applies those rules at each reporting date to measure the economic result. Both are central to forensic accounting, because they involve contract interpretation, sensitive timing, and manipulable inputs such as valuations, hurdle balances, and expense allocations.

This reference covers:

- Waterfall mechanics, formulas, and variants
- The HLBV procedure, its properties, and its alternatives
- Worked numerical examples, including a Python implementation
- Partnership liquidation and insolvency priorities
- Presentation and disclosure
- Forensic red flags and reperformance procedures

### Core Terminology

| Term | Definition |
| --- | --- |
| Capital account | A running record of a partner's or member's equity: contributions plus allocated income, less distributions and allocated losses |
| Unreturned capital | Contributed capital not yet repaid through distributions |
| Preferred return (hurdle) | A priority return on unreturned capital, simple or compounded, paid before the sponsor shares in profits |
| GP catch-up | A tier directing most or all cash to the GP after the preferred return, until the GP holds its agreed share of cumulative profit |
| Carried interest (promote) | The GP or sponsor's disproportionate share of profits, earned after hurdles are met |
| Clawback | An obligation of the GP to return previously received carry if cumulative distributions show it was overpaid |
| Deficit restoration obligation (DRO) | A partner's obligation to contribute cash to cover a negative capital account on liquidation |
| Qualified income offset (QIO) | A tax allocation provision that allocates income to a partner whose capital account unexpectedly goes negative |
| Flip date | The date or event after which cash and income sharing percentages change (common in tax equity structures) |
| HLBV | Hypothetical Liquidation at Book Value: allocation of income by the change in each investor's claim on net book assets |
| HLFV | Hypothetical liquidation at fair value (NAV), used for carried interest accruals in investment funds |
| NCI | Noncontrolling interest in a consolidated subsidiary |

### Authoritative Guidance and Where It Applies

**US GAAP**

- **Equity method (ASC 323):** The investor recognizes its share of investee earnings or losses. ASC 323-10-35 requires recognition consistent with the investor's economic interest. When the investee's capital structure is complex, ownership percentage may not represent that interest.
- **Real estate ventures (ASC 970-323-35-17):** This paragraph is commonly cited for allocating results based on the contractual cash-distribution and liquidation provisions. "HLBV" is a practice term and is not a method defined by name in the Codification.
- **Noncontrolling interests (ASC 810-10-45):** Net income is attributed to the parent and the NCI in a manner consistent with the substantive contractual arrangements. HLBV is widely used for NCI in tax equity partnerships, including those of US renewable energy developers.
- **Losses beyond basis (ASC 323-10-35-19 and following):** Equity method losses generally stop when the investment reaches zero, unless the investor has guaranteed obligations or is committed to provide further support.
- **Other-than-temporary impairment (ASC 323-10-35-32):** The investor tests the investment for impairment.
- **Tax credit structures (ASU 2023-02):** This update expanded the proportional amortization method, previously limited to low-income housing tax credit investments, to other qualifying tax credit structures. HLBV remains relevant for structures that do not qualify or where the election is not made.
- **Investment companies (ASC 946):** Performance-based incentive allocations are generally computed as if the fund liquidated at NAV on the reporting date (HLFV).
- **Disclosure:** ASC 272 (limited liability entities), ASC 323-10-50, and SEC Regulation S-X Rules 3-09 and 4-08(g) for summarized investee financial information.

**IFRS**

- IFRS has no HLBV-specific guidance. IAS 28 requires the investor's share of profit or loss, and IFRS 10 (paragraphs B94 and following) attributes profit or loss to NCI.
- Whether HLBV-like attribution is acceptable depends on how "present ownership interests" and the substance of the instruments are interpreted [Inference]. Practice varies.

**Verification note:** Paragraph-level references should be confirmed against the current FASB Codification, because numbering and amendments change.

### Distribution Waterfall Mechanics

#### Standard Four-Tier Structure

A private equity-style waterfall with a whole-fund (European) design typically has four tiers:

1. **Return of capital:** 100% to LPs (pro rata to unreturned capital) until all contributed capital is returned.
2. **Preferred return:** 100% to LPs until they receive the hurdle rate (for example, 8% per annum) on unreturned capital.
3. **GP catch-up:** A defined percentage (often 100%) to the GP until the GP has received the target carry percentage of cumulative profit distributions.
4. **Carried interest split:** Remaining cash split, for example 80% LP and 20% GP.

#### Key Formulas

Compounded preferred return on capital $K$ at annual rate $i$ for $n$ years with no interim distributions:

$$P = K\left[(1+i)^{n} - 1\right]$$

Size of the catch-up tier, where $c$ is the carry percentage, $r$ is the GP's share of catch-up cash ($r > c$), and $P$ is the preferred return distributed:

$$D = \frac{c \cdot P}{r - c}$$

The GP receives $r \cdot D$ and the LPs receive $(1-r) \cdot D$. With a 100% catch-up this simplifies to $D = \frac{cP}{1-c}$.

For multi-hurdle structures, the hurdle balance for an IRR threshold $h$ evolves as:

$$B_t = B_{t-1}(1+h)^{\Delta t} + C_t - D_t^{LP}$$

where $C_t$ is capital contributed and $D_t^{LP}$ is cash distributed to LPs in the period. The hurdle is cleared when $B_t = 0$. This is equivalent to the LP cash flows having an IRR of $h$:

$$\sum_{t=0}^{T} \frac{CF_t}{(1+h)^{t}} = 0$$

#### Waterfall Variants

| Feature | European (whole-fund) | American (deal-by-deal) |
| --- | --- | --- |
| Carry trigger | After all capital plus pref returned on the entire fund | After each realized deal returns its capital (and sometimes pref and prior losses) |
| GP timing | Later | Earlier |
| Clawback risk | Lower | Higher |
| Complexity | Lower | Higher (loss carryforwards, write-down provisions) |

Other common provisions include:

- **Multi-tier promotes:** In real estate joint ventures, the sponsor's promote steps up (for example 10%, 20%, 30%) as LP IRR crosses 8%, 12%, and 15%.
- **Tax distributions:** Interim distributions to cover partners' tax liabilities, usually treated as advances against later waterfall amounts.
- **Clawback and escrow:** The GP returns excess carry at fund end, often capped at after-tax carry received. Some agreements hold back a percentage of carry in escrow.
- **Interim lookbacks:** Periodic tests of whether cumulative distributions still satisfy the waterfall.
- **Recycling provisions:** Proceeds that may be reinvested rather than distributed, which change the hurdle and unreturned capital balances.

#### Process Diagram

```mermaid
flowchart TD
    A["Distributable cash"] --> T1["Tier 1: Return of contributed capital to LPs"]
    T1 --> T2["Tier 2: Preferred return to LPs"]
    T2 --> T3["Tier 3: GP catch-up"]
    T3 --> T4["Tier 4: Carried interest split, e.g. 80/20"]
    T4 --> CB{"Whole-fund lookback test"}
    CB -- "Carry overpaid" --> GIVE["GP returns excess carry: clawback"]
    CB -- "No excess" --> FINAL["Distributions final"]
```

#### Tier Allocation Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" role="img" aria-label="Waterfall tier allocation of a 16.0M distribution">
<title>Waterfall Tier Allocation of USD 16.0M Distribution (svg_diagram)</title>
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Waterfall Tier Allocation of USD 16.0M Distribution (svg_diagram)</text>
<text x="50" y="52" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#444444">0</text>
<text x="750" y="52" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">16.0M</text>
<rect x="50" y="60" width="437.5" height="60" fill="#4e79a7" />
<rect x="487.5" y="60" width="113.6" height="60" fill="#59a14f" />
<rect x="601.1" y="60" width="28.4" height="60" fill="#e15759" />
<rect x="629.5" y="60" width="120.5" height="60" fill="#f28e2b" />
<text x="268.75" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Tier 1: Return of capital</text>
<text x="268.75" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">10.00M (LP)</text>
<text x="544.3" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Tier 2</text>
<text x="544.3" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2.60M (LP)</text>
<text x="689.75" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Tier 4</text>
<text x="689.75" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2.75M (80/20)</text>
<line x1="615.3" y1="120" x2="615.3" y2="150" stroke="#e15759" stroke-width="1.5" />
<text x="625" y="168" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#e15759">Tier 3: GP catch-up, 0.65M (GP)</text>
<text x="50" y="215" text-anchor="start" font-family="Arial, sans-serif" font-size="13" fill="#222222">LP total: 14.80M (10.00M + 2.60M + 2.20M)</text>
<text x="50" y="237" text-anchor="start" font-family="Arial, sans-serif" font-size="13" fill="#222222">GP total: 1.20M (0.65M + 0.55M), which equals 20% of the 6.0M fund profit</text>
</svg>

### Worked Example: Whole-Fund Waterfall

**Example**

A fund has LP contributed capital of $10,000,000 and is liquidated at the end of Year 3 with a single distribution. The terms are an 8% compounded preferred return, a 100% GP catch-up, and 80/20 carried interest split.

- Preferred return due: $P = 10{,}000{,}000 \times (1.08^3 - 1) = \$2{,}597{,}120$
- Catch-up tier size: $D = \frac{0.20 \times 2{,}597{,}120}{1 - 0.20} = \$649{,}280$

For a $16,000,000 distribution:

1. Tier 1: $10,000,000 to LPs, leaving $6,000,000.
2. Tier 2: $2,597,120 to LPs, leaving $3,402,880.
3. Tier 3: $649,280 to the GP, leaving $2,753,600.
4. Tier 4: $2,202,880 to LPs (80\%) and $550,720 to the GP (20%).

**Output**

| Distributable | Tier 1 (LP) | Tier 2 (LP) | Tier 3 (GP) | Tier 4 LP | Tier 4 GP | LP total | GP total |
| --- | --- | --- | --- | --- | --- | --- | --- |
| $12,000,000 | $10,000,000 | $2,000,000 | $0 | $0 | $0 | $12,000,000 | $0 |
| $13,000,000 | $10,000,000 | $2,597,120 | $402,880 | $0 | $0 | $12,597,120 | $402,880 |
| $16,000,000 | $10,000,000 | $2,597,120 | $649,280 | $2,202,880 | $550,720 | $14,800,000 | $1,200,000 |
| $20,000,000 | $10,000,000 | $2,597,120 | $649,280 | $5,402,880 | $1,350,720 | $18,000,000 | $2,000,000 |

**Key Points**

- Once the catch-up is complete, the GP holds exactly 20% of cumulative profit ($1,200,000 of $6,000,000 at $16M, and $2,000,000 of $10,000,000 at $20M). This is a useful reasonableness test.
- In the $13M row the catch-up is only partly filled, so the GP holds less than 20% of profit.
- The row-level pattern shows why small changes in the hurdle calculation matter most when distributions fall inside the catch-up zone.

### Worked Example: Deal-by-Deal Waterfall and Clawback

**Example**

A fund with $10,000,000 of LP capital funds two $5,000,000 deals. For simplicity there is no preferred return, the carry is 20%, and the agreement is the unprotected variant that does not net losses from unsold deals.

| Event | Proceeds | Return of capital | Profit (loss) | LP receives | GP receives |
| --- | --- | --- | --- | --- | --- |
| Deal 1 sold (Year 2) | $9,000,000 | $5,000,000 | $4,000,000 | $8,200,000 | $800,000 |
| Deal 2 sold (Year 4) | $3,000,000 | $3,000,000 | ($2,000,000) | $3,000,000 | $0 |
| Cumulative | $12,000,000 | $8,000,000 | $2,000,000 | $11,200,000 | $800,000 |

- Entitled carry on whole-fund profit is $0.20 \times 2{,}000{,}000 = \$400{,}000$.
- Excess carry received is $800,000 − $400,000 = **$400,000**, which is the clawback obligation.
- After clawback, LPs hold $11,600,000 and the GP holds $400,000.

**Accounting consequence:** The GP should maintain a clawback liability (or constrain accrued carry) when interim distributions exceed the carry implied by a liquidation of the fund on the reporting date.

### Carried Interest Accrual by Hypothetical Liquidation at Fair Value

A fund reporting under investment company accounting accrues carried interest each period as if it liquidated at reported NAV. Using the whole-fund terms above:

| Reported NAV (distributable) | Carry accrued |
| --- | --- |
| $16,000,000 | $1,200,000 |
| $13,000,000 | $402,880 |
| $12,000,000 | $0 |

If NAV falls from $16M to $13M, the accrued carry reverses by $797,120. This is why overstated valuations directly overstate carry income, which is a forensic risk addressed later.

### Hypothetical Liquidation at Book Value

#### Rationale

Allocating entity income by ownership percentage fails when:

- Distribution priorities differ from ownership percentages (preferred returns, promotes, flips).
- Income recognized by the entity is not distributable in the same proportions as capital contributed.
- Losses may be absorbed disproportionately by one class because of seniority.

HLBV treats each member's share of income as the change in what it would receive if the entity sold all assets at book value, settled liabilities at book value, and distributed the proceeds under the contractual liquidation provisions. Under this approach, the agreement's economics drive earnings.

#### Procedure

```mermaid
flowchart TD
    S1["Step 1: Obtain entity GAAP balance sheet at period end"] --> S2["Step 2: Assume assets realized and liabilities settled at carrying amounts"]
    S2 --> S3["Step 3: Distribute resulting net book assets under the contractual liquidation provisions"]
    S3 --> S4["Step 4: Each investor's hypothetical claim = HLBV at period end"]
    S4 --> S5["Step 5: Compare with HLBV at prior period end"]
    S5 --> S6["Step 6: Adjust for contributions and distributions during the period"]
    S6 --> S7["Step 7: Result = income or loss attributed to the investor"]
    S7 --> S8["Step 8: Layer on basis differences, impairment, and intra-entity items"]
```

#### Core Equations

Income or loss attributed to investor $i$:

$$A_i = HLBV_{i,end} - HLBV_{i,begin} + D_i - C_i$$

where $D_i$ is distributions received and $C_i$ is contributions made during the period.

Two internal consistency checks hold when all net assets are distributable:

$$\sum_i HLBV_{i,end} = NA_{end} \qquad \sum_i A_i = NI_{entity}$$

where $NA_{end}$ is the entity's net book assets and $NI_{entity}$ is the entity's net income for the period.

For an investor with no basis difference, the equity method carrying amount equals its HLBV claim. With an unamortized basis difference $BD_i$:

$$Inv_{i,end} = HLBV_{i,end} + BD_i$$

#### Properties

- **Volatility:** Because HLBV measures the change in a claim, results can be uneven, including income for one investor and loss for another in the same period, even when the entity reports income.
- **Balance-sheet driven:** The income statement result is a by-product of the balance sheet. If book net assets are misstated, every allocation is misstated.
- **Book value, not fair value:** The hypothetical sale uses GAAP carrying amounts. Unrealized gains and losses on assets are not reflected unless they are recorded in book equity.
- **Book is not tax:** The liquidation provisions may reference tax capital accounts (for example, liquidation per positive capital accounts under tax regulations). The HLBV model must still start from GAAP net assets and apply the contract's mechanics.
- **Timing sensitivity:** Contributions and distributions near the period end can shift results between periods.

#### Handling Losses, Negative Capital, and DROs

- When net book assets are insufficient to cover senior claims, the shortfall falls first on the most junior class.
- A member with a **DRO** is assumed in the hypothetical liquidation to contribute cash to cure its deficit, which is then distributed to other members. A member without a DRO cannot be allocated losses beyond its capital in the hypothetical liquidation. The excess is reallocated to other members under the agreement.
- Reallocation of losses to other members can create income recognition in later periods as those members recover.
- Equity method investors generally stop recognizing losses at zero investment unless they have guarantees or funding commitments, so a model should test HLBV results against that floor.

#### Basis Differences, Impairment, and Taxes

- **Basis difference:** If the investor paid more or less than its HLBV claim at acquisition, the difference is allocated to underlying assets and amortized separately. It is not part of the HLBV calculation.
- **Impairment:** An HLBV claim does not substitute for an other-than-temporary impairment test based on fair value.
- **Taxes:** HLBV income is pre-tax. Income tax effects, including tax credits and outside basis differences, are recorded under ASC 740 or the applicable standard.
- **Tax equity flips:** The investor typically receives disproportionate tax benefits (credits and depreciation) and a smaller cash share. HLBV commonly produces front-loaded losses for the tax equity investor, offset by tax benefits recorded elsewhere.

#### HLBV Compared with Alternatives

| Approach | Basis for allocation | Strength | Weakness |
| --- | --- | --- | --- |
| Ownership percentage | Contributed capital or stated percentage | Simple, stable | Ignores preferences and promotes |
| HLBV | Change in claim on book net assets | Reflects contractual economics | Volatile, model-intensive |
| HLFV (hypothetical liquidation at fair value) | Claim on NAV | Matches fair value reporting for funds | Depends on valuation quality |
| Target capital account (tax) | Allocations designed so capital accounts equal liquidation entitlements | Tax-driven, defensible for tax | Tax basis, not GAAP |
| Proportional amortization (ASU 2023-02) | Amortize investment in proportion to tax benefits received | Smooths results, nets with tax line | Available only for qualifying structures |

### Worked Example: HLBV for Two Members with a Preferred Return

**Example**

Entity formation on January 1, Year 1:

- Member A contributes $6,000,000 and Member B contributes $4,000,000, so net book assets are $10,000,000.
- Liquidation and distribution provisions, in order:
  1. To A: unreturned capital plus a cumulative unpaid preferred return of 8% simple per annum on A's $6,000,000 ($480,000 per year).
  2. To B: unreturned capital of $4,000,000.
  3. Remainder: 50% to A and 50% to B.
- Assumption: operating distributions follow the same priorities, so cash first pays accrued preferred return.
- Entity GAAP net income is $1,000,000 in Year 1 and $300,000 in Year 2. A receives a $500,000 distribution at the end of Year 2.

**Year 1 hypothetical liquidation (net book assets $11,000,000):**

| Step | A | B |
| --- | --- | --- |
| Priority 1: capital plus unpaid preferred return | $6,480,000 | n/a |
| Priority 2: capital | n/a | $4,000,000 |
| Remainder $520,000 split 50/50 | $260,000 | $260,000 |
| HLBV at end of Year 1 | $6,740,000 | $4,260,000 |
| HLBV at formation | $6,000,000 | $4,000,000 |
| **Income allocated** | **$740,000** | **$260,000** |

**Year 2 hypothetical liquidation (net book assets $11,000,000 + $300,000 − $500,000 = $10,800,000):**

Unpaid preferred return after Year 2 accrual and payment is $480,000 + $480,000 − $500,000 = $460,000.

| Step | A | B |
| --- | --- | --- |
| Priority 1: $6,000,000 + $460,000 | $6,460,000 | n/a |
| Priority 2: capital | n/a | $4,000,000 |
| Remainder $340,000 split 50/50 | $170,000 | $170,000 |
| HLBV at end of Year 2 | $6,630,000 | $4,170,000 |
| Change from Year 1 HLBV | ($110,000) | ($90,000) |
| Add back distributions | $500,000 | $0 |
| **Income (loss) allocated** | **$390,000** | **($90,000)** |

**Key Points**

- Allocated income sums to entity income in each year ($740,000 + $260,000 = $1,000,000 and $390,000 − $90,000 = $300,000).
- A receives 74% of Year 1 income despite owning 60% of capital, because the preferred return enlarges its claim.
- B records a loss in Year 2 even though the entity earned income, because the preferred return accrual consumes more of the entity's book equity than the entity earned.

**Investor journal entries for Member A (equity method):**

| Date | Account | Debit | Credit |
| --- | --- | --- | --- |
| Year 1 | Investment in LLC | $740,000 |  |
|  | Equity in earnings of LLC |  | $740,000 |
| Year 2 | Investment in LLC | $390,000 |  |
|  | Equity in earnings of LLC |  | $390,000 |
| Year 2 | Cash | $500,000 |  |
|  | Investment in LLC |  | $500,000 |

Member A's investment balance is $6,000,000 + $740,000 + $390,000 − $500,000 = $6,630,000. This agrees to its Year 2 HLBV claim, as expected with no basis difference.

### Python Implementation

The following code reperforms both examples. It is simplified: it ignores negative capital, DROs, multiple hurdle classes, and date-based IRR hurdles. Results depend on the stated assumptions, and floating-point formatting may differ across environments.

```python
def european_waterfall(distributable, contributed_capital, years,
                       pref_rate=0.08, carry=0.20, catchup_rate=1.0):
    """Single-distribution, whole-fund waterfall with compounded annual pref."""
    remaining = distributable
    lp = gp = 0.0

    # Tier 1: return of capital (LP)
    t1 = min(remaining, contributed_capital)
    lp += t1
    remaining -= t1

    # Tier 2: preferred return (LP)
    pref_due = contributed_capital * ((1 + pref_rate) ** years - 1)
    t2 = min(remaining, pref_due)
    lp += t2
    remaining -= t2

    # Tier 3: catch-up. Tier size D = c*P / (r - c)
    if catchup_rate > carry:
        tier3_size = carry * pref_due / (catchup_rate - carry)
        t3 = min(remaining, tier3_size)
        gp += t3 * catchup_rate
        lp += t3 * (1 - catchup_rate)
        remaining -= t3

    # Tier 4: carried interest split
    lp += remaining * (1 - carry)
    gp += remaining * carry
    return lp, gp


for dist in (12_000_000, 13_000_000, 16_000_000, 20_000_000):
    lp, gp = european_waterfall(dist, 10_000_000, 3)
    print(f"Distribution {dist:>12,.0f} | LP {lp:>14,.2f} | GP {gp:>12,.2f}")


def hypothetical_liquidation(net_assets, a_capital, b_capital, a_unpaid_pref):
    """Liquidation order: A capital + unpaid pref, then B capital, then 50/50."""
    remaining = net_assets
    a = min(remaining, a_capital + a_unpaid_pref)
    remaining -= a
    b = min(remaining, b_capital)
    remaining -= b
    a += remaining * 0.5
    b += remaining * 0.5
    return a, b


a_cap, b_cap = 6_000_000, 4_000_000
net_assets = 10_000_000
unpaid_pref = 0.0
hlbv_a, hlbv_b = hypothetical_liquidation(net_assets, a_cap, b_cap, unpaid_pref)

periods = [
    {"year": 1, "net_income": 1_000_000, "dist_a": 0,       "dist_b": 0},
    {"year": 2, "net_income": 300_000,   "dist_a": 500_000, "dist_b": 0},
]

for p in periods:
    unpaid_pref += a_cap * 0.08          # annual accrual of simple pref
    unpaid_pref -= p["dist_a"]           # distributions pay accrued pref first
    net_assets += p["net_income"] - p["dist_a"] - p["dist_b"]
    end_a, end_b = hypothetical_liquidation(net_assets, a_cap, b_cap, unpaid_pref)
    inc_a = end_a - hlbv_a + p["dist_a"]
    inc_b = end_b - hlbv_b + p["dist_b"]
    print(f"Year {p['year']}: HLBV A {end_a:,.0f} | HLBV B {end_b:,.0f} | "
          f"Income A {inc_a:,.0f} | Income B {inc_b:,.0f} | "
          f"Total {inc_a + inc_b:,.0f}")
    hlbv_a, hlbv_b = end_a, end_b
```

**Output**

```text
Distribution   12,000,000 | LP  12,000,000.00 | GP         0.00
Distribution   13,000,000 | LP  12,597,120.00 | GP   402,880.00
Distribution   16,000,000 | LP  14,800,000.00 | GP 1,200,000.00
Distribution   20,000,000 | LP  18,000,000.00 | GP 2,000,000.00
Year 1: HLBV A 6,740,000 | HLBV B 4,260,000 | Income A 740,000 | Income B 260,000 | Total 1,000,000
Year 2: HLBV A 6,630,000 | HLBV B 4,170,000 | Income A 390,000 | Income B -90,000 | Total 300,000
```

### Partnership Liquidation and Insolvency Linkage

HLBV is a periodic, hypothetical version of an actual liquidation. In a real dissolution, the order of claims is:

1. Secured creditors (to the extent of collateral).
2. Administrative expenses and priority unsecured creditors.
3. General unsecured creditors, including partners as creditors for loans.
4. Equity holders under the waterfall or positive capital account balances.

Equity waterfalls operate only after creditors are satisfied. Distributions to equity holders made while the entity is insolvent, or that render it insolvent, can be challenged as fraudulent or voidable transfers (for example, under Bankruptcy Code §548 with its two-year reach-back, and state voidable-transaction statutes). Entity statutes such as the Delaware LLC Act (§18-607) also restrict distributions that leave the entity unable to pay its liabilities. Rules vary by jurisdiction and facts, so legal advice is required.

#### Lump-Sum Liquidation with a Capital Deficiency

**Example**

Partners A, B, and C share profits and losses 50%, 30%, and 20%. Before liquidation, cash is $20,000, other assets are $100,000, and liabilities are $40,000. Capital balances are A $40,000, B $35,000, and C $5,000 (total $80,000). The other assets are sold for $40,000 (a loss of $60,000).

| Step | A | B | C |
| --- | --- | --- | --- |
| Capital before liquidation | $40,000 | $35,000 | $5,000 |
| Loss allocated (50/30/20) | ($30,000) | ($18,000) | ($12,000) |
| Capital after loss | $10,000 | $17,000 | ($7,000) |
| C's deficit absorbed if C is insolvent (50:30) | ($4,375) | ($2,625) | $7,000 |
| Final capital and cash distribution | $5,625 | $14,375 | $0 |

Cash available after paying liabilities is $20,000 ($20,000 + $40,000 − $40,000), which equals $5,625 + $14,375.

Deficit absorption formula for each remaining partner $j$:

$$\text{Share}_j = \text{Deficit} \times \frac{p_j}{\sum_{k \neq \text{deficit partner}} p_k}$$

Textbook treatment absorbs an insolvent partner's deficit in the remaining partners' relative profit and loss ratios. Some jurisdictions and agreements apply other rules, such as capital-ratio sharing.

#### Maximum Loss Absorbable

For a safe installment liquidation, the maximum loss absorbable before a partner's capital goes negative is:

$$MLA_i = \frac{K_i}{p_i}$$

where $K_i$ is the partner's capital balance and $p_i$ is the partner's loss share.

| Partner | Capital | Loss share | MLA |
| --- | --- | --- | --- |
| A | $40,000 | 50\% | $80,000 |
| B | $35,000 | 30\% | $116,667 |
| C | $5,000 | 20\% | $25,000 |

C is the first to go negative, once losses exceed $25,000. In a safe-payment schedule no cash goes to partners ahead of C until C's exposure is covered, so distributions follow the priorities that result from the most conservative loss assumption.

### Presentation and Disclosure

- **Income statement:** Equity in earnings (or NCI attribution) is the HLBV result. Disclose it separately and label the method.
- **Policy disclosure:** State that HLBV is applied, what liquidation provisions drive it, and why ownership percentage does not represent the economics.
- **Balance sheet:** Investment (or NCI) equals the HLBV claim adjusted for basis differences.
- **Summarized financial information:** Provide investee balance sheet and income statement data where required (ASC 323-10-50; Regulation S-X Rules 3-09 and 4-08(g) for registrants).
- **Critical accounting estimates:** Registrants commonly explain period-to-period volatility and assumptions that drive it.
- **Fund carry:** Disclose the carry accrual method, accrued carry balance, and clawback exposure.
- **Funds:** Present capital account activity and performance metrics consistent with the governing agreement and ASC 946 and 272.

### Forensic Accounting Perspective

Waterfalls and HLBV are rich areas for error and manipulation because small changes in inputs move large amounts of money between parties.

#### Red Flags

| Area | Red flag | Why it matters |
| --- | --- | --- |
| Valuation | NAV marks rise before carry crystallization or fundraising | Inflates HLFV carry accrual and tier crossing |
| Hurdle math | Simple pref used where agreement compounds (or the reverse) | Shifts cash between LP and GP in partial catch-up zones |
| Timing | Distributions or sales clustered just before or after hurdle dates | Manipulates IRR hurdle status |
| Leverage | Heavy use of subscription credit lines to delay capital calls | Shortens measured holding period and raises reported IRR, accelerating carry |
| Allocation | HLBV income does not sum to entity income | Model or ledger error, or unrecorded items |
| Inputs | Fair value used instead of book in HLBV | Misstated earnings |
| Expenses | Fees and expenses allocated to the LP class that belong to the GP | Overstates LP loss, lowers LP claim |
| Related parties | Affiliate transactions at non-arm's-length prices | Shifts book income across tiers |
| Side letters | Waterfall changes not reflected in the model | Wrong tier mechanics |
| Clawback | Escrow depleted or clawback unfunded | GP overpayment not recoverable |
| Solvency | Distributions made while liabilities exceed assets | Fraudulent transfer exposure |

#### Quantified Illustration: Misapplied Compounding

Using the $10,000,000 fund, a $13,000,000 distribution, an 8% pref over 3 years, a 100% catch-up, and 20% carry:

| Pref method | Pref due | LP receives | GP receives |
| --- | --- | --- | --- |
| Compounded (per agreement) | $2,597,120 | $12,597,120 | $402,880 |
| Simple (misapplied) | $2,400,000 | $12,400,000 | $600,000 |
| **Shift from LP to GP** |  | **($197,120)** | **$197,120** |

At $16M or more, the GP's total is unchanged because the catch-up completes under either method. The error surfaces mainly in interim distributions, which is why interim payments deserve special testing.

#### Reperformance Procedures

1. Obtain the executed agreement, all amendments, side letters, and fee waivers, and confirm which version governed each period.
2. Build an independent model with every tier, hurdle, catch-up, and clawback provision, and reperform each historical distribution.
3. Recompute the pref and IRR hurdles from actual dated cash flows (for example, with an XIRR function). Do not rely on year-count approximations.
4. Reperform HLBV from the entity's GAAP trial balance and agree each investor's result to the equity method ledger, capital statement, and investor reporting.
5. Verify the integrity checks: $\sum HLBV_{i,end} = NA_{end}$ and $\sum A_i = NI_{entity}$.
6. Agree distributions to bank statements, wire confirmations, and distribution notices.
7. Test valuations used for carry accruals against independent evidence (transaction prices, third-party appraisals, comparable data).
8. Analyze subscription line borrowings, call timing, and their effect on reported IRR versus an unlevered-from-lines IRR.
9. Test insolvency exposure by comparing liabilities with assets at each distribution date, and review any distribution made near a financial distress event.
10. Evaluate clawback adequacy: escrow balances, GP creditworthiness, and guarantees.

### Common Pitfalls

- Applying fair value instead of book value in the hypothetical liquidation.
- Using tax capital accounts as the starting point instead of GAAP net assets.
- Forgetting to add back distributions and subtract contributions in the period.
- Ignoring unpaid cumulative preferred returns that accrue without cash payment.
- Failing to reallocate losses that exceed a member's capacity to absorb them.
- Treating HLBV volatility as an error rather than a result of the contract.
- Overlooking basis differences between purchase price and HLBV claim.
- Using a stale agreement version after an amendment or side letter.
- Recording carry income without a clawback liability or constraint.

### Accuracy Notes and Limitations

- The worked examples use simplified, stated assumptions. Actual agreements differ in how pref accrues, whether tier cash is shared pro rata among multiple LP classes, and how distributions are characterized. Results will change accordingly.
- Code behavior may vary with the Python version and floating-point handling. Production models should use decimal arithmetic and the actual agreement.
- Whether HLBV-like attribution is acceptable under IFRS depends on facts and judgment [Inference].
- Codification paragraph references and the scope of ASU 2023-02 should be confirmed against current FASB materials.
- Legal points on voidable transfers, distribution limits, and deficit-sharing rules are jurisdiction-specific and are not legal advice.

**Conclusion**

Waterfall distributions define the contractual entitlement of each investor, and HLBV converts that entitlement into periodic GAAP earnings. Mastery requires reperforming the tier mechanics, tying HLBV to the balance sheet, and recognizing where valuation, timing, and allocation inputs can distort results. For forensic work, the most productive tests are independent reperformance of the waterfall and HLBV, hurdle recalculation from dated cash flows, and solvency checks at each distribution date.

**Related Topics**

- Capital account maintenance and tax allocations under Section 704(b)
- Equity method accounting: basis differences and impairment
- Noncontrolling interest attribution in tax equity partnerships
- Investment company accounting for carried interest (ASC 946)
- IRR, MOIC, and PME metrics and their manipulation
- Subscription credit facilities and performance reporting
- Partnership liquidation: installment methods and safe payment schedules
- Fraudulent transfer, preference, and insolvency analysis
- Fund audit procedures for valuation and carry
- Clawback modeling, escrow, and guarantees