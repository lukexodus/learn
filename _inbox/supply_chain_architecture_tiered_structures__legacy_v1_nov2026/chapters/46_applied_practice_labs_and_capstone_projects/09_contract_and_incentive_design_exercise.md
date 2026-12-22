## Contract and Incentive Design Exercise


### Exercise Overview

This exercise teaches participants to design, quantify, negotiate, and stress-test contracts that align incentives across the tiers of a supply chain. Teams analyze a buyer–supplier interface, show why simple price contracts destroy value, and design coordinating and incentive-compatible alternatives. They then extend those designs to a multi-tier structure and test them against disruptions.

A **supply chain contract** is an agreement that specifies the terms of exchange (prices, quantities, timing, quality, risk allocation, and remedies) between trading partners. Contracts function as both legal instruments and incentive mechanisms. The terms shape who bears which risk and who has a reason to exert effort or share information.

**Supply chain coordination** is the condition in which the decentralized decisions of independent firms lead to the same actions, and the same total profit, as a single integrated decision-maker would choose. A contract that achieves this is called a **coordinating contract**.

**Double marginalization** is the loss in total profit that occurs when two successive firms each add a margin to the price and the downstream firm, facing the inflated cost, orders or produces less than the integrated optimum.

A **tiered supply chain structure** classifies suppliers by contractual distance from the buying company. Tier 1 suppliers sell directly to the buyer, Tier 2 suppliers sell to Tier 1, and so on upstream. Each tier boundary is a separate contractual interface with its own information gaps and its own opportunities for incentive misalignment.

**Key Points**

- Contracts are incentive design problems. The central question is: *given what each party can observe and control, which terms make the individually rational choice also the system-efficient choice?*
- The standard price-only contract is simple but leaves value on the table. Richer terms (buybacks, revenue sharing, quantity flexibility, performance pay) can recover it, at the cost of administration, verification, and new risks.
- A contract is only as good as its **enforceability and verifiability**. Terms tied to quantities that cannot be observed or audited invite gaming.
- All numbers in this exercise are illustrative teaching parameters, not benchmarks. Legal terms and enforceability vary by jurisdiction, and the exercise does not constitute legal advice.

### Learning Objectives

By the end of the exercise, participants can:

- Diagnose the dominant incentive problem at a supply chain interface (double marginalization, moral hazard, adverse selection, capacity risk, or cost volatility).
- Compute the centralized benchmark and the profit loss under a wholesale price contract using the newsvendor model.
- Design and parameterize buyback, revenue-sharing, and two-part tariff contracts, and find the range of terms that both parties would accept.
- Explain how margins stack across tiers and why a contract at one interface does not automatically fix another.
- Design linear performance incentives under measurement noise and recognize the multitask distortion.
- Construct a menu of contracts under private cost information and quantify the information rent.
- Assess when relational (repeated-game) agreements are self-enforcing.
- Draft a term sheet and risk allocation matrix, stress-test it, and negotiate it under role-based information.

### Conceptual Foundations

#### Principal–Agent Framing

In a **principal–agent relationship**, one party (the principal, often the buyer) designs the contract, and the other (the agent, often the supplier) takes actions or holds information the principal cannot fully observe. Two classic problems follow:

- **Moral hazard (hidden action):** the agent's effort, quality, or compliance effort cannot be observed directly, so pay must be tied to imperfect signals.
- **Adverse selection (hidden information):** the agent knows something relevant before contracting, such as its true cost, capacity, or reliability, and may misreport it to gain advantage.

#### Constraints Every Design Must Satisfy

| Constraint | Meaning | Test |
| --- | --- | --- |
| Participation (individual rationality, IR) | Each party must expect at least its outside option (its best alternative to the agreement) | Expected profit under the contract is at least the walk-away profit |
| Incentive compatibility (IC) | Each party's best response to the contract is the behavior the designer intends | No unilateral deviation increases the party's payoff |
| Feasibility and enforceability | Terms can be observed, verified, and enforced | The triggering quantities are measurable and contractible |
| Legality | Terms comply with competition, contract, and sector-specific rules | Reviewed by counsel before use |

#### Efficiency and Division of Surplus

Coordination determines the *size* of the total profit. Negotiation determines how it is *split*. A well-designed contract family allows a range of splits at the efficient quantity, so the parties can bargain over the division without sacrificing efficiency.

### Scenario Brief

**Company:** Calder Home Devices (fictional), a brand that sells a smart-thermostat product. Calder (the **Buyer**) sources assembled units from **Meridian Assembly** (Tier 1), which sources sensor modules from **Orion Sensors** (Tier 2), which in turn buys semiconductors from a **Tier 3** fabricator.

**Quantitative core (simplified):** To keep the mathematics tractable, the first part of the exercise merges the upstream tiers into a single **Supplier** with a unit production cost. The tier structure is restored in a later step.

| Parameter | Symbol | Value | Visibility |
| --- | --- | --- | --- |
| Retail revenue per unit sold | $p$ | 20 currency units (CU) | Public |
| Supplier unit cost | $c$ | 4 CU (Tier 1 conversion 1 plus Tier 2 production 3) | Supplier private, Buyer estimates |
| Salvage value of leftover units | $v$ | 0 CU | Public |
| Demand for the single selling season | $D$ | Uniform on [0, 1000] units | Public, but see injects |
| Selling season |  | One period, one order, long lead time | Public |
| Status-quo wholesale price | $w_0$ | 10 CU per unit | Public |

**Outside options (BATNA):** If negotiations fail, the parties fall back on the status-quo wholesale price, which gives the Buyer 2,500 CU and the Supplier 3,000 CU in expected profit (computed below).

