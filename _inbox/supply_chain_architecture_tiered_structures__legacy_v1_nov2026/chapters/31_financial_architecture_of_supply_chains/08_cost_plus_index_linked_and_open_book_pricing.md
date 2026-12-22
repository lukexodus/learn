## Cost Plus, Index Linked and Open Book Pricing


### Prerequisites

Each prerequisite below is needed for the sections that follow. If one is unfamiliar, learn it first, because the later material builds directly on it.

| Prerequisite | Why it is needed first |
| --- | --- |
| **Cost structure (direct materials, direct labor, overhead, margin)** | Every pricing mechanism in this topic is a rule for combining or adjusting these components. |
| **Fixed price vs variable price contracts** | These mechanisms sit on a spectrum between the buyer bearing cost risk and the supplier bearing it. |
| **Risk allocation and incentives** | The core design question is who bears the risk of cost changes and what behavior each arrangement rewards. |
| **Price indices and inflation** | Index-linked pricing depends on a published reference series, and on how its changes are measured. |
| **Basic percentages and weighted averages** | Formulas for markups, index weights and sharing ratios are all percentage arithmetic. |
| **Supply chain finance and working capital** | Pricing terms interact with payment terms, supplier liquidity and financing cost. |
| **Tiered supply chain structure** | Cost pass-through must be consistent across tiers, or squeezed suppliers absorb the shock. |

**Quick refreshers:**

- **Direct cost:** cost traceable to a unit of output (for example raw material, direct labor).
- **Overhead:** indirect cost shared across outputs (for example plant rent, supervision, utilities).
- **Margin vs markup:** margin is profit as a share of **price**, markup is profit as a share of **cost**. They are not the same number.
- **Price index:** a published series that tracks the price level of a commodity or basket relative to a base period (for example a metals exchange price or a statistical-agency producer price index).
- **Base period:** the reference date at which an index is set to a starting value, such as 100.
- **Moral hazard:** the tendency of a party shielded from a cost to spend less effort controlling it.

$$\text{Markup} = \frac{\text{Price} - \text{Cost}}{\text{Cost}}, \qquad \text{Margin} = \frac{\text{Price} - \text{Cost}}{\text{Price}}$$



$$\text{Margin} = \frac{\text{Markup}}{1 + \text{Markup}}$$



---

### The Core Problem: A Concrete Story

**Example**

A railway operator (the *buyer*) orders custom steel bogie frames from a fabricator (the *supplier*) over a five-year contract. At signing, steel is a large share of the supplier's cost, and nobody can say what steel will cost in year four.

1. **Fixed price.** The buyer wants certainty and the supplier agrees to a flat price. Steel spikes in year two and the supplier loses money on every frame. It cuts inspection effort, delays deliveries or exits.
2. **Pure pass-through.** The supplier asks for reimbursement of whatever it spends. The buyer is exposed to every cost increase and has no way to tell whether the supplier is buying efficiently.
3. **A middle design.** The parties agree that the steel portion of the price moves with a published steel index, the labor portion with a labor-cost index, and the rest stays fixed. Where the buyer needs more assurance about the remainder, the supplier opens relevant cost records for audit.

The three mechanisms in this topic answer one question: **who carries the risk that actual costs differ from the costs assumed at signing, and how can both sides verify what is happening?**

**Key Points**

- **Cost plus** reimburses actual cost and adds a margin.
- **Index-linked** pricing adjusts price by an external, verifiable reference series.
- **Open book** is a transparency regime that gives the buyer access to the supplier's cost data. It is combined with other mechanisms rather than replacing them.
- All three are tools for allocating cost-change risk and for aligning incentives. None is universally best.

---

### The Pricing Spectrum

```mermaid
flowchart LR
    A[Firm fixed price<br/>supplier bears all cost risk] --> B[Fixed price with<br/>economic price adjustment<br/>index-linked]
    B --> C[Target cost with<br/>pain-gain share]
    C --> D[Cost plus with cap<br/>guaranteed maximum price]
    D --> E[Cost plus fixed fee]
    E --> F[Cost plus percentage fee<br/>buyer bears all cost risk]
```

| Mechanism | Cost risk borne by | Typical incentive effect | Verification need |
| --- | --- | --- | --- |
| Firm fixed price | Supplier | Strong cost control, risk of quality shortcuts or claims | Low |
| Index-linked adjustment | Shared: market moves go to buyer, efficiency stays with supplier | Neutral toward efficiency, protects against market shocks | Index selection and weights |
| Target cost with sharing | Shared by ratio | Moderate cost control | Cost records and target setting |
| Cost plus with cap (guaranteed maximum price) | Buyer up to the cap, supplier above | Cost control near the cap | Cost audit |
| Cost plus fixed fee | Buyer | Weak cost control, fee does not grow with cost | Cost audit |
| Cost plus percentage fee | Buyer | Perverse: higher cost raises supplier's profit | Cost audit and close oversight |

---

### Part 1: Cost Plus Pricing

#### Definition

**Cost plus pricing** sets the price as the supplier's allowable cost plus an agreed profit element. It is used when costs cannot be predicted well at signing: development work, one-off or low-volume items, volatile inputs, long-duration projects, and emergencies.

#### Variants

| Variant | Price formula | Notes |
| --- | --- | --- |
| **Cost plus percentage** | $P = C \times (1 + m)$ | Fee grows with cost. Weak incentive to control cost. Prohibited in some public-sector regimes. [Unverified] Specific jurisdictions and agencies differ, so check the applicable rules. |
| **Cost plus fixed fee** | $P = C + F$ | Fee is set at signing and does not change with cost, unless scope changes. |
| **Cost plus incentive fee** | $P = C + F + s \times (T - C)$, bounded by minimum and maximum fee | Fee rises when actual cost falls below target. |
| **Cost plus award fee** | Fee depends partly on a judgmental performance evaluation | Rewards quality or schedule, adds subjectivity. |
| **Cost plus with guaranteed maximum price (GMP)** | $P = \min(C + F, \text{GMP})$ | Buyer's exposure is capped. Common in construction. |
| **Target cost with pain/gain share** | See the section below | Shares both overruns and savings. |

