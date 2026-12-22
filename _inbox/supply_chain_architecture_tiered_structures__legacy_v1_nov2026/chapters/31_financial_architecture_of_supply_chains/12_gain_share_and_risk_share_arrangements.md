## Gain Share and Risk Share Arrangements


### Overview

**Gain share** is a contractual mechanism that divides a measured improvement against an agreed baseline (a cost reduction, yield gain, or working-capital release) between buyer and supplier. **Risk share** divides adverse variance, such as cost overruns, input price spikes, currency moves, or volume shortfalls. **Pain/gain share** combines both in one symmetric rule around a **target cost**: underruns are shared as gains and overruns as pains, usually with a **ceiling** that limits one or both parties' exposure.

A **tiered supply chain** is a network in which an OEM (original equipment manufacturer, the brand owner or final assembler) buys from Tier-1 suppliers (module or system makers). Tier-1 suppliers buy from Tier-2 suppliers (component and process suppliers), and Tier-2 suppliers buy from Tier-3 suppliers (raw material producers). Each tier sells under its own contract, so any sharing rule applies only where a contract carries it.

An **escalation (price adjustment) clause** revises a base price by formula from a published index and typically passes the indexed change through in full. Risk share generalizes this idea by deliberately leaving a defined portion of each variance with each party.

| Term | Meaning |
| --- | --- |
| Baseline | Reference cost or performance level against which improvement or deterioration is measured |
| Target cost | The agreed expected actual cost of the work or part, often set by open-book negotiation |
| Target fee (target profit) | The profit the supplier earns when actual cost equals target cost |
| Share ratio | The fraction of each unit of variance borne by the supplier (with the remainder borne by the buyer) |
| Sharing band (share range) | A range of variance within which one share ratio applies; different bands can carry different ratios |
| Ceiling price or guaranteed maximum price (GMP) | The maximum the buyer pays regardless of actual cost |
| Point of total assumption (PTA) | The actual cost above which the supplier bears 100% of each additional unit of cost |
| Fee at risk | The part of the supplier's profit exposed to overruns |
| Verified savings | Savings confirmed by agreed measurement against a normalized baseline |
| Gate | A quality, delivery, or compliance condition that must be met before a gain is paid |
| Open-book | A disclosure arrangement in which the supplier reveals cost data to the buyer for verification |

> Enforceability, accounting treatment, tax treatment, and competition-law treatment of these arrangements vary by jurisdiction, contract form, and facts. Verify with legal, accounting, tax, and competition-law advisors.

### Purpose in the Financial Architecture

Sharing arrangements sit between pricing, procurement, and treasury. They define how much cost and market variance each party retains, and therefore how much each party must hedge, finance, or reserve.

1. **Incentive alignment.** A cost-plus contract rewards spending, and a fixed-price contract rewards cutting corners and bidding risk premiums. A sharing rule rewards the supplier for cost reduction while keeping price within a range the buyer can budget.
2. **Risk allocation.** Risks go to the party that can control them, or where control is impossible, to the party better able to diversify or finance them.
3. **Supplier solvency and continuity.** Capped pain and fair gain reduce the chance that a supplier is pushed into distress by an unrecoverable overrun, which would otherwise become a disruption for every tier above it.
4. **Lower risk premiums.** A supplier forced to carry all variance prices that risk into the fixed price. Sharing lets the buyer pay for risk only to the extent it is actually transferred.
5. **Collaboration economics.** Joint cost-down, redesign, and process-improvement programs need a transparent rule for splitting the benefit, or the party doing the work has no reason to start.
6. **Financing access.** More predictable supplier margins support credit availability and supply chain finance programs.

The trade-offs are administrative cost, disputes over baselines and measurement, reduced price certainty for the buyer, and complexity when several tiers participate.

### Foundations of Incentive and Risk Allocation

#### Risk is reallocated, not eliminated

Let $A$ be the (random) actual cost, $T$ the target cost, $f$ the target fee, and $s \in [0,1]$ the supplier's share of cost variance. The buyer's payment $B$ and the supplier's profit $\pi$ are:

$$B = A + f + s\,(T - A),\qquad \pi = f + s\,(T - A)$$

Two special cases bracket the design space:

- $s = 1$ gives $B = T + f$ (**fixed price**: the supplier bears all variance).
- $s = 0$ gives $B = A + f$ (**cost-plus fixed fee**: the buyer bears all variance).

Because $B$ moves by $(1-s)$ and $\pi$ moves by $s$ for each unit change in $A$, the standard deviations of the two parties' outcomes satisfy:

$$\sigma_B = (1-s)\,\sigma_A,\qquad \sigma_\pi = s\,\sigma_A,\qquad \sigma_B + \sigma_\pi = \sigma_A$$

Sharing therefore redistributes cost uncertainty between the parties, but the total swing in cost remains. This is why risk sharing is a **risk allocation** decision, not a risk reduction in itself.

#### Optimal share in a stylized model

In the classic linear principal-agent model (Holmström and Milgrom), suppose the supplier's effort $e$ lowers expected cost one-for-one, effort costs the supplier $\frac{c}{2}e^2$, cost noise has variance $\sigma^2$, the supplier has constant absolute risk aversion $r$, and the buyer is risk-neutral. The surplus-maximizing supplier share is:

$$s^{*}=\frac{1}{1+r\,c\,\sigma^{2}}$$

**Example**: if $r c \sigma^2 = 1$, then $s^* = 0.5$. If the cost environment becomes three times as noisy ($r c \sigma^2 = 3$), then $s^* = 0.25$.

The practical reading is that noisier costs, a more risk-averse supplier, or cheaper-to-supply effort all point to different shares, and higher noise argues for the buyer absorbing more variance. The model is stylized: it assumes one effort dimension, exogenous noise, and observable cost. When quality or other dimensions are hard to measure, a high cost share can push the supplier to cut quality [Inference: this follows from multitask incentive theory and depends on the setting].

