## Partnership Liquidation and Installment Distributions


### Overview

Liquidation is the winding-up phase of a partnership. The partnership converts its noncash assets to cash, settles its obligations, allocates the resulting gain or loss to the partners, and distributes what remains. The accounting questions are which claims are paid first, how realization gains and losses are shared, what happens when a partner's capital account goes negative, and how much cash can safely be paid to partners before all assets are sold.

A partnership passes through three stages:

1. **Dissolution:** a change in the relationship of the partners (agreement, expiry of term, withdrawal, death, court order, or bankruptcy).
2. **Winding up (liquidation):** realizing assets, paying creditors, and settling partner accounts.
3. **Termination:** the legal and tax end of the entity once all affairs are settled.

**Key Points**

- Gains and losses on realization are allocated to partners in their **profit and loss ratio** (or the loss ratio where it differs), not in proportion to capital.
- Final cash is distributed according to **positive capital balances** after all gains, losses, and contributions, not according to the profit ratio.
- Creditors outrank partners. A partner's loan to the partnership ranks above that partner's capital but is subject to the **right of offset** against that partner's capital deficiency.
- A **lump-sum liquidation** realizes all assets before any distribution to partners. An **installment liquidation** distributes cash to partners as assets are sold, which creates the risk of overpaying partners.
- **Safe payments** protect creditors and other partners by assuming the worst case: all remaining noncash assets are worthless and no deficient partner can pay.
- A **cash priority program** pre-computes the order in which partners receive cash and gives the same result as the safe payments schedule.
- Forensically, liquidation is a high-risk window because insiders control the timing, price, and recipients of asset sales and distributions.

### Legal Framework and Priority of Payments

Legal rules vary by jurisdiction, and the written partnership agreement usually overrides statutory defaults. Verify the governing statute and the current text before relying on the following.

| Source | Order of payment on winding up | Deficiency of a partner |
| --- | --- | --- |
| UPA (1914), §40(b) | (1) Creditors other than partners; (2) partners for loans and advances (not capital or profits); (3) partners for capital; (4) partners for profits | Partners contribute the amount necessary to satisfy liabilities. A loss from an insolvent partner's default is borne by the others in the proportions in which they share profits |
| RUPA (1997), §807 | Assets, including required partner contributions, go to creditors (including partners who are creditors). The surplus is paid to partners per their account balances | A partner must contribute any excess of charges over credits in the partner's account. If a partner fails to contribute, the others contribute in their loss-sharing proportions |
| Philippine Civil Code, Art. 1839 | (1) Creditors other than partners; (2) partners other than for capital and profits; (3) partners for capital; (4) partners for profits | Governed by the agreement and the same statute's contribution rules |

**Related legal points**

- **Right of offset:** a partner's claim (for example, a loan to the partnership) can be netted against that partner's debit capital balance, so the partnership pays only the net amount.
- **Garner v. Murray (an English decision, 1904):** held that solvent partners bear an insolvent partner's deficiency in proportion to their capital balances. Many statutes and courts instead use the loss-sharing ratio. Which base applies depends on the jurisdiction and the agreement.
- **Marshaling of assets:** the traditional ("jingle") rule gives partnership creditors priority in partnership assets and separate creditors priority in each partner's separate assets. Statutory and bankruptcy rules (for example, 11 U.S.C. §723 for general partners) modify this, so check the current law.
- **Unlimited liability:** general partners are generally personally liable for partnership debts the partnership cannot pay. Limited partners and LLC members are generally liable only up to their investment, with exceptions.

### Reporting Basis During Liquidation

| Framework | Treatment |
| --- | --- |
| U.S. GAAP (ASC 205-30) | Liquidation basis of accounting applies when liquidation is imminent (a plan has been approved and the entity is unlikely to return from liquidation, or liquidation is imposed by other forces). Exceptions exist where the liquidation follows a plan specified at inception. Assets are measured at expected proceeds, and liabilities are measured per other GAAP adjusted for expected settlement. Expected costs of liquidation are accrued. Statements: **statement of net assets in liquidation** and **statement of changes in net assets in liquidation** |
| IFRS | No dedicated standard. IAS 1 requires disclosure when statements are not prepared on a going-concern basis. IAS 10 prohibits going-concern preparation if management decides after the reporting period to liquidate. Practice uses an alternative basis, typically net realizable values |
| Special-purpose frameworks | Many partnerships use the traditional **statement of realization and liquidation**, a worksheet that tracks cash, noncash assets, liabilities, and each partner's capital through the process |

### Liquidation Process

```mermaid
flowchart TD
    A["Dissolution event: agreement, expiry, withdrawal, court order, or insolvency"] --> B["Wind up: stop new business, set cutoff date, close books"]
    B --> C["Update partner capital accounts for income or loss to the cutoff date"]
    C --> D{"Distribution approach"}
    D -- "Lump sum" --> E["Realize all noncash assets, then settle once"]
    D -- "Installment" --> F["Realize assets over time, distribute only safe payments"]
    E --> G["Allocate realization gain or loss to partners in profit and loss ratio"]
    F --> G
    G --> H["Pay outside creditors and liquidation expenses"]
    H --> I["Pay partner loans, applying right of offset"]
    I --> J{"Any partner capital deficiency?"}
    J -- "Yes, partner pays" --> K["Collect contribution from partner"]
    J -- "Yes, partner cannot pay" --> L["Charge solvent partners in loss ratio or per agreement"]
    J -- "No" --> M["Distribute remaining cash by capital balances"]
    K --> M
    L --> M
    M --> N["Confirm all accounts are zero, file final returns, close the books"]
```

