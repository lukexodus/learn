## Environmental Economics and Externalities


### Overview

Environmental economics applies economic theory to environmental problems. It asks why markets overuse environmental resources, how to measure the value of environmental goods that are not traded, and which policies or corporate practices correct the resulting distortions. The central concept is the **externality**: a cost or benefit that an economic activity imposes on others without being reflected in market prices.

**Key Points**

- Pollution, greenhouse gas emissions, biodiversity loss, and resource depletion are largely **market failures**, because prices omit environmental costs.
- When a producer ignores external costs, output is higher than the socially efficient level and the price is too low.
- Efficient policy aims to **internalize** the externality through prices (taxes, tradable permits), property rights and liability, regulation, or information, selecting the instrument by cost, uncertainty, and distributional effect.
- Valuation methods estimate monetary values for non-market goods, and discount rates determine how future environmental damages are weighed, which makes long-horizon climate analysis highly sensitive to ethical and methodological choices.
- Organizations use the same logic internally through shadow prices, internal carbon fees, and true-cost accounting, which makes sustainability visible in investment and procurement decisions.

### Foundational Concepts

#### Market Failure and Types of Externalities

| Concept | Definition | Environmental example |
| --- | --- | --- |
| **Negative externality** | Activity imposes uncompensated cost on third parties | Air pollution from a factory |
| **Positive externality** | Activity creates uncompensated benefit for others | Wetland restoration that reduces flood risk downstream |
| **Technological externality** | Direct physical effect on another party's welfare or production | Upstream discharge harming a downstream fishery |
| **Pecuniary externality** | Effect transmitted through prices only; usually not a source of inefficiency | Higher demand for a resource raising its price for others |
| **Public good** | Non-rival and non-excludable | Stable climate, ozone layer |
| **Common-pool resource** | Rival but hard to exclude | Fisheries, groundwater, shared forests |
| **Open access** | No effective rules on use | Unregulated high-seas fishing |
| **Public bad** | Non-rival, non-excludable harm | Greenhouse gas concentration |

The **tragedy of the commons** describes overuse when each user bears only a fraction of the cost of depleting a shared resource. Research on community governance (associated with Elinor Ostrom) shows that well-designed local rules, monitoring, and sanctions can sustain common resources without full privatization or central control.

#### Property Rights and the Coase Theorem

The **Coase theorem** states that if property rights are clearly defined and transaction costs are negligible, parties can bargain to an efficient outcome regardless of the initial allocation of rights. In practice, transaction costs, many affected parties, imperfect information, and free-rider problems usually prevent private bargaining, so it is most relevant for localized disputes and as a basis for tradable rights systems.

### The Economic Model of an Externality

For a good with private marginal cost $MPC(Q)$ and external marginal cost $MEC(Q)$, the **marginal social cost** is:

$$MSC(Q) = MPC(Q) + MEC(Q)$$

An unregulated market produces where demand (marginal private benefit) equals $MPC$. The socially efficient output satisfies:

$$MB(Q^{*}) = MSC(Q^{*})$$

A **Pigouvian tax** sets a per-unit charge equal to the marginal external cost at the efficient output:

$$t^{*} = MEC(Q^{*})$$

The deadweight loss of the unregulated market is the area between the $MSC$ curve and the demand curve over the range from $Q^{*}$ to the market quantity $Q_{m}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380" role="img" aria-label="Negative externality diagram">
<text x="300" y="20" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Negative Externality: Market vs Social Optimum (svg_diagram)</text>
<line x1="60" y1="330" x2="560" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="330" x2="60" y2="40" stroke="currentColor" stroke-width="1.5" />
<text x="310" y="362" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Quantity (Q)</text>
<text x="18" y="185" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 18 185)">Price / Cost (MU per unit)</text>
<line x1="60" y1="30" x2="540" y2="330" stroke="#2a7ab9" stroke-width="2.5" />
<text x="470" y="300" font-size="12" font-family="sans-serif" fill="#2a7ab9">Demand (MB)</text>
<line x1="60" y1="270" x2="444" y2="30" stroke="#c0392b" stroke-width="2.5" />
<text x="400" y="60" font-size="12" font-family="sans-serif" fill="#c0392b">MPC</text>
<line x1="60" y1="240" x2="396" y2="30" stroke="#8e44ad" stroke-width="2.5" />
<text x="350" y="50" font-size="12" font-family="sans-serif" fill="#8e44ad">MSC = MPC + MEC</text>
<line x1="252" y1="150" x2="252" y2="330" stroke="currentColor" stroke-dasharray="4 4" />
<line x1="228" y1="135" x2="228" y2="330" stroke="currentColor" stroke-dasharray="4 4" />
<polygon points="228,135 252,120 252,150" fill="#e67e22" fill-opacity="0.6" />
<circle cx="252" cy="150" r="4" fill="currentColor" />
<circle cx="228" cy="135" r="4" fill="currentColor" />
<text x="258" y="146" font-size="11" font-family="sans-serif" fill="currentColor">Market (Q=40, P=60)</text>
<text x="120" y="126" font-size="11" font-family="sans-serif" fill="currentColor">Optimum (Q=35, P=65)</text>
<text x="228" y="348" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">35</text>
<text x="256" y="348" text-anchor="start" font-size="11" font-family="sans-serif" fill="currentColor">40</text>
<text x="300" y="115" font-size="11" font-family="sans-serif" fill="#e67e22">Deadweight loss</text>
</svg>

