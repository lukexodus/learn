## Indirect, Mutual, and Complex Ownership Structures


### Overview

Real corporate groups rarely consist of one parent directly holding shares in each subsidiary. A parent may own a subsidiary that owns another subsidiary (indirect ownership), two group members may own shares in each other (mutual or reciprocal holdings), or several entities may hold overlapping stakes in a web of cross-holdings. Consolidation has to answer three questions in these structures:

1. **Control:** Which entities does the parent control, and when does a chain of holdings, or a combination of direct and indirect voting rights, produce control?
2. **Effective ownership:** What percentage of each subsidiary's income and net assets belongs to the parent's owners, and what percentage belongs to the noncontrolling interest (NCI)?
3. **Elimination:** How are investments, reciprocal holdings, and circular capital removed so that the group's equity is not overstated?

*Refresher on control and the NCI:* A parent consolidates an entity it controls, which means it has power over it, exposure to variable returns, and the ability to use that power to affect the returns (IFRS 10.7). Control is a judgment about power, **not an ownership arithmetic result**. The NCI is the equity in a subsidiary not attributable, directly or indirectly, to the parent. It is presented within consolidated equity, separately from the equity of the parent's owners.

*Refresher on treasury shares:* An entity's own shares that it or another group member has reacquired are treasury shares. They are deducted from equity and carry no gain, loss, or income (IAS 32.33 and AG36).

**Key Points**

- **Control is separate from ownership.** A parent can control a subsidiary through a chain even when its effective ownership is small. Consolidation then reports 100% of the subsidiary, and the NCI carries the outside owners' share.
- **Effective ownership** multiplies percentages along a chain and adds across independent paths. It determines attribution of income and net assets to the parent and the NCI.
- **Pyramids** can give control over a large asset base with a small cash-flow stake, so they raise forensic and governance concerns.
- **Connecting affiliates** (a "D-shaped" structure) combine direct and indirect holdings in the same entity. Combined voting power may or may not equal control, so apply the control model.
- **Shares of the parent held by a subsidiary** are treated as treasury shares in the consolidated statements (IAS 32.33 and AG36; ASC 810-10-45-5). The investment is eliminated against consolidated equity, and no income is recognized on it.
- The **conventional method** (simultaneous equations) is a legacy textbook approach and a useful analytical tool for economic ownership. It is not the accepted accounting for subsidiary-held parent shares. [Inference: based on the treasury-share requirements cited.]
- **Cross-holdings among subsidiaries** are resolved by simultaneous equations or by a matrix. The consolidated totals are unaffected, and only the split between parent and NCI changes.
- A sale of shares by a **middle-tier** entity to outsiders, with control retained, is an equity transaction. The equity adjustment is shared between the parent's owners and the middle-tier NCI.
- Some jurisdictions restrict or prohibit a subsidiary from holding the parent's shares. Confirm local company law.
- Paragraph references and wording vary by standard version and jurisdiction, and behavior may vary by facts and circumstances. Verify against the framework currently applicable to the reporting entity.

### Standards Framework

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Control model | IFRS 10.5 to 18 | Voting interest model (ASC 810-10-15-8) and VIE model (ASC 810-10-25) |
| De facto power and insufficient majority | IFRS 10 B41 to B46 | Judgment under the VIE model, or de facto control analysis |
| Agents and de facto agents | IFRS 10 B58 to B72 (principal and agent), B73 to B75 (other parties) | ASC 810-10-25-42 to 25-44 (related parties in VIE analysis) |
| Reassessment of control | IFRS 10.8 and B80 to B85 | ASC 810-10-25-38A to 25-38J |
| Consolidation procedures and NCI | IFRS 10 B86 and B94 | ASC 810-10-45 |
| Parent shares held by a subsidiary | IAS 32.33 and AG36 (treasury shares) | ASC 810-10-45-5 |
| Earnings per share | IAS 33: treasury shares are excluded from the denominator | ASC 260 |
| Ownership changes without loss of control | IFRS 10 B96 | ASC 810-10-45-23 |
| Equity method (associates and joint ventures) | IAS 28 | ASC 323 |
| Related party disclosure | IAS 24 | ASC 850 |
| Group structure and judgments disclosure | IFRS 12.7 to 10, 12.12 | ASC 810-10-50 |
| Deferred tax on outside basis differences | IAS 12.39 and 12.44 | ASC 740-30 |

### Terminology

| Term | Meaning |
| --- | --- |
| Direct ownership | Shares held by the investor in the investee's own register |
| Indirect ownership | Ownership held through one or more intermediate entities |
| Effective ownership | The investor's ultimate economic share of an entity's income and net assets, across all paths |
| Pyramid (multi-tier) | A chain such as P owns S1, S1 owns S2, S2 owns S3 |
| Connecting affiliates (D-shaped) | The parent and a subsidiary both hold shares in a third entity |
| Mutual (reciprocal) holding | Entity A holds shares in B, and B holds shares in A |
| Cross-holding | A circular or overlapping network of reciprocal holdings among three or more entities |
| Voting power | Share of votes that can be cast, which may differ from share of cash-flow rights |
| Cash-flow rights | Share of dividends and residual claim on net assets |

