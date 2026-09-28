## Carbon Pricing and Internal Carbon Cost in Sourcing


### Conceptual Foundations

Carbon pricing and internal carbon cost in sourcing is the application of an explicit monetary value to greenhouse gas emissions within procurement and supplier-selection decisions, so that carbon-intensity becomes a quantified input to sourcing cost comparisons rather than an externality invisible to purchasing decisions. It is the sourcing-specific instantiation of the internal carbon pricing mechanism introduced for network optimization and transition risk quantification: the same shadow-price logic ($\tau$ per tonne CO2e) applied not to facility-location or scenario modeling, but to the recurring operational decision of which supplier or material to buy from.

The discipline separates into two distinct pricing origins that a sourcing organization must reconcile:

- **External (compliance) carbon pricing**: government-imposed mechanisms — cap-and-trade systems (e.g., EU ETS) or carbon taxes — that create real, market-priced cost exposure a supplier or the buying organization directly pays.
- **Internal carbon pricing (ICP)**: a self-imposed shadow price an organization applies voluntarily in its own decision-making, used to make future external carbon cost, reputational risk, and target-alignment visible in decisions made today, ahead of and independent of actual regulatory exposure.

**Key Points**

- Internal carbon pricing does not involve an actual cash transfer in most implementations; it is a decision-support mechanism, not an accounting liability, unless implemented as an internal fee (see mechanisms below).
- The core sourcing use case is comparing supplier bids or material choices on a carbon-adjusted total cost basis, structurally identical to the $c_{ij}' = c_{ij} + \tau \cdot e_{ij}$ reformulation used in carbon-constrained network design.
- CDP reporting has tracked a substantial and growing share of large disclosing companies either using or planning to adopt an internal carbon price, reflecting its status as a mainstream (if unevenly implemented) procurement governance tool rather than a fringe practice. [Unverified — specific adoption percentages change year to year; verify against the current CDP report if a precise figure is needed.]

### External Carbon Pricing Mechanisms

Before internal pricing can be calibrated, sourcing teams must understand the external pricing landscape their suppliers actually face, since supplier cost structures — and therefore bid pricing — are directly shaped by it.

**Cap-and-Trade (Emissions Trading Systems)**

Under a cap-and-trade system such as the EU Emissions Trading System (EU ETS), regulators set a total emissions cap and issue allowances; covered entities must hold allowances equal to their actual emissions, trading surplus or deficit on a market. The market-clearing allowance price becomes the effective carbon cost embedded in covered suppliers' operating costs.

**Carbon Tax**

A carbon tax sets a fixed price per tonne of CO2e directly, applied to fuel or emissions at the point of use or extraction, providing more price certainty than cap-and-trade (whose price floats with market supply/demand for allowances) at the cost of less certainty over the resulting emissions quantity.

```mermaid
flowchart LR
    A["External Carbon Price (svg_diagram)<br/>(ETS allowance price or carbon tax rate)"] --> B[Supplier's Direct Compliance Cost]
    B --> C[Embedded in Supplier's<br/>Quoted Price to Buyer]
    C --> D{Buyer's Sourcing Decision}
    D -->|Compare against| E[Internal Carbon Price<br/>Applied to Non-Compliant Suppliers]
```

A critical sourcing asymmetry follows directly from this: suppliers operating in jurisdictions with binding compliance carbon pricing already have that cost reflected in their quoted price, while suppliers in unregulated jurisdictions do not — meaning a naive lowest-quoted-price comparison can systematically favor higher-emission suppliers simply because they face no compliance cost, not because they are genuinely more efficient. Internal carbon pricing exists precisely to correct this distortion in the sourcing decision.

### Internal Carbon Pricing Mechanisms

