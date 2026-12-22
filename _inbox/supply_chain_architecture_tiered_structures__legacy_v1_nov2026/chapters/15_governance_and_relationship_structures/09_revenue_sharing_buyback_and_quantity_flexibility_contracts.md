## Revenue Sharing, Buyback and Quantity Flexibility Contracts


### Overview

A **supply chain coordination contract** is a formal agreement between trading partners that aligns each party's decentralized, self-interested decisions with the decision that maximizes total (centralized) supply chain profit. Three of the most widely studied contract families are:

- **Buyback (returns) contracts**: the supplier repurchases unsold units at an agreed price, shifting overstock risk upstream.
- **Revenue sharing contracts**: the buyer pays a reduced wholesale price and remits a fraction of its sales revenue to the supplier, so both parties share demand risk.
- **Quantity flexibility (QF) contracts**: the buyer commits to a baseline order but may adjust the final quantity within a pre-agreed band, while the supplier commits to deliver up to the upper bound.

These contracts matter in tiered supply structures because every interface between tiers (Tier-2 to Tier-1, Tier-1 to OEM, OEM to retailer) can independently create an incentive misalignment. Contracts are a governance instrument that replaces informal trust with enforceable, incentive-compatible rules for allocating inventory, demand, and capacity risk.

### Foundations

#### The Newsvendor Setting

Most analytical results for these contracts use the **newsvendor model**: a single-period, single-product problem where the buyer must choose an order quantity $q$ before random demand $D$ is realized. Let $F$ be the demand cumulative distribution function and $S(q) = E[\min(q, D)]$ the expected sales.

| Symbol | Meaning |
| --- | --- |
| $p$ | Retail selling price per unit |
| $c$ | Supplier's unit production cost |
| $w$ | Wholesale price per unit |
| $v$ | Residual (salvage) value of an unsold unit |
| $q$ | Retailer's order quantity |
| $D$, $F$ | Random demand and its CDF |
| $S(q)$ | Expected sales $= q - \int_0^q F(x)\,dx$ |
| $q - S(q)$ | Expected leftover inventory |

#### Centralized (Integrated) Benchmark

If a single decision maker controlled the whole chain, expected profit would be:

$$\pi_I(q) = (p - v)\,S(q) - (c - v)\,q$$

The optimal quantity satisfies the critical-ratio condition:

$$F(q^I) = \frac{p - c}{p - v}$$

#### Wholesale Price Contract and Double Marginalization

Under a simple wholesale price contract, the retailer's profit is $\pi_R(q) = (p - v)S(q) - (w - v)q$, which leads to:

$$F(q^W) = \frac{p - w}{p - v}$$

Because $w > c$, the retailer's critical ratio is lower, so $q^W < q^I$. The retailer under-orders because it bears the full cost of overstock but the supplier captures part of the margin. This distortion is **double marginalization** (originally analyzed by Spengler, 1950). The wholesale price contract is not coordinating: total profit is strictly below $\pi_I(q^I)$ whenever $c < w < p$.

#### What "Coordination" Means

A contract **coordinates** the chain if:

1. The retailer's best response is $q = q^I$ (the Nash equilibrium of the decentralized game equals the centralized optimum).
2. The contract allows arbitrary division of the resulting profit between the parties, so that both can be made at least as well off as under a wholesale price contract (a **Pareto improvement**).

**Key Points**

- Coordination contracts re-split the *profit*, not just the *price*, so that each party's marginal incentive mirrors the chain's marginal incentive.
- The standard results below assume risk-neutral parties, one supplier, one retailer, exogenous price, symmetric information, and a single selling period. Real-world outcomes vary when these assumptions are relaxed.

### Buyback Contracts

#### Mechanism

The supplier sells at wholesale price $w_b$ and agrees to repurchase each unsold unit at buyback price $b$ (with $v \le b \le p$). Pasternack (1985) analyzed this structure for perishable goods such as newspapers, books, and music media.

Retailer profit, with leftover units $q - S(q)$ returned for $b$ each:

