## Carbon Pricing and Internal Carbon Prices


### Overview

Carbon pricing assigns a monetary value to greenhouse gas emissions, converting an environmental externality into a quantifiable cost that can be incorporated directly into Total Cost of Ownership (TCO) and Make-or-Buy models. Internal carbon pricing is the organizational application of this concept — a self-imposed cost per ton of emissions applied to internal decision-making, independent of whether an external regulatory carbon price legally applies to the organization's operations.

### External Carbon Pricing Mechanisms

**Cap-and-Trade / Emissions Trading Systems (ETS)**

- Regulators set a total emissions cap and issue tradable allowances; the market price of allowances (e.g., EU ETS allowance price) becomes the effective carbon price for covered entities.
- Price is market-determined and can fluctuate significantly based on policy tightening, economic activity, and allowance supply.

**Carbon Tax**

- A fixed, government-set price per ton of $CO_2e$ emitted, applied directly to fuel use, energy consumption, or emissions reporting. More price-predictable than ETS mechanisms but does not guarantee a specific emissions outcome.

**Carbon Border Adjustment Mechanisms (CBAM)**

- Emerging mechanisms (e.g., the EU CBAM) that apply a carbon price to imported goods based on the embedded emissions of their production, extending carbon pricing exposure into international supply chains — directly relevant to Make-or-Buy decisions involving offshore manufacturing or sourcing.

### Internal Carbon Pricing (ICP) Approaches

**Shadow Price**

- A notional carbon price used only for internal decision analysis and capital allocation; no actual money changes hands. Applied to project evaluation, investment appraisal, and — relevant here — Make-or-Buy comparisons, to stress-test whether a decision remains favorable under anticipated future regulatory carbon costs.

**Internal Carbon Fee (Implicit Price)**

- An actual internal charge levied on business units based on their emissions, with proceeds typically redirected to fund efficiency projects or renewable energy investment. Unlike a shadow price, real internal cash flows are affected.

**Implicit Price (Derived from Target)**

- A carbon price backed out from the marginal cost of achieving an organization's stated emissions reduction target — effectively "what would we need to pay per ton to hit our target through abatement investment," used as a benchmarking figure rather than a charge.

### Setting an Internal Carbon Price: Common Reference Points

- **Social Cost of Carbon (SCC)**: an estimate of the economic damage caused by one additional ton of $CO_2e$ emissions, often derived from government or academic models (e.g., US EPA estimates, IWG on Social Cost of Greenhouse Gases). Provides an externality-grounded reference point rather than a market-derived one.
- **Prevailing or projected regulatory carbon price**: using current or forecasted ETS/carbon tax rates in jurisdictions where the organization operates, to internally anticipate future compliance cost exposure.
- **Marginal Abatement Cost (MAC)**: the cost of the next available unit of emissions reduction available to the organization, used to align internal pricing with actual investment tradeoffs the organization faces.

[Inference: Organizations frequently set internal carbon prices below the full Social Cost of Carbon, since SCC estimates are calibrated to global externality damage rather than to what is operationally actionable for a single organization; the resulting price is typically a pragmatic compromise rather than a value with a single academically "correct" answer.]

### Integration into TCO and Make-or-Buy Models

$$TCO_{carbon-adjusted} = TCO_{base} + p_{carbon} \cdot \left( E_{make} - E_{buy} \right)$$

Where $p_{carbon}$ is the selected internal (or external) carbon price per ton of $CO_2e$, and $E_{make}$, $E_{buy}$ represent the total estimated lifecycle emissions in tons of $CO_2e$ for each alternative, typically sourced from a Life Cycle Assessment integration process. A positive value of this adjustment term increases the relative cost of whichever alternative has higher associated emissions, directly influencing the comparative ranking of Make versus Buy.

### Decision Flow for Applying Internal Carbon Pricing

```mermaid
flowchart TD
    A[Identify Applicable Regulatory Carbon Price] --> B{Regulated Jurisdiction?}
    B -->|Yes| C[Use Compliance Carbon Price as Floor]
    B -->|No| D[Select Internal Carbon Price Methodology]
    D --> E[Shadow Price via SCC]
    D --> F[Marginal Abatement Cost]
    D --> G[Internal Carbon Fee]
    C --> H[Apply Price to Make vs Buy Emissions Estimates]
    E --> H
    F --> H
    G --> H
    H --> I[Adjusted TCO Comparison]
    I --> J[Sensitivity Analysis Across Price Range]
```

### Key Points

- A single point-estimate carbon price should generally be supplemented with **sensitivity analysis across a plausible price range**, since regulatory carbon prices are politically and economically volatile, and internal price selection itself involves normative judgment rather than objective calculation.
- Applying an internal carbon price to a Make-or-Buy decision does not require the organization to be subject to an external carbon-pricing regulation — internal pricing is a voluntary decision-support tool used specifically to anticipate future regulatory exposure and align near-term decisions with long-term decarbonization commitments.
- Carbon Border Adjustment Mechanisms are increasingly relevant to outsourcing and offshoring decisions specifically, since they can convert previously externalized offshore emissions into a direct, quantifiable import cost.
- The gap between an organization's internal carbon price and full Social Cost of Carbon estimates represents an explicit acknowledgment that internal pricing is a pragmatic operational tool, not a claim of having fully internalized the true societal cost of emissions.
- Internal carbon pricing interacts with, but is methodologically distinct from, the shadow pricing used in Environmental Cost Accounting and Life Cycle Assessment Integration — carbon-specific pricing is typically the most mature and standardized component of a broader environmental cost internalization effort, while other impact categories (water, biodiversity) remain less standardized.

### Example

An organization comparing in-house ("Make") server infrastructure against outsourced cloud hosting ("Buy") for a document management system estimates that the Make alternative would generate 40 tons of $CO_2e$ annually (based on local grid carbon intensity) while the Buy alternative, hosted on a cloud provider with a documented renewable energy mix, would generate an equivalent of 15 tons of $CO_2e$ annually. Applying an internal carbon price of $50 per ton, this translates to a $2,000 annual carbon-cost disadvantage for the Make alternative in the adjusted TCO comparison. Running the same calculation at a higher sensitivity price of $150 per ton (reflecting a plausible future regulatory scenario) widens this disadvantage to $3,750 annually, illustrating how the choice of carbon price materially affects the decision's robustness under different future policy environments.

### Related Topics

- Social Cost of Carbon (SCC) Estimation Methodologies
- Emissions Trading Systems and Compliance Carbon Markets
- Carbon Border Adjustment Mechanisms (CBAM) and Supply Chain Exposure
- Marginal Abatement Cost Curves for Corporate Decarbonization
- Sensitivity and Scenario Analysis in Environmental-Adjusted TCO Models