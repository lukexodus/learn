## Partnership Formation and Profit Allocation


### Overview

A partnership is an association of two or more persons carrying on a business for profit as co-owners. For accounting purposes it is treated as a separate reporting entity. For most tax regimes it is a flow-through (transparent) entity: income is allocated to partners and taxed at the partner level.

**Key Points**

- Partnership accounting centers on **individual partner capital accounts**, not a single pooled equity balance.
- **Formation** answers: what was contributed, at what value, and how much capital is each partner credited?
- **Profit allocation** answers: how is periodic income or loss divided among partners, and how does that division differ from the cash distributed?
- Book allocation (the agreement), tax allocation (Subchapter K in the U.S.), and cash distribution are three different things and must be reconciled.
- From a forensic standpoint, every step (valuation, capital credit, allocation, distribution) is a manipulation point.

### Forms and Legal Framework

| Form | Typical liability | Key characteristics |
| --- | --- | --- |
| General partnership (GP) | Unlimited, joint and several | Mutual agency, easy formation, may be formed by conduct |
| Limited partnership (LP) | GPs unlimited, LPs limited to investment | Requires state filing; LPs generally do not manage |
| Limited liability partnership (LLP) | Limited for partners (varies by jurisdiction) | Common for professional firms |
| LLC taxed as partnership | Limited | Operating agreement functions as partnership agreement |

**Default allocation rules vary by jurisdiction.** The following are common statutory defaults; verify the current statute and the written agreement before relying on them.

| Source | Default profit sharing | Default loss sharing | Salary / interest on capital |
| --- | --- | --- | --- |
| U.S. RUPA (1997), §401 | Equal shares, regardless of capital | In proportion to profit share | No remuneration for services; advances beyond capital are treated as loans bearing interest |
| U.K. Partnership Act 1890, s.24 | Equal | Equal contribution | No salary; 5% interest on advances beyond subscribed capital |
| India Partnership Act 1932, s.13 | Equal | Equal | Salary and interest only if agreed; 6% on advances |
| Philippine Civil Code, Art. 1797 | In proportion to contribution, absent agreement | Follows profit share if only profit share agreed | An industrial partner receives a "just and equitable" share and is not liable for losses |

A stipulation excluding a partner from all profits or all losses is void under the Philippine Civil Code (Art. 1799). Other jurisdictions have different rules, and behavior may vary.

**Accounting framework notes**

- **U.S. GAAP** has no dedicated partnership standard. Partnerships follow general GAAP (ASC 810, 323, 805, 740 not applicable at entity level for most flow-throughs) or a special-purpose framework (tax basis, cash basis).
- **IFRS** has no partnership standard either. Under IAS 32, partner interests may be classified as **liabilities** unless the puttable-instrument exception (IAS 32.16A–16B) is met. Classification depends on the agreement terms.
- **ASU 2023-05 (ASC 805-60)** requires a qualifying joint venture to apply new-basis (fair value) accounting at its formation date, effective for joint ventures formed on or after January 1, 2025. Whether a given partnership is a "joint venture" under the ASC definition requires judgment.

### Partnership Agreement: Accounting-Relevant Provisions

| Provision | Why it matters for accounting and forensic review |
| --- | --- |
| Capital contributions and valuation basis | Determines capital credits; unsupported valuations inflate or deflate capital |
| Profit and loss ratios (may differ) | Drives allocations; "loss ratio" may differ from "profit ratio" |
| Salary allowances, interest on capital, bonus | Allocation devices that precede the residual split |
| Drawing limits and distribution policy | Excessive draws create negative capital or hidden loans |
| Capital account type (fixed vs. fluctuating) | Determines where income and draws are recorded |
| Admission, withdrawal, retirement terms | Triggers revaluation and goodwill/bonus entries |
| Books, fiscal year, audit rights | Basis for later forensic access |
| Amendment procedure and effective dates | Retroactive amendments are a classic red flag |

### Equity Structure: Capital, Drawings, and Loans

