## CAM Photosynthesis


### Learning Roadmap and Prerequisites

Crassulacean acid metabolism (CAM) is a carbon-concentrating mechanism that separates carbon capture from carbon fixation in time rather than in space. It builds on the ideas below, which are refreshed before they are used.

| Prerequisite | Concise refresher | Why it is needed first |
| --- | --- | --- |
| Calvin–Benson cycle | A stromal pathway in which RuBisCO attaches CO₂ to ribulose-1,5-bisphosphate (RuBP), giving 3-phosphoglycerate (3-PGA), which is reduced using ATP and NADPH. Fixing one CO₂ costs 3 ATP and 2 NADPH. | CAM does not replace this cycle. It supplies CO₂ to it. |
| RuBisCO oxygenase activity | RuBisCO also reacts with O₂, causing photorespiration. The oxygenation fraction falls as the CO₂/O₂ ratio at the active site rises. | CAM raises internal CO₂ in the light and so suppresses oxygenation. |
| PEP carboxylase (PEPC) | An enzyme that adds bicarbonate (HCO₃⁻) to phosphoenolpyruvate (PEP, 3C) to give oxaloacetate (OAA, 4C). It has no oxygenase activity and a high affinity for HCO₃⁻. | PEPC performs the night-time capture step. |
| Stomata and transpiration | Leaves exchange CO₂ and water vapor through stomatal pores. Air is usually cooler and more humid at night, so water loss per unit of CO₂ taken in is lower. | Night-time stomatal opening is the main water-saving feature of CAM. |
| Vacuoles and acid storage | The central vacuole is a large membrane-bound compartment that can accumulate organic acids and water. Acid accumulation lowers vacuolar pH. | CAM stores malic acid in the vacuole overnight. |
| Circadian rhythms | Organisms keep an internal oscillator with a period of about 24 hours that regulates gene expression and enzyme activity. | CAM enzyme activity and stomatal behavior are partly under circadian control. |
| Carboxylation versus decarboxylation | Carboxylation adds CO₂ to an organic acceptor. Decarboxylation removes CO₂ from an organic acid. | CAM runs both reactions in the same cell, at different times. |
| Starch and glycolysis | Starch is a glucose storage polymer. Glycolysis converts glucose-derived sugars to PEP and pyruvate. | Stored carbohydrate supplies the PEP that is carboxylated at night. |

We need these first because CAM is built from the same enzymes as C₄ photosynthesis and the C₃ cycle. What changes is when each enzyme operates, so understanding the enzymes comes before understanding the schedule.

### Concrete Starting Point: A Store That Stocks at Night and Sells by Day

| Analogy | Biological counterpart |
| --- | --- |
| Delivery trucks arrive when the roads are cool and empty, at night | Stomata open at night, when water loss is low |
| Goods are stored in a warehouse | CO₂ is stored as malic acid in the vacuole |
| The warehouse fills up by morning | Vacuolar acidity rises overnight |
| Shop doors are locked during the hot day to avoid losing stock | Stomata close during the day, reducing water loss |
| Goods are released from the warehouse to the shop floor in a sealed room | Malate is decarboxylated, raising internal CO₂ around RuBisCO |
| The shop makes finished products from the released goods | The Calvin–Benson cycle fixes the released CO₂ into sugars |
| Raw materials for the next night's deliveries are set aside | Starch or sugars are stored to supply PEP the next night |

**Principle extracted:** CAM plants collect CO₂ at night and store it chemically as a 4-carbon acid. In the day, with stomata closed, the acid releases CO₂ inside the leaf at a high concentration. This suppresses oxygenation and saves large amounts of water, at the cost of limited storage capacity and a slower overall growth rate.

### Definition and Overview

**Crassulacean acid metabolism (CAM)** is a photosynthetic pathway in which CO₂ is taken up mainly at night, fixed by PEP carboxylase into oxaloacetate, converted to malate, and stored in the vacuole as malic acid. During the day, malate is exported from the vacuole and decarboxylated, and the released CO₂ is fixed by RuBisCO in the Calvin–Benson cycle while the stomata are largely closed.

The name comes from the family Crassulaceae (stonecrops, such as *Kalanchoë* and *Sedum*), in which the nocturnal acidification of leaves was first noted. It was observed in plants such as *Bryophyllum* in the early 19th century, and the biochemical basis was worked out in the 20th century.