**Example: Pigouvian Tax on a Polluting Good**

| Parameter | Value |
| --- | --- |
| Demand | $P = 100 - Q$ |
| Private marginal cost | $MPC = 20 + Q$ |
| Marginal external cost | $MEC = 10$ per unit (constant) |

Unregulated market: $100 - Q = 20 + Q$, so $Q_m = 40$ and $P_m = 60$.

Social optimum: $100 - Q = 30 + Q$, so $Q^{*} = 35$ and $P^{*} = 65$.

Deadweight loss at the market quantity, where $MSC - MB = 10$:

$$DWL = \tfrac{1}{2} \times (40 - 35) \times 10 = 25$$

A tax of $t^{*} = 10$ per unit shifts the supply curve to $30 + Q$, which reproduces the optimum: consumers pay 65, producers receive 55, and revenue is $10 \times 35 = 350$ MU.

**Example: Python Calculation**

```python
# Linear model: demand P = a - b*Q ; MPC = c + d*Q ; MEC = e (constant)
a, b, c, d, e = 100, 1, 20, 1, 10

Q_mkt = (a - c) / (b + d)
P_mkt = a - b * Q_mkt
Q_opt = (a - c - e) / (b + d)
P_opt = a - b * Q_opt
dwl = 0.5 * (Q_mkt - Q_opt) * e          # MSC - MB at Q_mkt equals e
tax_revenue = e * Q_opt

print(f"Market:  Q={Q_mkt:.1f}, P={P_mkt:.1f}")
print(f"Optimum: Q={Q_opt:.1f}, P={P_opt:.1f}, tax={e}, DWL avoided={dwl:.1f}, revenue={tax_revenue:.1f}")

# Cost-effective abatement allocation: MAC_A = 2*qA, MAC_B = 4*qB, total target = 60
sA, sB, target = 2, 4, 60
qA = target * sB / (sA + sB)             # equimarginal principle: sA*qA = sB*qB
qB = target - qA
price = sA * qA
cost = lambda s, q: 0.5 * s * q ** 2
trading = cost(sA, qA) + cost(sB, qB)
uniform = cost(sA, target / 2) + cost(sB, target / 2)
print(f"Abatement: A={qA:.1f}, B={qB:.1f}, permit price={price:.1f}")
print(f"Cost trading={trading:.1f}, uniform={uniform:.1f}, savings={uniform - trading:.1f} ({100 * (uniform - trading) / uniform:.1f}%)")
```

**Output**



```
Market:  Q=40.0, P=60.0
Optimum: Q=35.0, P=65.0, tax=10, DWL avoided=25.0, revenue=350.0
Abatement: A=40.0, B=20.0, permit price=80.0
Cost trading=2400.0, uniform=2700.0, savings=300.0 (11.1%)
```

### Policy Instruments

| Instrument family | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| **Command-and-control** (technology or performance standards, bans) | Mandated limits or technologies | Certain outcome, simple to monitor for point sources | Ignores cost differences among firms, weak incentive to exceed the standard |
| **Emission taxes and charges** | Price per unit of pollution | Cost-effective, continuous incentive to innovate, raises revenue | Environmental outcome uncertain; politically contested; can be regressive |
| **Cap-and-trade** | Fixed cap, tradable permits | Certain aggregate quantity, equalizes marginal abatement costs | Price volatility, allocation design, market oversight needed |
| **Subsidies and tax credits** | Payment for clean activity | Politically accepted, supports technology adoption | Fiscal cost, may not penalize pollution, risk of subsidizing baseline behavior |
| **Deposit-refund systems** | Upfront charge refunded on return | Handles diffuse pollution and waste | Administrative cost |
| **Liability and compensation rules** | Polluter pays for damages | Incentivizes care, uses courts | Hard to prove causation, long latency |
| **Information and disclosure** | Labeling, mandatory reporting | Low cost, enables market and investor response | Weak alone for large externalities |
| **Payments for ecosystem services** | Pay land managers for services | Aligns incentives for conservation | Additionality, leakage, monitoring |
| **Voluntary agreements** | Negotiated commitments | Flexible, builds cooperation | Free-riding, weak enforcement |