### Effective Ownership Mathematics

**Single chain.** If each tier holds fraction $p_k$ of the next entity:

$$E_{P \rightarrow S_n} = \prod_{k=1}^{n} p_k$$

**Independent paths.** Sum the products of all separate paths:

$$E = \sum_{\text{paths}} \prod p_k$$

**General case with cross-holdings.** Let $d$ be the vector of the parent's direct holdings in each subsidiary. Let $W$ be the matrix whose entry $W_{ij}$ is the fraction of entity $j$ held by entity $i$, among the subsidiaries. Let $e$ be the vector of each entity's own income, before any income from investments in other group members. Total income $T$, which includes the income that flows through investments, satisfies:

$$T = e + W\,T \quad\Rightarrow\quad T = (I - W)^{-1}e$$

The parent's effective share of each entity's own income is:

$$\varepsilon^{T} = d^{T}(I - W)^{-1}$$

The NCI's effective share in entity $k$ is then:

$$n_k = 1 - \varepsilon_k$$

Total consolidated income is $\sum_k e_k$ in every case. Only its split changes.

**Control versus ownership**

$$V_{group} = v_{direct} + \sum_{c \in controlled} v_c$$

where $v_c$ is the voting share held by a controlled intermediate entity $c$. The group's combined voting power is an input to the control analysis, not the answer. A combined voting power above 50% usually indicates power, but a combined power below 50% can still amount to de facto control if the remaining holders are widely dispersed (IFRS 10 B41 to B46).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 310" width="800" height="310" font-family="Arial, sans-serif" font-size="12">
<title>Ownership Structure Patterns (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Ownership Structure Patterns (svg_diagram)</text>
<text x="125" y="50" text-anchor="middle" font-weight="bold">A. Pyramid (svg_diagram)</text>
<rect x="80" y="62" width="90" height="36" fill="#e8f0fe" stroke="#333" />
<text x="125" y="85" text-anchor="middle">P</text>
<rect x="80" y="152" width="90" height="36" fill="#e6f4ea" stroke="#333" />
<text x="125" y="175" text-anchor="middle">S1</text>
<rect x="80" y="242" width="90" height="36" fill="#fff4e5" stroke="#333" />
<text x="125" y="265" text-anchor="middle">S2</text>
<line x1="125" y1="98" x2="125" y2="150" stroke="#333" stroke-width="2" marker-end="url(#ownarr)" />
<text x="135" y="128">80%</text>
<line x1="125" y1="188" x2="125" y2="240" stroke="#333" stroke-width="2" marker-end="url(#ownarr)" />
<text x="135" y="218">75%</text>
<text x="125" y="298" text-anchor="middle">Effective in S2 = 60%</text>
<text x="410" y="50" text-anchor="middle" font-weight="bold">B. Connecting affiliates (svg_diagram)</text>
<rect x="365" y="62" width="90" height="36" fill="#e8f0fe" stroke="#333" />
<text x="410" y="85" text-anchor="middle">P</text>
<rect x="275" y="170" width="90" height="36" fill="#e6f4ea" stroke="#333" />
<text x="320" y="193" text-anchor="middle">S1</text>
<rect x="455" y="170" width="90" height="36" fill="#fff4e5" stroke="#333" />
<text x="500" y="193" text-anchor="middle">S2</text>
<line x1="390" y1="98" x2="332" y2="168" stroke="#333" stroke-width="2" marker-end="url(#ownarr)" />
<text x="344" y="126">70%</text>
<line x1="430" y1="98" x2="488" y2="168" stroke="#333" stroke-width="2" marker-end="url(#ownarr)" />
<text x="466" y="126">20%</text>
<line x1="365" y1="188" x2="453" y2="188" stroke="#333" stroke-width="2" marker-end="url(#ownarr)" />
<text x="400" y="182">40%</text>
<text x="410" y="240" text-anchor="middle">Effective in S2 = 20% + 70% x 40% = 48%</text>
<text x="685" y="50" text-anchor="middle" font-weight="bold">C. Mutual holding (svg_diagram)</text>
<rect x="640" y="62" width="90" height="36" fill="#e8f0fe" stroke="#333" />
<text x="685" y="85" text-anchor="middle">P</text>
<rect x="640" y="170" width="90" height="36" fill="#fff4e5" stroke="#333" />
<text x="685" y="193" text-anchor="middle">S</text>
<line x1="665" y1="98" x2="665" y2="168" stroke="#333" stroke-width="2" marker-end="url(#ownarr)" />
<text x="625" y="136">80%</text>
<line x1="705" y1="168" x2="705" y2="100" stroke="#333" stroke-width="2" marker-end="url(#ownarr)" />
<text x="712" y="136">10%</text>
<text x="685" y="240" text-anchor="middle">S holds P shares: treasury</text>
<text x="685" y="258" text-anchor="middle">shares in the consolidation</text>
</svg>

### Decision Flow

```mermaid
flowchart TD
    A[Group with indirect, mutual, or cross holdings] --> B[Map legal ownership: direct holdings, voting rights, cash-flow rights]
    B --> C[Assess control of each entity under the control model]
    C --> D{Does a subsidiary hold shares in the parent?}
    D -->|Yes| E[Treat as treasury shares: deduct at cost from consolidated equity, eliminate dividends, exclude from EPS shares]
    D -->|No| F{Do subsidiaries hold shares in each other?}
    E --> F
    F -->|Yes, circular| G[Solve total income T = inverse of I minus W times e]
    F -->|No, chain or D-shape only| H[Compute effective ownership by path products and sums]
    G --> I[Compute effective NCI percentage for each subsidiary]
    H --> I
    I --> J[Consolidate 100% of each controlled entity]
    J --> K[Eliminate investments, intragroup balances, and unrealized profits by seller]
    K --> L[Attribute income, OCI, and equity to parent and NCI on effective percentages]
    L --> M[Reconcile: parent plus NCI equals total consolidated income]
    M --> N[Disclose group structure, NCI, judgments, related parties]
```

### Worked Example 1: Three-Tier Pyramid

**Example**

*Facts* (amounts in currency units, CU)

- P owns 80% of S1. S1 owns 75% of S2.
- P's own income, excluding income from S1, is 500,000.
- S1's own income, excluding income from S2, is 200,000.
- S2's income is 120,000.
- All investments were acquired at book value, so there are no fair-value differentials or goodwill. No dividends were declared.
- S1's equity, measured with its investment in S2 on the equity method, is 1,300,000. S2's equity is 600,000.

*Step 1: Effective ownership*

- P in S2: $80\% \times 75\% = 60\%$. The NCI's effective share in S2 is 40%.
- The NCI's effective share in S1's own income is 20%.

*Step 2: Total income by tier (bottom-up)*

- S2: 120,000.
- S1 total: $200{,}000 + 75\% \times 120{,}000 = 290{,}000$.

*Step 3: Attribution*

| Item | Computation | Amount |
| --- | --- | --- |
| NCI, direct holders of S2 | 25% × 120,000 | 30,000 |
| NCI, holders of S1 | 20% × 290,000 | 58,000 |
| **Total NCI in income** |  | **88,000** |
| Parent's share of S1 total income | 80% × 290,000 | 232,000 |
| P's own income |  | 500,000 |
| **Net income attributable to the owners of the parent** |  | **732,000** |
| **Consolidated net income** | 500,000 + 200,000 + 120,000 | **820,000** |

*Cross-check by effective percentages:*

- NCI from S1's own income: $20\% \times 200{,}000 = 40{,}000$.
- NCI from S2: $40\% \times 120{,}000 = 48{,}000$ (30,000 direct, plus $20\% \times 75\% \times 120{,}000 = 18{,}000$ through S1).
- Total: $40{,}000 + 48{,}000 = 88{,}000$, which matches.

*Step 4: NCI balance*

| Item | Computation | Amount |
| --- | --- | --- |
| NCI, direct holders of S2 | 25% × 600,000 | 150,000 |
| NCI, holders of S1 (includes their share of S2) | 20% × 1,300,000 | 260,000 |
| **Total NCI** |  | **410,000** |

*Cross-check:* The NCI's effective claim on S2 is $40\% \times 600{,}000 = 240{,}000$. This equals 150,000 direct plus $20\% \times 75\% \times 600{,}000 = 90{,}000$ through S1. The remaining 170,000 is the NCI's share of S1's own net assets ($20\% \times 850{,}000$, where 850,000 is $1{,}300{,}000 - 75\% \times 600{,}000$).

*Worksheet income eliminations*

| Entry | Account | Debit | Credit |
| --- | --- | --- | --- |
| E1: S2 | Income from S2 (S1's books) | 90,000 |  |
|  | NCI in net income (direct holders of S2) | 30,000 |  |
|  | Investment in S2 |  | 120,000 |
| E2: S1 | Income from S1 (P's books) | 232,000 |  |
|  | NCI in net income (holders of S1) | 58,000 |  |
|  | Investment in S1 |  | 290,000 |

**Output**

- Consolidated net income is 820,000, with 732,000 to the parent's owners and 88,000 to the NCI.
- P owns only 60% of S2 economically, yet the consolidated statements report 100% of S2's assets, liabilities, income, and expenses.

### Worked Example 2: Connecting Affiliates (D-Shaped)

**Example**

*Facts*

- P owns 70% of S1 and 20% of S2. S1 owns 40% of S2. Outside holders own the other 40% of S2 and 30% of S1.
- P's own income is 300,000. S1's own income, excluding income from S2, is 100,000. S2's income is 200,000.
- No differentials, goodwill, or dividends.

*Control of S2*

- P holds 20% directly. Its controlled subsidiary S1 holds 40% of the votes. The group's combined voting power is $20\% + 40\% = 60\%$, so P controls S2, provided the votes carry the usual rights and no other facts limit them.

*Effective ownership*

- P in S2: $20\% + 70\% \times 40\% = 48\%$.
- Using the matrix: $d = (0.7,\ 0.2)$ and $W_{S1,S2} = 0.4$. Then $(I-W)^{-1}$ is the matrix with rows $(1,\ 0.4)$ and $(0,\ 1)$, so $\varepsilon_{S2} = 0.7 \times 0.4 + 0.2 = 0.48$.

*Attribution*

| Item | Computation | Amount |
| --- | --- | --- |
| S1 total income | 100,000 + 40% × 200,000 | 180,000 |
| NCI, holders of S1 | 30% × 180,000 | 54,000 |
| NCI, direct outside holders of S2 | 40% × 200,000 | 80,000 |
| **Total NCI in income** |  | **134,000** |
| Parent: own |  | 300,000 |
| Parent: 70% of S1 total | 70% × 180,000 | 126,000 |
| Parent: 20% of S2 | 20% × 200,000 | 40,000 |
| **Income attributable to the owners of the parent** |  | **466,000** |
| **Consolidated net income** | 300,000 + 100,000 + 200,000 | **600,000** |

**Output**

- Total: $466{,}000 + 134{,}000 = 600{,}000$.
- The S1 holders' NCI of 54,000 consists of 30,000 from S1's own income and $30\% \times 40\% \times 200{,}000 = 24{,}000$ flowing through S1's stake in S2.
- Effective NCI in S2 is 52%: 40% direct, plus $30\% \times 40\% = 12\%$ through S1.

### Worked Example 3: Subsidiary Holds Shares of the Parent (Mutual Holding)

**Example**

*Facts*

- P owns 80% of S. S owns 10% of P's outstanding shares, bought for 150,000.
- P's own income, excluding income from S, is 400,000.
- S's own income, excluding any dividends from P, is 200,000.
- No differentials, goodwill, or unrealized intragroup profit.

*Treasury method (required accounting)*

The 10% of P held by S is treated as treasury shares of the group.

- Reclassification entry on consolidation: Dr Treasury shares (equity) 150,000; Cr Investment in P shares 150,000.
- No income is recognized by S on the P shares, and any dividends P pays on them are eliminated.
- NCI: $20\% \times 200{,}000 = 40{,}000$.
- Income attributable to the owners of the parent: $400{,}000 + 80\% \times 200{,}000 = 560{,}000$.
- Consolidated net income: $560{,}000 + 40{,}000 = 600{,}000$.
- EPS denominator: P's outstanding shares exclude the 10% held by S.

*Conventional method (analytical comparison)*

Solve the simultaneous equations for each entity's total income:

$$T_P = 400{,}000 + 0.8\,T_S \qquad T_S = 200{,}000 + 0.1\,T_P$$

Substitute:

$$T_P = 400{,}000 + 0.8(200{,}000 + 0.1\,T_P) \Rightarrow 0.92\,T_P = 560{,}000 \Rightarrow T_P = 608{,}695.65$$



$$T_S = 200{,}000 + 0.1 \times 608{,}695.65 = 260{,}869.57$$

| Item | Computation | Amount |
| --- | --- | --- |
| NCI (20% of S total) | 20% × 260,869.57 | 52,173.91 |
| Outside owners of P (90% of P total) | 90% × 608,695.65 | 547,826.09 |
| **Total** |  | **600,000.00** |

**Output**

| Measure | Treasury method | Conventional method |
| --- | --- | --- |
| NCI in income | 40,000.00 | 52,173.91 |
| Income to owners of the parent | 560,000.00 | 547,826.09 |
| Consolidated net income | 600,000.00 | 600,000.00 |

*Interpretation:* The methods differ because the conventional method also credits the NCI with its indirect share of P's earnings through S's 10% stake in P. The treasury method ignores that loop, because the shares are treated as if P (the group) had repurchased them. The treasury method is the accepted consolidation accounting. [Inference: the conventional-method figures are a measure of economic claims, not reported amounts.]

### Worked Example 4: Cross-Holdings Between Two Subsidiaries

**Example**

*Facts*

- P owns 70% of S1 and 60% of S2. S1 owns 20% of S2. S2 owns 10% of S1. Outsiders hold the remaining 20% of S1 and 20% of S2.
- S1's own income, excluding income from S2, is 100,000. S2's own income, excluding income from S1, is 200,000.

*Simultaneous equations*

$$T_1 = 100{,}000 + 0.2\,T_2 \qquad T_2 = 200{,}000 + 0.1\,T_1$$



$$T_1 = 100{,}000 + 0.2(200{,}000 + 0.1\,T_1) \Rightarrow 0.98\,T_1 = 140{,}000 \Rightarrow T_1 = 142{,}857.14$$



$$T_2 = 200{,}000 + 14{,}285.71 = 214{,}285.71$$

*Attribution*

| Holder | Computation | Amount |
| --- | --- | --- |
| NCI in S1 | 20% × 142,857.14 | 28,571.43 |
| NCI in S2 | 20% × 214,285.71 | 42,857.14 |
| **Total NCI** |  | **71,428.57** |
| Parent: 70% of S1 | 70% × 142,857.14 | 100,000.00 |
| Parent: 60% of S2 | 60% × 214,285.71 | 128,571.43 |
| **Total to the parent's owners (excluding P's own income)** |  | **228,571.43** |
| **Combined** |  | **300,000.00** |

*Matrix check:* $W = \begin{pmatrix}0 & 0.2\quad 0.1 & 0\end{pmatrix}$, $d = (0.7,\ 0.6)$, and $(I-W)^{-1} = \frac{1}{0.98}\begin{pmatrix}1 & 0.2\quad 0.1 & 1\end{pmatrix}$. Then $\varepsilon_1 = \frac{0.7 + 0.06}{0.98} = 77.55\%$ and $\varepsilon_2 = \frac{0.14 + 0.6}{0.98} = 75.51\%$. The parent's share is $77.55\% \times 100{,}000 + 75.51\% \times 200{,}000 \approx 228{,}571$.

**Output**

- Effective NCI is 22.45% in S1's own income and 24.49% in S2's own income.
- Consolidated income of 300,000 is the same as it would be without the cross-holdings.
- Each subsidiary's investment in the other is eliminated against the other's equity. The simultaneous equations only determine the NCI.

### Worked Example 5: Sale of Shares by a Middle-Tier Entity

**Example**

*Facts*

- P owns 80% of S1. S1 owns 75% of S2. S2's net assets at consolidated carrying amounts, including goodwill, are 1,000,000.
- S1 sells 15 percentage points of S2 (75% down to 60%) to outsiders for 220,000. S1 retains control of S2. Transaction costs and tax are ignored.

*Effective percentages*

- P in S2 before: $80\% \times 75\% = 60\%$. After: $80\% \times 60\% = 48\%$.
- The cash of 220,000 is held in S1. P owns 80% of S1.

*Adjustments*

- P's effective share of S2's net assets falls by $12\% \times 1{,}000{,}000 = 120{,}000$.
- P's effective share of the cash received rises by $80\% \times 220{,}000 = 176{,}000$.
- Equity attributable to the owners of the parent: $176{,}000 - 120{,}000 = +56{,}000$.
- NCI: $120{,}000 + 20\% \times 220{,}000 = 120{,}000 + 44{,}000 = +164{,}000$.

*Consolidated entry*

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | 220,000 |  |
| Noncontrolling interest |  | 164,000 |
| Additional paid-in capital (equity attributable to owners of the parent) |  | 56,000 |

**Output**

- No gain is recognized, because control of S2 is retained. The difference is an equity transaction.
- The credit to equity is split between the owners of the parent (56,000) and S1's NCI. The NCI also picks up its share of the cash, which is why the NCI credit is larger than the 120,000 increase in S2's outside interests.

### Unrealized Intragroup Profit in Multi-Tier Groups

*Refresher:* Unrealized intragroup profit is eliminated in full. The elimination is attributed to the **seller's** equity holders. A downstream sale by the parent is borne entirely by the owners of the parent. A sale by a subsidiary is shared between the parent and the NCI according to ownership of that subsidiary.

**Example**

- Using the structure of Worked Example 1, S2 sells goods to P at a profit, and 10,000 of that profit is unrealized at year-end.
- The deferral reduces S2's income by 10,000. S2's direct NCI (25%) bears 2,500.
- S1 receives 75% of the reduction, which is 7,500. P's owners bear $80\% \times 7{,}500 = 6{,}000$ and S1's NCI bears $20\% \times 7{,}500 = 1{,}500$.
- Total borne by the NCI: $2{,}500 + 1{,}500 = 4{,}000$. The parent bears 6,000. Total: 10,000.

### Acquisition Accounting and Goodwill in Indirect Structures

- When a parent acquires an intermediate holding company, it acquires control of the entire subtree at the same moment. The acquisition accounting measures identifiable net assets of the intermediate entity **and** its subsidiaries at fair value, and the NCI is measured at the acquisition date (fair value, or the proportionate share where IFRS permits).
- Goodwill arises on the combined acquisition. It is allocated to the cash-generating units (or reporting units) that benefit, which may sit in different tiers.
- If a parent later buys shares in a lower-tier subsidiary from outsiders, and control was already held, the purchase is an equity transaction between owners. No goodwill is recognized.
- Fair-value differentials and their amortization in a lower-tier subsidiary reduce the adjusted income that is then attributed through each tier.

### Control Assessment in Complex Structures

| Structure | Typical issue | Consolidation consequence |
| --- | --- | --- |
| Majority-owned chain | Control through each link | Consolidate each controlled entity; NCI on effective percentages |
| Combined direct and indirect voting below 50% | De facto control may still exist | Apply IFRS 10 B41 to B46: size of holding relative to dispersion, voting patterns, rights from other arrangements |
| Voting versus economic rights differ | Class A and B shares, voting trusts, golden shares | Control follows power over relevant activities; attribution follows rights to income and net assets |
| Nominee or de facto agent | Another party acts on the parent's behalf (IFRS 10 B73 to B75) | Aggregate the agent's rights with the parent's |
| Structured entity or VIE | Control is through contract, not votes | Consolidate if control exists. Outside holders' interests are the NCI, measured by contract terms |
| Circular ownership with no controlling holder | A holds 30% of B, B holds 30% of A | Neither may control. Equity-method accounting and reciprocal-holding adjustments apply. [Verify the specific treatment in IAS 28 and ASC 323 for reciprocal investments.] |

A change in the ownership web (a new cross-holding, a lapse of a voting agreement, or a dilution at a lower tier) is a trigger to reassess control.

### Tax and Dividend Effects

- **Dividends flow through tiers.** A dividend paid by S2 to S1, and then by S1 to P, is eliminated on consolidation. Only dividends paid to outside holders (the NCI at each tier, and the parent's own shareholders) leave the group.
- **Outside basis differences** are assessed at each tier. A deferred tax liability on undistributed earnings is recognized unless the parent can control the timing of reversal and it is probable the difference will not reverse in the foreseeable future (IAS 12.39).
- **Withholding taxes** on intragroup dividends across tiers can accumulate. They are included in the tax cost of repatriation where relevant.
- **Dividends on parent shares held by a subsidiary** are eliminated, and the group does not recognize income on them.

### Presentation and Disclosure

**Statement of financial position**

- Treasury shares held by subsidiaries are deducted from consolidated equity.
- NCI is presented within equity, separately from equity attributable to the owners of the parent.

**Statement of profit or loss and OCI**

- Consolidated income is presented at 100% of each controlled entity, with the attribution to the owners of the parent and to the NCI shown beneath.

**Statement of changes in equity**

- An NCI column shows movements, including ownership changes at lower tiers. The parent-equity columns show the offsetting equity adjustment.

**Earnings per share**

- The numerator is profit attributable to the parent's ordinary shareholders. The denominator excludes shares of the parent held by subsidiaries.

**Disclosures (IFRS 12.10, 12.12; ASC 810-10-50)**

- The composition of the group, including the proportion of ownership and voting interests held by the NCI in each subsidiary with a material NCI.
- Significant judgments about control, including cases where the entity controls with less than a majority of votes, or does not control with a majority of votes (IFRS 12.7 to 9).
- Summarized financial information for each subsidiary with material NCI.
- Related party relationships and transactions among group members and with entities outside the group (IAS 24; ASC 850).

### Consolidation Worksheet Workflow

1. Build a full ownership map: legal owner, percentage of votes, percentage of cash-flow rights, share class, and date for every holding.
2. Assess control for each entity, including combined direct and indirect voting rights, agents, potential voting rights, and structured entity arrangements.
3. Identify any holdings by subsidiaries in the parent's shares and any circular or reciprocal holdings among subsidiaries.
4. Treat parent shares held by subsidiaries as treasury shares: reclassify cost to equity, eliminate dividends, and adjust the EPS denominator.
5. Compute effective ownership for each entity using path products and sums, or the matrix solution when cycles exist.
6. Eliminate investments against equity at each tier, working from the lowest tier upward, and recognize goodwill and fair-value differentials.
7. Compute adjusted income at each tier: remove income from investments, add differential amortization, and defer or release intragroup profits by seller.
8. Attribute income and OCI to the parent and the NCI on effective percentages, and roll forward the NCI.
9. Process ownership changes at any tier as equity transactions when control is kept, or as loss of control when it is not.
10. Recognize deferred taxes on outside basis differences at each tier.
11. Reconcile: total consolidated income equals the sum of entity own incomes after adjustments, and equals the parent share plus the NCI share.
12. Prepare group structure disclosures and related party notes.

### Common Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Applying the direct holding percentage to a lower-tier subsidiary | Wrong NCI and wrong parent share | Use effective ownership across all paths |
| Consolidating only the parent's effective share of a lower-tier subsidiary | Assets, liabilities, income, and expenses understated | Consolidate 100% of every controlled entity |
| Concluding control from combined voting power alone | Entities wrongly consolidated or omitted | Apply the control model, including power, returns, and de facto factors |
| Treating subsidiary-held parent shares as an investment asset | Equity overstated, income recognized on own shares | Treat as treasury shares and eliminate |
| Recognizing dividend income on parent shares held by a subsidiary | Income overstated | Eliminate the dividend |
| Including subsidiary-held parent shares in the EPS denominator | EPS understated | Exclude them |
| Ignoring cross-holdings among subsidiaries when computing NCI | NCI and parent income misallocated | Solve the simultaneous equations or use the matrix |
| Attributing a middle-tier sale gain to profit or loss | Profit overstated | Record in equity and split between parent owners and middle-tier NCI |
| Attributing the whole equity adjustment to the parent | NCI understated | Allocate by effective percentages |
| Charging upstream unrealized profit only to the parent | NCI overstated | Share by the seller's ownership at each tier |
| Computing NCI percentages that sum to more than 100% with the parent | Arithmetic or ownership map error | Reconcile the ownership map: all holders of each entity sum to 100% |
| Not reassessing control after a lower-tier ownership change | Stale consolidation scope | Reassess whenever facts change (IFRS 10.8) |

### Forensic Accounting Perspective

Layered and circular structures create room to hide control, inflate equity, move assets out of reach, and obscure who benefits. They are common in fraud, related-party abuse, and tax avoidance cases.

**Typical schemes and distortions**

- **Capital inflation by circular investment:** Entities pass the same cash around a circle of share subscriptions so that each entity's separate statements show more equity than the group actually holds.
- **Engineered pyramids:** A parent controls a large asset base through chains of 51% holdings, which leaves a small cash-flow stake while it directs the assets and can extract value ("tunneling") from lower-tier entities.
- **Concealed control:** The parent keeps de facto control of an entity through nominees, voting trusts, side letters, or related-party holders, and leaves it unconsolidated.
- **Inflated NCI or hidden NCI:** The ownership map is manipulated so that profit or losses are attributed to the wrong holders.
- **Treasury share concealment:** Subsidiaries buy the parent's shares to support the share price or to create apparent capital, and the shares are reported as investments.
- **Dividend recycling:** Dividends move up and down the chain to create distributable reserves or taxable events in chosen entities.
- **Related-party counterparties in the chain:** Lower-tier entities transact with friendly outside parties at off-market prices to shift profit.
- **Selective deconsolidation:** A lower-tier entity is diluted by a cooperative holder just enough to deconsolidate losses or debt, while influence is kept.

**Illustration of circular capital**

| Step | Entity A (separate) | Entity B (separate) | Consolidated |
| --- | --- | --- | --- |
| A issues shares for 1,000 cash | Cash 1,000; Equity 1,000 |  | Cash 1,000; Equity 1,000 |
| A buys 100% of B's new shares for 1,000 | Investment in B 1,000 | Cash 1,000; Equity 1,000 | Investment eliminated |
| B uses the 1,000 to buy newly issued A shares for 1,000 | Cash 1,000; Equity up by 1,000 | Investment in A 1,000; Cash 0 | B's investment in A is treasury shares |
| Result | Equity 2,000 | Equity 1,000 | Cash 1,000; Equity 1,000 after deducting treasury shares of 1,000 |

Only 1,000 of real cash exists in the group. A's separate equity of 2,000 and B's investment asset overstate resources, and consolidation with treasury-share treatment reveals the true position.

**Analytical red flags**

- Equity or share capital that increases without a matching increase in external cash.
- Share subscriptions funded by loans or deposits from entities within the same group.
- Subsidiaries that hold the parent's shares, particularly shortly before earnings announcements or share price sensitive dates.
- Ownership percentages in public filings that do not reconcile to share registers, or that sum to more than 100% across holders.
- Intermediate holding companies with no operations in jurisdictions known for secrecy, registered through nominees.
- Entities that are managed, financed, or supplied by the group but described as independent.
- Multiple layers between the parent and the operating business without a business purpose.
- NCI percentages in the financial statements that differ from effective ownership computed from the legal structure.
- Dividends paid within the chain that exceed distributable profits at the paying entity.

**Recalculation tests**

$$\sum_{\text{holders of entity } j} \text{ownership}_j = 100\%$$



$$\varepsilon^{T} = d^{T}(I - W)^{-1}, \qquad n_k = 1 - \varepsilon_k$$



$$NI_{cons} = \sum_k e_k \text{ (after consolidation adjustments)} = NI_{parent\ owners} + NI_{NCI}$$

Compare the recomputed NCI percentages and amounts with those reported. A difference points to a wrong ownership map, an omitted holding, an unrecognized treasury share, or an unrecorded cross-holding.

**Procedures an investigator may apply**

1. Obtain share registers, articles, shareholder agreements, voting trusts, and nominee declarations for every entity in the chain, and reconstruct the ownership map independently.
2. Confirm that holdings for each entity sum to 100% and that every holder is identified, including the ultimate beneficial owner.
3. Test the source of funds for each share subscription by tracing bank movements to detect circular funding.
4. Search the group's investment ledgers for holdings of the parent's own shares and compare them with the treasury share balance.
5. Recompute effective ownership and NCI using the path or matrix method, and compare with the reported NCI.
6. Test each control conclusion, particularly entities excluded from consolidation, using management, financing, supply, and decision-making evidence.
7. Review related-party transactions between tiers for pricing at arm's length.
8. Trace intragroup dividends to cash and to the paying entity's distributable reserves.
9. Review journal entries to investment, equity, and NCI accounts posted near period-end or by senior management.
10. Compare the legal structure chart with the disclosed group structure and with related party notes.

### Practice Problems

**Problem 1 (pyramid).** P owns 60% of S1, S1 owns 70% of S2, and S2 owns 50% of S3. Each link gives control. S3's own income is 100,000. Compute P's effective ownership of S3 and the NCI's effective share of S3's income.

**Solution.**

- Effective ownership: $60\% \times 70\% \times 50\% = 21\%$.
- NCI effective share: $1 - 21\% = 79\%$.
- Of S3's 100,000, the owners of the parent receive 21,000 and the NCI receives 79,000. Consolidated statements still include 100% of S3.

**Problem 2 (connecting affiliates and control).** P owns 60% of S1 and 15% of S2. S1 owns 30% of S2. The remaining 55% of S2 is held by many unrelated investors, none above 3%. Compute effective ownership of S2, and state what the control analysis requires.

**Solution.**

- Effective ownership: $15\% + 60\% \times 30\% = 33\%$. NCI effective share: 67%.
- Combined voting power: $15\% + 30\% = 45\%$, which is not a majority.
- Control is not automatic. Under IFRS 10 B41 to B46, assess whether 45% against widely dispersed holders gives P the practical ability to direct S2's relevant activities. If it does, consolidate 100% of S2 with a 67% effective NCI. If it does not, S2 is an associate under the equity method.

**Problem 3 (mutual holding).** P owns 90% of S. S owns 5% of P. P's own income is 300,000. S's own income is 100,000, excluding any income from P. Compute NCI and income attributable to the owners of the parent under the treasury method and the conventional method.

**Solution.**

- Treasury method: NCI = $10\% \times 100{,}000 = 10{,}000$. Parent: $300{,}000 + 90\% \times 100{,}000 = 390{,}000$.
- Conventional method: $T_P = 300{,}000 + 0.9\,T_S$ and $T_S = 100{,}000 + 0.05\,T_P$.

  $T_P = 300{,}000 + 90{,}000 + 0.045\,T_P$, so $0.955\,T_P = 390{,}000$ and $T_P = 408{,}376.96$.

  $T_S = 100{,}000 + 20{,}418.85 = 120{,}418.85$.

  NCI = $10\% \times 120{,}418.85 = 12{,}041.88$. Parent's outside owners = $95\% \times 408{,}376.96 = 387{,}958.12$.

  Total: 400,000.00.
- The treasury method is the accepted accounting. Both methods give consolidated income of 400,000.

**Problem 4 (cross-holding).** P owns 80% of S1 and 50% of S2. S1 owns 20% of S2, and S2 holds no shares in S1. S1's own income is 80,000 (excluding income from S2) and S2's income is 150,000. Compute the NCI and the parent's effective ownership of S2.

**Solution.**

- Effective ownership of S2: $50\% + 80\% \times 20\% = 66\%$.
- $T_2 = 150{,}000$. $T_1 = 80{,}000 + 20\% \times 150{,}000 = 110{,}000$.
- NCI in S1: $20\% \times 110{,}000 = 22{,}000$. NCI in S2: $30\% \times 150{,}000 = 45{,}000$. Total NCI: 67,000.
- Parent: $80\% \times 110{,}000 + 50\% \times 150{,}000 = 88{,}000 + 75{,}000 = 163{,}000$.
- Check: $163{,}000 + 67{,}000 = 230{,}000 = 80{,}000 + 150{,}000$.

**Problem 5 (middle-tier sale).** P owns 80% of S1, and S1 owns 75% of S2. S2's net assets at consolidated carrying amounts are 1,000,000. S1 sells 10 percentage points of S2 for 140,000 and keeps control. Compute the adjustments to the owners of the parent and to the NCI.

**Solution.**

- P's effective interest in S2 falls from 60% to $80\% \times 65\% = 52\%$, a decrease of 8 points, or $8\% \times 1{,}000{,}000 = 80{,}000$ of net assets.
- P's share of the cash: $80\% \times 140{,}000 = 112{,}000$. Equity attributable to the owners of the parent: $112{,}000 - 80{,}000 = +32{,}000$.
- NCI: $80{,}000 + 20\% \times 140{,}000 = 108{,}000$.
- Entry: Dr Cash 140,000; Cr NCI 108,000; Cr parent equity 32,000. No gain in profit or loss.

**Problem 6 (unrealized profit).** Using the structure of Problem 5 before the sale (P 80% of S1, S1 75% of S2), S2 sells inventory to S1 and 12,000 of profit is unrealized at year-end. Attribute the deferral.

**Solution.**

- S2 is the seller. Direct NCI of S2 (25%) bears 3,000.
- S1 bears 75% = 9,000. P's owners bear $80\% \times 9{,}000 = 7{,}200$, and S1's NCI bears $20\% \times 9{,}000 = 1{,}800$.
- Total NCI: $3{,}000 + 1{,}800 = 4{,}800$. Parent: 7,200. Total: 12,000.

### Conclusion

Indirect, mutual, and complex structures separate three things that are easy to conflate: control, effective ownership, and legal holding. Control decides what is consolidated, and it is consolidated at 100%. Effective ownership, computed by multiplying along chains, adding across paths, and solving simultaneous equations or a matrix where cross-holdings exist, decides how income, OCI, and equity are split between the parent's owners and the NCI. Shares of the parent held by a subsidiary are treasury shares in the consolidated statements, and circular capital is eliminated. Ownership changes at a lower tier are equity transactions while control is kept, with the adjustment shared by effective percentages. In forensic work, an independently rebuilt ownership map and recalculated NCI percentages expose circular funding, concealed control, hidden treasury shares, and engineered pyramids.

**Related Topics**

- Noncontrolling interest attribution and presentation
- Changes in ownership without loss of control
- Loss of control and deconsolidation
- Intragroup profit elimination by direction of sale
- Variable interest entities and structured entity consolidation
- Equity method accounting for associates and joint ventures, including reciprocal investments
- Treasury shares and earnings per share in groups
- Related party transactions and disclosure
- Forensic analysis of ownership structures, beneficial ownership, and circular funding