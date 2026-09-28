## Collective Action and Industry Utilities for Shared Tiers

### Definition and Scope

Collective action and industry utilities address the coordination mechanisms multiple OEMs and buying organizations use when they share common sub-tier suppliers — a frequent structural reality, particularly at deeper tiers where a small number of specialized processors (smelters, refiners, chemical suppliers) serve entire industries. Rather than each buyer independently disclosing, auditing, and cascading requirements to the same shared sub-tier, collective action mechanisms pool buyer resources and standardize demands, addressing the redundant-burden problem referenced throughout earlier topics in this chapter.

**Key Points**

- Shared sub-tier suppliers commonly serve many OEMs simultaneously, making single-buyer governance both inefficient (redundant effort across buyers) and often ineffective (any single buyer typically has limited individual leverage)
- Industry utilities function as shared infrastructure — data platforms, audit programs, or reporting templates — rather than each participating organization building parallel, duplicative systems
- Collective leverage aggregated across many buyers can achieve sub-tier cooperation that no single buyer could obtain independently, directly addressing the "low commercial leverage" root cause of non-cooperation discussed elsewhere in this curriculum

### Rationale for Collective Action

#### 1. Shared Sub-Tier Concentration

Certain supply chain nodes — particularly raw material processing (smelters, refiners, mines) — are structurally concentrated, meaning a small number of facilities supply a disproportionate share of an entire industry's demand. A single smelter may supply components ultimately reaching dozens of OEMs across multiple industries.

#### 2. Redundant Burden Reduction

Without coordination, a shared sub-tier facing simultaneous, differently formatted disclosure and audit requests from many buyers experiences compounding administrative burden — directly contributing to the disclosure fatigue and non-cooperation dynamics discussed elsewhere in this curriculum.

#### 3. Leverage Aggregation

An individual OEM purchasing a small fraction of a shared sub-tier's total output has limited commercial leverage to compel disclosure or audit cooperation. Collectively, the same group of buyers may represent a substantial share of that sub-tier's business, creating aggregate leverage no single participant holds alone.

#### 4. Cost Efficiency

Shared infrastructure (data platforms, standardized templates, pooled audit programs) distributes the cost of building and maintaining multi-tier governance capability across many organizations rather than each building redundant systems independently.

```mermaid
flowchart TD
    OEM1[OEM A] --> Utility[Shared Industry Utility/Platform]
    OEM2[OEM B] --> Utility
    OEM3[OEM C] --> Utility
    Utility -->|Coordinated request| SharedSub[Shared Sub-Tier Supplier e.g. Smelter]
    SharedSub -->|Single disclosure/audit response| Utility
    Utility -->|Data distributed to participants| OEM1
    Utility --> OEM2
    Utility --> OEM3
```

### Forms of Collective Action

#### 1. Standardized Reporting Templates

Common data collection formats adopted across an industry, reducing the need for each buyer to define its own bespoke disclosure requirements.

**Example**

The **Conflict Minerals Reporting Template (CMRT)** and **Extended Minerals Reporting Template (EMRT)**, developed and maintained by the Responsible Minerals Initiative (RMI), function as an industry-standard format that a shared smelter/refiner can complete once and provide to multiple downstream buyers, rather than completing differently formatted questionnaires for each.

#### 2. Shared Audit and Assessment Programs

Coordinated or mutually recognized audit programs allow a single audit of a shared sub-tier facility to satisfy multiple buyers' verification needs, rather than each buyer commissioning a separate, largely duplicative audit.

**Example**

The **Responsible Business Alliance (RBA) Validated Assessment Program (VAP)** provides a standardized social/environmental audit methodology in electronics manufacturing, with results shareable among RBA member companies sourcing from the same audited facility. Similarly, **Sedex Members Ethical Trade Audit (SMETA)** allows ethical audit results to be shared via the Sedex platform among authorized buyers across multiple industries.

#### 3. Industry Risk Intelligence Consortiums

Pooled data platforms aggregating risk signals (financial distress indicators, disruption events, compliance history) across a shared sub-tier base, distributing the cost of risk monitoring infrastructure across participating organizations.

#### 4. Sector-Specific Qualification/Certification Bodies

Industry bodies establishing shared qualification standards that, once achieved by a sub-tier supplier, are recognized across multiple buyer organizations rather than each buyer independently re-qualifying the same facility.

**Example**

Aerospace industry accreditation programs (such as those administered by the Performance Review Institute, covering standards like Nadcap) allow a sub-tier process supplier (e.g., a heat-treatment or special-process provider) to be accredited once against industry-recognized standards, with multiple aerospace OEMs and Tier 1s accepting that accreditation rather than each conducting independent process qualification audits.