#### Cost-Effectiveness and the Equimarginal Principle

Total abatement cost is minimized when marginal abatement costs are equal across sources:

$$MAC_1(q_1) = MAC_2(q_2) = \dots = MAC_n(q_n)$$

In the two-firm example above ($MAC_A = 2q_A$, $MAC_B = 4q_B$, target 60 units), trading shifts abatement to the cheaper firm until both face a permit price of 80, which lowers total cost from 2,700 under a uniform standard to 2,400.

#### Prices versus Quantities Under Uncertainty

When regulators are uncertain about abatement costs, the choice between a price instrument (tax) and a quantity instrument (cap) depends on relative slopes (the Weitzman result):

- If the **marginal damage curve is flat** relative to the marginal abatement cost curve (stock pollutants such as long-lived greenhouse gases), a **price** instrument typically yields smaller welfare losses.
- If the **marginal damage curve is steep** (thresholds, acute toxins), a **quantity** instrument is preferred.
- **Hybrid designs** (price floors and ceilings, market stability reserves) combine features of both.

```mermaid
flowchart TD
    A[Identify externality and affected parties] --> B{Can property rights and bargaining solve it at low transaction cost?}
    B -- Yes --> C[Define rights, enable bargaining or liability rules]
    B -- No --> D{Is damage threshold-based or highly toxic?}
    D -- Yes --> E[Quantity control: standards, bans, hard caps]
    D -- No --> F{Is the source diffuse or hard to monitor?}
    F -- Yes --> G[Input taxes, deposit-refund, standards on products]
    F -- No --> H{Prefer price or quantity certainty?}
    H -- Price --> I[Emission tax or fee]
    H -- Quantity --> J[Cap-and-trade]
    E --> K[Complement with information and innovation support]
    G --> K
    I --> K
    J --> K
    K --> L[Address distributional effects and competitiveness]
    L --> M[Monitor, report, verify, and adjust]
```

### Valuing Environmental Goods

**Total Economic Value (TEV)** divides value into use values (direct, indirect), option value, and non-use values (existence, bequest). Many environmental goods are not traded, so valuation uses indirect or survey methods.

| Method | Type | Principle | Typical application |
| --- | --- | --- | --- |
| **Market price and production function** | Revealed | Value effects on marketed output | Pollination, fisheries |
| **Hedonic pricing** | Revealed | Property price differences reflect environmental quality | Air quality, noise, green space |
| **Travel cost** | Revealed | Travel expense reveals recreation value | Parks, lakes |
| **Avoided cost, replacement cost** | Cost-based | Cost of substitute or avoided damage | Wetland water treatment |
| **Contingent valuation** | Stated | Survey asks willingness to pay or accept | Biodiversity, non-use values |
| **Choice experiments** | Stated | Respondents choose among attribute bundles | Policy design trade-offs |
| **Benefit transfer** | Secondary | Apply estimates from other studies | Rapid assessment when primary studies are impractical |
| **Value of a statistical life** | Revealed or stated | Aggregate willingness to pay for small risk reductions | Health impacts of pollution |

Limitations: stated-preference results can suffer from hypothetical bias, embedding effects, and strategic answers; revealed-preference methods capture only use values; and some values (cultural, ethical, intrinsic) resist monetization. Valuation should be paired with sensitivity analysis and transparent assumptions.

### Cost-Benefit Analysis and Discounting

Net present value of a project or policy over horizon $T$:

$$NPV = \sum_{t=0}^{T} \frac{B_t - C_t}{(1+r)^t}$$

where $B_t$ includes monetized environmental benefits and $C_t$ includes monetized costs. For intergenerational problems, the discount rate dominates the result. The **Ramsey rule** expresses the social discount rate as:

$$r = \rho + \eta g$$

where $\rho$ is pure time preference, $\eta$ is the elasticity of marginal utility of consumption (aversion to inequality across time), and $g$ is the growth rate of consumption.

**Example: Sensitivity of Future Damages to the Discount Rate**