### Notation and Core Relationships

| Symbol | Meaning |
| --- | --- |
| $K_i$ | Capital balance of partner $i$ at a given point |
| $p_i$ | Profit and loss share of partner $i$ as a fraction (sum equals 1) |
| $\ell_i$ | Loan from partner $i$ to the partnership |
| $N$ | Book value of remaining noncash assets |
| $E$ | Anticipated liquidation expenses not yet paid |
| $S_i$ | Safe payment to partner $i$ |

The accounting equation during liquidation is:

$$\text{Cash} + \text{Noncash assets} = \text{Outside liabilities} + \sum_i \ell_i + \sum_i K_i$$

Realization gain or loss (positive $L$ is a loss), with proceeds $R_a$ and book value $B_a$ for each asset $a$:

$$L = \sum_a (B_a - R_a) + E$$

Each partner's share of the loss is $p_i L$, and the capital balance after realization is $K_i - p_i L$.

### Lump-Sum Liquidation

In a lump-sum liquidation, all noncash assets are realized first, creditors are paid, and the remaining cash is distributed once.

**Procedure**

1. Sell the noncash assets, recording the gain or loss on realization.
2. Allocate the gain or loss to partner capital accounts in the profit and loss ratio.
3. Pay outside creditors, then partner loans (subject to offset).
4. Collect contributions from partners with capital deficiencies, or reallocate uncollectible deficiencies to solvent partners.
5. Distribute the remaining cash to partners with positive capital balances.

**Example: Lump-Sum Liquidation with a Partner Deficiency**

Partners A, B, and C share profits and losses 5:3:2 (50%, 30%, 20%). Before liquidation:

| Cash | Noncash assets | Accounts payable | A, Capital | B, Capital | C, Capital |
| --- | --- | --- | --- | --- | --- |
| $20,000 | $180,000 | $50,000 | $80,000 | $50,000 | $20,000 |

The noncash assets are sold for $60,000, a loss of $120,000.

| Step | Cash | Noncash | Liabilities | A | B | C |
| --- | --- | --- | --- | --- | --- | --- |
| Beginning balances | $20,000 | $180,000 | $50,000 | $80,000 | $50,000 | $20,000 |
| Sell noncash assets for $60,000 (loss $120,000) | +$60,000 | ($180,000) |  | ($60,000) | ($36,000) | ($24,000) |
| After realization | $80,000 | $0 | $50,000 | $20,000 | $14,000 | ($4,000) |
| Pay accounts payable | ($50,000) |  | ($50,000) |  |  |  |
| After creditors | $30,000 | $0 | $0 | $20,000 | $14,000 | ($4,000) |

C has a **capital deficiency** of $4,000. Two outcomes follow.

| Step | Cash | A | B | C |
| --- | --- | --- | --- | --- |
| **Scenario 1: C contributes $4,000** | +$4,000 |  |  | +$4,000 |
| Balances | $34,000 | $20,000 | $14,000 | $0 |
| Final distribution | ($34,000) | ($20,000) | ($14,000) |  |
| **Scenario 2: C cannot pay.** Deficiency charged to A and B in 5:3 |  | ($2,500) | ($1,500) | +$4,000 |
| Balances | $30,000 | $17,500 | $12,500 | $0 |
| Final distribution | ($30,000) | ($17,500) | ($12,500) |  |

The solvent partners absorb the deficiency in their **relative profit ratio**: A bears $4{,}000 \times 5/8 = 2{,}500$ and B bears $4{,}000 \times 3/8 = 1{,}500$. In either scenario, the total distributed equals the cash on hand.

If the jurisdiction applies the Garner v. Murray rule using post-realization capital balances (one common reading), A would bear $4{,}000 \times 20/34 \approx 2{,}352.94$ and B would bear $4{,}000 \times 14/34 \approx 1{,}647.06$.

**Journal entries**

| Entry | Account | Debit | Credit |
| --- | --- | --- | --- |
| 1. Sell noncash assets | Cash | $60,000 |  |
|  | Loss on Realization | $120,000 |  |
|  | Noncash Assets |  | $180,000 |
| 2. Allocate loss (5:3:2) | A, Capital | $60,000 |  |
|  | B, Capital | $36,000 |  |
|  | C, Capital | $24,000 |  |
|  | Loss on Realization |  | $120,000 |
| 3. Pay creditors | Accounts Payable | $50,000 |  |
|  | Cash |  | $50,000 |
| 4a. C contributes (Scenario 1) | Cash | $4,000 |  |
|  | C, Capital |  | $4,000 |
| 4b. Absorb deficiency (Scenario 2) | A, Capital | $2,500 |  |
|  | B, Capital | $1,500 |  |
|  | C, Capital |  | $4,000 |
| 5a. Final distribution (Scenario 1) | A, Capital | $20,000 |  |
|  | B, Capital | $14,000 |  |
|  | Cash |  | $34,000 |
| 5b. Final distribution (Scenario 2) | A, Capital | $17,500 |  |
|  | B, Capital | $12,500 |  |
|  | Cash |  | $30,000 |