**Assignment:** Produce the seven deliverables in the table below.

| ID | Deliverable | Description |
| --- | --- | --- |
| D1 | Interface diagnosis | Dominant incentive problem at each interface, with evidence |
| D2 | Quantitative workbook | Newsvendor benchmark, contract comparison, and acceptance ranges |
| D3 | Term sheet | Parameterized contract proposal for each interface |
| D4 | Clause draft | Key clauses in plain-language contract text |
| D5 | Risk allocation matrix | Who bears which risk and through which instrument |
| D6 | Stress-test report | Results of the disruption injects |
| D7 | Negotiation log and reflection | Offers, concessions, outcomes, and lessons |

### Exercise Format and Roles

#### Roles

| Role | Responsibility | Private information |
| --- | --- | --- |
| Buyer | Maximizes own profit subject to continuing supply | Demand forecast confidence, reservation profit |
| Tier 1 supplier | Assembly, conversion cost 1 CU per unit | Own cost, capacity |
| Tier 2 supplier | Module production, cost 3 CU per unit | Cost type (low or high), capacity |
| Legal and risk advisor | Reviews enforceability, competition-law concerns, and remedies | Contract templates |
| Observer and analyst | Records offers and computes joint efficiency | None |
| Facilitator | Runs the clock, issues injects, leads the debrief | All cards |

Groups of five to seven work well, with several parallel negotiation tables so outcomes can be compared.

#### Schedule (Approximately 6 Hours, Splittable into Two Sessions)

| Block | Duration | Activity |
| --- | --- | --- |
| 1 | 30 min | Briefing, roles, parameter cards |
| 2 | 45 min | Interface diagnosis and baseline calculations (Steps 1 to 2) |
| 3 | 60 min | Coordinating contract design and acceptance ranges (Step 3) |
| 4 | 45 min | Tier extension and incentive design (Steps 4 to 5) |
| 5 | 30 min | Private-information menu design (Step 6) |
| 6 | 60 min | Negotiation rounds with injects (Steps 7 to 9) |
| 7 | 30 min | Debrief and scoring |

### Contract Instrument Taxonomy

| Instrument | Core mechanism | Problem addressed | Typical weakness |
| --- | --- | --- | --- |
| Wholesale price | Per-unit price, buyer bears demand risk | Simplicity | Double marginalization |
| Buyback (returns) | Supplier repurchases unsold units at price $b$ | Demand risk, double marginalization | Returns logistics, buyer sales-effort distortion, return fraud |
| Revenue sharing | Buyer pays a lower wholesale price and shares a fraction of revenue | Demand risk, double marginalization | Revenue verification, buyer effort distortion |
| Two-part tariff | Per-unit price at cost plus a fixed fee | Double marginalization | Buyer bears all demand risk |
| Quantity flexibility | Buyer commits to a forecast and may adjust within a band | Forecast error | Supplier must hold flexible capacity |
| Take-or-pay or minimum commitment | Buyer pays for a minimum volume regardless | Supplier investment protection | Buyer exposed if demand falls |
| Capacity reservation (option) | Buyer pays a fee to reserve capacity and a price on exercise | Capacity scarcity, peak demand | Fee for capacity that may go unused |
| Index-linked pricing | Price adjusts with a published cost index | Input price volatility | Index basis risk, disputes over the formula |
| Performance-linked pay | Bonus or penalty tied to quality, delivery, or compliance metrics | Moral hazard | Measurement noise, gaming, multitask distortion |
| Menu of contracts | Several contract options for the supplier to choose among | Adverse selection | Information rent, complexity |
| Relational (informal) agreement | Cooperation sustained by the value of the continuing relationship | Incomplete contracts | Fragile if the horizon is short |

### Step 1: Diagnose the Interface Problem

Before choosing instruments, identify what is actually going wrong at each interface. The decision flow below sequences the diagnostic questions.

```mermaid
flowchart TD
    A[Identify interface and observed symptom] --> B{Demand risk and under-ordering from price margins?}
    B -->|yes| C[Buyback, revenue sharing, two-part tariff, or quantity flexibility]
    B -->|no| D{Hidden effort or quality?}
    D -->|yes| E[Performance-linked pay with audited metrics]
    D -->|no| F{Hidden cost or capacity information?}
    F -->|yes| G[Menu of contracts or open-book terms]
    F -->|no| H{Cost volatility or scarce capacity?}
    H -->|yes| I[Index-linked pricing or capacity reservation]
    H -->|no| J[Simple price contract plus relational terms]
    C --> K[Check participation and incentive constraints]
    E --> K
    G --> K
    I --> K
    J --> K
    K --> L[Stress test, draft clauses, and negotiate]
```

**Diagnosis worksheet (per interface)**

| Question | Evidence to collect |
| --- | --- |
| What outcome is the buyer unhappy with? | Stockouts, excess stock, late deliveries, defects, price spikes, compliance incidents |
| Who controls the lever that causes it? | Order quantity, capacity, effort, information disclosure |
| Is the lever observable and contractible? | Data, audit, third-party verification |
| Does the other party gain or lose from the current behavior? | Margin structure, risk exposure |
| What would each side do if the terms changed? | Best-response analysis |

### Step 2: Quantify the Baseline

#### The Newsvendor Benchmark

The **newsvendor model** describes a single-period decision under uncertain demand. The decision-maker chooses a quantity $Q$ before demand $D$ is known, bears an underage cost $C_u$ for each unit of unmet demand and an overage cost $C_o$ for each leftover unit, and the optimal quantity satisfies a critical ratio:

$$F(Q^{*}) = \frac{C_u}{C_u + C_o}$$

where $F$ is the cumulative distribution of demand. For demand uniform on $[0, B]$, the optimal quantity is $Q^{*} = B \times \text{critical ratio}$, and expected sales are:

$$E[\min(Q, D)] = Q - \frac{Q^2}{2B}$$

#### Centralized Benchmark

An integrated firm earns $p$ per unit sold, loses $c$ per unit produced, and recovers $v = 0$ on leftovers. Its underage cost is $p - c$ and its overage cost is $c - v$:

$$F(Q^{c}) = \frac{p - c}{p - v} = \frac{20 - 4}{20} = 0.8 \quad\Rightarrow\quad Q^{c} = 0.8 \times 1000 = 800$$

Expected sales at 800 are $800 - 800^2/2000 = 480$, so expected leftover is 320, and the centralized profit is:

$$\Pi^{c} = p \times 480 - c \times 800 = 9{,}600 - 3{,}200 = 6{,}400 \text{ CU}$$

#### Wholesale Price Contract

When the Buyer pays the Supplier a wholesale price $w$, the Buyer's underage cost is $p - w$ and the overage cost is $w - v$:

$$F(Q^{w}) = \frac{p - w}{p - v} \quad\Rightarrow\quad Q^{w} = \frac{p - w}{p - v} \times B$$

With $w = 10$: the critical ratio is $10/20 = 0.5$, so $Q^{w} = 500$ and expected sales are $500 - 125 = 375$. The Buyer earns $20 \times 375 - 10 \times 500 = 2{,}500$ CU and the Supplier earns $(10 - 4) \times 500 = 3{,}000$ CU. Total profit is 5,500 CU, which is 85.9% of the centralized profit. The 900 CU gap is the **double marginalization loss**.

If the Supplier were free to choose $w$ to maximize its own profit, then for $v = 0$ and uniform demand it would maximize $(w - c)(p - w)$, giving $w = (p + c)/2 = 12$. That price induces $Q = 400$, a Supplier profit of 3,200 CU, a Buyer profit of 1,600 CU, and a total of 4,800 CU (75% efficiency). Raising the price shifts surplus to the Supplier while shrinking the total.

#### Computation: Comparing Contracts

```python
P, C, V, B = 20.0, 4.0, 0.0, 1000.0   # retail price, supplier cost, salvage, demand upper bound

def sales(q):
    return q - q * q / (2 * B)         # E[min(Q, D)] for D ~ U[0, B]

def first_best():
    q = (P - C) / (P - V) * B
    s = sales(q)
    return q, P * s + V * (q - s) - C * q

def wholesale(w):
    q = (P - w) / (P - V) * B
    s = sales(q)
    return q, P * s + V * (q - s) - w * q, (w - C) * q

def buyback(w, b):
    q = (P - w) / (P - b) * B
    s = sales(q)
    left = q - s
    return q, P * s + b * left - w * q, (w - C) * q - (b - V) * left

def revenue_share(w_r, phi):           # assumes V = 0; buyer keeps fraction phi of revenue
    q = (phi * P - w_r) / (phi * P) * B
    s = sales(q)
    return q, phi * P * s - w_r * q, (1 - phi) * P * s + (w_r - C) * q

q0, pi0 = first_best()
print(f"{'Centralized benchmark':<28} Q={q0:>5.0f}  total={pi0:>7.0f}")
rows = [("Wholesale w=10", wholesale(10)),
        ("Wholesale w=12", wholesale(12)),
        ("Buyback w=12 b=10", buyback(12, 10)),
        ("Revenue share w=2 phi=0.5", revenue_share(2, 0.5))]
for name, (q, bp, sp) in rows:
    print(f"{name:<28} Q={q:>5.0f}  buyer={bp:>6.0f}  supplier={sp:>6.0f}  efficiency={(bp + sp) / pi0:>6.1%}")
```

**Output**



```
Centralized benchmark        Q=  800  total=   6400
Wholesale w=10               Q=  500  buyer=  2500  supplier=  3000  efficiency= 85.9%
Wholesale w=12               Q=  400  buyer=  1600  supplier=  3200  efficiency= 75.0%
Buyback w=12 b=10            Q=  800  buyer=  3200  supplier=  3200  efficiency=100.0%
Revenue share w=2 phi=0.5    Q=  800  buyer=  3200  supplier=  3200  efficiency=100.0%
```

Comparing the second and third rows reveals the central lesson: with the same wholesale price of 12 CU, adding a buyback of 10 CU doubles the Buyer's profit (1,600 to 3,200 CU) while the Supplier's profit is unchanged at 3,200 CU. The buyback makes the Buyer willing to order the efficient quantity, so the pie grows enough to benefit both sides.

### Step 3: Design Coordinating Contracts

#### Buyback Contract

With a buyback price $b$, the Supplier repurchases each unsold unit at $b$. The Buyer's underage cost is $p - w$ and its overage cost is $w - b$:

$$F(Q) = \frac{p - w}{p - b}$$

Coordination requires this ratio to equal the centralized ratio $(p - c)/p$ (with $v = 0$). Solving for $b$ gives:

$$b = \frac{p\,(w - c)}{p - c}$$

With $p = 20$ and $c = 4$, this is $b = 1.25\,(w - 4)$. Under this relationship the Supplier's share of the 6,400 CU total is $\lambda = (w - c)/(p - c)$, so the wholesale price $w$ acts as the **dial that divides the surplus**.

