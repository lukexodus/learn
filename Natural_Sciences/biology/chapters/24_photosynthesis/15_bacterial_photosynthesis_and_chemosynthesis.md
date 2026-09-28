## Bacterial Photosynthesis and Chemosynthesis


### Overview

Bacterial photosynthesis and chemosynthesis represent two distinct energy-acquisition strategies used by prokaryotes that do not rely on the oxygenic, plant-type photosynthesis carried out by cyanobacteria, algae, and plants. Bacterial (anoxygenic) photosynthesis uses light energy but does not produce oxygen as a byproduct, employing a single photosystem and electron donors other than water. Chemosynthesis, by contrast, does not use light at all; instead, it derives energy for carbon fixation from the oxidation of inorganic chemical compounds. Both processes are ecologically critical in environments where oxygenic photosynthesis is absent, limited, or impossible, including anoxic sediments, sulfide-rich hot springs, deep-sea hydrothermal vents, and other extreme habitats, and both are thought to represent evolutionarily ancient metabolic strategies predating the rise of oxygenic photosynthesis.

### Anoxygenic Photosynthesis: General Principles

**Key Points**

- Anoxygenic photosynthetic bacteria use light energy to drive electron transport and ATP synthesis but do not use water as an electron donor, and consequently do not produce oxygen as a byproduct.
- These organisms possess a single type of photosystem (in contrast to the two linked photosystems, PSII and PSI, found in oxygenic phototrophs), and use bacteriochlorophylls rather than chlorophyll a as their primary photosynthetic pigment.
- Bacteriochlorophylls absorb light at longer wavelengths than plant chlorophylls, extending into the near-infrared region, allowing these bacteria to exploit light niches not accessible to oxygenic phototrophs, particularly in stratified aquatic environments where visible light is filtered out by overlying algal or cyanobacterial layers.
- Because water is not used as an electron donor, alternative reduced compounds serve this role, most commonly hydrogen sulfide ($H_2S$), elemental sulfur, hydrogen gas ($H_2$), or various organic compounds, depending on the bacterial group.

### Major Groups of Anoxygenic Phototrophic Bacteria

**Purple Sulfur Bacteria**

- Use $H_2S$ (or other reduced sulfur compounds) as the electron donor, oxidizing it to elemental sulfur, which is often stored as visible intracellular sulfur granules, and further to sulfate in some species.
- Possess a single reaction center classified as a **Type II (quinone-type) reaction center**, structurally and evolutionarily related to Photosystem II of oxygenic phototrophs.
- Typically inhabit anoxic, sulfide-rich aquatic environments such as stratified lakes, hot springs, and marine sediments.
- Example genera: *Chromatium*, *Thiospirillum*.

**Purple Non-Sulfur Bacteria**

- Primarily use organic compounds (e.g., organic acids) as electron donors and carbon sources, functioning as photoheterotrophs, though many can also use low concentrations of sulfide or hydrogen under certain conditions.
- Also possess a Type II reaction center, similar to purple sulfur bacteria.
- Metabolically versatile; many species can switch between photosynthetic and non-photosynthetic (respiratory or fermentative) metabolism depending on light and oxygen availability.
- Example genera: *Rhodospirillum*, *Rhodobacter* — the latter is a widely used model organism in bacterial photosynthesis research.

**Green Sulfur Bacteria**

- Obligate anaerobes that use $H_2S$, elemental sulfur, or hydrogen as electron donors, oxidizing sulfide fully to sulfate in many cases.
- Possess a **Type I (iron-sulfur-type) reaction center**, structurally and evolutionarily related to Photosystem I of oxygenic phototrophs.
- Contain large, specialized light-harvesting structures called **chlorosomes**, ellipsoidal organelle-like bodies attached to the inner cell membrane that contain densely packed bacteriochlorophyll aggregates (typically bacteriochlorophyll c, d, or e), enabling highly efficient light capture even under extremely low-light conditions.
- [Inference] Chlorosomes are often cited as among the most efficient light-harvesting structures known in nature due to their high pigment density and self-assembling aggregate structure, allowing some green sulfur bacteria to survive at remarkably low photon flux, including reports of chemotrophic communities near deep-sea hydrothermal vents relying on geothermal light; the extreme low-light performance figures reported in specific studies should be treated as findings from particular field studies rather than universal constants.
- Example genera: *Chlorobium*.

**Green Non-Sulfur Bacteria (Filamentous Anoxygenic Phototrophs)**

- Also possess chlorosomes but use a Type II reaction center, representing an interesting combination of chlorosome-based light harvesting with a Type II-type photochemistry, distinguishing them from green sulfur bacteria.
- Often filamentous, gliding organisms found in hot springs and microbial mat communities.
- Example genera: *Chloroflexus*.

**Heliobacteria**

- Use bacteriochlorophyll g and possess a Type I reaction center.
- Notable for being the only known anoxygenic phototrophs within the phylum Firmicutes (Gram-positive bacteria), and are often found in soil environments, including flooded rice paddy soils, where some species are also capable of nitrogen fixation.