In Scenario 2, A and B hold a personal claim against C for the amounts they absorbed. That claim is outside the partnership's books, and any recovery is a separate matter between the partners.

### Partner Loans and the Right of Offset

A partner's loan to the partnership ranks as a liability to a partner, below outside creditors and above capital. A partner with both a loan and a debit capital balance is not paid the full loan, because the deficiency is offset against it.

**Example: Offset of a Loan Against a Deficiency**

After realization and payment of outside creditors, the balances are:

| Item | Amount |
| --- | --- |
| A, Capital | $20,000 |
| B, Capital | $5,000 |
| C, Capital | ($6,000) |
| Loan from C | $10,000 |
| Cash on hand | $29,000 |

C's $10,000 loan is offset by C's $6,000 deficiency, so C receives only $4,000 on the loan.

| Account | Debit | Credit |
| --- | --- | --- |
| Loan Payable to C | $10,000 |  |
| C, Capital |  | $6,000 |
| Cash |  | $4,000 |
| A, Capital | $20,000 |  |
| B, Capital | $5,000 |  |
| Cash |  | $25,000 |

The total cash paid is $29,000, which matches the cash on hand.

For loss-absorption analysis, a partner's loan and capital are combined, because the loan is available to cover that partner's share of further losses:

$$\text{MLAP}_i = \frac{K_i + \ell_i}{p_i}$$

where MLAP is the **maximum loss absorption potential**, the total partnership loss that would exhaust partner $i$'s combined interest.

### Insolvent Partnership: Partner Contributions

If the partnership's assets cannot cover its liabilities, general partners must contribute personal assets under the statutory or agreed rules.

**Example: Partnership Cannot Pay Creditors**

Partners A, B, and C share 5:3:2. Cash is $5,000, noncash assets are $95,000, outside liabilities are $70,000, and capital is A $15,000, B $10,000, and C $5,000. The noncash assets sell for $15,000, a loss of $80,000.

|  | Cash | Liabilities | A | B | C |
| --- | --- | --- | --- | --- | --- |
| Before | $5,000 | $70,000 | $15,000 | $10,000 | $5,000 |
| Loss $80,000 allocated 5:3:2 | +$15,000 |  | ($40,000) | ($24,000) | ($16,000) |
| After realization | $20,000 | $70,000 | ($25,000) | ($14,000) | ($11,000) |

The shortfall equals the sum of the deficiencies: $25{,}000 + 14{,}000 + 11{,}000 = 50{,}000$.

| Scenario | A contributes | B contributes | C contributes | Result |
| --- | --- | --- | --- | --- |
| All partners pay | $25,000 | $14,000 | $11,000 | Creditors paid $70,000 in full; all accounts close at zero |
| C cannot pay (A and B absorb $11,000 in 5:3) | $31,875 | $18,125 | $0 | Creditors paid in full; A and B hold personal claims against C |

The absorbed amounts are $11{,}000 \times 5/8 = 6{,}875$ for A and $11{,}000 \times 3/8 = 4{,}125$ for B. Creditors may pursue any general partner for the unpaid balance (joint and several liability in many jurisdictions). Whether partnership creditors or the partners' personal creditors take priority in a partner's separate assets depends on the governing law and on any bankruptcy proceedings.

### Distribution of Noncash Assets in Kind

Partners sometimes accept noncash assets in settlement. The accounting treats the distribution as if the asset had been sold at fair value: revalue the asset, allocate the gain or loss to all partners in the profit ratio, then charge the recipient's capital for the fair value.

**Example:** Land with a book value of $80,000 and a fair value of $110,000 is distributed to A (profit share 50%, with B 30% and C 20%).

| Account | Debit | Credit |
| --- | --- | --- |
| Land | $30,000 |  |
| Gain on Revaluation |  | $30,000 |
| Gain on Revaluation | $30,000 |  |
| A, Capital |  | $15,000 |
| B, Capital |  | $9,000 |
| C, Capital |  | $6,000 |
| A, Capital | $110,000 |  |
| Land |  | $110,000 |

The land is distributed at its fair value of $110,000, which reduces A's capital by that amount.

### Installment (Piecemeal) Liquidation

In an installment liquidation, assets are sold over time, and cash is distributed to partners between sales rather than at the end. The advantage is that partners receive cash sooner. The risk is that a distribution is made and later realizations are worse than expected, leaving creditors unpaid or some partners overpaid relative to others.

**Safe payments** are the amounts that can be distributed without that risk. They are calculated assuming:

1. All remaining noncash assets will be **totally lost** (realized at zero).
2. Any partner who ends up with a deficiency in that worst case **cannot pay**, so the deficiency is charged to the remaining partners.

Distributions are also limited to the cash available after outside liabilities are paid or retained, and after any reserve for anticipated liquidation expenses.

#### Safe Payments Algorithm

```mermaid
flowchart TD
    A["Distribution date"] --> B["Cash available = cash on hand minus liabilities minus retained reserve"]
    B --> C["Assume all remaining noncash assets and anticipated expenses are lost"]
    C --> D["Allocate worst-case loss to partners in profit and loss ratio"]
    D --> E{"Any partner balance negative?"}
    E -- "Yes" --> F["Treat deficiency as uncollectible and set that partner to zero"]
    F --> G["Allocate the deficiency to remaining partners in their relative profit ratio"]
    G --> E
    E -- "No" --> H["Safe payment = each partner's remaining positive balance"]
    H --> I["Distribute, limited to cash available, and update capital accounts"]
```