#### Revenue-Sharing Contract

The Buyer pays a reduced wholesale price $w_r$ and keeps a fraction $\phi$ of its revenue, passing the remaining $1 - \phi$ to the Supplier. The Buyer's underage cost is $\phi p - w_r$ and its overage cost is $w_r$ (for $v = 0$). The critical ratio equals $(\phi p - w_r)/(\phi p)$. Setting it equal to $(p - c)/p$ gives the coordinating condition:

$$w_r = \phi\, c$$

The Buyer's share of total profit equals $\phi$. With $\phi = 0.5$, $w_r = 2$, each side earns 3,200 CU.

#### Two-Part Tariff

The Supplier sells at marginal cost ($w = c = 4$) and charges a fixed fee $F$. The Buyer faces the true cost of each unit, so it orders $Q = 800$ and earns $6{,}400 - F$. Coordination holds for any $F$, and the Supplier earns exactly $F$. This contract places all demand risk on the Buyer, which may be unacceptable if the Buyer is risk-averse or capital-constrained.

#### Zone of Possible Agreement

Each party must receive at least its outside option under the status-quo wholesale contract (Buyer 2,500 CU, Supplier 3,000 CU). The share dial must therefore satisfy:

- Supplier: $\lambda \times 6{,}400 \ge 3{,}000$, so $\lambda \ge 0.46875$.
- Buyer: $(1 - \lambda) \times 6{,}400 \ge 2{,}500$, so $\lambda \le 0.609375$.

```python
P, C = 20.0, 4.0
total, buyer0, supplier0 = 6400.0, 2500.0, 3000.0
w_min = C + (supplier0 / total) * (P - C)
w_max = C + (1 - buyer0 / total) * (P - C)
for w in (w_min, 12.0, w_max):
    b = P * (w - C) / (P - C)
    share = (w - C) / (P - C)
    print(f"w={w:>6.3f}  b={b:>7.4f}  supplier={share * total:>6.0f}  buyer={(1 - share) * total:>6.0f}")
```

**Output**



```
w=11.500  b= 9.3750  supplier=  3000  buyer=  3400
w=12.000  b=10.0000  supplier=  3200  buyer=  3200
w=13.750  b=12.1875  supplier=  3900  buyer=  2500
```

Every coordinating buyback contract with $w$ between 11.5 and 13.75 CU (and $b$ set by the formula) makes both parties at least as well off as the status quo. For revenue sharing, the corresponding range is $0.390625 \le \phi \le 0.53125$. The two-part tariff works for fixed fees from 3,000 to 3,900 CU. The negotiation is then purely about the split, and joint efficiency is already secured.

#### Comparing Coordinating Contracts

| Contract | Demand risk borne by | Administrative burden | Main weakness |
| --- | --- | --- | --- |
| Buyback | Shared (Supplier absorbs leftover cost) | Returns handling, verification of unsold units | Reduces the Buyer's incentive to sell hard. Return fraud |
| Revenue sharing | Shared | Revenue audit and reporting | Buyer's margin share falls, which can weaken sales effort. Revenue misreporting |
| Two-part tariff | Buyer | Low | Buyer may refuse the risk. Fixed fee needs justification |
| Quantity flexibility | Shared, within the band | Forecast process and band tracking | Supplier needs flexible capacity |

**Key Points**

- In the single-period newsvendor setting with risk-neutral parties, buyback and revenue-sharing contracts can coordinate for any demand distribution. This result is derived under stylized assumptions (one period, a single order, no demand-dependent effort, no capacity limit) and may not carry over unchanged to real settings.
- A coordinating contract is *parameter-specific*. If the cost $c$ changes, the formula for $b$ or $w_r$ changes, and fixed terms stop coordinating. This motivates the index-linked and review clauses discussed below.

### Step 4: Extending the Design Across Tiers

#### Contract Interfaces in a Three-Interface Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Contract Interfaces Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Contract Interfaces Across Tiers (svg_diagram)</text>
<rect x="40" y="50" width="110" height="50" rx="6" fill="#e8c4c4" stroke="#8a2a2a" />
<text x="95" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier 3</text>
<rect x="240" y="50" width="110" height="50" rx="6" fill="#f3dcc8" stroke="#a0602a" />
<text x="295" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier 2</text>
<rect x="440" y="50" width="110" height="50" rx="6" fill="#dcebd6" stroke="#4a7a3a" />
<text x="495" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier 1</text>
<rect x="640" y="50" width="110" height="50" rx="6" fill="#d6e4f0" stroke="#2f5d8a" />
<text x="695" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Buyer</text>
<line x1="150" y1="68" x2="238" y2="68" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<line x1="350" y1="68" x2="438" y2="68" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<line x1="550" y1="68" x2="638" y2="68" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<line x1="238" y1="86" x2="150" y2="86" stroke="#a03030" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrG)" />
<line x1="438" y1="86" x2="350" y2="86" stroke="#a03030" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrG)" />
<line x1="638" y1="86" x2="550" y2="86" stroke="#a03030" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrG)" />
<line x1="195" y1="100" x2="195" y2="140" stroke="#555555" />
<line x1="395" y1="100" x2="395" y2="140" stroke="#555555" />
<line x1="595" y1="100" x2="595" y2="140" stroke="#555555" />
<rect x="100" y="140" width="190" height="110" rx="6" fill="#f6f6f6" stroke="#555555" />
<text x="195" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Tier 3 to Tier 2</text>
<text x="195" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Index-linked pricing</text>
<text x="195" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Volume commitment bands</text>
<text x="195" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Due diligence flow-down</text>
<rect x="300" y="140" width="190" height="110" rx="6" fill="#f6f6f6" stroke="#555555" />
<text x="395" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Tier 2 to Tier 1</text>
<text x="395" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Capacity reservation fee</text>
<text x="395" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Open-book cost sharing</text>
<text x="395" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cascaded quality terms</text>
<rect x="500" y="140" width="190" height="110" rx="6" fill="#f6f6f6" stroke="#555555" />
<text x="595" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Tier 1 to Buyer</text>
<text x="595" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Buyback or revenue sharing</text>
<text x="595" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Quantity flexibility band</text>
<text x="595" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Quality bonus and malus</text>
<text x="380" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solid arrows: goods · Dashed arrows: payments and information</text>
<text x="380" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Terms must be cascaded so that incentives agree at every interface</text>
<text x="380" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Instrument examples are illustrations, chosen per diagnosed problem</text>
</svg>

