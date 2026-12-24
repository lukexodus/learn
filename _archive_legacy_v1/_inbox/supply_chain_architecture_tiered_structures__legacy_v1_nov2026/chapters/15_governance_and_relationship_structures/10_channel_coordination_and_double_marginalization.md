## Channel Coordination and Double Marginalization


### Overview

A **vertical channel** (supply chain) is a sequence of legally independent firms, such as a Tier-2 supplier, a Tier-1 supplier, an OEM, and a retailer, each of which makes decisions to maximize its own profit. When each firm adds its own margin and chooses its own actions, the combined outcome is generally worse than what a single owner of the whole chain would choose. The classic symptom is **double marginalization**: each independent tier adds a markup over its own cost, so the final price is too high and the quantity sold is too low. **Channel coordination** is the design of contracts, incentives, and governance rules that make decentralized decisions match the centralized optimum while leaving every firm at least as well off as before.

This topic matters for tiered structures because the distortion compounds. With more independent tiers, more of the possible profit is lost, and governance choices (who sets prices, who bears risk, what is verifiable) decide whether the loss can be recovered.

### Core Concepts

| Term | Definition |
| --- | --- |
| Vertical channel | A chain of firms in which each firm's output is the next firm's input |
| Integrated (centralized) benchmark | The outcome a single decision maker maximizing total chain profit would choose |
| Decentralized outcome | The equilibrium when each firm maximizes its own profit given the others' actions |
| Marginalization | A firm's markup above its marginal cost, chosen to maximize its own profit |
| Double marginalization | The compounding of markups by successive independent firms, causing price above and quantity below the integrated optimum |
| Channel efficiency | $\eta=\pi^{D}/\pi^{I}$, the ratio of decentralized chain profit to integrated chain profit |
| Coordinating contract | A contract under which the integrated-optimal actions form a Nash equilibrium of the decentralized game |
| Perfect coordination | A coordinating contract that also permits an arbitrary split of chain profit between the parties |
| Participation constraint | Each party must earn at least its alternative (for example, its wholesale-price profit) to accept the contract |
| Pareto improvement | A change that makes at least one party better off and no party worse off |

**Key Points**

- Coordination is about aligning *marginal incentives*. The goal is that each firm's marginal gain from an action equals a fixed fraction of the chain's marginal gain.
- A contract that coordinates is useful only if it is also acceptable. The surplus created must be divisible so that every party gains, which is why the profit split is a bargaining and governance question.

### Double Marginalization

#### Origin and Intuition

Cournot (1838) analyzed complementary monopolists whose independent pricing raises the joint price above the joint-profit-maximizing level. Spengler (1950) applied the idea to successive monopolies in a vertical channel. The intuition is straightforward. The retailer treats the wholesale price $w$ as its marginal cost, which is higher than the true marginal cost $c$ of production. It therefore stops selling earlier than the chain as a whole would want. The supplier's markup is a pure transfer inside the chain, but the retailer's reaction to it destroys real value.

#### Deterministic Linear Demand Model

Assume customer demand $D(p)=a-bp$ with $a,b>0$, a single supplier with constant unit cost $c$, and a single retailer with no other cost. Define the choke price $A=a/b$ (the price at which demand falls to zero). The supplier moves first by announcing a linear wholesale price $w$, and then the retailer sets the retail price $p$ (a Stackelberg sequence).

**Integrated benchmark.** A single owner maximizes $(p-c)(a-bp)$:

$$p^I=\frac{a+bc}{2b},\qquad Q^I=\frac{a-bc}{2},\qquad \pi_I=\frac{(a-bc)^2}{4b}$$

**Decentralized outcome.** Given $w$, the retailer maximizes $(p-w)(a-bp)$, which gives:

$$p(w)=\frac{a+bw}{2b},\qquad Q(w)=\frac{a-bw}{2}$$

Anticipating this response, the supplier maximizes $(w-c)\,\frac{a-bw}{2}$:

$$w^*=\frac{a+bc}{2b},\qquad Q^D=\frac{a-bc}{4},\qquad p^D=\frac{3a+bc}{4b}$$

The profits are:

$$\pi_S=\frac{(a-bc)^2}{8b},\qquad \pi_R=\frac{(a-bc)^2}{16b},\qquad \pi_S+\pi_R=\frac{3}{4}\,\pi_I$$

So the decentralized chain sells half the integrated quantity at a higher price and earns 75% of integrated profit. Consumers are also worse off, because the price is higher and the quantity lower. Double marginalization is therefore not a pure transfer between firms but a loss for the whole system.