| Feature | Description |
| --- | --- |
| Core idea | **Temporal** separation of CO₂ capture (night) from Calvin–Benson cycle fixation (day) within the same cell |
| Initial carboxylase | PEPC, using HCO₃⁻ |
| Storage molecule | Malic acid, in the vacuole (some species store citric or isocitric acid) |
| Stomatal behavior | Open mainly at night, closed for most of the day |
| Typical water-use efficiency | Very high; often reported as several-fold higher than C₃ plants (values vary by species and conditions) |
| Typical internal CO₂ in the day | Raised substantially, with reported values of several thousand µmol/mol or more inside the leaf in some species |
| Representative plants | Pineapple (*Ananas comosus*), agave, many cacti, *Kalanchoë*, *Sedum*, orchids (many epiphytic species), *Aloe*, *Opuntia* |
| Share of species | Estimated at roughly 6–7% of vascular plant species (estimates vary), concentrated in arid, semi-arid, and epiphytic habitats |

```mermaid
flowchart LR
    subgraph NIGHT["Night: stomata open"]
        CO2N["CO2 enters leaf"] -->|"carbonic anhydrase"| HCO3["HCO3-"]
        HCO3 --> PEPC["PEPC"]
        PEP["PEP (from starch breakdown)"] --> PEPC
        PEPC --> OAA["OAA (4C)"]
        OAA -->|"malate dehydrogenase, NADH"| MAL["Malate"]
        MAL -->|"transport"| VAC["Malic acid stored in vacuole"]
    end
    subgraph DAY["Day: stomata mostly closed"]
        VAC2["Malic acid leaves vacuole"] --> DEC["Decarboxylation"]
        DEC --> CO2D["CO2 released (high concentration)"]
        DEC --> PYR["Pyruvate (3C)"]
        CO2D --> CBC["RuBisCO + Calvin-Benson cycle"]
        CBC --> STARCH["Sugars and starch stored"]
        PYR --> STARCH
    end
    VAC -.->|"dawn"| VAC2
    STARCH -.->|"dusk"| PEP
```

**Key Points**

- CAM uses the same enzymes as C₄ photosynthesis (PEPC, malate dehydrogenase, malic enzyme or PEPCK, PPDK), but runs them in a single cell on a day-night schedule.
- Net carbon gain still happens only through RuBisCO and the Calvin–Benson cycle. Malate is a temporary store, not an end product.
- The mechanism is a trade of growth rate for water savings.

### Historical Background

| Observation or experiment | Finding |
| --- | --- |
| Early 1800s reports (de Saussure, Heyne) | Leaves of certain succulents tasted sour in the morning and became less acidic through the day |
| Observations of CO₂ uptake in the dark | Succulents were later shown to take up CO₂ at night |
| Mid-20th century biochemistry (Ranson, Thomas, and others) | Showed that nocturnal acid accumulation was largely malic acid and linked it to dark CO₂ fixation |
| Osmond and colleagues (1970s) | Described the four phases of CAM gas exchange and the role of PEPC |
| Discovery of C₄ photosynthesis (1960s) | Revealed a similar enzyme set used in space rather than time |
| Studies of facultative CAM (for example *Mesembryanthemum crystallinum*) | Showed that some plants can switch from C₃ to CAM in response to stress |

### The Four Phases of CAM

CAM gas exchange follows a daily pattern commonly divided into four phases (after Osmond, 1978).

| Phase | Time | Stomata | Main events |
| --- | --- | --- | --- |
| **Phase I** | Night | Open | PEPC fixes CO₂ (as HCO₃⁻) into OAA, reduced to malate and stored in the vacuole; starch or sugar is broken down to supply PEP |
| **Phase II** | Early morning (dawn) | Open briefly | Both PEPC and RuBisCO may fix CO₂; PEPC activity declines as malate rises and PEPC is dephosphorylated |
| **Phase III** | Daytime | Closed | Malate leaves the vacuole and is decarboxylated; CO₂ concentration around RuBisCO rises, and the Calvin–Benson cycle fixes it; sugars and starch are made |
| **Phase IV** | Late afternoon | Open again (as malate supply is depleted) | CO₂ taken up directly through open stomata is fixed by RuBisCO; PEPC begins to reactivate toward dusk |

```mermaid
flowchart LR
    P1["Phase I (night): PEPC fixation, malate stored"] --> P2["Phase II (dawn): PEPC to RuBisCO transition"]
    P2 --> P3["Phase III (day): malate decarboxylation, stomata closed"]
    P3 --> P4["Phase IV (late day): direct RuBisCO fixation, stomata open"]
    P4 --> P1
```

