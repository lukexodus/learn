## Lithium, Nickel, Cobalt, and Graphite Supply Concentration


### Refresher: Prior Context

Battery mineral supply concentration has been addressed at two levels already: as part of a cross-technology critical minerals framework (covering substitution trends and byproduct supply dynamics for cobalt), and as part of the battery value chain's tier structure (establishing that refining concentration typically exceeds mining concentration for these minerals). This item focuses specifically on quantifying and comparing the concentration profile of each of the four named minerals individually.

### Lithium Supply Concentration

**Mining**: Extracted via two primary methods — hard-rock spodumene mining (concentrated heavily in Australia) and brine evaporation (concentrated in the "Lithium Triangle" of Chile, Argentina, and Bolivia, plus growing production in China). [Confirmed]

**Refining**: Conversion of spodumene concentrate or brine into battery-grade lithium hydroxide or lithium carbonate is markedly more concentrated than mining, with a large majority of global lithium chemical conversion capacity located in a single country. [Confirmed] [Inference] Precise current market share percentages shift as new conversion capacity is commissioned in multiple countries pursuing supply chain diversification; current figures should be sourced from recent lithium market analysis.

### Nickel Supply Concentration

**Mining**: More geographically distributed than lithium or cobalt, with Indonesia having become the dominant global producer in recent years, alongside significant production from the Philippines, Russia, New Caledonia, and Canada. [Confirmed]

**Battery-Grade Refining**: Nickel used in stainless steel (the largest historical demand category) does not require the same purity as battery-grade nickel sulfate; battery-grade refining capacity (particularly for converting nickel pig iron or intermediate products like MHP into battery-grade sulfate) has been heavily concentrated in a small number of countries' investment in Indonesian nickel processing capacity. [Inference] The ownership structure and geographic distribution of Indonesian battery-grade nickel processing investment is an actively evolving and commercially significant detail that should be verified against current sources.

### Cobalt Supply Concentration

**Mining**: The most geographically concentrated of the four at the mining stage — a very large majority of global mined cobalt originates from a single country, the Democratic Republic of Congo, largely as a byproduct of copper mining operations there. [Confirmed]

**Refining**: Cobalt refining (converting mined cobalt hydroxide/concentrate into battery-grade cobalt sulfate) is concentrated in a small number of countries, adding a second concentration layer beyond the mining-stage concentration. [Confirmed]

### Graphite Supply Concentration

**Natural Graphite Mining**: Moderately distributed globally, though with significant production concentration in a small number of countries.

**Processing (Spheroidization and Coating)** and **Synthetic Graphite Production (Graphitization)**: Both processing pathways are heavily concentrated in a small number of countries with established graphite processing and graphitization industrial capacity, representing — similar to the lithium and cobalt patterns — a case where midstream processing concentration exceeds raw material geographic distribution. [Confirmed] [Inference] As with the other three minerals, exact current concentration percentages for graphite processing should be sourced from recent market data given active diversification investment in multiple regions.

### Concentration Comparison Diagram

```mermaid
flowchart TD
    subgraph Mining_Stage_Concentration
        LI_M["Lithium Mining:<br/>Moderate (Australia, Chile, Argentina, China)"]
        NI_M["Nickel Mining:<br/>Lower (Indonesia, Philippines, Russia, others)"]
        CO_M["Cobalt Mining:<br/>Very High (DRC-dominant)"]
        GR_M["Graphite Mining:<br/>Moderate (China and others)"]
    end

    subgraph Processing_Stage_Concentration
        LI_R["Lithium Chemical Conversion:<br/>Very High"]
        NI_R["Battery-Grade Nickel Refining:<br/>High, concentrated investment"]
        CO_R["Cobalt Refining:<br/>Very High"]
        GR_R["Graphite Processing/Graphitization:<br/>Very High"]
    end

    LI_M --> LI_R
    NI_M --> NI_R
    CO_M --> CO_R
    GR_M --> GR_R
```