**Example**

Let $D(p)=1000-10p$ and $c=20$ (so $a=1000$, $b=10$, $A=100$).

| Outcome | Wholesale price | Retail price | Quantity | Supplier profit | Retailer profit | Chain profit |
| --- | --- | --- | --- | --- | --- | --- |
| Integrated | n/a | 60 | 400 | n/a | n/a | 16,000 |
| Decentralized | $w^*=60$ | 80 | 200 | 8,000 | 4,000 | 12,000 |

All amounts are in USD. The supplier sets $w^*=\$60$, which is three times its cost. The retailer then adds a further $20 margin on top.

#### Elasticity (Lerner) Form

For a firm with marginal cost $m$ facing demand with price elasticity $\varepsilon$, profit maximization gives the Lerner condition:

$$\frac{p-m}{p}=\frac{1}{\varepsilon}$$

For constant-elasticity demand $D(p)=kp^{-\varepsilon}$ with $\varepsilon>1$, the profit-maximizing price is $p=\frac{\varepsilon}{\varepsilon-1}\,m$. The integrated price is $\frac{\varepsilon}{\varepsilon-1}c$. With $n$ independent tiers in series, the retailer faces the factor $\frac{\varepsilon}{\varepsilon-1}$ at every tier, so the markups multiply:

$$p_n=\left(\frac{\varepsilon}{\varepsilon-1}\right)^{n}c$$

For $\varepsilon=3$, the markup factor is 1.5, giving a final price of $1.5c$ for one tier, $2.25c$ for two, and $3.375c$ for three. This multiplicative structure is the reason deep tiered chains are prone to severe price inflation unless a governance mechanism intervenes.

#### Compounding across n Tiers (Linear Demand)

For $n$ independent firms in series under linear demand with sequential, linear wholesale pricing, each firm prices at the midpoint between the choke price $A$ and its own cost. The gap between $A$ and the consumer price halves with every added tier:

$$Q_n=\frac{a-bc}{2^n},\qquad p_n=A-\frac{A-c}{2^n},\qquad \eta_n=2^{\,2-n}\left(1-2^{-n}\right)$$

Here $n=1$ is the integrated chain. Using the same numbers ($a=1000$, $b=10$, $c=20$):

| Independent firms $n$ | Consumer price | Quantity | Chain profit | Efficiency $\eta_n$ | Profit by firm (upstream to retailer) |
| --- | --- | --- | --- | --- | --- |
| 1 (integrated) | 60 | 400 | 16,000 | 100% | 16,000 |
| 2 | 80 | 200 | 12,000 | 75.0% | 8,000 / 4,000 |
| 3 | 90 | 100 | 7,000 | 43.75% | 4,000 / 2,000 / 1,000 |
| 4 | 95 | 50 | 3,750 | 23.4% | 2,000 / 1,000 / 500 / 250 |

This is a stylized result. It assumes a single firm at each tier, linear demand, linear wholesale prices, full information, and sequential monopoly pricing. Actual losses vary with demand shape, tier competition, and contract form, but the direction (more independent tiers means a larger loss) is robust in this class of models.

#### Stochastic Demand: the Newsvendor Version

The **Newsvendor Model** describes a buyer who must choose an order quantity $q$ before random demand $D$ with CDF $F$ is realized. Let $p$ be the retail price, $v$ the salvage value of unsold units, and $S(q)=E[\min(q,D)]$ the expected sales. The integrated and decentralized optimal quantities satisfy:

$$F(q^I)=\frac{p-c}{p-v},\qquad F(q^W)=\frac{p-w}{p-v}$$

Since $w>c$, the retailer's critical ratio is lower, so $q^W<q^I$. Here the distortion appears as under-ordering: the retailer bears the full cost of leftover units and captures only part of the margin on each sale. The supplier chooses $w$ to maximize $(w-c)\,q(w)$, where $q(w)=F^{-1}\!\left(\frac{p-w}{p-v}\right)$ (see Lariviere and Porteus, 2001).

**Example**

Let $D\sim\text{Uniform}[0,200]$, $p=50$, $c=10$, $v=0$. For this distribution, $S(q)=q-\frac{q^2}{400}$ and $q=200\times\text{critical ratio}$.