```mermaid
flowchart TD
    A[Anoxygenic Phototrophic Bacteria] --> B[Purple Sulfur Bacteria - Type II RC]
    A --> C[Purple Non-Sulfur Bacteria - Type II RC]
    A --> D[Green Sulfur Bacteria - Type I RC, Chlorosomes]
    A --> E[Green Non-Sulfur Bacteria - Type II RC, Chlorosomes]
    A --> F[Heliobacteria - Type I RC, Firmicutes]
```

### Reaction Center Types and Evolutionary Relationship to Oxygenic Photosynthesis

- **Type I reaction centers** use iron-sulfur clusters as terminal electron acceptors and are evolutionarily related to Photosystem I of cyanobacteria, algae, and plants.
- **Type II reaction centers** use a quinone-based electron acceptor system and are evolutionarily related to Photosystem II.
- Oxygenic photosynthesis, uniquely evolved in the ancestors of cyanobacteria, is understood to have arisen through the combination of both reaction center types operating in series (the "Z-scheme"), allowing sufficient oxidizing power to be generated to split water and release oxygen, a capability that no single-reaction-center anoxygenic phototroph possesses.
- [Inference] This split between Type I-only and Type II-only lineages among anoxygenic phototrophs, combined with the dual-reaction-center architecture unique to oxygenic phototrophs, forms a key line of evidence in current models of the evolutionary history of photosynthesis, though the precise sequence of horizontal gene transfer events and ancestral state reconstructions remains an active area of research and some debate among evolutionary biologists.

### Carbon Fixation Pathways in Anoxygenic Phototrophs

Anoxygenic phototrophic bacteria use diverse carbon fixation strategies, not limited to the Calvin cycle used by oxygenic phototrophs and many purple bacteria:

- **Calvin-Benson-Bassham (Calvin) cycle**: Used by many purple sulfur and purple non-sulfur bacteria, employing RuBisCO in a manner analogous to plant carbon fixation.
- **Reverse tricarboxylic acid (rTCA) cycle**: Used by green sulfur bacteria, running the standard TCA (Krebs) cycle in reverse to fix CO2 without RuBisCO.
- **3-hydroxypropionate bicycle**: Used by some green non-sulfur bacteria (e.g., *Chloroflexus*), representing a distinct autotrophic carbon fixation strategy.

### Chemosynthesis: General Principles

**Key Points**

- Chemosynthesis is a mode of carbon fixation, performed by certain bacteria and archaea, that derives the energy required for autotrophic carbon fixation from the oxidation of inorganic chemical compounds rather than from light.
- Chemosynthetic organisms are also referred to as **chemolithoautotrophs** (or chemolithotrophs when oxidizing inorganic compounds but not necessarily fixing carbon autotrophically).
- The core logic mirrors photosynthesis: energy is captured (via chemical oxidation instead of light absorption) and used to generate ATP and reducing power (NADH or NADPH), which then drive carbon fixation, most commonly via the Calvin cycle, though alternative pathways also occur.
- Chemosynthesis allows life to persist and thrive in complete absence of sunlight, making it foundational to entire ecosystems in environments such as deep-sea hydrothermal vents, cold seeps, and subsurface aquifers.

### Major Types of Chemosynthetic Metabolism

**Sulfur-oxidizing bacteria**

- Oxidize hydrogen sulfide, elemental sulfur, or thiosulfate to sulfate, releasing energy captured via electron transport chains.
- Ecologically dominant at hydrothermal vents and cold seeps, often forming symbiotic relationships with invertebrates (see below).
- Example genera: *Thiobacillus*, *Beggiatoa*.

**Nitrifying bacteria**

- Oxidize ammonia to nitrite (performed by ammonia-oxidizing bacteria such as *Nitrosomonas*) or nitrite to nitrate (performed by nitrite-oxidizing bacteria such as *Nitrobacter*), collectively constituting the nitrification process central to the nitrogen cycle.
- Play an essential role in soil and aquatic nitrogen cycling, converting reduced nitrogen forms into the more mobile, plant-available nitrate form.

**Hydrogen-oxidizing bacteria**

- Oxidize molecular hydrogen ($H_2$) as an energy source, often found in anaerobic or microaerophilic environments including hydrothermal systems and subsurface habitats.

**Iron-oxidizing bacteria**

- Oxidize ferrous iron ($Fe^{2+}$) to ferric iron ($Fe^{3+}$), found in acidic or circumneutral iron-rich environments including acid mine drainage systems and some hydrothermal vent settings.

$$\text{Example (sulfur oxidation): } H_2S + 2O_2 \rightarrow SO_4^{2-} + 2H^+ + \text{energy}$$

### Deep-Sea Hydrothermal Vent Ecosystems

Chemosynthesis underpins one of the most ecologically distinctive systems on Earth: hydrothermal vent communities, which exist in complete darkness at depths where sunlight cannot penetrate.