Three standard ICP implementation mechanisms are recognized in the corporate practice literature (documented extensively by bodies such as CDP and the World Bank's Carbon Pricing Leadership Coalition):

**1. Shadow Price**

The most common mechanism for sourcing decisions: a notional price applied only in decision-analysis (e.g., supplier bid comparison, capital project appraisal) without any actual charge or fund transfer. This is the direct sourcing analog of the $\tau \cdot e_{ij}$ term used in network design cost reformulation.

**2. Internal Carbon Fee**

An actual fee charged to business units based on their emissions, with proceeds typically pooled into a central fund used for decarbonization investment (renewable energy procurement, efficiency projects). Unlike a shadow price, this involves real internal cash flow and therefore directly affects business-unit-level P&L, creating a stronger behavioral incentive at the cost of greater organizational complexity to administer.

**3. Implicit Price (derived from existing targets)**

A carbon price backed into by dividing the marginal abatement cost of meeting an already-committed target (e.g., a Science Based Target) by the required emissions reduction — used less for day-to-day sourcing comparison and more for validating whether current sourcing behavior is consistent with the cost trajectory the target implies.

```mermaid
flowchart TD
    A["Select ICP Mechanism (svg_diagram)"] --> B{Mechanism Type}
    B -->|Shadow Price| C[Applied in decision analysis only<br/>No cash transfer]
    B -->|Internal Fee| D[Actual charge to business units<br/>Funds decarbonization pool]
    B -->|Implicit Price| E[Derived from target's<br/>marginal abatement cost]
    C --> F[Sourcing Bid Comparison]
    D --> F
    E --> G[Target-Consistency Validation]
```

### Calibrating the Internal Carbon Price

Setting $\tau$ requires balancing several reference points, none of which is unambiguously "correct" — this is a governance and strategy decision, not a pure calculation:

- **Social Cost of Carbon (SCC)**: an externality-based estimate of the marginal economic damage from one additional tonne of CO2e, published by bodies such as national environmental agencies; provides a normative anchor but is typically far more volatile and, in some estimates, higher than prices companies commercially adopt.
- **Projected future compliance cost**: forward-looking estimate of what the organization's actual regulatory carbon cost will be under its operating scenario set — directly reusing the scenario analysis apparatus from climate transition risk disclosure, where $\tau_{scenario}$ was applied across NGFS/IPCC-aligned pathways.
- **Target-consistency (implicit) price**: as above, the price consistent with the organization's own committed decarbonization trajectory.
- **Peer/sector benchmarking**: observing the price range disclosed by industry peers via CDP reporting, used to avoid setting a price so far outside sector norms that it either fails to change behavior (too low) or makes the organization uncompetitive in sourcing negotiations (too high, if suppliers cannot match the implied standard).

**Example**

An organization might set separate internal carbon prices for separate purposes: a low, conservative shadow price for routine supplier bid comparisons (reflecting near-term compliance cost expectations), and a substantially higher price for long-horizon capital sourcing decisions such as multi-year supply agreements or facility investments (reflecting the higher long-run SCC-anchored or target-consistency price) — a tiered approach explicitly recommended in ICP governance guidance to avoid a single price point being simultaneously too conservative for long-term decisions and too aggressive for routine ones.

### Application to Supplier Bid Evaluation

**Carbon-Adjusted Total Cost of Ownership**

The standard sourcing application reformulates supplier bid comparison from pure price to carbon-adjusted total cost:

$$TCO_i' = P_i + \tau \times E_i$$

Where $P_i$ is supplier $i$'s quoted price, $E_i$ is the emissions embodied in supplier $i$'s product or service (requiring the activity-based or modeled emissions data discussed under environmental data collection and verification), and $\tau$ is the calibrated internal carbon price.

```mermaid
flowchart TD
    A["Supplier Bids Received (svg_diagram)"] --> B[Collect Embodied Emissions<br/>per Bid via PCF/Questionnaire]
    B --> C{Data Quality Tier<br/>Available?}
    C -->|Primary| D[High-confidence<br/>Carbon-Adjusted TCO]
    C -->|Modeled/Secondary| E[Lower-confidence estimate<br/>flag uncertainty]
    D --> F[Rank Suppliers by<br/>Carbon-Adjusted TCO]
    E --> F
    F --> G[Sourcing Decision]
```

**Worked Example**

Two suppliers bid on the same component:

| Supplier | Quoted price | Embodied emissions | Internal carbon price | Carbon-adjusted TCO |
| --- | --- | --- | --- | --- |
| A | $100.00 | 12 kgCO2e | $150/tonne | $100.00 + (0.012 × 150) = $101.80 |
| B | $97.50 | 28 kgCO2e | $150/tonne | $97.50 + (0.028 × 150) = $101.70 |

At this internal carbon price, Supplier B remains marginally lower on a carbon-adjusted basis despite substantially higher embodied emissions, illustrating that a modest internal carbon price is frequently insufficient to reverse a sourcing decision on its own — it functions more as a directional signal and long-term supplier-engagement lever than as a decisive tie-breaker at typical current price levels, unless $\tau$ is set considerably higher or the emissions differential is larger.

### Governance and Organizational Integration

**Key Points**

- ICP is most effective in sourcing when embedded directly into procurement systems (e.g., as a scoring weight in e-sourcing/RFQ platforms) rather than applied as a separate manual post-hoc analysis, since manual application is easily deprioritized under sourcing-cycle time pressure.
- Supplier-facing transparency about the internal carbon price (disclosing $\tau$ to bidding suppliers) can itself function as a demand signal, incentivizing suppliers to invest in their own emissions reduction to remain price-competitive on the carbon-adjusted basis — an indirect supply-chain decarbonization lever operating through market incentives rather than mandate.
- ICP calibration should be periodically revisited against updated SCC estimates, actual compliance cost trends, and evolving science-based target trajectories rather than fixed permanently at initial adoption, since a stale price can under- or over-weight carbon relative to the organization's actual current risk exposure.

[Inference]: Specific carbon price levels, adoption rates, and named companies' disclosed internal carbon prices change over time and vary substantially by sector and geography; any precise figure cited for illustration above should be treated as an indicative order-of-magnitude example rather than a current benchmark, and verified against current CDP or peer disclosure data if precision is required.

### Related Topics

- Carbon-Adjusted Total Cost of Ownership Modeling in Procurement Systems
- EU ETS and Carbon Border Adjustment Mechanism (CBAM) Effects on Supplier Cost
- Social Cost of Carbon Methodologies and Regulatory Estimates
- Supplier Scorecards Integrating Carbon Metrics into RFQ Evaluation
- Marginal Abatement Cost Curves for Target-Consistent Price Setting
- CDP Internal Carbon Pricing Disclosure and Sector Benchmarking