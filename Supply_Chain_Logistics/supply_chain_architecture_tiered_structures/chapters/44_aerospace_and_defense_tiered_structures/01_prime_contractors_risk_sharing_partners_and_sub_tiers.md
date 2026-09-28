## Prime Contractors, Risk Sharing Partners, and Sub Tiers


### Definition and Scope

The aerospace and defense (A&D) supply chain is organized around a distinct tiered structure shaped by the industry's program-based business model, extreme regulatory and certification burden, and typically small production volumes relative to automotive. A Prime Contractor (or "Prime") holds the primary contractual relationship with the end customer (a government defense agency or, in commercial aviation, an airline or leasing entity) and bears overall program accountability. Risk Sharing Partners are suppliers who co-invest capital in program development in exchange for a share of program revenue and, correspondingly, program risk, a structural feature largely absent from the automotive tier model. Sub-Tiers encompass the broader network of component, material, and specialized process suppliers beneath the risk sharing partner level.

### Core Structural Roles

**[TIER] Prime Contractor**

Holds the direct contract with the government customer or aircraft/system integrator relationship, retains overall systems integration and program management responsibility, and bears ultimate accountability for program performance, cost, and schedule to the end customer.

**[TIER] Risk Sharing Partners (RSPs)**

Suppliers, often responsible for major subsystems (e.g., an entire wing structure, an engine, a major avionics suite), who invest their own capital in non-recurring engineering and tooling development in exchange for a negotiated share of program revenue over the product's life, rather than being paid solely on a cost-plus or fixed-price component basis.

**[TIER] Major Subsystem/Structure Suppliers**

Suppliers providing large, complex subsystems without necessarily bearing risk-sharing investment obligations, operating under more traditional supply contract structures while still carrying significant design and integration responsibility.

**[TIER] Sub-Tier Component and Material Suppliers**

The broader network of suppliers providing individual components, specialized materials (e.g., titanium forgings, composite materials), and specialized processes (e.g., precision machining, non-destructive testing) that feed into major subsystem production.

### Comparison to Automotive Tier Structure

| Dimension | Aerospace & Defense | Automotive |
| --- | --- | --- |
| Production volume | Typically low (dozens to low thousands per program) | High (tens of thousands to millions per program) |
| Program duration | Often decades (development plus multi-decade production/sustainment) | Typically 5-8 year model cycles |
| Risk-sharing investment | Common at major supplier level (RSPs) | Rare; suppliers typically paid per-part, not risk-sharing program revenue |
| Certification burden | Extremely high (airworthiness, defense-specific certifications) | High but comparatively less extensive (IATF 16949, safety standards) |
| Customer structure | Government agencies or airlines/lessors, often single or few customers per program | Broad consumer market, multiple OEM customers possible per supplier |

### Risk Sharing Partnership Structure

```mermaid
flowchart TD
    Prime[Prime Contractor: Program Integration]
    RSP1[Risk Sharing Partner: Engine Systems]
    RSP2[Risk Sharing Partner: Wing Structure]
    SubTier1[Sub-Tier: Specialized Materials]
    SubTier2[Sub-Tier: Precision Components]

    Prime -->|Program revenue share, negotiated at program launch| RSP1
    Prime -->|Program revenue share, negotiated at program launch| RSP2
    RSP1 -->|Traditional supply contracts| SubTier1
    RSP2 -->|Traditional supply contracts| SubTier2

    RSP1 -.->|Co-invests own capital in NRE/tooling| Prime
    RSP2 -.->|Co-invests own capital in NRE/tooling| Prime
```

Unlike the automotive Tier 1 model, in which suppliers are typically compensated per-part regardless of overall program sales volume, risk sharing partners in aerospace commit their own development capital upfront and receive compensation tied to program revenue performance over often multi-decade program lifespans, aligning their financial outcomes directly with program commercial success or failure.

### Key Points

- The risk sharing partnership model is a defining structural feature distinguishing aerospace supply chains from the automotive tier structure, requiring major suppliers to co-invest development capital in exchange for revenue-linked compensation rather than standard per-part payment
- Aerospace program durations, often spanning decades of development plus multi-decade production and sustainment phases, create fundamentally different supplier relationship planning horizons than automotive's comparatively shorter model cycles
- Extreme certification burden (airworthiness certification for commercial aviation, defense-specific security and performance certifications) shapes supplier qualification requirements more stringently than even IATF 16949's automotive quality framework
- Low production volumes relative to automotive mean that per-unit fixed cost recovery and program financial viability are more sensitive to actual delivered volumes matching or exceeding forecast, heightening the financial stakes of program risk sharing arrangements

### Example

A prime contractor developing a new commercial aircraft program negotiates a risk-sharing partnership with a major engine manufacturer, who invests substantial capital in engine development and tooling in exchange for a percentage share of revenue from every engine sold over the aircraft program's multi-decade production life, rather than being paid a fixed price per engine regardless of program success. This engine manufacturer, functioning analogously to a risk sharing partner rather than a traditional Tier 1 supplier, in turn sources specialized titanium forgings and precision-machined components from its own sub-tier supplier network under more conventional, non-risk-sharing supply contracts.

### Risks and Trade-offs

- **Program cancellation exposure**: Risk sharing partners face direct financial exposure if a program is cancelled or significantly delayed before reaching the production volumes needed to recover their upfront development investment, a risk not present in traditional per-part supplier compensation models
- **Extended capital recovery horizon**: The multi-decade timeline required to recover risk-sharing investment through revenue share means suppliers must have both the financial strength and strategic patience to absorb a long capital recovery period, disadvantaging smaller suppliers relative to large, well-capitalized firms
- **Alignment versus complexity trade-off**: While risk sharing arrangements align supplier and prime contractor financial incentives toward program commercial success, they introduce significant contractual complexity in defining revenue share terms, program milestones, and dispute resolution mechanisms
- **Limited supplier pool for major risk-sharing roles**: The capital intensity and risk tolerance required for major risk-sharing partnerships restrict this role to a relatively small pool of large, financially robust suppliers, creating potential concentration risk at the top of the aerospace supply chain [Inference: the precise degree of concentration varies by program and subsystem category]

### Related Topics

- Evolution of the Automotive Tier System
- IATF 16949 and Automotive Quality Frameworks
- Tier 1/Tier 2 Financial Fragility and Insolvency Waves
- OEM, Tier 1, Tier 2, and Tier 3 Roles
- Defense and Aerospace Sustainment Costs
- Single-Source and Sole-Source Risk Management