**Output (illustrative values constructed for teaching, not experimental data):**

| Time of day | Stomatal conductance (relative) | Net CO₂ exchange (µmol m⁻² s⁻¹) | Leaf titratable acidity (relative) | Interpretation |
| --- | --- | --- | --- | --- |
| 02:00 | High | +6 (uptake) | Rising | Phase I, PEPC fixation |
| 07:00 | Moderate | +4 | Peak | Phase II transition |
| 12:00 | Very low | ~0 | Falling | Phase III, internal CO₂ supply |
| 17:00 | Rising | +3 | Low | Phase IV, direct RuBisCO fixation |
| 21:00 | High | +5 | Rising | Return to Phase I |

### Leaf Anatomy and Cell Biology

CAM is usually found in succulent tissues, although succulence is not strictly required for CAM.

| Feature | Description |
| --- | --- |
| Large vacuoles | Large cells with large vacuoles provide space for acid storage; storage capacity limits nocturnal carbon gain |
| Succulence | Thick leaves or stems with high water content; typical, but some CAM plants (for example some epiphytic orchids and *Tillandsia*) are not strongly succulent |
| Low intercellular air space | Dense tissue with small air spaces and low conductance helps retain CO₂ inside the leaf in the day |
| Thick cuticle | Reduces water loss when stomata are closed |
| Single-cell operation | Unlike C₄, no Kranz anatomy is needed. All steps occur in the same photosynthetic cell |
| Mitochondria and chloroplasts | In many species, decarboxylation in the day may occur in the cytosol (PEPCK), mitochondria (NAD-ME), or both; the Calvin–Benson cycle runs in chloroplasts |

#### Vacuolar storage capacity

The amount of acid accumulated overnight depends on vacuole size and the pH tolerance of the cell. In many CAM species, nocturnal increases in titratable acidity of the order of 100–300 mmol H⁺ per kg fresh weight have been reported, although values differ widely among species.

**Worked Example 1: Carbon stored as malate**

Malic acid ($C_4H_6O_5$) is diprotic. Suppose a leaf accumulates 200 mmol H⁺ per kg fresh weight overnight (illustrative value).

$$\text{Malate stored} = \frac{200\ \text{mmol H}^+}{2\ \text{H}^+\ \text{per malate}} = 100\ \text{mmol malate per kg}$$

Each malate holds one carbon that was fixed from CO₂ by PEPC, so the CO₂ stored is also 100 mmol per kg fresh weight. The amount available to the Calvin–Benson cycle in the day is therefore limited by the acid accumulated, which is one reason CAM plants grow slowly compared with many C₃ and C₄ species.

### Biochemistry: Night and Day

#### Night (Phase I)

1. **Starch or sugar breakdown (glycolysis):** Stored carbohydrate is converted to PEP, which supplies both the carbon acceptor and (via glycolysis) some energy. In starch-storing species, starch is degraded in the chloroplast and triose phosphate or hexose phosphates are exported; in other species, soluble sugars (such as hexoses in pineapple) are stored in the vacuole.
2. **CO₂ uptake:** Stomata open. CO₂ diffuses in and is converted to HCO₃⁻ by carbonic anhydrase in the cytosol.
3. **Carboxylation:** PEPC adds HCO₃⁻ to PEP:

$$PEP + HCO_3^- \xrightarrow{PEPC} OAA + P_i$$

4. **Reduction:** Cytosolic NAD-malate dehydrogenase reduces OAA to malate:

$$OAA + NADH + H^+ \longrightarrow malate + NAD^+$$

5. **Storage:** Malate is transported into the vacuole, and malic acid accumulates. Entry is driven by a vacuolar proton pump (V-ATPase and V-PPase) and by channel-type malate transporters (such as members of the aluminum-activated malate transporter family, ALMT). The vacuole becomes more acidic as malic acid accumulates.

The net reaction of dark carboxylation is:

$$\text{Starch (hexose unit)} + 2\,CO_2 \longrightarrow 2\,\text{malic acid}$$

(Roughly, one hexose gives two PEP and so two malate, using the carbon of the hexose as the acceptor for two CO₂.)

#### Day (Phase III)

1. **Malate release:** Malate leaves the vacuole (driven in part by the electrochemical gradient and by changes in vacuolar membrane transport).
2. **Decarboxylation:** Depending on the species, one of the following enzymes releases CO₂.

