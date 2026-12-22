## Make Versus Buy Decision Frameworks


### Overview

The **make-versus-buy decision** (also called the make-or-buy, sourcing, or vertical scope decision) determines whether a firm performs an activity or produces an input inside its own boundary (**make**) or acquires it from an external party (**buy**). Between these poles sit hybrid arrangements such as long-term partnerships, joint ventures, and tapered integration.

The decision is central to supply chain architecture because it sets the **tier structure**. A *tier* is a supplier's position relative to a focal firm: Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1 suppliers, and so on upstream.

- Each **buy** creates an external link and adds a tier, so a contract replaces an internal handoff.
- Each **make** collapses tiers into one organization and replaces an external transaction with an internal one.

No single framework settles the question. Cost analysis, governance theory, capability theory, product architecture, strategic portfolio analysis, and risk analysis each capture a different part of it, and a robust decision combines them.

**Key Points**

- Make versus buy is a spectrum of governance choices, not a binary switch.
- The unit of analysis is an activity, component, or process, not an entire product or firm.
- Ownership and control are different. Contracts and standards can create control without ownership, and ownership does not guarantee performance.
- Frameworks answer different questions (Which is cheaper? Which governance minimizes hold-up risk? Where does competitive advantage reside?), so they should be sequenced rather than treated as substitutes.
- Outsourced capabilities can be difficult and slow to rebuild, so the decision is partly irreversible.

### Core Vocabulary and the Sourcing Spectrum

| Term | Meaning |
| --- | --- |
| Make (insourcing) | Produce or perform the activity within the firm's legal and managerial boundary |
| Buy (outsourcing) | Acquire the input or service from an independent firm |
| Vertical integration | Ownership of successive stages of a value chain |
| Backward integration | Integration toward upstream suppliers (for example, a manufacturer making its own components) |
| Forward integration | Integration toward downstream customers or distribution |
| Tapered integration | Simultaneously making part of the requirement and buying the remainder |
| Asset specificity | The degree to which an investment loses value when redeployed outside a particular relationship |
| Hold-up | Opportunistic renegotiation by one party after the other has made a relationship-specific investment |
| Core competence | A bundle of skills and technologies that underpins competitive advantage across products and markets |

#### How Make or Buy Reshapes the Tier Structure

| Choice | Effect on tiers | Effect on relationships | Effect on risk exposure |
| --- | --- | --- | --- |
| Make (backward integrate to a Tier-2 activity) | Removes a tier and merges Tier-1 and Tier-2 functions | Fewer external contracts, more internal coordination | Direct capital and utilization risk, less supplier dependence |
| Buy a module from Tier-1 | Adds a Tier-1 link and hides the sub-tier | One contract covers many components | Dependence on Tier-1, reduced visibility into sub-tiers |
| Buy components and assemble in-house | Several Tier-1 links with the focal firm integrating | More interfaces to manage | More control, more coordination effort |
| Direct a Tier-2 source (a "directed buy") | Focal firm contracts or specifies at Tier-2 while Tier-1 assembles | Control crosses tiers without ownership | Requires monitoring and triadic coordination |

### Landscape of Decision Frameworks

| Framework | Central question | Key variables | Strength | Blind spot |
| --- | --- | --- | --- | --- |
| Cost and economic analysis | Which option costs less over the relevant horizon? | Volume, fixed and variable cost, capital, overhead, price | Quantitative, transparent | Treats supplier price as stable and ignores strategic effects |
| Transaction cost economics (TCE) | Which governance structure minimizes production plus transaction cost? | Asset specificity, uncertainty, frequency | Explains when hold-up risk justifies integration | Underweights capabilities and dynamics |
| Capability and core competence | Where does competitive advantage reside, and who holds the capability? | Value, rarity, inimitability, supplier capability | Protects strategic knowledge | Hard to measure, can be applied too loosely |
| Product architecture and appropriability | Does the product's structure or IP regime require tight control? | Modularity, interface stability, imitability, complementary assets | Links engineering to sourcing | Requires technical detail |
| Strategic portfolio matrices | How should the item be classified for triage? | Strategic importance, supply risk, supplier capability | Fast, communicable | Coarse, subjective |
| Multi-criteria scoring | How can heterogeneous criteria be combined? | Weights, scores | Handles qualitative factors | Weights and scores are subjective |
| Risk and option value | How exposed and how flexible is each option? | Disruption probability and loss, reversibility | Surfaces downside and flexibility | Probabilities are hard to estimate |

### Cost and Economic Frameworks

#### Relevant Cost Principle

Only costs that **differ between alternatives** belong in the comparison. Costs that continue regardless of the decision (sunk costs and unavoidable allocated overhead) are excluded, and **opportunity costs** (such as the next-best use of capacity or capital) are included.

| Cost element | Make side | Buy side |
| --- | --- | --- |
| Materials and direct labor | Include | Embedded in price |
| Variable overhead | Include | Not applicable |
| Incremental fixed cost (new equipment, dedicated supervision) | Include, annualized | Not applicable |
| Capital charge on investment | Include | Include for supplier-specific tooling you fund |
| Purchase price | Not applicable | Include |
| Freight, duties, tariffs, inbound handling | Typically small | Include |
| Pipeline and safety inventory | Smaller | Include, since longer lead times raise carrying cost |
| Quality inspection, returns, rework | Include internal scrap | Include incoming inspection and claims |
| Supplier qualification, audits, contract administration | Not applicable | Include |
| Expected disruption cost | Include (utilization, outage risk) | Include (supplier failure, delay) |
| Allocated fixed overhead that continues either way | Exclude | Exclude |
| Sunk cost of existing equipment | Exclude | Exclude |