Present value of a damage of 1,000 MU occurring in 100 years:

| Parameters | $r$ | Present value |
| --- | --- | --- |
| $\rho = 1.5\%$, $\eta = 1.5$, $g = 2\%$ | $1.5 + 3.0 = 4.5\%$ | $1000/1.045^{100} \approx 12.3$ MU |
| $\rho = 0.1\%$, $\eta = 1$, $g = 1.3\%$ | $0.1 + 1.3 = 1.4\%$ | $1000/1.014^{100} \approx 249$ MU |

**Output**

The lower rate raises the present value of the same far-future damage by about 20 times. This is the main reason different climate analyses reach very different policy conclusions, and why many frameworks examine ranges of rates, **declining discount rates** for long horizons, and explicit treatment of uncertainty and catastrophic tails.

Other issues in cost-benefit analysis: distributional weights, irreversibility and option value, risk aversion, ecological thresholds, and non-substitutability of some natural capital. [Inference] Where critical natural capital has no close substitutes, pure monetary aggregation can understate the cost of loss.

### Climate Economics and the Social Cost of Carbon

The **social cost of carbon (SCC)** is the present value of the damages caused by emitting one additional tonne of $CO_2$ now. It is computed with integrated assessment models that combine emissions, climate response, damage functions, and discounting. The SCC is also the efficient Pigouvian price at the optimum.

- Published estimates vary widely depending on the discount rate, damage function, treatment of tail risk, equity weighting, and the geographic scope of damages counted. [Unverified] Official values used by governments differ by jurisdiction and are periodically revised, so consult the current official source for any figure used in analysis.
- An alternative to damage-based pricing is a **target-consistent carbon price**, the price needed to meet a specified emissions pathway, which relies on abatement cost curves instead of damage estimates.
- **Marginal abatement cost curves** rank measures by cost per tonne and show how much abatement is available at each price.

### Carbon Pricing in Practice

| Feature | Notes |
| --- | --- |
| **Emissions trading systems** | Cap on covered emissions with tradable allowances; free allocation versus auctioning affects revenue and competitiveness |
| **Carbon taxes** | Direct price per tonne; predictable cost, uncertain quantity |
| **Border carbon adjustments** | Charge on embedded emissions of imports to reduce **carbon leakage** (production shifting to less regulated regions); design and trade-law compatibility are debated |
| **Revenue recycling** | Revenues can fund tax cuts (the "double dividend" hypothesis, whose strength is contested), clean investment, or per-capita dividends |
| **Distributional effects** | Energy taxes can be regressive; targeted transfers or dividends can offset burdens |
| **Complementary policies** | Prices alone may not overcome market barriers such as split incentives, information gaps, network effects, and capital constraints |

### Internalizing Externalities Inside Organizations

Companies can apply the same logic voluntarily. An **internal carbon price** adds a notional or real charge per tonne to decisions.

| Approach | Description |
| --- | --- |
| **Shadow price** | Notional price used in investment appraisal and procurement scoring; no cash transfer |
| **Internal carbon fee** | Business units pay a charge, funding a sustainability budget |
| **Hybrid** | Fee for operations, shadow price for capital projects |

**Example: Investment Appraisal with a Shadow Carbon Price**

| Parameter | Value |
| --- | --- |
| Capital cost | 1,000,000 MU |
| Annual energy cost saving | 150,000 MU for 10 years |
| Annual emissions reduction | 400 $tCO_2$ |
| Discount rate | 8% |
| Internal carbon price | 100 MU per tonne |

Annuity factor: $\frac{1 - 1.08^{-10}}{0.08} \approx 6.710$.

$$NPV_{no\ carbon} = 150{,}000 \times 6.710 - 1{,}000{,}000 \approx 6{,}500$$



$$NPV_{carbon} = (150{,}000 + 40{,}000) \times 6.710 - 1{,}000{,}000 \approx 274{,}900$$

**Output**

