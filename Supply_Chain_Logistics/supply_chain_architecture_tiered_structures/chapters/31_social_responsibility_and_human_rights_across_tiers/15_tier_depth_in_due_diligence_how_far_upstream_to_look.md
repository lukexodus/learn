## Tier Depth in Due Diligence: How Far Upstream to Look


### Conceptual Foundations

Tier depth in due diligence is the methodological question of how far upstream — how many supplier tiers removed from the focal company — a human rights due diligence process must extend to be considered adequate, and by what criteria that extent should be determined. This question has run as a structural undercurrent throughout every domain in this chapter: the tiered-visibility challenge (introduced under human rights due diligence generally and reiterated for forced labor, child labor, conflict minerals, and smallholder inclusion specifically) consistently identified deep-tier risk as both the most severe and the least visible. This section addresses that recurring tension directly, as a due diligence design question in its own right rather than a background feature of each specific risk domain.

The core structural insight, established piecemeal across this chapter's preceding sections and consolidated here, is that severity and visibility are frequently inversely correlated by tier: Tier 1 (direct suppliers, typically assembly or finishing) offers the buyer's strongest contractual leverage and audit access but often the lowest-severity risk exposure, while Tier 2+ (raw material processing, extraction, smallholder agriculture) frequently concentrates the chapter's most severe risk categories — forced labor in mineral extraction, child labor in agricultural and artisanal mining settings — while offering the buyer the weakest direct visibility and leverage.

**Key Points**

- There is no universally fixed "correct" tier depth requirement across all products, sectors, and risk types — the appropriate depth is a function of risk-based prioritization (per the salience-based approach introduced under human rights due diligence generally), not a uniform rule such as "always map to Tier 3."
- Tier depth requirements increasingly have a legal, not solely voluntary-best-practice, dimension: mandatory HRDD legislation such as the EU CSDDD explicitly extends due diligence obligation across the "chain of activities" rather than confining legal obligation to direct (Tier 1) suppliers alone, meaning tier-depth adequacy is now, in relevant jurisdictions, a compliance question with legal consequence rather than a purely voluntary judgment call.
- Achieving full N-tier traceability for every input in a complex, multi-material product is frequently not commercially or practically feasible — the chokepoint models discussed under conflict minerals sourcing (smelter/refiner audit rather than mine-site-by-mine-site verification) exist specifically because full physical traceability to raw origin is often infeasible at commercial scale, making chokepoint-based and risk-based sampling approaches a practical necessity rather than a second-best compromise chosen out of insufficient rigor.

### The Tier Structure and Its Visibility Gradient

```mermaid
flowchart LR
    subgraph T1["Tier 1 (svg_diagram)<br/>Direct Suppliers"]
        A[Assembly/Finishing<br/>Highest visibility,<br/>strongest leverage]
    end
    subgraph T2["Tier 2<br/>Component/Material<br/>Processing"]
        B[Moderate visibility,<br/>reduced leverage]
    end
    subgraph T3plus["Tier 3+<br/>Raw Material Extraction/<br/>Primary Production"]
        C[Lowest visibility,<br/>weakest direct leverage,<br/>frequently highest<br/>severity risk]
    end
    Focal["Focal Company"] --> T1
    T1 --> T2
    T2 --> T3plus
    T3plus -.->|Inverse relationship:<br/>severity often rises<br/>as visibility falls| Focal
```

This visibility gradient is not a hypothetical pattern but the specific structural condition underlying several of this chapter's most consequential findings: the conflict minerals domain established that extraction-tier risk (armed group financing, child labor in artisanal mining) sits several tiers upstream of any component manufacturer with a direct buyer relationship; the migrant worker domain established that recruitment chain risk originates with origin-country sub-agents entirely outside the destination employer's direct contractual relationship; and the smallholder domain established that agricultural aggregation chains route through multiple intermediary layers before reaching any buyer-visible entity at all.

### Determining Required Depth: A Risk-Based Framework

Rather than a fixed tier-count rule, current leading practice — reflected in the OECD Due Diligence Guidance's general risk-based approach (introduced under conflict minerals sourcing but applicable as a general due diligence design principle) — determines required depth through a structured assessment combining several factors:

```mermaid
flowchart TD
    A["Determine Required<br/>Tier Depth (svg_diagram)"] --> B[Sector/Commodity<br/>Risk Signature]
    A --> C[Geographic Risk<br/>at Each Tier]
    A --> D[Salience: Severity<br/>and Scope of<br/>Potential Impact]
    A --> E[Existence of a<br/>Verifiable Chokepoint]
    B --> F{High-Risk<br/>Sector/Commodity?}
    C --> F
    D --> F
    F -->|Yes| G[Extend Mapping and<br/>Assessment Deeper,<br/>to Chokepoint or<br/>Known Risk Tier]
    F -->|No| H[Standard Tier 1<br/>(+Selective Tier 2)<br/>Due Diligence Sufficient]
    E --> G
```

**Sector/commodity risk signature**: as established under forced labor, child labor, and conflict minerals risk mapping specifically, certain commodities (3TG minerals, cobalt, certain agricultural commodities, certain textile raw materials) carry well-documented deep-tier risk concentration, providing an evidence-based prioritization signal for where extended tier depth is warranted versus where standard Tier 1 due diligence is proportionate.

**Geographic risk at each tier**: applying the same geographic risk indices (Global Slavery Index, ILO sectoral guidance, and CAHRA designation introduced under conflict minerals) at each identified tier of the supply chain, not solely at the Tier 1 facility location — a Tier 1 facility in a low-risk jurisdiction sourcing raw material from a high-risk extraction geography does not inherit the Tier 1 facility's lower risk profile for the upstream portion of the chain.