$$\pi_R(q) = p\,S(q) + b\,(q - S(q)) - w_b\,q = (p - b)\,S(q) - (w_b - b)\,q$$

The retailer's critical ratio becomes:

$$F(q) = \frac{p - w_b}{p - b}$$

Supplier profit, where returned units are salvaged at $v$:

$$\pi_S(q) = (w_b - c)\,q - (b - v)\,(q - S(q))$$

#### Coordinating Parameters

Setting the retailer's critical ratio equal to the centralized critical ratio gives:

$$\frac{p - w_b}{p - b} = \frac{p - c}{p - v} \;\;\Longrightarrow\;\; w_b = c + (b - v)\,\frac{p - c}{p - v}$$

For any choice of $b$ between $v$ and $p$, this wholesale price induces $q = q^I$. Define the retailer's profit share:

$$\phi = \frac{p - b}{p - v}$$

Then at the coordinating wholesale price:

$$\pi_R = \phi\,\pi_I(q^I), \qquad \pi_S = (1 - \phi)\,\pi_I(q^I)$$

At $b = v$ the supplier takes no risk, the wholesale price equals $c$, and the retailer captures all the profit. As $b \to p$ the supplier captures nearly all of it. The parameter $b$ therefore acts as a **bargaining dial**.

#### Strengths and Weaknesses

- **Strengths**: a simple concept, widely recognized in publishing, music, and seasonal goods, and the supplier may salvage returns more cheaply than the retailer (for example, by diverting them to secondary markets).
- **Weaknesses**: it requires reverse logistics, return authorization, and inspection. It exposes the supplier to returns fraud and channel stuffing, and in the standard formulation it does not coordinate retailer decisions beyond quantity, such as pricing or sales effort (the result depends on the model).

### Revenue Sharing Contracts

#### Mechanism

The retailer pays a reduced wholesale price $w$ per unit and keeps a fraction $\phi$ of its revenue, remitting the fraction $1 - \phi$ to the supplier. Cachon and Lariviere (2005) formalized the strengths and limits of this structure. It is associated with the video rental industry, where studios moved from high up-front prices (about $65 per tape) to low prices plus a share of rental revenue.

Taking revenue to include salvage proceeds, the retailer's profit is:

$$\pi_R(q) = \phi\,\big[p\,S(q) + v\,(q - S(q))\big] - w\,q$$

This yields the critical ratio:

$$F(q) = \frac{\phi\,p - w}{\phi\,(p - v)}$$

#### Coordinating Parameters

Equating this to $\frac{p - c}{p - v}$ and solving gives the coordinating wholesale price:

$$w = \phi\,c$$

At this price, $\pi_R = \phi\,\pi_I(q^I)$ and $\pi_S = (1 - \phi)\,\pi_I(q^I)$.

Notice that the wholesale price is a fraction of production cost. The supplier sells below cost per unit and is repaid through its revenue share. If the revenue share applies to sales revenue only (the retailer keeps all salvage proceeds), the coordinating wholesale price becomes $w = \phi c + (1 - \phi)\,v\,\frac{p - c}{p - v}$.

#### Feasible Region for φ

Let $\pi_R^W$ and $\pi_S^W$ be each party's profit under the wholesale price contract. Both are better off when:

$$\frac{\pi_R^W}{\pi_I^*} \;\le\; \phi \;\le\; 1 - \frac{\pi_S^W}{\pi_I^*}$$

The interval is non-empty because $\pi_I^* > \pi_R^W + \pi_S^W$. Where $\phi$ falls inside it depends on bargaining power.

#### Strengths and Weaknesses

- **Strengths**: no physical returns, and the retailer's downside is limited because low $w$ reduces up-front exposure. It can also coordinate price-setting retailers, because the retailer maximizes a constant fraction of channel profit.
- **Weaknesses**: it requires reliable revenue reporting (POS data, audit rights, and verification costs), it dilutes the retailer's incentive for sales effort because the retailer keeps only the fraction $\phi$ of incremental revenue, and it can be hard to administer across multiple product lines or channels.

### Buyback versus Revenue Sharing