- **Capital account:** records contributions, allocated income/loss, and distributions.
- **Fixed capital method:** capital account changes only for contributions or withdrawals of capital; income and draws run through separate **current (drawing) accounts**.
- **Fluctuating capital method:** all income, loss, and draws post directly to the capital account.
- **Drawings:** advances against expected profit; closed to capital at period end.
- **Partner loans:** debt-like advances recorded as liabilities (receivable or payable), not capital. Misclassification between capital and loans is a frequent error and a forensic indicator.

The capital roll-forward for partner $i$ is:

$$K_{i,\text{end}} = K_{i,\text{beg}} + C_i - D_i + A_i$$

where $C_i$ is additional contributions, $D_i$ is distributions or drawings, and $A_i$ is allocated income (negative for loss).

### Formation Accounting

#### Measuring Contributions

1. **Cash:** recorded at face amount.
2. **Non-cash assets:** recorded at **agreed fair value** at the contribution date, not the contributor's carrying amount. This is the dominant approach in partnership accounting. Carrying-amount (carryover) measurement is used in some frameworks, such as common-control transfers or tax-basis statements.
3. **Liabilities assumed by the partnership:** deducted from the contributor's capital credit.
4. **Services:** generally not recorded as capital unless a capital interest is granted. See the capital vs. profits interest discussion below.