| Decarboxylation type | Enzyme | Location | Reaction | Typical species |
| --- | --- | --- | --- | --- |
| **Malic enzyme type** | NADP-malic enzyme (NADP-ME) and/or NAD-malic enzyme (NAD-ME) | Cytosol (NADP-ME) or mitochondria (NAD-ME) | Malate + NAD(P)⁺ → pyruvate + CO₂ + NAD(P)H + H⁺ | *Kalanchoë*, *Sedum*, many Crassulaceae and cacti (malic enzyme type) |
| **PEPCK type** | PEP carboxykinase | Cytosol | OAA + ATP → PEP + CO₂ + ADP | Pineapple, some *Agave*, *Hoya* and others |

3. **Refixation by RuBisCO:** CO₂ is fixed in the Calvin–Benson cycle in chloroplasts, with stomata closed so that CO₂ concentration in the leaf rises.
4. **Regeneration of carbohydrate:** The 3-carbon product (pyruvate or PEP) is converted back to storage carbohydrate by gluconeogenesis. In the malic enzyme type, pyruvate is converted to PEP by pyruvate, phosphate dikinase (PPDK) in the chloroplast and then to triose phosphate and hexose by reverse glycolysis steps.

```mermaid
flowchart TD
    MALV["Malic acid in vacuole"] --> MALC["Malate in cytosol"]
    MALC --> T{"Decarboxylation route"}
    T -->|"Malic enzyme type"| ME["NADP-ME or NAD-ME: malate to pyruvate + CO2"]
    T -->|"PEPCK type"| MDH["Malate to OAA, then PEPCK: OAA + ATP to PEP + CO2"]
    ME --> PYR["Pyruvate"]
    PYR -->|"PPDK uses ATP"| PEP2["PEP"]
    MDH --> PEP2
    ME --> CO2["CO2"]
    MDH --> CO2
    CO2 --> RUB["RuBisCO fixation"]
    PEP2 --> GNG["Gluconeogenesis to starch or sugar"]
```

**Key Points**

- Both pathways recover the 3-carbon skeleton (pyruvate or PEP) and convert it back to carbohydrate, so the carbon acceptor for the next night is regenerated.
- The decarboxylation route affects how ATP and reducing power are balanced between day and night.

### Regulation

CAM must be coordinated so that PEPC and RuBisCO do not both carboxylate at full rate at the same time, and so that decarboxylation does not run while malate is still being stored (a futile cycle).

| Mechanism | Target | Effect |
| --- | --- | --- |
| **PEPC phosphorylation by PEPC kinase (PPCK)** | PEPC | Phosphorylation of a conserved serine near the N-terminus at night increases PEPC activity and reduces malate inhibition. PPCK gene transcription is controlled by the circadian clock, so PEPC is "switched on" at night |
| **PEPC dephosphorylation** | PEPC | In the day, PEPC is dephosphorylated and is highly sensitive to malate inhibition, so it is effectively off when malate is high |
| **Malate feedback** | PEPC | Cytosolic malate inhibits dephosphorylated PEPC, preventing the day-time futile cycle |
| **Circadian oscillator** | PPCK expression, stomatal rhythms, and other CAM genes | Gene expression for key enzymes and transporters shows daily oscillations, and in some CAM plants CO₂ uptake continues to oscillate for days in constant conditions and darkness or constant light |
| **Light and thioredoxin** | Calvin–Benson enzymes, PPDK, NADP-MDH | Light-regulated activation as in C₃ and C₄ plants |
| **PPDK regulatory protein** | PPDK | Activates in light and inactivates in the dark, as in C₄ plants |
| **Vacuolar transport regulation** | Malate transporters and V-ATPase | Controls the rate of storage at night and release in the day |
| **Stomatal regulation** | Guard cells | Stomata respond to internal CO₂ (high CO₂ in the day promotes closure, low CO₂ at night promotes opening), in addition to light, humidity, and the circadian clock. The details of CAM guard cell signaling are under active study |

### Energetics

#### Worked Example 2: ATP and NADPH cost of CAM

The Calvin–Benson cycle costs 3 ATP and 2 NADPH per CO₂ fixed. In CAM, additional energy is needed for storage and regeneration.