In the standard newsvendor model with exogenous price, the two contracts are **equivalent in outcome**. Setting $\phi = \frac{p - b}{p - v}$ makes both contracts induce $q^I$ and deliver identical profit to each party. They differ in implementation:

| Dimension | Buyback | Revenue Sharing |
| --- | --- | --- |
| Flow of goods | Physical returns of unsold units | None |
| Flow of money | Refund per returned unit | Share of revenue per sold unit |
| Information needed | Return counts, inspection | Sales revenue, price, discounts |
| Main administrative cost | Reverse logistics | Revenue verification and audit |
| Wholesale price level | Above $c$ | Below $c$ (when $\phi < 1$) |
| Price-setting retailer | Generally does not coordinate | Coordinates in the standard model |
| Main abuse risk | Returns gaming | Revenue under-reporting |

### Quantity Flexibility Contracts

#### Mechanism

In a **quantity flexibility contract** (Tsay, 1999), the buyer places an initial order $Q$ as a forecast commitment, later learns more about demand, and then places a final order $x$ constrained by:

$$(1 - \alpha)\,Q \;\le\; x \;\le\; (1 + \beta)\,Q$$

where:

- $\alpha \in [0,1]$ is the **downside flexibility**: the buyer commits to buy at least $(1-\alpha)Q$ (the firm commitment).
- $\beta \ge 0$ is the **upside flexibility**: the supplier commits to deliver up to $(1+\beta)Q$.

Parameter $\alpha$ transfers overstock risk to the supplier, and $\beta$ transfers understock risk (the risk of unmet demand) to the supplier, who must hold capacity or inventory for the upper bound. The supplier typically charges a **flexibility premium** through a higher $w$ for larger $\alpha$ and $\beta$.

#### Buyer's Final-Order Rule

Given updated demand information with posterior CDF $\tilde F$, let $\tilde x$ be the unconstrained optimum, defined by $\tilde F(\tilde x) = \frac{p - w}{p - v}$. The buyer's final order is the clamp:

$$x^* = \min\Big\{\max\big\{\tilde x,\ (1-\alpha)Q\big\},\ (1+\beta)Q\Big\}$$

The buyer chooses $Q$ in the first stage by anticipating this rule.

#### Supplier's Exposure

If the supplier builds stock to the upper bound (a modeling assumption), its realized profit is:

$$\pi_S = w\,x - c\,(1+\beta)Q + v_s\,\big((1+\beta)Q - x\big)$$

where $v_s$ is the supplier's salvage value. The supplier bears the cost of every unit built but not ultimately purchased.

#### Why QF Contracts Work

- **Discourages forecast inflation**: because the buyer is obligated to purchase at least $(1-\alpha)Q$, it cannot cheaply inflate $Q$ to secure scarce capacity (the "phantom ordering" problem), which improves forecast credibility.
- **Rewards early information**: a rolling forecast with a flex band lets the supplier plan capacity while allowing the buyer to adapt.
- **Relation to other contracts**: the downside band behaves like a capped buyback at $b = w$, and the upside band behaves like a call option on additional capacity. Tsay (1999) shows QF contracts can improve chain performance and, under suitable parameters, achieve coordination.

**Example**

Let $Q = 1000$, $\alpha = 0.2$, and $\beta = 0.3$. The order band is $[800, 1300]$, and the supplier builds capacity for 1,300 units.

| Scenario | Buyer's desired $\tilde x$ | Final order $x^*$ | Binding term | Supplier unsold exposure $(1300 - x^*)$ |
| --- | --- | --- | --- | --- |
| Weak demand | 600 | 800 | Floor $(1-\alpha)Q$ | 500 |
| Expected demand | 900 | 900 | None | 400 |
| Strong demand | 1500 | 1300 | Cap $(1+\beta)Q$ | 0 |

In the weak-demand case the buyer takes 200 more units than it wants (it bears that cost), and in the strong-demand case 200 units of demand go unserved (the supplier is not obliged to cover beyond the cap).

### Worked Numerical Example

**Example**

