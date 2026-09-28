## Overview and Evolution of Photosynthesis


### Overview

Photosynthesis is the biological process converting light energy into chemical energy stored in the bonds of organic molecules, using electrons ultimately derived from an external donor (water, in oxygenic photosynthesis) to reduce carbon dioxide into carbohydrates. It underlies nearly all primary productivity on Earth and, through its oxygenic form, fundamentally reshaped the planet's atmosphere and the trajectory of biological evolution. Understanding photosynthesis's history clarifies why its modern biochemical machinery exists in its current, seemingly convoluted, two-photosystem architecture.

### General Equation and Conceptual Framework

The generalized net equation for oxygenic photosynthesis is:

$$6\ CO_2 + 6\ H_2O + \text{light energy} \rightarrow C_6H_{12}O_6 + 6\ O_2$$

This single equation conceals two mechanistically and spatially distinct stages:

- **Light-dependent reactions**: occur in the thylakoid membrane; capture light energy, split water, generate ATP and NADPH, and release $O_2$ as a byproduct
- **Light-independent reactions (Calvin-Benson cycle)**: occur in the stroma; use the ATP and NADPH produced above to fix and reduce $CO_2$ into carbohydrate, requiring no direct light input itself (though several of its enzymes are indirectly light-regulated)

### Oxygenic vs. Anoxygenic Photosynthesis

A critical distinction, often underemphasized in introductory treatments, is that oxygen-releasing photosynthesis is not the only, nor the evolutionarily original, form:

| Feature | Anoxygenic Photosynthesis | Oxygenic Photosynthesis |
| --- | --- | --- |
| Electron donor | $H_2S$, $H_2$, or other reduced inorganic/organic compounds | $H_2O$ |
| Byproduct of electron donor oxidation | Elemental sulfur ($S^0$) or sulfate | $O_2$ |
| Number of photosystems | One | Two (Photosystem I and II, operating in series) |
| Organisms | Purple sulfur/non-sulfur bacteria, green sulfur bacteria | Cyanobacteria, algae, plants |
| Evolutionary timing | Older | Evolved later, building on anoxygenic machinery |

- Anoxygenic phototrophs use a single photosystem and a simpler cyclic or non-cyclic electron flow, generating ATP but typically requiring an easily oxidized electron donor (such as $H_2S$) rather than the thermodynamically demanding splitting of water
- The evolution of oxygenic photosynthesis is generally understood to have arisen from an ancestral fusion or combination of two pre-existing, structurally distinct single-photosystem types (evolutionarily related to what are now Photosystem I and Photosystem II), allowing the combined two-photosystem system to generate sufficient oxidizing power to split water — a far more thermodynamically demanding electron donor than $H_2S$
- **[Inference]** The precise evolutionary sequence and timing of this photosystem fusion event remains an active area of phylogenetic and geobiological research, with some specific mechanistic and chronological details still debated among researchers

### Diagram: Evolutionary Relationship Between Anoxygenic and Oxygenic Photosynthesis (svg_diagram)

```mermaid
flowchart TD
    Ancestral["Ancestral anoxygenic phototrophs<br/>(single photosystem)"]
    Ancestral --> Type1["Type I reaction center lineage<br/>(Fe-S type, ancestor of PSI)"]
    Ancestral --> Type2["Type II reaction center lineage<br/>(pheophytin-quinone type, ancestor of PSII)"]
    Type1 --> Fusion["Fusion/combination event<br/>in ancestral cyanobacteria"]
    Type2 --> Fusion
    Fusion --> Oxygenic["Oxygenic photosynthesis<br/>(PSII + PSI in series)<br/>capable of splitting H2O"]
    Oxygenic --> Cyanobacteria["Cyanobacteria"]
    Cyanobacteria -->|endosymbiosis| Chloroplast["Chloroplasts in algae and plants"]
```

### The Great Oxidation Event

- The evolution of oxygenic photosynthesis in ancestral cyanobacteria is the causal driver of the **Great Oxidation Event**, a well-documented, dramatic rise in atmospheric and oceanic oxygen concentration occurring roughly 2.4-2.0 billion years ago, identifiable in the geological record via banded iron formations and other redox-sensitive sedimentary indicators
- Prior to this event, Earth's atmosphere was essentially anoxic, and the free oxygen initially released by early cyanobacteria was largely consumed by reaction with dissolved ferrous iron and other reduced substrates before atmospheric accumulation became possible
- This represents one of the most significant biologically-driven planetary environmental transformations in Earth's history, fundamentally enabling the later evolution of aerobic respiration and, eventually, complex multicellular life dependent on efficient oxidative metabolism
- **[Inference]** The precise timing, tempo (gradual versus punctuated), and specific geochemical triggers/feedbacks of the Great Oxidation Event remain subjects of ongoing geobiological research and are not fully settled in the literature

