## Game Theory for Supply Chain Interactions


### Overview

**Game theory** is the mathematical study of strategic interaction: situations where each decision-maker's best action depends on what the others do. Supply chains are strategic by construction. Independent firms, each maximizing its own profit, set prices, quantities, capacity, inventory, effort, and information-sharing policies that affect one another's outcomes.

Game theory contributes three things to supply chain architecture:

1. **Prediction**: what each firm will do when decisions are decentralized.
2. **Diagnosis**: why decentralized outcomes are often inefficient relative to what a single integrated owner could achieve.
3. **Design**: which contracts, governance rules, and information structures change incentives so that self-interested behavior produces better system outcomes (mechanism design).

For **tiered structures**, a *tier* is a firm's position relative to a focal firm. Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1 suppliers, and so on upstream. Game theory treats each adjacent pair of tiers as a **vertical game** (buyer and seller). Firms at the same tier form a **horizontal game** (rivals competing for the same buyer or customers). Chains of tiers produce **sequential, nested games** in which inefficiencies can compound.

**Key Points**

- A supply chain with independent owners is a game. Its equilibrium is generally not the system optimum.
- The standard efficiency benchmark is the **integrated (centralized) solution**, the outcome if one decision-maker controlled all tiers.
- Vertical games explain contract design, double marginalization, and hold-up. Horizontal games explain competition, capacity races, and consolidation.
- Cooperative game theory addresses how to share the gains from collaboration. Non-cooperative theory addresses what happens when firms act on their own.

### Foundations

#### Components of a Game

| Component | Meaning | Supply chain example |
| --- | --- | --- |
| Players | Decision-making agents | Tier-2 supplier, Tier-1 supplier, manufacturer, retailer |
| Strategies | Complete plans of action | Wholesale price, order quantity, investment level, audit policy |
| Payoffs | Utility or profit per outcome | Firm profit, expected profit net of risk, service level |
| Information | Who knows what, and when | Private cost, private demand forecast, unobservable effort |
| Timing | Order of moves | Supplier posts price, then buyer orders |
| Rules / commitment | Binding or non-binding agreements | Contract terms, penalties, capacity reservations |

#### Representations

- **Normal (strategic) form**: a payoff matrix or function over strategy profiles, used for simultaneous-move games.
- **Extensive form**: a game tree showing moves, information sets, and payoffs, used for sequential games.
- **Characteristic function form**: a value $v(S)$ for every coalition $S$ of players, used for cooperative games.

#### Core Solution Concepts

| Concept | Definition | Typical supply chain use |
| --- | --- | --- |
| Dominant strategy | A strategy that is best regardless of rivals' choices | Order inflation under shortage |
| Nash equilibrium (Nash, 1950) | No player gains by deviating unilaterally | Simultaneous quantity or capacity choice between rivals |
| Stackelberg equilibrium (von Stackelberg, 1934) | Leader commits first, follower best-responds, leader anticipates | Supplier posts a wholesale price, then the buyer orders |
| Subgame-perfect equilibrium (Selten) | Nash equilibrium in every subgame, found by backward induction | Hold-up and investment timing |
| Bayesian Nash equilibrium (Harsanyi) | Best responses given beliefs about private types | Unknown supplier cost or buyer demand |
| Pareto efficiency | No outcome improves one player without hurting another | Evaluating contracts |
| Nash bargaining solution | Maximizes the product of gains over disagreement payoffs | Splitting surplus after coordination |
| Shapley value / core | Cooperative allocation rules | Cost or savings sharing in alliances |

#### Efficiency Measure

The efficiency of a decentralized outcome is often reported as a ratio, sometimes called the inverse of the **price of anarchy**:

$$\text{Efficiency}=\frac{\Pi^{dec}}{\Pi^{int}}\in[0,1]$$

where $\Pi^{dec}$ is total supply chain profit in the decentralized equilibrium and $\Pi^{int}$ is the integrated optimum. A contract is said to **coordinate** the chain if the integrated action is a Nash equilibrium of the decentralized game, so Efficiency $=1$.

### Taxonomy of Supply Chain Games

| Dimension | Options | Supply chain interpretation |
| --- | --- | --- |
| Cooperation | Non-cooperative vs cooperative | Independent contracting vs forming alliances or pools |
| Timing | Simultaneous vs sequential | Parallel orders vs leader-follower pricing |
| Horizon | One-shot vs repeated | Spot purchase vs long-term relationship |
| Information | Complete vs incomplete | Common knowledge of costs vs private cost or demand data |
| Direction | Vertical vs horizontal | Buyer-seller across tiers vs rivals within a tier |
| Power | Leader-follower vs symmetric bargaining | Dominant OEM vs balanced partners |
| Rationality | Fully rational vs boundedly rational | Textbook model vs behavioral deviations |

#### Where Each Game Appears in a Tiered Structure