#### Allocating each risk to the right party

| Risk | Who can control it | Typical allocation |
| --- | --- | --- |
| Plant efficiency and scrap | Supplier | Mostly supplier (high $s$) |
| Sub-tier supplier performance | Tier-1 (prime) | Mostly the contracting tier |
| Commodity index movement | Neither | Indexed, with a shared corridor |
| Exchange rates | Neither | Party with the natural hedge, or a shared corridor |
| Demand volume | Buyer (largely) | Buyer-heavy, with minimum commitments and flex bands |
| Specification and scope changes | Buyer | Buyer (baseline adjusted) |
| Statutory labor cost changes | Neither | Indexed or change-in-law clause |

### Arrangement Taxonomy

| Arrangement | What is shared | Baseline or trigger | Typical use | Main risk |
| --- | --- | --- | --- | --- |
| Target-cost pain/gain share | Cost over- and underruns | Target cost, open-book | Complex assemblies, development programs, long-term supply | Contested target and cost definitions |
| Fixed-price incentive with ceiling | Same, bounded by a ceiling price | Target cost, target profit, ceiling, share ratio | Complex procurement with uncertain cost | Supplier carries 100% beyond the PTA |
| Cost-plus incentive fee | Fee varies with cost versus target | Target cost, min and max fee | R&D and early production | Weak cost discipline outside the band |
| Value engineering (VAVE) gain share | Verified savings from design or specification changes | Normalized baseline cost | Cost-down programs | Savings attribution and baseline drift |
| Productivity gain share | Savings from process and automation gains | Historical or should-cost baseline | Mature parts | Ratchet effect and baseline gaming |
| Commodity corridor risk share | Index movement beyond a corridor | Base index, corridor, sharing ratio | Metals, resins, energy | Basis risk and index choice |
| Currency corridor risk share | Exchange-rate moves outside a corridor | Reference rate and corridor | Cross-border supply | Rate source and timing disputes |
| Volume risk share | Shortfall in committed volume | Minimum volume and flex band | Capital-intensive dedicated lines | Forecast quality |
| Tooling and capex risk share | Unamortized investment on early termination or low volume | Planned lifetime volume | Program-specific tooling | Valuation and ownership disputes |
| Quality and warranty cost share | Warranty or failure cost above a threshold | Defect or claim metrics | Components with field exposure | Root-cause attribution |
| Financing benefit share | Savings from earlier payment or cheaper funding | Supplier funding cost versus program rate | Supply chain finance, dynamic discounting | Rate transparency |

### Core Mechanics: Target-Cost Pain/Gain Share

#### Single-ratio form

With variance $D = T - A$ (positive for an underrun, negative for an overrun):

$$\pi = f + s\,D,\qquad B = A + \pi = (1-s)\,A + s\,T + f$$

If the buyer's payment is limited by a ceiling price $P_{ceil}$, the supplier bears all cost above the point of total assumption:

$$A_{PTA}=T+\frac{P_{ceil}-T-f}{1-s}$$

**Example**: with $T = 80$, $f = 6$, $P_{ceil} = 95$, and supplier share $s = 0.6$ (buyer share $0.4$), $A_{PTA} = 80 + \frac{95-86}{0.4} = 102.5$. Between a cost of 80 and 102.5 the buyer pays 40% of each additional dollar. Above 102.5 the buyer's price stays at 95 and the supplier bears every additional dollar.

#### Banded (multi-ratio) form

Different share ratios apply in different bands of variance. For bands $j = 1,\dots,J$ with supplier shares $s_j$ and $\ell_j(D)$ the signed portion of $D$ lying in band $j$:

$$\pi(D)=f+\sum_{j=1}^{J} s_j\,\ell_j(D)$$

Bands are used to strengthen incentives where the supplier has more control, or to limit windfalls where large deviations are more likely to reflect baseline error than effort. Some target-contract forms in construction (for example the NEC target-contract options) use this "share range" structure, and US federal procurement defines fixed-price incentive and cost-plus-incentive-fee contract types with a target cost, share ratio, and ceiling or fee limits. Confirm the rules of any specific form.

#### Fee floor and cap

A **fee floor** $\pi_{min}$ and **fee cap** $\pi_{max}$ limit the supplier's profit range:

$$\pi^{final}=\min\!\big(\max(\pi,\;\pi_{min}),\;\pi_{max}\big)$$

