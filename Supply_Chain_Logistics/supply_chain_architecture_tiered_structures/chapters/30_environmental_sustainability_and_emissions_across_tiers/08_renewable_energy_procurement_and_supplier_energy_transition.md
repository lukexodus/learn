## Renewable Energy Procurement and Supplier Energy Transition


### Definition and Scope

Renewable energy procurement refers to the mechanisms an organization uses to source electricity from renewable generation sources, both for its own operations (informing its Scope 2 market-based accounting, as established under Scope 1, Scope 2, and Scope 3 Emissions Boundaries) and, through extension and encouragement, within its supplier base's operations, where such energy transition reduces the embedded emissions counted in the purchasing organization's Scope 3 Category 1 inventory. This item examines the specific instruments and mechanisms of renewable procurement in technical detail, and connects them to the supplier decarbonization program architecture established in the prior item, since energy transition is frequently one of the single largest available levers for supplier emissions reduction, particularly for suppliers in manufacturing sectors where purchased grid electricity represents a substantial share of their own operational footprint.

### The Renewable Procurement Instrument Hierarchy

```mermaid
flowchart TD
    A[Unbundled Renewable Energy Certificates - RECs] --> E[Additionality / Impact Gradient]
    B[Green Tariffs / Utility Green Power Programs] --> E
    C[Virtual Power Purchase Agreements - VPPAs] --> E
    D[Physical / On-Site Power Purchase Agreements] --> E

    E -.->|Lower cost, lower additionality| A
    E -.->|Higher cost/complexity, higher additionality| D
```

This hierarchy reflects a widely recognized distinction in renewable procurement: instruments differ substantially not only in cost and complexity but in "additionality" — the degree to which the specific purchase caused new renewable generation capacity to be built that would not otherwise have existed, as opposed to merely reallocating claims to existing generation.

### Core Instruments in Detail

**Unbundled Renewable Energy Certificates (RECs)**

Tradable certificates representing the environmental attributes of one megawatt-hour of renewable electricity generation, purchased separately ("unbundled") from the physical electricity itself, allowing an organization to make a renewable energy claim (used in market-based Scope 2 accounting) without any direct financial relationship to a specific generation project or physical electricity delivery. RECs are generally the lowest-cost and lowest-additionality instrument, since purchasing an unbundled certificate from an already-operating renewable facility does not typically cause any new generation capacity to be built.

**Green Tariffs / Utility Green Power Programs**

Programs offered by utilities allowing customers to pay a premium to source a defined portion of their electricity from renewable generation, administered through the customer's existing utility relationship rather than requiring a separate contractual arrangement with a generator, providing a simpler procurement path particularly suited to organizations without the scale or expertise to negotiate a direct power purchase agreement.

**Virtual Power Purchase Agreements (VPPAs)**

Financial contracts in which the purchasing organization agrees to a fixed price for a defined volume of renewable electricity generation from a specific project over a long-term period (commonly 10-15 years), settled financially against the wholesale market price rather than involving physical delivery of electricity to the purchaser, allowing organizations without local access to the generation project's grid to still support and claim environmental attributes from a specific new renewable project.

**Physical / On-Site Power Purchase Agreements**

Contracts involving actual physical delivery of renewable electricity, either from an on-site generation installation (such as rooftop or on-premises solar) or through a direct contractual and physical supply arrangement with a nearby renewable generator, typically offering the highest additionality since these arrangements most directly and demonstrably enable new renewable capacity that serves the specific purchasing organization's load.

**Direct Investment and Co-Development**

The organization directly funds, co-develops, or takes an equity stake in new renewable generation capacity, representing the highest level of direct additionality and typically reserved for organizations with substantial capital resources and long investment horizons.

### Key Points

- **Additionality is central to whether renewable procurement represents genuine decarbonization impact versus accounting reallocation.** Purchasing unbundled RECs from an already-built, already-operating wind farm does not cause any new renewable generation to come online; it primarily allows the purchaser to make a lower market-based Scope 2 claim while the underlying physical grid mix and total renewable generation capacity remain unchanged, which is why organizations and standard-setters increasingly scrutinize whether a given renewable claim reflects genuine additional impact or primarily an accounting benefit.
- **VPPAs have become a favored instrument for large organizations specifically because they combine meaningful additionality with financial and geographic flexibility.** Because a VPPA is a financial rather than physical contract, the purchasing organization can support new renewable capacity in a favorable location for project economics (strong wind or solar resource, available grid interconnection) without needing that project to be physically co-located with or directly connected to the purchaser's own facilities, which explains why VPPAs have become a dominant mechanism among corporate renewable buyers seeking both additionality and flexibility.
- **Applying renewable procurement to supplier energy transition faces additionality and attribution challenges beyond those in an organization's own direct procurement.** When a purchasing organization encourages or supports a supplier's renewable energy transition (rather than procuring renewable energy for its own operations), the question of whether the resulting reduced Scope 3 Category 1 emissions genuinely reflects new renewable capacity, and how to avoid double-counting between the supplier's own Scope 2 claim and the purchasing organization's Scope 3 claim for the same underlying electricity, requires careful accounting coordination between both parties.
- **Renewable procurement addresses only the electricity-related portion of a supplier's footprint, not necessarily its full emissions profile.** For suppliers whose primary emissions come from process emissions, fuel combustion in industrial heat applications, or embedded emissions in raw materials rather than purchased grid electricity, renewable electricity procurement — however effectively executed — addresses only a portion of their total footprint, meaning it should be understood as one lever among several in a supplier decarbonization program rather than a complete solution applicable uniformly across all supplier types.

### Supplier Energy Transition Support Architecture