| Structural location | Game type | Central question |
| --- | --- | --- |
| Tier-$n$ ↔ Tier-$(n-1)$ pair | Vertical Stackelberg or bargaining | Who sets price, and how large is the efficiency loss? |
| Several suppliers at one tier | Horizontal Cournot / Bertrand / auction | How does competition shape price and capacity? |
| Several buyers sharing one supplier | Allocation / rationing game | How do buyers react to shortage? |
| Focal firm, Tier-1, Tier-2 triad | Delegation vs direct control | Should the focal firm contract with Tier-2 directly? |
| Buyer and supplier with specific assets | Hold-up / investment game | Who invests, and how is investment protected? |
| Buyer monitoring sub-tier compliance | Inspection game (mixed strategies) | How often to audit, how much cheating to expect? |
| Alliance of firms at one tier | Cooperative game | How to split pooling or consolidation gains? |

### Vertical Games: Pricing and Double Marginalization

#### The Model

A supplier sells to a retailer, who sells to consumers. The retailer faces linear demand $p=a-q$ with $a>0$, where $p$ is the retail price and $q$ is the quantity. The supplier's unit cost is $c$ with $0\le c<a$, and the retailer has no other cost.

**Integrated benchmark.** One owner chooses $q$ to maximize $(a-q-c)q$:

$$q^I=\frac{a-c}{2},\qquad p^I=\frac{a+c}{2},\qquad \Pi^I=\frac{(a-c)^2}{4}$$

**Decentralized Stackelberg game.** The supplier leads by posting a wholesale price $w$. The retailer follows by choosing $q$. Solve by backward induction.

*Retailer's best response* maximizes $(a-q-w)q$:

$$q(w)=\frac{a-w}{2}$$

*Supplier's problem*, anticipating $q(w)$, maximizes $(w-c)\dfrac{a-w}{2}$:

$$w^*=\frac{a+c}{2}$$

Substituting back:

$$q^*=\frac{a-c}{4},\qquad p^*=\frac{3a+c}{4},\qquad \Pi_S=\frac{(a-c)^2}{8},\qquad \Pi_R=\frac{(a-c)^2}{16}$$



$$\text{Efficiency}=\frac{\Pi_S+\Pi_R}{\Pi^I}=\frac{3(a-c)^2/16}{(a-c)^2/4}=\frac{3}{4}$$

**Double marginalization** (Spengler, 1950) is the efficiency loss that arises because each independent firm adds its own markup. The retailer sees $w^*>c$ as its marginal cost, so it orders less and charges more than the integrated owner would, and this lowers total profit.

**Example**

Let $a=100$ and $c=20$.

| Quantity | Integrated | Decentralized |
| --- | --- | --- |
| Wholesale price | n/a | 60 |
| Quantity | 40 | 20 |
| Retail price | 60 | 80 |
| Supplier profit | n/a | 800 |
| Retailer profit | n/a | 400 |
| Total profit | 1600 | 1200 |
| Efficiency | 100% | 75% |

#### Compounding Across Tiers

When the chain has $n$ independent stages, each upstream firm sets a price in turn. Writing $w_{n+1}=c$ for the most upstream firm's cost, backward induction gives $w_k=(a+w_{k+1})/2$, and the quantity and efficiency become:

$$q^*=\frac{a-c}{2^n},\qquad \text{Efficiency}_n=\frac{2^n-1}{4^{\,n-1}}$$

| Independent stages $n$ | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Efficiency | 1.000 | 0.750 | 0.4375 | 0.2344 |

The numbers follow from the linear-demand model with a strictly sequential upstream-first price-setting order. They show the structural point that **each additional independent tier adds a markup and lowers efficiency**, which is the game-theoretic argument for supplier-base consolidation, vertical integration, or multi-tier contracts. Real chains vary because demand is rarely linear and firms rarely hold full pricing power.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img">
<title>Three-Tier Stackelberg Price Chain (svg_diagram)</title>
<rect x="0" y="0" width="760" height="270" rx="10" fill="#f8f9fb" stroke="#d0d5dd" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Three-Tier Stackelberg Price Chain (svg_diagram)</text>
<rect x="30" y="80" width="130" height="70" rx="8" fill="#dcfce7" stroke="#16a34a" stroke-width="2" />
<text x="95" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Tier-2 supplier</text>
<text x="95" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">unit cost c = 20</text>
<rect x="215" y="80" width="130" height="70" rx="8" fill="#fef9c3" stroke="#ca8a04" stroke-width="2" />
<text x="280" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Tier-1 manufacturer</text>
<text x="280" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">pays w2 = 60</text>
<rect x="400" y="80" width="130" height="70" rx="8" fill="#fed7aa" stroke="#ea580c" stroke-width="2" />
<text x="465" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Retailer</text>
<text x="465" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">pays w1 = 80</text>
<rect x="585" y="80" width="130" height="70" rx="8" fill="#e0e7ff" stroke="#4f46e5" stroke-width="2" />
<text x="650" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Consumers</text>
<text x="650" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">pay p = 90, buy q = 10</text>
<line x1="160" y1="115" x2="213" y2="115" stroke="#475467" stroke-width="2" marker-end="url(#gtarr)" />
<line x1="345" y1="115" x2="398" y2="115" stroke="#475467" stroke-width="2" marker-end="url(#gtarr)" />
<line x1="530" y1="115" x2="583" y2="115" stroke="#475467" stroke-width="2" marker-end="url(#gtarr)" />
<text x="187" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">w2 = 60</text>
<text x="372" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">w1 = 80</text>
<text x="557" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">p = 90</text>
<text x="95" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Profit 400</text>
<text x="280" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Profit 200</text>
<text x="465" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Profit 100</text>
<text x="380" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">Total profit 700 versus integrated 1600 (efficiency 43.75%). Demand p = 100 - q. Moves flow upstream to downstream.</text>
</svg>