**Salience of potential impact**: directly applying the severity/scope/irremediability salience framework introduced under human rights due diligence generally — a deep-tier risk of catastrophic severity (forced labor, child labor in hazardous extraction) justifies extended mapping investment even where practical difficulty is high, in a way a deep-tier risk of comparatively minor severity would not.

**Existence of a verifiable chokepoint**: where an identifiable, auditable concentration point exists in the supply chain (a smelter/refiner for minerals, a small number of mills or processors for certain agricultural commodities), extending due diligence to that chokepoint is both feasible and sufficient to gain meaningful assurance without requiring full traceability to every individual upstream source — directly reflecting the architectural logic established under conflict minerals sourcing.

### Practical Mapping Methodologies

**Key Points**

- **Self-declared supply chain mapping**: requesting Tier 1 suppliers to disclose their own Tier 2 suppliers (and cascading the request further upstream where feasible), the most common starting methodology but subject to the same reliability limitations affecting any self-reported data — a Tier 1 supplier may have incomplete visibility into or incentive to fully disclose its own upstream sourcing, particularly where sub-tier relationships involve informal or undocumented intermediaries, as established under both the migrant worker recruitment chain and smallholder aggregation chain discussions.
- **Product/material-based mapping**: rather than mapping an entire corporate supply base uniformly, prioritizing mapping depth by specific product line or material category according to the sector/commodity risk signature above — extending deep, chokepoint-level mapping only for the specific materials or components carrying documented elevated risk (3TG content, cobalt content, specific agricultural raw materials) rather than applying uniform mapping depth across an entire, often highly heterogeneous, product portfolio.
- **Standardized reporting templates**: as introduced under conflict minerals sourcing, instruments like the CMRT and EMRT operationalize the cascading mapping request in a standardized format specifically for mineral supply chains; analogous standardized templates exist or are emerging for other high-risk material categories, reducing the bespoke-questionnaire duplication burden noted under supplier codes of conduct while focusing mapping effort on the specific risk category the template addresses.

### The "Reasonable and Proportionate" Standard in Mandatory Legislation

**Key Points**

- Mandatory HRDD legislation, including the EU CSDDD, generally does not require unlimited, unbounded tier depth for every product and every risk category — the prevailing legal standard, consistent across most current-generation mandatory due diligence laws, is a "reasonable and proportionate" or risk-based due diligence obligation, requiring companies to prioritize based on severity and likelihood of impact rather than mandating exhaustive N-tier mapping of every supply chain regardless of identified risk level.
- This legal standard directly formalizes the risk-based framework described above: a company's due diligence process is generally expected to be judged against whether it reasonably identified and addressed its most salient risks (including deep-tier risks where sector/geography/commodity signals indicated elevated likelihood), not against whether it achieved theoretically complete visibility into every tier of every supply chain — meaning "how far upstream to look" is answered by risk-based prioritization rigor, not by a fixed numeric tier count, under both voluntary UNGP-aligned practice and the current generation of mandatory legislation alike.
- [Inference] The practical legal threshold for what constitutes adequately "reasonable and proportionate" tier-depth due diligence under any specific mandatory regime remains subject to ongoing regulatory guidance development and, ultimately, judicial or enforcement-body interpretation as these relatively recent legal frameworks mature in application; current interpretive guidance should be sought from the issuing regulator or supervisory authority rather than assumed from general principle alone.

```mermaid
flowchart TD
    A["Reasonable and<br/>Proportionate Standard (svg_diagram)"] --> B[Not: Exhaustive<br/>Mapping of Every<br/>Tier for Every Input]
    A --> C[Instead: Risk-Based<br/>Prioritization Applied<br/>with Documented<br/>Methodology]
    C --> D[Extend Depth Where<br/>Sector/Geography/<br/>Salience Signals<br/>Indicate Elevated Risk]
    C --> E[Standard Tier 1<br/>Diligence Where Signals<br/>Do Not Indicate<br/>Elevated Upstream Risk]
```

### Synthesis: An Integrated View Across This Chapter

**Key Points**

- Every specific-domain due diligence mechanism covered in this chapter can be understood as a tier-depth-appropriate response to that domain's specific risk signature: standard Tier 1 social audits (covered under social audit schemes) suit the comparatively higher-visibility, higher-leverage Tier 1 context; recruitment chain mapping (migrant worker risk) and smelter/refiner chokepoint audits (conflict minerals) represent deliberately designed extensions reaching further upstream specifically because those domains' risk signatures justify the additional mapping investment; and cooperative/aggregator-level assessment (smallholder inclusion) represents an adapted methodology for a tier context where standard facility-audit tools do not apply at all.
- The overarching lesson threading through this chapter's tier-depth question is that due diligence adequacy should be assessed by whether mapping and assessment effort was allocated in proportion to actual risk concentration — extending appropriately deep where the sector, commodity, and geography evidence base (drawing on the same reference sources — Global Slavery Index, ILO sectoral guidance, U.S. DOL forced/child labor lists, CAHRA designations — referenced repeatedly across this chapter) indicates elevated severity, rather than applying uniform shallow diligence everywhere or, conversely, attempting uniform maximum-depth diligence that is neither commercially feasible nor, for genuinely low-risk portions of a supply chain, proportionate to the actual risk present.

### Related Topics

- OECD Risk-Based Due Diligence Prioritization Methodology
- EU CSDDD "Chain of Activities" Scope Definition and Reasonable/Proportionate Standard
- Product/Material-Based Mapping Prioritization by Risk Signature
- Chokepoint Identification Across Different Commodity and Material Categories
- Self-Declared Supply Chain Mapping Reliability Limitations
- Standardized Cascading Reporting Templates Beyond Minerals (CMRT/EMRT Analogues)
- Salience-Based Risk Prioritization Applied to Tier-Depth Resource Allocation