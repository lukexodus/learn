## Product Life Cycle Stages and Supply Chain Implications


### Conceptual Foundation

The **Product Life Cycle (PLC)** describes the trajectory of a product's sales volume and market demand from launch through eventual discontinuation, conventionally divided into four stages: **Introduction**, **Growth**, **Maturity**, and **Decline**. While the PLC is traditionally treated as a marketing framework, each stage imposes distinct and often conflicting requirements on BOM architecture, supplier tier structure, production strategy (MTS/ATO/MTO/ETO), and CODP positioning — meaning the optimal supply chain configuration for a given product is not static but must evolve as the product moves through its lifecycle. This section integrates the PLC lens across every architectural concept established earlier in this chapter.

```mermaid
graph LR
    A["Introduction"] --> B["Growth"] --> C["Maturity"] --> D["Decline"]
```

### Stage-by-Stage Demand and Volume Characteristics

| Stage | Demand Volatility | Volume Trend | Forecast Accuracy |
| --- | --- | --- | --- |
| Introduction | Very high | Low, rising slowly | Poor — little historical data exists |
| Growth | High | Rapidly increasing | Improving but still unstable |
| Maturity | Low | Stable/peak, flattening | High — extensive historical data |
| Decline | Moderate-to-high (erratic) | Falling, often unpredictably | Deteriorating again as market exits |

[Inference] Forecast accuracy in the Decline stage often degrades in a different way than in Introduction — Introduction-stage error stems from insufficient data, while Decline-stage error frequently stems from erratic, non-stationary demand as customers shift to substitute products at uneven rates. Both stages exhibit poor forecastability, but the underlying statistical cause differs, which has implications for which planning techniques are appropriate at each end of the lifecycle.

### Introduction Stage: Supply Chain Implications

- **CODP Positioning**: [Inference] Given poor forecast accuracy and typically low, uncertain volume, the Introduction stage generally favors positioning the CODP further upstream (toward MTO or ETO) to avoid committing finished-goods inventory against an unreliable forecast — this connects directly to the CODP positioning factors discussed earlier, where low forecast accuracy was identified as a driver toward upstream OPP placement.
- **Supplier Tier Structure**: Early-stage products frequently rely on suppliers already engaged through Early Supplier Involvement during development, since new supplier qualification lead time is difficult to absorb during a launch window; Tier 1 relationships established during ESI are typically carried directly into initial production.
- **Component Commonality**: Introduction-stage products benefit disproportionately from being designed on an existing common platform (per the commonality practices discussed earlier) rather than an entirely novel BOM, since this allows the new product to inherit already-qualified supplier relationships and known process capability rather than requiring a full new supplier base.
- **BOM Volatility**: Engineering changes are typically most frequent during Introduction as early field performance data informs design refinement — this creates tension with supplier tooling investment, since Tier 1/2 suppliers are reluctant to commit to high-volume tooling against a BOM still subject to revision.

### Growth Stage: Supply Chain Implications

- **CODP Repositioning**: As demand volume increases and forecast accuracy improves, the CODP can typically be moved downstream (toward ATO or MTS) to capture the risk-pooling and lead-time benefits discussed under the CODP topic, provided the underlying commonality and interface standardization preconditions are met.
- **Supplier Capacity Scaling**: The primary Growth-stage supply chain challenge is often supplier capacity rather than supplier selection — existing Tier 1/2/3 suppliers qualified during Introduction must scale output, which may require capital investment in additional tooling or, if capacity constraints bind, qualification of a second source (directly leveraging the dual-source feasibility principle from Design for Supply Chain).
- **Standardization Pressure**: [Inference] Rapid Growth-stage demand often creates organizational pressure to introduce product variants quickly to capture emerging market segments, which — absent disciplined Standardization Review Board governance — can lead to uncontrolled part proliferation at exactly the moment when commonality would be most valuable for scaling production efficiently.

```mermaid
flowchart TD
    A["Growth-stage demand surge"] --> B{"Existing supplier<br/>capacity sufficient?"}
    B -->|Yes| C["Scale via existing<br/>Tier 1/2/3 relationships"]
    B -->|No| D{"Capital investment in<br/>tooling feasible?"}
    D -->|Yes| E["Invest in incumbent<br/>supplier capacity expansion"]
    D -->|No| F["Qualify second source<br/>(dual-sourcing per DfSC)"]
```

### Maturity Stage: Supply Chain Implications