**Example**

```python
def chain(n, a=100.0, c=20.0):
    """n independent stages; upstream firms post prices in sequence,
    the last stage is the retailer facing p = a - q."""
    cost = c
    costs, prices = [], []
    for _ in range(n - 1):
        costs.append(cost)          # marginal cost of this stage
        cost = (a + cost) / 2       # price this stage posts
        prices.append(cost)
    q = (a - cost) / 2              # retailer's best response
    p = a - q
    costs.append(cost)
    prices.append(p)
    profits = [(pr - co) * q for pr, co in zip(prices, costs)]
    return q, p, profits

integrated = (100.0 - 20.0) ** 2 / 4   # 1600
for n in (1, 2, 3, 4):
    q, p, pi = chain(n)
    print(n, q, p, [round(x, 1) for x in pi], round(sum(pi) / integrated, 4))
```

**Output**

```text
1 40.0 60.0 [1600.0] 1.0
2 20.0 80.0 [800.0, 400.0] 0.75
3 10.0 90.0 [400.0, 200.0, 100.0] 0.4375
4 5.0 95.0 [200.0, 100.0, 50.0, 25.0] 0.2344
```

Results hold for the stated model. Behavior under other demand curves, cost structures, or power distributions will differ.

#### Buyer-Led Variants

The Stackelberg leader need not be the supplier. When a dominant buyer posts a purchase price and the supplier chooses quantity (a monopsony or buyer-power setting), the same structural inefficiency appears with the markdown (buyer margin) replacing the markup. The surplus shifts toward the leader, but total profit still falls below the integrated level. The distribution of power affects who captures the surplus, not whether decentralization loses some of it.

**Key Points**

- Decentralized pricing under a simple wholesale price contract typically leaves money on the table for both firms in the pair.
- Efficiency losses compound with the number of independent tiers that each add a margin.
- The efficiency gap is the pool of value that contracts, integration, or information sharing can try to recover.

### Coordination Contracts

A **coordinating contract** aligns each party's incentives with the system objective. Coordination (Efficiency $=1$) is separate from **surplus allocation** (who gets how much), which is a bargaining question.

| Contract | Mechanism | Coordinates? | Principal caveat |
| --- | --- | --- | --- |
| Wholesale price | Per-unit price $w$ | Only if $w=c$, which leaves the supplier no margin | Double marginalization |
| Two-part tariff | Unit price $w=c$ plus fixed fee $F$ | Yes, deterministic demand | Shifts demand risk to the buyer |
| Revenue sharing | Lower $w$, buyer remits share of revenue | Yes, under the stated assumptions | Requires verifiable revenue |
| Buyback / returns | Supplier repurchases unsold units at $b$ | Yes in the newsvendor setting | Requires verifiable returns; supplier bears overstock risk |
| Quantity flexibility | Buyer can adjust the committed order within bounds | Yes under suitable parameters | Supplier must hold flexible capacity |
| Quantity discounts | Price falls with volume | Can coordinate with suitable schedules (Jeuland and Shugan, 1983) | Needs schedule design and enforcement |

#### Two-Part Tariff

Set $w=c$ and a fixed fee $F$. The retailer's marginal cost is now $c$, so it chooses $q^I$. Total profit is $\Pi^I$, and $F$ moves profit between firms: the retailer earns $\Pi^I-F$ and the supplier earns $F$ (since its unit margin is zero). Both firms accept if $F$ lies between each firm's outside option and total surplus.

#### Revenue Sharing

The retailer keeps a fraction $\phi\in(0,1)$ of sales revenue and pays the supplier a wholesale price $w$ plus $(1-\phi)$ of revenue. The retailer maximizes $\phi(a-q)q-wq$:

$$q(w)=\frac{\phi a-w}{2\phi}$$

Coordination requires $q(w)=q^I=(a-c)/2$, which gives

$$w=\phi c$$

Profits then split in proportion to revenue shares:

$$\Pi_R=\phi\,\Pi^I,\qquad \Pi_S=(1-\phi)\,\Pi^I$$

Any $\phi$ coordinates the chain, so $\phi$ acts as a bargaining parameter. Cachon and Lariviere (2005) analyze the strengths and limits of revenue sharing, including its administrative costs.

#### Buyback Contract with Stochastic Demand

Consider a newsvendor-type retailer with random demand $D$ and one selling period. The retail price is $p$, the supplier's unit cost is $c$, and unsold units are worthless to both firms. Let $F$ be the demand distribution function.

- **Integrated optimum**: $F(q^I)=\dfrac{p-c}{p}$.
- **Price-only contract** with wholesale price $w>c$: $F(q)=\dfrac{p-w}{p}$, which is a smaller ratio, so the buyer orders less than $q^I$ (Lariviere and Porteus, 2001).
- **Buyback contract** (Pasternack, 1985) where the supplier refunds $b$ per unsold unit: $F(q)=\dfrac{p-w}{p-b}$.