**Formulas**

Worst-case balance of partner $i$:

$$B_i^{(0)} = K_i - p_i\,(N + E)$$

If a set $\mathcal{D}$ of partners has negative balances, the total deficiency is $F = -\sum_{i \in \mathcal{D}} B_i$. Each deficient partner is set to zero, and the remaining partners $j \notin \mathcal{D}$ absorb the deficiency:

$$B_j^{(t+1)} = B_j^{(t)} - F \cdot \frac{p_j}{\sum_{k \notin \mathcal{D}} p_k}$$

The process repeats until no balance is negative. The safe payment is:

$$S_i = \max\!\left(0,\ B_i^{(\text{final})}\right)$$

If the sum of safe payments exceeds the cash available, the cash is distributed using the cash priority program below.

#### Worked Example: Installment Liquidation

Partners A, B, and C share profits and losses 5:3:2. Before liquidation:

| Cash | Receivables | Inventory | Equipment (net) | Accounts payable | A, Capital | B, Capital | C, Capital |
| --- | --- | --- | --- | --- | --- | --- | --- |
| $16,000 | $50,000 | $70,000 | $90,000 | $40,000 | $100,000 | $66,000 | $20,000 |

Total assets are $226,000, equal to liabilities of $40,000 plus capital of $186,000.

The three realization events occur in sequence:

1. Sell inventory (book $70,000) for $40,000. Pay accounts payable in full. Distribute safe payments.
2. Collect receivables (book $50,000) for $35,000. Distribute safe payments.
3. Sell equipment (book $90,000) for $60,000. Distribute all remaining cash.

**Event 1: Sale of inventory and first distribution**

| Step | Cash | Noncash | Liabilities | A | B | C |
| --- | --- | --- | --- | --- | --- | --- |
| Beginning | $16,000 | $210,000 | $40,000 | $100,000 | $66,000 | $20,000 |
| Sell inventory (loss $30,000) | +$40,000 | ($70,000) |  | ($15,000) | ($9,000) | ($6,000) |
| Pay accounts payable | ($40,000) |  | ($40,000) |  |  |  |
| Balances before distribution | $16,000 | $140,000 | $0 | $85,000 | $57,000 | $14,000 |
| Safe payments | ($16,000) |  |  | ($6,250) | ($9,750) | $0 |
| After Event 1 | $0 | $140,000 | $0 | $78,750 | $47,250 | $14,000 |

Safe payment computation for Event 1 (remaining noncash assets of $140,000):

|  | A | B | C | Total |
| --- | --- | --- | --- | --- |
| Capital | $85,000 | $57,000 | $14,000 | $156,000 |
| Worst-case loss of $140,000 (5:3:2) | ($70,000) | ($42,000) | ($28,000) | ($140,000) |
| Balance | $15,000 | $15,000 | ($14,000) | $16,000 |
| Absorb C's deficiency in 5:3 | ($8,750) | ($5,250) | $14,000 | $0 |
| **Safe payment** | **$6,250** | **$9,750** | **$0** | **$16,000** |

C receives nothing at this point because, in the worst case, C's $14,000 capital cannot cover C's $28,000 share of the potential loss.

**Event 2: Collection of receivables and second distribution**

| Step | Cash | Noncash | A | B | C |
| --- | --- | --- | --- | --- | --- |
| After Event 1 | $0 | $140,000 | $78,750 | $47,250 | $14,000 |
| Collect receivables (book $50,000, loss $15,000) | +$35,000 | ($50,000) | ($7,500) | ($4,500) | ($3,000) |
| Balances before distribution | $35,000 | $90,000 | $71,250 | $42,750 | $11,000 |
| Safe payments | ($35,000) |  | ($21,875) | ($13,125) | $0 |
| After Event 2 | $0 | $90,000 | $49,375 | $29,625 | $11,000 |

Safe payment computation for Event 2 (remaining noncash assets of $90,000):

|  | A | B | C | Total |
| --- | --- | --- | --- | --- |
| Capital | $71,250 | $42,750 | $11,000 | $125,000 |
| Worst-case loss of $90,000 | ($45,000) | ($27,000) | ($18,000) | ($90,000) |
| Balance | $26,250 | $15,750 | ($7,000) | $35,000 |
| Absorb C's deficiency in 5:3 | ($4,375) | ($2,625) | $7,000 | $0 |
| **Safe payment** | **$21,875** | **$13,125** | **$0** | **$35,000** |

**Event 3: Sale of equipment and final distribution**

| Step | Cash | Noncash | A | B | C |
| --- | --- | --- | --- | --- | --- |
| After Event 2 | $0 | $90,000 | $49,375 | $29,625 | $11,000 |
| Sell equipment (book $90,000, loss $30,000) | +$60,000 | ($90,000) | ($15,000) | ($9,000) | ($6,000) |
| Balances before distribution | $60,000 | $0 | $34,375 | $20,625 | $5,000 |
| Final distribution | ($60,000) |  | ($34,375) | ($20,625) | ($5,000) |
| After Event 3 | $0 | $0 | $0 | $0 | $0 |