1. **Integrated:** the critical ratio is $\frac{50-10}{50}=0.8$, so $q^I=160$. Then $S(160)=96$ and $\pi_I=50(96)-10(160)=3{,}200$.
2. **Supplier's best linear price:** the supplier maximizes $(w-10)\cdot 4(50-w)$, which gives $w^*=30$ (the midpoint of $c$ and $p$ for this distribution).
3. **Retailer's response:** the critical ratio is $\frac{50-30}{50}=0.4$, so $q^W=80$ and $S(80)=64$.
4. **Profits:** retailer $=50(64)-30(80)=800$, supplier $=(30-10)(80)=1{,}600$, and chain $=2{,}400$.
5. **Efficiency:** $2{,}400/3{,}200=75\%$.

The 75% figure is specific to this uniform-demand, $v=0$ case. Efficiency depends on the demand distribution and on the cost-to-price ratio.

### Channel Coordination

#### Definition and Criteria

A contract **coordinates** the channel (Cachon, 2003) if the set of integrated-optimal actions is a Nash equilibrium of the decentralized game, so that no party gains by deviating unilaterally. For adoption in practice, a contract should also:

1. **Allow flexible profit division**, so that bargaining power can be reflected without destroying coordination.
2. **Satisfy participation constraints** for every party, meaning each does at least as well as under its best alternative (typically the wholesale price contract).
3. **Be administrable**, meaning the required quantities (revenue, returns, forecasts) can be measured and verified at acceptable cost.
4. **Be robust** to the information the parties hold privately and to the actions that cannot be contracted.

The feasible region for the share of chain profit going to the retailer, written $\phi$, is bounded by each party's baseline profit under the wholesale price contract ($\pi_R^W$, $\pi_S^W$):

$$\frac{\pi_R^W}{\pi_I^*}\;\le\;\phi\;\le\;1-\frac{\pi_S^W}{\pi_I^*}$$

This interval is non-empty whenever the wholesale contract is inefficient ($\pi_R^W+\pi_S^W<\pi_I^*$). Where $\phi$ falls inside it is a function of relative bargaining power, outside options, and negotiation conventions.

#### Decision Variables a Contract Must Align

| Decision | Typical owner | Distortion under a simple wholesale price |
| --- | --- | --- |
| Retail price | Retailer | Too high (marginalization) |
| Order quantity | Retailer | Too low (stochastic demand) |
| Sales effort and service | Retailer | Too low (retailer earns only $p-w$ per unit, not $p-c$) |
| Capacity and inventory buffer | Supplier | Too low or inflated, depending on who bears the risk |
| Forecast quality and sharing | Retailer | Strategically biased when reporting is costless |
| Quality and cost reduction | Supplier | Under-invested when benefits accrue downstream |

#### Mechanism Catalog

The following are well-studied coordination mechanisms. Each is summarized with its coordinating condition in the standard model, and exact conditions vary with the model assumptions.

| Mechanism | Parameters | Coordinating condition (standard model) | Primary target |
| --- | --- | --- | --- |
| Two-part tariff (franchise fee) | Wholesale price $w$, fixed fee $T$ | $w=c$; $T\in[\pi_S^W,\ \pi_I^*-\pi_R^W]$ | Price, quantity, and effort |
| Quantity discount | Payment schedule $T(q)$ | Declining average price that replicates a two-part tariff | Quantity (Jeuland and Shugan, 1983) |
| Buyback | Wholesale price $w_b$, buyback price $b$ | $w_b=c+(b-v)\frac{p-c}{p-v}$ | Order quantity |
| Revenue sharing | Wholesale price $w$, retailer share $\phi$ | $w=\phi c$ (revenue includes salvage proceeds) | Order quantity, and price in the price-setting newsvendor |
| Quantity flexibility | Down and up bands $\alpha,\beta$; premium | Calibrated bands and premium | Forecast credibility and capacity |
| Sales rebate | Rebate rate, target | Rebate on sales above a target | Retailer effort (Taylor, 2002) |
| Resale price maintenance | Mandated retail price | Retail price set to $p^I$ | Retail price (legal limits apply) |
| Vertical integration | Ownership | Single decision maker | All, at the cost of control and flexibility |

**Refreshers on mechanisms named above.** A **buyback contract** has the supplier repurchase unsold units at price $b$, shifting overstock risk upstream. A **revenue sharing contract** has the retailer pay a reduced wholesale price and remit a fraction $1-\phi$ of its revenue to the supplier. A **quantity flexibility contract** has the buyer commit to a baseline order $Q$ but adjust the final quantity within a band $[(1-\alpha)Q,\ (1+\beta)Q]$.

#### Two-Part Tariff (Franchise Fee)

The supplier sells at marginal cost, $w=c$, and charges a lump-sum fee $T$ for the right to buy. The retailer then faces the true marginal cost, so it chooses the integrated price and quantity and keeps $\pi_I^*-T$. The fee splits the profit.