Here $C$ is allowable actual cost, $m$ is the markup rate, $F$ is the fee, $T$ is target cost and $s$ is the supplier's share of savings.

#### Cost Build-Up

A typical allowable-cost model:

$$C = DM + DL + OH + O$$

with overhead often applied through a rate:

$$OH = r_{oh} \times DL$$

where $DM$ is direct material, $DL$ is direct labor, $OH$ is overhead, $O$ is other direct costs and $r_{oh}$ is the overhead absorption rate. The base for overhead (labor hours, labor cost, machine hours) must be agreed in advance.

$$r_{oh} = \frac{\text{Budgeted Overhead}}{\text{Budgeted Allocation Base}}$$

#### Worked Example 1: Cost Plus Percentage and Fixed Fee

**Example**

A supplier produces a batch of custom assemblies.

| Cost element | Amount |
| --- | --- |
| Direct material | 120,000 |
| Direct labor (2,000 hours at 30) | 60,000 |
| Overhead at 80% of direct labor | 48,000 |
| Other direct costs | 12,000 |
| **Allowable cost $C$** | **240,000** |

Cost plus 12% markup:

$$P = 240{,}000 \times 1.12 = 268{,}800$$

Cost plus fixed fee of 28,000:

$$P = 240{,}000 + 28{,}000 = 268{,}000$$

Now suppose actual cost rises by 10% to 264,000 through inefficiency:

| Scheme | Price | Supplier profit |
| --- | --- | --- |
| Cost plus 12% | $264{,}000 \times 1.12 = 295{,}680$ | 31,680 (rose from 28,800) |
| Cost plus fixed fee | $264{,}000 + 28{,}000 = 292{,}000$ | 28,000 (unchanged) |

**Output:** Under a percentage fee, the supplier's profit increases by 2,880 when it becomes less efficient, which is the perverse incentive. Under a fixed fee the supplier is indifferent to the increase, so cost-control incentive is weak but not perverse. All figures are illustrative.

#### Worked Example 2: Target Cost with Pain/Gain Share

Let target cost be $T$, actual cost $C$, target fee $F_0$, supplier's share $s$ of any under- or overrun:

$$F = F_0 + s \times (T - C), \qquad P = C + F$$

Bounded by a floor and ceiling on fee, and often with a price ceiling.

**Example**

- Target cost $T = 1{,}000{,}000$, target fee $F_0 = 80{,}000$, share $s = 40\%$ for the supplier (buyer 60%).
- Fee floor 20,000, ceiling 140,000.

| Actual cost $C$ | $T - C$ | Fee $F = 80{,}000 + 0.4(T - C)$ | Bounded fee | Price $P = C + F$ | Buyer pays vs target |
| --- | --- | --- | --- | --- | --- |
| 900,000 | +100,000 | 120,000 | 120,000 | 1,020,000 | +20,000 |
| 1,000,000 | 0 | 80,000 | 80,000 | 1,080,000 | +80,000 |
| 1,100,000 | −100,000 | 40,000 | 40,000 | 1,140,000 | +140,000 |
| 1,250,000 | −250,000 | −20,000 | 20,000 (floor) | 1,270,000 | +270,000 |

Compared with the target price of 1,080,000 (cost plus target fee), the buyer pays 60,000 less than the baseline at $C = 900{,}000$ and 60,000 more at $C = 1{,}100{,}000$. The supplier's fee moves by 40 cents per currency unit of cost deviation until the floor or ceiling binds.

**Output:** The share ratio makes the supplier care about cost in both directions. Once the fee floor binds (here at $C = 1{,}150{,}000$), the supplier has no additional incentive to limit overruns, so the floor level matters.

The floor binding point is where the unbounded fee equals the floor:

$$80{,}000 + 0.4(1{,}000{,}000 - C) = 20{,}000 \;\Rightarrow\; C = 1{,}150{,}000$$

#### Worked Example 3: Guaranteed Maximum Price

**Example**

GMP = 1,100,000, fee 80,000.

| Actual cost $C$ | $C + F$ | Price paid $\min(C+F,\ GMP)$ | Who bears the excess |
| --- | --- | --- | --- |
| 950,000 | 1,030,000 | 1,030,000 | Not applicable |
| 1,020,000 | 1,100,000 | 1,100,000 | Not applicable (at cap) |
| 1,150,000 | 1,230,000 | 1,100,000 | Supplier bears 130,000 |

The supplier's effective loss above the cap is $C + F - GMP$ at the margin relative to its planned fee, and in the last row its actual cost of 1,150,000 exceeds the price of 1,100,000, so it makes a 50,000 loss. Savings clauses often return part of any underrun to the supplier, which restores a cost-control incentive below the cap.

#### Allowable Cost Rules

Cost plus contracts stand or fall on the definition of what counts as cost.