**Summary by partner**

|  | A | B | C | Total |
| --- | --- | --- | --- | --- |
| Event 1 | $6,250 | $9,750 | $0 | $16,000 |
| Event 2 | $21,875 | $13,125 | $0 | $35,000 |
| Event 3 | $34,375 | $20,625 | $5,000 | $60,000 |
| **Total distributions** | **$62,500** | **$43,500** | **$5,000** | **$111,000** |

**Reconciliation:** total realization losses are $30{,}000 + 15{,}000 + 30{,}000 = 75{,}000$. Each partner's total distribution equals beginning capital less the share of losses: A $100,000 − $37,500 = $62,500; B $66,000 − $22,500 = $43,500; C $20,000 − $15,000 = $5,000. Total cash received was $16{,}000 + 40{,}000 + 35{,}000 + 60{,}000 = 151{,}000$, less $40,000 paid to creditors, which equals the $111,000 distributed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img">
<title>Safe Payments to Partners by Distribution Event (svg_diagram)</title>
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold">Safe Payments to Partners by Distribution Event (svg_diagram)</text>
<text x="20" y="44" font-family="sans-serif" font-size="11">Scale: 1 px = 250 USD; each bar is labeled with its amount</text>
<text x="20" y="94" font-family="sans-serif" font-size="12">Event 1</text>
<rect x="100" y="64" width="25" height="16" fill="#4e79a7" />
<text x="133" y="76" font-family="sans-serif" font-size="11">A 6,250</text>
<rect x="100" y="84" width="39" height="16" fill="#f28e2b" />
<text x="147" y="96" font-family="sans-serif" font-size="11">B 9,750</text>
<text x="108" y="116" font-family="sans-serif" font-size="11">C 0</text>
<text x="20" y="164" font-family="sans-serif" font-size="12">Event 2</text>
<rect x="100" y="134" width="87.5" height="16" fill="#4e79a7" />
<text x="196" y="146" font-family="sans-serif" font-size="11">A 21,875</text>
<rect x="100" y="154" width="52.5" height="16" fill="#f28e2b" />
<text x="161" y="166" font-family="sans-serif" font-size="11">B 13,125</text>
<text x="108" y="186" font-family="sans-serif" font-size="11">C 0</text>
<text x="20" y="234" font-family="sans-serif" font-size="12">Event 3</text>
<rect x="100" y="204" width="137.5" height="16" fill="#4e79a7" />
<text x="246" y="216" font-family="sans-serif" font-size="11">A 34,375</text>
<rect x="100" y="224" width="82.5" height="16" fill="#f28e2b" />
<text x="191" y="236" font-family="sans-serif" font-size="11">B 20,625</text>
<rect x="100" y="244" width="20" height="16" fill="#59a14f" />
<text x="128" y="256" font-family="sans-serif" font-size="11">C 5,000</text>
<rect x="100" y="288" width="12" height="12" fill="#4e79a7" />
<text x="118" y="298" font-family="sans-serif" font-size="11">Partner A</text>
<rect x="220" y="288" width="12" height="12" fill="#f28e2b" />
<text x="238" y="298" font-family="sans-serif" font-size="11">Partner B</text>
<rect x="340" y="288" width="12" height="12" fill="#59a14f" />
<text x="358" y="298" font-family="sans-serif" font-size="11">Partner C</text>
</svg>

#### Reserves for Liquidation Expenses

Cash needed to cover anticipated liquidation expenses is withheld from distribution, and the anticipated expenses are added to the worst-case loss. Actual liquidation expenses are charged to partners in the profit and loss ratio, as part of the loss on realization.

**Example:** At Event 1, assume $2,000 of liquidation expenses are anticipated. Available cash falls to $14,000, and the worst-case loss becomes $140{,}000 + 2{,}000 = 142{,}000$.

|  | A | B | C | Total |
| --- | --- | --- | --- | --- |
| Capital | $85,000 | $57,000 | $14,000 | $156,000 |
| Worst-case loss of $142,000 (5:3:2) | ($71,000) | ($42,600) | ($28,400) | ($142,000) |
| Balance | $14,000 | $14,400 | ($14,400) | $14,000 |
| Absorb C's deficiency in 5:3 | ($9,000) | ($5,400) | $14,400 | $0 |
| **Safe payment** | **$5,000** | **$9,000** | **$0** | **$14,000** |

#### Cash Priority Program

A cash priority program fixes, in advance, the order in which each dollar of distributable cash goes to partners. It produces the same payments as the safe payments schedule at each distribution date.

**Principle:** the partner with the lowest MLAP is the first to be exhausted by losses, so that partner is paid last. Partners with higher MLAP values are paid first until their MLAP is reduced to the next level.

With MLAP values $m_{(1)} \ge m_{(2)} \ge \dots \ge m_{(n)}$ sorted from highest to lowest, tier $k$ is paid to the top $k$ partners (group $G_k$) in proportion to their profit shares:

$$T_k = \left(m_{(k)} - m_{(k+1)}\right)\sum_{j \in G_k} p_j, \qquad m_{(n+1)} = 0$$

**Example: Program for the Installment Liquidation**