Demand is $D \sim \text{Uniform}[0, 1000]$, price $p = 100$, production cost $c = 30$, and salvage value $v = 0$. For this distribution, $S(q) = q - \frac{q^2}{2000}$ and the critical ratio maps directly to $q = 1000 \times \text{ratio}$.

**Step 1: Centralized benchmark.** $F(q^I) = \frac{100 - 30}{100} = 0.7$, so $q^I = 700$. Expected sales $S(700) = 455$ and profit $\pi_I = 100(455) - 30(700) = 24{,}500$.

**Step 2: Wholesale price contract at $w = 60$.** The critical ratio is $\frac{100 - 60}{100} = 0.4$, so $q^W = 400$. Then $S(400) = 320$, retailer profit $= 100(320) - 60(400) = 8{,}000$, supplier profit $= (60 - 30)(400) = 12{,}000$, and channel profit $= 20{,}000$. Chain efficiency is $20{,}000 / 24{,}500 \approx 81.6\%$.

**Step 3: Feasible profit split.** The retailer needs at least $8{,}000 / 24{,}500 \approx 0.327$ of the profit and the supplier needs at least $12{,}000 / 24{,}500 \approx 0.490$, so $\phi \in [0.327,\ 0.510]$. Choose $\phi = 0.45$.

**Step 4: Revenue sharing at $\phi = 0.45$.** The wholesale price is $w = 0.45 \times 30 = 13.5$ and $q = 700$. Retailer profit is $0.45(24{,}500) = 11{,}025$ and supplier profit is $0.55(24{,}500) = 13{,}475$.

**Step 5: Equivalent buyback.** With $b = p - \phi(p - v) = 55$, the wholesale price is $w_b = 30 + 55 \times \frac{70}{100} = 68.5$. Check: $\frac{100 - 68.5}{100 - 55} = 0.7$, so $q = 700$. Retailer profit is $45(455) - 13.5(700) = 11{,}025$ and supplier profit is $38.5(700) - 55(245) = 13{,}475$. Both contracts leave each party better off than under the wholesale price contract.

| Contract | Parameters | Order $q$ | Retailer profit | Supplier profit | Channel profit | Efficiency |
| --- | --- | --- | --- | --- | --- | --- |
| Wholesale price | $w = 60$ | 400 | 8,000 | 12,000 | 20,000 | 81.6% |
| Integrated benchmark | none | 700 | n/a | n/a | 24,500 | 100% |
| Revenue sharing | $\phi = 0.45$, $w = 13.5$ | 700 | 11,025 | 13,475 | 24,500 | 100% |
| Buyback | $b = 55$, $w_b = 68.5$ | 700 | 11,025 | 13,475 | 24,500 | 100% |

All profits are in USD.

### Python Implementation

```python
D_HI = 1000.0                 # demand ~ Uniform[0, D_HI]
p, c, v = 100.0, 30.0, 0.0    # price, unit cost, channel salvage value

S = lambda q: q - q**2 / (2 * D_HI)          # E[min(q, D)]
Q_FROM_CR = lambda cr: cr * D_HI             # inverse CDF of Uniform[0, D_HI]
channel = lambda q: (p - v) * S(q) - (c - v) * q

def wholesale(w):
    q = Q_FROM_CR((p - w) / (p - v))
    r = (p - v) * S(q) - (w - v) * q
    s = (w - c) * q
    return w, q, r, s

def revenue_sharing(phi):
    w = phi * c                                          # coordinating price
    q = Q_FROM_CR((phi * p - w) / (phi * (p - v)))
    rev = p * S(q) + v * (q - S(q))                      # sales + salvage revenue
    r = phi * rev - w * q
    s = (w - c) * q + (1 - phi) * rev
    return w, q, r, s

def buyback(b):
    w = c + (b - v) * (p - c) / (p - v)                  # coordinating price
    q = Q_FROM_CR((p - w) / (p - b))
    r = (p - b) * S(q) - (w - b) * q
    s = (w - c) * q - (b - v) * (q - S(q))
    return w, q, r, s

q_I = Q_FROM_CR((p - c) / (p - v))
print(f"integrated: q={q_I:.1f}, channel={channel(q_I):.1f}")
for name, (w, q, r, s) in {
    "wholesale (w=60)": wholesale(60),
    "revenue sharing (phi=0.45)": revenue_sharing(0.45),
    "buyback (b=55)": buyback(55),
}.items():
    print(f"{name}: w={w:.1f}, q={q:.1f}, retailer={r:.1f}, supplier={s:.1f}, channel={r + s:.1f}")
```

