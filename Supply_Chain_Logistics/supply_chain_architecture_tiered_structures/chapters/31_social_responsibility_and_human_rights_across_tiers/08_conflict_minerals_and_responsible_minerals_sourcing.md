## Conflict Minerals and Responsible Minerals Sourcing


### Conceptual Foundations

Conflict minerals and responsible minerals sourcing is the domain within human rights due diligence addressing minerals whose extraction and trade finance armed conflict, human rights abuses, or serious governance failures — most prominently in and around the Democratic Republic of the Congo (DRC) and adjoining high-risk regions, though the responsible sourcing framework itself is designed to be geography- and mineral-agnostic in application. This domain sits at the deepest supply chain tier of any category covered in this chapter: raw mineral extraction, typically several tiers upstream of any component or finished-product manufacturer, making it the most extreme instantiation of the tiered-visibility challenge introduced under general human rights due diligence.

The term "conflict minerals" most commonly and narrowly refers to the "3TG" minerals — **tin, tantalum, tungsten, and gold** — originating from the DRC and adjoining countries, as specifically named in the originating U.S. legislative framework discussed below. The broader **responsible minerals sourcing** framework, by contrast, extends due diligence expectations to additional minerals (notably cobalt and mica, given documented labor and environmental risks in their extraction) and to conflict-affected and high-risk areas (CAHRAs) globally, not solely the DRC region.

**Key Points**

- "Conflict minerals" and "responsible minerals sourcing" are not synonyms: the former is a narrower, legislatively defined category (3TG from a specific region), while the latter is the broader due diligence discipline that has since expanded well beyond that original legal scope to address labor rights (including child and forced labor, per earlier chapter sections) and governance risk in mineral supply chains more generally.
- The upstream/downstream distinction is structurally important in this domain: due diligence responsibility is typically differentiated between "upstream" companies (miners, traders, exporters, refiners/smelters close to the extraction point) and "downstream" companies (component and product manufacturers, brands) given their very different degrees of direct operational visibility into extraction conditions.
- The **smelter/refiner chokepoint** is the central architectural concept underlying essentially all responsible minerals sourcing verification systems: smelters and refiners are the point in the supply chain where mineral origin from many different upstream sources becomes physically and practically untraceable once processed, making them the natural control point for due diligence verification before material enters the broader downstream supply chain.

### Regulatory and Standards Framework

```mermaid
flowchart TD
    A["Regulatory/Standards<br/>Foundation (svg_diagram)"] --> B["OECD Due Diligence Guidance<br/>for Responsible Mineral<br/>Supply Chains"]
    B --> C["US Dodd-Frank Act<br/>Section 1502"]
    B --> D["EU Conflict Minerals<br/>Regulation"]
    B --> E["Industry Programs:<br/>RMI Responsible Minerals<br/>Assurance Process (RMAP)"]
```

**OECD Due Diligence Guidance for Responsible Supply Chains of Minerals from Conflict-Affected and High-Risk Areas**: the foundational international framework, providing the five-step due diligence model that virtually all subsequent legislative and industry programs reference or incorporate by direct citation, making it the common technical backbone underlying otherwise jurisdiction-specific legal requirements.

**U.S. Dodd-Frank Act Section 1502**: enacted in 2010, requires SEC-reporting companies whose products contain 3TG minerals that are "necessary to the functionality or production" of the product to conduct due diligence on mineral origin and file an annual disclosure (Form SD, Conflict Minerals Report) addressing whether the minerals originated in the DRC or adjoining countries and, if so, whether they financed or benefited armed groups — the specific legislative origin of the narrow "conflict minerals" (3TG/DRC-region) terminology.

**EU Conflict Minerals Regulation**: requires EU importers of 3TG above defined volume thresholds to conduct supply chain due diligence aligned with the OECD Guidance, differing from the U.S. Dodd-Frank approach in scope (direct importers rather than product-content-triggered disclosure) and geographic reach (global conflict-affected and high-risk areas, not limited to the DRC region specifically).

**Industry Assurance Programs**: notably the Responsible Minerals Initiative's (RMI) Responsible Minerals Assurance Process (RMAP), which conducts independent third-party audits of smelters and refiners against the OECD-aligned standard, producing a publicly available list of conformant facilities that downstream companies reference as their primary practical due diligence tool.