**Example**

Using the deterministic example ($a=1000$, $b=10$, $c=20$): at $w=c=20$ the retailer chooses $p=60$, $Q=400$, with pre-fee profit 16,000. Under the wholesale baseline the supplier earned 8,000 and the retailer 4,000.

- Supplier participation requires $T\ge 8{,}000$.
- Retailer participation requires $16{,}000-T\ge 4{,}000$, so $T\le 12{,}000$.
- Any $T\in[8{,}000,\ 12{,}000]$ is a Pareto improvement. At $T=10{,}000$, each party earns 6,000 more than... in total each earns: supplier 10,000 and retailer 6,000, so the supplier gains 2,000 and the retailer gains 2,000 relative to baseline.

Stochastic example (uniform demand $[0,200]$, $p=50$, $c=10$): at $w=10$ the retailer orders $q=160$ and earns 3,200 before the fee. Participation requires $T\ge 1{,}600$ (supplier baseline) and $T\le 2{,}400$ (retailer keeps at least 800). At $T=2{,}000$, the retailer earns 1,200 and the supplier 2,000.

**Limitations of the two-part tariff.** The retailer bears all demand risk, since the supplier earns a fixed fee regardless of outcome. A risk-averse or capital-constrained retailer may refuse, or may be unable to pay a large up-front fee. Under stochastic demand, the fee must be paid even when realized sales are poor. The structure also strips the supplier of any incentive to share risk, which is why buyback and revenue sharing are often preferred in volatile-demand settings.

#### Buyback and Revenue Sharing as Risk-Sharing Alternatives

Both mechanisms lower the retailer's effective cost of overstock, restoring the integrated order quantity while leaving the supplier a share of profit. With $\phi=\frac{p-b}{p-v}$, a buyback and a revenue sharing contract produce identical quantities and profits in the standard newsvendor model.

At the coordinating wholesale prices, a retailer's net gain from one additional sold unit is $\phi(p-c)$. This is only the fraction $\phi$ of the chain's marginal gain from that unit, which explains why both mechanisms can dilute incentives for unobservable retailer effort.

#### What Each Mechanism Coordinates

The matrix below summarizes stylized results from the literature. Outcomes vary with the model, so treat entries as indicative.

| Mechanism | Retail price | Order quantity (stochastic demand) | Retailer effort | Demand risk borne by |
| --- | --- | --- | --- | --- |
| Wholesale price (single) | No | No | No | Retailer |
| Two-part tariff ($w=c$) | Yes | Yes | Yes | Retailer (entirely) |
| Buyback | Generally no | Yes | Diluted | Shared |
| Revenue sharing | Yes (standard price-setting newsvendor) | Yes | Diluted | Shared |
| Quantity flexibility | No | Partial | Not addressed | Split by bands |
| Sales rebate (with buyback) | Not addressed | Yes | Yes (by design) | Shared |

### Effort, Pricing, and Competition Extensions

- **Retailer effort.** Let the retailer's unobservable effort $e$ raise demand at cost $\eta(e)$. Under a wholesale price the retailer's marginal reward is proportional to $p-w$, below the chain's $p-c$, so effort is under-supplied. A two-part tariff with $w=c$ makes the retailer the residual claimant and fixes this. Buyback and revenue sharing give the retailer only a fraction $\phi$ of the chain's marginal reward, so supplementary instruments such as sales rebates are often added.
- **Retailer competition.** When several retailers compete, each retailer's order or price affects the others. Coordination results from single-retailer models do not transfer automatically, and contract parameters may need to be conditioned on the competitive structure.
- **Dynamic and multi-period settings.** With repeated interaction and inventory carry-over, one-period contract parameters can drift from optimal. Review clauses and re-estimation are standard remedies.

### Information Asymmetry and Bargaining Power

When one party holds private information (for example, the retailer's demand forecast, or the supplier's true cost), the party designing the contract faces a trade-off between efficiency and **information rent**. A common approach is to offer a *menu* of contracts so that each type of counterpart self-selects the option intended for it (screening). In such models, the supplier typically cannot both extract all surplus and achieve full coordination across all types, so some efficiency is traded for rent reduction. The magnitude depends on the model and the distribution of types.

**Profit division.** The coordinated chain creates a larger pie, $\Delta=\pi_I^*-(\pi_R^W+\pi_S^W)$. A symmetric Nash bargaining split gives each party half of $\Delta$ above its baseline. Asymmetric power moves the split toward the stronger party, and the contract's profit-division parameter ($T$, $b$, or $\phi$) is how the split is implemented.

