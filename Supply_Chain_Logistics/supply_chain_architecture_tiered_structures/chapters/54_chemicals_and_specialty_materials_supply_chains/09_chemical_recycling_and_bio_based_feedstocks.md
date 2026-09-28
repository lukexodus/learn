## Chemical Recycling and Bio Based Feedstocks


### Definitions and Scope

Chemical recycling and bio-based feedstocks represent two distinct but often jointly-discussed pathways for reducing chemical industry dependence on virgin fossil feedstock: **chemical recycling** breaks down waste plastic or other polymer material at the molecular level (via depolymerization, pyrolysis, or gasification) to recover monomer or feedstock-equivalent products suitable for reintroduction into chemical production, while **bio-based feedstocks** substitute biomass-derived raw materials for fossil-derived feedstock at the front end of chemical production, independent of any waste-stream input. Both are frequently grouped under "sustainable feedstock" or "circular/renewable feedstock" strategic initiatives, but they address different points in the value chain and carry distinct technical and economic profiles.

### Feedstock Pathway Landscape

```mermaid
flowchart TD
    A[Sustainable Feedstock Pathways] --> B[Mechanical Recycling]
    A --> C[Chemical Recycling]
    A --> D[Bio-Based Feedstock Routes]
    B --> B1[Physical Reprocessing: Sort, Wash, Melt, Re-pelletize]
    C --> C1[Pyrolysis: Thermal Breakdown to Pyrolysis Oil]
    C --> C2[Depolymerization: Chemical Breakdown to Monomer]
    C --> C3[Gasification: Breakdown to Syngas]
    D --> D1[Bio-Ethanol to Ethylene Dehydration]
    D --> D2[Vegetable Oil/Biomass to Bio-Naphtha]
    D --> D3[Fermentation-Derived Chemical Intermediates]
    C1 --> E[Feedstock-Equivalent Product Reintroduced to Cracker/Refinery]
    C2 --> F[Monomer Reintroduced Directly to Polymerization]
    C3 --> E
    D1 --> G[Bio-Based Monomer/Polymer]
    D2 --> G
```

**Key Points**

- Mechanical recycling (physical reprocessing without breaking chemical bonds) is the established, lower-cost, and most widely deployed pathway but is limited to relatively clean, well-sorted, single-polymer-type waste streams and suffers quality degradation (downcycling) over repeated processing cycles, as discussed under recycled content and secondary supply more generally.
- Chemical recycling is positioned as a complementary pathway specifically intended to address waste streams mechanical recycling cannot handle well: mixed-polymer waste, contaminated waste, or multi-layer/multi-material packaging, by breaking the material down to a molecular level that removes the need to separate different polymer types beforehand.
- Bio-based feedstock routes do not process waste material at all; they are an entirely separate strategy operating at the feedstock-sourcing stage, sometimes confused with recycling in general discussion but structurally distinct.

### Chemical Recycling Technology Pathways

**Pyrolysis**

- Waste plastic is thermally decomposed in the absence of oxygen (typically in the range of several hundred degrees Celsius) to break polymer chains into shorter-chain hydrocarbon products, yielding a liquid product commonly termed "pyrolysis oil" that can be further refined or fed directly into a steam cracker as a substitute (in whole or blended proportion) for conventional fossil naphtha feedstock.
- Pyrolysis is generally considered the most technologically mature and commercially deployed chemical recycling pathway relative to depolymerization and gasification, though still at meaningfully smaller scale than conventional fossil-feedstock cracking capacity. [Unverified: relative commercial deployment scale is evolving rapidly and current capacity figures should be verified against current industry sources for time-sensitive analysis]
- A key practical limitation is feedstock quality sensitivity: pyrolysis oil quality and the resulting product slate depend significantly on the composition and contamination level of the input waste stream, and pyrolysis oil frequently requires additional upgrading/purification (removal of chlorine, nitrogen, and other contaminants) before it meets cracker feedstock specification.

**Depolymerization**

- Applicable specifically to condensation polymers (those formed via a chemical reaction releasing a small molecule byproduct, such as PET polyester or certain polyamides) rather than addition polymers like polyolefins, since these polymer types can be broken back down via the reverse chemical reaction (e.g., glycolysis, methanolysis, or hydrolysis for PET) directly to their constituent monomers.
- Depolymerization offers a generally higher-purity output than pyrolysis for applicable polymer types, since it targets a specific, well-defined chemical reaction reversal rather than the more heterogeneous thermal breakdown pyrolysis produces, making it well suited to closed-loop, same-polymer recycling (e.g., recovered PET monomer reintroduced directly into new PET polymer production).
- This pathway's applicability is inherently narrower than pyrolysis, since it does not address the large volume of addition-polymer plastic waste (polyethylene, polypropylene, polystyrene) that constitutes a substantial share of overall plastic waste generation.

**Gasification**

- Waste material is converted at high temperature into syngas (a mixture predominantly of carbon monoxide and hydrogen), which can subsequently be used as a feedstock for various chemical syntheses (including methanol production or Fischer-Tropsch synthesis to produce hydrocarbon products) via well-established syngas-based chemical process routes.
- Gasification can accept a broader and more heterogeneous range of waste input (including mixed plastics and, in some configurations, mixed waste more broadly) than either pyrolysis or depolymerization, at the cost of producing a less specific, more fundamental building-block product (syngas) requiring further downstream synthesis rather than a directly reusable feedstock-equivalent product.