- **CODP Optimization**: With high, stable forecast accuracy, the Maturity stage is typically where MTS or ATO strategies deliver maximum benefit — this is the stage where the risk-pooling mathematics discussed under CODP are most favorable, since $\sigma_{LT}$ is minimized by stable, well-characterized demand.
- **Cost Optimization Focus**: Maturity is typically when should-cost modeling (introduced under BOM-tier mapping) and commonality-driven volume consolidation deliver their greatest returns, since stable, high-volume demand justifies the negotiation leverage and tooling amortization that both practices depend on.
- **Standardization Consolidation**: Mature products are prime candidates for retrospective Group Technology (GT) coding review and Preferred Parts List consolidation — since the pressure to move fast (characteristic of Introduction/Growth) has subsided, this stage often presents the best opportunity to rationalize any part proliferation that occurred earlier in the lifecycle.
- **Value Engineering**: [Inference] Maturity-stage products are commonly subject to formal value engineering / value analysis exercises, revisiting design decisions made under Introduction-stage time pressure to identify cost-reduction opportunities now that stable volume justifies the analysis effort — though the specific return on any given value engineering initiative is product-dependent and not guaranteed.

### Decline Stage: Supply Chain Implications

- **CODP Reversal**: As volume falls and demand becomes erratic, the rationale for downstream (MTS/ATO) positioning weakens; organizations frequently reverse the Maturity-stage CODP positioning back toward MTO to avoid carrying finished-goods inventory risk against declining, unpredictable demand.
- **End-of-Life (EOL) and Last-Time-Buy Planning**: A Decline-stage-specific supply chain activity with no direct analog in earlier stages — as component suppliers (particularly at Tier 3/4, producing standardized commodity inputs) discontinue production lines for low-volume legacy parts, the OEM must plan a **Last-Time-Buy (LTB)**: a final bulk purchase sized to cover remaining product-line demand through planned discontinuation.

```mermaid
flowchart TD
    A["Supplier issues<br/>End-of-Life (EOL) notice<br/>for a component"] --> B["Calculate remaining<br/>demand through planned<br/>product discontinuation"]
    B --> C["Determine Last-Time-Buy<br/>(LTB) quantity"]
    C --> D{"LTB quantity economically<br/>viable to hold in inventory?"}
    D -->|Yes| E["Execute LTB order;<br/>hold in strategic inventory"]
    D -->|No| F["Initiate redesign to<br/>substitute part, or<br/>discontinue product early"]
```

- **Component Obsolescence Risk Concentration**: [Inference] Decline-stage obsolescence risk is generally highest for components exhibiting low commonality (per the DCI/CI metrics discussed earlier), since a component used only in a single declining product line has no other demand source to justify continued supplier production, whereas a common part shared across multiple products (including ones still in Growth or Maturity) remains commercially viable for the supplier to continue producing.
- **Supplier Relationship Wind-Down**: Tier 1/2/3 relationships established under long-term agreements may require formal wind-down negotiation, particularly where minimum-volume commitments exist; this is a contractual and commercial process distinct from the technical BOM/tier governance discussed earlier, but informed by the same tier-mapping data.

**Key Points**

- Every architectural and governance mechanism established earlier in this chapter — BOM-to-tier mapping, commonality/standardization, DfSC, ESI, MTS/ATO/MTO/ETO, CODP, and postponement — is not a one-time design decision but a configuration that should be periodically reassessed as the product moves through PLC stages.
- The single most common failure mode [Inference] is treating the supply chain configuration established at launch (Introduction stage) as fixed, rather than deliberately repositioning the CODP and reassessing supplier tier strategy as forecast accuracy and volume evolve through Growth and Maturity — this is a general risk pattern rather than a universally observed outcome, since the appropriate cadence and magnitude of reassessment is organization- and industry-specific.
- Last-Time-Buy planning is the clearest example in this chapter of a supply chain activity with no meaningful counterpart in the Introduction/Growth/Maturity stages, making Decline-stage planning processes structurally distinct rather than a simple inverse of earlier-stage practices.

### Integrated View Across the Chapter

```mermaid
flowchart LR
    subgraph Intro["Introduction"]
        I1["CODP: Upstream<br/>(MTO/ETO)"]
        I2["Supplier base:<br/>ESI-derived"]
    end
    subgraph Growth["Growth"]
        G1["CODP: Shifting<br/>downstream"]
        G2["Supplier base:<br/>Capacity scaling,<br/>dual-sourcing"]
    end
    subgraph Maturity["Maturity"]
        M1["CODP: Downstream<br/>(ATO/MTS)"]
        M2["Supplier base:<br/>Should-cost optimized,<br/>PPL consolidated"]
    end
    subgraph Decline["Decline"]
        D1["CODP: Reverting<br/>upstream"]
        D2["Supplier base:<br/>LTB planning,<br/>relationship wind-down"]
    end

    Intro --> Growth --> Maturity --> Decline
```

**Related Topics**

- Last-Time-Buy Quantity Calculation Methodologies
- Value Engineering and Value Analysis in Mature Product Lines
- Component Obsolescence Management and Redesign Triggers
- Dynamic CODP Repositioning as a Continuous Planning Process
- Supplier Contract Wind-Down and Minimum Volume Commitment Negotiation
- Demand Forecasting Model Selection by Life Cycle Stage