| Partner | Capital | Profit share | MLAP = capital / share |
| --- | --- | --- | --- |
| A | $100,000 | 50\% | $200,000 |
| B | $66,000 | 30\% | $220,000 |
| C | $20,000 | 20\% | $100,000 |

Ranked from highest MLAP: B ($220,000), A ($200,000), C ($100,000).

| Tier | Recipients | Computation | Amount | Split |
| --- | --- | --- | --- | --- |
| 1 | B | $(220{,}000 - 200{,}000) \times 0.30$ | $6,000 | B 100% |
| 2 | A and B | $(200{,}000 - 100{,}000) \times 0.80$ | $80,000 | A 5/8 ($50,000), B 3/8 ($30,000) |
| 3 | A, B, and C | $100{,}000 \times 1.00$ | $100,000 | 5:3:2 (A $50,000, B $30,000, C $20,000) |

The tiers total $186,000, equal to total capital.

Applying the program to the three events, cash is distributed from the lowest unfinished tier:

| Tier | Event 1 | Event 2 | Event 3 |
| --- | --- | --- | --- |
| 1: B only | $6,000 |  |  |
| 2: A and B (5:3) | $10,000 (A $6,250, B $3,750) | $35,000 (A $21,875, B $13,125) | $35,000 (A $21,875, B $13,125) |
| 3: A, B, C (5:3:2) |  |  | $25,000 (A $12,500, B $7,500, C $5,000) |
| **Total cash** | **$16,000** | **$35,000** | **$60,000** |

Totals by partner are A $62,500, B $43,500, and C $5,000, matching the safe payments schedule.

Tier 3 is already in the profit ratio, so realization losses allocated in the profit ratio are absorbed entirely by that tier. Its $100,000 shrinks to $25,000 after $75,000 of losses. This works because a loss $L$ allocated in the profit ratio lowers every partner's MLAP by the same amount, so the gaps between MLAP levels, and therefore the tier amounts above the last tier, do not change.

**Limitation:** the program assumes that losses are shared in the same ratio as profits. If the agreement uses a different loss ratio, or specifically allocated items, recompute MLAP and the tiers using the loss ratio.

### Tax Overlay (U.S. Illustration)

Rules differ by jurisdiction and change over time, so verify current law before applying.

| Provision | Effect in liquidation |
| --- | --- |
| IRC §731(a)(1) | A partner recognizes gain on a distribution only to the extent money (and marketable securities treated as money) exceeds the partner's outside basis |
| IRC §731(a)(2) | A loss is recognized on a liquidating distribution only if the distribution consists solely of money, unrealized receivables, and inventory, and the basis exceeds the amount received |
| IRC §732(b) | Basis of property distributed in liquidation is the partner's outside basis reduced by money received, allocated per §732(c) |
| IRC §735 | Character and holding period of distributed property. Distributed inventory and unrealized receivables retain ordinary character (for inventory, if sold within five years) |
| IRC §751 | "Hot assets" (unrealized receivables and substantially appreciated inventory) can create ordinary income, including on disproportionate distributions |
| IRC §752(b) | A decrease in a partner's share of partnership liabilities, such as on payment of creditors, is treated as a cash distribution |
| IRC §704(b) regulations | Substantial economic effect typically requires liquidating distributions in accordance with positive capital account balances and either a deficit restoration obligation or a qualified income offset |
| IRC §704(c)(1)(B) and §737 | Contributed built-in gain property distributed to another partner (or a partner receiving other property) within seven years can trigger gain |
| IRC §708(b)(1) | A partnership terminates when no part of any business continues to be carried on by any of its partners in a partnership. The former technical termination rule was repealed for tax years beginning after December 31, 2017 |
| Form 1065 | The final return is marked as final, and the K-1s report the final capital account and distributions |

**Example: Outside Basis Roll-Through for Partner A**

This example uses the installment liquidation data and assumes that partnership liabilities are shared 50% by A, that book capital equals tax capital (no §704(c) layers), and that loss limitation rules do not apply.

| Item | Amount |
| --- | --- |
| Outside basis at start (capital $100,000 + 50\% × $40,000 liabilities) | $120,000 |
| Share of realization losses (50% × $75,000) | ($37,500) |
| Deemed distribution on payment of liabilities (50% × $40,000) | ($20,000) |
| Cash distributions ($6,250 + $21,875 + $34,375) | ($62,500) |
| **Ending outside basis** | **$0** |

No gain or loss arises on liquidation because the basis exactly equals the cash received. If a partner's outside basis differs from book capital (for example, because of a §754 adjustment or §704(c) built-in gain), a gain or loss can arise on the final distribution.

### Implementation Script

The following Python code reproduces the safe payments schedule, the cash priority program, and the installment liquidation example. It uses `decimal.Decimal` to avoid binary floating-point rounding. Behavior of other numeric types may vary.