### Endosymbiotic Origin of Chloroplasts

- The chloroplasts found in algae and land plants are themselves derived from an ancient **endosymbiotic event**, in which a free-living, oxygenic photosynthetic cyanobacterium was engulfed by (or entered into a stable symbiotic relationship with) a eukaryotic host cell and was subsequently retained as a permanent, heritable organelle
- Evidence supporting this endosymbiotic origin includes: chloroplasts possess their own circular DNA genome (structurally resembling bacterial genomes), their own 70S-type ribosomes (distinct from the 80S cytosolic ribosomes of the eukaryotic host), and are bounded by a double (in some lineages, more complex multi-layered) membrane consistent with an engulfment origin
- This is the foundational premise of the broader **endosymbiotic theory**, which also accounts for the analogous bacterial origin of mitochondria
- Secondary and tertiary endosymbiotic events (in which a eukaryotic alga was itself engulfed by another eukaryotic host) account for the more complex, multi-membraned plastids found in some algal lineages (e.g., certain dinoflagellates, diatoms), though these secondary events are a more specialized topic beyond core introductory coverage

### Photosynthetic Pigments: Functional Diversity

- **Chlorophyll a**: the primary pigment directly involved in the photochemical reaction center charge separation event in both photosystems; essential and universal across oxygenic phototrophs
- **Chlorophyll b** (plants, green algae) and other accessory pigments: absorb light at wavelengths chlorophyll a absorbs less efficiently, then transfer that captured energy to chlorophyll a via resonance energy transfer, broadening the effective absorption spectrum ("antenna effect")
- **Carotenoids**: serve a dual role — broadening light absorption range and providing photoprotection by quenching potentially damaging excited triplet-state chlorophyll and singlet oxygen, preventing photooxidative damage under high-light conditions
- **Phycobilins** (cyanobacteria, red algae): water-soluble accessory pigments organized into phycobilisome antenna complexes, allowing efficient light capture in the green-wavelength-dominated light environments these organisms often occupy (e.g., underwater at depth)

### Global and Ecological Significance

- Photosynthesis (both oxygenic and, to a much lesser total magnitude, anoxygenic) constitutes the primary entry point of energy into virtually all food webs, underpinning nearly all biological productivity on Earth either directly (primary producers) or indirectly (consumers and decomposers)
- Atmospheric $O_2$, sustained by ongoing oxygenic photosynthesis, is a prerequisite for aerobic respiration, the dominant and most energetically efficient metabolic strategy among extant eukaryotes
- The reciprocal relationship between photosynthesis (net $CO_2$ consumption, $O_2$ release) and respiration (net $O_2$ consumption, $CO_2$ release) constitutes the core of the global carbon cycle's biological component, directly relevant to contemporary discussions of atmospheric carbon dynamics

### Worked Example: Distinguishing Photosynthesis Types from a Habitat Description

**Example**

A microbial sample is collected from an anoxic, sulfide-rich hot spring sediment, and the organisms present are found to produce elemental sulfur granules as a metabolic byproduct when illuminated, with no detectable oxygen production.

Interpretation: The elemental sulfur byproduct combined with the complete absence of oxygen production is diagnostic of **anoxygenic photosynthesis**, most consistent with a sulfur bacterium (e.g., a purple or green sulfur bacterium) using $H_2S$ as its electron donor rather than water. This scenario illustrates the key diagnostic distinction between the two photosynthetic modes: the identity of the terminal reduced electron donor and its corresponding oxidized byproduct ($S^0$/sulfate versus $O_2$) directly reflects which photosystem architecture (single versus dual, in series) the organism possesses.

### Conclusion

Photosynthesis exists in an evolutionarily older, simpler anoxygenic form and a later-evolved, more thermodynamically demanding oxygenic form, the latter arising from the combination of two ancestral single-photosystem architectures into the modern two-photosystem series system capable of extracting electrons from water. This evolutionary innovation, occurring in ancestral cyanobacteria, drove the Great Oxidation Event and irreversibly transformed Earth's atmosphere, while the subsequent endosymbiotic capture of oxygenic cyanobacteria gave rise to the chloroplasts of modern algae and plants — collectively establishing photosynthesis as both the primary energy-entry point for the biosphere and one of the most consequential evolutionary innovations in the history of life.

**Related Topics**

- Light-dependent reactions: Photosystem II, Photosystem I, and the Z-scheme
- Calvin-Benson cycle: carbon fixation and reduction
- Endosymbiotic theory and organelle evolution
- Great Oxidation Event and Precambrian geobiology
- Photosynthetic pigment structure and light-harvesting complexes
- C4 and CAM photosynthesis as adaptations to photorespiration
- Cyanobacterial diversity and phycobilisome architecture