| Category | Typical treatment |
| --- | --- |
| Direct material at actual purchase price, net of discounts and rebates | Allowable |
| Direct labor at actual or agreed rates | Allowable, with timesheet evidence |
| Overhead | Allowable through an agreed rate and base |
| Subcontractor costs | Allowable, often with approval rights and pass-through of the same audit clause |
| Marketing, entertainment, fines and penalties | Commonly excluded |
| Rework due to supplier error | Commonly excluded or limited |
| Financing cost | Specified explicitly: included, excluded or capped |
| Corporate allocations from a parent | Allowed only at demonstrable cost, not at inflated transfer prices |
| Profit on profit (supplier marks up an affiliate's markup) | Commonly prohibited |

[Inference] Without written rules and audit rights, allowable-cost disputes tend to be the most frequent source of conflict in cost plus relationships. The actual frequency varies by industry and contract.

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| Supplier is not forced to price uncertainty into a risk premium | Weak cost-control incentive, especially with percentage fees |
| Appropriate when scope is poorly defined | Buyer takes on cost overrun risk |
| Suits development, prototyping and volatile inputs | Heavy administration, audit and dispute burden |
| Supports fast starts in urgent cases | Buyer lacks price certainty for budgeting |

---

### Part 2: Index-Linked Pricing

#### Definition

**Index-linked pricing** (also called an **escalation clause**, **price adjustment formula** or **economic price adjustment**) revises the contract price during its term according to movements in one or more published reference series. The aim is to pass through changes in **market** input costs automatically without negotiation or cost audit.

#### Core Formula

A general single-index adjustment:

$$P_t = P_0 \times \left[(1 - w) + w \times \frac{I_t}{I_0}\right]$$

where $P_0$ is the base price, $w$ is the share of the price that is indexed (the **weight**), $I_t$ is the index value in the adjustment period and $I_0$ is the index value at the base date. The remaining share $(1 - w)$ is fixed.

For multiple components:

$$P_t = P_0 \times \left[w_f + \sum_{k} w_k \frac{I_{k,t}}{I_{k,0}}\right], \qquad w_f + \sum_k w_k = 1$$

where $w_f$ is the fixed, non-indexed share.

**Key Points**

- The weights should reflect the **real cost structure** of the product. Weights set too high over-compensate, and too low under-compensate.
- The index must correlate with the supplier's actual purchase cost, or the supplier carries **basis risk**.

#### Worked Example 1: Single-Index Steel Adjustment

**Example**

- Base price per unit $P_0 = 1{,}000$.
- Steel is 40% of the price, so $w = 0.40$.
- Steel index at base date $I_0 = 100$, and 118 at the adjustment date.

$$P_t = 1{,}000 \times \left[0.60 + 0.40 \times \frac{118}{100}\right] = 1{,}000 \times [0.60 + 0.472] = 1{,}072$$

**Output:** The price rises 7.2%, even though steel rose 18%, because only 40% of the price is indexed. If the index falls to 90, then:

$$P_t = 1{,}000 \times [0.60 + 0.40 \times 0.90] = 960$$

so the clause works symmetrically.

#### Worked Example 2: Multi-Component Formula

**Example**

| Component | Weight $w_k$ | $I_{k,0}$ | $I_{k,t}$ | Ratio |
| --- | --- | --- | --- | --- |
| Steel | 0.35 | 100 | 112 | 1.12 |
| Labor | 0.25 | 100 | 106 | 1.06 |
| Energy | 0.10 | 100 | 130 | 1.30 |
| Fixed (margin, amortization, other) | 0.30 | n/a | n/a | 1.00 |

$$\frac{P_t}{P_0} = 0.30 + 0.35(1.12) + 0.25(1.06) + 0.10(1.30) = 0.30 + 0.392 + 0.265 + 0.130 = 1.087$$

With $P_0 = 5{,}000$:

$$P_t = 5{,}000 \times 1.087 = 5{,}435$$

**Output:** The price rises by 8.7%. All indices and weights are illustrative.

#### Design Parameters

| Parameter | Options | Design consideration |
| --- | --- | --- |
| **Choice of index** | Commodity exchange price, statistical-agency producer price index, wage index, published supplier-neutral benchmark | Must be independent, published on a fixed schedule, hard to manipulate, and correlated with the supplier's real cost |
| **Weights** | Fixed at signing, or reviewed periodically | Derived from a cost breakdown. Disclose to both parties |
| **Base date** | Date of quote, date of order, date of award | Choose carefully, because the gap between quote and award creates unprotected exposure |
| **Adjustment frequency** | Monthly, quarterly, semiannual, annual | More frequent follows markets closely but adds administration |
| **Lag** | Index value from the previous month or quarter | Aligns with when the supplier actually bought the input. Mismatch creates timing gains and losses |
| **Averaging window** | Spot value vs a rolling average (for example three months) | Smooths volatility. Delays full pass-through |
| **Threshold (deadband)** | Adjust only if the index moves by more than $x\%$ | Avoids administrative churn, leaves small moves with the supplier |
| **Collar (floor and cap)** | Limits on upward or downward adjustment | Protects the buyer from extreme increases, protects the supplier from extreme decreases |
| **Symmetry** | Adjust up and down, or only up | One-way clauses shift risk to the buyer. Symmetric clauses are generally easier to defend |
| **Currency treatment** | Index in local currency, or separate FX adjustment | Imported inputs create two layers of exposure |
| **Index discontinuation** | Named substitute index or agreed procedure | Prevents disputes if a series is rebased, renamed or withdrawn |
| **Rebasing** | Rule for converting to a new base | Index series are periodically rebased, so formulas must handle it |

#### Threshold and Collar Example

**Example**

- Base price 1,000, $w = 0.40$, threshold 3% on the index, collar of ±10% on the price.

| Index change | Index ratio | Raw price | Threshold met | After collar | Price paid |
| --- | --- | --- | --- | --- | --- |
| +2% | 1.02 | 1,008 | No (below 3%) | n/a | 1,000 |
| +8% | 1.08 | 1,032 | Yes | within ±10% | 1,032 |
| +40% | 1.40 | 1,160 | Yes | capped at +10% | 1,100 |
| −30% | 0.70 | 880 | Yes | floored at −10% | 900 |

Raw price is $1{,}000 \times [0.60 + 0.40 \times \text{ratio}]$.

**Output:** The deadband leaves small movements with the supplier. The collar limits both parties' exposure, but beyond it the supplier absorbs cost increases (in the +40% row, raw price of 1,160 versus paid price of 1,100) and the buyer forgoes savings in the −30% row.

#### Basis Risk and Lag

Basis risk is the gap between the contract index and the supplier's actual cost. If the supplier's actual steel cost follows its own purchase contracts, then the supplier's unhedged exposure is

$$\text{Basis Gap}_t = \text{Actual Input Cost}_t - \text{Indexed Input Cost}_t$$

**Example**

A supplier buys steel on a three-month forward contract, but the price formula uses the current month's index.

| Month | Steel index | Supplier's actual cost basis (index three months earlier) | Gap in index points |
| --- | --- | --- | --- |
| 0 | 100 | 100 | 0 |
| 3 | 118 | 100 | Supplier paid 100 but is paid for 118 (gain 18 points) |
| 6 | 105 | 118 | Supplier paid 118 but is paid for 105 (loss 13 points) |

**Output:** The mismatch produces gains when prices rise and losses when prices fall, so a lag in the clause that mirrors the supplier's purchasing pattern reduces this noise. This is a stylized illustration.

#### Calculation Code

**Example (Python)**

```python
def indexed_price(p0, fixed_share, components, threshold=0.0,
                  collar_low=None, collar_high=None):
    """
    p0           : base price
    fixed_share  : weight of the non-indexed portion
    components   : list of (weight, base_index, current_index)
    threshold    : minimum relative change in the blended index to trigger
    collar_low / collar_high : limits on price relative to p0 (e.g. -0.10, 0.10)
    """
    weights = fixed_share + sum(w for w, _, _ in components)
    if abs(weights - 1.0) > 1e-9:
        raise ValueError(f"weights must sum to 1, got {weights}")

    ratio = fixed_share + sum(w * (cur / base) for w, base, cur in components)
    change = ratio - 1.0

    if abs(change) < threshold:
        return round(p0, 2)

    price = p0 * ratio
    if collar_high is not None:
        price = min(price, p0 * (1 + collar_high))
    if collar_low is not None:
        price = max(price, p0 * (1 + collar_low))
    return round(price, 2)


# Multi-component example from the text
components = [(0.35, 100, 112), (0.25, 100, 106), (0.10, 100, 130)]
print(indexed_price(5000, 0.30, components))

# Single-index with threshold and collar
print(indexed_price(1000, 0.60, [(0.40, 100, 102)], threshold=0.03,
                    collar_low=-0.10, collar_high=0.10))
print(indexed_price(1000, 0.60, [(0.40, 100, 108)], threshold=0.03,
                    collar_low=-0.10, collar_high=0.10))
print(indexed_price(1000, 0.60, [(0.40, 100, 140)], threshold=0.03,
                    collar_low=-0.10, collar_high=0.10))
```

**Output**



```
5435.0
1000.0
1032.0
1100.0
```

Note that in this implementation the threshold is applied to the blended price ratio, whereas the worked table above applies it to the index movement itself. Both conventions exist, so the contract must state which applies. Behavior of production tools varies.

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| Objective and low-administration once set up | Needs a good index and well-founded weights |
| Protects both sides against market swings | Basis risk if the index does not track actual cost |
| No need to open supplier's cost records | Does not address supplier efficiency or non-indexed costs |
| Suits commodity-heavy and long-duration contracts | Index manipulation or rebasing creates disputes |
| Reduces risk premiums in the base price | Can transmit index shocks through tiers if clauses are not aligned |

---

### Part 3: Open Book Pricing

#### Definition

**Open book pricing** (or **open book costing**) gives the buyer structured access to the supplier's cost information so that price, cost and margin can be jointly examined. It is a **transparency and governance mechanism**, not a price formula. It is used with cost plus, target cost, and sometimes with index-linked and fixed-price arrangements (for example, at initial pricing or at renegotiation).

#### Levels of Openness

| Level | Scope | Typical use |
| --- | --- | --- |
| **Cost breakdown at quotation** | Supplier shows its cost build-up when quoting | Fixed-price bidding, should-cost checks |
| **Periodic cost reporting** | Regular summary reports of actual cost by category | Cost plus, target cost with sharing |
| **Transaction-level access** | Supplier invoices, timesheets, purchase orders | High-value, high-risk or complex contracts |
| **Audit rights** | Buyer or an independent auditor checks records on notice | Verification of allowable cost and compliance |
| **Joint cost management** | Both parties analyze cost drivers and agree improvement actions | Strategic partnerships, long-term contracts |

#### How Open Book Works in a Cost Plus Context

```mermaid
sequenceDiagram
    autonumber
    participant S as Supplier
    participant B as Buyer
    participant A as Independent Auditor
    B->>S: Agree allowable cost rules, fee, audit scope
    S->>B: Submit periodic cost report with supporting evidence
    B->>B: Review against agreed rules and benchmarks
    alt Query raised
        B->>S: Request explanation or documents
        S->>B: Provide records
    end
    opt Audit trigger met
        B->>A: Appoint auditor under audit clause
        A->>S: Examine records within agreed scope
        A->>B: Report findings
    end
    B->>S: Pay approved cost plus fee
    S->>B: Refund overpayments or credit adjustments
```

#### Information Protection

Open book creates a legitimate worry: the buyer might use the supplier's cost data to push down prices unfairly, share it with competitors, or move work to another supplier.

| Safeguard | Purpose |
| --- | --- |
| **Defined scope** (only data needed for pricing and verification) | Avoids needless disclosure of margins or proprietary methods |
| **Confidentiality clause** | Restricts use to the contract's purpose |
| **Independent auditor** | Buyer receives conclusions, not the raw records |
| **Firewalls inside the buyer** | Keep cost data away from teams negotiating with competing suppliers |
| **Aggregated reporting** | Share category totals instead of detailed formulas |
| **Competition-law review** | Avoid information exchanges that could facilitate collusion between competitors |
| **Data-protection compliance** | Personal data in payroll or timesheet records must be handled under applicable law |

#### Should-Cost and Benchmark Analysis

Open book data allow the buyer to compare actual cost with a **should-cost model**, which estimates what an efficient producer would spend.

$$\text{Cost Gap} = \text{Actual Cost} - \text{Should-Cost}$$



$$\text{Cost Gap \%} = \frac{\text{Actual Cost} - \text{Should-Cost}}{\text{Should-Cost}}$$

**Example**

| Element | Actual | Should-cost | Gap |
| --- | --- | --- | --- |
| Material | 120,000 | 115,000 | +5,000 |
| Labor | 60,000 | 54,000 | +6,000 |
| Overhead | 48,000 | 44,000 | +4,000 |
| Other | 12,000 | 12,000 | 0 |
| **Total** | **240,000** | **225,000** | **+15,000 (+6.7%)** |

**Output:** The labor line carries the largest relative gap (+11.1%), so a joint process review there is the most promising place to start. [Inference] Should-cost estimates are themselves assumption-driven, so large gaps are prompts for discussion and not proof of inefficiency.

#### Audit Triggers and Remedies

| Trigger | Example |
| --- | --- |
| Scheduled audit | Annual or at contract milestones |
| Event-based | Cost variance above a threshold, suspected error |
| Change-based | Scope change, subcontractor change |

| Remedy | Description |
| --- | --- |
| Overpayment refund | Return of amounts found unallowable |
| Interest on overpayment | From the date of payment |
| Audit cost shifting | Supplier pays for the audit if the error exceeds a stated percentage (for example 3%) |
| Tighter reporting | Move to transaction-level access |
| Termination rights | For serious or repeated breach of cost-reporting obligations |

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| Builds trust and supports joint cost reduction | Administrative and audit cost for both parties |
| Makes cost plus defensible and verifiable | Supplier may fear misuse of sensitive data |
| Helps spot cost drivers and errors | Data quality varies, especially at small suppliers |
| Useful at renegotiation and in transparent partnerships | Can slow decisions if overused |

---

### Comparing the Three Mechanisms

| Dimension | Cost plus | Index-linked | Open book |
| --- | --- | --- | --- |
| **What it is** | A price formula based on actual cost | A price formula based on external indices | A transparency and audit regime |
| **Main risk transferred** | Cost overrun risk to the buyer | Market input price risk shared | None directly; reduces information asymmetry |
| **Requires cost access** | Yes | No | Provides cost access |
| **Efficiency incentive** | Weak unless fee structure rewards savings | Preserved for non-indexed costs | Depends on how data are used |
| **Administration** | High | Low to medium | Medium to high |
| **Best fit** | Uncertain scope, development, urgent work | Commodity-heavy, long-term supply | Cost plus, target cost, strategic partnerships |
| **Typical dispute** | What counts as allowable cost | Index choice, weights, lag | Scope of access, confidentiality |

#### Decision Guide

```mermaid
flowchart TD
    A[New supply agreement] --> B{Is scope and specification stable and well understood}
    B -- No --> C[Cost plus or target cost with open book]
    B -- Yes --> D{Is cost dominated by volatile market inputs}
    D -- Yes --> E{Is there a credible published index tracking those inputs}
    E -- Yes --> F[Index-linked adjustment on the volatile share]
    E -- No --> G[Open book cost pass-through for that input with audit]
    D -- No --> H{Is the contract long term with efficiency gains expected}
    H -- Yes --> I[Fixed price with periodic open book review or gain share]
    H -- No --> J[Firm fixed price]
    C --> K[Add cap or pain-gain share to restore cost incentive]
```

#### Hybrid Structures

In practice the three are often combined.

| Structure | Description |
| --- | --- |
| **Index-linked material plus fixed conversion cost** | Raw material moves with an index, conversion cost (labor, overhead, margin) is fixed or adjusted annually. Common for metals, plastics and chemicals. |
| **Target cost with indexation of target** | The target cost itself is revised by an index, so the supplier is not penalized for market shocks. |
| **Cost plus for development, fixed or indexed price for production** | Open book during development, then conversion to a firm price after costs are known. |
| **Open book review of an index formula** | Periodically check that the weights still match the supplier's real cost structure. |

**Example: Indexed Target Cost**

Target cost 1,000,000 at base date, of which 45% is steel. The steel index rises from 100 to 120.

$$T_{adj} = 1{,}000{,}000 \times \left[0.55 + 0.45 \times 1.20\right] = 1{,}000{,}000 \times 1.09 = 1{,}090{,}000$$

If actual cost is 1,050,000, the supplier has saved 40,000 against the adjusted target and receives its share, whereas against the unadjusted target it would have shown an overrun of 50,000 caused by the market, not by its own performance.

---

### Pass-Through Across Tiers

When the buyer indexes its price from a Tier-1 supplier, the Tier-1 supplier carries risk unless its own inputs from Tier-2 move on the same basis.

| Misalignment | Consequence | Remedy |
| --- | --- | --- |
| Buyer to Tier-1 is indexed, Tier-1 to Tier-2 is fixed | Tier-1 gains when prices fall and loses when they rise, relative to the pass-through | Align clauses, or require flow-down |
| Buyer to Tier-1 is fixed, Tier-1 to Tier-2 is indexed | Tier-1 carries the full market risk | Revisit contract structure or add a hedge |
| Different indices or lags in each tier | Basis risk accumulates | Use the same index and similar lags across tiers |
| Different weights | Share of cost passed down does not match the share received | Compute weights from the actual bill of materials |

#### Flow-Down Example

**Example**

Tier-1's price to the buyer is 1,000 with 30% steel content (weight 0.30), indexed to steel. Tier-1 buys a part from Tier-2 for 200 with 60% steel content, on a fixed price. When steel rises 20%:

| Party | Effect |
| --- | --- |
| Buyer pays Tier-1 | $1{,}000 \times [0.70 + 0.30 \times 1.20] = 1{,}060$ (+60) |
| Tier-1 pays Tier-2 | 200 (unchanged, fixed price) |
| Tier-2's own cost | Steel portion 120 rises to 144 (+24), so Tier-2 absorbs 24 |

**Output:** The buyer's payment rises by 60, Tier-1 receives that 60 while paying nothing extra, and Tier-2, the weakest balance sheet, absorbs the cost shock. This is the kind of mismatch that creates financial stress at lower tiers and is a reason to make flow-down mandatory for indexed content. Figures are illustrative.

---

### Financial Architecture Linkages

| Linkage | Explanation |
| --- | --- |
| **Supplier liquidity** | Cost plus payments follow cost reports and audits, which can delay cash. Index-linked adjustments take effect with a lag, so supplier working capital is exposed between cost incurrence and price reset. |
| **Working capital** | Indexed raw material that rises in price enlarges the supplier's inventory and receivables investment, which increases its funding need. |
| **Supply chain finance** | An approved invoice is a precondition for reverse factoring or dynamic discounting. Pricing disputes, unfinished audits or unapproved adjustments delay approval and reduce financeable volume. |
| **Credit pricing** | Funders price the obligor's risk, but pricing instability and dispute risk raise the dilution reserve in pooled structures. |
| **Hedging** | A supplier on a fixed price may hedge commodities, while an indexed supplier is naturally hedged on the indexed portion. Hedge accounting and counterparty credit then enter the picture. |
| **Disclosure and accounting** | Variable pricing affects revenue recognition (variable consideration estimates) and the measurement of contingent claims or receivables. Treatment depends on the reporting framework and contract terms. |
| **Budgeting** | Index-linked and cost plus pricing make the buyer's cost forecast uncertain, which calls for scenario ranges and reserves. |

#### Exposure Calculation

For an indexed contract with annual volume $V$ at base price $P_0$, indexed weight $w$ and index change $\Delta I$ (relative), the buyer's annual price change is

$$\Delta \text{Cost} = V \times P_0 \times w \times \Delta I$$

**Example**

$V = 100{,}000$ units, $P_0 = 1{,}000$, $w = 0.40$, index up 15%:

$$\Delta \text{Cost} = 100{,}000 \times 1{,}000 \times 0.40 \times 0.15 = 6{,}000{,}000$$

**Output:** The buyer's cost rises by 6.0 million per year under a 15% index increase, which sizes the reserve or hedge needed. If the supplier lacks financing, the buyer can shorten payment terms on the indexed portion, a trade-off against the buyer's own working capital.

---

### Technical Architecture

#### Components

| Layer | Component | Function |
| --- | --- | --- |
| **Contract data** | Contract repository with structured clauses | Stores formula, weights, base dates, thresholds, collars, fee rules |
| **Index feeds** | Data service for published indices | Loads index values with publication dates and revisions |
| **Cost data** | Supplier cost reports, ERP and timesheet interfaces | Provides actuals for cost plus and audit |
| **Calculation engine** | Formula evaluator | Computes adjusted price, fee, share and caps |
| **Validation** | Rules and reconciliation | Checks weights sum to 1, index dates match, costs are allowable |
| **Workflow** | Approval, query and dispute handling | Manages review and sign-off |
| **Audit trail** | Immutable log of inputs, versions and approvals | Supports dispute resolution and external audit |
| **Integration** | AP, procurement and SCF platform | Feeds approved prices into invoices and financing eligibility |

```mermaid
flowchart LR
    C[Contract clause data] --> E[Calculation engine]
    X[Index feeds with revisions] --> E
    S[Supplier cost reports] --> V[Validation and allowability checks]
    V --> E
    E --> W[Review and approval workflow]
    W --> P[Approved price or invoice amount]
    P --> A[Accounts payable]
    A --> F[SCF platform eligibility]
    E --> L[(Audit trail)]
    W --> L
```

#### Target Cost and Fee Calculation Code

**Example (Python)**

```python
def target_cost_price(target, actual, target_fee, supplier_share,
                      fee_floor=None, fee_ceiling=None, price_ceiling=None):
    """Price under a target cost contract with pain/gain sharing."""
    fee = target_fee + supplier_share * (target - actual)
    if fee_floor is not None:
        fee = max(fee, fee_floor)
    if fee_ceiling is not None:
        fee = min(fee, fee_ceiling)
    price = actual + fee
    if price_ceiling is not None:
        price = min(price, price_ceiling)
    return round(fee, 2), round(price, 2)


for actual in (900_000, 1_000_000, 1_100_000, 1_250_000):
    fee, price = target_cost_price(
        1_000_000, actual, 80_000, 0.40,
        fee_floor=20_000, fee_ceiling=140_000)
    print(f"actual {actual:>9,}  fee {fee:>9,.2f}  price {price:>12,.2f}")
```

**Output**



```
actual   900,000  fee 120,000.00  price   1,020,000.00
actual 1,000,000  fee  80,000.00  price   1,080,000.00
actual 1,100,000  fee  40,000.00  price   1,140,000.00
actual 1,250,000  fee  20,000.00  price   1,270,000.00
```

The output matches the worked table above. Production systems must also handle partial periods, scope changes that reset the target, indexed targets, disallowed costs, currency conversion and rounding rules. Behavior of real platforms varies by vendor and configuration.

---

### Legal and Contractual Architecture

Enforceability and requirements vary by jurisdiction and contract. This is general information, not legal advice.

| Topic | Consideration |
| --- | --- |
| **Formula clarity** | State the formula, index name and publisher, base date, weights, lag, rounding and the calculation sequence in the contract, ideally with a worked example. |
| **Index substitution** | Specify what happens if the index is discontinued, rebased or materially changed. |
| **Allowable cost definition** | List included and excluded categories, rate bases and documentation standards. |
| **Audit rights** | Scope, notice period, frequency, auditor independence, retention period for records and cost allocation of the audit. |
| **Flow-down** | Require suppliers to apply equivalent clauses to sub-tier contracts for the cost elements concerned, including audit access to relevant sub-tier records. |
| **Change control** | Define how scope changes affect target cost, fee or weights. |
| **Dispute resolution** | Expert determination for technical or accounting disputes, with escalation steps. |
| **Public-sector rules** | Public buyers may restrict or prohibit certain cost-plus forms, such as percentage-of-cost fees, and may require specific cost accounting standards and audit access. [Unverified] Rules differ by country and agency, so verify the applicable regime. |
| **Competition law** | Joint use of cost data or common indices must not facilitate collusion between competing suppliers or buyers. |
| **Fairness and unfair-terms rules** | Some jurisdictions restrict one-sided price adjustment terms, particularly with small suppliers. Check local law. |
| **Prompt-payment rules** | Payment terms for adjusted amounts, and for disputed portions, may be regulated. |
| **Limitation of liability and caps** | Clarify whether caps apply to the adjusted price or the base price. |

---

### Accounting Considerations

| Topic | Consideration |
| --- | --- |
| **Variable consideration (seller)** | Under revenue frameworks such as IFRS 15 and ASC 606, price adjustments, incentive fees and gain/pain shares are generally treated as variable consideration that is estimated and constrained. The treatment depends on the contract and framework. |
| **Embedded derivatives** | Index-linked clauses tied to unrelated indices may contain embedded derivatives that must be assessed under financial instruments standards. Indices closely related to the cost of the underlying goods are usually treated differently, but the assessment is contract-specific. |
| **Cost capitalization (buyer)** | Price adjustments may affect the capitalized cost of inventory or assets. |
| **Cost allocation and overhead** | Cost plus contracts require consistent allocation methods and may be subject to specific cost accounting standards in public contracting. |
| **Provisions and claims** | Disputed adjustments or audit findings can lead to provisions or contingent liabilities. |

Consult auditors and the applicable standards for specific treatment.

---

### Risk Analysis

| Risk | Description | Typical mitigation |
| --- | --- | --- |
| **Cost overrun (cost plus)** | Buyer pays for inefficiency | Caps, target cost, fixed fee, audits, milestone reviews |
| **Perverse incentive** | Percentage fees reward higher cost | Prefer fixed or incentive fees |
| **Index mismatch (basis risk)** | Index does not track the supplier's real costs | Choose well-correlated indices, review weights, match lag |
| **Index manipulation or thin markets** | Reference series can be influenced or revised | Prefer broadly traded, independently administered indices, define revision treatment |
| **Over- or under-compensation** | Weights do not match cost structure | Derive weights from open book data and review periodically |
| **Disputes over allowable cost** | Disagreement on categories and allocation | Written rules, examples, independent expert |
| **Data confidentiality** | Supplier fears disclosure of margins and methods | Scope limits, independent auditor, firewalls |
| **Administrative burden** | Heavy reporting and review | Risk-based audit depth, digital reporting |
| **Tier misalignment** | Lower-tier suppliers absorb shocks | Mandatory flow-down, common indices |
| **Budget uncertainty** | Buyer's cost forecast widens | Scenario ranges, collars, hedges, reserves |
| **Supplier liquidity stress** | Lag between cost increase and price adjustment | Shorter adjustment cycles, interim payments, supply chain finance |
| **Legal unenforceability** | Vague or non-compliant clauses | Legal review, clear drafting, worked examples |

---

### Implementation Roadmap

1. **Classify spend.** Segment categories by cost volatility, specification stability, and criticality, using the decision guide above.
2. **Choose a pricing model per segment.** Select fixed, indexed, target cost or cost plus, and decide where open book applies.
3. **Build the cost model.** Obtain a cost breakdown from the supplier, derive indexed weights and set the fixed share.
4. **Select indices.** Test correlation with the supplier's actual purchase prices and confirm publisher reliability and revision practice.
5. **Draft the clauses.** Define formula, base date, lag, frequency, threshold, collar, substitution, allowable cost, audit and flow-down.
6. **Legal and accounting review.** Check public-sector rules, competition law, unfair-terms exposure and accounting effects.
7. **Set up systems.** Load clause parameters, connect index feeds, build validation and approval workflow.
8. **Pilot.** Apply to a contained category, compare calculated adjustments with actual cost movements, and tune weights.
9. **Operate and audit.** Run scheduled adjustments, risk-based audits and joint cost reviews.
10. **Review.** Re-base weights, reassess index choice, and adjust the mechanism as markets and scope change.

#### Key Performance Indicators

| KPI | Meaning |
| --- | --- |
| **Price variance vs budget** | Difference between adjusted price and budgeted price |
| **Index tracking error** | Gap between indexed cost and supplier's actual input cost |
| **Share of spend under each mechanism** | Fixed, indexed, cost plus, target cost |
| **Audit findings rate** | Share of audited cost found unallowable or incorrect |
| **Recovery value** | Overpayments recovered after audit |
| **Dispute count and cycle time** | Number and duration of pricing disputes |
| **Adjustment lead time** | Days from index publication to invoice reflecting the new price |
| **Cost reduction delivered** | Savings realized through joint open book initiatives |
| **Supplier margin range** | Distribution of realized supplier margins against the intended range |
| **Flow-down coverage** | Share of indexed spend with matching sub-tier clauses |

---

### Best Practices and Common Pitfalls

**Best practices**

- Match the mechanism to the **source of uncertainty**: index-link volatile market inputs, use cost plus or target cost for unclear scope, and keep fixed prices where specifications and costs are stable.
- Prefer **fixed or incentive fees** over percentage fees, so that cost increases do not raise supplier profit.
- Index only the **portion of price** that reflects the volatile input, and derive weights from the supplier's real cost structure.
- Use **symmetric** clauses, so decreases flow back as readily as increases.
- Define **allowable costs** in writing, with examples, before the first payment.
- Apply **risk-based audits** and an independent auditor, to protect confidentiality while retaining verification.
- Require **flow-down** of equivalent clauses so lower-tier suppliers do not absorb the shock.
- Reserve index formula reviews for fixed intervals, using open book data to test weights.
- Link pricing terms to payment terms and supply chain finance so adjustments do not delay invoice approval.

**Common pitfalls**

- Using a percentage markup on cost without cost controls.
- Choosing an index that is convenient but poorly correlated with the supplier's actual purchasing.
- Setting weights from list prices instead of actual cost build-up.
- Ignoring lag, which produces timing gains and losses that look like inefficiency or windfalls.
- Writing one-way clauses that pass only increases to the buyer.
- Leaving index substitution and rebasing undefined.
- Demanding broad open book access without confidentiality safeguards, which erodes supplier trust.
- Treating open book as a negotiation weapon to squeeze margins to zero, which can undermine supplier viability.
- Overlooking tier misalignment, so the weakest balance sheet funds the market move.
- Forgetting to update the target cost or weights after a scope change.

---

### Checkpoint

Verify understanding before advancing. Answers follow.

1. **A supplier's cost is 500,000 and the contract is cost plus 10%. What is the price, and what is the margin as a share of price?**

   *Answer:* Price is $500{,}000 \times 1.10 = 550{,}000$. Margin is $\frac{50{,}000}{550{,}000} \approx 9.09\%$.
2. **Why can a cost plus percentage contract encourage inefficiency?**

   *Answer:* The fee equals a percentage of cost, so higher cost produces higher profit for the supplier.
3. **A product has base price 2,000, with 50% of the price indexed to an index that moves from 100 to 130. What is the new price?**

   *Answer:* $2{,}000 \times [0.50 + 0.50 \times 1.30] = 2{,}000 \times 1.15 = 2{,}300$.
4. **Target cost is 800,000, target fee 60,000, supplier share 25%. Actual cost is 720,000. What are the fee and price (ignoring floors and ceilings)?**

   *Answer:* Fee $= 60{,}000 + 0.25 \times 80{,}000 = 80{,}000$. Price $= 720{,}000 + 80{,}000 = 800{,}000$.
5. **A guaranteed maximum price is 2,000,000 with a fee of 150,000. Actual cost is 1,950,000. What does the buyer pay, and who bears the excess?**

   *Answer:* $C + F = 2{,}100{,}000$, capped at 2,000,000. The buyer pays 2,000,000. The supplier bears the 100,000 above the cap and ends with a loss of 50,000 (price 2,000,000 less cost 1,950,000 is a 50,000 profit, so the fee is reduced from 150,000 to 50,000).
   Correction to the last sentence: the supplier's profit is $2{,}000{,}000 - 1{,}950{,}000 = 50{,}000$, not a loss. The supplier absorbs 100,000 of its planned fee.
6. **Why does open book not function as a price formula on its own?**

   *Answer:* It provides transparency and audit access to cost data. A price still needs a rule, such as cost plus, target cost or an index formula, to convert that information into a payment.
7. **In the flow-down example, why does Tier-2 end up worse off?**

   *Answer:* The buyer pays an indexed increase to Tier-1, but Tier-1's contract with Tier-2 is fixed price, so Tier-2 absorbs the cost rise with no price adjustment.
8. **If you struggled with question 3, which prerequisite should you revisit?**

   *Answer:* Basic percentages and weighted averages.

---

**Conclusion**

Cost plus, index-linked and open book pricing are complementary tools for sharing cost-change risk and managing information asymmetry between buyers and suppliers. Cost plus suits uncertain scope but needs fee design and audit to protect incentives. Index-linked pricing passes market input movements through objectively and cheaply, provided the index, weights, lag and collars are well chosen. Open book is the verification layer that makes cost-based and indexed formulas defensible and supports joint cost management, at the price of administration and confidentiality concerns. Sound programs choose the mechanism by the source of uncertainty, combine them in hybrids, align terms across tiers through flow-down, and connect pricing to payment and financing arrangements so that adjustments do not create liquidity stress for the suppliers least able to bear it.

**Related Topics**

- Target costing and should-cost modeling
- Commodity hedging and price risk management
- Gain-share and pain-share contract design
- Total cost of ownership analysis
- Escalation clauses and price adjustment in long-term contracts
- Supplier cost audits and cost accounting standards
- Reverse factoring and approved payables finance
- Extending finance to sub-tier suppliers
- Supplier financial health monitoring
- Contract flow-down and multi-tier risk allocation