```python
from decimal import Decimal as D, ROUND_HALF_UP

CENT = D("0.01")

def q(x):
    return x.quantize(CENT, rounding=ROUND_HALF_UP)

def fmt(d):
    return ", ".join(f"{k}={v:,.2f}" for k, v in d.items())

def safe_payments(capitals, ratios, noncash_book, reserve=D(0)):
    """Worst-case safe payments. capitals are balances after realization to date."""
    total_w = sum(ratios.values())
    bal = {k: capitals[k] - (noncash_book + reserve) * ratios[k] / total_w
           for k in capitals}
    active = set(bal)
    while True:
        deficits = {k: v for k, v in bal.items() if k in active and v < 0}
        if not deficits:
            break
        shortfall = -sum(deficits.values())
        for k in deficits:
            bal[k] = D(0)
            active.discard(k)
        if not active:
            raise ValueError("No solvent partners remain in the worst case")
        w = sum(ratios[k] for k in active)
        for k in active:
            bal[k] -= shortfall * ratios[k] / w
    return {k: q(max(v, D(0))) for k, v in bal.items()}

def cash_priority(capitals, ratios):
    """Tiers of the cash priority program, ranked by MLAP (highest paid first)."""
    tw = sum(ratios.values())
    share = {k: ratios[k] / tw for k in ratios}
    mlap = {k: capitals[k] / share[k] for k in capitals}
    order = sorted(mlap, key=mlap.get, reverse=True)
    tiers, group = [], []
    for i, k in enumerate(order):
        group.append(k)
        nxt = mlap[order[i + 1]] if i + 1 < len(order) else D(0)
        gap = mlap[k] - nxt
        if gap > 0:
            gw = sum(share[g] for g in group)
            amount = gap * gw
            split = {g: q(amount * share[g] / gw) for g in group}
            tiers.append((", ".join(group), q(amount), split))
    return tiers

def run_installments(capital, ratios, cash, liabilities, noncash, events):
    total_w = sum(ratios.values())
    for name, book, proceeds in events:
        loss = book - proceeds
        for k in capital:
            capital[k] -= loss * ratios[k] / total_w
        cash += proceeds
        noncash -= book
        paid = min(cash, liabilities)
        cash -= paid
        liabilities -= paid
        if liabilities > 0:
            pay = {k: D(0) for k in capital}      # creditors not yet paid in full
        else:
            pay = safe_payments(capital, ratios, noncash)
        assert sum(pay.values()) <= q(cash), "distribution exceeds cash"
        for k in capital:
            capital[k] -= pay[k]
            cash -= pay[k]
        print(f"{name}: realization loss {loss:,.2f}")
        print("  safe payments:", fmt(pay))
        print("  capital after:", fmt(capital))

ratios = {"A": D(50), "B": D(30), "C": D(20)}
start = {"A": D(100000), "B": D(66000), "C": D(20000)}

for label, amount, split in cash_priority(start, ratios):
    print(f"Tier [{label}] amount {amount:,.2f} | "
          + ", ".join(f"{k}={v:,.2f}" for k, v in sorted(split.items())))

events = [("Sell inventory", D(70000), D(40000)),
          ("Collect receivables", D(50000), D(35000)),
          ("Sell equipment", D(90000), D(60000))]
run_installments(dict(start), ratios, D(16000), D(40000), D(210000), events)

reserve_case = safe_payments({"A": D(85000), "B": D(57000), "C": D(14000)},
                             ratios, D(140000), reserve=D(2000))
print("Event 1 with 2,000 reserve:", fmt(reserve_case))
```

**Output**

```plaintext
Tier [B] amount 6,000.00 | B=6,000.00
Tier [B, A] amount 80,000.00 | A=50,000.00, B=30,000.00
Tier [B, A, C] amount 100,000.00 | A=50,000.00, B=30,000.00, C=20,000.00
Sell inventory: realization loss 30,000.00
  safe payments: A=6,250.00, B=9,750.00, C=0.00
  capital after: A=78,750.00, B=47,250.00, C=14,000.00
Collect receivables: realization loss 15,000.00
  safe payments: A=21,875.00, B=13,125.00, C=0.00
  capital after: A=49,375.00, B=29,625.00, C=11,000.00
Sell equipment: realization loss 30,000.00
  safe payments: A=34,375.00, B=20,625.00, C=5,000.00
  capital after: A=0.00, B=0.00, C=0.00
Event 1 with 2,000 reserve: A=5,000.00, B=9,000.00, C=0.00
```

### Forensic Accounting Perspective

Liquidation concentrates risk because insiders control which assets are sold, to whom, at what price, and who is paid first. Records are often incomplete, and dissolution can be timed to preempt an audit or creditor action.

#### Red Flags and Procedures

| Red flag | Possible scheme | Procedure |
| --- | --- | --- |
| Distributions to partners before outside creditors are paid or reserved | Preferential or fraudulent transfer to insiders | Match each distribution to the creditor payment schedule at that date, and test against a safe payments recomputation |
| Distribution to a partner exceeds the worst-case safe payment | Disguised advance on a deficient capital account, or return of capital to a favored partner | Compute $D_i - S_i$ per partner per event, and trace who bore the eventual shortfall |
| Noncash assets sold to partners, relatives, or affiliates at low prices | Value transfer to insiders | Compare to appraisals and market prices, and test for competitive bids and related-party links |
| Realization ratios (proceeds divided by book value) differ widely across similar assets | Selective underpricing | Compute recovery ratios by asset class and compare to benchmarks |
| Liquidation expenses paid to related vendors, or expenses rising near the end | Padding expenses to extract cash or reduce profit allocated to others | Vendor analysis, invoice vouching, and comparison with budgeted expenses |
| Unrecorded or late-recorded liabilities | Understating obligations so partners can be paid first | Search for unrecorded liabilities, subsequent disbursements, and legal claims |
| Partner loans repaid in full despite a debit capital balance | Ignoring the right of offset | Recompute partner net positions (capital plus loans) at each distribution |
| Deficiency of a partner waived or written off without documentation | Shifting losses to other partners or creditors | Inspect the agreement, release documents, and the partner's financial capacity |
| Backdated dissolution date or amended agreement | Choosing a cutoff that fixes allocation or avoids liability | Compare metadata, signatures, bank activity, and tax filings to the claimed date |
| New investor or partner money used to pay "return of capital" in the liquidation | Ponzi-type structure | Trace source and use of funds, and compare distributions to realized income |
| Capital balances do not reconcile to the K-1 Item L or to the final return | Errors or manipulation | Roll-forward recomputation per partner |