#### Total Cost of Ownership

**Total cost of ownership (TCO)** accumulates every cost attributable to acquiring and using an input over its life, not just the purchase price. Per-unit cost at annual volume $Q$:

$$c_{make}(Q)=v_m+\frac{F_m}{Q}\qquad c_{buy}(Q)=p+t+\frac{F_b}{Q}$$

where $v_m$ is the in-house variable cost per unit, $F_m$ is avoidable fixed cost plus capital charge, $p$ is the supplier's unit price, $t$ is all other per-unit buy-side cost (freight, duties, inventory, quality, expected disruption), and $F_b$ is fixed buy-side cost (qualification, management, tooling).

If an investment $I$ is financed at rate $r$ over $n$ years, its annualized capital charge is

$$I\cdot\frac{r}{1-(1+r)^{-n}}$$

and belongs in $F_m$.

#### Break-Even Volume

Equating total costs gives the volume above which making is cheaper:

$$Q^*=\frac{F_m-F_b}{(p+t)-v_m}$$

This applies when $F_m>F_b$ and $(p+t)>v_m$. Making is cheaper when $Q>Q^*$ and buying is cheaper when $Q<Q^*$. If one option has both lower fixed and lower variable cost, it dominates and no break-even exists.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>Make Versus Buy Break-Even Cost Curves (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" rx="10" fill="#f8f9fb" stroke="#d0d5dd" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Make Versus Buy Break-Even Cost Curves (svg_diagram)</text>
<line x1="100" y1="46" x2="130" y2="46" stroke="#ea580c" stroke-width="3" />
<text x="136" y="50" font-family="sans-serif" font-size="12" fill="#1f2937">Make: 600,000 + 11.50 per unit</text>
<line x1="380" y1="46" x2="410" y2="46" stroke="#4f46e5" stroke-width="3" />
<text x="416" y="50" font-family="sans-serif" font-size="12" fill="#1f2937">Buy: 60,000 + 15.00 per unit</text>
<line x1="80" y1="250" x2="680" y2="250" stroke="#e5e7eb" stroke-width="1" />
<line x1="80" y1="200" x2="680" y2="200" stroke="#e5e7eb" stroke-width="1" />
<line x1="80" y1="150" x2="680" y2="150" stroke="#e5e7eb" stroke-width="1" />
<line x1="80" y1="100" x2="680" y2="100" stroke="#e5e7eb" stroke-width="1" />
<line x1="80" y1="300" x2="680" y2="300" stroke="#475467" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="300" stroke="#475467" stroke-width="1.5" />
<text x="72" y="304" text-anchor="end" font-family="sans-serif" font-size="11" fill="#475467">0</text>
<text x="72" y="254" text-anchor="end" font-family="sans-serif" font-size="11" fill="#475467">1M</text>
<text x="72" y="204" text-anchor="end" font-family="sans-serif" font-size="11" fill="#475467">2M</text>
<text x="72" y="154" text-anchor="end" font-family="sans-serif" font-size="11" fill="#475467">3M</text>
<text x="72" y="104" text-anchor="end" font-family="sans-serif" font-size="11" fill="#475467">4M</text>
<text x="80" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">0</text>
<text x="280" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">100k</text>
<text x="480" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">200k</text>
<text x="680" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">300k</text>
<line x1="80" y1="270" x2="680" y2="97.5" stroke="#ea580c" stroke-width="3" />
<line x1="80" y1="297" x2="680" y2="72" stroke="#4f46e5" stroke-width="3" />
<line x1="388.6" y1="181.3" x2="388.6" y2="300" stroke="#16a34a" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="388.6" cy="181.3" r="6" fill="#16a34a" stroke="#ffffff" stroke-width="2" />
<text x="388.6" y="334" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#16a34a">Q* = 154,286</text>
<text x="404" y="226" font-family="sans-serif" font-size="12" fill="#1f2937">Break-even: total cost</text>
<text x="404" y="242" font-family="sans-serif" font-size="12" fill="#1f2937">about 2.37M for either option</text>
<text x="170" y="206" font-family="sans-serif" font-size="13" font-weight="bold" fill="#4f46e5">Buy is cheaper</text>
<text x="560" y="250" font-family="sans-serif" font-size="13" font-weight="bold" fill="#ea580c">Make is cheaper</text>
<text x="380" y="356" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">Annual volume (units)</text>
<text transform="translate(26,180) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#475467">Total annual cost (USD)</text>
<text x="380" y="382" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">Buy-side unit cost is price 14.00 plus 1.00 of freight, inventory, and quality cost. Make-side fixed cost is avoidable cost plus capital charge.</text>
</svg>

**Example**

An engine maker needs a machined housing. In-house production needs 600,000 per year of avoidable fixed cost (annualized capital, dedicated staff) and costs 11.50 per unit to run. A supplier quotes 14.00 per unit, with a further 1.00 per unit of freight, inventory, and quality cost, and 60,000 per year of supplier-management cost.

```python
F_make, v_make = 600_000, 11.50
F_buy, price, other = 60_000, 14.00, 1.00

def cost_make(q): return F_make + v_make * q
def cost_buy(q):  return F_buy + (price + other) * q

q_star = (F_make - F_buy) / ((price + other) - v_make)
print(f"Break-even volume: {q_star:,.0f} units")
for q in (100_000, 150_000, 200_000, 300_000):
    cheaper = "make" if cost_make(q) < cost_buy(q) else "buy"
    print(f"  {q:>7,} units | make {cost_make(q):>9,.0f} | buy {cost_buy(q):>9,.0f} | cheaper: {cheaper}")
```

**Output**

```text
Break-even volume: 154,286 units
  100,000 units | make 1,750,000 | buy 1,560,000 | cheaper: buy
  150,000 units | make 2,325,000 | buy 2,310,000 | cheaper: buy
  200,000 units | make 2,900,000 | buy 3,060,000 | cheaper: make
  300,000 units | make 4,050,000 | buy 4,560,000 | cheaper: make
```

Results hold for the stated cost structure. Real cost curves have step-fixed costs (capacity comes in lumps), learning effects, and volume-dependent supplier prices.

#### Sensitivity of the Break-Even

The break-even is sensitive to the price gap $(p+t)-v_m$, which sits in the denominator.

- If the supplier cuts its price by 10% (from 14.00 to 12.60), the effective buy cost falls to 13.60 and $Q^*=540{,}000/2.10\approx257{,}143$ units, a rise of about 67%. A modest price concession from a supplier can therefore push the break-even far beyond the firm's planned volume.
- If an expected disruption cost of 0.20 per unit is added to the buy side (assuming 200,000 units), the effective buy cost rises to 15.20 and $Q^*=540{,}000/3.70\approx145{,}946$ units. The same risk adjustment should also be applied to the make side (utilization risk, technology obsolescence) before drawing conclusions.

#### Investment View with Net Present Value

When making requires up-front capital, compare the **net present value (NPV)** of the avoidable annual savings from making against the investment $I$:

$$NPV=-I+\sum_{t=1}^{n}\frac{S_t}{(1+r)^t}$$

where $S_t$ is the savings of making versus buying in year $t$ and $r$ is the discount rate.

**Example**

Making requires 2,000,000 of capital and saves 450,000 per year for 7 years.

```python
def npv(capex, annual_saving, years, rate):
    pv = sum(annual_saving / (1 + rate) ** t for t in range(1, years + 1))
    return pv - capex

for r in (0.10, 0.15):
    print(f"discount rate {r:.0%}: NPV = {npv(2_000_000, 450_000, 7, r):,.0f}")
```

**Output**

```text
discount rate 10%: NPV = 190,788
discount rate 15%: NPV = -127,811
```

The same project clears a 10% hurdle and fails a 15% hurdle. The discount rate should reflect the risk of the make investment, which is higher when demand is uncertain or the technology may become obsolete.

**Key Points**

- Use relevant costs, not fully allocated accounting costs.
- The break-even volume is a threshold to compare against forecast volume, and the forecast's uncertainty matters as much as the threshold.
- Cost analysis is necessary but rarely sufficient, because it assumes the supplier's price and performance stay fixed after the decision.

### Transaction Cost Economics Framework

**Transaction cost economics (TCE)** (Coase, 1937; Williamson, 1975, 1985) holds that firms choose the governance structure (market, hybrid, or hierarchy) that minimizes the sum of **production cost** and **transaction cost**. Transaction costs include searching for partners, negotiating, monitoring, enforcing, and adapting agreements. TCE rests on two behavioral assumptions: **bounded rationality** (contracts are necessarily incomplete) and **opportunism** (parties may exploit gaps).

#### Governance Choice Condition

Let $P$ denote production cost and $T(k)$ transaction cost as a function of asset specificity $k$. Making is preferred when

$$P_m+T_m(k)<P_b+T_b(k)\iff T_b(k)-T_m(k)>P_m-P_b$$

The market usually has a production-cost advantage because of supplier scale and specialization, so $P_m-P_b\ge 0$. Transaction cost in the market, $T_b(k)$, rises steeply with specificity because safeguards against hold-up become necessary, while internal bureaucratic cost $T_m(k)$ rises slowly.

Williamson (1991) formalized this with governance cost functions $M(k)$ for market, $X(k)$ for hybrid, and $H(k)$ for hierarchy. They satisfy

$$M(0)<X(0)<H(0)\qquad \frac{dM}{dk}>\frac{dX}{dk}>\frac{dH}{dk}$$

The efficient structure is $\min\{M(k),X(k),H(k)\}$. The market wins for low specificity, hybrids win in a middle band, and hierarchy wins for high specificity.

#### Dimensions of the Transaction

| Dimension | Description | Effect on governance |
| --- | --- | --- |
| Asset specificity | Value loss if the asset is redeployed | Higher specificity pushes toward hybrid or hierarchy |
| Uncertainty | Environmental volatility or difficulty measuring performance | Higher uncertainty favors adaptive governance, since incomplete contracts are hard to specify in advance |
| Frequency | How often the transaction recurs | Higher frequency makes dedicated governance easier to justify |

Williamson identified several types of asset specificity.

| Type | Meaning | Supply chain example |
| --- | --- | --- |
| Site | Co-located stages | Supplier plant built adjacent to the buyer's plant |
| Physical | Custom tooling or equipment | Dies, molds, or fixtures for one customer's part |
| Human | Specialized know-how built through the relationship | Engineers who learned the buyer's process |
| Dedicated | Capacity added at the buyer's request | A line reserved for one customer |
| Brand | Reputation tied to a partner | Co-branded or ingredient-branded components |
| Temporal | Timing-critical flows | Just-in-sequence delivery to an assembly line |

#### Quantifying Hold-Up Exposure

The amount a counterparty can appropriate is bounded by the **quasi-rent**, the value of the asset in the relationship minus its value in the best alternative use:

$$Q_a=V_{rel}-V_{alt}$$

**Example**

A supplier's tooling is worth 500,000 within the relationship but 100,000 if redeployed, so $Q_a=400{,}000$. If the supplier assesses a 15% chance that the buyer will renegotiate opportunistically, the expected loss is $0.15\times400{,}000=60{,}000$. A rational supplier either prices this in, underinvests, or demands safeguards. If the buyer is the one exposed (for example, to a sole-source supplier raising price after the buyer has qualified it), the same arithmetic applies in reverse.

#### Applying the Framework

| Component | Asset specificity | Uncertainty | Frequency | Indicated governance |
| --- | --- | --- | --- | --- |
| Standard fasteners | Low | Low | High | Market: spot purchases or short-term contracts |
| Custom wiring harness on dedicated tooling | Medium (physical and dedicated) | Moderate | High | Hybrid: long-term contract with buyer-owned tooling or co-investment |
| Proprietary control software and calibration data | High (human and IP) | High | High | Hierarchy: make |

#### Safeguards that Substitute for Ownership

Hybrid governance reduces hold-up without full integration:

- Multi-year contracts with price formulas and volume commitments.
- Buyer-owned tooling placed at the supplier's plant.
- Cross-shareholdings or minority equity stakes.
- Hostage exchanges, where each party holds something of value to the other.
- Dual or tapered sourcing, which preserves a credible alternative.
- Step-in rights, technology escrow, and licensed second sources.

#### Empirical Evidence and Limits

Studies of automotive and aerospace sourcing (Monteverde and Teece, 1982; Masten, 1984) found that components with higher specific engineering or design complexity were more likely to be produced in-house. Walker and Weber (1984) found that comparative production cost differences mattered along with transaction cost factors such as technological and volume uncertainty. Macher and Richman (2008) reviewed the broader literature and reported fairly consistent support for the role of asset specificity, with more mixed findings for uncertainty and frequency.

TCE has recognized limits. It emphasizes opportunism, while strong **relational governance** (trust, repeated interaction, joint problem-solving) can sustain cooperation without integration (Dyer, 1996, 1997). It also treats capabilities as given, which is why capability-based frameworks complement it.

**Key Points**

- High asset specificity combined with uncertainty and frequent exchange is the classic setting for integration or tight hybrid governance.
- Production cost and transaction cost can point in opposite directions, so both belong in the comparison.
- Safeguards can move the optimal governance toward the market by making specific investments less exposed.

### Capability and Core Competence Frameworks

These frameworks ask where competitive advantage resides and which firm holds the relevant knowledge.

#### Core Competence

Prahalad and Hamel (1990) define core competencies as collective learning in the organization, and propose three tests:

1. Does the competence provide access to a wide variety of markets?
2. Does it contribute meaningfully to the customer's perceived benefit?
3. Is it difficult for competitors to imitate?

A capability passing these tests is a candidate to keep in-house.

#### Resource-Based View

The resource-based view (Wernerfelt, 1984; Barney, 1991) says sustained advantage comes from resources that are **valuable, rare, inimitable, and non-substitutable** (VRIN). Resources that fail these tests are poor candidates for protection through ownership, and a competitive supplier may do better.

#### Strategic Outsourcing

Quinn and Hilmer (1994) advise concentrating internal resources on core competencies where the firm can be best in the world, and outsourcing other activities, while managing **strategic vulnerability**: the risk that the supplier gains leverage, learns the buyer's business, or enters the buyer's market.

#### Knowledge versus Capacity

Fine and Whitney (1996) distinguish two motives for outsourcing:

- **Dependence for capacity**: the firm understands the component and buys because it lacks spare production capacity. The firm retains the knowledge to evaluate, specify, and switch suppliers.
- **Dependence for knowledge**: the firm buys because it does not know how to design or make the item. It becomes dependent and may be unable to judge the supplier's performance or integrate the component.

Brusoni, Prencipe, and Pavitt (2001) observe that firms often **know more than they make**. They retain systems integration and architectural knowledge across outsourced components even when production is external. Jacobides and Hitt (2005) show that vertical scope is shaped by both the firm's productive capabilities and the gains from trade with specialized suppliers.

#### Capability Assessment

| Question | Interpretation |
| --- | --- |
| Does this capability differentiate our products in ways customers value? | Yes suggests core |
| Could a competitor replicate it by buying from the same supplier? | Yes suggests low strategic value |
| Do we know enough to specify, evaluate, and integrate this item if we buy it? | No suggests dependence for knowledge |
| Does the supplier base show superior scale, cost, or technology? | Yes supports buying, subject to hold-up safeguards |
| Is the capability learned through doing, so outsourcing would erode it? | Yes supports retaining at least part in-house |
| Can we build or acquire the capability at acceptable cost and time? | No may require partnering or acquisition |

**Key Points**

- Outsource capacity, but be cautious about outsourcing knowledge on which future products depend.
- A capability can be strategically important even if its cost line is small.
- Retaining design authority and integration knowledge is often possible even when manufacturing is external.

### Product Architecture and Appropriability Frameworks

#### Integral versus Modular Architecture

Ulrich (1995) distinguishes two product architecture types:

- **Modular**: a one-to-one mapping between functions and components, with decoupled, well-specified interfaces. Standard interfaces let independent suppliers develop modules in parallel, which favors buying.
- **Integral**: functions are spread across components and interfaces are coupled, so changing one component affects others. Coordinating across firm boundaries is costly, which favors making or tight collaboration.

Novak and Eppinger (2001) found, in an automotive sample, that more complex components tended to be produced in-house, and that product complexity helped explain sourcing patterns alongside asset specificity. Because the sample is industry-specific, caution is warranted in generalizing.

#### Appropriability and Complementary Assets

Teece (1986) argues that who captures the returns from an innovation depends on the **appropriability regime** (how easily the innovation can be imitated) and the **complementary assets** needed to commercialize it. Complementary assets are **generic**, **specialized** (unilateral dependence), or **cospecialized** (bilateral dependence).

| Appropriability | Complementary assets | Suggested sourcing posture |
| --- | --- | --- |
| Tight (strong IP) | Generic | Buy or license freely |
| Tight | Specialized or cospecialized | Contract with safeguards, or ally |
| Weak (easy imitation) | Generic | Buy, but expect imitation and compete on speed |
| Weak | Specialized or cospecialized and critical | Integrate or secure through ownership |

#### Industry Dynamics and Clockspeed

Stigler (1951) argued that firms tend to be vertically integrated when an industry is young and specialized suppliers do not yet exist, and disintegrate as the market grows enough to support specialists. Fine (1998) describes industries as having different **clockspeeds** (rates of change in products, processes, and organizations) and argues that sourcing architectures cycle between vertical-integral and horizontal-modular forms. [Inference] Fast-clockspeed industries may therefore revisit make-or-buy decisions more often than slow ones.

**Key Points**

- Modular interfaces with stable standards reduce the cost of buying. Integral architectures raise it.
- Weak appropriability combined with critical, specialized complementary assets argues for ownership or very tight contracts.
- Architecture is a design choice, so a firm can sometimes change the sourcing options by redesigning interfaces.

### Strategic Portfolio Matrices

#### Strategic Importance by Supplier Capability

A two-by-two grid combines whether the activity is core with whether capable suppliers exist.

|  | Capable suppliers available | Capable suppliers scarce |
| --- | --- | --- |
| **Core activity** | Retain design and key know-how, buy capacity selectively, co-develop under tight governance | Make: invest to build and protect the capability |
| **Non-core activity** | Buy through competitive sourcing | Develop suppliers, form an alliance, or make defensively until the market matures |

#### The Kraljic Matrix

Kraljic (1983) classifies purchased items by **profit impact** and **supply risk** to set sourcing posture.

|  | Low supply risk | High supply risk |
| --- | --- | --- |
| **High profit impact** | Leverage items: competitive bidding, volume consolidation | Strategic items: partnerships, long-term agreements, possible integration |
| **Low profit impact** | Non-critical items: standardize, automate purchasing | Bottleneck items: secure supply, hold buffers, qualify alternatives |

Kraljic's matrix classifies items for purchasing strategy. It does not by itself recommend making, but strategic and some bottleneck items are the ones most often considered for integration.

**Key Points**

- Matrices are triage tools. They narrow attention, and cost and governance analysis should still follow for the items flagged.
- Placement within the grid depends on judgments that should be documented and challenged.

### Multi-Criteria Scoring

A **weighted scoring model** combines criteria that cannot be reduced to a single cost number. For criteria $i=1,\dots,n$ with weights $w_i$ ($\sum w_i=1$) and score $s_{ij}$ for option $j$:

$$S_j=\sum_{i=1}^{n}w_i\,s_{ij}$$

The **Analytic Hierarchy Process** (Saaty, 1980) derives weights from pairwise comparisons and checks them for consistency, and is an alternative when weights are contentious.

**Procedure**

1. Apply **knock-out criteria** first (legal, safety, regulatory, security), so an infeasible option cannot win by compensating on other criteria.
2. Define criteria and weights with the stakeholders who own the trade-offs.
3. Score each option on a common scale where higher is more favorable for that option.
4. Compute weighted totals.
5. Run sensitivity analysis on weights and uncertain scores.

**Example**

Weights: cost 0.25, IP protection 0.20, capability fit 0.15, hold-up exposure 0.15 (a high score means low exposure), supply risk 0.10, flexibility 0.10, speed 0.05. Options: make, buy, and ally (long-term partnership with co-investment).

```python
weights = {"cost": 0.25, "ip": 0.20, "capability": 0.15, "holdup": 0.15,
           "supply_risk": 0.10, "flexibility": 0.10, "speed": 0.05}

scores = {
    "Make": {"cost": 3, "ip": 5, "capability": 2, "holdup": 5,
             "supply_risk": 4, "flexibility": 2, "speed": 2},
    "Buy":  {"cost": 4, "ip": 2, "capability": 4, "holdup": 2,
             "supply_risk": 3, "flexibility": 4, "speed": 4},
    "Ally": {"cost": 4, "ip": 3, "capability": 4, "holdup": 4,
             "supply_risk": 4, "flexibility": 3, "speed": 3},
}

def totals(w):
    return {o: sum(w[c] * s[c] for c in w) for o, s in scores.items()}

def reweight(w, crit, new):
    rest = 1 - w[crit]
    return {c: (new if c == crit else v * (1 - new) / rest) for c, v in w.items()}

for new in (0.25, 0.35, 0.45):
    t = totals(reweight(weights, "cost", new))
    ranked = sorted(t.items(), key=lambda kv: -kv[1])
    print(f"cost weight {new:.2f}: " + ", ".join(f"{o} {v:.2f}" for o, v in ranked))
```

**Output**

```text
cost weight 0.25: Ally 3.65, Make 3.50, Buy 3.20
cost weight 0.35: Ally 3.70, Make 3.43, Buy 3.31
cost weight 0.45: Ally 3.74, Buy 3.41, Make 3.37
```

**Interpretation**

- The hybrid option ranks first throughout, but the ordering of make and buy flips once the cost weight passes about 0.42, so that choice depends on how much the firm values cost relative to control.
- When a ranking is sensitive to a weight, that weight deserves an explicit management discussion.
- The scores are judgments, so the result illustrates the method rather than any particular industry.

**Key Points**

- Scoring makes trade-offs visible but can hide disagreement inside the weights.
- Use gates for must-have requirements, because a weighted sum lets strengths offset a fatal weakness.

### Risk and Option Value

#### Risks on Each Side

| Risk | Make | Buy |
| --- | --- | --- |
| Capital lock-in and underutilization | Primary risk | Limited |
| Technology obsolescence | Firm bears stranded assets | Supplier bears it, though prices may rise at renewal |
| Supply disruption | Internal outages, labor, equipment | Supplier outages, logistics, geopolitical events |
| Hold-up and price renegotiation | Not applicable | Primary risk with specific assets |
| IP leakage | Contained | Exposure through supplier and its other customers |
| Capability erosion | Preserved | Possible loss of know-how |
| Management attention | Heavy | Moderate, shifts toward relationship management |

#### Expected Loss and Risk-Adjusted Cost

Expected annual disruption cost is the sum of probability times loss across scenarios:

$$E[L]=\sum_i p_iL_i$$

Add $E[L]/Q$ to the per-unit cost of each option, with mitigation costs (safety stock, dual sourcing, redundant capacity). An option with a lower stated cost can have a higher risk-adjusted cost.

#### Flexibility and Real Options

Buying under uncertain demand often preserves the option to scale volume down or switch suppliers, while making creates a commitment that is costly to reverse. Conversely, owning capacity can secure supply when the market tightens. [Inference] The value of flexibility tends to rise with demand uncertainty and the irreversibility of the investment, so uncertain demand argues for hybrid or modular commitments (leasing equipment, phased investment, contract capacity) over large up-front builds. The magnitude depends on the specific demand distribution and contract terms.

**Key Points**

- Both options carry risk, and a fair comparison adjusts both.
- Irreversibility should be priced explicitly, since the cost of reversing a poor make or buy decision can exceed the original saving.

### Hybrid Governance and Tapered Integration

| Mode | Control | Flexibility | Capital committed | Hold-up protection | Typical use |
| --- | --- | --- | --- | --- | --- |
| Spot market | Low | High | None | None | Commodities |
| Short-term contract | Low to moderate | High | Low | Low | Standard parts with competitive supply |
| Long-term framework agreement | Moderate | Moderate | Low to moderate | Moderate (price formulas, volume commitments) | Repeated purchases with some specificity |
| Relational or strategic partnership | Moderate to high | Moderate | Moderate (co-investment) | Moderate to high (mutual dependence) | Co-development |
| Joint venture or minority equity | High | Low to moderate | High | High (shared ownership of assets) | Specific assets, shared risk |
| Tapered integration (make and buy) | High on the made share | Moderate to high | Moderate to high | Moderate (credible alternative) | Large volumes, benchmarking |
| Full integration | Highest | Lowest | Highest | Highest (internal) | Strategic items with high specificity |

#### Tapered Integration

Tapered integration, or concurrent sourcing (Harrigan, 1984; Parmigiani, 2007), means producing a share of the requirement in-house while buying the rest. Reasons given include:

- Internal production provides cost transparency that strengthens negotiation with suppliers.
- External suppliers provide capacity for peaks and access to specialized technology.
- Each source acts as a credible alternative for the other, lowering hold-up exposure.
- The in-house line preserves know-how.

The cost is lost scale on both the internal and external side and the overhead of managing both. [Inference] Whether the benefits outweigh these costs depends on volume, learning effects, and the degree of supplier concentration.

### Make Versus Buy Across Tiers

**Integrating at chokepoints.** A chokepoint is a node through which a large share of flow passes and for which few substitutes exist. Backward integration or secured capacity at a Tier-2 or Tier-3 chokepoint can matter more than integration at Tier-1, because the focal firm often has no contract or visibility there.

**Directed buy.** The focal firm can specify or nominate a Tier-2 source that its Tier-1 supplier must use, gaining control over a critical sub-component without ownership. This creates a triad (focal firm, Tier-1, Tier-2) in which responsibilities for quality, price, and liability must be explicit.

**Margin stacking.** **Double marginalization** is the loss that arises when successive independent firms each add a markup, so that the final price is higher and quantity lower than an integrated owner would choose. Each independent tier added by a "buy" decision adds a margin, which is one economic argument for integrating or consolidating adjacent tiers. It is also an argument for contracts that realign incentives.

**Visibility.** Buying a module from a Tier-1 supplier hides its sub-tier sources. Due diligence should map which sub-tier firms and regions the module depends on, since several suppliers may share a hidden common source.

**Interaction between decisions.** Making one item changes the leverage and risk of neighbors. For example, producing a key component in-house can raise the buyer's bargaining power on related components, and outsourcing assembly can transfer system-integration learning to the assembler.

### Integrated Decision Process

#### Decision Flow

The following flow is a heuristic for classifying the starting posture. It does not replace quantitative analysis.

```mermaid
flowchart TD
    A["Define the item and unit of analysis"] --> B{"Strategic core or source of differentiation?"}
    B -->|"Yes"| C{"Can the firm build or sustain the capability?"}
    B -->|"No"| D{"High asset specificity or appropriability risk?"}
    C -->|"Yes"| M["MAKE: integrate and invest"]
    C -->|"No"| E["ALLY or ACQUIRE: partner, equity stake, co-development"]
    D -->|"Yes"| F{"Safeguards available: contracts, co-investment, dual sourcing?"}
    D -->|"No"| G{"Capable competitive suppliers exist?"}
    F -->|"Yes"| H["BUY with hybrid governance"]
    F -->|"No"| M
    G -->|"Yes"| I{"Total cost of ownership lower than making?"}
    G -->|"No"| J["MAKE or develop a supplier"]
    I -->|"Yes"| K["BUY: market or short-term contract"]
    I -->|"No"| L{"Capacity available and volume stable?"}
    L -->|"Yes"| M
    L -->|"No"| K
```

#### End-to-End Workflow

```mermaid
flowchart LR
    A["Scope: item, volume, horizon"] --> B["Classify: core, specificity, supply risk"]
    B --> C["Assess capabilities: internal and supplier"]
    C --> D["Model cost: TCO, break-even, NPV"]
    D --> E["Assess risk and flexibility"]
    E --> F["Score and decide with sensitivity"]
    F --> G["Design contract or transition plan"]
    G --> H["Monitor triggers and re-evaluate"]
    H -->|"Conditions change"| A
```

#### Gated Combination of Frameworks

| Gate | Question | Tools | Outcome |
| --- | --- | --- | --- |
| 0. Feasibility | Do legal, regulatory, safety, or security constraints rule options out? | Compliance and export review | Removes infeasible options |
| 1. Strategic fit | Is the activity core, and does it protect differentiation? | Core competence tests, portfolio matrix | Core versus non-core classification |
| 2. Governance and architecture | How specific is the asset, how integral the interfaces, how weak the appropriability? | TCE, architecture, appropriability analysis | Level of control required |
| 3. Economics | Which option is cheaper on a relevant-cost, risk-adjusted basis? | TCO, break-even, NPV | Cost ranking |
| 4. Risk and flexibility | How exposed and how reversible is each option? | Expected loss, scenarios | Risk-adjusted ranking |
| 5. Decision and design | What contract, ownership, or transition plan implements the choice? | Scoring, contract design | Selected governance and plan |

### Industry Illustrations

These summaries rely on publicly reported strategies, which companies revise over time.

| Case | Make or buy pattern | Lens that helps explain it | Caveat |
| --- | --- | --- | --- |
| Apple silicon design | Chip design in-house, fabrication by an external foundry | Core competence in design, supplier scale and capital intensity in fabrication | Dependence on a concentrated fabrication tier is a supply risk |
| Tesla battery cells | Cells purchased from established suppliers while also developing in-house cell production | Tapered integration, strategic and high-risk item (Kraljic) | Reported in-house volumes and plans change frequently |
| Boeing 787 | Large share of design and fabrication outsourced to a global supplier network; delays followed, and Boeing later acquired a key fuselage supplier's South Carolina operations (2009) | Dependence for knowledge, integration risk with complex interfaces | Multiple factors affected the program, so causes cannot be attributed to sourcing alone |
| Japanese automaker supplier networks (keiretsu) | Long-term relational contracts with cross-shareholding and shared engineering | Hybrid governance for high-specificity transactions | Practices have evolved over time and vary by firm |

### Revisiting Decisions Over Time

Make-or-buy decisions are not one-time events. Common triggers for re-evaluation:

- Sustained change in volume relative to the break-even.
- Supplier price changes, consolidation, or financial distress.
- Technology shifts that alter specificity or modularity.
- Quality or delivery failures that reveal hidden costs.
- Tariffs, export controls, local-content requirements, or sanctions.
- Sustainability and traceability requirements that demand sub-tier visibility.
- Changes in the firm's own capabilities or strategic priorities.

**Preserving the ability to reverse**

- Retain design authority and specifications even when production is external.
- Keep a small internal line or pilot capability to preserve learning.
- Qualify a second source before it is needed.
- Negotiate step-in rights, technology escrow, and transition assistance in the contract.
- Document exit costs and timelines in the original business case.

### Common Pitfalls

- Using fully allocated accounting cost instead of relevant, avoidable cost, which overstates the savings from outsourcing.
- Ignoring buy-side hidden costs (management, quality, inventory, switching) and make-side hidden costs (management attention, utilization risk).
- Treating the supplier's quoted price as permanent, when a supplier that has become the sole source can raise it.
- Outsourcing knowledge the firm will need for future products (Fine and Whitney, 1996). Bettis, Bradley, and Hamel (1992) warn that outsourcing can contribute to the erosion of competitive position when firms outsource capabilities that later matter.
- Deciding at the level of the whole product instead of the component or process.
- Relying on a single framework, such as cost alone or TCE alone.
- Using a weighted score without sensitivity analysis or knock-out criteria.
- Applying one discount rate or risk assumption to options with different risk profiles.
- Ignoring that the same decision may look different at different tiers, and that sub-tier dependencies can negate apparent diversification.
- Failing to define triggers and exit plans.

### References

- Barney, J. (1991). Firm resources and sustained competitive advantage. *Journal of Management*.
- Bettis, R. A., Bradley, S. P., and Hamel, G. (1992). Outsourcing and industrial decline. *Academy of Management Executive*.
- Brusoni, S., Prencipe, A., and Pavitt, K. (2001). Knowledge specialization, organizational coupling, and the boundaries of the firm: why do firms know more than they make? *Administrative Science Quarterly*.
- Coase, R. H. (1937). The nature of the firm. *Economica*.
- Dyer, J. H. (1996). Specialized supplier networks as a source of competitive advantage: evidence from the auto industry. *Strategic Management Journal*.
- Dyer, J. H. (1997). Effective interfirm collaboration: how firms minimize transaction costs and maximize transaction value. *Strategic Management Journal*.
- Fine, C. H. (1998). *Clockspeed: Winning Industry Control in the Age of Temporary Advantage*. Perseus Books.
- Fine, C. H., and Whitney, D. E. (1996). Is the make-buy decision process a core competence? MIT working paper.
- Harrigan, K. R. (1984). Formulating vertical integration strategies. *Academy of Management Review*.
- Jacobides, M. G., and Hitt, L. M. (2005). Losing sight of the forest for the trees? Productive capabilities and gains from trade as drivers of vertical scope. *Strategic Management Journal*.
- Klein, B., Crawford, R. G., and Alchian, A. A. (1978). Vertical integration, appropriable rents, and the competitive contracting process. *Journal of Law and Economics*.
- Kraljic, P. (1983). Purchasing must become supply management. *Harvard Business Review*.
- Macher, J. T., and Richman, B. D. (2008). Transaction cost economics: an assessment of empirical research in the social sciences. *Business and Politics*.
- Masten, S. E. (1984). The organization of production: evidence from the aerospace industry. *Journal of Law and Economics*.
- Monteverde, K., and Teece, D. J. (1982). Supplier switching costs and vertical integration in the automobile industry. *Bell Journal of Economics*.
- Novak, S., and Eppinger, S. D. (2001). Sourcing by design: product complexity and the supply chain. *Management Science*.
- Parmigiani, A. (2007). Why do firms both make and buy? An investigation of concurrent sourcing. *Strategic Management Journal*.
- Prahalad, C. K., and Hamel, G. (1990). The core competence of the corporation. *Harvard Business Review*.
- Quinn, J. B., and Hilmer, F. G. (1994). Strategic outsourcing. *Sloan Management Review*.
- Saaty, T. L. (1980). *The Analytic Hierarchy Process*. McGraw-Hill.
- Stigler, G. J. (1951). The division of labor is limited by the extent of the market. *Journal of Political Economy*.
- Teece, D. J. (1986). Profiting from technological innovation: implications for integration, collaboration, licensing and public policy. *Research Policy*.
- Ulrich, K. (1995). The role of product architecture in the manufacturing firm. *Research Policy*.
- Walker, G., and Weber, D. (1984). A transaction cost approach to make-or-buy decisions. *Administrative Science Quarterly*.
- Wernerfelt, B. (1984). A resource-based view of the firm. *Strategic Management Journal*.
- Williamson, O. E. (1975). *Markets and Hierarchies*. Free Press.
- Williamson, O. E. (1985). *The Economic Institutions of Capitalism*. Free Press.
- Williamson, O. E. (1991). Comparative economic organization: the analysis of discrete structural alternatives. *Administrative Science Quarterly*.

### Related Topics

**Related Topics**

- Backward, forward, and tapered vertical integration strategies
- Outsourcing, offshoring, and nearshoring models
- Contract manufacturing and original design manufacturing arrangements
- Total cost of ownership modeling and should-cost analysis
- Strategic sourcing, supplier segmentation, and supplier development
- Relational contracting and joint ventures in supply chains
- Dual sourcing and supplier diversification strategies
- Real options analysis for sourcing and capacity decisions
- Reshoring and supply chain regionalization
- Build-versus-buy decisions for digital and software capabilities