```mermaid
flowchart TD
    A[Supplier Identified as Hotspot with Significant Electricity-Related Emissions] --> B{Does supplier's electricity represent a large share of its Category-relevant footprint?}
    B -->|No - primarily process/fuel emissions| C[Prioritize other decarbonization levers - process efficiency, fuel switching]
    B -->|Yes| D{Supplier has capacity to independently pursue procurement?}
    D -->|Yes| E[Provide guidance on instrument selection - REC vs green tariff vs PPA]
    D -->|No - limited capacity or scale| F{Multiple suppliers in similar situation?}
    F -->|Yes| G[Facilitate aggregated/shared renewable procurement across supplier cohort]
    F -->|No| H[Consider direct co-investment or financing support for supplier's transition]
    E --> I[Coordinate accounting treatment to avoid double-counting between supplier Scope 2 and buyer Scope 3]
    G --> I
    H --> I
```

This architecture reflects that renewable procurement support for suppliers should be diagnosed against the supplier's actual emissions composition (whether electricity is even the dominant factor) before being applied as a default decarbonization lever, and that smaller suppliers often require facilitated, aggregated procurement mechanisms rather than being expected to independently navigate the same instrument selection a large purchasing organization might undertake for its own operations.

### Example: Aggregated Supplier Renewable Procurement Facilitation

A large purchasing organization identifies, through hotspot analysis, that a cohort of mid-sized component manufacturers collectively represents a significant share of its Category 1 emissions, and that purchased grid electricity is a dominant factor in these suppliers' own footprints. Individually, none of these suppliers has sufficient scale or expertise to negotiate a favorable VPPA independently. The purchasing organization facilitates a buyers' consortium or aggregation program — sometimes offered through third-party renewable energy procurement platforms — allowing these smaller suppliers to collectively access VPPA-scale pricing and project access that would be unavailable to any single supplier alone, directly applying the aggregated demand principle discussed for hard-to-abate materials in the prior supplier decarbonization item, but applied specifically to renewable electricity procurement rather than material sourcing.

This example illustrates why renewable energy transition support for a supplier base frequently benefits from facilitation and aggregation mechanisms distinct from what an individual, well-resourced purchasing organization would use for its own direct procurement, since the scale and expertise barriers facing smaller suppliers differ substantially from those facing the large organization initiating the engagement.

### Mitigation Architecture

**Additionality-Prioritized Instrument Selection**

Favoring VPPAs, physical PPAs, and direct investment over unbundled RECs where cost and organizational capacity allow, and where unbundled RECs are used, transparently disclosing their comparatively lower additionality rather than presenting all renewable procurement instruments as equivalent in impact.

**Supplier Renewable Procurement Facilitation Programs**

Providing suppliers, particularly smaller ones, with guidance, aggregation opportunities, or connections to renewable procurement platforms and financing mechanisms suited to their scale, rather than expecting each supplier to independently navigate complex instrument selection and negotiation.

**Double-Counting Prevention Through Accounting Coordination**

Establishing clear coordination and disclosure protocols between the purchasing organization and its suppliers regarding which entity claims the environmental attributes of a given renewable procurement action, to prevent both the supplier's own Scope 2 reporting and the purchasing organization's Scope 3 Category 1 reporting from independently claiming the full benefit of the same underlying renewable electricity.

**Diagnostic Screening Before Renewable-Focused Engagement**

Verifying, through the hotspot and emissions composition data already established for a given supplier, that purchased electricity is genuinely a material share of that supplier's footprint before directing decarbonization program resources toward renewable procurement support, avoiding misallocation of engagement effort toward an instrument poorly matched to a given supplier's actual emissions profile.

**Long-Term Contract Structuring to Support Project Financing**

Where feasible, structuring supplier engagement or procurement commitments with sufficient duration and volume certainty to support the underlying renewable project's own financing requirements, recognizing that PPA-scale renewable projects typically require long-term revenue certainty to secure project financing in the first place.

### Governance Practices

- **Transparent disclosure of renewable procurement instrument mix underlying any reported market-based Scope 2 figure**, distinguishing the proportion sourced through lower-additionality unbundled RECs versus higher-additionality PPA or direct investment mechanisms, rather than reporting a single aggregate renewable percentage without instrument composition detail.
- **Documented double-counting prevention protocols for supplier-directed renewable engagement**, formally establishing which party claims environmental attributes in any facilitated or co-investment renewable arrangement with a supplier, and disclosing this treatment for auditability.
- **Periodic reassessment of instrument mix as market and organizational capacity evolve**, since the relative cost and availability of higher-additionality instruments (VPPAs, physical PPAs) has shifted over time as renewable markets have matured, meaning an instrument mix appropriate at initial program design may warrant revision as better options become accessible.
- **Coordination with the broader supplier decarbonization program governance structure**, ensuring renewable procurement support is integrated within, rather than operated separately from, the cross-functional procurement-sustainability governance established for supplier decarbonization programs generally. [Inference: the relative cost, availability, and regulatory treatment of different renewable procurement instruments vary significantly by electricity market and jurisdiction, and market conditions continue to evolve, so specific instrument availability and pricing should be verified against current market conditions in the relevant jurisdiction rather than assumed uniform globally.]

### Related Topics

- Scope 1, Scope 2, and Scope 3 Emissions Boundaries (the market-based Scope 2 accounting these instruments inform)
- Supplier Decarbonization Programs and Incentives (the broader program architecture this fits within)
- Additionality concepts in carbon and renewable energy markets
- Virtual and physical Power Purchase Agreement (PPA) contract structuring
- Aggregated demand and buyer coalition models for renewable energy access
- Renewable Energy Certificate (REC) markets and tracking systems
- Science Based Targets and Supplier Engagement (the target framework renewable transition supports)
- Grid decarbonization and location-based emission factor trends by region