**Behavioral considerations.** Experimental and analytical work on fairness (for example, Cui, Raju, and Zhang, 2007) shows that when parties care about fairness, a supplier who captures a very large share of surplus may find a "coordinating" contract rejected, so equitable splits can improve acceptance. [Inference: the degree of fairness concern varies across industries and relationships.]

### Governance Perspective for Tiered Structures

#### Governance Types and Coordination Tools

Gereffi, Humphrey, and Sturgeon (2005) classify value chain governance into five types according to the complexity of transactions, how codifiable the information is, and supplier capability. Each type favors different coordination instruments.

| Governance type | Typical relationship | Coordination tools in use | Double marginalization exposure |
| --- | --- | --- | --- |
| Market | Arm's-length, price-based, low switching costs | Spot and simple wholesale prices, standard terms | High, but offset by competition among suppliers |
| Modular | Turn-key suppliers, codified specifications | Volume contracts, price lists, quantity discounts | Moderate |
| Relational | Mutual dependence, tacit knowledge, reputation | Long-term agreements, revenue sharing, joint planning | Lower, as trust and repeated play replace some formal terms |
| Captive | Dominant buyer, dependent suppliers | Buyer-set prices, directed sourcing, mandated terms | Low for the dominant firm, but transfers risk to captive tiers |
| Hierarchy | Vertical integration | Internal transfer prices and budgets | Eliminated between merged units, but internal transfer pricing can reintroduce distortion |

#### Cascading Contracts across Tiers

A coordinating contract at one interface does not fix the next. Suppose a retailer (index 0), a Tier-1 supplier (index 1), and a Tier-2 supplier (index 2) split chain revenue $R$ in shares $\phi_0+\phi_1+\phi_2=1$, and Tier-2 has unit cost $c$. The channel profit is $R-cq$, where $R$ includes salvage proceeds. Each firm earns exactly its share of channel profit if:

- The retailer pays Tier-1 a wholesale price $w_1=\phi_0\,c$ per unit and remits $1-\phi_0$ of revenue.
- Tier-1 pays Tier-2 a wholesale price $w_2=(\phi_0+\phi_1)\,c$ per unit and remits $\phi_2$ of total revenue.

Check for Tier-1: its profit is $\phi_1R+(w_1-w_2)q=\phi_1R-\phi_1cq=\phi_1(R-cq)$. For Tier-2: $\phi_2R+(w_2-c)q=\phi_2(R-cq)$. The retailer earns $\phi_0(R-cq)$, so it orders the integrated quantity. This is a derivation within the single-period newsvendor model with symmetric information.

**Practical implications:**

- **Back-to-back alignment.** A Tier-1 supplier that offers buybacks or flexibility to the OEM needs matching protection from Tier-2, otherwise it absorbs the mismatch and may be unable to honor its promises.
- **Visibility.** Cascaded revenue sharing needs revenue and demand data to pass upstream through each tier. Lower tiers often lack this visibility.
- **Focal firm and directed sourcing.** An OEM often negotiates component prices directly with Tier-2 suppliers and requires Tier-1 to buy at those prices (directed buy or nominated sourcing). This removes one layer of independent markup but concentrates power and responsibility in the focal firm. The outcome depends on the contract terms and the Tier-1 handling fee.
- **Transfer pricing and tax.** Coordinated revenue sharing may set wholesale prices below cost, which can attract scrutiny under transfer-pricing and cost-based accounting rules. Finance and tax teams should review the structure.

#### Relational Governance

Formal contracts specify only verifiable terms. In repeated interactions, patient partners can sustain *relational contracts* in which reputation and the threat of terminating the relationship enforce cooperative behavior that no court could enforce [model-dependent: this requires a sufficiently high discount factor and observable outcomes]. Relational governance is especially important where effort, forecast honesty, and information sharing cannot be written into verifiable clauses.

#### Legal and Regulatory Considerations

Behavior and outcomes vary by jurisdiction, and legal counsel should review contract structures.

- **Resale price maintenance.** Minimum resale price maintenance has been assessed under a rule of reason in US federal law since *Leegin Creative Leather Products v. PSKS* (2007), while the EU generally treats resale price maintenance as a restriction requiring careful assessment under its vertical rules.
- **Information exchange.** Sharing sales, price, or cost data across tiers can raise competition concerns, especially where horizontal competitors share a common upstream or downstream partner.
- **Revenue recognition.** Rights of return, variable consideration, and revenue sharing affect accounting under frameworks such as IFRS 15 and ASC 606.

### Implementation Roadmap