| Cost item | Approximate ATP equivalents per CO₂ | Notes |
| --- | --- | --- |
| Calvin–Benson cycle | 3 ATP + 2 NADPH | Same as in C₃ |
| Vacuolar malate storage (proton pumping) | About 1 ATP (varies) | V-ATPase pumps protons used to import malate and acidify the vacuole [Inference: the exact number depends on transport stoichiometry and is not established as a single value] |
| PEP regeneration (malic enzyme route, PPDK) | Up to 2 ATP equivalents | Same logic as the C₄ NADP-ME pump |
| PEP regeneration (PEPCK route) | About 1 ATP | PEPCK uses 1 ATP; PEP is made directly |
| Reverse glycolysis (gluconeogenesis) and glycolysis | Offsetting; net depends on pathway | Starch is broken down at night (yielding ATP) and rebuilt in the day (using ATP) |

A commonly cited approximation is that CAM costs several additional ATP per CO₂ fixed relative to C₃ (often cited as about 2–6 extra ATP equivalents, depending on the route and assumptions). The exact figure is debated, and published estimates differ.

**Worked Example 3: ATP/NADPH ratio**

Using a hypothetical additional cost of 2 ATP per CO₂ (the low end of the range) and assuming that light reactions supply the ATP that is used for decarboxylation steps:

$$\text{ATP per CO}_2 = 3 + 2 = 5$$



$$\text{NADPH per CO}_2 = 2$$



$$\frac{ATP}{NADPH} = \frac{5}{2} = 2.5$$

This is the same ratio as for the C₄ NADP-ME example, and it is higher than the roughly 1.29 ATP per NADPH provided by linear electron flow with a c₁₄ ATP synthase. [Inference] CAM plants are therefore expected to depend on extra cyclic electron flow or other ATP-generating routes in the day, but the extent differs among species and has not been quantified for all CAM types.

Because the day-time CO₂ source is internal, light energy during the day is used for the Calvin–Benson cycle and for regeneration of PEP, while the night-time ATP and reducing power for PEPC fixation and malate reduction comes from starch breakdown and respiration.

#### Water-use efficiency

Water-use efficiency (WUE) is the amount of carbon gained per unit of water transpired.

$$WUE = \frac{A}{E}$$

where $A$ is the net CO₂ assimilation rate and $E$ is the transpiration rate.

**Worked Example 4: Comparing WUE (illustrative)**

| Plant type | Water lost per CO₂ gained (mol H₂O per mol CO₂, illustrative) | Relative WUE |
| --- | --- | --- |
| C₃ | 500–1000 | 1 (reference) |
| C₄ | 250–350 | About 2–3 times C₃ |
| CAM | 50–100 | Often several times higher than C₃ (reported as up to about 5–10 times in some comparisons) |

These ranges are broad approximations for teaching. Actual values depend on species, temperature, humidity, and measurement method. The principle is that at night the leaf-to-air vapor pressure difference is much smaller, so a stomatal opening of the same size loses less water per CO₂ taken up.

### Carbon Isotope Signature

PEPC discriminates against ¹³C much less than RuBisCO does. CAM plants that fix most CO₂ at night via PEPC have $\delta^{13}C$ values close to C₄ plants. Plants that use both PEPC and direct RuBisCO fixation have intermediate values.

| Plant type | Typical $\delta^{13}C$ (‰) |
| --- | --- |
| C₃ plants | About −24 to −34 |
| C₄ plants | About −10 to −16 |
| Strong CAM (mostly nocturnal fixation) | About −10 to −20 |
| Weak or facultative CAM | Intermediate, shifts toward C₃-like values when direct RuBisCO fixation dominates |

Because the ranges for CAM and C₄ overlap, $\delta^{13}C$ alone cannot always distinguish them. Titratable acidity, diel CO₂ exchange, and enzyme assays are used to confirm CAM.

**Worked Example 5: Estimating the CAM fraction from δ¹³C (two-end-member mixing)**

Assume end-member values of −28‰ (pure C₃-type direct RuBisCO fixation) and −12‰ (pure dark PEPC fixation) for a species, and a measured leaf value of −18‰ (illustrative numbers).

$$f_{\text{dark}} = \frac{\delta_{sample} - \delta_{C3}}{\delta_{CAM} - \delta_{C3}} = \frac{-18 - (-28)}{-12 - (-28)} = \frac{10}{16} \approx 0.63$$

About 63% of the carbon would come from nocturnal PEPC fixation under these assumptions. This is a rough estimate. Real end-members vary by species and environment, and the model ignores day-time recycling of respiratory CO₂ and other complications.