A floor equal to zero means the supplier's fee is entirely at risk, but no more. A floor transfers risk back to the buyer, so it interacts with the ceiling price and should be tested together with it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="960" height="470" role="img" aria-label="Supplier Profit Versus Actual Cost (svg_diagram)">
<title>Supplier Profit Versus Actual Cost (svg_diagram)</title>
<rect width="960" height="470" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Supplier Profit Versus Actual Cost (svg_diagram)</text>
<rect x="210" y="70" width="320" height="320" fill="#f1f4f7" />
<g stroke="#d9dde1" stroke-width="1">
<line x1="90" y1="70" x2="890" y2="70" />
<line x1="90" y1="150" x2="890" y2="150" />
<line x1="90" y1="310" x2="890" y2="310" />
<line x1="90" y1="390" x2="890" y2="390" />
</g>
<line x1="90" y1="230" x2="890" y2="230" stroke="#777777" stroke-width="1.5" />
<line x1="90" y1="70" x2="90" y2="390" stroke="#333333" stroke-width="1.5" />
<line x1="370" y1="70" x2="370" y2="390" stroke="#555555" stroke-width="1.2" stroke-dasharray="5,4" />
<line x1="690" y1="70" x2="690" y2="390" stroke="#b58900" stroke-width="1.2" stroke-dasharray="5,4" />
<g font-family="Arial, sans-serif" font-size="12" fill="#333333" text-anchor="end">
<text x="82" y="74">20</text>
<text x="82" y="154">10</text>
<text x="82" y="234">0</text>
<text x="82" y="314">-10</text>
<text x="82" y="394">-20</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#333333" text-anchor="middle">
<text x="90" y="408">66</text>
<text x="210" y="408">72</text>
<text x="370" y="408">80</text>
<text x="530" y="408">88</text>
<text x="690" y="408">96</text>
<text x="890" y="408">106</text>
</g>
<text x="490" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Actual cost per unit (USD)</text>
<text x="30" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111" transform="rotate(-90 30 230)">Supplier profit per unit (USD)</text>
<line x1="90" y1="70" x2="890" y2="390" stroke="#c0392b" stroke-width="2.5" />
<line x1="90" y1="182" x2="890" y2="182" stroke="#2471a3" stroke-width="2.5" />
<polyline points="90,135.6 210,150 530,214 690,265.2 890,345.2" fill="none" stroke="#2e7d32" stroke-width="3" />
<circle cx="370" cy="182" r="5" fill="#111111" />
<text x="378" y="172" font-family="Arial, sans-serif" font-size="11" fill="#111111">Target profit 6</text>
<text x="370" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Target cost 80</text>
<text x="690" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#8a6d00">Ceiling point 96</text>
<text x="450" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Core band (72 to 88)</text>
<text x="450" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">supplier share 50%</text>
<text x="700" y="100" font-family="Arial, sans-serif" font-size="11" fill="#333333">Supplier bears 100%</text>
<text x="700" y="114" font-family="Arial, sans-serif" font-size="11" fill="#333333">of further overruns</text>
<line x1="150" y1="455" x2="180" y2="455" stroke="#c0392b" stroke-width="2.5" />
<text x="188" y="459" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fixed price (supplier bears 100%)</text>
<line x1="410" y1="455" x2="440" y2="455" stroke="#2471a3" stroke-width="2.5" />
<text x="448" y="459" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cost-plus fee (supplier bears 0%)</text>
<line x1="670" y1="455" x2="700" y2="455" stroke="#2e7d32" stroke-width="3" />
<text x="708" y="459" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pain/gain share (banded)</text>
</svg>

The three lines cross at the target point. The pain/gain line is steeper than the cost-plus line (the supplier bears a share of overruns) and flatter than the fixed-price line (the buyer also bears a share), and its slope changes at each band boundary.

### Baselines, Normalization, and Verified Savings

The baseline is the most contested element of any gain share, because every unit by which it is misstated is paid as a gain or penalty that nobody earned.

| Baseline method | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Historical average | Past actual cost or price | Simple and auditable | Embeds past inefficiency; invites sandbagging |
| Should-cost model | Bottom-up estimate from process, material, labor, and overhead | Independent of the supplier's claims | Model assumptions can be disputed |
| Market benchmark or index | Competitive quotes or price indices | Reflects market conditions | Grade and volume comparability issues |
| Open-book negotiated target | Joint review of cost build-up | Shared understanding of cost | Needs trust and audit capacity |
| Competitive tender | Winning bid sets the target | Market-tested | Risk of underbidding followed by claims |

**Normalization.** Savings should be measured against a baseline adjusted for factors outside the supplier's control, so that market moves and volume changes are not rewarded or penalized as performance. A flexed baseline separates fixed and variable cost:

$$B_t^{vol}=F + v\,Q_t$$

where $F$ is fixed cost, $v$ is variable cost per unit, and $Q_t$ is actual volume. An index-normalized unit baseline reuses the weighted index form, where $a$ is the non-indexed share, $w_k$ the indexed shares with $a+\sum_k w_k=1$, and $I_{k,t}$ the index values:

$$B_t^{adj}=B_0\left[a+\sum_{k} w_k\,\frac{I_{k,t}}{I_{k,0}}\right]$$

Other common adjustments cover product mix, currency, scope or specification change, statutory labor changes, and one-off events.

**Verified savings** for a period are:

$$G_t=\big(B_t^{adj}-A_t\big)\,Q_t$$

**Savings categories:**

| Category | Definition | Usually shareable? |
| --- | --- | --- |
| Hard savings | Lower unit cost or price evidenced on invoices or cost records | Yes |
| Cost avoidance | Avoided increase relative to an agreed counterfactual | Only with an agreed method |
| Soft savings | Productivity gains not converted into cash | Rarely |
| Benefit sharing | Additional margin or revenue created by joint action | If agreed and measurable |

### Sharing Cost-Reduction Gains

**Value analysis and value engineering (VAVE)** is the structured redesign of a part or process to lower cost without reducing required function. It is the most common setting for gain share between supplier and buyer. Typical terms include:

- **Net of investment**: implementation costs (tooling, testing, requalification) are deducted from gross savings, or recovered first.
- **Sharing period** $H$: the split applies for a defined number of periods or units. After $H$, the baseline resets to the new cost and the buyer receives the full benefit through the price.
- **Attribution rules**: who proposed and who implemented, and what happens to proposals that overlap.
- **Exclusions**: changes that merely follow market movements, mandated changes, or savings already built into the target.

With supplier share $s$ and one-time implementation cost $K$:

$$\text{Supplier gain}=s\,(G-K),\qquad \text{Buyer gain}=(1-s)\,(G-K)$$

**Example**: a redesign lowers adjusted unit cost from 40 to 34 over 150,000 units per year. Gross savings are $6 \times 150{,}000 = \$900{,}000$. One-time requalification costs of $150,000 are deducted, leaving $750,000. With $s = 0.5$, each party receives $375,000 for the year. After the sharing period ends, the price is reset to reflect the new cost and the full saving accrues to the buyer.