1. **Map the chain and decision rights.** Identify each tier, who sets price, quantity, and effort, and where information is private.
2. **Estimate parameters.** Fit demand (distribution or curve), costs, salvage values, and baseline profit under current terms.
3. **Compute the benchmarks.** Calculate the integrated optimum, the decentralized equilibrium, and the efficiency gap $\Delta$.
4. **Select the instrument.** Match the dominant distortion (price, quantity, effort, forecast) to a mechanism using the decision flow below.
5. **Set parameters inside the feasible region.** Place $T$, $b$, or $\phi$ within the participation bounds according to bargaining power.
6. **Define verification.** Specify audit rights, data feeds, return authorization, and the exact definitions (for example, what counts as revenue).
7. **Pilot and monitor.** Track realized efficiency, forecast accuracy, return rates, fill rates, and margin by tier.
8. **Set renegotiation triggers.** Reopen terms when cost, demand volatility, or competitive conditions move materially.

### Python Implementation

```python
import numpy as np

# ---- Part 1: deterministic linear demand D(p) = a - b*p, n independent tiers ----
def sequential_chain(n, a=1000.0, b=10.0, c=20.0):
    A = a / b                         # choke price
    prices, cost = [], c
    for _ in range(n):
        price = (A + cost) / 2        # each tier prices at the midpoint of A and its own cost
        prices.append(price)
        cost = price
    q = a - b * prices[-1]
    margins = [prices[0] - c] + [prices[k] - prices[k - 1] for k in range(1, n)]
    profits = [m * q for m in margins]
    return prices[-1], q, profits

integrated_profit = sum(sequential_chain(1)[2])
for n in range(1, 5):
    p_cons, q, profits = sequential_chain(n)
    total = sum(profits)
    print(f"tiers={n}: price={p_cons:.1f}, qty={q:.1f}, chain={total:.1f}, "
          f"efficiency={100 * total / integrated_profit:.1f}%, "
          f"tier profits={[round(x, 1) for x in profits]}")

# ---- Part 2: newsvendor, D ~ Uniform[0, D_HI] ----
D_HI, P, C, V = 200.0, 50.0, 10.0, 0.0
S = lambda q: q - q ** 2 / (2 * D_HI)               # expected sales E[min(q, D)]
q_of_cr = lambda cr: cr * D_HI                       # inverse CDF of the uniform distribution

def retailer_q(w):
    return q_of_cr((P - w) / (P - V))

def retailer_profit(w, q):
    return (P - V) * S(q) - (w - V) * q

def supplier_profit(w, q):
    return (w - C) * q

# Integrated benchmark
q_I = q_of_cr((P - C) / (P - V))
pi_I = (P - V) * S(q_I) - (C - V) * q_I
print(f"\nintegrated: q={q_I:.1f}, channel profit={pi_I:.1f}")

# Supplier's best linear wholesale price (grid search)
ws = np.linspace(C, P, 4001)
w_star = ws[int(np.argmax([supplier_profit(w, retailer_q(w)) for w in ws]))]
q_w = retailer_q(w_star)
r, s = retailer_profit(w_star, q_w), supplier_profit(w_star, q_w)
print(f"wholesale w*={w_star:.2f}: q={q_w:.1f}, retailer={r:.1f}, supplier={s:.1f}, "
      f"channel={r + s:.1f}, efficiency={100 * (r + s) / pi_I:.1f}%")

# Two-part tariff: w = c, fixed fee T
T = 2000.0
q_t = retailer_q(C)
r_t = retailer_profit(C, q_t) - T
s_t = T
print(f"two-part tariff (w={C:.0f}, T={T:.0f}): q={q_t:.1f}, retailer={r_t:.1f}, "
      f"supplier={s_t:.1f}, channel={r_t + s_t:.1f}")
print(f"feasible fee range: [{s:.1f}, {pi_I - r:.1f}]")
```

**Output**

Values may differ slightly in the last decimal place because of floating-point arithmetic.

