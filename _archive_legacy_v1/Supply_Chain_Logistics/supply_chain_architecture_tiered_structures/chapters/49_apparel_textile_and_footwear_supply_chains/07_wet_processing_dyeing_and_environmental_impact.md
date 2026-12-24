## Wet Processing, Dyeing, and Environmental Impact


### Definition and Scope

**Wet processing** refers to the group of textile manufacturing steps that use water as a primary process medium — most significantly dyeing, but also pretreatment (desizing, scouring, bleaching), printing, and finishing (functional chemical treatments such as water repellency or wrinkle resistance). Wet processing is generally recognized in industry and academic sustainability literature as the most environmentally intensive stage of the apparel and textile supply chain in terms of water consumption, chemical usage, and wastewater discharge risk, occurring predominantly at the Tier 2 mill level described elsewhere in this chapter.

This makes wet processing a structurally distinct environmental risk category from upstream fiber production (covered separately in cotton and synthetic fiber origin content) — while fiber-stage risk centers on agricultural water use and land impact (for cotton) or petrochemical feedstock sourcing (for synthetics), wet processing risk centers on industrial process water consumption, chemical formulation safety, and effluent (wastewater discharge) management at the mill/factory level.

### Wet Processing Stages

- **Pretreatment**: desizing (removing sizing agents applied during weaving to protect yarn), scouring (removing natural fiber impurities such as cotton wax and oils), and bleaching (removing natural fiber color to prepare for dyeing) — each step consuming water and process chemicals, and each generating a distinct wastewater stream requiring treatment.
- **Dyeing**: application of color to fiber, yarn, or fabric, using one of several dyeing methods and dye chemistry classes depending on fiber type (reactive dyes for cellulosic fibers like cotton, disperse dyes for synthetic fibers like polyester, acid dyes for protein fibers like wool). Dyeing is typically the single largest water-consuming step in the wet processing sequence, given the need for repeated water baths for dye application, fixation, and rinsing.
- **Printing**: applying localized (rather than solid, all-over) color patterns to fabric, using methods including screen printing, rotary printing, and increasingly, digital textile printing (which generally uses substantially less water and generates less chemical waste than conventional screen/rotary methods, since ink is applied directly and precisely rather than through a wash-off process).
- **Finishing**: application of functional chemical treatments (softening, wrinkle resistance, water repellency, flame retardancy) that impart specific performance characteristics to the finished fabric, a step introducing its own distinct chemical formulation and effluent concerns separate from dye chemistry itself.

```mermaid
flowchart TD
    A[Raw/Greige Fabric] --> B[Pretreatment: Desizing/Scouring/Bleaching]
    B --> C[Dyeing]
    C --> D[Printing - optional]
    D --> E[Finishing: Functional Treatments]
    E --> F[Finished Fabric to Tier 1 Factory]

    B -.->|Wastewater stream| G[Effluent Treatment Requirement]
    C -.->|Wastewater stream, highest volume| G
    D -.->|Wastewater stream| G
    E -.->|Wastewater stream| G
```

### Environmental Impact Dimensions

**Water consumption**: dyeing and wet processing overall are widely cited in industry and academic sustainability literature as among the most water-intensive stages of textile production, given the multiple water-bath cycles required for dye application and thorough rinsing between process steps. [Inference] Specific water-consumption-per-kilogram-of-fabric figures vary considerably across published sources depending on fiber type, dye class, and mill technology/efficiency level, so any single cited figure should be treated as illustrative of general magnitude rather than as a precise universal benchmark applicable across all facilities.

**Chemical formulation and hazardous substance risk**: dye chemistry and auxiliary processing chemicals (surfactants, fixing agents, finishing chemicals) can include substances of concern from a worker health, consumer safety, or environmental persistence perspective if not properly managed — a concern directly addressed by restricted substance list (RSL) programs maintained by individual brands and industry-wide chemical management initiatives.

**Wastewater discharge and effluent treatment**: untreated or inadequately treated wet processing wastewater discharged into local waterways has been documented in multiple textile manufacturing regions as a significant source of local water pollution, including dye-related discoloration, elevated chemical oxygen demand, and residual chemical contamination — a concern that has driven substantial industry and regulatory attention toward mandatory effluent treatment infrastructure at mill facilities.

**Energy consumption and associated emissions**: wet processing (particularly heating water for dye baths and subsequent drying/curing of treated fabric) is also energy-intensive, contributing to the textile sector's overall carbon footprint discussion, though this dimension is generally considered secondary to water and chemical impact in most sustainability assessment frameworks specific to wet processing.

### Industry Standards and Chemical Management Programs

