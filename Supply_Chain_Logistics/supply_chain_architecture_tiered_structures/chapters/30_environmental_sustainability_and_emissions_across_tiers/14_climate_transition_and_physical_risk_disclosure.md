## Climate Transition and Physical Risk Disclosure


### Conceptual Foundations

Climate transition and physical risk disclosure is the practice of identifying, assessing, and publicly reporting how climate change — both the physical effects of a changing climate and the economic effects of decarbonization policy — creates material financial risk to an organization and its supply chain. It sits downstream of environmental data collection and verification (which provides the emissions data) and upstream of network design decisions (which respond to the disclosed risks), forming the reporting and decision layer that connects measured environmental performance to capital allocation and strategic planning.

The discipline formally separates climate risk into two categories, a taxonomy originated by the Task Force on Climate-related Financial Disclosures (TCFD) and now embedded in mandatory regulatory frameworks:

**Physical risk**: direct damage from climate hazards, itself divided into:

- **Acute physical risk**: event-driven — extreme weather (hurricanes, floods, wildfires) causing sudden facility or asset damage
- **Chronic physical risk**: longer-term shifts — sea-level rise, chronic heat stress, changing precipitation patterns degrading asset value or operational viability over time

**Transition risk**: risk arising from the economy-wide shift to a lower-carbon model, divided into:

- **Policy and legal risk**: carbon pricing, emissions regulations, litigation exposure
- **Technology risk**: stranded assets from displaced high-carbon technologies
- **Market risk**: shifting customer/investor preference away from carbon-intensive products
- **Reputation risk**: stakeholder perception effects independent of direct financial mechanisms

**Key Points**

- Physical and transition risk are frequently inversely correlated at the portfolio level: aggressive decarbonization reduces future physical risk exposure but increases near-term transition risk exposure (stranded assets, compliance cost), a trade-off central to scenario analysis.
- Disclosure frameworks require risks to be assessed as *financially material*, not merely environmentally significant — a risk with severe ecological impact but immaterial balance-sheet effect does not meet most mandatory disclosure thresholds.
- Supply chain physical risk is frequently concentrated at supplier facility locations the focal company does not own, requiring the same deep-tier visibility challenges discussed in environmental data collection.

### Regulatory and Framework Landscape

```mermaid
flowchart TD
    A["TCFD Recommendations (svg_diagram)<br/>(2017, voluntary origin)"] --> B[IFRS S2 / ISSB<br/>Climate-related Disclosures]
    A --> C[EU CSRD / ESRS E1<br/>Mandatory EU Disclosure]
    A --> D["SEC Climate Rule<br/>(jurisdiction-dependent status)"]
    B --> E[Adopted/endorsed by<br/>multiple national regulators]
    C --> F[Double Materiality:<br/>financial + impact materiality]
```

**TCFD (Task Force on Climate-related Financial Disclosures)**: established the four-pillar disclosure structure — Governance, Strategy, Risk Management, Metrics & Targets — that essentially all subsequent frameworks inherit. TCFD itself was disbanded in 2023 with its monitoring role transferred to the IFRS Foundation, but its recommendations remain the structural template embedded in current mandatory regimes.

**IFRS S2 (International Sustainability Standards Board)**: the global baseline climate disclosure standard, built directly on the TCFD four-pillar structure, requiring disclosure of both physical and transition risk exposure with a single-materiality (financial materiality) lens — i.e., what climate risk means for enterprise value.