In US federal contracting, value engineering clauses (FAR Part 48) provide for sharing savings between government and contractor, with sharing rates that vary by contract type. In the private sector, the equivalent terms are negotiated.

### Sharing External Risks

External variance is outside the control of both parties, so the aim is limiting disputes and protecting supplier viability, not rewarding effort.

#### Commodity corridor

Let $r$ be the fractional index change versus the base ($r = \bar I_t/I_0 - 1$), $\theta$ the corridor half-width, $\lambda_{in}$ the buyer's share of variance inside the corridor, $\lambda_{out}$ the buyer's share beyond it, $w$ the indexed share of price, and $P_0$ the base price. With $\operatorname{clip}(r,-\theta,\theta)=\max(-\theta,\min(r,\theta))$:

$$\Delta P = P_0\,w\Big[\lambda_{in}\,\operatorname{clip}(r,-\theta,\theta)+\lambda_{out}\big(r-\operatorname{clip}(r,-\theta,\theta)\big)\Big]$$

An escalation clause is the case $\lambda_{in}=\lambda_{out}=1$. A pure dead-band is $\lambda_{in}=0$ and $\lambda_{out}=1$.

**Example**: $P_0 = 100$, $w = 0.40$, $\theta = 5\%$, $\lambda_{in}=0$, $\lambda_{out}=0.5$, and the index rises 20%. The supplier's cost rises by $100 \times 0.40 \times 0.20 = 8.0$ per unit. The price increases by $100 \times 0.40 \times 0.5 \times 0.15 = 3.0$. The supplier bears the remaining 5.0 (2.0 from the corridor plus 3.0 from half of the excess), or 62.5% of the increase.

#### Currency corridor

The same structure applies with exchange rates. If $S_t/S_0 - 1 = r$ is the move in the cost currency relative to the invoice currency, and $w_{fx}$ is the share of price whose cost sits in the foreign currency, replace $w$ with $w_{fx}$ in the formula. The contract must name the rate source, fixing time, and quotation convention.

**Example**: $P_0 = 200$, $w_{fx}=0.6$, reference rate 1.0800, corridor $\theta=3\%$, $\lambda_{in}=0$, $\lambda_{out}=0.5$, and the rate moves 8% to 1.1664. Total cost impact is $200 \times 0.6 \times 0.08 = 9.6$. The price adjustment is $200 \times 0.6 \times 0.5 \times 0.05 = 3.0$, so the supplier bears 6.6.

#### Volume risk

A **minimum volume commitment** with shortfall compensation (sometimes called take-or-pay) shares demand risk:

$$\text{Shortfall payment}=\phi\,u_f\,\max(Q_{min}-Q,\,0)$$

where $u_f$ is the unit amount of fixed cost recovery in the price and $\phi \in [0,1]$ the share compensated by the buyer.

**Example**: $Q_{min}=100{,}000$, actual $Q=80{,}000$, $u_f=12$, $\phi=0.75$. Payment is $0.75 \times 12 \times 20{,}000 = \$180{,}000$.

A **flex band** (for example, no adjustment within a corridor around forecast, with a re-price outside it) limits disputes over small forecast errors.

#### Tooling and capex

For tooling cost $K$ amortized by units over planned lifetime volume $Q_{plan}$, with cumulative volume $Q_{cum}$ at termination:

$$\text{Unamortized balance}=K\left(1-\frac{Q_{cum}}{Q_{plan}}\right)$$

**Example**: $K=\$2{,}000{,}000$, $Q_{plan}=500{,}000$, $Q_{cum}=300{,}000$ gives $800,000, which the buyer reimburses in full or in the agreed share if the program ends early.

#### Financing benefit

When a program pays suppliers earlier than normal terms, the benefit is the difference between the supplier's cost of funds $r_s$ and the program rate $r_p$ over the days accelerated $d$:

$$\text{Benefit}=\text{Invoice}\times(r_s-r_p)\times\frac{d}{360}$$

**Example**: invoice $1,000,000, accelerated 60 days, $r_s=9\%$, $r_p=5\%$ gives about $6,667. A 50/50 sharing rule splits that benefit into $3,333 each. Day-count conventions vary by market.

### Multi-Tier Architecture

#### Sharing ratios along the chain

When each tier passes variance to the tier below by its own share ratio, the incentive at each tier is the product of the shares between it and the source of variance. Let $s_1$ be the share Tier-1 bears of its own cost variance (with the OEM bearing $1-s_1$), and $s_2$ the share Tier-2 bears of its cost variance (with Tier-1 bearing $1-s_2$ of it). For a unit of Tier-2 cost variance:

| Party | Share of Tier-2 cost variance |
| --- | --- |
| Tier-2 | $s_2$ |
| Tier-1 | $(1-s_2)\,s_1$ |
| OEM | $(1-s_2)(1-s_1)$ |

The three shares sum to 1. **Example**: with $s_1=s_2=0.5$, Tier-2 bears 50%, Tier-1 bears 25%, and the OEM bears 25%. If Tier-2 is on a fixed price ($s_2=1$), it bears 100% and the parties above it bear none, so the weakest-capitalized tier carries the full variance.

#### Architectures

| Architecture | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Bilateral with flow-down | Each interface has its own sharing clause, and the contracting tier mirrors or adapts it to its own suppliers | Matches contractual privity; the common structure in manufacturing | Mismatched ratios, baselines, and periods between interfaces |
| Pooled program model | Several tiers contribute to a joint pool of verified savings and overruns, allocated by an agreed rule | Aligns tiers on the whole-program outcome | Complex governance; free-riding risk; limited legal precedent in manufacturing [Inference: prevalence varies by industry] |
| Sponsored tier support | The OEM or Tier-1 takes on part of a weaker sub-tier's variance through directed buy, shared hedging, or guarantees | Protects the weakest link | The sponsor takes contingent exposure |