#### Recomputation Tests

**Safe payment compliance:** for partner $i$ at each distribution date, compute the excess over safe payments:

$$X_i = D_i - S_i$$

A positive $X_i$ means the partner received more than the worst-case amount and needs explanation.

**Final zero-balance test:** after complete liquidation, each partner's residual capital should be zero:

$$R_i = K_{i,\text{beg}} - p_i L_{\text{total}} + \text{contributions}_i - \sum D_i = 0$$

**Recovery ratio:** by asset class, the ratio of proceeds to book value shows where value was lost:

$$\rho_a = \frac{R_a}{B_a}$$

**Example: Distribution Exceeding the Safe Payment**

In the installment liquidation, Event 1 had $16,000 of distributable cash. Suppose the partnership instead paid A $3,000, B $3,000, and C $10,000.

| Partner | Safe payment | Actual | Excess ($D_i - S_i$) |
| --- | --- | --- | --- |
| A | $6,250 | $3,000 | ($3,250) |
| B | $9,750 | $3,000 | ($6,750) |
| C | $0 | $10,000 | $10,000 |

C received $10,000 although C's worst-case deficiency was $14,000. The distribution effectively advanced cash against a capital account that could not support it. In this example C ultimately received $5,000 in total, so C was overpaid by $5,000 relative to the entitlement, and A and B were underpaid. A forensic accountant would ask who authorized the payment, what relationship C has with the decision-makers, and whether the partners agreed in writing to depart from the safe payments approach.

**Example: Recovery Ratios**

| Asset class | Book value | Proceeds | Recovery ratio |
| --- | --- | --- | --- |
| Inventory | $70,000 | $40,000 | 57.1% |
| Receivables | $50,000 | $35,000 | 70.0% |
| Equipment | $90,000 | $60,000 | 66.7% |
| **Total** | **$210,000** | **$135,000** | **64.3%** |

Low recovery on a single class (here, inventory) is not itself evidence of manipulation, but it prompts tests of buyer identity, sale process, and comparable prices.

**Documents to obtain:** the executed partnership agreement and amendments, the dissolution notice and any court orders, closing trial balance at the cutoff date, schedules of assets sold with buyer identities and prices, appraisals, creditor claim lists, bank statements, distribution authorizations, partner loan agreements, releases of deficiency obligations, Form 1065 and K-1s, and correspondence among partners about timing and price.

### Common Errors

- Distributing cash to partners before outside creditors are paid or reserved.
- Distributing cash in the profit ratio rather than according to positive capital balances.
- Computing safe payments from actual (current) capital rather than from the worst-case loss on all remaining noncash assets.
- Reallocating a deficient partner's balance using the original ratio (including the deficient partner) instead of the relative ratio of the remaining partners.
- Paying a partner's loan in full without considering the right of offset against that partner's capital deficiency.
- Charging liquidation expenses to partners in the capital ratio instead of the profit and loss ratio.
- Omitting a reserve for anticipated liquidation expenses and then having insufficient cash.
- Recording a claim against a deficient partner as an asset without evaluating collectibility.
- Failing to revalue assets to fair value before distributing them in kind.
- Applying a cash priority program built on a profit ratio when the agreement specifies a different loss ratio.
- Ignoring the difference between book capital and tax outside basis when reporting gain or loss on final distribution.

**Conclusion**

Partnership liquidation settles claims in a strict order: outside creditors, then partner loans (subject to offset), then partner capital. Realization gains and losses go to partners in the profit and loss ratio, and cash goes to partners according to their resulting capital balances. A lump-sum liquidation is straightforward but delays distributions. An installment liquidation needs safe payments (or an equivalent cash priority program) to avoid overpaying partners before the final outcome is known, and the worst-case assumptions shift deficiency risk to solvent partners. Because insiders control asset sales, timing, and the order of payments, forensic work focuses on related-party sales, preferential distributions, expense padding, unrecorded liabilities, and the reconciliation of capital accounts to zero.

**Related Topics**

- Partner capital deficiencies and loss absorption rules
- Insolvent partnerships, bankruptcy of partners, and dual priority (marshaling) rules
- Statement of realization and liquidation and liquidation basis reporting (ASC 205-30)
- Fraudulent transfers and preferential payments in dissolution
- Admission, withdrawal, and retirement of partners
- Hypothetical liquidation at book value (HLBV) and distribution waterfalls in funds
- Tax basis capital reporting, §754 elections, and §751 hot assets
- Wind-down of investment funds and clawback provisions