### Variants and Flexibility of CAM

CAM is a spectrum rather than a single fixed mode.

| Variant | Description | Examples |
| --- | --- | --- |
| **Obligate (constitutive) CAM** | CAM operates throughout development regardless of environment | Many cacti, agaves, pineapple |
| **Facultative (inducible) CAM** | Plant is C₃ under well-watered conditions and induces CAM under drought or salinity stress | *Mesembryanthemum crystallinum* (common ice plant), some *Clusia* species, *Talinum triangulare* |
| **CAM cycling** | Stomata stay closed at night; respiratory CO₂ is re-fixed and stored as malate, then re-released in the day. No net nocturnal CO₂ uptake | Some *Sedum* and others under drought |
| **CAM idling** | Stomata remain closed day and night under severe drought; respiratory CO₂ is recycled with malate cycling, which helps survive extended drought and maintains the photosynthetic machinery | Many cacti and succulents in drought |
| **Weak CAM** | Small contribution of nocturnal fixation to total carbon gain | Many species with low-level CAM activity |
| **Aquatic CAM** | Submerged plants fix CO₂ at night when daytime CO₂ is depleted in water | *Isoetes* (quillworts), some *Vallisneria*, *Crassula aquatica* |
| **C₃–CAM intermediates** | Species with traits between C₃ and CAM | Some *Clusia*, *Yucca*, *Calandrinia* |

#### Aquatic CAM

In water, CO₂ diffuses slowly and dissolved CO₂ is often depleted in the day by photosynthesis in plant-dense water and replenished at night by respiration. Aquatic CAM plants capture CO₂ at night when it is more available. This is a carbon-acquisition rather than a water-saving function.

### Ecology and Physiology

| Advantage | Explanation |
| --- | --- |
| High water-use efficiency | Night-time gas exchange lowers transpiration per unit carbon |
| Tolerance of drought | Stomata can stay closed for long periods while CAM idling maintains the system |
| Reduced photorespiration | High internal CO₂ in the day suppresses RuBisCO oxygenation |
| Tolerance of heat and high light | Internal CO₂ supply persists when stomata are closed; the acid pool also helps absorb excess light energy [Inference] |
| Occupation of extreme habitats | Epiphytes, rock outcrops, deserts, salt marshes, and nutrient-poor soils |
| Carbon recycling | Respiratory CO₂ can be recaptured at night, so carbon loss is minimized |

| Disadvantage | Explanation |
| --- | --- |
| Slow growth | Carbon gain is limited by vacuolar storage capacity and the energy cost |
| High energy cost | Extra ATP for transport and PEP regeneration |
| Limited storage | Vacuole size caps nocturnal carbon gain |
| Low competitive ability in resource-rich environments | C₃ and C₄ plants usually outgrow CAM plants when water is abundant |
| Cold sensitivity in some species | Many CAM plants are limited by frost |

#### Habitats and distribution

CAM is found in deserts (cacti, agaves), tropical epiphytes (orchids, bromeliads), seasonally dry tropical forests, rocky outcrops, coastal and salt-marsh habitats, and some freshwater systems. It occurs in more than 30 plant families (commonly cited as around 35–40, with the number rising as new species are tested), including Cactaceae, Crassulaceae, Agavaceae/Asparagaceae, Bromeliaceae, Orchidaceae, Aizoaceae, and Euphorbiaceae.

### Evolution of CAM

| Observation | Interpretation |
| --- | --- |
| CAM has evolved independently many times | Commonly cited as dozens of separate origins across many plant families, with the exact count depending on how the trait is defined |
| Found in lycophytes, ferns, gymnosperms, monocots, and eudicots | Shows that CAM is not tied to one lineage |
| Phylogenetic studies suggest transitions between C₃ and CAM in both directions | CAM can be lost as well as gained |
| Facultative and weak CAM species are common | Support a gradual route, with intermediate states acting as stepping stones |
| Proposed timing | Molecular dating in several lineages (for example Agavoideae and Cactaceae) places CAM origins in periods of declining atmospheric CO₂ and increasing aridity, notably in the last 30 million years or so [Unverified: dates differ among lineages and studies] |
| Genetic basis | Many CAM genes are the same as those in C₃ plants, but with altered expression patterns and timing, rather than novel genes |

#### Proposed route

The following model is widely discussed, but details vary among lineages:

1. **Succulence and large vacuoles** that provide water and acid storage space.
2. **CAM cycling and nocturnal respiratory CO₂ recapture,** which provide initial benefits during drought.
3. **Weak CAM** with modest nocturnal CO₂ uptake.
4. **Strong CAM** with rewiring of circadian control of PPCK, stomatal timing, and transporters.
5. **Optimization** of vacuolar transport, storage capacity, and decarboxylation efficiency.

```mermaid
flowchart LR
    A["C3 ancestor"] --> B["Succulence, larger vacuoles"]
    B --> C["CAM cycling: respiratory CO2 recaptured"]
    C --> D["Weak CAM: some nocturnal uptake"]
    D --> E["Strong CAM: clock-controlled PEPC, nocturnal stomata"]
    E --> F["Optimized storage and decarboxylation"]
    E -.->|"loss in some lineages"| A
```

### Comparison with C₃ and C₄ Photosynthesis

| Feature | C₃ | C₄ | CAM |
| --- | --- | --- | --- |
| First stable product | 3-PGA (3C) | OAA (4C) | OAA (4C, at night) |
| Initial carboxylase | RuBisCO | PEPC | PEPC (night), RuBisCO (day) |
| Separation of capture and Calvin cycle | None | **Space** (mesophyll and bundle sheath) | **Time** (night and day, same cell) |
| Special anatomy | None | Kranz (most species) | Succulence, large vacuoles (typical) |
| Stomatal opening | Day | Day | Night (mainly) |
| Photorespiration | Significant | Strongly reduced | Strongly reduced |
| Water-use efficiency | Low | Intermediate | High |
| Growth rate | Moderate to high | High (warm conditions) | Typically low |
| Extra ATP cost per CO₂ | 0 | About 2 | About 2–6 (varies, debated) |
| $\delta^{13}C$ | −24 to −34‰ | −10 to −16‰ | −10 to −20‰ (or intermediate) |
| Typical habitat | Temperate, moist | Warm, sunny | Arid, epiphytic, saline |

### Experimental Methods

| Method | Principle |
| --- | --- |
| Diel gas exchange (IRGA) | Continuous measurement of net CO₂ and water vapor exchange over 24 h shows the four phases |
| Titratable acidity | Extract leaf tissue at dawn and dusk and titrate to a neutral endpoint; a large dawn–dusk difference indicates nocturnal acid accumulation |
| Malate assays | Enzymatic measurement of malate content at different times of day |
| $\delta^{13}C$ analysis | Isotope ratio mass spectrometry separates C₃-like from CAM-like carbon sources |
| Enzyme assays | PEPC activity and its malate sensitivity (day versus night forms); PPCK activity |
| ¹⁴CO₂ or ¹³CO₂ labeling | Traces nocturnal fixation into malate and its subsequent flow into sugars in the day |
| Transcriptomics and proteomics | Show diel expression of CAM genes (PEPC, PPCK, transporters, circadian clock genes) |
| Free-running (constant conditions) experiments | Maintaining constant light or darkness shows endogenous circadian rhythms in CO₂ uptake |
| Intact-vacuole and tonoplast transport studies | Assess malate transport mechanisms |
| Genetic tools | Gene silencing or editing in model CAM species (for example *Kalanchoë fedtschenkoi*) tests gene function |

**Example (titratable acidity measurement):**

Leaf discs are harvested at the end of the night and the end of the day, ground in water, boiled briefly, and titrated with NaOH to pH 7.

| Time of harvest | NaOH consumed (illustrative µmol H⁺ per g fresh weight) | Interpretation |
| --- | --- | --- |
| End of day | 20 | Acid pool largely depleted |
| End of night | 220 | Large nocturnal accumulation of malic acid |
| **Difference (ΔH⁺)** | **200** | Corresponds to about 100 µmol malate per g fresh weight (diprotic acid) |

### Biotechnological and Agricultural Relevance