Without a carbon price the project is marginal, and with a shadow price of 100 MU per tonne it clearly passes the hurdle. The same method applies to supplier selection (adding the carbon cost of a supplier's product footprint to its price), packaging choices, and logistics modes.

Related corporate practices include **true cost accounting** (monetizing environmental and social impacts alongside financial results), **environmental profit and loss statements**, and natural capital assessments that estimate dependencies and impacts on ecosystems.

### Natural Capital and Broader Frameworks

- **Natural capital accounting** (for example the UN System of Environmental-Economic Accounting) records stocks and flows of environmental assets alongside the national accounts, addressing the fact that GDP omits depletion and degradation.
- **Ecosystem services** are commonly grouped as provisioning, regulating, supporting, and cultural, and are used to frame dependencies and valuation.
- **Planetary boundaries** and safe-operating-space concepts argue that some limits are better handled as constraints than as prices.
- **Sustainability concepts:** weak sustainability allows substitution between natural and manufactured capital, while strong sustainability requires maintaining critical natural capital. The choice affects instrument design and valuation.
- **Nature-related financial disclosure** frameworks extend climate-style reporting to biodiversity dependencies and impacts.

### Complications and Critiques

- **Rebound effect:** efficiency gains can lower the effective price of a service and increase use, offsetting part of the savings.
- **Environmental Kuznets curve:** the hypothesis that pollution first rises then falls with income. [Inference] Evidence is mixed and pollutant-specific, and it should not be treated as a reason to postpone policy.
- **Behavioral factors:** present bias, limited attention, and social norms affect responses to prices, supporting complementary nudges and defaults.
- **Political economy:** concentrated losers and diffuse beneficiaries make pricing hard to adopt, so compensation, phase-in, and transparent revenue use matter.
- **Equity and just transition:** costs and benefits fall unevenly across income groups, regions, and generations.
- **Measurement and enforcement:** pricing requires credible monitoring, reporting, and verification of emissions and impacts.
- **Second-best problems:** existing subsidies, taxes, and regulations can interact with new instruments, so marginal analysis should be done in the context of existing distortions.

### Digital Maturity Perspective

Internalizing externalities depends on measurement. Digital capabilities that support it include automated carbon accounting, sensor and satellite monitoring, product-level footprint data exchange, traceability systems, digital twins for scenario testing, and analytics that attach prices or shadow prices to operational decisions. These data flows turn environmental impacts into auditable inputs for procurement, capital allocation, and reporting, which reduces the information gaps that sustain externalities.

### Common Pitfalls

- **Equating a price with a solution.** Prices work only if covered emissions are measured, the price is credible and stable, and behavior can respond.
- **Ignoring uncertainty ranges.** Single-point valuations or discount rates hide the sensitivity of conclusions.
- **Double counting.** Adding overlapping benefits (for example both health and productivity effects of the same improvement) inflates results.
- **Boundary errors.** Excluding upstream or downstream impacts shifts burdens without reducing them.
- **Overreliance on willingness to pay.** Stated values depend on income and information and may not reflect ethical priorities.
- **Neglecting distribution.** Efficient policies can still be unfair or politically unsustainable without compensation.
- **Static analysis.** Innovation, learning curves, and long-run adjustment can change costs substantially.
- **Internal price set too low or applied inconsistently.** A shadow price that does not change decisions is symbolic.

### Implementation Roadmap for Organizations

1. **Identify material externalities** across operations and supply chain (emissions, water, waste, land, biodiversity).
2. **Quantify** impacts using consistent boundaries and credible emission factors or supplier data.
3. **Select valuation approach** (market prices, damage-based or target-consistent carbon price, ecosystem service valuation) and document assumptions.
4. **Set an internal price or valuation policy** with governance: who sets it, how often it is revised, and where it applies.
5. **Embed in decisions:** capital budgeting, procurement scoring, product design, pricing, and performance targets.
6. **Test sensitivity** across prices and discount rates and across regulatory scenarios.
7. **Align with external instruments:** map exposure to carbon markets, border adjustments, and regulation.
8. **Report transparently** and review results against actual outcomes.

**Conclusion**

Environmental economics explains why unpriced environmental costs lead to overuse and provides a toolkit for correcting them: taxes, tradable permits, property rights, liability, standards, and information. Choosing among them depends on the cost structure, uncertainty about damages and abatement costs, monitoring capacity, and distributional goals. Valuation and discounting turn physical impacts into decision-relevant numbers but carry large ethical and methodological uncertainty, so results should be reported with ranges. For organizations, internal carbon prices and true-cost accounting apply the same logic to investment and procurement. Specific prices, rates, and regulatory parameters change over time and vary by jurisdiction, so they should be taken from current official sources.

**Related Topics**

- Carbon pricing mechanisms: emissions trading systems and carbon taxes in detail
- Social cost of carbon and integrated assessment models
- Marginal abatement cost curves and transition cost analysis
- Natural capital accounting and ecosystem service valuation
- Internal carbon pricing and shadow pricing in corporate finance
- Border carbon adjustment and carbon leakage
- Climate risk: physical and transition risk valuation
- Behavioral economics and environmental policy design
- Sustainable finance instruments and disclosure frameworks