Equating the two critical ratios gives the coordinating buyback price:

$$b=\frac{p(w-c)}{p-c}$$

**Example**

Demand $D\sim U(0,100)$, $p=10$, $c=4$, $w=7$. For uniform demand on $[0,100]$, expected sales are $E[\min(D,q)]=q-\dfrac{q^2}{200}$.

```python
D_MAX = 100.0
p, c, w = 10.0, 4.0, 7.0

def exp_sales(q):                  # E[min(D, q)], D ~ U(0, 100)
    return q - q**2 / (2 * D_MAX)

def profits(q, w, b=0.0):
    sales = exp_sales(q)
    returns = q - sales            # expected unsold units
    retailer = p * sales + b * returns - w * q
    supplier = (w - c) * q - b * returns
    return retailer, supplier

b = p * (w - c) / (p - c)
q_price_only = D_MAX * (p - w) / p
q_buyback = D_MAX * (p - w) / (p - b)

print("Coordinating buyback price b =", b)
for label, q, bb in [("Wholesale price only", q_price_only, 0.0),
                     ("Buyback", q_buyback, b)]:
    r, s = profits(q, w, bb)
    print(f"{label}: q={q:.1f}, retailer={r:.1f}, supplier={s:.1f}, total={r + s:.1f}")
```

**Output**

```text
Coordinating buyback price b = 5.0
Wholesale price only: q=30.0, retailer=45.0, supplier=90.0, total=135.0
Buyback: q=60.0, retailer=90.0, supplier=90.0, total=180.0
```

The integrated optimum is $q^I=60$ with total profit 180. The price-only contract captures $135/180=75\%$ of it. The buyback contract reaches 180, doubles the retailer's profit, and leaves the supplier no worse off (in this example the supplier is exactly indifferent, so any slight adjustment to $w$ or $b$ would make both strictly better off).

**Conclusion**

Contracts change the effective marginal cost or marginal revenue that each firm perceives. Coordination works because the contract makes each firm's private marginal incentive match the system's marginal incentive.

### Horizontal Games: Competition within a Tier

#### Cournot Competition

In **Cournot** competition (Cournot, 1838), $n$ firms simultaneously choose quantities. With inverse demand $p=a-bQ$ where $Q=\sum q_i$, and identical unit cost $c$:

$$q_i^*=\frac{a-c}{b(n+1)},\qquad Q^*=\frac{n(a-c)}{b(n+1)},\qquad p^*=\frac{a+nc}{n+1},\qquad \pi_i^*=\frac{(a-c)^2}{b(n+1)^2}$$

#### Bertrand Competition

In **Bertrand** competition (Bertrand, 1883), firms with identical constant marginal costs and homogeneous products simultaneously choose prices. The equilibrium has $p^*=c$ and zero profit, even with two firms.

**Example**

With $a=100$, $b=1$, $c=20$:

| Market structure | Price | Total quantity | Profit per firm |
| --- | --- | --- | --- |
| Monopoly ($n=1$) | 60.0 | 40.0 | 1600.0 |
| Cournot duopoly ($n=2$) | 46.7 | 53.3 | 711.1 |
| Cournot with $n=4$ | 36.0 | 64.0 | 256.0 |
| Bertrand duopoly (identical costs) | 20.0 | 80.0 | 0.0 |

Per-firm Cournot profit with $n=4$ is $6400/25=256$ and price is $(100+80)/5=36$.

#### Supply Chain Relevance

- **Supplier competition benefits buyers.** Qualifying additional suppliers at a tier lowers equilibrium prices and raises quantity, which is the game-theoretic rationale for multi-sourcing.
- **Consolidation raises prices.** Fewer suppliers at a tier moves the equilibrium toward the monopoly row.
- **Capacity as commitment.** When capacity is chosen before prices, capacity acts as a strategic commitment, and the resulting game softens price competition relative to pure Bertrand.
- **Chain-versus-chain competition.** When competition occurs between entire supply chains instead of individual firms, the unit of analysis is the chain's channel structure (McGuire and Staelin, 1983).
- **Procurement auctions.** A buyer who runs a reverse auction among suppliers of a tier is exploiting horizontal competition through mechanism design.

### Simultaneous-Move Games: Shortage Gaming

When a supplier's capacity is below total demand and it allocates in proportion to orders, buyers have an incentive to inflate orders. Lee, Padmanabhan, and Whang (1997) identify this **rationing and shortage gaming** as one cause of the bullwhip effect, the amplification of order variability moving upstream. Cachon and Lariviere (1999) study allocation rules formally.

**Example**

A supplier has capacity 100. Two buyers each truly need 60. Under proportional allocation, each buyer receives $\text{capacity}\times\text{order}_i/\text{total orders}$ whenever total orders exceed capacity. Payoffs are usable units (received units capped at the true need of 60).

| Buyer 1 \ Buyer 2 | Truthful (order 60) | Inflate (order 100) |
| --- | --- | --- |
| **Truthful (order 60)** | (50, 50) | (37.5, 60) |
| **Inflate (order 100)** | (60, 37.5) | (50, 50) |