```text
tiers=1: price=60.0, qty=400.0, chain=16000.0, efficiency=100.0%, tier profits=[16000.0]
tiers=2: price=80.0, qty=200.0, chain=12000.0, efficiency=75.0%, tier profits=[8000.0, 4000.0]
tiers=3: price=90.0, qty=100.0, chain=7000.0, efficiency=43.8%, tier profits=[4000.0, 2000.0, 1000.0]
tiers=4: price=95.0, qty=50.0, chain=3750.0, efficiency=23.4%, tier profits=[2000.0, 1000.0, 500.0, 250.0]

integrated: q=160.0, channel profit=3200.0
wholesale w*=30.00: q=80.0, retailer=800.0, supplier=1600.0, channel=2400.0, efficiency=75.0%
two-part tariff (w=10, T=2000): q=160.0, retailer=1200.0, supplier=2000.0, channel=3200.0
feasible fee range: [1600.0, 2400.0]
```

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="780" height="430" role="img" aria-labelledby="dm-title">
<title id="dm-title">Double Marginalization under Linear Demand (svg_diagram)</title>
<rect width="780" height="430" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Double Marginalization: Linear Demand Example (svg_diagram)</text>
<polygon points="200,160 200,280 320,280" fill="#fecaca" fill-opacity="0.8" stroke="#b91c1c" stroke-width="1" />
<line x1="80" y1="340" x2="700" y2="340" stroke="#111827" stroke-width="2" />
<line x1="80" y1="40" x2="80" y2="340" stroke="#111827" stroke-width="2" />
<line x1="80" y1="40" x2="680" y2="340" stroke="#2563eb" stroke-width="2.5" />
<line x1="80" y1="40" x2="380" y2="340" stroke="#059669" stroke-width="2.5" />
<line x1="80" y1="40" x2="230" y2="340" stroke="#7c3aed" stroke-width="2.5" />
<line x1="80" y1="280" x2="700" y2="280" stroke="#6b7280" stroke-width="2" />
<line x1="80" y1="160" x2="200" y2="160" stroke="#dc2626" stroke-width="2" stroke-dasharray="6,4" />
<line x1="200" y1="100" x2="200" y2="340" stroke="#6b7280" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="320" y1="160" x2="320" y2="340" stroke="#6b7280" stroke-width="1.5" stroke-dasharray="4,4" />
<circle cx="320" cy="160" r="5" fill="#111827" />
<circle cx="200" cy="100" r="5" fill="#111827" />
<circle cx="200" cy="160" r="4" fill="#dc2626" />
<text x="335" y="150" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Integrated: Q=400, p=60</text>
<text x="210" y="92" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Decentralized: Q=200, p=80</text>
<text x="352" y="304" font-family="Arial, sans-serif" font-size="12" fill="#b91c1c">Shaded: lost chain profit = 4,000</text>
<text x="70" y="44" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111827">100</text>
<text x="70" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111827">80</text>
<text x="70" y="164" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111827">60</text>
<text x="70" y="284" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111827">20</text>
<text x="70" y="344" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111827">0</text>
<text x="80" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">0</text>
<text x="200" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">200</text>
<text x="320" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">400</text>
<text x="680" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">1000</text>
<text x="390" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Quantity Q (units)</text>
<text x="28" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827" transform="rotate(-90 28 190)">Price p (USD)</text>
<line x1="520" y1="52" x2="550" y2="52" stroke="#2563eb" stroke-width="2.5" />
<text x="558" y="56" font-family="Arial, sans-serif" font-size="11" fill="#111827">Demand D(p)</text>
<line x1="520" y1="72" x2="550" y2="72" stroke="#059669" stroke-width="2.5" />
<text x="558" y="76" font-family="Arial, sans-serif" font-size="11" fill="#111827">Retailer marginal revenue</text>
<line x1="520" y1="92" x2="550" y2="92" stroke="#7c3aed" stroke-width="2.5" />
<text x="558" y="96" font-family="Arial, sans-serif" font-size="11" fill="#111827">Supplier marginal revenue (derived)</text>
<line x1="520" y1="112" x2="550" y2="112" stroke="#6b7280" stroke-width="2" />
<text x="558" y="116" font-family="Arial, sans-serif" font-size="11" fill="#111827">Marginal cost c = 20</text>
<line x1="520" y1="132" x2="550" y2="132" stroke="#dc2626" stroke-width="2" stroke-dasharray="6,4" />
<text x="558" y="136" font-family="Arial, sans-serif" font-size="11" fill="#111827">Wholesale price w = 60</text>
<text x="390" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Integrated chain profit 16,000 versus decentralized chain profit 12,000 (75%)</text>
</svg>

#### Markup Compounding across Tiers

```mermaid
flowchart LR
    T2["Tier-2 supplier with unit cost c"] -- "sells at w2, above c" --> T1["Tier-1 supplier"]
    T1 -- "sells at w1, above w2" --> OEM["OEM or retailer"]
    OEM -- "sells at p, above w1" --> CUST["End customer"]
    T2 -.-> M2["Margin m2"]
    T1 -.-> M1["Margin m1"]
    OEM -.-> M0["Margin m0"]
    M2 --> R["Each independent margin raises the final price and cuts the quantity sold"]
    M1 --> R
    M0 --> R
```