- **Zero Discharge of Hazardous Chemicals (ZDHC) Foundation**: a multi-stakeholder industry initiative providing a **Manufacturing Restricted Substances List (MRSL)** specifying chemical formulations restricted from use in manufacturing (distinct from a finished-product RSL, which restricts substances in the final consumer product), along with a wastewater discharge guideline framework specifying acceptable effluent parameter thresholds — widely adopted across major apparel brands as a shared chemical management standard rather than each brand maintaining a fully separate proprietary program.
- **bluesign® system**: a certification and chemical input management standard that screens chemical inputs before they enter the production process (rather than testing only the finished output), intended to reduce the likelihood of hazardous substances being used at any point in the wet processing chain.
- **OEKO-TEX® Standard 100**: a finished-product testing certification verifying that a textile product's residual chemical content falls below specified limits, functioning as a consumer-facing product safety certification distinct from (though sometimes used alongside) the process-level chemical management programs above.
- **Restricted Substances Lists (RSLs)**: brand-specific or industry-shared lists (such as the American Apparel & Footwear Association's collaborative RSL framework) specifying maximum allowable concentrations of specific substances of concern in finished products, forming a baseline compliance requirement layered alongside voluntary sustainability certification programs.

**Key Points**

- MRSL (manufacturing-stage restriction) and RSL (finished-product-stage restriction) serve complementary but distinct functions: an MRSL aims to prevent hazardous substances from entering the production process at all, while an RSL provides a final finished-product safety check — a facility can in principle pass RSL finished-product testing while still using non-compliant chemical formulations during processing if MRSL compliance is not separately verified, illustrating why process-level and product-level chemical management are generally treated as complementary rather than substitutable compliance layers.

### Water and Chemical Reduction Technologies

- **Waterless and low-water dyeing technologies**: emerging technologies including supercritical CO2 dyeing (using pressurized carbon dioxide rather than water as the dyeing medium, applicable primarily to synthetic fibers such as polyester) aim to substantially reduce or eliminate water consumption in the dyeing step specifically. [Unverified] The commercial-scale adoption rate of these technologies across the global textile mill base remains limited relative to conventional water-based dyeing, and specific adoption figures should be verified against current industry data rather than assumed to reflect mainstream practice at this time.
- **Digital textile printing**: as noted above, generally reduces both water consumption and chemical waste relative to conventional screen or rotary printing methods, given the elimination of wash-off steps required to remove unfixed dye/print paste in conventional methods.
- **Closed-loop water recycling systems**: on-site wastewater treatment and water reuse systems installed at mill facilities, reducing net freshwater withdrawal and discharge volume, increasingly incentivized or required under both regulatory effluent discharge standards and brand-level sourcing requirements (e.g., ZDHC wastewater guideline compliance).
- **Dope dyeing (solution dyeing)**: for synthetic fibers, incorporating pigment directly into the polymer melt before fiber extrusion (rather than dyeing finished fiber, yarn, or fabric afterward) eliminates the separate wet dyeing step entirely for that portion of production, though this approach is generally limited to certain synthetic fiber applications and color ranges rather than being universally applicable across all fiber types and color requirements.

### Regulatory Landscape

- **Local/national effluent discharge regulations**: wastewater discharge standards vary significantly by country and region, with enforcement rigor and infrastructure availability (e.g., availability of shared municipal wastewater treatment capacity versus reliance on individual mill on-site treatment) being a significant differentiator in actual environmental outcomes across different manufacturing regions, independent of the specific numerical regulatory standard on paper.
- **EU textile strategy and chemical regulation (REACH)**: the EU's broader chemical regulation framework (Registration, Evaluation, Authorisation and Restriction of Chemicals) applies to textile chemical inputs sold or used within the EU market, creating a regulatory compliance layer for both EU-based mills and non-EU mills supplying product intended for EU market sale.
- [Unverified] Given the pace of both EU textile-sector-specific sustainability regulation development and periodic national effluent standard revisions in major manufacturing countries, current specific regulatory thresholds and compliance deadlines should be verified against the latest official regulatory text for the specific jurisdiction in question rather than assumed static.

**Example**

A denim mill dyeing indigo-colored fabric using conventional water-based dyeing methods would typically generate a wastewater stream requiring treatment to remove residual dye, chemical fixing agents, and elevated chemical oxygen demand before discharge; a mill investing in closed-loop water recycling combined with ZDHC MRSL-compliant chemical formulations would reduce both net freshwater consumption and the hazard profile of its effluent discharge relative to a mill using conventional processing without these mitigations — a comparison brands increasingly use as part of mill selection and sourcing decisions under their own sustainability sourcing criteria.

**Related Topics**

- Brand, Sourcing Agent, Factory, Mill, and Fiber Tier Structure
- ZDHC Manufacturing Restricted Substances List (MRSL) Programs
- Fiber to Fabric to Garment Traceability
- Cotton and Synthetic Fiber Origin Risks
- Closed-Loop Water Recycling in Industrial Textile Processing
- EU REACH Chemical Regulation and Textile Sector Compliance