#### Margin Stacking

Suppose Tier 2 (cost 3 CU) sells to Tier 1 at price $w_2$, and Tier 1 (conversion cost 1 CU) sells to the Buyer at price $w_1$. The Buyer's effective unit cost is $w_1$, so it orders $Q = (p - w_1)/p \times 1000$, regardless of how the margin $w_1 - c$ is split between the two upstream firms.

| Case | $w_2$ | $w_1$ | Order $Q$ | Buyer profit | Tier 1 profit | Tier 2 profit | Total | Efficiency |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Moderate margins | 6 | 10 | 500 | 2,500 | 1,500 | 1,500 | 5,500 | 85.9% |
| Higher margins | 7 | 12 | 400 | 1,600 | 1,600 | 1,600 | 4,800 | 75.0% |

Check for the first row: Tier 1 earns $(10 - 6 - 1) \times 500 = 1{,}500$ CU and Tier 2 earns $(6 - 3) \times 500 = 1{,}500$ CU. In the second row: Tier 1 earns $(12 - 7 - 1) \times 400 = 1{,}600$ CU and Tier 2 earns $(7 - 3) \times 400 = 1{,}600$ CU.

The total profit depends only on the *final price the Buyer faces*, not on how the margin is divided upstream. Each additional tier that adds its own margin makes it harder to reach a Buyer-facing price low enough for efficient ordering. This is double marginalization compounded across tiers.

#### Cascading Principle

A coordinating contract at the Buyer–Tier 1 interface fixes the Buyer's ordering incentive. It does not automatically fix incentives *behind* Tier 1:

- If the Buyer returns unsold units to Tier 1 under a buyback, but Tier 1 cannot pass the return to Tier 2, then Tier 1 absorbs the leftover cost and its own ordering and capacity decisions may distort.
- If Tier 1's contract with Tier 2 is a price-only contract, Tier 2 may still under-provide capacity or over-price.

The design rule is that **each decision-maker should face the marginal economics of the chain as a whole** (underage cost equal to the chain's unit margin and overage cost equal to the chain's unit loss). In practice this means:

1. Pass through risk-sharing terms (returns, flexibility bands, revenue sharing) with equivalent adjustment at each tier, or restructure so that the Buyer contracts directly or tri-laterally for critical components.
2. Use open-book arrangements where margins are visible, so the Buyer can check the stack.
3. Flow down quality, due diligence, and audit obligations explicitly, since a Tier 1 clause does not bind Tier 2 unless the Tier 1 contract passes it on.
4. Where Tier 2 is a critical or concentrated source, consider a direct agreement (such as a capacity reservation or tripartite arrangement) even though Tier 2 is not the Buyer's immediate supplier.

### Step 5: Incentives for Effort, Quality, and Sustainability

#### The Linear Incentive Model

Suppose the Supplier's effort $e$ is not observable. A measurable outcome $x = e + \varepsilon$ (for example, a defect-reduction score) is observable, where $\varepsilon \sim N(0, \sigma^2)$ is noise. The Supplier incurs an effort cost $k e^2/2$ and has constant absolute risk aversion $r$. The Buyer pays $\alpha + \beta x$, where $\beta$ is the incentive intensity.

The Supplier's best-response effort is $e^{*} = \beta/k$. The joint-surplus-maximizing intensity for this setting (Holmström–Milgrom linear model) is:

$$\beta^{*} = \frac{1}{1 + r\,k\,\sigma^{2}}$$

With $r = 0.5$ and $k = 2$ (so $rk = 1$), the result is $\beta^{*} = 1/(1 + \sigma^2)$.

| Measurement noise $\sigma^2$ | Optimal $\beta^{*}$ | Induced effort $e^{*} = \beta^{*}/k$ |
| --- | --- | --- |
| 0 (perfect measure) | 1.00 | 0.50 |
| 1 | 0.50 | 0.25 |
| 4 | 0.20 | 0.10 |
| 9 | 0.10 | 0.05 |

**Interpretation:** The noisier the metric, the weaker the incentive should be, because strong pay tied to a noisy signal exposes a risk-averse supplier to randomness it cannot control, and the supplier demands compensation for that risk. If the Supplier is risk-neutral (or $\sigma^2 = 0$), the optimum is $\beta = 1$: the Supplier becomes the full residual claimant on the outcome. Real-world numbers depend on how risk aversion and noise are measured and are usually estimated roughly. [Inference]

#### Design Rules from the Theory

