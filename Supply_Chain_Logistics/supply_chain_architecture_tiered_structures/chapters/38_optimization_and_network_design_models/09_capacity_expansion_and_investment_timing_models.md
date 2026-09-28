## Capacity Expansion and Investment Timing Models


### Overview

Capacity expansion and investment timing models determine not only how much capacity to add to a supply chain network (a plant, a distribution center, a production line) but when to add it, addressing the temporal dimension of capacity planning that static network design models typically hold fixed. These models balance the trade-off between building ahead of demand (accepting underutilized capacity and earlier capital outlay in exchange for avoided future capacity shortfall and reduced expansion cost escalation) against building just-in-time to demand (minimizing capital outlay and underutilization risk at the cost of potential capacity shortfall during the buildout lag).

### The Core Timing Trade-off

**Why Timing Is a Distinct Decision from Sizing**

A network design or facility location model typically answers "how much capacity, where." Capacity expansion and investment timing models answer the complementary question of "when," which matters because demand grows over time (rather than appearing instantaneously), capacity additions frequently cannot be built instantaneously (there is a construction or ramp-up lag), and capital has a time value (a dollar spent later is worth more today than a dollar spent now, all else equal).

$$\text{Total Cost} = \sum_{t} \left[ \text{Discounted Capital Cost}(t) + \text{Discounted Shortfall Cost}(t) + \text{Discounted Underutilization Cost}(t) \right]$$

**Key Points**

- Building capacity too early results in underutilized assets generating carrying cost (depreciation, financing cost, opportunity cost of capital) without corresponding revenue or output benefit during the underutilized period
- Building capacity too late results in capacity shortfall, typically addressed through lost sales, expedited/premium alternate sourcing, or customer service degradation, all of which carry a cost that the timing model must weigh against the cost of earlier investment
- The optimal timing decision is sensitive to the demand growth rate assumption, the construction/ramp-up lag, and the discount rate used, meaning capacity timing recommendations should be presented with explicit sensitivity analysis across these key assumptions rather than as a single fixed answer

### Economies of Scale and Capacity Expansion Sizing

**The Fundamental Tension**

Larger capacity increments typically carry a lower cost per unit of capacity (economies of scale in construction and equipment), but also mean a longer period of underutilization before demand grows to fill the added capacity, and a larger single capital outlay concentrated at one point in time. Smaller, more frequent capacity increments reduce underutilization and spread capital outlay over time, but forgo scale economies and incur the fixed/setup cost of each expansion event repeatedly.

**Manne's Capacity Expansion Model**

A foundational result in this literature (Manne, 1961) formalizes this trade-off for a single facility experiencing steadily growing demand, deriving the economically optimal capacity increment size and expansion interval as a function of the demand growth rate, the economies-of-scale cost function, and the discount rate.

$$\text{Cost of Capacity Increment} = K \cdot Q^{\alpha}$$

where $Q$ is the capacity increment size, $K$ is a cost scaling constant, and $\alpha$ (typically between 0.6 and 0.8 in many industrial contexts) is the scale economies exponent, with $\alpha < 1$ representing genuine economies of scale (cost grows sub-linearly with capacity size, so doubling capacity costs less than double). [Inference: the specific value of $\alpha$ is highly industry- and technology-specific and should be estimated from the actual cost data of the facility type under consideration rather than assumed from a generic range.]

The Manne model result shows that, under specific assumptions (constant demand growth rate, this power-law cost structure, and a constant discount rate), there is an economically optimal "capacity expansion multiple" balancing the scale-economy benefit of larger increments against the higher underutilization and earlier capital cost they entail, providing a foundational, closed-form benchmark against which more complex, numerically solved models can be compared.

**Key Points**

- The Manne model's core insight, that optimal capacity increment size increases with the degree of scale economies and the demand growth rate, and decreases with the discount rate, remains conceptually valid even though most real-world applications require more complex numerical optimization (rather than Manne's original closed-form solution) to handle realistic complications such as multiple facility types, network interactions, and non-constant demand growth
- Genuine economies of scale ($\alpha$ meaningfully below 1) justify larger, less frequent capacity increments; industries or technologies with limited scale economies ($\alpha$ closer to 1) favor smaller, more frequent, demand-following increments, making accurate estimation of this parameter for the specific facility/technology type a material input to the timing and sizing decision

### Formal Multi-Period Capacity Expansion Model

**MILP Formulation**

Extending the static facility location structure into a multi-period setting, with binary expansion-timing decisions:

$$\text{Minimize} \sum_{t} \delta^t \left[ \sum_i F_i \cdot z_{it} + \sum_{i,j} C_{ij} \cdot x_{ijt} \right]$$

Subject to:

$$K_{it} = K_{i,t-1} + \Delta K_i \cdot z_{it} \quad \text{(capacity evolves based on expansion decisions)}$$



$$\sum_j x_{ijt} \leq K_{it} \quad \forall i, t \quad \text{(capacity constraint each period)}$$



$$\sum_i x_{ijt} = D_{jt} \quad \forall j, t \quad \text{(demand satisfaction each period)}$$

Where $z_{it}$ is a binary variable indicating whether an expansion of size $\Delta K_i$ occurs at facility $i$ in period $t$, $\delta$ is the discount factor, and other terms follow the network design notation.

**Key Points**