**Output**

```text
integrated: q=700.0, channel=24500.0
wholesale (w=60): w=60.0, q=400.0, retailer=8000.0, supplier=12000.0, channel=20000.0
revenue sharing (phi=0.45): w=13.5, q=700.0, retailer=11025.0, supplier=13475.0, channel=24500.0
buyback (b=55): w=68.5, q=700.0, retailer=11025.0, supplier=13475.0, channel=24500.0
```

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img" aria-labelledby="ttl">
<title id="ttl">Contract Flows between Supplier, Retailer and Customer (svg_diagram)</title>
<rect width="780" height="400" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Contract Flows: Supplier, Retailer, Customer (svg_diagram)</text>
<rect x="30" y="60" width="150" height="70" rx="8" fill="#eef2ff" stroke="#4f46e5" stroke-width="2" />
<text x="105" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Supplier</text>
<rect x="315" y="60" width="150" height="70" rx="8" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="390" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Retailer</text>
<rect x="600" y="60" width="150" height="70" rx="8" fill="#fff7ed" stroke="#ea580c" stroke-width="2" />
<text x="675" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Customer</text>
<line x1="180" y1="82" x2="315" y2="82" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="247" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Goods: q units</text>
<line x1="315" y1="112" x2="180" y2="112" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="247" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Payment: price per unit</text>
<line x1="465" y1="82" x2="600" y2="82" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="532" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Sold at price p</text>
<line x1="600" y1="112" x2="465" y2="112" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="532" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Sales revenue</text>
<path d="M390 130 V160 M135 160 H645" stroke="#6b7280" stroke-width="2" fill="none" stroke-dasharray="5,4" />
<line x1="135" y1="160" x2="135" y2="190" stroke="#6b7280" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="390" y1="160" x2="390" y2="190" stroke="#6b7280" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="645" y1="160" x2="645" y2="190" stroke="#6b7280" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#arr)" />
<rect x="20" y="190" width="230" height="185" rx="8" fill="#f5f3ff" stroke="#7c3aed" stroke-width="2" />
<text x="32" y="214" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Buyback (w_b, b)</text>
<text x="32" y="240" font-family="Arial, sans-serif" font-size="12" fill="#111827">Retailer orders q at price w_b</text>
<text x="32" y="264" font-family="Arial, sans-serif" font-size="12" fill="#111827">Unsold units go back to supplier</text>
<text x="32" y="288" font-family="Arial, sans-serif" font-size="12" fill="#111827">Supplier refunds b per unit</text>
<text x="32" y="312" font-family="Arial, sans-serif" font-size="12" fill="#111827">Overstock risk shifts upstream</text>
<text x="32" y="336" font-family="Arial, sans-serif" font-size="12" fill="#111827">Needs return logistics</text>
<rect x="275" y="190" width="230" height="185" rx="8" fill="#ecfeff" stroke="#0891b2" stroke-width="2" />
<text x="287" y="214" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Revenue Sharing (w, φ)</text>
<text x="287" y="240" font-family="Arial, sans-serif" font-size="12" fill="#111827">Retailer pays low price w = φ·c</text>
<text x="287" y="264" font-family="Arial, sans-serif" font-size="12" fill="#111827">Retailer keeps φ of revenue</text>
<text x="287" y="288" font-family="Arial, sans-serif" font-size="12" fill="#111827">Supplier receives (1-φ) share</text>
<text x="287" y="312" font-family="Arial, sans-serif" font-size="12" fill="#111827">No physical returns required</text>
<text x="287" y="336" font-family="Arial, sans-serif" font-size="12" fill="#111827">Needs revenue transparency</text>
<rect x="530" y="190" width="230" height="185" rx="8" fill="#fefce8" stroke="#ca8a04" stroke-width="2" />
<text x="542" y="214" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Quantity Flexibility (α, β)</text>
<text x="542" y="240" font-family="Arial, sans-serif" font-size="12" fill="#111827">Initial order Q sets the baseline</text>
<text x="542" y="264" font-family="Arial, sans-serif" font-size="12" fill="#111827">Final order x within the band:</text>
<text x="542" y="288" font-family="Arial, sans-serif" font-size="12" fill="#111827">(1-α)Q ≤ x ≤ (1+β)Q</text>
<text x="542" y="312" font-family="Arial, sans-serif" font-size="12" fill="#111827">Supplier holds (1+β)Q capacity</text>
<text x="542" y="336" font-family="Arial, sans-serif" font-size="12" fill="#111827">Firm commitment: (1-α)Q</text>
</svg>