Check: with orders (100, 60), Buyer 1 is allocated $100\times100/160=62.5$ units and can use 60, while Buyer 2 receives 37.5.

Inflating is a weakly dominant strategy: it gives 60 against truthful ordering and ties at 50 against inflation. Both buyers inflating is therefore a Nash equilibrium. The usable-unit payoffs are the same as under truthful ordering, but the supplier now sees total orders of 200 instead of 120. A supplier that builds capacity on that signal, or later sees the orders cancelled, suffers a distorted forecast.

**Remedies**

- Allocate by historical sales ("turn-and-earn") so that orders do not affect share.
- Use capacity reservation or commitment contracts with cancellation penalties.
- Share point-of-sale data so the supplier can discount inflated orders.

### Sequential Games: Hold-Up and Relationship-Specific Investment

**Hold-up** (Klein, Crawford, and Alchian, 1978; Williamson, 1985) arises when one party makes a **relationship-specific investment** (tooling, dedicated capacity, a custom process) whose value outside the relationship is low, and the counterparty can then renegotiate to capture the returns.

**Example**

A supplier decides whether to invest in dedicated tooling. After the investment, the buyer decides whether to honor the agreed split or squeeze the price. Payoffs are (Supplier, Buyer):

```mermaid
flowchart TD
    S{"Supplier"} -->|"Invest"| B{"Buyer"}
    S -->|"Do not invest"| N["Payoffs: (0, 0)"]
    B -->|"Honor split"| H["Payoffs: (20, 40)"]
    B -->|"Squeeze price"| Q["Payoffs: (-20, 80)"]
```

The supplier's investment cost is 40, and the investment creates a joint surplus of 100 if honored (supplier receives 60 gross, 20 net, and buyer receives 40).

**Backward induction:**

1. If the supplier invests, the buyer compares 40 (honor) with 80 (squeeze) and squeezes.
2. Anticipating this, the supplier compares $-20$ (invest) with 0 (do not invest) and does not invest.
3. The subgame-perfect outcome is $(0,0)$, which is Pareto dominated by $(20,40)$.

**Remedies**

| Remedy | Mechanism |
| --- | --- |
| Long-term contract with pre-agreed prices | Removes the post-investment renegotiation |
| Buyer co-funds or owns the specific asset | Reduces the supplier's exposed investment (Grossman and Hart, 1986 on ownership) |
| Penalty or termination fees | Makes squeezing costly |
| Repeated interaction and reputation | Makes future value exceed one-time gain (next section) |
| Multiple sourcing by the supplier | Raises the supplier's outside option |

### Repeated Games and Relational Contracts

When interaction repeats, cooperation can be sustained by the threat of future punishment, even without enforceable contracts. Let $\delta\in[0,1)$ be the per-period discount factor.

#### Grim-Trigger Condition

Suppose the buyer earns $\pi_C$ per period from cooperating, a one-period gain of $\pi_D$ from defecting, and $\pi_P$ per period during permanent punishment. Cooperation is sustainable if

$$\frac{\pi_C}{1-\delta}\geq\pi_D+\frac{\delta\,\pi_P}{1-\delta}\quad\Longleftrightarrow\quad\delta\geq\frac{\pi_D-\pi_C}{\pi_D-\pi_P}$$

**Example**

Apply the hold-up game as a per-period interaction. Each period the supplier invests in customization and the buyer chooses to honor or squeeze. Honoring gives the buyer $\pi_C=40$, squeezing once gives $\pi_D=80$, and after a squeeze the supplier stops investing forever so $\pi_P=0$:

$$\delta\geq\frac{80-40}{80-0}=0.5$$

If the buyer values the future at least this much (for example, because relationships last long and the discount rate is low), honoring is a subgame-perfect equilibrium. This is a numerical instance of the **folk theorem** (Fudenberg and Maskin, 1986): sufficiently patient players can sustain a wide range of cooperative outcomes.

**Implications for supply chain structure**

- Long horizons, high switching costs, and frequent interaction raise the effective $\delta$ and support relational contracts.
- Unstable or short-term sourcing (frequent supplier switching, spot markets) lowers $\delta$ and makes explicit contracts more valuable.
- Reputation can extend discipline beyond the pair if other firms observe defections.
- Cooperation is more fragile when the end of the relationship is known (the final period unravels by backward induction in the textbook model, although empirical and bounded-rationality accounts temper this).

### Bargaining

#### Nash Bargaining Solution

Two parties split a surplus. Let $d_1,d_2$ be disagreement payoffs and $\alpha\in(0,1)$ the first party's bargaining power. The asymmetric Nash bargaining solution maximizes

$$(u_1-d_1)^{\alpha}(u_2-d_2)^{1-\alpha}$$

Over a transferable surplus $\Pi$, the first party receives $d_1+\alpha(\Pi-d_1-d_2)$.

**Example**

Return to the linear-demand supplier and retailer. The decentralized outcome gives disagreement payoffs $d_S=800$ and $d_R=400$. A two-part tariff reaches total profit 1600, creating an additional surplus of $1600-1200=400$. With equal bargaining power ($\alpha=0.5$):