- This formulation directly extends the static facility location MILP with a time dimension and capacity-evolution constraints, and inherits the same computational scaling challenges (as covered under Mixed-Integer Linear Programming for network optimization), with problem size growing substantially as the number of time periods increases
- Discounting future costs (via $\delta^t$) is essential in multi-period capacity models, since without it the model would treat capital spent in year 10 as equally costly as capital spent today, systematically biasing the model toward delaying investment further than genuinely economically optimal, or conversely (if discounting is applied incorrectly) toward premature investment

### Real Options Approach to Capacity Timing

**Why Traditional NPV/Discounted Cash Flow Analysis Can Understate Flexibility Value**

Standard discounted cash flow evaluation of a capacity investment decision typically assumes a fixed, committed investment path decided today. Real options analysis instead recognizes that capacity investment decisions frequently contain embedded flexibility, the option (not obligation) to expand further if demand materializes favorably, or to delay/abandon further expansion if it does not, and that this flexibility itself has quantifiable value analogous to a financial option.

**Core Real Options Types in Capacity Planning**

- **Option to expand**: building initial capacity with excess land, utility connections, or structural capacity that enables cheaper future expansion, valued as a call option on future demand growth
- **Option to defer**: the value of waiting for more information (demand signal, cost trend, technology maturity) before committing to a capacity investment, valued as a call option on the investment opportunity itself
- **Option to abandon/contract**: the value of being able to scale back or exit a capacity commitment if demand does not materialize as expected, valued as a put option

$$\text{Value of Flexible Investment} = \text{NPV of Base Plan (no flexibility)} + \text{Value of Embedded Real Options}$$

**Key Points**

- Real options analysis is particularly valuable specifically when uncertainty is high and irreversibility is significant, characteristics that describe major capacity investment decisions (a large plant is expensive to reverse) more than they describe smaller, more easily reversible decisions, explaining why this framework is applied selectively to major capital decisions rather than universally
- Quantifying real options value formally (using option-pricing methods adapted from financial options theory, such as binomial lattice models) requires estimating a volatility parameter for the underlying uncertain variable (demand, cost), which faces similar estimation challenges to the uncertainty inputs required for stochastic programming and robust optimization, and is frequently addressed with a combination of quantitative estimation and structured scenario-based judgment rather than pure statistical estimation alone
- Even where formal option-pricing quantification is not pursued, real options thinking provides valuable qualitative discipline: explicitly identifying and valuing the flexibility embedded in a capacity plan (rather than evaluating only a single fixed commitment path) frequently changes the relative attractiveness of phased-investment strategies compared to a naive NPV comparison that ignores this flexibility

### Capacity Timing Decision Framework (svg_diagram)

```mermaid
flowchart TD
    A["Forecast Demand Growth
    Trajectory & Uncertainty"] --> B{"High Uncertainty +
    High Irreversibility?"}
    B -->|"Yes"| C["Real Options Analysis:
    Value flexibility to
    expand/defer/abandon"]
    B -->|"No, relatively
    predictable"| D["Multi-Period MILP:
    Optimize expansion
    timing and sizing"]
    C --> E["Phased Investment Plan
    with Built-In Decision Points"]
    D --> F["Fixed Multi-Period
    Expansion Schedule"]
    E --> G["Monitor Demand Signal;
    Exercise Options as
    Uncertainty Resolves"]
    F --> H["Execute Schedule;
    Revisit Periodically as
    Forecasts Update"]
```

### Worked Example: Build-Ahead vs. Just-in-Time Expansion

A company forecasts demand growing from 80,000 to 140,000 units over 5 years and is deciding between two capacity strategies for a new production line:

| Strategy | Approach | 5-Year Total Discounted Cost |
| --- | --- | --- |
| Build-Ahead | Build full 140,000-unit capacity in Year 1 | $18.2M (higher upfront capital, but avoids any shortfall cost and captures scale economies) |
| Just-in-Time | Build in three increments (Year 1: 90,000; Year 3: 120,000; Year 5: 140,000) | $16.8M (lower capital concentration and reduced underutilization, but incurs modest expansion setup cost repetition and brief capacity-tight periods) |

The Just-in-Time phased strategy shows a lower total discounted cost in this illustrative example, reflecting the reduced underutilization cost outweighing the forgone scale economies and repeated setup costs, but this result is highly sensitive to the specific demand growth trajectory, discount rate, and scale-economy parameters assumed, and a different combination of these inputs could favor the Build-Ahead strategy instead. [Inference: this specific numerical comparison is illustrative; the actual optimal strategy for any real capacity decision depends entirely on the specific cost structure, demand forecast, and discount rate applicable to that decision and must be calculated from that data.]

### Common Pitfalls

- Evaluating a single fixed capacity investment timeline using standard discounted cash flow analysis without considering the value of embedded flexibility (option to expand, defer, or abandon), potentially undervaluing a phased investment strategy relative to a single large commitment
- Assuming a generic economies-of-scale exponent rather than estimating it from actual cost data for the specific facility type and technology under consideration
- Ignoring construction or ramp-up lag time when timing capacity decisions, leading to capacity coming online later than actually needed to avoid shortfall
- Treating a capacity expansion timing recommendation as a fixed, one-time decision rather than a plan to be revisited as demand forecasts, cost structures, and competitive conditions evolve over the planning horizon

**Related Topics**

- Supply chain network design and facility location models
- Stochastic programming and robust optimization
- Real options valuation and binomial lattice models
- Multi-echelon inventory models and safety stock timing
- Total Supply Chain Cost and Cost to Serve metrics
- Scenario planning and demand forecasting under uncertainty