[Inference]: The precise scope, thresholds, and current legal status of the above frameworks are subject to ongoing legislative and regulatory revision; current requirements should be verified against each framework's current official text rather than assumed static.

### The OECD Five-Step Due Diligence Framework

```mermaid
flowchart TD
    A["Step 1: Establish Strong<br/>Company Management Systems (svg_diagram)"] --> B[Step 2: Identify and<br/>Assess Supply Chain Risk]
    B --> C[Step 3: Design and<br/>Implement Risk<br/>Management Strategy]
    C --> D[Step 4: Independent<br/>Third-Party Audit of<br/>Smelter/Refiner<br/>Due Diligence Practices]
    D --> E[Step 5: Annual<br/>Public Reporting]
```

**Step 1 — Management Systems**: establishing internal policy, chain-of-custody or traceability systems, and internal control/transparency systems, providing the organizational foundation the remaining steps operate within — structurally analogous to the "Policy Commitment" step in the general UNGP due diligence cycle covered earlier in this chapter.

**Step 2 — Risk Identification and Assessment**: identifying red flags in the supply chain (mineral origin in or transit through a conflict-affected/high-risk area) and assessing risk against the OECD Guidance's defined risk categories, including both the conflict-financing risk originally targeted and — in current practice — the broader human rights risks (forced labor, child labor per earlier chapter sections) present in extraction settings.

**Step 3 — Risk Management Strategy**: responding to identified risks through a strategy that may include risk mitigation while continuing trade, temporary suspension of trade pending mitigation, or disengagement — mirroring the leverage-based response spectrum established under the general UNGP framework, with the OECD Guidance providing minerals-specific application detail.

**Step 4 — Independent Audit**: third-party audit specifically of the smelter/refiner's due diligence practices (not the mine site directly, reflecting the chokepoint architecture discussed above) — the step operationalized in practice by programs like RMAP.

**Step 5 — Public Reporting**: annual disclosure of due diligence findings and actions taken, providing external accountability and comparability across reporting companies.

### Chain of Custody and Traceability Architecture

```mermaid
flowchart LR
    subgraph Upstream["Upstream (svg_diagram)"]
        A[Mine Site]
        B[Local Trader]
        C[Exporter]
    end
    subgraph Chokepoint["Verification Chokepoint"]
        D["Smelter/Refiner<br/>(RMAP-Audited)"]
    end
    subgraph Downstream["Downstream"]
        E[Component<br/>Manufacturer]
        F[Product<br/>Manufacturer/Brand]
    end
    A --> B --> C --> D
    D -->|Verified/traceable<br/>material only| E
    E --> F
    D -.->|Origin verification<br/>and mine-site-level<br/>risk assessment| A
```

**Bag-and-Tag and Mineral Certification Schemes**

Upstream traceability mechanisms — such as the International Tin Supply Chain Initiative (iTSCi) for tin, tantalum, and tungsten — implement physical chain-of-custody controls at the mine and trading level, tagging mineral bags at the point of extraction and tracking custody through the trading chain to the smelter, providing the mine-site-level origin data that downstream due diligence relies upon but cannot itself directly verify.

**Key Points**

- Because smelters and refiners typically process material sourced from numerous different mines and traders, once material is smelted or refined, physical origin traceability is generally lost at the material level (the refined metal itself carries no physical signature of its specific mine of origin) — this is precisely why the smelter/refiner audit chokepoint model exists: due diligence must occur *before* the material enters the smelter, verified through the smelter's own sourcing due diligence practices rather than through post-hoc material testing in most standard verification architectures.
- Downstream companies (component and product manufacturers) typically cannot directly verify mine-of-origin for minerals in their supply chain; their practical due diligence obligation under standard industry practice is to identify which smelters/refiners are in their supply chain and confirm those facilities' RMAP (or equivalent) conformant status — a structurally different verification task than direct mine-site assessment, reflecting the downstream/upstream responsibility differentiation noted in the conceptual foundations above.
- Supply chain mapping surveys (e.g., the standardized Conflict Minerals Reporting Template, CMRT, and the analogous Extended Minerals Reporting Template, EMRT, covering cobalt and mica) are the standard practical data collection instrument downstream companies use to request smelter/refiner identification from their direct suppliers, cascading the request up the supply chain in a manner structurally similar to the supplier questionnaire mechanisms discussed under environmental data collection.

