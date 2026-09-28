## Mapping Scope, Depth, and Product Prioritization

### Definition and Scope

Mapping scope, depth, and product prioritization addresses the design decisions an organization must make when planning a supply chain mapping initiative: which products or categories to map, how many tiers deep to trace, and how to allocate finite mapping resources across a supply base that cannot be exhaustively mapped to full depth for every item simultaneously. This topic operationalizes the purpose-to-depth alignment introduced in the prior topic into a concrete prioritization methodology, translating the observation that "mapping depth should match use case" into an actionable resource-allocation framework.

**Key Points**

- Full-depth mapping of an entire supply base to raw-material origin is generally cost-prohibitive and often unnecessary; prioritization is a resource-allocation problem, not merely a technical exercise
- Scope, depth, and prioritization are three related but distinct decisions: scope defines *what* is mapped (which products/categories), depth defines *how far upstream* mapping extends, and prioritization defines *the order and resource intensity* applied across the prioritized scope
- Effective prioritization requires criteria connecting mapping investment to the specific purposes (risk, compliance, sustainability) the mapping is intended to serve

### The Three Dimensions of Mapping Design

#### 1. Scope: What Gets Mapped

Scope decisions determine which products, product families, materials, or supplier categories are included in a mapping initiative.

- **Product-based scope** — mapping organized around specific finished products or product lines, often the natural unit for compliance reporting (e.g., conflict minerals disclosure is typically product-specific)
- **Material-based scope** — mapping organized around specific materials or commodities of concern (e.g., cobalt, specific rare earth elements) regardless of which finished products contain them
- **Category-based scope** — mapping organized around supplier or spend categories (e.g., all electronic component suppliers) rather than specific products or materials
- **Geographic scope** — mapping organized around supply chain segments operating in specific regions of regulatory or risk concern

#### 2. Depth: How Far Upstream Mapping Extends

Depth refers to the number of tiers traced from the finished product or direct supplier back toward raw material origin.

```mermaid
flowchart LR
    OEM[OEM/Finished Product] --> T1[Tier 1: Component Assembly]
    T1 --> T2[Tier 2: Sub-Component/Material Processing]
    T2 --> T3[Tier 3: Refined Material]
    T3 --> T4[Tier 4: Smelter/Refiner]
    T4 --> T5[Tier 5+: Mine/Raw Extraction]
```

Depth requirements vary substantially by purpose, as established in the prior topic: conflict minerals compliance typically requires depth to the smelter/refiner level, while general risk visibility might stop at the first identified bottleneck node regardless of nominal tier number.

#### 3. Prioritization: Where Resources Are Allocated First

Given that comprehensive full-depth, full-scope mapping is rarely feasible immediately, prioritization determines sequencing — which products, materials, or supply chain segments receive mapping investment first, and at what depth.

### Prioritization Criteria

#### 1. Regulatory Exposure

Products or materials subject to specific regulatory traceability requirements (conflict minerals, deforestation-linked commodities, forced labor risk categories) typically warrant priority mapping investment, since depth requirements here are often externally mandated rather than discretionary.

#### 2. Criticality and Revenue Impact

Products or components representing high revenue contribution, or that are critical to core product functionality, generally warrant deeper mapping priority than peripheral or low-volume items, consistent with the criticality-weighting logic applied throughout multi-tier governance (e.g., Kraljic-style segmentation).

#### 3. Risk Indicators

Preliminary risk signals — known geographic concentration, history of disruption, involvement of materials associated with human rights or environmental concern — can justify prioritized mapping even before full mapping confirms the specific structure of risk.

#### 4. Stakeholder and Reputational Sensitivity

Products or materials subject to heightened public, investor, or customer scrutiny (e.g., materials associated with well-publicized human rights concerns) may warrant prioritized mapping investment reflecting reputational risk management value beyond strict regulatory requirement.

#### 5. Existing Data Availability

Practically, categories where supplier disclosure or existing industry utility data (see collective action topic) already provides partial visibility may be faster and more cost-effective to complete than categories requiring mapping from a low baseline, influencing sequencing even where underlying risk is comparable.

### A Composite Prioritization Approach

$$\text{Mapping Priority Score} = w_1(\text{Regulatory Exposure}) + w_2(\text{Revenue/Criticality}) + w_3(\text{Risk Indicators}) + w_4(\text{Reputational Sensitivity}) - w_5(\text{Existing Data Availability})$$

where weights $w_1$ through $w_5$ reflect organization-specific priorities and sum to a normalized scale.

[Speculation] This composite scoring structure is a reasonable conceptual framework for organizing prioritization criteria, not a standardized or validated formula; actual weighting requires organization-specific judgment regarding relative priority among these factors, and many organizations may apply qualitative prioritization discussions rather than a strict quantitative score.

**Example**

An electronics OEM prioritizes mapping investment for its cobalt supply chain (used in battery components) ahead of mapping a low-volume decorative trim material, because cobalt carries established regulatory and reputational risk association with human rights concerns in certain mining regions, represents meaningful revenue-relevant product content, and existing industry data (e.g., from cobalt-specific reporting initiatives) provides a useful starting baseline — while the decorative trim material, despite being entirely unmapped, presents comparatively low risk and criticality justifying deferred investment.

### Risk-Tiered Depth Allocation

