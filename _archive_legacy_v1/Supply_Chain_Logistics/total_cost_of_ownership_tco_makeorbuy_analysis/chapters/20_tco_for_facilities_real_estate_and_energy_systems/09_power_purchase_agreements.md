## Power Purchase Agreements


### Definition and Purpose

A Power Purchase Agreement (PPA) is a long-term contract between an electricity buyer (an organization or utility) and a power generator (typically, in the context most relevant to facilities and corporate energy strategy, a renewable energy developer) under which the buyer agrees to purchase electricity, or the financial value of electricity, at a predetermined price structure over a multi-year term. PPAs are the primary mechanism by which organizations access renewable energy and price certainty without directly owning generation assets, functioning as a Buy-side alternative to the Make-side option of on-site generation ownership covered in Renewable Energy and Storage Economics.

### Key Points

- A PPA converts variable future electricity market/grid price exposure into a fixed or formulaically-defined contract price, providing budget certainty over the contract term — the core financial rationale most commonly cited for PPA adoption
- PPAs exist in two structurally distinct forms — physical and virtual/financial — with different implications for how the buyer's electricity is actually delivered and accounted for
- Evaluating a PPA's cost-effectiveness requires comparison against the PPA price benchmark provided by Levelized Cost of Energy for the underlying generation technology, plus consideration of price risk reduction value beyond pure cost comparison

### Types of Power Purchase Agreements

#### 1. Physical (On-Site) PPA

The generation asset is located on or adjacent to the buyer's facility, and electricity is physically delivered directly to the buyer without passing through the broader grid/wholesale market. Typically used for rooftop or on-site ground-mount solar installations sized to a single facility's load.

#### 2. Physical (Off-Site, Sleeved) PPA

The generation asset is located elsewhere but electricity is physically delivered to the buyer's facility through the grid, with a utility or third party "sleeving" (administratively routing) the contracted power. Requires the generator and buyer to be within the same grid/utility service territory or interconnected market.

#### 3. Virtual/Financial PPA (VPPA)

The buyer and generator settle financially based on the difference between the contracted PPA price and the prevailing wholesale market price, without any physical delivery obligation between them. The generator sells its actual output into the wholesale market at the prevailing price; if the market price is below the PPA strike price, the generator receives a payment from the buyer for the difference, and vice versa if the market price exceeds the strike price. This structure allows the buyer to source renewable energy from a generator located anywhere within the same broader market, not just within their own physical delivery territory, and is the dominant structure for large-scale corporate renewable energy procurement precisely because of this locational flexibility.

$$Settlement_t = (P_{PPA} - P_{market,t}) \times Q_t$$

Where $P_{PPA}$ is the contracted strike price, $P_{market,t}$ is the wholesale market price in period $t$, and $Q_t$ is the contracted or actual generation quantity in period $t$, depending on contract terms (as-generated vs. fixed-volume structures).

### PPA Pricing Structures

| Structure | Description |
| --- | --- |
| Fixed price | A single, constant $/MWh price for the full contract term |
| Fixed with escalator | A starting price that increases by a predetermined percentage annually |
| Collar/floor-ceiling | Price varies with market but is bounded within a minimum and maximum range |
| Index-linked | Price tracks a specified index (e.g., a regional wholesale price index) with a fixed adjustment |

### Key Contract Terms and Evaluation Factors

#### 1. Contract Term Length

PPAs typically run 10–20+ years, aligning with the generation asset's financing period; longer terms generally secure lower contracted prices (since the generator can amortize financing costs over a longer, more certain revenue stream) but commit the buyer to longer-term price exposure to the specific contracted terms.

#### 2. Strike Price vs. Market Price Risk

Because a VPPA is a financial hedge, its value to the buyer depends on how the contracted strike price compares to actual future market prices — a favorable-looking strike price at signing can become a net cost if wholesale market prices fall substantially below it over the contract term, meaning PPA evaluation requires modeling a range of future market price scenarios rather than a single point estimate. [Inference — the degree of price risk exposure depends on the specific market's price volatility and the buyer's own risk tolerance, and is not resolved by contract structure alone]

#### 3. Additionality

Whether the PPA contract is what enables a new generation project to be built (i.e., the project would not have proceeded without the contracted revenue certainty the PPA provides) — a consideration frequently raised in corporate sustainability reporting and renewable energy claims, distinct from the pure financial evaluation of the contract.

#### 4. Renewable Energy Certificates (RECs)

Environmental attributes associated with renewable generation, which may be bundled with the PPA (transferred to the buyer, supporting renewable energy claims) or unbundled (retained by the seller or sold separately), a distinction that materially affects whether a PPA supports a buyer's renewable energy usage claims.

#### 5. Basis Risk

In a VPPA, the risk that the wholesale market price at the buyer's own location/node differs from the settlement price reference point specified in the contract, which can create a mismatch between the hedge's intended and actual value to the buyer — a technical risk factor specific to financial PPA structures that requires attention to the specific pricing node used in contract terms.

### PPA vs. On-Site Ownership Comparison

| Factor | PPA | On-Site Ownership |
| --- | --- | --- |
| Upfront capital requirement | None (or minimal) | Full capital cost of generation asset |
| Balance sheet impact | Generally off-balance-sheet (contract liability, not asset) | Capitalized asset and associated depreciation |
| Price certainty | High, per contracted structure | Dependent on financing structure chosen |
| Operational responsibility | Borne by generator/developer | Borne by owner (or via O&M contract) |
| Site control requirement | None (especially for VPPA) | Requires suitable on-site location |
| Upside if market prices rise | Captured (buyer pays fixed/contracted rate) | Fully captured, no contract constraint |
| Flexibility to change strategy | Limited by contract term | Full ownership flexibility, subject to asset life |

### Evaluation Process

```mermaid
flowchart TD
    A[Define Renewable Energy/Cost Objectives] --> B[Screen Physical vs Virtual PPA Structures]
    B --> C[Solicit and Compare Proposed Strike Prices]
    C --> D[Benchmark Strike Price Against LCOE and Market Forwards]
    D --> E[Model Settlement Outcomes Across Market Price Scenarios]
    E --> F[Assess Additionality, REC Treatment, Basis Risk]
    F --> G[Compare Against On-Site Ownership Alternative]
    G --> H{PPA Terms Meet Financial and Strategic Criteria?}
    H -- Yes --> I[Negotiate Final Contract Terms]
    H -- No --> J[Renegotiate, Seek Alternate Proposals, or Pursue Ownership]
```

### Limitations

- VPPA financial outcomes are inherently uncertain over long contract terms, since they depend on future wholesale market price movements that cannot be forecast with confidence, making scenario-based (rather than single-point) financial modeling standard practice for PPA evaluation [Speculation — the specific range of plausible future market price scenarios is itself a modeling judgment subject to significant uncertainty]
- PPA accounting and financial statement treatment can be complex and jurisdiction/standard-dependent, particularly for structures with features that may trigger derivative accounting treatment [Unverified — specific accounting treatment depends on the applicable standard, contract structure, and jurisdiction and should be confirmed with qualified accounting guidance for the specific contract]
- Long contract terms reduce flexibility to adapt to changing organizational energy needs or strategy shifts relative to shorter-term procurement or ownership structures with more adaptable financing arrangements

### Related Topics

- Levelized Cost of Energy
- Renewable Energy and Storage Economics
- Utility Tariffs and Demand Charges
- Energy Efficiency Investment Analysis
- Sensitivity Analysis
- Environmental and Social Costs in TCO