$$\Pi_S=800+0.5\times400=1000,\qquad \Pi_R=400+0.5\times400=600$$

Since $w=c$ under the two-part tariff, the supplier's profit equals the fixed fee, so $F=1000$ and the retailer keeps $1600-1000=600$. Different bargaining power $\alpha$ shifts $F$ between 800 and 1200 (the range where both firms are at least as well off as without the contract).

#### Alternating-Offers (Rubinstein) Bargaining

In the Rubinstein (1982) model, two players alternate proposals to divide a pie, discounting with factors $\delta_1,\delta_2$. The unique subgame-perfect equilibrium gives player 1 (the first proposer) the share

$$x_1=\frac{1-\delta_2}{1-\delta_1\delta_2}$$

With $\delta_1=\delta_2=0.9$: $x_1=0.1/0.19\approx0.526$. The first mover has a small advantage, and the more patient party earns more. In supply chain terms, **patience** is often a proxy for the cost of delay, such as inventory depletion, idle capacity, or contractual deadlines.

### Cooperative Game Theory

Cooperative theory takes coalition formation as given and asks how to divide the gains. A game is $(N,v)$ with player set $N$ and **characteristic function** $v(S)$ giving the value (savings or profit) a coalition $S$ can secure.

#### Core and Shapley Value

- **Core**: the set of allocations $x$ with $\sum_{i\in N}x_i=v(N)$ and $\sum_{i\in S}x_i\geq v(S)$ for every coalition $S$. No sub-coalition has an incentive to break away. The core can be empty.
- **Shapley value** (Shapley, 1953): each player's average marginal contribution over all orderings in which the coalition could form:

$$\phi_i(v)=\sum_{S\subseteq N\setminus\{i\}}\frac{|S|!\,(|N|-|S|-1)!}{|N|!}\Big(v(S\cup\{i\})-v(S)\Big)$$

The Shapley value is unique and satisfies efficiency, symmetry, dummy-player, and additivity axioms. It is not guaranteed to lie in the core.

**Example**

Three retailers (A, B, C) consider consolidating shipments or pooling inventory. The values $v(S)$ are savings, in monetary units:

| Coalition | $v(S)$ |
| --- | --- |
| Any single firm | 0 |
| {A, B} | 30 |
| {A, C} | 20 |
| {B, C} | 40 |
| {A, B, C} | 90 |

```python
from itertools import permutations

v = {frozenset(): 0,
     frozenset("A"): 0, frozenset("B"): 0, frozenset("C"): 0,
     frozenset("AB"): 30, frozenset("AC"): 20, frozenset("BC"): 40,
     frozenset("ABC"): 90}

players = "ABC"
shapley = dict.fromkeys(players, 0.0)
orders = list(permutations(players))
for order in orders:
    coalition = frozenset()
    for p in order:
        shapley[p] += v[coalition | {p}] - v[coalition]
        coalition = coalition | {p}
for p in players:
    shapley[p] /= len(orders)
print(shapley)
```

**Output**

```text
{'A': 25.0, 'B': 35.0, 'C': 30.0}
```

The allocation sums to 90, the grand coalition's value. It also lies in the core, since $x_A+x_B=60\ge30$, $x_A+x_C=55\ge20$, and $x_B+x_C=65\ge40$. No pair would do better by leaving.

**Applications**

- Allocating joint-replenishment, transportation, or warehousing savings among alliance members.
- Sharing the benefit of inventory pooling (risk pooling) among retailers.
- Cost allocation in shared supplier-development programs.

Nagarajan and Sošić (2008) review cooperative and non-cooperative models of alliances among supply chain agents, including coalition stability.

### Games with Incomplete Information

Many supply chain frictions come from **asymmetric information**: one party knows something the other does not.

| Problem | Hidden element | Example | Typical remedy |
| --- | --- | --- | --- |
| Adverse selection | Private type | Supplier's true cost, capacity, or quality | Screening, certification, auctions |
| Moral hazard | Unobservable action | Supplier's quality effort, sub-tier compliance | Incentive contracts, audits, monitoring |
| Signaling | Informed party acts to reveal type | Warranties, specific investments, certifications | Costly, credible signals |
| Private demand information | Buyer's forecast | Buyer shares forecast to secure supply | Forecast-sharing contracts |

#### Screening a Supplier with Private Cost

A buyer with concave value $V(q)$ purchases from a supplier whose unit cost is $c_L$ (low) with probability $\nu$ or $c_H$ (high) with probability $1-\nu$, and $\Delta c=c_H-c_L>0$. The buyer offers a menu of (quantity, payment) pairs so each type self-selects (the revelation principle). Solving for the optimal menu (Baron and Myerson, 1982; Laffont and Martimort, 2002):

$$V'(q_L)=c_L\quad\text{(no distortion at the top)}$$



$$V'(q_H)=c_H+\frac{\nu}{1-\nu}\,\Delta c\quad\text{(downward distortion)}$$



$$U_L=\Delta c\,q_H\quad\text{(information rent of the low-cost type)}$$