### Chemical Recycling Comparison

| Pathway | Applicable Waste Streams | Output | Purity/Selectivity | Maturity |
| --- | --- | --- | --- | --- |
| Pyrolysis | Mixed polyolefins, moderately contaminated waste | Pyrolysis oil (naphtha-equivalent) | Moderate; requires upgrading | Most commercially advanced |
| Depolymerization | Condensation polymers only (PET, some polyamides) | Purified monomer | High for applicable polymers | Established for PET; developing for others |
| Gasification | Broad, heterogeneous, mixed waste | Syngas (CO + H2) | Low selectivity; generic building block | Less widely deployed for plastics specifically |

### Bio-Based Feedstock Routes

**Key Points**

- **Bio-ethanol dehydration to bio-ethylene**: fermentation-derived ethanol (from sugarcane, corn, or other biomass sources) is chemically dehydrated to produce ethylene chemically identical to fossil-derived ethylene, allowing direct substitution into existing polyethylene production infrastructure without requiring new downstream polymerization technology — this is among the more commercially established bio-based routes, notably deployed at meaningful scale using Brazilian sugarcane ethanol.
- **Bio-naphtha routes**: vegetable oils, used cooking oil, or other biomass-derived feedstocks can be processed (via hydrotreatment or similar refining-adjacent processes) into a bio-naphtha product usable as a substitute or blend-in feedstock for conventional steam cracking, analogous in concept to how pyrolysis oil can be blended into cracker feedstock.
- **Fermentation-derived chemical intermediates**: certain chemical building blocks (e.g., some diols, organic acids) can be produced via microbial fermentation of sugars rather than via petrochemical synthesis, representing a more fundamentally different production route (biological rather than thermochemical) than the drop-in substitution routes above.
- **Mass balance accounting** is commonly applied to bio-based feedstock claims in the same manner discussed for recycled content certification: bio-based feedstock is frequently co-processed with conventional fossil feedstock in shared cracking infrastructure, with the bio-based content allocated to specific output products via certified accounting (mass balance) rather than physical segregation, since fully dedicated bio-feedstock cracking infrastructure at scale remains limited relative to integrated fossil-feedstock cracking capacity. [Inference: the degree of dedicated versus mass-balance-accounted bio-feedstock processing varies by producer and region]

### Economic and Scale Considerations

**Key Points**

- Both chemical recycling and bio-based feedstock routes generally carry a cost premium relative to conventional fossil-feedstock production at current technology maturity and scale, meaning commercial viability for much of current deployment depends significantly on a combination of regulatory mandate (recycled-content requirements, as discussed under polymer and plastics value chains), brand-owner sustainability commitments creating demand willingness-to-pay a premium, and in some cases direct government incentive or subsidy support. [Unverified: relative cost premiums are technology- and region-specific and change as scale increases; verify against current techno-economic analyses for specific investment decisions]
- Feedstock availability represents a genuine scale constraint distinct from cost: waste plastic suitable for chemical recycling and biomass suitable for bio-based routes are both finite resources with their own collection, competing-use, and land-use (for biomass) constraints, meaning neither pathway is generally regarded as capable of fully displacing fossil feedstock at current global chemical production volumes, positioning both as complementary contributors within a broader feedstock diversification strategy rather than complete substitutes. [Inference: the specific achievable displacement share is actively debated and modeled differently across industry and academic analyses]
- Life-cycle greenhouse gas accounting for both pathways involves methodological complexity (allocation of emissions credit for waste diversion in chemical recycling; land-use change and agricultural input emissions for bio-based feedstock) that is an active area of standards development and is not fully settled across different accounting frameworks. [Inference: LCA methodology standardization for these specific pathways continues to evolve, and reported climate benefit figures can vary substantially depending on the accounting boundary and methodology applied]

### Worked Example: Mixed Plastic Waste to New Polyethylene

**Example**

A mixed, contaminated post-consumer plastic waste stream unsuitable for mechanical recycling due to polymer-type heterogeneity and contamination is processed via pyrolysis, yielding a pyrolysis oil that is upgraded to remove chlorine and other contaminants before being fed into a steam cracker, blended at a defined percentage with conventional fossil naphtha. The cracker's total ethylene output is then allocated a "recycled content" percentage via mass-balance accounting proportional to the pyrolysis oil input share, and downstream polyethylene resin drawn from this mass-balance-certified pool can be sold to brand owners seeking to meet recycled-content commitments or regulatory mandates, even though the specific ethylene molecules in any given batch of finished resin are not physically traceable to the original waste plastic input.

**Next Steps**

- Recycled Content and Secondary Supply (parallel accounting and mass-balance concepts)
- Polymer, Resin, and Plastics Value Chains (downstream application context)
- Life Cycle Assessment Methodology for Recycled and Bio-Based Claims
- PET Depolymerization and Closed-Loop Bottle-to-Bottle Recycling
- Bio-Ethanol Feedstock Supply Chains and Land-Use Considerations
- Regulatory Recycled-Content Mandates and Mass Balance Certification Standards