```mermaid
flowchart TD
    OEM["OEM: sponsor and baseline owner"] --> POOL["Joint program pool: verified savings and overruns"]
    T1["Tier-1: integrator"] --> POOL
    T2["Tier-2: component and process supplier"] --> POOL
    T3["Tier-3: material producer"] --> POOL
    POOL --> RULES["Allocation rule: fixed weights, contribution-based, or Shapley value"]
    RULES --> OEM_S["OEM share"]
    RULES --> T1_S["Tier-1 share"]
    RULES --> T2_S["Tier-2 share"]
    RULES --> T3_S["Tier-3 share"]
    OEM_S -.->|"flow-down of ratios by contract"| T1_S
    T1_S -.-> T2_S
    T2_S -.-> T3_S
```

**Principles for multi-tier design:**

1. **Flow-down.** A tier can generally pass through only what its own contract with the next tier allows, so sharing terms must be mirrored (or deliberately adjusted) at each interface.
2. **No double dip.** The same saving must not be counted in two contracts. Attribute each saving to one contract, or split it explicitly across contracts.
3. **Align baselines and periods.** Different baselines, measurement dates, or settlement cycles across tiers create unfunded gaps in the middle tier.
4. **Do not starve the weakest tier.** Where a sub-tier is thinly capitalized, consider limiting its pain share, a fee floor, or sponsored support.
5. **Keep information flows clean.** Open-book data across tiers should flow through the contracting tier or an independent auditor, with confidentiality protections.

#### Allocating a shared pool

| Method | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Fixed weights | Negotiated percentages | Simple and predictable | Ignores actual contribution |
| Contribution-based | Proportional to cost reduction delivered, investment made, or effort | Rewards contribution | Measurement disputes |
| Risk-capital-based | Proportional to capital or margin at risk | Pays for risk-taking | Favors the better-capitalized |
| Shapley value | Average marginal contribution over all join orders | Principled and symmetric | Needs credible coalition values |

The **Shapley value** of player $i$ in a cooperative game with player set $N$ and coalition value function $v$ is:

$$\phi_i=\sum_{S\subseteq N\setminus\{i\}}\frac{|S|!\,(|N|-|S|-1)!}{|N|!}\Big[v(S\cup\{i\})-v(S)\Big]$$

**Example**: an OEM (O), a Tier-1 (A), and a Tier-2 (B) co-develop a redesign. The value of each possible coalition (in thousands of USD of annual savings) is $v(\emptyset)=0$, $v(O)=0$, $v(A)=100$, $v(B)=0$, $v(OA)=300$, $v(AB)=400$, $v(OB)=100$, and $v(OAB)=900$.

```python
from itertools import permutations

V = {
    frozenset(): 0, frozenset("O"): 0, frozenset("A"): 100, frozenset("B"): 0,
    frozenset("OA"): 300, frozenset("AB"): 400, frozenset("OB"): 100,
    frozenset("OAB"): 900,
}
players = ["O", "A", "B"]
phi = dict.fromkeys(players, 0.0)
orders = list(permutations(players))
for order in orders:
    coalition = frozenset()
    for p in order:
        phi[p] += V[coalition | {p}] - V[coalition]
        coalition = coalition | {p}
for p in players:
    print(p, round(phi[p] / len(orders), 1))
```

**Output**



```
O 216.7
A 416.7
B 266.7
```

The allocations sum to 900. The Tier-1 receives the largest share because it adds the most when joining coalitions, even though the OEM's participation adds the most value at the end. The method depends on credible estimates of coalition values, which are rarely observable, so negotiated weights informed by Shapley-style reasoning are more common than a formal calculation [Inference].

### Worked Example

**Scenario.** An OEM buys a module from a Tier-1 supplier under a target-cost contract. Annual volume is 200,000 units. The target cost is 80 USD per unit, the target fee is 6 USD per unit (target price 86), and the supplier's share of cost variance depends on the band. Let $D = T - A$ be the per-unit variance.

| Band of variance $D$ | Meaning | Supplier share | Buyer share |
| --- | --- | --- | --- |
| $D > 8$ | Large underrun (actual cost below 72) | 30% | 70% |
| $-8 \le D \le 8$ | Core band (actual cost 72 to 88) | 50% | 50% |
| $-16 \le D < -8$ | Large overrun (actual cost 88 to 96) | 80% | 20% |
| $D < -16$ | Beyond ceiling point (actual cost above 96) | 100% | 0% |

The code compares this contract with a fixed price of 86 and a cost-plus contract with a fixed fee of 6, across six actual-cost outcomes (an illustrative set, not a probability distribution).

**Example**

```python
UNITS = 200_000
TARGET = 80.00                  # target cost per unit (USD)
FEE = 6.00                      # target fee per unit (USD)
PRICE_FIXED = TARGET + FEE      # fixed-price comparator: 86.00

# (lower_d, upper_d, supplier_share) for variance d = TARGET - actual
BANDS = [
    (float("-inf"), -16.0, 1.00),   # beyond ceiling point: supplier bears all
    (-16.0, -8.0, 0.80),            # large overrun band
    (-8.0, 8.0, 0.50),              # core band
    (8.0, float("inf"), 0.30),      # large underrun band
]

def supplier_gain(d):
    """Signed supplier share of variance d: banded marginal shares integrated from 0 to d."""
    total = 0.0
    for lo, hi, share in BANDS:
        if d >= 0:
            seg = max(0.0, min(d, hi) - max(0.0, lo))
        else:
            seg = -max(0.0, min(0.0, hi) - max(d, lo))
        total += share * seg
    return total

COSTS = [70, 78, 80, 86, 92, 100]
rows = []
for a in COSTS:
    pg_profit = FEE + supplier_gain(TARGET - a)
    rows.append({
        "cost": a,
        "sup": ((PRICE_FIXED - a) * UNITS, FEE * UNITS, pg_profit * UNITS),
        "buy": (PRICE_FIXED * UNITS, (a + FEE) * UNITS, (a + pg_profit) * UNITS),
    })

def show(title, key):
    print(title)
    print("Actual cost | Fixed price | Cost-plus | Pain/gain share")
    for r in rows:
        v = r[key]
        print(f"{r['cost']} | {v[0]:,.0f} | {v[1]:,.0f} | {v[2]:,.0f}")
    spread = [max(r[key][i] for r in rows) - min(r[key][i] for r in rows) for i in range(3)]
    print(f"Spread | {spread[0]:,.0f} | {spread[1]:,.0f} | {spread[2]:,.0f}")

show("Supplier annual profit (USD)", "sup")
print()
show("Buyer annual cost (USD)", "buy")

ceiling = (TARGET + 16) + FEE + supplier_gain(-16.0)
print()
print(f"Buyer price ceiling per unit: {ceiling:.2f} (reached at actual cost {TARGET + 16:.2f})")
```