The buyer reduces the high-cost supplier's quantity below the efficient level to make the low-cost supplier's mimicry less profitable, and pays the low-cost supplier an **information rent**. The rent is the price of not knowing the supplier's cost.

#### Inspection Game for Sub-Tier Compliance

Suppose a buyer decides whether to audit a supplier's compliance with a standard, and the supplier decides whether to comply or cheat. Let:

- $k$ be the supplier's compliance cost (saved if it cheats).
- $P$ be the penalty if cheating is detected.
- $\alpha$ be the buyer's audit cost.
- $L$ be the buyer's loss from undetected cheating.

Detected cheating is remediated, so an audit costs the buyer $\alpha$ regardless of the supplier's action. There is no pure-strategy equilibrium, so players randomize. Let $x$ be the audit probability and $y$ the cheating probability. Each player mixes so the other is indifferent:

$$x^*=\frac{k}{P},\qquad y^*=\frac{\alpha}{L}$$

**Example**: with $k=10$, $P=40$, $\alpha=5$, and $L=40$, the buyer audits with probability $25\%$ and the supplier cheats with probability $12.5\%$.

**Comparative statics.** The audit frequency depends on the supplier's payoffs ($k$ and $P$), and the cheating frequency depends on the buyer's payoffs ($\alpha$ and $L$). Raising the penalty $P$ lowers the audit rate needed to deter cheating but leaves the equilibrium cheating probability unchanged. Cheaper audits (lower $\alpha$) lower the cheating probability.

Because buyers observe Tier-2 and deeper suppliers poorly, the inspection structure is a reason that visibility and third-party certification have strategic value.

#### Forecast Sharing

A buyer's statement about its demand forecast is **cheap talk** unless it is backed by commitment: a supplier who anticipates that buyers always overstate will discount the forecast. Cachon and Lariviere (2001) show that forecast sharing is credible only under contracts (for example, ones that make the buyer's order commitment depend on the forecast) that make truthful reporting incentive-compatible.

### Delegation and Control in Multi-Tier Structures

In a focal firm → Tier-1 → Tier-2 triad, the focal firm has two options:

1. **Delegate**: contract only with Tier-1 and let Tier-1 manage Tier-2. The focal firm faces the Tier-1 firm's pricing and quality incentives, plus whatever margin Tier-1 adds on top of Tier-2.
2. **Direct control**: contract with Tier-2 directly (for example by directing the purchase of a critical component or setting specifications), which removes one markup but adds coordination and monitoring cost.

Game theory frames the choice as comparing the double-marginalization loss and information loss under delegation to the transaction and monitoring cost under direct control. The result varies with each tier's market power, the criticality of the sub-tier part, and whether the focal firm can observe sub-tier performance.

#### Network Formation Games

When firms choose whom to link with, the stable structures depend on the equilibrium concept. Jackson and Wolinsky (1996) introduce **pairwise stability**: no firm gains from severing a link, and no pair of unlinked firms both gain from adding one. Pairwise stability is a natural lens for supplier-buyer linkage decisions and for explaining why some tiered structures persist even when a different structure is more efficient for the system.

### Behavioral and Evolutionary Extensions

- **Behavioral regularities.** Laboratory studies document systematic departures from equilibrium predictions. Newsvendor experiments show order quantities that move toward the mean demand, known as the *pull-to-center* effect (Schweitzer and Cachon, 2000). Channel experiments show contracts that are accepted or rejected for reasons of fairness, not just profit (Cui, Raju, and Zhang, 2007; Katok and Wu, 2009). Contract design that assumes fully rational agents may therefore underperform in practice.
- **Evolutionary game theory.** Models in which strategies spread by imitation or success rather than by calculation can explain the persistence of norms such as long-term cooperation or opportunistic sourcing in populations of firms, using the concept of an evolutionarily stable strategy.
- **Risk preferences.** Replacing expected profit with a risk-sensitive objective can change optimal contracts. Revenue-sharing and buyback contracts shift risk between parties, so risk-averse firms may accept lower expected profit for lower variance.

### Modeling Workflow

```mermaid
flowchart LR
    A["Identify players and tiers"] --> B["Specify timing and information"]
    B --> C["Define strategies and payoffs"]
    C --> D["Solve: backward induction or equilibrium"]
    D --> E["Compare with integrated benchmark"]
    E --> F["Design contract or mechanism"]
    F --> G["Test with comparative statics and sensitivity"]
    G -->|"Refine assumptions"| B
```

**Practical steps**

1. **Choose the unit of analysis**: a single buyer-supplier pair, a tier, or a full chain.
2. **State who moves first**, and what each firm knows when it moves.
3. **Compute the integrated optimum** first, so the efficiency gap is explicit.
4. **Solve the decentralized game**, using backward induction for sequential games and best-response equations for simultaneous games.
5. **Evaluate candidate contracts** for coordination and for each firm's participation constraint.
6. **Run sensitivity analysis** on demand shape, bargaining power, discount factor, and risk preference.
7. **Validate** with data, case evidence, or experiments, since equilibrium predictions rest on assumptions about rationality and information.

### Strengths, Limitations, and Common Pitfalls

**Strengths**