- Hydrothermal vents release chemically reduced fluids, rich in hydrogen sulfide, methane, and hydrogen, from geothermally heated seawater circulating through oceanic crust.
- Free-living and symbiotic chemosynthetic bacteria oxidize these reduced compounds, using the released energy to fix inorganic carbon into organic biomass, forming the base of the local food web in the complete absence of photosynthetic primary production.
- **Symbiotic relationships** are a defining ecological feature of these communities: giant tube worms (*Riftia pachyptila*), certain clams, and mussels host chemosynthetic sulfur-oxidizing bacteria within specialized internal tissues (in tube worms, a specialized organ called the **trophosome**), receiving fixed organic carbon from their bacterial symbionts in exchange for providing a stable habitat and delivering the necessary inorganic substrates (sulfide, oxygen, CO2).
- [Inference] These vent ecosystems are frequently cited in astrobiology research as a model for how life might persist on other worlds where surface sunlight is unavailable or blocked, such as beneath the icy crusts of Europa or Enceladus, though this remains a speculative extrapolation based on terrestrial analogy rather than direct evidence of extraterrestrial life.

```mermaid
flowchart LR
    A[Hydrothermal Fluid: H2S, H2, CH4] --> B[Chemosynthetic Bacteria]
    B -->|Oxidize inorganic compounds| C[ATP + NADH]
    C --> D[Calvin Cycle / Carbon Fixation]
    D --> E[Organic Biomass]
    E --> F[Symbiotic Host: e.g., Riftia tube worm]
    F -->|Provides sulfide, O2, CO2| B
```

### Comparative Summary: Oxygenic Photosynthesis vs. Anoxygenic Photosynthesis vs. Chemosynthesis

| Feature | Oxygenic Photosynthesis | Anoxygenic Photosynthesis | Chemosynthesis |
| --- | --- | --- | --- |
| Energy source | Light | Light | Inorganic chemical oxidation |
| Electron donor | Water | H2S, H2, organic compounds | H2S, NH3, Fe2+, H2, etc. |
| Byproduct of electron donor oxidation | Oxygen | Sulfur, sulfate, or none (organic donors) | Sulfate, nitrite/nitrate, Fe3+, etc. |
| Photosystems / reaction centers | Two (PSII + PSI, Type II + Type I) | One (Type I or Type II only) | None |
| Primary pigment | Chlorophyll a | Bacteriochlorophyll | None (not applicable) |
| Typical carbon fixation pathway | Calvin cycle | Calvin cycle, rTCA cycle, 3-hydroxypropionate bicycle | Calvin cycle (most common) |
| Representative organisms | Cyanobacteria, algae, plants | Purple/green sulfur and non-sulfur bacteria, heliobacteria | Sulfur-, nitrogen-, hydrogen-, iron-oxidizing bacteria/archaea |

### Ecological and Evolutionary Significance

- Anoxygenic photosynthesis is generally regarded as evolutionarily older than oxygenic photosynthesis, with oxygenic photosynthesis thought to have arisen later through the evolutionary combination of both reaction center lineages within a single ancestral cyanobacterial lineage.
- The evolution of oxygenic photosynthesis and the subsequent Great Oxidation Event fundamentally transformed Earth's atmosphere and biosphere, but anoxygenic phototrophic and chemosynthetic organisms remain ecologically significant today, particularly in anoxic, sulfide-rich, or aphotic (light-free) environments where oxygenic photosynthesis cannot occur.
- Chemosynthesis-based ecosystems demonstrate that primary production, and therefore complex food webs, are not strictly dependent on solar energy input, a foundational concept in both deep-sea ecology and astrobiology.
- Nitrifying chemosynthetic bacteria play an essential, ongoing role in global biogeochemical nitrogen cycling, directly relevant to soil fertility and agricultural nitrogen management.

### Common Misconceptions

- Anoxygenic photosynthesis is not simply "photosynthesis without oxygen production" as an incidental detail; the absence of oxygen production reflects a fundamentally different, simpler reaction center architecture (single photosystem) incapable of the strong oxidizing power required to split water.
- Chemosynthesis is not a form of photosynthesis; it does not use light at all as an energy source, though both processes share the downstream logic of using captured energy to fix inorganic carbon into organic compounds.
- Not all sulfur bacteria are chemosynthetic; purple and green sulfur bacteria are photosynthetic (using light energy) despite also oxidizing sulfur compounds, whereas organisms such as *Thiobacillus* are chemosynthetic (deriving energy purely from sulfur oxidation without light).

### Related Topics

- Evolutionary history of photosynthesis and the Great Oxidation Event
- Photosystem I and Photosystem II structure and the Z-scheme
- Reverse TCA cycle and alternative carbon fixation pathways
- Nitrogen cycle and biological nitrification/denitrification
- Deep-sea hydrothermal vent ecology and chemosynthetic symbiosis
- Extremophile biology and astrobiology implications
- Chlorosome structure and light-harvesting efficiency
- Microbial mat ecology and stratified lake photosynthetic communities
- Sulfur cycle and biogeochemistry
- Origin of life and early Earth atmospheric chemistry