### Expansion to Cobalt, Mica, and Broader CAHRA Scope

**Cobalt**

Cobalt sourcing, heavily concentrated in DRC artisanal and small-scale mining (ASM) operations, has become a major responsible minerals focus area given well-documented findings of child labor and hazardous working conditions in artisanal cobalt extraction — directly intersecting with the child labor and occupational health/safety domains covered earlier in this chapter, illustrating how the responsible minerals framework has evolved from its original narrow conflict-financing focus toward a broader human rights due diligence scope.

**Mica**

Mica sourcing, notably in parts of India and Madagascar, carries similarly documented child labor risk in artisanal extraction settings, addressed through sector-specific multi-stakeholder initiatives (such as the Responsible Mica Initiative) applying comparable due diligence and traceability principles to those developed for 3TG.

**Conflict-Affected and High-Risk Areas (CAHRAs)**

The OECD Guidance's CAHRA concept deliberately extends beyond the DRC-region focus of the original Dodd-Frank legislation to any area characterized by armed conflict, widespread violence, or other risks of harm to people — meaning current responsible minerals practice, particularly under frameworks like the EU Conflict Minerals Regulation, requires risk assessment calibrated to a dynamically identified set of high-risk geographies rather than a fixed, legislatively enumerated region list.

```mermaid
flowchart TD
    A["Original Scope:<br/>3TG from DRC Region (svg_diagram)<br/>(Dodd-Frank Section 1502)"] --> B[Expanded Scope:<br/>3TG from Any CAHRA<br/>(OECD Guidance, EU Regulation)]
    B --> C[Further Expanded:<br/>Cobalt, Mica, and<br/>Other High-Risk Minerals]
    C --> D[Integrated with Broader<br/>Human Rights Due Diligence:<br/>Child Labor, Forced Labor,<br/>OSH Risk in Extraction]
```

### Assessment and Verification Mechanisms

**Key Points**

- Given the extreme depth and informality of upstream mineral supply chains (often involving artisanal, small-scale mining with minimal formal business documentation), verification relies heavily on aggregate program-level assurance (RMAP conformant smelter lists, iTSCi-tagged material) rather than shipment-by-shipment origin certification achievable for most other supply chain categories in this chapter.
- Red flag risk indicators specific to this domain include: known presence of non-state armed groups controlling or taxing mine sites, government or military involvement in illegal taxation or control of mineral trade routes, and known association of a specific trading route or smelter with previously documented conflict financing — risk signals requiring specialized conflict and governance risk expertise beyond standard commercial supply chain risk assessment capability.
- As with forced and child labor findings elsewhere in this chapter, identification of a non-conformant smelter/refiner in a company's supply chain does not automatically require immediate supply relationship termination under OECD Guidance methodology — the Step 3 risk management response spectrum (mitigation while continuing engagement, versus suspension, versus disengagement) applies, informed by the same leverage and remediation-feasibility considerations established under the general UNGP framework.

[Inference]: Specific current RMAP conformant facility counts, CAHRA-designated regions, and precise legislative thresholds referenced in general terms above change over time as programs and legislation are updated; current status should be verified against RMI's current published conformant smelter list and the current text of applicable legislation rather than assumed from this general reference material.

### Related Topics

- OECD Due Diligence Guidance for Responsible Supply Chains: Full Five-Step Detail and Supplements
- RMI Responsible Minerals Assurance Process (RMAP) Smelter/Refiner Audit Methodology
- iTSCi Bag-and-Tag Chain of Custody System for Tin, Tantalum, and Tungsten
- Cobalt Artisanal Mining Child Labor Risk in the DRC: Sector-Specific Initiatives
- CMRT/EMRT Standardized Reporting Templates for Smelter Identification
- Conflict-Affected and High-Risk Area (CAHRA) Identification Methodology
- Upstream vs. Downstream Due Diligence Responsibility Differentiation