**Output**



```
Supplier annual profit (USD)
Actual cost | Fixed price | Cost-plus | Pain/gain share
70 | 3,200,000 | 1,200,000 | 2,120,000
78 | 1,600,000 | 1,200,000 | 1,400,000
80 | 1,200,000 | 1,200,000 | 1,200,000
86 | 0 | 1,200,000 | 600,000
92 | -1,200,000 | 1,200,000 | -240,000
100 | -2,800,000 | 1,200,000 | -1,680,000
Spread | 6,000,000 | 0 | 3,800,000

Buyer annual cost (USD)
Actual cost | Fixed price | Cost-plus | Pain/gain share
70 | 17,200,000 | 15,200,000 | 16,120,000
78 | 17,200,000 | 16,800,000 | 17,000,000
80 | 17,200,000 | 17,200,000 | 17,200,000
86 | 17,200,000 | 18,400,000 | 17,800,000
92 | 17,200,000 | 19,600,000 | 18,160,000
100 | 17,200,000 | 21,200,000 | 18,320,000
Spread | 0 | 6,000,000 | 2,200,000

Buyer price ceiling per unit: 91.60 (reached at actual cost 96.00)
```

**Interpretation**

- **Risk is conserved.** The cost swing between the best and worst case is $30 \times 200{,}000 = \$6{,}000{,}000$. Under a fixed price the supplier carries all of it, under cost-plus the buyer carries all of it, and under pain/gain share the swing is split (supplier 3.8 million, buyer 2.2 million).
- **Incentive.** Within the core band the supplier keeps 50 cents of each dollar saved, which is the incentive to reduce cost. Cost-plus gives the supplier no such incentive.
- **Gain example.** At an actual cost of 70, total savings of $2,000,000 split into $920,000 for the supplier (profit $2,120,000 versus the $1,200,000 target) and $1,080,000 for the buyer (cost $16,120,000 versus $17,200,000).
- **Buyer protection.** The buyer's price never exceeds 91.60 per unit ($18,320,000 per year at this volume). Cost-plus would have cost 21.2 million at an actual cost of 100.
- **Supplier protection.** At an actual cost of 100, the supplier loses $1,680,000 instead of the $2,800,000 it would lose under a fixed price, a 40% reduction. Above an actual cost of 96, however, the supplier bears every additional dollar, so its exposure to extreme overruns is unlimited. The supplier needs a plan (reserves, hedges, or a negotiated cap on pain) for that tail.
- **Windfall limiter.** The 30% supplier share on large underruns reduces the reward for a baseline that was set too high, at the cost of weaker incentives for very large savings. This is a design choice, and a different calibration is equally valid.
- **Caveat.** The six outcomes are illustrative. Calibration should use a distribution of actual cost outcomes (see below).

### Calibration and Contract Selection

```mermaid
flowchart TD
    A["Is cost variance mostly controllable by the supplier?"] -->|"Yes"| B["High supplier share: fixed price or high s"]
    A -->|"Partly"| C["Are a reliable baseline and open-book data available?"]
    A -->|"No: mostly external"| D["Index-linked or corridor risk share"]
    C -->|"Yes"| E["Target-cost pain/gain share with banded ratios and ceiling"]
    C -->|"No"| F["Fixed price with periodic benchmarking, or cost-plus with fee at risk"]
    B --> G["Calibrate share ratio, bands, and caps; test supplier risk capacity"]
    D --> G
    E --> G
    F --> G
```

**Calibration steps:**

1. **Estimate the cost distribution.** Use historical cost data and should-cost models to estimate the mean and variance of actual cost, separating controllable from external drivers.
2. **Simulate outcomes.** Run Monte Carlo simulations of actual cost, volume, and index and exchange-rate paths. Compute for each party the expected value, standard deviation, probability of loss, and worst-tail outcome (for example, the average of the worst 5% of outcomes).
3. **Test supplier capacity.** Compare the supplier's maximum plausible pain (including the uncapped tail beyond the ceiling point) against its liquidity and equity. A supplier that cannot survive the tail may need a lower pain share, a fee floor, or sponsored support.
4. **Test buyer budget.** Compare the buyer's worst-case price (ceiling) with its budget and margin tolerance.
5. **Test incentive strength.** Check that the marginal share in the core band exceeds the supplier's cost of effort for the savings available.
6. **Stress the baseline.** Check how much payout results from a baseline error of plus or minus 5% to 10%, and set bands so errors are not rewarded.
7. **Back-test.** Apply the rule to past actual costs where available to see how often each band would have been reached.

### Settlement Cycle and Governance