| Topic | Details |
| --- | --- |
| CAM crops | Pineapple, agave (tequila, sisal, and bioenergy interest), prickly pear (*Opuntia*) for fruit and fodder, dragon fruit (*Hylocereus*, *Selenicereus*) |
| Bioenergy | Agave and *Opuntia* are studied as low-water bioenergy feedstocks on marginal land |
| Drought-resilient crops | CAM is considered a candidate for engineering water-saving traits into C₃ crops |
| Engineering challenges | CAM involves many genes, anatomical features, circadian regulation, and transport steps; a full CAM cycle has not been established in a C₃ crop [Unverified: status of ongoing projects may have changed] |
| Alternative targets | Engineering of nocturnal stomatal opening or partial CAM-like modules is being explored, as is conferring facultative CAM |
| Genomic resources | Genomes of pineapple, *Kalanchoë fedtschenkoi*, agave, and others have been used to find CAM-related genes and regulatory patterns |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "CAM plants do not use the Calvin–Benson cycle." | They do. RuBisCO and the Calvin–Benson cycle make the sugar. CAM supplies CO₂ to it. |
| "CAM plants photosynthesize only at night." | The light reactions and the Calvin–Benson cycle run only in the light. Only the CO₂ capture by PEPC happens mainly at night. |
| "CAM and C₄ are the same pathway." | They share enzymes, but C₄ separates steps in space and CAM in time. |
| "Malate is the end product of CAM." | Malate is a temporary store that is decarboxylated in the day. |
| "All succulents are CAM plants." | Many succulents are CAM, but not all. Some succulents are C₃, and some CAM plants are not very succulent. |
| "CAM plants never open stomata in the day." | Stomata may open briefly at dawn (Phase II) and in late afternoon (Phase IV). Some species show considerable daytime opening. |
| "CAM is always more efficient." | It is more water-efficient, but its growth rate is usually lower and its energy cost is higher. |
| "PEPC fixes CO₂ directly." | PEPC fixes bicarbonate. Carbonic anhydrase supplies it. |
| "CAM is limited to desert plants." | It also occurs in epiphytes, aquatic plants, and salt-tolerant plants. |
| "A plant is either fully CAM or fully C₃." | CAM is a continuum with weak, facultative, cycling, and idling modes. |

### Comprehension Checkpoints

Try answering before reading the answers.

1. **What separates carbon capture from carbon fixation in CAM, and how does that differ from C₄?** Answer: Time (night versus day) within one cell, whereas C₄ separates them in space between mesophyll and bundle sheath cells.
2. **Why does CAM save water?** Answer: Stomata open mainly at night, when air is cooler and more humid, so less water is lost per CO₂ taken up.
3. **What happens to the stored malate in the day, and why are stomata closed then?** Answer: Malate leaves the vacuole and is decarboxylated, releasing CO₂ for RuBisCO. Stomata stay closed to reduce water loss and to retain the released CO₂, which raises internal CO₂ concentration.
4. **How does the plant avoid a futile cycle between PEPC and malate decarboxylation?** Answer: Malate inhibits PEPC (strongly in the dephosphorylated daytime form), and PEPC kinase is switched on at night by the circadian clock, so PEPC is active mainly at night.
5. **Why is the growth rate of many CAM plants low?** Answer: Nocturnal carbon gain is limited by vacuolar storage capacity, and the pathway has extra energy costs.
6. **What is CAM idling?** Answer: A mode under severe drought in which stomata stay closed all day and night, and respiratory CO₂ is recycled through malate storage and release, keeping the system running with minimal water loss.

If any answer was unclear, revisit the corresponding prerequisite: carboxylation and decarboxylation for question 1, stomata and transpiration for questions 2 and 3, PEP carboxylase and circadian rhythms for question 4, and vacuoles and acid storage for question 5.

**Conclusion**

CAM photosynthesis separates CO₂ capture from the Calvin–Benson cycle in time. At night, open stomata allow PEP carboxylase to fix bicarbonate into oxaloacetate, which is reduced to malate and stored as malic acid in the vacuole. In the day, with stomata largely closed, malate is decarboxylated, raising CO₂ around RuBisCO, suppressing oxygenation, and conserving water. The pathway is controlled by phosphorylation of PEPC, malate feedback, and the circadian clock. It occurs along a continuum from weak to strong, obligate to facultative, and from terrestrial to aquatic forms. It evolved independently many times, and it trades growth rate and energy for exceptional water-use efficiency, which makes it of interest for drought-resilient crops and low-input bioenergy.

**Related Topics**

- C₄ photosynthesis and spatial separation of fixation
- C₂ photosynthesis and the glycine shuttle
- Circadian clock regulation of metabolism
- PEP carboxylase structure and phosphorylation
- Vacuolar transport of malate (ALMT, V-ATPase, V-PPase)
- Stomatal guard cell signaling and night-time opening
- Facultative CAM and stress-induced metabolic switching
- CAM genomics and synthetic biology for drought tolerance
- Carbon isotope ecology and paleoecology