Rather than applying uniform depth across all prioritized scope, mature mapping programs typically allocate depth investment according to the same risk-tiering logic applied elsewhere in multi-tier governance:

| Priority Tier | Typical Depth Target | Mapping Investment Level |
| --- | --- | --- |
| Critical/High-Risk | To raw material origin or regulatory-required depth | High — detailed, verified, frequently updated |
| Moderate Risk/Importance | To identified bottleneck or Tier 2-3 | Moderate — periodic verification |
| Low Risk/Commodity | Tier 1 only, or category-level estimation | Low — light-touch, infrequent refresh |

[Inference] This tiered allocation approach mirrors segmentation logic used for supplier governance generally (e.g., Kraljic-style prioritization), suggesting organizations likely apply similar prioritization thinking across mapping investment as they do for other multi-tier governance resource allocation decisions, though this parallel is an inference based on consistent underlying resource-allocation logic rather than a documented cross-program finding.

### Progressive Mapping Strategies

Given resource constraints, organizations commonly adopt phased or progressive approaches rather than attempting comprehensive mapping in a single initiative:

#### 1. Depth-First Progressive Mapping

Start with the highest-priority products/materials mapped to full required depth, then progressively extend scope to additional categories over subsequent phases.

#### 2. Breadth-First Progressive Mapping

Start with shallow (e.g., Tier 1-2) mapping across the full scope of products/categories, then progressively deepen mapping for segments where initial findings indicate elevated risk warranting further investigation.

#### 3. Hybrid/Triggered Deepening

Combine baseline breadth mapping with depth investment triggered by specific findings — for example, extending mapping depth specifically where a Tier 2 supplier is identified as operating in a high-risk geography, rather than deepening uniformly across the entire mapped scope.

```mermaid
flowchart TD
    A[Initial Scope Definition] --> B{Prioritization Strategy}
    B -->|Depth-first| C[Full-depth mapping of top-priority items]
    B -->|Breadth-first| D[Shallow mapping across full scope]
    B -->|Hybrid| E[Baseline breadth + triggered deepening]
    C --> F[Progressive scope expansion]
    D --> G[Risk-triggered depth expansion]
    E --> H[Ongoing prioritization refresh]
```

### Reassessment and Dynamic Prioritization

**Key Points**

- Prioritization is not a one-time decision; regulatory changes, new risk events, product mix shifts, and evolving stakeholder expectations should trigger periodic reprioritization
- A product or material category initially deprioritized as low-risk may warrant elevated mapping priority following a triggering event (a disruption, a new regulation, an emerging reputational concern) elsewhere in the industry
- Mapping investment already made should inform, not be discarded by, reprioritization — depth achieved in a now-deprioritized category retains reference value even if active maintenance investment is reduced

### Common Design Tensions

#### Depth vs. Breadth Trade-off

Given finite resources, deeper mapping of fewer products/categories competes directly with broader (but shallower) mapping across more of the supply base — there is no way to simultaneously maximize both without proportionally greater investment.

#### Compliance-Driven vs. Risk-Driven Prioritization

Regulatory requirements may mandate mapping depth for specific materials regardless of the organization's own independent risk assessment, potentially diverting prioritization resources away from categories the organization would otherwise consider higher priority from a pure risk-management perspective.

#### Standardization vs. Customization

Applying a single organization-wide prioritization framework simplifies governance but may not capture category-specific nuance; conversely, highly customized prioritization criteria per category increases design complexity and reduces cross-category comparability.

### Program Design Considerations

**Key Points**

- Define explicit prioritization criteria and weighting before beginning mapping investment, rather than allowing ad hoc or reactive prioritization to drive resource allocation
- Align depth targets explicitly with the specific purposes (regulatory, risk, sustainability) the mapping is intended to serve, rather than defaulting to uniform depth across all prioritized scope
- Build periodic reprioritization into program governance, recognizing that risk indicators and regulatory requirements evolve over time
- Document prioritization rationale, particularly for compliance-relevant mapping decisions, since demonstrable reasoning may itself carry due diligence value under regulatory frameworks expecting documented risk-based approaches

### Common Pitfalls

- **Uniform depth regardless of priority** — applying the same mapping depth target across all products/categories rather than calibrating depth to prioritization tier
- **Static prioritization** — setting an initial prioritization scheme and failing to revisit it as regulatory requirements, risk indicators, or product mix evolve
- **Compliance-only prioritization** — mapping only to satisfy explicit regulatory requirements while overlooking broader risk-driven prioritization opportunities that would provide meaningful value beyond minimum compliance
- **Undocumented prioritization rationale** — failing to record why specific products/categories were prioritized or deprioritized, weakening both internal governance continuity and external due diligence demonstration value
- **All-or-nothing mapping ambition** — attempting comprehensive full-depth, full-scope mapping immediately rather than adopting a progressive strategy, leading to program overextension, stalled initiatives, or unsustainable resource demands

### Related Topics

- Purposes and Use Cases of Supply Chain Mapping
- N-Tier Supply Chain Mapping Methodologies and Data Sources
- Risk-Based Supplier Segmentation Frameworks
- Sub Tier Disclosure Obligations
- Legal Limits: Privity of Contract and Liability Exposure
- Conflict Minerals Reporting Template (CMRT) and Industry Standards
- Common Suppliers Shared Across Multiple Buyers