```mermaid
flowchart TD
    A["Period close: actual cost and volume data"] --> B["Normalize baseline: index, volume, mix, scope changes"]
    B --> C["Compute variance: normalized baseline minus actual"]
    C --> D["Apply banded share ratios, ceiling, and floors"]
    D --> E{"Quality and delivery gates met?"}
    E -->|"No"| F["Reduce or withhold gain payout; overrun share still applies"]
    E -->|"Yes"| G["Full computed amount"]
    F --> H["Update carry-forward account"]
    G --> H
    H --> I["Joint review and audit window, then settlement invoice or credit note"]
    I --> J["Baseline and parameter review at the scheduled interval"]
```

**Gating.** A gate factor $g\in[0,1]$ from a quality, delivery, and compliance scorecard prevents cost savings from being bought with poorer performance:

$$G^{paid}=\begin{cases} g\,G & G>0\\ G & G\le 0\end{cases}$$

**Carry-forward account.** A bonus-and-malus account smooths payouts and limits end-of-period gaming. With payout fraction $\kappa\in(0,1]$ and period gain or loss $G_t$:

$$\text{Payout}_t=\kappa\,\max\!\big(\text{Bank}_{t-1}+G_t,\,0\big),\qquad \text{Bank}_t=\text{Bank}_{t-1}+G_t-\text{Payout}_t$$

**Example**: with $\kappa = 1/3$, a first-year gain of 300 pays 100 and leaves a bank of 200. A second-year loss of 150 gives $200-150=50$, so the payout is about 16.7 and the bank carries about 33.3. A later negative balance is carried forward until recovered by future gains.

**Governance controls:**

- **Joint steering group** that owns the baseline, approves normalization, and resolves disputes.
- **Open-book access** with audit rights, confidentiality terms, and defined scope.
- **Change control** for baseline, target, and scope changes, with documented rationale.
- **Settlement cadence** (monthly measurement with quarterly or annual settlement is typical), with audit windows before payment.
- **Sunset and review dates** so baselines are periodically reset and the benefit of sustained improvement flows to the buyer.
- **Dispute escalation** with expert determination for calculation disputes, which is usually faster than arbitration or litigation.
- **KPIs**: verified savings, realization rate (verified versus identified), share of spend under sharing arrangements, baseline revisions, dispute count, supplier margin at risk, and quality gate pass rate.

### Behavioral Risks and Countermeasures

| Risk | Description | Countermeasure |
| --- | --- | --- |
| Baseline sandbagging | Supplier inflates the baseline to harvest later gains | Should-cost cross-checks, market benchmarks, open-book review |
| Ratchet effect | Buyer reduces targets after each gain, weakening later effort | Fixed sharing horizons and agreed reset rules |
| Cost shifting | Costs moved to categories outside the sharing scope | Define allowable costs broadly and audit categories |
| Quality erosion | Savings pursued through lower quality or deferred maintenance | Quality gates and clawback of gains for defects |
| Short-termism | Savings pulled forward while future costs rise | Carry-forward accounts and multi-year measurement |
| Free-riding in pools | A tier claims a share of savings it did not contribute | Contribution-based allocation or Shapley-style reasoning |
| Hold-up | Buyer exploits supplier's sunk investment to renegotiate | Tooling and capex risk share, termination compensation |
| Information asymmetry | Buyer cannot verify supplier cost | Audit rights, independent verification |
| Attribution disputes | Disagreement over who caused a gain | Pre-agreed attribution rules |
| Competitor coordination | Suppliers align methodologies or exchange sensitive cost data | Independent baselines and legal review |

### Legal, Accounting, and Tax Considerations

**Legal:**

- **Clarity of formula.** Objective, formula-based rules with defined inputs are generally easier to enforce than vague "equitable sharing" language.
- **Penalty doctrine.** A pain share structured as a price mechanism is generally treated differently from a payment triggered by breach. Drafting should avoid language that could be characterized as punitive, because treatment varies by jurisdiction.
- **Privity and flow-down.** Obligations bind only parties to the contract, so the mirror terms across tiers need to be drafted explicitly.
- **Good faith and fair dealing.** Some jurisdictions imply duties that affect baseline resets and information sharing.
- **Competition law.** Information exchanged among competing suppliers, or a pooled model among competitors, can raise antitrust concerns. Use independent baselines and seek advice.
- **Insolvency and set-off.** Define how accrued gains, losses, and carry-forward balances are treated if a party becomes insolvent.

**Accounting:**

| Topic | Typical consideration | Notes |
| --- | --- | --- |
| Revenue recognition | Supplier gain share is generally variable consideration under IFRS 15 and ASC 606, subject to the constraint on recognizing amounts likely to reverse | Treatment depends on facts and the estimation method |
| Buyer cost recognition | Price adjustments generally flow through purchase price or inventory cost | Treatment varies by framework |
| Embedded derivatives | An index-linked or currency-linked component may require analysis | Own-use and closely-related assessments vary |
| Disclosure | Variable pricing and concentration may require disclosure | Varies by framework |
| Tax and transfer pricing | Intercompany gain and risk shares must be at arm's length | Consult tax advisors |

### Linking to Hedging and Financing

Sharing changes the exposure that remains to be hedged or financed.

- **Hedge only the retained share.** If the supplier bears a share $s$ of a commodity or currency exposure, its residual exposure is approximately $s$ times the gross exposure. Hedging the gross amount over-hedges and creates a speculative position when the corridor absorbs part of the movement.
- **Corridors resemble options.** A pain share beyond a ceiling resembles a short option position held by the supplier, and a buyer's ceiling price resembles a long cap. This is an analogy for risk analysis, not a legal characterization [Inference].
- **Liquidity.** Settlement lags (quarterly true-ups, carry-forward accounts) create working-capital timing gaps. A supplier on a cost-reimbursable basis with deferred gains may need bridging finance.
- **Supply chain finance.** Predictable margins and documented receivables support program eligibility, and financing benefits can themselves be shared.
- **Sponsored support.** For a thinly capitalized sub-tier, a sponsor can absorb part of the pain share, provide directed-buy material, or support access to hedging.

