## Coordination Contracts: Revenue Sharing, Buyback, and Quantity Flexibility


### Conceptual Foundation

Supply chain coordination contracts are formal agreements between a supplier (or manufacturer) and a buyer (retailer or downstream partner) that reallocate risk, cost, and revenue between parties in order to align individually optimal decisions with the decision that would maximize total supply chain profit. This gap between individual and system-optimal outcomes is called the **double marginalization problem**: when each party maximizes its own profit under a simple wholesale price contract, the retailer typically orders less than the system-optimal quantity because it does not capture the supplier's margin, and vice versa.

**Key Points**

- The benchmark for evaluating any contract is the **centralized (integrated) solution** — the order quantity and profit that a single decision-maker controlling the whole chain would choose.
- A contract achieves **channel coordination** if the equilibrium quantity chosen independently by the retailer under the contract equals the centralized optimal quantity $Q^*$.
- A contract is said to allow **arbitrary profit allocation** if, in addition to coordinating quantities, contract parameters can be tuned to split the total channel profit in any proportion the parties negotiate — this is important because coordination alone does not guarantee both parties are individually better off than under a simple wholesale contract.
- All three contract types discussed here — **Revenue Sharing**, **Buyback (Returns)**, and **Quantity Flexibility** — are typically analyzed in a **newsvendor** setting: single selling season, stochastic demand $D$ with known distribution $F(\cdot)$, and a single ordering opportunity before demand is realized.

### Newsvendor Baseline Notation

| Symbol | Meaning |
| --- | --- |
| $c$ | Supplier's unit production cost |
| $w$ | Wholesale price charged to retailer |
| $p$ | Retail selling price |
| $s$ | Salvage value per unsold unit |
| $Q$ | Order quantity chosen by retailer |
| $D$ | Random demand, CDF $F(\cdot)$, pdf $f(\cdot)$ |
| $\pi_r, \pi_s, \pi_{sc}$ | Retailer, supplier, and total supply chain profit |

Under a simple wholesale price contract, the retailer's expected profit is:

$$\pi_r(Q) = (p-s)E[\min(Q,D)] - (w-s)Q$$

The retailer's optimal order quantity satisfies the classic **critical ratio**:

$$F(Q_r^*) = \frac{p-w}{p-s}$$

Because $w > c$, this critical ratio is strictly smaller than the centralized critical ratio $\frac{p-c}{p-s}$, so $Q_r^* < Q^*$ — the source of channel underperformance that coordination contracts are designed to fix.

---

### Buyback (Returns) Contracts

**Mechanism**: The supplier sells units to the retailer at wholesale price $w$, but commits to buying back any unsold inventory at the end of the season at a buyback price $b$ per unit (where $0 \le b \le w$). This shifts leftover-inventory risk from the retailer back to the supplier, encouraging the retailer to order more.

**Retailer's profit function**:

$$\pi_r(Q) = pE[\min(Q,D)] + bE[(Q-D)^+] - wQ$$

**Coordination condition**: The retailer's critical ratio under a buyback contract is:

$$F(Q_r^*) = \frac{p - w}{p - b}$$

Setting this equal to the centralized critical ratio $\frac{p-c}{p-s}$ and solving yields the coordinating relationship between $w$ and $b$:

$$\frac{p-w}{p-b} = \frac{p-c}{p-s} \quad\Rightarrow\quad w = c + \frac{(p-c)(b-s)}{p-s}$$

- [Inference] In practice, $s$ (true salvage value) is often normalized to $0$ for tractability, simplifying the coordinating condition to $w = c + \frac{(p-c)b}{p}$.
- **Profit allocation lever**: For any $b \in [0, w]$ satisfying the coordination equation, a corresponding $w$ coordinates the channel. Higher $b$ (closer to $w$) shifts more profit and risk to the supplier; lower $b$ shifts more to the retailer. This one-parameter family lets the two firms negotiate a wholesale price/buyback pair that both coordinates and splits profit according to relative bargaining power.
- **Industry association**: Buyback contracts are the classical explanation for **publishing industry** returns policies (unsold books returned to publishers) and are common in **fashion/apparel** and **CD/media** retailing historically.

**Practical caveats**

- Buyback contracts require the supplier to have the logistics capability to process physical (or at least financial) returns, which introduces reverse logistics cost not captured in the base model — real-world implementations often net this out via a lower effective $b$.
- [Unverified] Moral hazard: if the retailer's selling effort (e.g., promotion, shelf placement) is not contractible, a high buyback price can dull the retailer's incentive to sell hard, since unsold stock is reimbursed anyway. This effort/coordination trade-off is analyzed in extensions to the base newsvendor buyback model.

---

### Revenue Sharing Contracts

