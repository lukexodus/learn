## Rare Earth and Critical Material Upstream Dependencies


### Definition and Scope

**Rare earth elements (REEs)** are a group of 17 chemically similar metallic elements — including neodymium, dysprosium, terbium, europium, and others — that, despite the name, are not geologically scarce but are notoriously difficult and environmentally intensive to separate and refine into usable industrial form. **Critical materials** more broadly encompass a wider set of minerals and metals (gallium, germanium, tungsten, tellurium, cobalt, and others) that share a common structural characteristic: they are essential inputs to semiconductor, electronics, and defense manufacturing, yet are geographically concentrated in production or, more importantly, in processing capability, creating a supply chain layer even further upstream than the equipment, materials, gases, and chemicals tier documented elsewhere in this chapter.

This tier represents the deepest and most geologically fundamental layer of the electronics tiered supply chain — the raw geological and refining inputs that ultimately feed into semiconductor materials, magnets for electric motors and hard drives, and numerous specialty alloys used throughout aerospace, defense, and electronics manufacturing.

### Why Processing Concentration Matters More Than Mining Concentration

The critical structural insight distinguishing this tier from ordinary mineral supply chains is that **geological deposits and refining capability are not equally distributed** — a country can mine only a modest share of global rare earth ore while still controlling the overwhelming majority of global processing capacity, creating a chokepoint that has nothing to do with where the raw material was originally extracted. China accounts for roughly 90% of all rare earth elements processing, a figure that rises to 99% for heavy rare earth processing, according to widely cited International Energy Agency estimates, even though China's share of raw mining output, while still substantial, is somewhat lower than its dominance of downstream refining. [Unverified: precise percentage figures vary across sources and continue to shift as diversification efforts progress; treat specific numbers as directionally indicative rather than fixed.]

```mermaid
flowchart TD
    MINE[Rare Earth Mining:<br/>Moderately distributed globally] --> REFINE[Refining/Separation:<br/>Extremely concentrated, ~90%+ single-country]
    REFINE --> MAG[Magnet Manufacturing:<br/>Also highly concentrated]
    REFINE --> SEMI[Semiconductor-Grade Materials:<br/>Gallium, Germanium]
    MAG --> APP1[Electric Motors, Hard Drives, Defense Systems]
    SEMI --> APP2[Compound Semiconductors, Specialty Chips]
    REFINE -.->|Export licensing control point| POLICY[Government Export Control Policy]
```

### The 2025-2026 Escalation of Export Controls

Beginning in April 2025, China's Ministry of Commerce restricted seven rare earth elements and magnets critical for defense, energy and semiconductor production, in response to earlier U.S. trade actions. This was substantially expanded on October 9, 2025, when Beijing tightened export rules covering rare earth elements, magnets, and related processing technologies, introducing licence requirements for foreign companies using Chinese-sourced materials or equipment — a mechanism observers compared to a Chinese version of the U.S. foreign direct product rule, extending Chinese regulatory reach to overseas products derived from Chinese-origin materials even when manufactured outside China. This announcement further added five additional materials — holmium, erbium, thulium, europium, and ytterbium — to the existing restricted list.

Under these expanded rules, foreign companies now need Chinese government approval to export products containing even small amounts of rare earths and must explain their intended use, with the regulations explicitly structured so that applications tied to advanced semiconductor production are reviewed individually, while export permission is not granted at all to defense-related industries.

**Temporary suspension and looming expiration.** A November 2025 diplomatic arrangement paused certain restrictions — covering five specific rare earth elements plus U.S.-specific licensing requirements on gallium and germanium — as a confidence-building measure, but this suspension was surgical rather than comprehensive: China's broader April 2025 restrictions on seven heavy rare earths remained fully intact throughout, as did permanent controls on tungsten, tellurium, bismuth, molybdenum, and indium implemented in 2025, and critically, the underlying blanket prohibition on exporting dual-use items to U.S. military end users or applications was never suspended and remains categorically in force. The paused restrictions are scheduled to expire November 10, 2026 (with some sources citing November 27, 2026), meaning semiconductor fabs and other affected industries have been described as already treating this as a countdown, with the most proactive organizations locking in multi-year supply agreements or investing in non-Chinese sources rather than assuming the pause will simply be extended indefinitely. [Unverified: exact expiration dates differ slightly across sources and the situation remains actively evolving; verify current status against up-to-date sources given the fast-moving nature of this policy area.]

**Entity-specific targeting.** In a further escalation in June 2026, China moved beyond general policy to targeted entity-specific bans, adding specific rare earth mining and processing companies to its export control list, effectively imposing a blanket ban on transferring any Chinese-origin dual-use items to those named entities — illustrating that beyond general country-level licensing, this policy regime can target specific companies attempting to build alternative, non-Chinese supply chains, directly complicating those diversification efforts even as they are underway.