### Illustrative Drafting Skeleton

The following skeleton is illustrative only, not legal advice. Adapt it to the governing law and commercial context.

```text
Target Cost and Sharing

(a) Target. The Target Cost for Part [X] is [USD 80.00] per unit and the
    Target Fee is [USD 6.00] per unit, for Annual Volume of [200,000] units.

(b) Allowable Cost. "Actual Cost" means the Supplier's documented cost of
    [categories], excluding [exclusions], determined under [accounting policy].

(c) Normalization. The Target Cost is adjusted for (i) volume outside
    [plus or minus 10]% of Annual Volume, (ii) changes in [named index] per
    Schedule [Y], and (iii) Buyer-directed scope changes.

(d) Sharing. For each unit of variance between Adjusted Target Cost and
    Actual Cost, the Supplier bears or receives the share in Schedule [Z]
    (banded). The Buyer's price shall not exceed the Ceiling Price of [USD 91.60].

(e) Gates. Gain payments are conditional on a Scorecard result of at
    least [X] for quality and delivery, and are reduced pro rata below that level.

(f) Settlement. Variance is calculated [quarterly] with an annual true-up.
    Gains and losses carry forward in the Shared Account per Schedule [W].

(g) Audit and Disputes. The Buyer may audit Actual Cost records within
    [60] days of each statement. Calculation disputes go to expert determination.

(h) Review. The Target Cost and bands are reviewed [every 12 months], and
    gains from changes are shared for [24] months before the baseline resets.
```

### Implementation Roadmap

1. **Define objectives.** Cost-down, risk stabilization, collaboration, or a combination, because each implies a different design.
2. **Map exposures and controllability.** Classify each cost and risk by who can influence it.
3. **Select the mechanism.** Use the selection flow above (target-cost, corridor, VAVE, volume, or tooling share).
4. **Set baselines and normalization rules.** Use should-cost and open-book review.
5. **Calibrate shares, bands, and ceilings.** Use simulation, supplier capacity checks, and baseline stress tests.
6. **Align the chain.** Draft flow-down terms and check that adjacent contracts do not create gaps or double counting.
7. **Define governance.** Steering group, audit rights, gates, settlement cadence, and dispute process.
8. **Configure systems.** Build the calculation in the contract management or ERP system with auditable data feeds.
9. **Pilot.** Start with one part family or program and review results before scaling.
10. **Monitor and recalibrate.** Track KPIs, baseline revisions, and supplier financial health, and reset the terms on the scheduled review date.

### Common Pitfalls and Mitigations

| Pitfall | Why it matters | Mitigation |
| --- | --- | --- |
| Weak or contested baseline | Pays unearned gains or penalizes unfairly | Should-cost cross-checks, open-book review, normalization rules |
| Savings from market movement counted as performance | Rewards luck | Index and volume normalization |
| No pain-share capacity test | A supplier may fail under the tail of overruns | Capacity checks, fee floors, sponsor support |
| Mismatched ratios across tiers | The middle tier absorbs gaps | Align or mirror ratios and baselines |
| Double counting across contracts | Savings paid twice | Attribution rules and cross-contract reconciliation |
| No quality gate | Quality is traded for cost | Gates and clawbacks |
| Excessive complexity | High administration and disputes | Simplify to a few bands and a clear calculation sheet |
| Unlimited sharing horizon | Buyer never receives the full benefit | Sunset and baseline reset |
| Hedging the gross rather than the retained exposure | Over-hedged position | Hedge only the share retained |
| Ignoring antitrust and confidentiality | Legal exposure | Independent baselines and legal review |
| No audit rights | Unverifiable claims | Open-book and audit clauses |

**Key Points**

- Gain share and risk share divide variance between buyer and supplier. They reallocate total variance but do not remove it.
- The supplier's share ratio sets both its incentive and its exposure. In stylized models the best ratio falls as cost noise and supplier risk aversion rise.
- Baseline quality is the critical design element, so savings should be measured against a baseline normalized for index, volume, mix, and scope changes.
- Banded ratios, ceilings (GMP), fee floors, and gates tune the balance between incentive, protection, and quality.
- The supplier's pain beyond the point of total assumption is unlimited unless separately capped, so supplier capacity must be tested.
- In multi-tier chains, each tier's effective share is the product of the shares between it and the source of the variance, so a fixed-price tier concentrates all risk at that tier.
- External risks (commodity, currency, volume, tooling) are better shared through corridors and defined rules than through effort-based incentives.
- Hedging and financing should address only the exposure each party retains after sharing.
- Legal, accounting, and tax treatment varies, so drafting and treatment should be reviewed by qualified advisors.

**Conclusion**

Gain share and risk share arrangements turn the allocation of variance into an explicit financial design choice. Effective arrangements start from the question of who can control or finance each risk, rely on a defensible baseline with transparent normalization, and calibrate share ratios, bands, ceilings, and gates against simulated outcomes and the supplier's capacity to bear loss. In tiered supply chains they work only when sharing terms are consistently flowed down and aligned at every interface, and they are most robust when paired with governance that preserves trust: open-book verification, scheduled baseline resets, quality gates, and a treasury plan for the exposure that remains.

**Related Topics**

- Target costing and open-book costing
- Pass-through and escalation clauses
- Commodity and currency risk hedging
- Value analysis and value engineering programs
- Supply chain finance and dynamic discounting
- Cooperative game theory and fair allocation methods
- Principal-agent theory and incentive contracts
- Supplier financial health monitoring and sponsored support
- Alliance and integrated project delivery contracting
- Variable consideration and embedded derivative accounting
- Monte Carlo simulation for contract calibration