**Mechanism**: The supplier charges a *low* wholesale price $w_r$ (often near or at cost $c$) in exchange for the retailer sharing a fraction $\phi$ of realized revenue with the supplier (equivalently, the retailer keeps fraction $(1-\phi)$). The supplier absorbs more of the upside risk/reward in revenue rather than in leftover units directly.

**Retailer's profit function**:

$$\pi_r(Q) = (1-\phi)\,p\,E[\min(Q,D)] + s\,E[(Q-D)^+] - w_r Q$$

**Coordination condition**: The retailer's critical ratio becomes:

$$F(Q_r^*) = \frac{(1-\phi)p - w_r}{(1-\phi)p - s}$$

Equating to the centralized ratio $\frac{p-c}{p-s}$ gives the coordinating wholesale price as a function of $\phi$:

$$w_r = (1-\phi)\left(p - \frac{(p-c)(p-s)}{p-s}\right) \;\;\Rightarrow\;\; w_r = (1-\phi)c \quad \text{(when } s=0\text{, simplified case)}$$

- [Inference] The commonly cited simplified result — that **any** $w_r = (1-\phi)c$ paired with revenue share $\phi$ coordinates the channel (for $s=0$) — is a widely used textbook result (Cachon & Lariviere, 2005) but depends on the assumption that demand is price-independent and that $\phi$ does not distort the retailer's own pricing decision.
- **Equivalence to buyback**: Revenue sharing and buyback contracts have been shown to be **mathematically equivalent** in the basic newsvendor setting — a revenue-sharing contract $(w_r, \phi)$ produces identical retailer and supplier profits to a buyback contract $(w, b)$ under specific parameter mappings, since both mechanisms transfer a share of the "revenue pie" and a share of the "leftover pie" between parties.
- **Real-world example**: The most cited real application is the **US video rental industry** (e.g., Blockbuster in the late 1990s), where studios moved from high per-cassette wholesale prices to low wholesale prices plus a share (typically 30-45%) of rental revenue, allowing rental chains to stock far more copies of new releases and dramatically increasing availability.

**Practical caveats**

- Revenue sharing requires the supplier to **verify actual sales revenue**, which introduces monitoring/auditing costs not present in a buyback contract (where only returned physical units need counting). This administrative overhead is a primary reason revenue sharing is less universally adopted despite its theoretical equivalence to buyback.
- [Unverified] When retail price $p$ is itself a decision variable (not fixed), revenue sharing can distort the retailer's pricing incentives — because the retailer only keeps $(1-\phi)p$ per unit sold, it may set price differently than the centralized optimum unless $\phi$ is calibrated jointly with pricing terms.

---

### Quantity Flexibility (QF) Contracts

**Mechanism**: Rather than a single binding order placed far in advance, the retailer commits to an initial forecast/order quantity $Q_0$, and is given contractual flexibility to adjust the actual order **downward or upward** within a bounded percentage range as demand information becomes clearer (e.g., closer to the selling season). Common structure: retailer may reduce the order by up to $\alpha$% below $Q_0$ or increase it by up to $\beta$% above $Q_0$, with the supplier committing to produce up to the upper bound.

**Formal structure** (single-flexibility variant):

- Retailer commits to initial forecast $Q_0$.
- Final order $Q$ is constrained: $(1-\alpha)Q_0 \le Q \le (1+\beta)Q_0$.
- Supplier typically must reserve capacity/materials for $(1+\beta)Q_0$, while the retailer guarantees to purchase at least $(1-\alpha)Q_0$.

**Two-part / backup agreement variant** (a common special case where $\alpha = 0$): The retailer commits to a firm minimum quantity $Q_0$, and can place a supplemental "backup" order up to a cap once demand is observed or better forecasted, often at a **higher marginal price** for the flexible portion to reflect the supplier's expedited production cost.

**Coordination properties**

- [Inference] Unlike buyback and revenue sharing, which have clean closed-form coordination conditions in the single-period newsvendor model, QF contracts are more naturally analyzed in **multi-period, rolling-forecast** settings (e.g., the semiconductor and electronics industries), so exact channel coordination results are more model-specific and depend on the number of adjustment opportunities, the tightness of the $[\alpha,\beta]$ band, and whether the supplier's capacity cost is convex.
- As $\beta \to \infty$ (unlimited upside flexibility) and $\alpha \to 1$ (full downside flexibility), the QF contract approaches full risk transfer to the supplier, mimicking a **vendor-managed inventory** or pure make-to-order arrangement.
- As $\alpha, \beta \to 0$, the QF contract collapses to a rigid **firm commitment contract**, which generally does *not* coordinate the channel and reproduces the double marginalization problem.
- **Bullwhip mitigation angle**: A secondary, widely cited benefit of QF contracts (beyond profit coordination) is dampening of the **bullwhip effect** — because the retailer is not forced to commit to a single rigid quantity far in advance, order variance transmitted upstream is reduced relative to a pure firm-commitment regime.