$$K_i = \sum FV(\text{assets contributed by } i) - \text{liabilities assumed by the partnership on } i\text{'s behalf}$$

```mermaid
flowchart TD
    A["Partners agree to form partnership"] --> B["Identify contributions: cash, non-cash assets, liabilities, services"]
    B --> C["Measure each contribution at agreed fair value"]
    C --> D["Compute net contribution per partner"]
    D --> E{"Agreed capital credits equal net contributions?"}
    E -- "Yes" --> F["Credit capital accounts at net contribution"]
    E -- "No" --> G{"Select adjustment method"}
    G -- "Bonus" --> H["Reallocate capital among partners, total capital unchanged"]
    G -- "Goodwill" --> I["Recognize implied goodwill, total capital increases"]
    F --> J["Record entry and prepare opening balance sheet"]
    H --> J
    I --> J
    J --> K["Document tax basis: outside basis, inside basis, Sec 704c layers"]
```

**Example: Formation by Contribution of Cash and Non-Cash Assets**

Three partners (Alpha, Beta, Gamma) form a partnership.

| Contributor | Asset | Carrying amount | Agreed fair value | Liability assumed |
| --- | --- | --- | --- | --- |
| Alpha | Cash | $150,000 | $150,000 | none |
| Beta | Inventory | $40,000 | $55,000 |  |
| Beta | Equipment (cost $100,000, accumulated depreciation $40,000) | $60,000 | $75,000 | Note payable $30,000 assumed |
| Gamma | Land | $90,000 | $140,000 |  |
| Gamma | Cash | $10,000 | $10,000 | none |

Capital credits:

- Alpha: $150,000
- Beta: $55,000 + $75,000 − $30,000 = $100,000
- Gamma: $140,000 + $10,000 = $150,000
- Total partnership capital: $400,000

Opening journal entry:

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | $160,000 |  |
| Inventory | $55,000 |  |
| Equipment | $75,000 |  |
| Land | $140,000 |  |
| Note Payable |  | $30,000 |
| Alpha, Capital |  | $150,000 |
| Beta, Capital |  | $100,000 |
| Gamma, Capital |  | $150,000 |
| **Totals** | **$430,000** | **$430,000** |

Note that Equipment is recorded at $75,000 fair value with no accumulated depreciation, which establishes a new book basis in the partnership's records.

#### Capital Credit Not Equal to Contributions: Bonus vs. Goodwill

Partners sometimes agree on capital percentages that differ from their relative contributions, for example equal capital despite unequal contributions. Two methods reconcile this.

**Bonus method:** total capital equals total contributed net assets. Capital is reallocated among partners. No goodwill is recorded.

**Goodwill method:** implied goodwill is recognized so that every partner's capital reflects the agreed percentage. Total capital increases.

With agreed capital share $s_i$ and net contribution $C_i$, the implied total capital and goodwill are:

$$T^{*} = \max_i \frac{C_i}{s_i}, \qquad GW = T^{*} - \sum_i C_i$$

The partner with the highest $C_i/s_i$ is the benchmark, and goodwill is credited only to the under-contributing partners.

**Example: Equal Capital with Unequal Contributions**

X contributes cash of $100,000. Y contributes business assets with net fair value of $60,000. The partners agree to equal capital interests ($s_X = s_Y = 0.5$).

| Item | Bonus method | Goodwill method |
| --- | --- | --- |
| Implied total capital | $160,000 | $\max(100{,}000/0.5,\ 60{,}000/0.5)=200{,}000$ |
| Goodwill recognized | none | $200,000 − $160,000 = $40,000 |
| X capital | $80,000 | $100,000 |
| Y capital | $80,000 | $100,000 ($60,000 + $40,000 goodwill) |
| Bonus to Y from X | $20,000 | n/a |
| Total capital | $160,000 | $200,000 |

Goodwill method entry: Debit Cash $100,000, Net Assets $60,000, Goodwill $40,000; Credit X, Capital $100,000, Y, Capital $100,000.

**Reporting caution:** recognizing goodwill without a qualifying business combination or acquisition may not be supported under GAAP or IFRS for general-purpose statements. The bonus method avoids recording unsupported intangibles. Confirm the policy against the applicable reporting framework.

#### Conversion of Existing Businesses

- **Admitting a partner into a sole proprietorship:** existing assets are often revalued to fair value (with the gain credited to the original owner's capital) before the new partner's contribution.
- **Combining two existing businesses:** each business's identifiable net assets are measured at fair value, with a need to decide whether business-combination accounting applies (identify an acquirer) or whether the entity is a newly formed joint venture. Judgment and framework scope are required.

#### Organization and Syndication Costs

- **Book:** start-up and organization costs are generally expensed as incurred under U.S. GAAP (ASC 720-15). Syndication or offering costs are typically charged against partners' capital.
- **Tax (U.S., IRC §709):** up to $5,000 of organizational expenditures may be deducted, reduced dollar-for-dollar once total expenditures exceed $50,000. The remainder is amortized over 180 months. Syndication costs are neither deductible nor amortizable.

#### Services: Capital Interest vs. Profits Interest

| Interest type | Right on hypothetical liquidation at grant | Typical U.S. tax result on receipt |
| --- | --- | --- |
| Capital interest | Share of existing capital | Taxable compensation (IRC §83) |
| Profits interest | Share of future profits only | Generally not taxable on receipt if safe-harbor conditions are met (Rev. Proc. 93-27 and 2001-43) |

### Tax Treatment of Formation (U.S. Illustration)

| Rule | Effect |
| --- | --- |
| IRC §721 | No gain or loss recognized on contribution of property in exchange for a partnership interest (generally) |
| IRC §722 | Partner's **outside basis** = cash + adjusted basis of property contributed |
| IRC §723 | Partnership's **inside basis** in contributed property = contributor's adjusted basis (carryover) |
| IRC §752 | Liability assumed by the partnership reduces outside basis (deemed distribution); partner's share of partnership liabilities increases it |
| IRC §1223 | Holding period tacks for the partnership and the contributing partner |
| IRC §704(c) | Built-in gain or loss on contributed property is allocated back to the contributor (traditional, traditional with curative, or remedial method) |

Applying these to the Alpha/Beta/Gamma example, assume the $30,000 note is shared equally ($10,000 each):

|  | Alpha | Beta | Gamma |
| --- | --- | --- | --- |
| Cash contributed | $150,000 |  | $10,000 |
| Adjusted basis of property contributed |  | $100,000 | $90,000 |
| Less: liabilities assumed by partnership (§752(b)) |  | ($30,000) |  |
| Plus: share of partnership liabilities (§752(a)) | $10,000 | $10,000 | $10,000 |
| **Outside basis** | **$160,000** | **$80,000** | **$110,000** |

The sum of outside bases ($350,000) equals the partnership's total inside tax basis of assets (cash $160,000 + inventory $40,000 + equipment $60,000 + land $90,000 = $350,000), a useful reconciliation check.

**Book vs. tax capital differences (§704(c) layers):**

| Partner | Book (§704(b)) capital | Tax capital | Built-in gain |
| --- | --- | --- | --- |
| Alpha | $150,000 | $150,000 | $0 |
| Beta | $100,000 | $70,000 | $30,000 (inventory $15,000 + equipment $15,000) |
| Gamma | $150,000 | $100,000 | $50,000 (land) |

### Profit and Loss Allocation

#### Allocation Bases

| Method | Description | Typical use |
| --- | --- | --- |
| Equal | Default when the agreement is silent (many jurisdictions) | Small or informal partnerships |
| Fixed ratio | Stated ratio, for example 5:3:2 | Most agreements |
| Capital ratio | Based on original, beginning, ending, or average capital | Capital-intensive ventures |
| Salary allowances | Fixed amounts for services | Unequal service contributions |
| Interest on capital | Rate × capital base | Unequal capital |
| Bonus | Percentage of income to a managing partner | Performance incentive |
| Combination | Bonus, then salary, then interest, then residual ratio | Common in professional firms |

**Salary and interest in the books** are typically **profit-distribution mechanisms**, not expenses. They reduce the residual only. If income is insufficient, the deficiency in the residual is shared per the loss ratio. In U.S. tax, a payment for services or capital determined without regard to partnership income is a **guaranteed payment** (IRC §707(c)): deductible by the partnership (or capitalized) and ordinary income to the partner regardless of partnership profit.

#### Formulas

Time-weighted average capital over $n$ intervals of $m_j$ months with balance $K_j$:

$$\bar{K} = \sum_{j=1}^{n} K_j \cdot \frac{m_j}{12}$$

Bonus on income **before** the bonus (rate $b$, net income $NI$):

$$B = b \cdot NI$$

Bonus on income **after** the bonus:

$$B = b\,(NI - B) \;\Rightarrow\; B = \frac{b}{1+b}\,NI$$

Residual after bonus, salaries $S_i$, and interest at rate $r$:

$$R = NI - B - \sum_i \left(S_i + r\,\bar{K}_i\right)$$

Total allocation to partner $i$, with residual share $s_i$:

$$A_i = S_i + r\,\bar{K}_i + s_i R \;(+\,B \text{ for the bonus partner})$$

Control total: $\sum_i A_i = NI$.

```mermaid
flowchart TD
    A["Net income or loss for the period"] --> B["Step 1: Bonus to designated partner, if any"]
    B --> C["Step 2: Salary allowances"]
    C --> D["Step 3: Interest on capital"]
    D --> E["Step 4: Residual = NI minus bonus, salaries, interest"]
    E --> F{"Residual positive?"}
    F -- "Yes" --> G["Allocate residual by agreed profit ratio"]
    F -- "No" --> H["Allocate deficit by agreed loss ratio"]
    G --> I["Sum allocations by partner"]
    H --> I
    I --> J["Close Income Summary to capital accounts"]
    J --> K["Reconcile: total allocated equals net income"]
```

**Example: Salary, Interest, and Residual Allocation**

| Partner | Beginning capital | Salary allowance | Interest at 8% | Residual ratio |
| --- | --- | --- | --- | --- |
| Ames | $200,000 | $50,000 | $16,000 | 5 |
| Brooks | $150,000 | $30,000 | $12,000 | 3 |
| Chen | $100,000 | $20,000 | $8,000 | 2 |
| **Total** | $450,000 | $100,000 | $36,000 | 10 |

*Case 1: net income of $300,000.* Residual = $300,000 − $136,000 = $164,000.

| Partner | Salary | Interest | Residual share | **Total** |
| --- | --- | --- | --- | --- |
| Ames | $50,000 | $16,000 | $82,000 | **$148,000** |
| Brooks | $30,000 | $12,000 | $49,200 | **$91,200** |
| Chen | $20,000 | $8,000 | $32,800 | **$60,800** |
| Total | $100,000 | $36,000 | $164,000 | **$300,000** |

*Case 2: net income of $90,000 (insufficient to cover salaries and interest).* Residual = $90,000 − $136,000 = −$46,000, shared 5:3:2 as a deficit.

| Partner | Salary + interest | Residual (deficit) share | **Total** |
| --- | --- | --- | --- |
| Ames | $66,000 | ($23,000) | **$43,000** |
| Brooks | $42,000 | ($13,800) | **$28,200** |
| Chen | $28,000 | ($9,200) | **$18,800** |
| Total | $136,000 | ($46,000) | **$90,000** |

Salaries and interest are still credited in full. The shortfall is absorbed through the residual.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img">
<title>Profit Allocation Waterfall by Partner, Case 1 (svg_diagram)</title>
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold">Profit Allocation Waterfall by Partner, Case 1 (svg_diagram)</text>
<text x="20" y="44" font-family="sans-serif" font-size="11">Scale: 1 px = 333 USD; totals shown at the end of each bar</text>
<text x="20" y="80" font-family="sans-serif" font-size="12">Ames</text>
<rect x="100" y="64" width="150" height="24" fill="#4e79a7" />
<rect x="250" y="64" width="48" height="24" fill="#f28e2b" />
<rect x="298" y="64" width="246" height="24" fill="#59a14f" />
<text x="552" y="81" font-family="sans-serif" font-size="12">148,000</text>
<text x="20" y="130" font-family="sans-serif" font-size="12">Brooks</text>
<rect x="100" y="114" width="90" height="24" fill="#4e79a7" />
<rect x="190" y="114" width="36" height="24" fill="#f28e2b" />
<rect x="226" y="114" width="147.6" height="24" fill="#59a14f" />
<text x="381" y="131" font-family="sans-serif" font-size="12">91,200</text>
<text x="20" y="180" font-family="sans-serif" font-size="12">Chen</text>
<rect x="100" y="164" width="60" height="24" fill="#4e79a7" />
<rect x="160" y="164" width="24" height="24" fill="#f28e2b" />
<rect x="184" y="164" width="98.4" height="24" fill="#59a14f" />
<text x="290" y="181" font-family="sans-serif" font-size="12">60,800</text>
<rect x="100" y="218" width="12" height="12" fill="#4e79a7" />
<text x="118" y="228" font-family="sans-serif" font-size="11">Salary</text>
<rect x="190" y="218" width="12" height="12" fill="#f28e2b" />
<text x="208" y="228" font-family="sans-serif" font-size="11">Interest on capital</text>
<rect x="340" y="218" width="12" height="12" fill="#59a14f" />
<text x="358" y="228" font-family="sans-serif" font-size="11">Residual (5:3:2)</text>
</svg>

**Example: Bonus Computed After the Bonus**

Net income is $120,000. Ames, the managing partner, receives a 20% bonus on income **after** the bonus. Remaining income is shared equally between Ames and Brooks.

$$B = \frac{0.20}{1.20} \times 120000 = 20000$$

Check: $0.20 \times (120000 - 20000) = 20000$. Residual = $100,000, split $50,000 each. Ames receives $70,000 in total and Brooks $50,000.

**Example: Time-Weighted Average Capital**

A partner starts the year with $100,000, invests $30,000 on April 1, and withdraws $20,000 on October 1.

$$\bar{K} = 100000\cdot\tfrac{3}{12} + 130000\cdot\tfrac{6}{12} + 110000\cdot\tfrac{3}{12} = 25000 + 65000 + 27500 = 117500$$

Interest at 10% on average capital = $11,750.

#### Changes in Profit Ratios During the Year

Two methods exist when the ratio changes mid-year:

1. **Proration:** allocate income by days or months under each ratio, assuming uniform earning.
2. **Interim closing of the books:** allocate actual income earned before and after the change under the respective ratios. U.S. tax rules (IRC §706(d)) restrict retroactive allocations and permit proration under regulation conventions or interim closing.

**Example: Interim Closing vs. Proration**

Annual income is $240,000. The ratio between P and Q is 50:50 until June 30, then 60:40. Actual income through June 30 is $70,000, and the remaining $170,000 is earned in the second half.

| Method | P | Q |
| --- | --- | --- |
| Interim closing | $35,000 + $102,000 = $137,000 | $35,000 + $68,000 = $103,000 |
| Proration (uniform $120,000 per half) | $60,000 + $72,000 = $132,000 | $60,000 + $48,000 = $108,000 |
| Difference | $5,000 | ($5,000) |

Because the method changes who bears income earned before the change, the selection of method and cutoff is a manipulation point.

#### Closing Entries and Statement of Partners' Capital

Closing entry for Case 1 (fluctuating capital method):

| Account | Debit | Credit |
| --- | --- | --- |
| Income Summary | $300,000 |  |
| Ames, Capital |  | $148,000 |
| Brooks, Capital |  | $91,200 |
| Chen, Capital |  | $60,800 |

Drawings (Ames $60,000, Brooks $40,000, Chen $25,000) are then closed by debiting each partner's capital and crediting each drawing account.

|  | Ames | Brooks | Chen | Total |
| --- | --- | --- | --- | --- |
| Beginning capital | $200,000 | $150,000 | $100,000 | $450,000 |
| Net income allocated | $148,000 | $91,200 | $60,800 | $300,000 |
| Drawings | ($60,000) | ($40,000) | ($25,000) | ($125,000) |
| **Ending capital** | **$288,000** | **$201,200** | **$135,800** | **$625,000** |

### Tax Allocation Overlay (U.S. Illustration)

- **IRC §704(b):** an allocation is respected only if it has **substantial economic effect** or is consistent with the **partners' interests in the partnership**. Economic effect requires capital accounts maintained per Treas. Reg. §1.704-1(b)(2)(iv), liquidating distributions per positive capital balances, and either a deficit restoration obligation or a qualified income offset.
- **Special allocations** (of a particular item, such as depreciation, to specific partners) must pass these tests.
- **IRC §704(c):** contributed built-in gain or loss is allocated to the contributor.
- **IRC §704(d), §465, §469:** loss deductions are limited by outside basis, at-risk amount, and passive activity rules.
- **IRC §707(a) and (c):** payments to partners acting in a non-partner capacity or as guaranteed payments are treated differently from allocations of profit.
- **Reporting:** Form 1065 with Schedule K-1 reports each partner's allocation; Schedule K-1 Item L reports the capital account roll-forward.

Rules differ by jurisdiction and change over time. Verify current law before applying.

### Implementation Script

The following Python function reproduces the allocation waterfall. Floating-point behavior may vary slightly across environments, and production accounting code should use `decimal.Decimal`.

```python
from dataclasses import dataclass

@dataclass
class Partner:
    name: str
    salary: float
    capital_base: float   # beginning or time-weighted average capital
    ratio: float          # residual sharing weight

def allocate(net_income, partners, interest_rate,
             bonus_rate=0.0, bonus_partner=None, bonus_after_bonus=True):
    bonus = 0.0
    if bonus_rate and bonus_partner:
        if bonus_after_bonus:
            bonus = bonus_rate * net_income / (1 + bonus_rate)
        else:
            bonus = bonus_rate * net_income

    alloc = {p.name: 0.0 for p in partners}
    if bonus:
        alloc[bonus_partner] += bonus

    for p in partners:
        alloc[p.name] += p.salary + interest_rate * p.capital_base

    remainder = net_income - sum(alloc.values())
    total_ratio = sum(p.ratio for p in partners)
    for p in partners:
        alloc[p.name] += remainder * p.ratio / total_ratio

    result = {k: round(v, 2) for k, v in alloc.items()}
    assert abs(sum(result.values()) - net_income) < 0.05   # control total
    return result, round(remainder, 2)

P = [Partner("Ames", 50000, 200000, 5),
     Partner("Brooks", 30000, 150000, 3),
     Partner("Chen", 20000, 100000, 2)]

print(allocate(300000, P, 0.08))
print(allocate(90000, P, 0.08))

P2 = [Partner("Ames", 0, 0, 1), Partner("Brooks", 0, 0, 1)]
print(allocate(120000, P2, 0.0, bonus_rate=0.20, bonus_partner="Ames"))
```

**Output**

```plaintext
({'Ames': 148000.0, 'Brooks': 91200.0, 'Chen': 60800.0}, 164000.0)
({'Ames': 43000.0, 'Brooks': 28200.0, 'Chen': 18800.0}, -46000.0)
({'Ames': 70000.0, 'Brooks': 50000.0}, 100000.0)
```

### Forensic Accounting Perspective

#### Red Flags and Corresponding Procedures

| Red flag | Possible scheme | Procedure |
| --- | --- | --- |
| Contributed assets valued well above supportable value | Inflated capital credit to shift future distributions or liquidation proceeds | Obtain independent appraisals; test related-party valuations; trace title and prior cost |
| Capital contributions not traceable to bank deposits | Fictitious or round-trip capital | Bank tracing; confirm with contributor; test source of funds |
| Goodwill recorded at formation without an acquisition | Equity inflation | Evaluate against the applicable framework; inspect support for the valuation |
| Retroactive amendment of agreement or ratios | Income shifting after results are known | Compare amendment dates to period results; inspect signed originals and metadata |
| Books allocate income differently from the agreement | Misallocation, tax avoidance | Recompute allocations using the agreement; compare to K-1 |
| Distributions out of proportion to allocated income or capital | Disguised compensation or return of capital | Compute distribution-to-income ratios per partner |
| Negative or unexplained capital balances | Hidden loans, concealed losses | Review partner loan classification and funding of deficits |
| Salary allowances recorded as expense by some years and allocations in others | Inconsistent treatment that changes taxable income | Review for consistency; compare to agreement and §707(c) treatment |
| Personal expenses charged to the partnership | Embezzlement or disguised distributions | Vendor, payee, and expense analysis; sample vouching |
| Capital roll-forward does not reconcile to K-1 Item L | Errors or manipulation | Roll-forward recomputation per partner |

#### Recomputation Tests

Capital roll-forward variance for each partner:

$$\Delta_i = K_{i,\text{end}} - \left(K_{i,\text{beg}} + C_i - D_i + A_i\right)$$

A non-zero $\Delta_i$ requires explanation.

Distribution-to-allocation ratio:

$$\rho_i = \frac{D_i}{A_i}$$

Large deviations from the ratio expected under the agreement may indicate disguised compensation or return of capital.

**Example: Detecting a Misallocation**

The agreement provides a 50:50 profit split with no salaries. Reported net income is $200,000.

| Partner | Contractual allocation | Booked allocation | Misallocation |
| --- | --- | --- | --- |
| P | $100,000 | $130,000 | +$30,000 |
| Q | $100,000 | $70,000 | ($30,000) |

Q's capital is understated by $30,000, and P is overstated by the same amount. The forensic accountant would ask when the change was authorized, whether a side agreement exists, whether tax filings reflect the booked or contractual split, and who benefited.

**Documents to obtain:** the executed partnership agreement and all amendments, capital account ledgers, bank statements, appraisals, Form 1065 and K-1s, partner loan agreements, and minutes or written consents authorizing distributions.

### Common Errors

- Recording contributed assets at carrying amount when the agreement specifies fair value, or the reverse.
- Forgetting to deduct assumed liabilities from the contributor's capital credit.
- Treating a bonus on after-bonus income as a simple percentage of income before the bonus.
- Treating salaries and interest as expenses in the books while the agreement defines them as allocations (or the reverse).
- Allocating a residual deficit by capital ratios rather than the loss ratio.
- Ignoring the difference between book (§704(b)) capital and tax capital when contributed property has built-in gain or loss.
- Confusing outside basis with the capital account.
- Recording goodwill under the goodwill method without a supportable framework basis.

**Conclusion**

Partnership formation fixes each partner's starting capital through fair-value measurement of contributions, adjusted for assumed liabilities and, where agreed capital differs from contributions, by the bonus or goodwill method. Profit allocation then divides income through an ordered waterfall of bonus, salaries, interest on capital, and a residual split by the agreed ratio. The result is reconciled to capital accounts, tax basis, and cash distributions. Each of these layers (book, tax, and cash) can be verified independently, which makes them the core of a forensic review.

**Related Topics**

- Admission of a new partner (bonus and goodwill methods)
- Partner withdrawal, retirement, and death
- Partnership liquidation and safe payments to partners
- Hypothetical liquidation at book value (HLBV) and waterfall distributions in funds
- Carried interest and preferred return in private funds
- Tax basis capital reporting and §754 elections
- Partner capital account manipulation and Ponzi-style fund schemes
- Insolvency of partnerships and treatment of partner deficiencies