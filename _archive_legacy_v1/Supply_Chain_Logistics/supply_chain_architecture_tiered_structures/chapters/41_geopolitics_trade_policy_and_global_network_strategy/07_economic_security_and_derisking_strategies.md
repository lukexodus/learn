## Economic Security and Derisking Strategies


### Definition and Context

Economic security is the policy and corporate objective of protecting a country's or company's critical economic functions—supply of essential goods, access to critical technology, financial system integrity—from being weaponized or disrupted by a geopolitical adversary or systemic shock. Derisking is the specific supply chain and investment strategy adopted in pursuit of economic security: reducing concentrated dependency on any single, geopolitically exposed source without pursuing full decoupling (complete severance of economic ties). Derisking is explicitly positioned as a middle path between unrestricted globalization and full economic separation, and has become the dominant framing used by Western governments and multinational firms since the early 2020s.

### Derisking vs. Decoupling vs. Fragmentation

| Concept | Definition | Architectural Implication |
| --- | --- | --- |
| Decoupling | Complete severance of economic/trade ties with a given country or bloc | Full parallel network duplication; rarely pursued in totality due to cost |
| Derisking | Selective reduction of concentrated dependency in specific critical categories while maintaining broader trade relationships | Targeted diversification in flagged categories; business-as-usual elsewhere |
| Geoeconomic fragmentation | Structural bifurcation of global trade along geopolitical alignment lines (a broader systemic trend) | The macro environment derisking strategies respond to; see Geoeconomic Fragmentation and Supply Chain Reconfiguration |

Derisking is narrower and more surgical than full fragmentation response: it targets specific critical categories (advanced technology, critical minerals, essential medicines) rather than reorganizing the entire network along bloc lines.

### Core Derisking Strategies

**Key Points**

- **Category-based dependency screening**: systematically identifying which specific inputs (not entire supplier relationships) carry critical concentration risk, avoiding blanket "de-globalization" in favor of targeted intervention
- **Diversification without exit**: adding alternate sources in different jurisdictions while retaining existing relationships, preserving cost efficiency where risk is acceptable
- **Selective reshoring/friend-shoring**: relocating only the specific tier or process step that carries strategic risk (e.g., final assembly or advanced fabrication) rather than the entire value chain
- **Export-control and investment-screening compliance**: architecture must account for restrictions on outbound investment and technology transfer in flagged categories, in addition to inbound sourcing restrictions
- **Redundancy over efficiency in flagged categories only**: accepting cost premiums for dual-sourcing or buffer stock specifically in categories screened as high-risk, while maintaining lean, cost-optimized sourcing elsewhere

### Derisking Assessment and Response Workflow

```mermaid
flowchart TD
    A[Full Supplier/Product Portfolio] --> B[Screen Against Critical Category Criteria]
    B --> C{Flagged as Strategically Critical?}
    C -->|No| D[Maintain Standard Cost-Optimized Sourcing]
    C -->|Yes| E[Assess Current Concentration and Origin]
    E --> F{Single-Jurisdiction Concentration?}
    F -->|No| G[Monitor, No Structural Change Needed]
    F -->|Yes| H[Select Targeted Derisking Response]
    H --> I[Diversify Source in Flagged Category Only]
    H --> J[Reshore Specific Critical Process Step]
    H --> K[Build Buffer Stock for Flagged Category]
    I --> L[Verify Export-Control / Investment-Screening Compliance]
    J --> L
    K --> L
    L --> M[Periodic Re-Screening as Risk Landscape Shifts]
```

### Category Screening Criteria

A typical derisking screen evaluates each input or supplier relationship against several dimensions before deciding whether targeted action is warranted:

- **Substitutability**: how readily the item can be sourced from alternate, non-concentrated origins
- **Criticality to end product or national function**: whether disruption would halt production of an essential good or critical system
- **Dual-use/security sensitivity**: whether the item has military or critical-infrastructure application subject to export control
- **Current concentration**: degree to which sourcing (including deep-tier origin) is concentrated in a single jurisdiction
- **Reversibility of investment**: whether committing capital to a derisking response (e.g., new capacity) can be adjusted if the risk profile changes

### Example: Corporate Derisking Program Design

A multinational electronics manufacturer establishes a derisking program in response to increasing geopolitical volatility affecting its primary manufacturing base.

1. Cross-functional review screens the full component portfolio (thousands of SKUs) against critical-category criteria, rather than attempting to diversify the entire supplier base
2. Screening identifies a small subset (roughly 5% of components by count, but a larger share of revenue-critical products) meeting criticality and concentration thresholds
3. For that subset, the company pursues a mix of responses: qualifying alternate Tier-2 suppliers in different jurisdictions for the most substitutable items, and building targeted buffer stock for items where no near-term alternate source exists
4. For the roughly 95% of the portfolio not flagged, sourcing remains cost-optimized and unchanged, explicitly avoiding blanket reshoring
5. A recurring quarterly re-screening cycle is established, since concentration and criticality assessments shift as suppliers relocate or new capacity comes online elsewhere

[Inference] The specific percentages and screening outcomes above are illustrative; actual proportions of a portfolio meeting derisking criteria vary substantially by industry and company-specific product criticality.

### Distinguishing Derisking from General Risk Management

Standard supply chain risk management addresses operational disruptions (weather, quality failures, financial distress of a supplier) using probabilistic risk models. Economic security derisking is narrower and more policy-driven:

- It responds specifically to *geopolitically motivated* disruption risk (sanctions, export controls, coercive trade actions), not general operational risk
- It frequently operates under explicit government guidance or requirement (critical technology lists, investment-screening regimes) rather than purely internal risk appetite
- It intersects directly with compliance obligations (see Architecture Governance and Compliance Review), since misjudging a category's criticality can create regulatory exposure, not just operational risk

### Metrics for Derisking Program Effectiveness

- Percentage of critical-category spend with verified multi-jurisdiction sourcing
- Number of SKUs/categories under active derisking screening vs. total portfolio (demonstrating targeted, not blanket, scope)
- Time from emerging risk signal to completed re-screening of affected categories
- Ratio of derisking-related cost premium incurred to total addressable critical-category spend (tracking cost discipline of the targeted approach)

### Common Pitfalls

- Conflating derisking with full decoupling, leading to unnecessary cost from blanket reshoring where targeted diversification would suffice
- Applying derisking screens once and failing to re-screen as geopolitical alignment and technology-control lists evolve
- Underinvesting in deep-tier origin visibility, causing "diversified" Tier-1 sourcing to mask continued concentration at Tier-3/Tier-4
- Treating derisking purely as a procurement exercise without coordinating with export-control compliance and investment-screening functions

**Related Topics**

- Geoeconomic Fragmentation and Supply Chain Reconfiguration
- Strategic Dependencies and Critical Minerals
- Export Control and Sanctions Screening Architecture
- Deep-Tier Supplier Visibility and Mapping Methodologies
- Industrial Policy and Subsidy Regimes