**EU CSRD / ESRS E1**: the European Sustainability Reporting Standards' climate module, distinguished by a **double materiality** requirement — companies must disclose both financial materiality (climate's effect on the company) and impact materiality (the company's effect on climate), a broader scope than IFRS S2's single-materiality approach.

**Jurisdiction-specific rules** (e.g., US SEC climate disclosure rulemaking, various national adoptions of ISSB standards): status and requirements vary and are subject to ongoing legal and legislative change; treat any specific compliance deadline or requirement as [Unverified] without checking the issuing regulator's current published rule.

### The Four-Pillar Disclosure Structure

```mermaid
flowchart LR
    subgraph Governance["Governance (svg_diagram)"]
        G1[Board oversight of climate risk]
        G2[Management's role in assessment]
    end
    subgraph Strategy["Strategy"]
        S1[Identified risks and opportunities]
        S2[Impact on business/strategy/financial planning]
        S3[Scenario analysis resilience]
    end
    subgraph RiskMgmt["Risk Management"]
        R1[Risk identification process]
        R2[Risk management process]
        R3[Integration into overall ERM]
    end
    subgraph Metrics["Metrics & Targets"]
        M1[Scope 1/2/3 emissions]
        M2[Climate-related targets]
        M3[Physical/transition risk metrics]
    end
    Governance --> Strategy --> RiskMgmt --> Metrics
```

**Governance**: describes board-level oversight structures and management's operational role in assessing and managing climate risk — establishing organizational accountability as a precondition for the substantive disclosures that follow.

**Strategy**: the core analytical pillar, requiring description of identified physical and transition risks over short, medium, and long-term horizons, their impact on business strategy and financial planning, and — where material — the resilience of the strategy under different climate scenarios.

**Risk Management**: describes the processes used to identify, assess, and manage climate risks, and how these integrate into the organization's overall (non-climate-specific) risk management framework rather than existing as a standalone silo.

**Metrics & Targets**: the quantitative pillar, requiring disclosure of the emissions metrics established under environmental data collection and verification, alongside climate-related targets (e.g., science-based targets) and physical/transition risk-specific metrics such as percentage of assets in high physical-risk locations or capital expenditure directed toward climate mitigation.

### Scenario Analysis Methodology

Scenario analysis is the primary analytical technique for assessing strategic resilience under uncertain climate futures, distinguishing it from single-point-estimate risk assessment used elsewhere in enterprise risk management.

**Standard Reference Scenarios**

Organizations typically map exposure against scenarios drawn from bodies such as the Network for Greening the Financial System (NGFS) or the Intergovernmental Panel on Climate Change (IPCC) Representative Concentration Pathways (RCPs) / Shared Socioeconomic Pathways (SSPs):

| Scenario archetype | Physical risk | Transition risk |
| --- | --- | --- |
| Orderly transition (early, gradual policy action) | Lower (warming contained) | Moderate, predictable |
| Disorderly transition (late, abrupt policy action) | Moderate | High, volatile |
| Hot-house world (limited/no policy action) | High (severe warming) | Low (little transition occurs) |

This inverse relationship between physical and transition risk across scenarios is the central analytical insight scenario analysis is designed to surface: an organization cannot simultaneously minimize exposure to both risk types, so disclosure must show the strategy is resilient across the plausible range rather than optimized for a single assumed future.

**Scenario Analysis Workflow**

```mermaid
flowchart TD
    A["Select Reference Scenarios (svg_diagram)<br/>(NGFS/IPCC-aligned)"] --> B[Map Physical Hazard Exposure<br/>by Facility/Supplier Location]
    A --> C[Map Transition Risk Exposure<br/>by Carbon Intensity/Policy Exposure]
    B --> D[Quantify Financial Impact<br/>per Scenario]
    C --> D
    D --> E{Strategy Resilient<br/>Across Scenarios?}
    E -->|Yes| F[Disclose Resilience Finding]
    E -->|No| G[Identify Adaptation/<br/>Mitigation Actions]
    G --> H[Revise Strategy]
    H --> D
```

### Supply Chain Physical Risk Assessment

Because physical climate hazards are geographically concentrated, physical risk assessment for supply chains requires facility- and supplier-location-level granularity rather than company-wide averages — a direct extension of the tiered data collection challenge discussed for emissions data.

**Standard Methodology**

1. **Asset/facility geolocation**: mapping owned facilities and, where obtainable, Tier 1 (and ideally Tier 2+) supplier facility locations to precise geographic coordinates.
2. **Hazard overlay**: intersecting facility locations with hazard datasets — flood plain maps, wildfire risk indices, heat stress projections, water stress indices (e.g., WRI Aqueduct) — typically at multiple future time horizons (e.g., 2030, 2050) under the scenario set selected above.
3. **Criticality weighting**: not all at-risk facilities carry equal business impact; a single-source supplier facility in a high flood-risk zone represents materially higher risk than a redundant, multi-sourced facility in the same zone.
4. **Financial quantification**: translating physical exposure into estimated financial impact — business interruption cost, asset impairment, insurance cost escalation — the step that converts a hazard map into disclosure-grade material risk.

**Example**

A supply chain risk assessment might identify that 15% of Tier 1 suppliers' facilities sit within a 100-year flood zone under current climate conditions, rising to 22% under a 2050 high-emissions scenario per an NGFS-aligned hazard projection. If those suppliers represent single-source components for a high-revenue product line, this elevates from an environmental observation to a disclosed material financial risk requiring a stated mitigation response (dual-sourcing, supplier relocation support, insurance restructuring) under the Strategy and Risk Management pillars.

### Transition Risk Quantification for Supply Chains

Transition risk assessment for a supply chain network typically models exposure to:

- **Carbon pricing exposure**: estimated cost impact of current or projected carbon pricing mechanisms (e.g., EU ETS, or the carbon-constrained network design formulations) applied across the emissions footprint established through the emissions accounting layer.
- **Stranded asset risk**: capital tied up in high-carbon-intensity facilities, fleet, or supplier relationships that may lose value as low-carbon alternatives become cost-competitive or mandated.
- **Supplier transition readiness**: assessing whether key suppliers have credible decarbonization trajectories (e.g., validated Science Based Targets) — a supplier lagging the sector's transition pace represents a pass-through transition risk to the reporting company's own supply continuity and reputation.

$$\text{Transition Cost Exposure} \approx \sum_{i} E_i \times \tau_{scenario}$$

Where $E_i$ is emissions attributable to activity or supplier $i$, and $\tau_{scenario}$ is the carbon price assumed under the selected scenario — directly reusing the internal carbon pricing mechanism introduced for carbon-constrained network optimization, now applied prospectively across scenario-varying price paths rather than a single static internal price.

### Disclosure Output Structure

**Key Points**

- Disclosures must connect the four pillars into a coherent narrative: Governance establishes who is accountable, Strategy shows what was found and its business impact, Risk Management shows the ongoing process (not a one-time exercise), and Metrics & Targets shows quantified, trackable progress.
- Materiality assessment (increasingly *double* materiality under ESRS E1) determines which identified risks meet the disclosure threshold — not every identified physical or transition risk is necessarily material enough to disclose.
- Forward-looking disclosures (scenario analysis results, target trajectories) are inherently less certain than backward-looking metrics (historical emissions) and are typically presented with explicit uncertainty framing and stated methodology/assumptions to maintain assurance-readiness.

[Inference]: The precise legal enforceability, phase-in timelines, and assurance requirements for any specific jurisdiction's climate disclosure rule are subject to ongoing regulatory and judicial developments; figures, thresholds, and mandatory-vs-voluntary status cited for any named framework above should be verified against that framework's current official text rather than assumed static.

### Related Topics

- TCFD Four-Pillar Framework Implementation Detail
- IFRS S2 vs. ESRS E1: Single vs. Double Materiality Compared
- NGFS Climate Scenario Set and Application to Corporate Risk Modeling
- Supply Chain Hazard Mapping and Facility Geolocation Techniques
- Science Based Targets initiative (SBTi) Supplier Engagement Criteria
- Internal Carbon Pricing as a Transition Risk Management Tool
- Climate Value-at-Risk (Climate VaR) Quantification Approaches