[Inference] The specific scope, governance structure, and current participation levels of any given industry utility or consortium program are subject to change and should be verified against the administering body's current published materials rather than assumed static, since these programs periodically evolve their standards, membership terms, and technical scope.

### Governance Structures for Industry Utilities

| Structure Type | Description | Example Characteristics |
| --- | --- | --- |
| Non-profit industry association | Member-funded body governing shared standards/platforms | Membership fees, board governance by participating companies |
| Commercial third-party platform | For-profit vendor operating shared data/audit infrastructure | Subscription-based access, vendor-defined methodology |
| Ad hoc buyer consortium | Informal coordination among a specific group of buyers sharing a sub-tier concern | Typically narrower scope, may lack formal governance structure |
| Regulatory-mandated reporting body | Government or regulator-established shared reporting mechanism | Compliance-driven participation, standardized by regulation |

### Benefits and Limitations

**Key Points — Benefits**

- Reduces redundant disclosure and audit burden on shared sub-tier suppliers, improving response quality and cooperation likelihood
- Aggregates buyer leverage that individual organizations could not achieve independently
- Distributes infrastructure and methodology development costs across many participants
- Improves data comparability and quality through standardization, benefiting both buyers and the audited sub-tier

**Limitations and Considerations**

- **Least-common-denominator risk** — standardized requirements developed for broad industry adoption may not fully capture an individual OEM's specific risk priorities or higher-than-average standards
- **Governance complexity** — multi-stakeholder consortiums require coordination overhead and consensus-building that can slow standard evolution relative to a single organization's own requirements
- **Free-rider dynamics** — organizations benefiting from shared infrastructure without proportional financial or participatory contribution can strain program sustainability
- **Coverage gaps** — industry utilities typically cover only sub-tier suppliers who choose to participate or who are compelled by sufficient collective buyer leverage; smaller or more peripheral sub-tiers may remain outside utility coverage

[Inference] Organizations with especially stringent internal requirements (exceeding the shared standard) generally need to supplement industry utility data with organization-specific additional verification for their highest-risk sub-tier relationships, since collective standards are designed to serve the common needs of a diverse buyer membership rather than any single organization's most stringent requirements.

### Integration with Organization-Specific Multi-Tier Governance

Industry utilities function most effectively as a foundational layer within a broader multi-tier program rather than as a complete substitute for organization-specific governance:

$$\text{Total Governance Coverage} = \text{Industry Utility Baseline} + \text{Organization-Specific Supplemental Governance}$$

- **Baseline layer** — industry utility data (standardized disclosure, shared audit results) covers common requirements across the shared sub-tier base
- **Supplemental layer** — organization-specific direct engagement, additional audit depth, or bespoke disclosure requirements address gaps where the shared standard does not meet an individual OEM's risk tolerance, particularly for its most critical or highest-risk sub-tier relationships

### Program Design Considerations

**Key Points**

- Evaluate whether existing industry utilities cover relevant sub-tier categories before building organization-specific parallel infrastructure
- Participate actively in relevant consortium governance where feasible, since standard evolution benefits from active buyer engagement rather than passive utility consumption
- Reserve organization-specific supplemental governance for the highest-criticality sub-tier relationships where shared standards may not provide sufficient assurance depth
- Assess data currency and verification rigor of any industry utility being relied upon, since utility-provided data is only as reliable as the underlying collection and verification methodology

### Common Pitfalls

- **Over-reliance on shared standards for critical nodes** — treating industry utility baseline coverage as sufficient for the organization's highest-risk sub-tier relationships without supplemental verification
- **Duplicative parallel infrastructure** — building organization-specific disclosure or audit systems that substantially replicate available industry utility coverage, wasting resources and adding unnecessary sub-tier burden
- **Passive consortium participation** — joining industry utilities without active governance engagement, resulting in standards that don't evolve to address the organization's emerging risk priorities
- **Ignoring coverage gaps** — assuming industry utility participation is comprehensive across the full sub-tier base, when smaller or more peripheral sub-tier suppliers may fall outside utility coverage
- **Static reliance on outdated utility data** — using industry utility-provided audit or disclosure data without confirming its currency, since shared data can lag behind an individual sub-tier's actual current status

### Related Topics

- Sub Tier Disclosure Obligations
- Sub Tier Audit and Assessment Programs
- Managing Non Cooperative or Opaque Sub Tiers
- Conflict Minerals Reporting Template (CMRT) and Industry Standards
- Responsible Business Alliance (RBA) and Shared Audit Frameworks
- Sub Tier Onboarding Portals and Data Collection
- Incentives for Tier 1 Cascading Behavior