**Industry example**: QF-style contracts are strongly associated with **Sun Microsystems' and other high-tech OEM component sourcing** in the 1990s-2000s, and more generally with the **electronics and automotive supply industries**, where component demand forecasts improve significantly in the weeks before a selling season but suppliers need long lead times for capacity.

**Practical caveats**

- [Unverified] The exact allocation of who bears the cost of unused reserved capacity (when the retailer exercises only the lower bound) is a key negotiated term and varies significantly by industry practice; some contracts include partial compensation to the supplier for reserved-but-unused capacity.

---

### Comparative Summary

| Contract Type | Risk-Shifting Mechanism | Primary Cost of Implementation | Classic Industry Example |
| --- | --- | --- | --- |
| Buyback | Supplier reimburses unsold physical units | Reverse logistics / return processing | Publishing |
| Revenue Sharing | Supplier takes a cut of realized sales revenue instead of high upfront price | Revenue auditing / monitoring | Video rental (Blockbuster) |
| Quantity Flexibility | Supplier absorbs demand uncertainty via a flexible order band | Reserved but potentially unused capacity | Electronics / semiconductor OEM sourcing |

### Diagram: Risk and Information Flow Under Coordination Contracts

```mermaid
flowchart LR
    subgraph Supplier
        S1[Production Cost c]
        S2[Reserved Capacity]
    end
    subgraph Contract_Layer
        BB[Buyback: w, b]
        RS[Revenue Share: w_r, phi]
        QF[Quantity Flexibility: alpha, beta bounds]
    end
    subgraph Retailer
        R1[Order Quantity Q]
        R2[Realized Demand D]
        R3[Leftover Inventory]
    end
    S1 --> BB
    S1 --> RS
    S2 --> QF
    BB -->|Returns unsold units at b| R3
    RS -->|Retailer keeps 1-phi of revenue| R2
    QF -->|Adjust order within band| R1
    R1 --> R2
    R2 --> R3
```

### Worked Numerical Example (Buyback)

**Given**: $p = 100$, $c = 40$, $s = 10$ (salvage), demand $D \sim \text{Uniform}(0, 200)$.

**Centralized critical ratio**:

$$F(Q^*) = \frac{p-c}{p-s} = \frac{100-40}{100-10} = \frac{60}{90} = 0.667$$

For Uniform(0,200), $Q^* = 0.667 \times 200 = 133.3$ units.

**Choosing a coordinating buyback pair**: Suppose the supplier proposes $b = 55$. Using the simplified coordination formula (with actual $s=10$):

$$w = c + \frac{(p-c)(b-s)}{p-s} = 40 + \frac{60 \times 45}{90} = 40 + 30 = 70$$

**Verification**: Retailer's critical ratio $= \frac{p-w}{p-b} = \frac{100-70}{100-55} = \frac{30}{45} = 0.667$ — matches the centralized ratio, confirming $Q_r^* = 133.3$, so the contract coordinates the channel.

### Illustration: Profit Allocation Frontier (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 340">
<text x="310" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Profit Allocation Frontier Under Buyback Coordination (svg_diagram)</text>
<line x1="70" y1="280" x2="560" y2="280" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="280" x2="70" y2="50" stroke="#333" stroke-width="1.5" />
<text x="315" y="315" text-anchor="middle" font-size="13" fill="#333">Retailer Profit Share</text>
<text x="30" y="165" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 30 165)">Supplier Profit Share</text>
<path d="M 90 90 Q 300 250 540 260" fill="none" stroke="#2563eb" stroke-width="2.5" />
<circle cx="90" cy="90" r="5" fill="#2563eb" />
<circle cx="540" cy="260" r="5" fill="#2563eb" />
<circle cx="300" cy="200" r="5" fill="#dc2626" />
<text x="95" y="80" font-size="11" fill="#2563eb">b near w (supplier keeps risk)</text>
<text x="360" y="255" font-size="11" fill="#2563eb">b near 0 (retailer keeps risk)</text>
<text x="305" y="190" font-size="11" fill="#dc2626">Negotiated split point</text>
<text x="270" y="60" font-size="12" fill="#555">Total Channel Profit = Constant (Coordinated)</text>
</svg>

**Related Topics**

- Newsvendor model with price-dependent demand
- Two-part tariff and franchise fee contracts
- Vendor-Managed Inventory (VMI) and consignment stock arrangements
- Sales rebate contracts and target-rebate incentive alignment
- Bullwhip effect quantification and information-sharing mechanisms
- Multi-echelon inventory coordination with stochastic lead times