```
### Key Points

- **Concentration consistently increases moving downstream, across all four minerals**: This pattern — moderate-to-high mining concentration becoming very high processing/refining concentration — holds for lithium, cobalt, and graphite most strongly, and to a somewhat lesser degree for nickel (where mining itself has recently become more concentrated in a single country even as battery-grade refining concentration builds on top of that). [Confirmed]
- **Cobalt is the outlier for combining both mining and byproduct-supply concentration risk simultaneously**: Unlike lithium, nickel, or graphite (which are generally mined as primary target commodities), cobalt's status as a byproduct of copper mining in a geographically concentrated location compounds geographic concentration risk with production inelasticity risk — cobalt output is influenced by copper market economics as much as cobalt-specific demand signals.
- **Diversification investment is underway across all four minerals but at differing stages of maturity**: Government and corporate initiatives to diversify mining and processing capacity outside currently dominant regions have been announced for lithium, nickel, cobalt, and graphite, though the pace and current operational status of these efforts differs by mineral and should not be assumed uniform. [Unverified] Given how quickly new capacity announcements and project statuses change in this space, a comparative assessment of diversification progress by mineral should be checked against current, dated market tracking rather than general characterization.
- **Chemistry choice is the primary lever for near-term concentration risk exposure management**: As with the broader battery tier discussion, a cell manufacturer's choice of cathode chemistry (NMC/NCA versus LFP) directly determines exposure to cobalt and, to varying degrees, nickel concentration risk, making chemistry selection a more immediately actionable risk lever than waiting for upstream supply diversification to materialize.
- **Reserve concentration and production concentration are distinct metrics that can diverge**: A country may hold a large share of known geological reserves without currently representing an equivalent share of active production (or vice versa), meaning current production concentration figures do not necessarily predict long-term future concentration if reserve-holding countries scale up extraction. [Inference] This is a general observation about how concentration metrics can shift over time; specific current reserve-versus-production comparisons for each mineral should be sourced from current geological survey data.

### Concentration Profile Summary

| Mineral | Mining Concentration | Processing/Refining Concentration | Primary Concentration Driver |
|---|---|---|---|
| Lithium | Moderate (multi-country) | Very High | Chemical conversion capacity investment history |
| Nickel | Increasingly concentrated (single-country dominant) | High | Battery-grade sulfate conversion capacity investment |
| Cobalt | Very High (single-country dominant) | Very High | Combination of ore deposit geography and byproduct economics |
| Graphite | Moderate | Very High | Spheroidization/coating and graphitization industrial capacity |

**[Inference]** This summary reflects generally cited industry characterization; given the active pace of new mining and processing project development across all four minerals, current concentration figures for any specific year should be verified against recent geological survey or market intelligence sources before use in a specific analytical or investment context.

### Example: Chemistry-Driven Concentration Exposure Comparison (Illustrative)

1. A cell manufacturer producing an **NMC 811** cathode chemistry battery draws on nickel, cobalt, and manganese sulfates, exposing its supply chain to cobalt's severe mining concentration and nickel's growing single-country refining concentration.
2. A cell manufacturer producing an **LFP** cathode chemistry battery avoids cobalt and nickel exposure entirely, instead depending on iron and phosphate — both more geographically abundant and less geopolitically concentrated inputs — while still depending on lithium (itself moderately concentrated at mining and highly concentrated at refining).
3. Both manufacturers, regardless of cathode chemistry choice, depend on **graphite** (or increasingly, silicon-blended alternatives) for the anode, meaning graphite processing concentration risk is common across chemistry pathways rather than being chemistry-specific like cobalt and nickel exposure.

### Supply Chain Risk Characteristics

- **Compounding risk at the refining/processing tier**: Because processing concentration exceeds mining concentration for all four minerals, disruption risk is disproportionately concentrated at the midstream tier rather than being evenly distributed across the full value chain.
- **Single-country dependency across multiple minerals simultaneously**: Given that processing concentration for several of these minerals centers on an overlapping set of countries, a single country-level disruption (trade policy, export restriction, domestic regulatory change) has the potential to simultaneously affect multiple mineral supply chains rather than being isolated to one material. [Inference] The degree of overlap in processing-country dependency across these specific four minerals is a structurally significant point frequently raised in critical minerals policy discussion, though the precise current overlap should be assessed against up-to-date country-level capacity data.
- **Export policy risk as a distinct concentration-amplifying factor**: Countries with dominant processing positions have in some instances used export licensing, quotas, or outright restrictions on raw or processed critical minerals as policy tools, which interacts with underlying geographic concentration to create an additional, policy-driven layer of supply risk beyond pure physical scarcity. [Unverified] Specific historical or current export restriction actions are legally and politically significant details that should be verified against current, dated reporting rather than referenced generally.

### Conclusion

Lithium, nickel, cobalt, and graphite each exhibit a concentration profile that intensifies moving from mining to processing/refining, with cobalt standing out for combining severe mining concentration with byproduct supply inelasticity, and all four minerals sharing a common vulnerability to processing-stage disruption that exceeds what raw mining geography alone would suggest. Chemistry selection (particularly the NMC/NCA versus LFP choice) remains the most direct lever available to battery manufacturers for managing near-term exposure to cobalt and nickel concentration specifically, while lithium and graphite processing concentration risk persists across chemistry pathways and depends more heavily on longer-term supply chain diversification investment.

**Related Topics**
- Lithium Triangle Brine Extraction vs. Australian Hard-Rock Spodumene Mining Economics
- Indonesian Nickel Processing Investment and Battery-Grade Sulfate Capacity Growth
- Democratic Republic of Congo Cobalt Mining and Responsible Sourcing Due Diligence
- Natural Graphite Spheroidization vs. Synthetic Graphite Graphitization Economics
- Export Restriction Policy Tools in Critical Mineral-Producing Countries
- Reserve-to-Production Ratio Analysis for Battery Mineral Long-Term Supply Planning


```