## Water Stewardship and Biodiversity Impacts


### Definition and Scope

Water stewardship and biodiversity impact management refer to the frameworks organizations use to identify, measure, and mitigate their environmental effects on freshwater resources and natural ecosystems across their operations and supply chains, extending the environmental sustainability discussion beyond greenhouse gas accounting into two additional, distinct environmental impact categories. While the preceding items in this chapter focused specifically on carbon and climate impacts (Scope 1/2/3 emissions), water and biodiversity represent separate impact pathways with their own measurement frameworks, materiality drivers, and mitigation approaches — a company can have a well-managed carbon footprint while facing severe water risk or biodiversity impact exposure, since the underlying causal mechanisms and affected systems differ substantially.

This distinction matters structurally: whereas carbon emissions have a globally uniform impact regardless of where they are emitted (a tonne of CO2 has the same climate effect wherever released), water and biodiversity impacts are inherently location-specific — the same volume of water withdrawal or the same physical footprint of land use can range from negligible to severe depending on local water scarcity conditions or ecological sensitivity, which fundamentally shapes how these impacts must be measured and managed relative to the location-independent carbon accounting frameworks discussed earlier in this chapter.

### The Water and Biodiversity Impact Framework

```mermaid
flowchart TD
    A[Organization's Own Operations] --> A1[Direct water withdrawal/consumption]
    A --> A2[Direct land use / habitat disturbance]
    B[Upstream Supply Chain] --> B1[Supplier water withdrawal - often dominant for water-intensive sectors]
    B --> B2[Land use change from raw material sourcing - deforestation, habitat conversion]
    C[Downstream / Product Use] --> C1[Water consumption during product use phase]
    C --> C2[End-of-life ecosystem impact - plastic pollution, chemical runoff]

    A1 --> D[Water Stewardship Assessment]
    B1 --> D
    C1 --> D
    A2 --> E[Biodiversity Impact Assessment]
    B2 --> E
    C2 --> E
```

This structure mirrors the Scope 1/2/3-style upstream/direct-operations/downstream categorization used for carbon accounting, but the analogy is imperfect: unlike carbon, where impact is location-independent and can be meaningfully aggregated into a single organizational total, water and biodiversity impacts generally cannot be meaningfully summed across locations into a single organization-wide figure without losing the local context that determines whether the impact is actually significant.

### Core Concepts: Water Stewardship

**Water Withdrawal vs. Water Consumption**

Withdrawal refers to the total volume of water removed from a source (river, aquifer, municipal supply) for use, while consumption refers to the portion of that withdrawn water that is not returned to the original watershed (lost to evaporation, incorporated into a product, or discharged to a different watershed) — a distinction that matters because water returned to the same watershed in usable condition represents a substantially lower impact than water genuinely removed from the local water cycle.

**Water Stress and Baseline Water Risk**

The degree to which a given location's water demand exceeds or approaches its available supply, commonly assessed using tools such as the World Resources Institute's Aqueduct Water Risk Atlas, which maps baseline water stress by watershed globally — a critical input because the same volume of water withdrawal represents a negligible impact in a water-abundant region but a potentially severe impact in a high-water-stress region.

**Context-Based Water Targets**

Unlike carbon targets, which can be set as a uniform percentage reduction regardless of where emissions occur, credible water targets are increasingly expected to be set relative to local watershed context and shared water resource availability, reflecting that a uniform percentage reduction target applied globally would be poorly calibrated to genuinely address the specific locations where water risk is actually severe.

**Water Quality Impact**

Distinct from withdrawal and consumption volume, the alteration of water quality through discharge of pollutants, chemicals, or altered temperature represents a separate impact pathway that can affect downstream ecosystems and communities even where withdrawal volumes themselves are modest.

### Core Concepts: Biodiversity Impact

**Direct and Indirect Land Use Change**

Direct land use change refers to an organization's own facilities' physical footprint and habitat disturbance, while indirect land use change refers to habitat conversion driven by an organization's supply chain demand — most prominently, agricultural commodity production (palm oil, soy, cattle, cocoa) driving deforestation in ecologically sensitive regions, a supply-chain-embedded impact structurally analogous to Scope 3 Category 1 embedded carbon emissions but for land conversion rather than greenhouse gas emissions.