#### Contract Selection Flow

```mermaid
flowchart TD
    A["Identify dominant risk at the interface"] --> B{"Is demand uncertain with a short selling season?"}
    B -- "Yes" --> C{"Can sales revenue be reliably verified?"}
    B -- "No, demand is forecastable" --> G["Consider QF contract with rolling forecast"]
    C -- "Yes" --> D["Revenue sharing contract"]
    C -- "No" --> E{"Can unsold units be physically returned and re-sold?"}
    E -- "Yes" --> F["Buyback contract"]
    E -- "No" --> G
    D --> H["Check retailer sales-effort incentive"]
    F --> I["Check returns fraud and reverse logistics cost"]
    G --> J["Calibrate alpha, beta and flexibility premium"]
    H --> K["Set share phi inside the Pareto-improving range"]
    I --> K
    J --> K
```

#### Quantity Flexibility Timeline

```mermaid
sequenceDiagram
    participant R as Retailer
    participant S as Supplier
    R->>S: Initial order Q (forecast commitment)
    S->>S: Reserve capacity up to (1+beta)Q
    Note over R: Demand information improves
    R->>S: Final order x within the contract band
    S->>R: Deliver x units
    R->>S: Pay wholesale price per unit purchased
```

### Extension to Tiered Supply Structures

In a multi-tier chain, each interface can add its own margin, so double marginalization compounds with every additional independent tier. Coordination contracts can be **cascaded** across tiers.

**Cascaded revenue sharing.** Suppose a retailer (index 0), a Tier-1 supplier (index 1), and a Tier-2 supplier (index 2) split revenue with shares $\phi_0 + \phi_1 + \phi_2 = 1$, and Tier-2 incurs unit cost $c$. In the stylized model, each party earns exactly its share of channel profit when the wholesale price paid to tier $k$ is:

$$w_k = \Big(\sum_{j<k} \phi_j\Big)\,c$$

That is, $w_1 = \phi_0\,c$ (retailer pays Tier-1) and $w_2 = (\phi_0 + \phi_1)\,c$ (Tier-1 pays Tier-2). This is a derivation under the single-period newsvendor assumptions.

**Practical implications for tiered structures:**

- **Back-to-back alignment**: a Tier-1 supplier that offers buybacks or flexibility downstream must secure matching protection from its own suppliers, or it absorbs the risk itself and may be unable to honor commitments.
- **Information transparency**: cascaded revenue sharing requires revenue and demand visibility to propagate upstream, which is often limited at lower tiers.
- **Anchoring by the focal firm**: an OEM or retailer often sets the contract terms and requires them to flow down (directed or nominated sourcing), which concentrates governance power but also responsibility.
- **Bullwhip mitigation**: QF contracts with firm baselines reduce incentives for order inflation, which dampens demand amplification across tiers.

### Governance and Relationship Considerations