#### Coordination Mechanism Selection

```mermaid
flowchart TD
    A["Identify the distorted decision"] --> B{"Is demand deterministic?"}
    B -- "Yes" --> C{"Can the retailer bear a fixed-fee risk?"}
    C -- "Yes" --> D["Two-part tariff with w equal to c"]
    C -- "No" --> E["Quantity discount schedule"]
    B -- "No, demand is stochastic" --> F{"Is overstock the main risk?"}
    F -- "Yes" --> G{"Can sales revenue be verified?"}
    G -- "Yes" --> H["Revenue sharing"]
    G -- "No" --> I["Buyback with return controls"]
    F -- "No, forecast or capacity risk" --> J["Quantity flexibility or option contract"]
    D --> K{"Does unobservable retailer effort matter?"}
    E --> K
    H --> K
    I --> K
    J --> K
    K -- "Yes" --> L["Add a sales rebate or retailer incentive"]
    K -- "No" --> M["Set the profit-split parameter inside the feasible region"]
    L --> M
    M --> N["Define audit, verification, and renegotiation triggers"]
```

### Risks and Limitations

- **Model assumptions.** Standard results assume risk-neutral parties, symmetric information, a single period, exogenous demand distributions, and a single supplier and retailer. Risk aversion, asymmetric information, retailer competition, and multi-period dynamics can change both the coordinating parameters and whether coordination is achievable.
- **Risk allocation.** The two-part tariff leaves all demand risk with the retailer. Contracts that share risk shift part of it to the supplier, creating credit and capacity exposure that must be backed by balance-sheet strength.
- **Verification and gaming.** Revenue sharing invites under-reporting, buybacks invite returns fraud and channel stuffing, and flexibility contracts invite forecast manipulation near band edges. Audit rights and data transparency carry costs.
- **Effort dilution.** Risk-sharing contracts reduce the retailer's marginal reward for unobservable effort, so they may need supplements.
- **Cascade fragility.** A coordinated interface sitting on an uncoordinated one can push risk onto the middle tier, which may not be able to honor its commitments.
- **Bargaining and fairness.** Contracts that coordinate in theory can fail if the surplus split is perceived as unfair, or if relative power changes.
- **Legal and accounting.** Resale price terms, information sharing, below-cost wholesale prices, and returns accounting may be restricted or reviewed depending on jurisdiction.
- **Estimation error.** Coordinating parameters computed from misestimated demand or cost distributions can leave the contract far from optimal, so sensitivity testing is advisable.

**Key Points**

- Independent tiers each add a markup, so price rises and quantity falls. For linear demand with sequential pricing, two independent firms earn 75% of integrated profit, and efficiency falls further with each added tier.
- Under stochastic demand, double marginalization shows up as retailer under-ordering, because the wholesale price exceeds marginal cost.
- A contract coordinates when integrated-optimal actions form a Nash equilibrium; it is adoptable when every party's participation constraint holds and profit can be divided flexibly.
- A two-part tariff with $w=c$ coordinates price, quantity, and effort in the standard model but loads all demand risk onto the retailer.
- Buyback and revenue sharing coordinate order quantity by sharing overstock risk, and they are outcome-equivalent when $\phi=\frac{p-b}{p-v}$, but they dilute effort incentives.
- In tiered structures, contracts must be cascaded and aligned back-to-back, and governance type (market, modular, relational, captive, hierarchy) determines which tools are practical.

**Next Steps**

- Fit real demand and cost data to compute each interface's integrated benchmark and efficiency gap.
- Test the sensitivity of coordinating parameters to demand misestimation and risk aversion.
- Draft governance clauses covering verification, audit rights, renegotiation triggers, and dispute resolution.
- Extend the analysis to competing retailers and to multi-period inventory settings.

**Related Topics**

- Newsvendor model and critical fractile analysis
- Wholesale price, two-part tariff, and quantity discount contracts
- Buyback, revenue sharing, and quantity flexibility contracts
- Sales rebate and channel rebate contracts
- Option contracts and capacity reservation agreements
- Vertical integration and make-or-buy decisions
- Transaction cost economics and hold-up problems
- Global value chain governance typologies
- Directed buy and nominated sourcing in tiered supply
- Information asymmetry and screening contracts
- Relational contracts and repeated-game enforcement
- Resale price maintenance and vertical restraints
- Bullwhip effect and order inflation
- Nash bargaining and surplus division in supply contracts