**Deforestation and Conversion-Free Supply Chains**

A specific, increasingly regulated commitment category requiring that commodities sourced by an organization not be linked to deforestation or conversion of natural ecosystems occurring after a defined cutoff date, requiring supply chain traceability mechanisms to verify origin, given that the underlying environmental harm occurs at the raw material production stage, often multiple tiers removed from the purchasing organization.

**Ecosystem Services and Natural Capital**

A framing that values biodiversity and healthy ecosystems for the functional services they provide to human and economic systems (pollination, water filtration, flood control, carbon sequestration), increasingly used in corporate biodiversity risk assessment to translate ecological impact into terms more directly connected to business risk and dependency.

**Location-Specific Materiality**

Because biodiversity impact depends heavily on the ecological sensitivity and conservation status of the specific location affected, the same physical footprint or land use change can represent negligible or severe biodiversity impact depending entirely on whether the affected area overlaps with a biodiversity hotspot, protected area, or critical habitat for threatened species.

### Key Points

- **Water risk is frequently concentrated in the supply chain rather than an organization's own direct operations, echoing the Scope 3 pattern for carbon.** For many organizations, particularly in sectors such as food and beverage, apparel, and agriculture, the large majority of water withdrawal and consumption occurs at the agricultural or raw material production stage in the supply chain rather than at the organization's own facilities, meaning a water stewardship program focused only on direct operations addresses a comparatively minor share of the organization's true water footprint.
- **Both water and biodiversity impacts resist the kind of single-number aggregation that makes carbon accounting tractable.** Summing water withdrawal volumes or habitat-disturbed hectares across facilities in water-abundant and water-scarce regions, or across ecologically robust and ecologically critical areas, produces a total figure that obscures rather than reveals where the organization's impact is actually most significant — meaning meaningful water and biodiversity assessment requires location-specific, context-based analysis rather than the global aggregation approach that works reasonably well for greenhouse gas emissions.
- **Deforestation-linked supply chain impact assessment faces the same tiered visibility challenge as multi-tier emissions accounting.** Verifying that a specific batch of a commodity such as palm oil or soy did not originate from recently deforested land requires traceability back to the specific farm or plantation of origin, which — precisely as with deep-tier emissions data in the carbon accounting context — becomes progressively harder to verify with confidence as the number of intermediaries between the original producer and the purchasing organization increases.
- **Regulatory attention to biodiversity and deforestation-linked sourcing has grown to include binding due diligence obligations in some jurisdictions**, moving this topic from a voluntary sustainability commitment category toward one with direct legal compliance implications for organizations sourcing certain commodities, with specific requirements and enforcement timelines varying by jurisdiction and evolving over time. [Note: given the pace of regulatory development in this area, organizations should verify current, jurisdiction-specific due diligence and traceability requirements directly against applicable regulatory text rather than relying on a general summary.]

### Assessment and Mitigation Architecture

```mermaid
flowchart TD
    A[Map Facilities and Supply Chain Sourcing Locations] --> B[Overlay Water Risk Data - e.g., Aqueduct Water Risk Atlas]
    A --> C[Overlay Biodiversity Sensitivity Data - protected areas, biodiversity hotspots]
    B --> D{Facility or supplier location in high water stress area?}
    C --> E{Facility or supplier location overlaps ecologically sensitive area?}
    D -->|Yes| F[Prioritize for context-based water target and reduction action]
    D -->|No| G[Standard monitoring; lower priority for intensive action]
    E -->|Yes| H[Prioritize for traceability verification and conversion-free sourcing commitment]
    E -->|No| I[Standard supplier engagement; lower priority for intensive traceability]
    F --> J[Location-Specific Action Plan]
    H --> J
```

This architecture mirrors the hotspot analysis principle applied to carbon accounting, but substitutes location-based risk overlay (water stress mapping, biodiversity sensitivity mapping) for the emissions-magnitude-based prioritization used in carbon hotspot analysis, reflecting that materiality in this domain is primarily a function of *where* an impact occurs rather than only its magnitude.

### Example: Differentiated Response to Water Risk Across a Supply Chain