- **Formal versus relational governance**: contracts specify obligations, while trust, repeated interaction, and reputation fill gaps for unverifiable behavior. Revenue sharing and QF contracts depend heavily on the credibility of reported data and forecasts.
- **Verification rights**: audit clauses, POS data feeds (for example, EDI 852 and 867 transactions), and return authorization workflows (for example, EDI 180) support enforcement. Exact message usage varies by trading partner agreement.
- **Renegotiation and duration**: contracts calibrated to one demand regime can become misaligned when costs or volatility change, so review triggers and term limits are standard.
- **Accounting treatment**: rights of return and variable consideration affect revenue recognition under frameworks such as IFRS 15 and ASC 606, so finance teams should review the structure early.
- **Dispute resolution**: define the measurement window, return conditions, definition of "revenue," and the treatment of discounts, promotions, taxes, and bundled sales.

### Risks and Limitations

- **Sales-effort moral hazard**: because the retailer keeps only part of each incremental sale under buyback and revenue sharing, it may under-invest in promotion, shelf space, or service. Complementary instruments such as sales rebates (Taylor, 2002) can restore incentives.
- **Under-reporting and manipulation**: revenue sharing invites misreporting. Buybacks invite returns fraud or channel stuffing, and QF contracts invite forecast gaming near the band edges.
- **Credit and capacity risk**: supplier buyback obligations and QF capacity reservations are contingent liabilities, and the supplier must be able to honor them under stress.
- **Model assumptions**: results rely on risk neutrality, symmetric information, single-period demand, and exogenous price. With risk aversion, competing retailers, asymmetric forecasts, or multi-period dynamics, parameter values and even coordination properties can change.
- **Wholesale price below cost**: coordinated revenue sharing prices fall below $c$ per unit, which can raise questions in cost-based accounting, tax transfer-pricing, or regulatory reviews.

### Comparison Summary

| Criterion | Buyback | Revenue Sharing | Quantity Flexibility |
| --- | --- | --- | --- |
| Overstock risk borne by | Supplier (via refund $b$) | Shared (via revenue split) | Split via $\alpha$ band |
| Understock risk borne by | Retailer | Retailer | Supplier within $\beta$ band |
| Coordinates quantity (newsvendor) | Yes | Yes | Yes, with suitable parameters |
| Physical returns needed | Yes | No | No (final order adjustment) |
| Key data requirement | Return counts | Revenue and price data | Rolling forecasts |
| Best suited to | Perishable, seasonal goods | Rental or media, high-visibility retail | Components, contract manufacturing, long lead times |
| Main abuse risk | Returns gaming | Revenue misreporting | Forecast manipulation |

**Key Points**

- Wholesale price contracts cause double marginalization, so the retailer under-orders relative to the centralized optimum.
- Buyback and revenue sharing contracts coordinate quantity by shifting part of the leftover-inventory risk to the supplier, and they are outcome-equivalent when $\phi = \frac{p - b}{p - v}$.
- Coordinating wholesale prices are $w_b = c + (b - v)\frac{p - c}{p - v}$ for buyback and $w = \phi c$ for revenue sharing, and the retailer earns $\phi$ times the integrated profit under both.
- Quantity flexibility contracts bound the final order within $[(1-\alpha)Q,\ (1+\beta)Q]$, trading adaptability for forecast credibility and priced flexibility.
- In tiered chains, contracts must be aligned back-to-back, otherwise risk concentrates in the middle tier.

**Next Steps**

- Calibrate contract parameters on real demand distributions, including fitting $F$ from historical sales.
- Test sensitivity to risk aversion, demand misestimation, and salvage value differences between supplier and retailer.
- Draft governance clauses covering verification, audit, renegotiation, and dispute resolution.

**Related Topics**

- Double marginalization and vertical integration
- Newsvendor model and critical fractile analysis
- Wholesale price, two-part tariff, and quantity discount contracts
- Sales rebate and channel rebate contracts
- Option contracts and capacity reservation agreements
- Vendor-managed inventory and consignment arrangements
- Forecast sharing and information asymmetry in supply contracts
- Bullwhip effect and order inflation (rationing game)
- Risk-averse supply chain contracting (CVaR-based)
- Multi-tier contract cascading and directed-buy governance
- Revenue recognition for rights of return