- **Informativeness principle:** Pay should depend on any measure that is informative about effort, and net out risks beyond the supplier's control (for example, index-linked adjustments for input prices).
- **Multitask distortion:** If the Supplier allocates effort between a measurable task (unit cost, delivery speed) and an unmeasurable one (durability, safety, labor conditions), strong rewards on the measurable task divert effort from the other. Weaken the incentive on the measurable dimension, measure the neglected dimension, or add non-monetary controls.
- **Gaming and manipulation:** Metrics that the Supplier can influence without improving real performance (for example, selective sampling) need independent verification.
- **Asymmetry:** Penalty-only schemes can push suppliers to hide problems. Combining modest penalties with support (capacity building, joint problem-solving) tends to surface issues earlier. [Inference] Evidence on the relative effectiveness of schemes varies by setting.

#### Sustainability and Compliance Incentives

For sustainability, human rights, or environmental performance, the same logic applies with sharper measurement problems, since audits at deep tiers are noisy and conditions are often concealed.

| Instrument | Use | Caution |
| --- | --- | --- |
| Price premium or volume preference for verified performance | Rewards improvement | Premium must be large enough to cover compliance cost |
| Shared investment in upgrades | Aligns long-term interests | Needs milestones and verification |
| Graduated remedies (corrective action plan, then reduced volume, then suspension) | Proportionate response | Abrupt termination can harm workers. Use responsible-exit practice |
| Flow-down clauses and audit rights | Extends obligations to sub-tiers | Enforceability depends on privity and local law |
| Cost-sharing for remediation | Avoids penalizing disclosure | Needs cost verification |

### Step 6: Private Information and Menus of Contracts

#### Setting

The Supplier knows its unit cost type, either low ($\theta_L = 2$) or high ($\theta_H = 4$), each with probability 0.5. The Buyer does not. The Buyer's value from quantity $q$ is $V(q) = a q - q^2/2$ with $a = 10$. The Supplier's profit from a payment $t$ and quantity $q$ is $t - \theta q$.

**Full-information benchmark:** the Buyer would set marginal value equal to cost, $a - q = \theta$, giving $q_L = 8$ and $q_H = 6$, and pay exactly the cost ($t_L = 16$, $t_H = 24$).

**Why that fails under private information:** If the Buyer offers the cost-covering contract for each type and lets the Supplier choose, the low-cost type picks the high-cost type's contract. It receives 24 CU for producing 6 units at a true cost of 12 CU, which yields 12 CU in profit. The Buyer then pays 24 CU for 6 units from everyone.

**Second-best menu:** The Buyer designs a menu in which the low-cost type is just indifferent between its own contract and the high-cost type's contract (its **information rent**), and the high-cost type earns zero. The standard solution leaves the efficient (low-cost) type's quantity undistorted and distorts the inefficient type's quantity downward:

$$q_L = a - \theta_L = 8 \qquad q_H = a - \theta_H - \frac{\nu}{1 - \nu}\,(\theta_H - \theta_L)$$

where $\nu = 0.5$ is the probability of the low-cost type. This gives $q_H = 10 - 4 - 1 \times 2 = 4$. The low-cost type's rent is $(\theta_H - \theta_L)\,q_H = 2 \times 4 = 8$, so the payments are $t_H = 4 \times 4 = 16$ and $t_L = 2 \times 8 + 8 = 24$.

```python
a, thL, thH, nu = 10.0, 2.0, 4.0, 0.5
V = lambda q: a * q - q * q / 2
utility = lambda t, q, th: t - th * q

# Full-information benchmark
qL_fb, qH_fb = a - thL, a - thH
full_info = nu * (V(qL_fb) - thL * qL_fb) + (1 - nu) * (V(qH_fb) - thH * qH_fb)

# Naive menu: cost-covering payments for first-best quantities, so L mimics H
tH_n = thH * qH_fb
naive = V(qH_fb) - tH_n                 # both types end up on H's contract

# Second-best menu
qH_sb = a - thH - (nu / (1 - nu)) * (thH - thL)
qL_sb = qL_fb
rent = (thH - thL) * qH_sb
tH_sb = thH * qH_sb
tL_sb = thL * qL_sb + rent
sb = nu * (V(qL_sb) - tL_sb) + (1 - nu) * (V(qH_sb) - tH_sb)

# Incentive compatibility checks for the second-best menu
assert utility(tL_sb, qL_sb, thL) >= utility(tH_sb, qH_sb, thL)   # L prefers or is indifferent to its own item
assert utility(tH_sb, qH_sb, thH) >= utility(tL_sb, qL_sb, thH)   # H prefers its own item

print(f"Full information          buyer profit = {full_info:.1f}")
print(f"Naive menu (L mimics H)   buyer profit = {naive:.1f}  L rent = {utility(tH_n, qH_fb, thL):.1f}")
print(f"Second-best menu          buyer profit = {sb:.1f}  qL={qL_sb:.1f} tL={tL_sb:.1f}  qH={qH_sb:.1f} tH={tH_sb:.1f}")
print(f"Cost of private information = {full_info - sb:.1f}")
```

**Output**



```
Full information          buyer profit = 25.0
Naive menu (L mimics H)   buyer profit = 18.0  L rent = 12.0
Second-best menu          buyer profit = 20.0  qL=8.0 tL=24.0  qH=4.0 tH=16.0
Cost of private information = 5.0
```

**Interpretation**

- The best the Buyer can do under private information is 20 CU in expected profit, against 25 CU with full information. The 5 CU gap is the cost of not knowing the Supplier's cost.
- A well-designed menu beats the naive approach (20 against 18 CU) by letting the Supplier reveal its type through its choice.
- The high-cost type's quantity is cut from 6 to 4 units, because reducing it lowers the rent the low-cost type can claim.
- Practical equivalents of the menu include tiered volume-price schedules, optional cost-plus versus fixed-price choices, and open-book audits that reduce the information gap directly. Verification (such as should-cost modeling or audited cost data) shrinks the rent but has its own cost.