An organization sourcing a water-intensive agricultural commodity from multiple growing regions performs a water risk overlay across its sourcing footprint. Sourcing from a region with abundant water resources and low competing demand receives standard monitoring, since even substantial withdrawal volumes in this location represent low relative impact. Sourcing from a region already experiencing high baseline water stress, by contrast, is prioritized for context-based water stewardship action — potentially including supplier engagement on irrigation efficiency, watershed-level collective action with other water users in that specific basin, or, in severe cases, a supply diversification strategy to reduce dependence on the highest-risk sourcing region. This differentiated response, applying materially different levels of intervention to comparable withdrawal volumes based entirely on local context, illustrates the location-specific assessment principle central to credible water stewardship, in direct contrast to a uniform percentage-reduction approach that would treat both regions identically.

### Mitigation Architecture

**Watershed-Level Collective Action**

For water stewardship, participating in multi-stakeholder watershed management initiatives alongside other water users (other companies, agricultural users, local communities, regulators) sharing the same water basin, recognizing that water resource management is inherently a shared, basin-level challenge that no single organization can adequately address unilaterally, structurally analogous to the aggregated demand and collective buyer coalition approaches discussed for hard-to-abate carbon reduction.

**Supply Chain Traceability Systems for Deforestation-Linked Commodities**

Implementing traceability mechanisms — satellite monitoring, certification schemes, chain-of-custody documentation — to verify commodity origin back to the specific production location, applying comparable rigor to the tiered visibility challenge as the primary-data-substitution approach used for deep-tier carbon emissions accounting.

**Context-Based Target Setting**

Setting water and land-use targets calibrated to local watershed and ecological context rather than uniform global percentage targets, following frameworks such as the Science Based Targets Network's emerging guidance for water and land targets (a parallel, though methodologically distinct, initiative to the climate-focused Science Based Targets initiative discussed earlier in this chapter).

**Conversion-Free Sourcing Commitments with Verification**

Establishing formal commitments that sourced commodities will not be linked to deforestation or natural ecosystem conversion after a defined cutoff date, paired with the traceability verification systems needed to substantiate the commitment rather than relying on supplier self-attestation alone.

**Prioritized Engagement Based on Location Risk Overlay**

Directing water stewardship and biodiversity engagement resources toward the specific facilities and supplier sourcing locations identified through risk overlay as high water stress or high ecological sensitivity, rather than distributing engagement effort uniformly across a geographically dispersed operational and supply chain footprint.

### Governance Practices

- **Disclosure of water and biodiversity impacts with explicit location context**, avoiding the presentation of aggregated global totals without accompanying disclosure of which locations or watersheds represent disproportionate risk, given the location-dependent materiality principle central to these impact categories.
- **Integration of water and biodiversity risk assessment into existing supply chain risk and hotspot analysis processes**, extending the multi-tier visibility and prioritization infrastructure built for carbon accounting to these additional impact categories rather than building entirely separate, disconnected assessment processes.
- **Tracking of regulatory developments in deforestation-linked due diligence requirements**, given active and evolving regulatory attention in this area in multiple jurisdictions, with compliance obligations and enforcement timelines that organizations sourcing relevant commodities should track directly against current regulatory text.
- **Third-party verification of traceability and conversion-free sourcing claims**, applying independent assurance to origin verification claims given the reputational and, increasingly, legal compliance consequences attached to unsubstantiated conversion-free sourcing assertions. [Inference: the specific methodologies, data sources, and assurance standards for water and biodiversity impact assessment are less mature and standardized than the carbon accounting frameworks discussed earlier in this chapter, and multiple competing or complementary frameworks continue to develop in this space, so organizations should expect greater methodological variation and evolution in this domain relative to the comparatively more settled GHG Protocol carbon accounting framework.]

### Related Topics

- Sustainability Scope in Multi-Tier Supply Chains (the tiered visibility challenge shared with deforestation traceability)
- Upstream Scope 3 Categories and Hotspot Analysis (the location-based analog for water and biodiversity prioritization)
- World Resources Institute Aqueduct Water Risk Atlas and water stress mapping methodology
- Science Based Targets Network (SBTN) guidance for water and land targets
- Deforestation and conversion-free commodity sourcing regulation
- Supply chain traceability and satellite-based land use monitoring
- Natural capital accounting and ecosystem services valuation frameworks
- Watershed-level collective action and multi-stakeholder water management initiatives