- It gives precise, testable predictions about how incentives translate into decisions.
- It separates efficiency (the size of the pie) from allocation (the split), which clarifies negotiation.
- It supplies an explicit benchmark (the integrated solution) against which structures and contracts can be compared.

**Limitations**

- Results depend heavily on assumptions about timing, information, and demand form. Linear-demand results do not carry over unchanged to other demand curves.
- Equilibria can be multiple, and the model may not say which will be selected.
- Many models treat a single pair or a short chain, while real supply networks have many interacting firms.
- Contract enforcement, renegotiation, and verifiability are often assumed away.
- Observed behavior may deviate from rational-agent predictions.

**Common Pitfalls**

- Treating coordination as equivalent to fairness. A contract can coordinate the chain while giving one firm almost all of the surplus.
- Ignoring participation constraints. A coordinating contract fails if one firm earns less than its outside option.
- Forgetting that contracts shift risk. A two-part tariff with $w=c$ makes the buyer bear all demand risk.
- Assuming cooperation is sustainable without checking whether $\delta$ is high enough in the actual relationship.
- Using a one-shot model for a relationship that is actually repeated, or the reverse.
- Applying a pairwise result to a multi-tier network without checking whether margins compound.

### References

- Bertrand, J. (1883). Review of Cournot's theory of wealth. *Journal des Savants*.
- Baron, D. P., and Myerson, R. B. (1982). Regulating a monopolist with unknown costs. *Econometrica*.
- Cachon, G. P. (2003). Supply chain coordination with contracts. In *Handbooks in Operations Research and Management Science: Supply Chain Management*.
- Cachon, G. P., and Lariviere, M. A. (1999). Capacity choice and allocation: strategic behavior and supply chain performance. *Management Science*.
- Cachon, G. P., and Lariviere, M. A. (2001). Contracting to assure supply: how to share demand forecasts in a supply chain. *Management Science*.
- Cachon, G. P., and Lariviere, M. A. (2005). Supply chain coordination with revenue-sharing contracts: strengths and limitations. *Management Science*.
- Cournot, A. A. (1838). *Recherches sur les principes mathématiques de la théorie des richesses*.
- Cui, T. H., Raju, J. S., and Zhang, Z. J. (2007). Fairness and channel coordination. *Management Science*.
- Fudenberg, D., and Maskin, E. (1986). The folk theorem in repeated games with discounting or with incomplete information. *Econometrica*.
- Grossman, S. J., and Hart, O. D. (1986). The costs and benefits of ownership. *Journal of Political Economy*.
- Jackson, M. O., and Wolinsky, A. (1996). A strategic model of social and economic networks. *Journal of Economic Theory*.
- Jeuland, A. P., and Shugan, S. M. (1983). Managing channel profits. *Marketing Science*.
- Katok, E., and Wu, D. Y. (2009). Contracting in supply chains: a laboratory investigation. *Management Science*.
- Klein, B., Crawford, R. G., and Alchian, A. A. (1978). Vertical integration, appropriable rents, and the competitive contracting process. *Journal of Law and Economics*.
- Laffont, J.-J., and Martimort, D. (2002). *The Theory of Incentives: The Principal-Agent Model*. Princeton University Press.
- Lariviere, M. A., and Porteus, E. L. (2001). Selling to the newsvendor: an analysis of price-only contracts. *Manufacturing and Service Operations Management*.
- Lee, H. L., Padmanabhan, V., and Whang, S. (1997). Information distortion in a supply chain: the bullwhip effect. *Management Science*.
- McGuire, T. W., and Staelin, R. (1983). An industry equilibrium analysis of downstream vertical integration. *Marketing Science*.
- Nagarajan, M., and Sošić, G. (2008). Game-theoretic analysis of cooperation among supply chain agents: review and extensions. *European Journal of Operational Research*.
- Nash, J. F. (1950). The bargaining problem. *Econometrica*.
- Pasternack, B. A. (1985). Optimal pricing and return policies for perishable commodities. *Marketing Science*.
- Rubinstein, A. (1982). Perfect equilibrium in a bargaining model. *Econometrica*.
- Schweitzer, M. E., and Cachon, G. P. (2000). Decision bias in the newsvendor problem with a known demand distribution. *Management Science*.
- Shapley, L. S. (1953). A value for n-person games. In *Contributions to the Theory of Games II*.
- Spengler, J. J. (1950). Vertical integration and antitrust policy. *Journal of Political Economy*.
- von Stackelberg, H. (1934). *Marktform und Gleichgewicht*.
- Williamson, O. E. (1985). *The Economic Institutions of Capitalism*. Free Press.

### Related Topics

**Related Topics**

- Mechanism design and supply chain auctions (reverse auctions, combinatorial procurement)
- Principal-agent theory and incentive contracts for quality
- Transaction Cost Economics and make-versus-buy decisions
- Bullwhip effect and information-sharing mechanisms
- Supply chain contracting under risk aversion and with financing constraints
- Price of anarchy and efficiency bounds for price-only contracts
- Relational contracting, trust, and governance in buyer-supplier relationships
- Network formation games and supplier-base structure
- Behavioral operations management and experimental contract design
- Competition between supply chains and channel structure