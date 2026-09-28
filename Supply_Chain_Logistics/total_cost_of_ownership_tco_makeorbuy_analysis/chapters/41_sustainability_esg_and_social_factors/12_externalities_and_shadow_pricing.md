## Externalities and Shadow Pricing


### Overview

Externalities and Shadow Pricing provide the underlying economic theory and valuation methodology that several other frameworks in this chapter apply in practice — including carbon pricing, environmental cost accounting, and Life Cycle Assessment integration. This topic addresses the concept directly: what an externality is, why conventional markets fail to price it, and the range of shadow pricing techniques used to bring externalized costs into a Total Cost of Ownership (TCO) or Make-or-Buy comparison on a consistent monetary basis.

### Core Concepts

**Externality**

A cost or benefit affecting a party that did not choose to incur it, arising as a side effect of an economic transaction between other parties. In procurement contexts, a **negative externality** is the more common concern — a cost imposed on third parties (society, the environment, future generations) that is not reflected in the price paid by the purchasing organization.

**Market Failure and Externalities**

Conventional market prices reflect only the costs and benefits internal to the transacting parties. When production or consumption generates externalities, the market price is said to diverge from the "true" social cost, resulting in market failure — from a decision-theory perspective, this means an organization comparing options purely on market price is implicitly using an incomplete cost signal.

**Shadow Price**

A theoretical or estimated price assigned to a good, service, or externality that does not have an observable market price (or whose market price does not reflect its full social cost), used specifically to enable inclusion in economic or financial analysis. Shadow prices are estimates and policy constructs, not directly observed market transactions, which distinguishes them methodologically from ordinary cost inputs in a TCO model.

### Types of Externalities Relevant to Make-or-Buy Analysis

- **Environmental externalities**: greenhouse gas emissions, water pollution, resource depletion, biodiversity loss — the primary focus of Environmental Cost Accounting and Carbon Pricing and Internal Carbon Prices.
- **Social externalities**: effects on worker welfare, community health, and local economic conditions — connecting to Ethical Considerations in Outsourcing and Offshoring and Supplier Diversity and Local Economic Impact.
- **Congestion and infrastructure externalities**: less commonly discussed in procurement contexts but relevant where a Make-or-Buy decision affects shared infrastructure usage (e.g., logistics network congestion from increased shipping volume under an offshoring decision).

### Shadow Pricing Methodologies

**Revealed Preference Methods**

- Infer the implicit value people place on a non-market good based on related market behavior they actually exhibit. Examples include:
  - **Hedonic pricing**: inferring the value of an environmental attribute (e.g., clean air) from its effect on observable market prices (e.g., property values in areas with differing pollution levels).
  - **Travel cost method**: inferring the value of a natural amenity from the costs people incur traveling to access it.

**Stated Preference Methods**

- Directly survey individuals about their willingness to pay for a non-market good or their willingness to accept compensation for a negative externality (e.g., contingent valuation surveys). Provides flexibility to value goods with no related market behavior to observe, at the cost of relying on hypothetical rather than actual behavior.

**Damage Cost / Avoided Cost Methods**

- Estimate the shadow price based on the cost of the damage caused by the externality, or the cost that would be incurred to avoid or remediate it. The **Social Cost of Carbon**, referenced in Carbon Pricing and Internal Carbon Prices, is a prominent example — it is typically derived from integrated assessment models estimating the economic damage of climate change per additional ton of emissions.

**Regulatory/Policy-Derived Prices**

- Using an existing market-based regulatory price (e.g., an Emissions Trading System allowance price or carbon tax rate) as a practical proxy shadow price, even where the organization is not directly subject to that regulation, on the basis that it reflects a policy-validated societal valuation.

### Shadow Pricing Decision Framework

```mermaid
flowchart TD
    A[Identify Externality] --> B{Related Market Behavior Observable?}
    B -->|Yes| C[Revealed Preference Method]
    B -->|No| D{Damage/Remediation Cost Estimable?}
    D -->|Yes| E[Damage Cost / Avoided Cost Method]
    D -->|No| F{Regulatory Price Exists?}
    F -->|Yes| G[Use Regulatory Price as Proxy]
    F -->|No| H[Stated Preference Survey Method]
    C --> I[Derive Shadow Price Estimate]
    E --> I
    G --> I
    H --> I
    I --> J[Apply Sensitivity Range]
    J --> K[Integrate into TCO Model]
```

### Formal Integration into TCO

Generalizing the pattern used throughout this chapter for specific externality types (carbon, water, labor conditions), the shadow-price-adjusted TCO is:

$$TCO_{adjusted} = TCO_{market} + \sum_{i} p_i^{shadow} \cdot Q_i$$

Where $TCO_{market}$ is the conventional, market-price-based TCO, $Q_i$ is the quantity of externality $i$ generated by a given Make or Buy alternative, and $p_i^{shadow}$ is the shadow price assigned to that externality using one of the methodologies above. Because $p_i^{shadow}$ is inherently an estimate rather than an observed value, best practice is to compute $TCO_{adjusted}$ across a plausible range of $p_i^{shadow}$ values rather than a single point estimate, consistent with the sensitivity analysis approach recommended in Carbon Pricing and Internal Carbon Prices.

### Key Points

- **Shadow prices are constructs, not discovered facts** — different valid methodologies applied to the same externality can produce materially different price estimates, meaning the choice of methodology and the resulting price should be transparently disclosed alongside any Make-or-Buy conclusion that depends on it.
- The **absence of a market price for an externality does not mean its cost is zero** — treating unpriced externalities as having no cost in a TCO comparison is itself a methodological choice (an implicit shadow price of zero), not a neutral default.
- Revealed and stated preference methods carry different tradeoffs: revealed preference methods are grounded in actual behavior but limited to externalities with observable related markets, while stated preference methods can value virtually any externality but depend on the reliability of hypothetical survey responses.
- Regulatory/policy-derived shadow prices (e.g., using an ETS allowance price) offer practical convenience and external legitimacy but may not reflect the true damage cost of the externality, since regulatory prices are themselves the product of political and economic negotiation rather than a pure damage-cost calculation.
- Applying shadow pricing consistently across all Make-or-Buy alternatives being compared is essential for a valid comparison — applying environmental shadow pricing to a "Make" alternative's emissions while leaving a "Buy" alternative's comparable emissions unpriced (often because the latter's data is harder to obtain, as discussed in Supply Chain Emissions Accounting) introduces a systematic bias favoring the less-scrutinized alternative.

### Example

An organization comparing on-premises server infrastructure ("Make") against cloud hosting ("Buy") for its document management system has direct market cost data for both options (energy bills, hosting fees) but must additionally account for the climate externality of each option's emissions, which carries no direct market price. Applying a damage-cost-derived Social Cost of Carbon shadow price (with a defined low, central, and high sensitivity range) to the estimated emissions of each alternative allows the climate externality to be expressed in the same currency units as the conventional TCO figures. If the Make alternative's emissions are higher due to less efficient facility PUE and a higher-carbon-intensity local grid, the shadow-priced climate cost term increases its adjusted TCO relative to the Buy alternative — with the magnitude of that adjustment, and potentially the resulting recommendation, varying across the low-to-high sensitivity range applied.

### Related Topics

- Social Cost of Carbon (SCC) Derivation and Integrated Assessment Models
- Revealed vs. Stated Preference Valuation Methods
- Carbon Pricing and Internal Carbon Prices
- Environmental Cost Accounting
- Sensitivity and Scenario Analysis in Environmental-Adjusted TCO Models