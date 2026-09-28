## Refinery and Petrochemical Feedstock Networks


### Overview

Refinery and petrochemical feedstock networks describe the physical and contractual pathways by which crude oil, natural gas liquids (NGLs), and intermediate hydrocarbon streams move from extraction/import points into refining and petrochemical processing, and how the resulting intermediate products are redistributed across an integrated production complex. These networks are distinguished from finished-product distribution chains by their focus on molecular composition matching, integrated site topology, and the interchangeability (or lack thereof) between feedstock grades.

### Core Feedstock Categories

**Crude Oil**

Classified by API gravity (density) and sulfur content:

- Light sweet crude (API > 31.1°, low sulfur) — e.g., WTI, Brent
- Heavy sour crude (API < 22.3°, high sulfur) — e.g., Maya, Western Canadian Select

Refinery configuration (topping, cracking, or coking complexity) determines which crude slate a given facility can economically process. [Confirmed]

**Natural Gas Liquids (NGLs)**

Ethane, propane, butane, isobutane, and natural gasoline — extracted from raw natural gas streams at gas processing plants and used as petrochemical feedstock (particularly ethane and propane for steam cracking) or blended into fuel products.

**Refinery Intermediate Streams**

Naphtha, gas oil, and other intermediate cuts that may be further processed on-site or sold/transferred to adjacent petrochemical units — this is the basis of "integrated" refinery-petrochemical complexes.

### Network Topology

```mermaid
flowchart LR
    subgraph Upstream
        CR["Crude Oil Production"]
        GP["Gas Processing Plant<br/>(NGL Extraction)"]
    end

    subgraph Midstream
        PL["Crude Pipeline / Marine Terminal"]
        NGLPL["NGL Pipeline / Fractionator"]
        STOR["Storage Terminal / Tank Farm"]
    end

    subgraph Refining_and_Petrochemicals
        REF["Refinery<br/>(Atmospheric/Vacuum Distillation)"]
        CRACK["Steam Cracker<br/>(Ethylene Production)"]
        PCHEM["Petrochemical Derivative Units<br/>(Polymers, Aromatics)"]
    end

    CR --> PL --> STOR --> REF
    GP --> NGLPL --> STOR
    STOR --> CRACK
    REF -->|Naphtha, Gas Oil| CRACK
    REF -->|Finished Fuels| FD["Fuel Distribution Network"]
    CRACK --> PCHEM
```



```
### Key Points

- **Feedstock flexibility as a design parameter**: Refineries are engineered around a target crude slate; deviation from design feedstock (feedstock switching) affects yield, energy consumption, and catalyst life. Complex refineries with coking or hydrocracking units have greater flexibility to process heavier, cheaper crudes. [Confirmed]
- **Cracker feedstock duality**: Steam crackers can be fed either NGLs (ethane, propane — "light cracking") or liquid feedstocks (naphtha, gas oil — "heavy cracking"). Ethane cracking yields a higher proportion of ethylene with less co-product diversity; naphtha cracking yields a broader slate of co-products (propylene, butadiene, aromatics) usable across more petrochemical derivatives. [Confirmed]
- **Integration economics**: Co-located refinery-petrochemical complexes ("integrated" sites) capture margin by transferring intermediate streams (naphtha, off-gases) internally rather than selling refinery output and separately purchasing cracker feedstock — reducing transportation cost and capturing spread economics.
- **Feedstock cost pass-through**: Regional feedstock cost differentials (e.g., US Gulf Coast ethane pricing advantage from shale gas versus naphtha-based crackers in Asia/Europe) are a primary driver of global petrochemical capacity investment location decisions. [Inference] This is a widely cited structural driver in industry and trade analysis, though the magnitude of cost advantage fluctuates with commodity price cycles and is not a fixed constant.

### Feedstock Network Actors and Contractual Structures

| Actor | Role | Typical Contract Structure |
|---|---|---|
| Crude Producer/Marketer | Supplies crude to refinery | Term contracts (evergreen, renewable) or spot cargoes |
| Pipeline/Terminal Operator | Physical transport and storage | Tariff-based common carrier or dedicated capacity agreements |
| Refinery Operator | Converts crude to intermediates/fuels | Processing/tolling agreements (for merchant refiners) or captive integration |
| NGL Fractionator | Separates mixed NGL stream into purity products | Fee-based processing agreements with gas processors |
| Petrochemical Producer | Converts feedstock to olefins/polymers | Feedstock supply agreements, often indexed to a formula price (e.g., Mont Belvieu NGL index, naphtha CIF pricing) |

### Feedstock Pricing and Indexing

Feedstock contracts are typically priced using formula-based mechanisms rather than fixed prices, referencing:
- **Crude**: Dated Brent, WTI Cushing, or regional benchmark differentials
- **NGLs**: Mont Belvieu (US) or regional equivalents, quoted per gallon or per barrel
- **Naphtha**: CIF NWE (Northwest Europe) or FOB Singapore benchmarks for Asian crackers

**[Inference]** The specific formula structure (e.g., fixed differential vs. floating index with cap/collar) varies by bilateral negotiation and is not standardized industry-wide; general benchmark referencing is well documented, but exact contract terms are typically confidential.

### Example: Ethane-Based Petrochemical Feedstock Flow (US Gulf Coast)

1. Raw natural gas is produced and sent to a **gas processing plant**, which strips out NGLs (including ethane) from the methane stream.
2. Mixed NGLs are transported via pipeline to a **fractionation hub** (e.g., Mont Belvieu, Texas), where ethane is separated from propane, butane, and natural gasoline.
3. Purity ethane is transported via dedicated **NGL pipeline** to a steam cracker complex.
4. The steam cracker thermally cracks ethane into **ethylene**, with hydrogen and minor co-products as byproducts.
5. Ethylene is piped (often via a dedicated regional ethylene pipeline grid) to downstream derivative units producing polyethylene or ethylene oxide.

### Supply Chain Risk Characteristics

- **Molecular specificity risk**: Unlike generic manufacturing inputs, feedstocks are not freely substitutable; a cracker configured for ethane cannot efficiently process heavy naphtha without significant capital modification.
- **Pipeline/logistics bottlenecks**: Feedstock networks depend heavily on dedicated pipeline infrastructure (crude trunk lines, NGL pipelines, ethylene pipelines); capacity constraints in gathering or takeaway infrastructure can strand feedstock supply even when upstream production is available. [Confirmed]
- **Regulatory and environmental exposure**: Refinery and cracker feedstock selection is increasingly influenced by emissions regulations (e.g., low-carbon feedstock mandates, renewable feedstock co-processing requirements), which is reshaping some capital investment decisions. [Inference] The degree and pace of this shift is jurisdiction-dependent and evolving, so specific regulatory timelines should be verified against current regional policy.

### Conclusion

Refinery and petrochemical feedstock networks are defined by the tight coupling between feedstock molecular composition and downstream processing configuration, formula-based pricing tied to regional benchmarks, and heavy reliance on dedicated pipeline and fractionation infrastructure. Integrated refinery-petrochemical complexes capture additional margin through internal intermediate stream transfer, making site topology and infrastructure design central to overall supply chain economics.

**Related Topics**
- Crude Oil Assay and Refinery Configuration Matching (Topping, Cracking, Coking)
- NGL Fractionation and Purity Product Specifications
- Steam Cracker Feedstock Economics: Ethane vs. Naphtha Cracking
- Pipeline Tariff Structures and Common Carrier Regulation
- Formula Pricing Mechanisms in Long-Term Feedstock Supply Agreements
- Renewable and Low-Carbon Feedstock Co-Processing in Refineries


```