### Structural Impact on Semiconductor and Electronics Supply Chains

**Direct semiconductor materials exposure.** Gallium and germanium — both subject to explicit Chinese export licensing — are critical inputs for certain compound semiconductor applications and specialty chip manufacturing, meaning semiconductor fabs face direct exposure through this specific mineral category, layered on top of the broader concentration risks already documented in the equipment and materials tiers of this chapter.

**Equipment supply chain second-order exposure.** Rare earth export restrictions have been reported to threaten delays for semiconductor equipment manufacturers, including major lithography equipment suppliers, given the presence of rare earth materials in components used throughout advanced manufacturing equipment — illustrating that rare earth dependency reaches beyond the direct materials used in chip fabrication itself into the equipment tier that enables fabrication to occur at all.

**Downstream cost and delay projections.** Industry analysts have warned that if export restrictions remain in force or tighten, companies not diversified away from Chinese sources could face production slowdowns, higher production costs, slowdowns in wafer throughput and possibly product launch delays for devices that rely on affected components — a prediction that frames rare earth dependency not as an abstract geopolitical concern but as a concrete operational risk translating directly into the allocation and lead time dynamics documented elsewhere in this chapter.

### Diversification and Mitigation Efforts

**Domestic and allied-nation processing capacity build-out.** Substantial investment has been directed toward developing rare earth mining and, more critically, processing capacity outside the historically dominant concentration, though this diversification effort faces a structural challenge: even where alternative mining output exists, the refining and separation technology and capacity to convert raw ore into usable industrial material remains far more concentrated and technically difficult to replicate quickly. One documented example illustrates the difficulty directly — a company attempting to build alternative domestic processing capacity found that even as it worked to ramp up its own separation and processing stages, an inability to legally source certain Chinese-origin heavy rare earth feedstock or use Chinese-patented separation technologies created significant operational hurdles to full self-sufficiency, given continued dependency on specific Chinese-controlled inputs and intellectual property even while building parallel capacity.

**Stockpiling and strategic reserves.** Government and industry strategic reserve building has emerged as a near-term buffering strategy, providing inventory runway while longer-term processing diversification matures, mirroring the lifetime/bridge-buy risk mitigation logic documented under obsolescence management, but applied at the level of entire national or industry-wide critical material supply rather than individual component part numbers.

**Recycling and material substitution research.** Increased investment in rare earth recycling (recovering materials from end-of-life products) and in materials science research aimed at reducing or eliminating rare earth content in critical applications represents a longer-horizon mitigation path, though neither approach is expected to materially offset primary supply concentration risk in the near term.

**Multi-year supply agreements.** Similar to the long-term capacity reservation agreements documented under allocation dynamics and geographic concentration, affected industries are increasingly pursuing multi-year, often prepaid or co-investment supply agreements with emerging non-Chinese processing capacity, trading near-term cost premium for longer-term supply assurance and reduced exposure to single-country policy risk.

### Interaction with Broader Tiered Supply Chain Risk

Rare earth and critical material dependency compounds virtually every other risk category documented in this chapter: it sits upstream of the equipment tier (lithography and other fab tools depend on rare-earth-containing components), the materials tier (specialty alloys and magnetic materials), and even reaches into aerospace and defense tiered structures given the shared dependency on many of the same critical materials for defense systems, meaning this tier functions as a common, deeply buried risk factor connecting multiple, seemingly unrelated supply chain domains simultaneously — a structural pattern consistent with how DMSMS and allocation risk elsewhere in this chapter has been shown to originate from sub-tier layers far removed from an OEM's direct commercial visibility.

### Common Design Errors in Managing Critical Material Dependency

- Treating rare earth and critical material exposure as a purely geopolitical or policy-watch issue disconnected from concrete program risk management, rather than integrating it into supply chain risk assessment alongside conventional allocation and obsolescence monitoring
- Assuming a temporary policy suspension represents a permanent resolution, rather than planning for its stated or anticipated expiration as an active program risk milestone
- Underestimating the technical difficulty of processing and refining diversification relative to mining diversification, given how much more concentrated and difficult-to-replicate separation and processing capability is compared to raw ore extraction
- Failing to trace critical material dependency through indirect channels, such as equipment components, rather than only monitoring direct material inputs to a given product's bill of materials
- Neglecting to build strategic reserve or multi-year supply agreement positions proactively, leaving the organization dependent entirely on spot-market access during an active restriction period

**Related Topics:**

- Export Control Regimes Affecting Semiconductor Equipment and Materials
- Equipment, Materials, Gases, and Chemicals Tiers
- Geographic Concentration and Advanced Node Dependence
- Obsolescence Management and Diminishing Manufacturing Sources
- Strategic Stockpiling and National Critical Material Reserve Policy