### Step 7: Relational Contracts and Repeated Interaction

Formal contracts are incomplete: they cannot specify every contingency or verify every action. **Relational contracts** are informal agreements sustained by the value of the continuing relationship. Each side cooperates because defection would end future gains.

For a trigger strategy in which any deviation causes permanent reversion to the baseline contract, cooperation is self-enforcing if the discount factor $\delta$ satisfies:

$$\pi_{dev} + \frac{\delta}{1 - \delta}\,\pi_{pun} \le \frac{\pi_{coop}}{1 - \delta} \quad\Longleftrightarrow\quad \delta \ge \frac{\pi_{dev} - \pi_{coop}}{\pi_{dev} - \pi_{pun}}$$

**Example:** The Supplier's cooperative payoff is 3,200 CU per period (coordinated contract), a one-time deviation (for example, diverting capacity to a spot buyer or cutting quality) pays 3,800 CU, and the punishment payoff after reversion to the price-only contract is 3,000 CU per period:

$$\delta \ge \frac{3{,}800 - 3{,}200}{3{,}800 - 3{,}000} = \frac{600}{800} = 0.75$$

The discount factor $\delta$ reflects both time preference and the probability that the relationship continues. A supplier that expects the buyer to switch sources soon has a low effective $\delta$ and finds defection attractive. Practical implications:

- Longer contract horizons, volume visibility, and switching costs for the buyer raise $\delta$.
- Making the punishment more costly to the deviator (for example, reputation effects across a buyer's other suppliers) lowers the required $\delta$.
- Relational terms complement formal contracts. They are weak where verification is possible but relationships are short and transactional.
- [Inference] Self-enforcing agreements tend to be fragile when shocks make the immediate gain from deviation large, such as during a shortage.

### Step 8: Operational Terms and Clause Library

#### Clause Library

| Clause family | Purpose | Design considerations |
| --- | --- | --- |
| Price and adjustment | Set the price and how it changes | Index selection, lag, collars (limits), review triggers |
| Volume and forecast | Allocate demand risk | Commitment band, frozen window, rolling forecast obligations |
| Capacity | Secure availability | Reservation fee, exercise price, release dates |
| Quality | Allocate defect cost | Acceptance criteria, cost-of-poor-quality sharing, inspection rights |
| Delivery | Align timing | On-time targets, liquidated damages within reasonable limits |
| Inventory and returns | Assign leftover risk | Return window, condition, verification, handling costs |
| Information sharing | Reduce uncertainty | Forecast data, disruption notice, sub-tier disclosure |
| Compliance and due diligence | Control adverse impacts | Code of conduct, audit rights, corrective action, flow-down to sub-tiers |
| Intellectual property | Allocate rights in designs and data | Ownership, license scope, protection |
| Disruption and force majeure | Allocate extraordinary events | Definitions, notice, mitigation duty, allocation of scarce supply |
| Termination and step-in | Manage exit | Cause, cure period, transition support, step-in rights for critical suppliers |
| Dispute resolution | Resolve conflicts | Escalation ladder, mediation or arbitration, governing law |

Competition and sector rules may restrict some terms (for example, exclusivity, minimum resale prices, and information sharing between competitors). Involve counsel on such clauses.

#### Risk Allocation Matrix Template

| Risk | Typical allocation principle | Instrument |
| --- | --- | --- |
| Demand forecast error | Party best able to forecast, or share | Flexibility band, buyback |
| Input price volatility | Pass through documented index moves, share the residual | Index clause with collar |
| Capacity shortage | Party that benefits from availability pays for it | Reservation fee |
| Quality defect | Party that controls the process | Warranty, cost-of-poor-quality sharing |
| Delivery delay | Party that controls the lead time | Liquidated damages, expedite cost allocation |
| Supplier insolvency | Buyer mitigates with monitoring and alternatives | Financial triggers, step-in rights |
| Regulatory or human rights non-compliance | Shared duty with flow-down | Audit rights, corrective plans, remediation cost split |
| Extraordinary events | Defined list, proportional relief | Force majeure with allocation rules |

#### Payment Terms as a Hidden Price

Payment timing transfers financing cost. A common early-payment discount of 2% if paid within 10 days (otherwise due in 30 days), written "2/10 net 30", has an annualized cost to the payer who forgoes the discount of approximately:

$$\frac{d}{1 - d} \times \frac{365}{N - n} = \frac{0.02}{0.98} \times \frac{365}{20} \approx 0.372$$

or about 37.2% per year. Terms that look small per invoice can represent a large implicit financing charge, so payment terms must be evaluated together with the price. Long payment terms imposed on small upstream suppliers can also raise their financing cost and operational risk.

### Step 9: Stress Tests and Injects

The facilitator introduces injects after the first negotiated agreement. Teams recompute the outcome and decide whether to renegotiate.

| # | Inject | Analytic response | What it tests |
| --- | --- | --- | --- |
| 1 | Supplier cost rises from 4 to 5 CU | The efficient order falls to $Q = 0.75 \times 1000 = 750$. Under the buyback with $w = 12$, the coordinating $b$ becomes $20 \times 7 / 15 \approx 9.33$. Keeping $b = 10$ keeps the order at 800, so the chain over-produces | Parameter-specific coordination, need for review or index clauses |
| 2 | Tier 2 capacity is capped at 600 units | The coordinated quantity is limited to 600. Expected sales are $600 - 180 = 420$, chain profit is $8{,}400 - 2{,}400 = 6{,}000$ CU, a 6.25% loss from 6,400 | Capacity risk, reservation and allocation terms |
| 3 | The Buyer's demand forecast doubles in range | The coordinating quantity scales with the upper bound of demand, so verify that capacity and credit can support the larger order | Robustness of coordination to demand distribution, capacity reality |
| 4 | Tier 2 reveals it is the high-cost type | Re-run the menu design and renegotiate the quantity and payment | Adverse selection and disclosure incentives |
| 5 | The Buyer's returns exceed expected leftovers by a wide margin | Verification, return windows, and audit rights determine who bears the excess | Buyback abuse and verification |
| 6 | A labor-rights incident is found at Tier 3 | Apply audit rights, corrective action plan, remediation cost split, and responsible-exit considerations | Flow-down enforceability, remedy allocation |

### Negotiation Protocol and Scoring

#### Protocol

1. **Preparation (10 minutes).** Each role reads its private card (outside option, cost, risk attitude) and drafts an opening position.
2. **Round 1: Price only (15 minutes).** Negotiate $w$ alone. Record the outcome and total efficiency.
3. **Round 2: Richer terms (25 minutes).** Add buyback, revenue sharing, or a two-part tariff. Parties may combine instruments.
4. **Round 3: Quality and compliance terms (20 minutes).** Add an incentive scheme and flow-down obligations.
5. **Round 4: Injects (20 minutes).** Respond to two injects chosen by the facilitator.
6. **Settlement.** Record the final term sheet signed by all parties, or document the walk-away.

#### Scoring

| Component | Weight | Measure |
| --- | --- | --- |
| Joint efficiency | 40 | Total profit divided by the centralized benchmark |
| Surplus above outside option | 30 | Own profit minus own outside option, divided by the total surplus available |
| Feasibility and enforceability | 15 | Terms are measurable, verifiable, and legally plausible |
| Robustness | 15 | Performance under the injects |

Rewarding joint efficiency prevents teams from "winning" by destroying value, and the surplus component gives each role a reason to push for a favorable split.

### Deliverables and Assessment Rubric

| Criterion | Weight | Excellent performance |
| --- | --- | --- |
| Interface diagnosis | 10 | Correctly identifies the dominant problem at each interface with evidence |
| Quantitative accuracy | 20 | Correct benchmark, contract computations, acceptance ranges, and sensitivity analysis |
| Contract design quality | 20 | Instruments match the diagnosed problem, parameters satisfy participation and incentive constraints |
| Tier extension and cascade | 10 | Recognizes margin stacking and specifies how terms flow down or are replicated |
| Incentive and information design | 15 | Intensity matches measurement noise, handles multitasking, uses a menu or verification where needed |
| Clause drafting and risk allocation | 10 | Clear, enforceable terms and a complete risk matrix |
| Stress testing | 10 | Correctly recomputes outcomes and proposes adjustments |
| Negotiation conduct and reflection | 5 | Constructive behavior, honest use of information, insightful debrief |

### Common Pitfalls

- **Optimizing the split before the size.** Teams that fight over price without first checking whether the contract induces the efficient quantity waste value.
- **Ignoring participation constraints.** A contract that coordinates but leaves one party below its outside option will not be signed or will not hold.
- **Treating coordination results as general.** The clean results derive from a single-period, risk-neutral, stylized model. Multi-period dynamics, risk aversion, capacity limits, and effort effects change the optimal design.
- **Unverifiable triggers.** Terms tied to quantities that only one party observes (returns, revenue, quality) need verification mechanisms.
- **Metric fixation.** Strong incentives on a narrow metric can damage unmeasured dimensions such as safety, durability, or labor conditions.
- **Stopping at Tier 1.** Fixing the first interface while leaving deeper interfaces misaligned leaves the largest risks unmanaged.
- **Static parameters.** Contracts calibrated to one cost or demand level can lose their coordinating property when conditions change. Include review triggers or index links.
- **Overlooking legal limits.** Exclusivity, resale price terms, and certain information exchanges may raise competition-law concerns. Penalty levels may also be restricted in some jurisdictions. Consult qualified counsel.
- **Relying on goodwill alone.** Relational terms are valuable, but they do not replace verifiable formal terms where relationships are short or shocks are large.

**Conclusion**

Contract and incentive design turns the abstract idea of "aligning the supply chain" into specific, testable terms. The sequence in this exercise starts from the interface problem, quantifies the loss from a price-only contract (900 CU, or 14.1% of the 6,400 CU centralized profit in the scenario), and designs coordinating instruments whose parameters leave room to divide the surplus. It then extends the analysis to multiple tiers, noisy performance metrics, private cost information, and repeated interaction. The strongest solutions state their assumptions, verify participation and incentive constraints numerically, and stress-test the terms against cost, capacity, and compliance shocks. Because enforceability, legal limits, and real behavior vary across jurisdictions and relationships, treat every parameter and result as a teaching illustration to be recalibrated with local data and legal advice.

**Related Topics**

- Newsvendor model and supply chain coordination theory
- Buyback, revenue-sharing, and quantity flexibility contracts
- Principal–agent theory, moral hazard, and adverse selection
- Mechanism design and screening contracts
- Multitask incentive problems and performance measurement
- Relational contracting and repeated-game cooperation
- Capacity reservation and option contracts
- Index-linked pricing and cost pass-through clauses
- Supplier due diligence flow-down and remediation cost allocation
- Negotiation analysis, outside options, and zone of possible agreement