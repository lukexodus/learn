## Seed Dormancy and Germination


### Overview

Seed dormancy is a physiological state in which a viable seed fails to germinate under otherwise favorable environmental conditions (adequate water, oxygen, and temperature). Germination is the process by which a quiescent or dormant embryo resumes growth and emerges as a seedling. This section covers dormancy classification, the hormonal and environmental control of dormancy release, the physiological stages of germination, and agronomic/ecological relevance.

### Classification of Seed Dormancy

**Key Points**

- **Physiological dormancy (PD)**: The most common type; caused by physiological inhibition of embryo growth potential, typically mediated by the ABA:GA balance. Subdivided into non-deep, intermediate, and deep physiological dormancy based on the intensity of treatment required to break it.
- **Morphological dormancy (MD)**: The embryo is underdeveloped (small, undifferentiated) at the time of seed dispersal and must continue growth before germination can proceed, independent of any physiological block.
- **Morphophysiological dormancy (MPD)**: A combination of underdeveloped embryo and physiological inhibition; requires both embryo growth and dormancy-breaking treatment (often a period of chilling or warm stratification).
- **Physical dormancy (PY)**: Caused by a water-impermeable seed coat or fruit coat (often due to a palisade layer of lignified macrosclereid cells), preventing imbibition; common in Fabaceae, Malvaceae, and some other families. Broken by mechanical or chemical scarification, or natural abrasion/microbial degradation in the soil seed bank.
- **Combinational dormancy (PY + PD)**: Both a physically impermeable seed coat and physiological dormancy of the embryo, requiring sequential treatments to overcome.
- **Coat-imposed dormancy** (a broader mechanical/chemical category sometimes distinguished from strict physical dormancy): The seed coat or surrounding structures may impose mechanical restraint, restrict gas exchange (particularly oxygen), or contain germination-inhibiting chemical compounds independent of water permeability.

### Environmental and Ecological Triggers for Dormancy Release

**Key Points**

- **Stratification (cold)**: A period of moist chilling (commonly cited ranges are approximately 1–10°C for weeks to months, though optimal duration and temperature are species-specific) that breaks physiological dormancy in many temperate-zone species, ecologically timing germination to occur after winter has passed.
- **Stratification (warm)**: Required by some morphophysiological dormancy types, sometimes in sequence with cold stratification (warm followed by cold, or the reverse, depending on species).
- **Scarification**: Mechanical, chemical (e.g., concentrated sulfuric acid treatment in research/production settings), or thermal disruption of an impermeable seed coat to permit imbibition.
- **Light quality (phytochrome-mediated)**: Many small seeds (e.g., *Arabidopsis*, lettuce) require red light (~660 nm) exposure, sensed by phytochrome, to trigger germination; far-red light (~730 nm) reverses this induction, providing a canopy-shade avoidance mechanism that prevents germination beneath a light-filtering leaf canopy.
- **After-ripening**: A dry-storage period during which physiological dormancy gradually declines, independent of stratification, common in cereal grains and many wild species; duration is highly variable across species and storage conditions.
- **Fire cues (smoke and heat)**: In fire-adapted ecosystems, certain species respond to smoke-derived chemical compounds (notably karrikins) or heat shock to break dormancy, synchronizing germination with post-fire, low-competition conditions.
- **Fluctuating temperature**: Diurnal temperature fluctuation (rather than constant temperature) is a dormancy-breaking cue for some species, functioning as an indirect indicator of shallow soil depth and canopy gap exposure.

### Hormonal Control of Dormancy: The ABA:GA Balance

Physiological dormancy is fundamentally controlled by the relative levels and sensitivity of ABA and GA, integrating environmental cues into a hormonal output.

**Key Points**

- High ABA:GA ratio maintains dormancy; environmental dormancy-breaking cues generally act by shifting this ratio toward GA dominance, either by promoting ABA catabolism, suppressing ABA biosynthesis, or promoting GA biosynthesis.
- **NCED (9-cis-epoxycarotenoid dioxygenase)**: Rate-limiting enzyme in ABA biosynthesis; its expression correlates with dormancy maintenance in the seed coat and embryo.
- **CYP707A (ABA 8'-hydroxylase)**: Key ABA catabolic enzyme; its upregulation during stratification or after-ripening is strongly associated with dormancy release.
- GA promotes germination through the GID1–DELLA degradation pathway (detailed under Plant Receptors and Signal Transduction), releasing DELLA-repressed growth programs required for embryo expansion and endosperm weakening.
- Light (via phytochrome) and temperature cues converge on this same ABA:GA regulatory node, meaning multiple independent environmental signals are integrated through a shared hormonal output rather than acting through fully separate downstream pathways.

$$\text{Dormancy state} \propto \frac{[\text{ABA}]}{[\text{GA}]}, \quad \text{Germination requires this ratio to fall below a threshold}$$

### Physiological Stages of Germination

Germination is classically divided into three phases based on water uptake kinetics (triphasic imbibition curve).

**Key Points**

- **Phase I (Imbibition)**: Rapid, largely passive water uptake driven by the seed's low water potential, occurring regardless of seed viability; matrix and osmotic forces drive initial hydration of storage macromolecules and cell structures.
- **Phase II (Lag/activation phase)**: Water uptake plateaus; this is the metabolically decisive phase, during which repair of stored mRNAs and organelles (particularly mitochondria), initiation of respiration, and de novo protein synthesis from both stored and newly transcribed mRNA occur. Whether the seed proceeds to germination (radicle emergence) or remains dormant is effectively determined during this phase.
- **Phase III (Post-germinative growth)**: A second rise in water uptake, associated with radicle protrusion through the seed coat and subsequent cell elongation and division in the embryonic axis; by convention, this phase marks the completion of germination sensu stricto (radicle emergence), with seedling establishment considered a distinct, subsequent developmental process.

### Imbibition and Germination Phases (Mermaid Diagram)

```mermaid
flowchart LR
    A["Phase I: Imbibition"] -->|Rapid passive water uptake| B["Phase II: Lag phase"]
    B -->|mRNA/organelle repair, respiration onset| C{"ABA:GA ratio below threshold?"}
    C -->|Yes| D["Phase III: Radicle emergence"]
    C -->|No| E["Dormancy maintained"]
    D --> F["Seedling establishment"]
    E -.->|Environmental cue: stratification, light, scarification| B
```

### Mobilization of Storage Reserves

**Key Points**

- **Cereal grains (starchy endosperm)**: The embryo secretes GA, which diffuses to the aleurone layer surrounding the starchy endosperm, inducing de novo synthesis of α-amylase and other hydrolytic enzymes (proteases, β-glucanases); this GA-aleurone-amylase system is the same module referenced under hormone interactions and is a standard experimental model for GA/ABA antagonism.
- **Legume seeds (cotyledon storage)**: Storage proteins and lipids in cotyledons are mobilized directly by the embryonic axis and cotyledon tissue itself, without an equivalent aleurone-mediated secretion step; lipid reserves are converted to sucrose via β-oxidation, the glyoxylate cycle (in glyoxysomes), and gluconeogenesis.
- **Oilseed germination**: Triacylglycerol breakdown in oil bodies, catalyzed by lipases, feeds into the glyoxylate cycle, allowing carbon skeletons from fatty acids to be converted into carbohydrates for the growing seedling before photosynthetic capacity is established.

### Seed Coat and Endosperm Weakening

**Key Points**

- In species with a mechanically restrictive endosperm (e.g., many Solanaceae, including tomato), radicle emergence requires localized weakening of the endosperm cap tissue, mediated in part by cell-wall-modifying enzymes (expansins, endo-β-mannanases) whose expression is hormonally regulated (GA-promoted, ABA-repressed).
- This mechanical-restraint model explains why some seeds with adequate hormonal "permission" to germinate are nonetheless delayed until endosperm weakening enzymes have sufficiently reduced the tissue's resistance to radicle penetration — a distinct developmental checkpoint layered on top of the ABA:GA balance itself.

### Soil Seed Banks and Ecological Dormancy Strategies

**Key Points**

- **Persistent seed banks**: Seeds remain viable in soil for years to decades, often relying on physical dormancy or deep physiological dormancy, providing a buffer against unpredictable environmental conditions and enabling post-disturbance recolonization.
- **Transient seed banks**: Seeds germinate within a single season or year of dispersal, typically associated with non-dormant or weakly dormant species in relatively predictable environments.
- **Bet-hedging**: Some species produce seed cohorts with heterogeneous dormancy depth from a single parent (dormancy polymorphism), spreading germination risk across multiple growing seasons even under identical environmental conditions — an evolutionary strategy for coping with environmental unpredictability.

### Example: Diagnosing a Germination Failure

**Scenario**: A batch of freshly harvested wild-collected seeds fails to germinate under standard warm, moist laboratory conditions despite confirmed embryo viability (via tetrazolium test).

**Diagnostic reasoning:**

1. Confirmed viability with failed germination under favorable conditions is the operational definition of dormancy, ruling out simple non-viability.
2. Test imbibition: if water uptake is blocked or minimal, physical dormancy (impermeable seed coat) is implicated; proceed to scarification trial.
3. If imbibition proceeds normally but radicle emergence still fails, physiological dormancy is implicated; proceed to a factorial trial of cold stratification, light exposure, and GA3 application (GA3 is commonly used experimentally to bypass physiological dormancy by directly elevating the GA side of the ABA:GA ratio).
4. If embryos are visibly underdeveloped relative to mature seed anatomy for that species, morphological or morphophysiological dormancy should be considered, requiring an embryo-growth period (often warm, moist conditions) prior to any physiological dormancy-breaking treatment.
5. This sequential diagnostic logic — imbibition test, then hormonal/environmental manipulation, then embryo anatomy check — reflects standard seed physiology laboratory practice, though exact protocols and required treatment durations are species-specific and should be validated against literature or seed bank databases for the taxon in question.

### Agronomic and Applied Relevance

**Key Points**

- **Pre-harvest sprouting**: In cereal crops, insufficiently deep dormancy combined with wet conditions near harvest can cause premature germination on the mother plant, degrading grain quality (particularly problematic in wheat); breeding programs select for appropriate dormancy depth as a balance between preventing pre-harvest sprouting and avoiding excessively dormant seed lots that complicate planting-season germination.
- **Seed priming**: Controlled hydration treatments (osmotic priming, hydropriming) that advance seeds partway through Phase II metabolic activation without permitting radicle emergence, improving germination speed and uniformity upon subsequent full imbibition; widely used commercially for vegetable and some field crop seed lots.
- **Malting industry**: Deliberate, controlled germination of barley grain (as referenced under hormone interactions and agricultural PGRs) relies on precise dormancy status and GA-responsiveness of the seed lot, making dormancy depth a directly monitored quality parameter in malting barley procurement.
- **Restoration ecology seed sourcing**: Understanding species-specific dormancy class is a prerequisite for successful native seed germination protocols in habitat restoration projects, since inappropriate storage or pre-treatment can leave dormancy unbroken or, conversely, cause premature loss of viability.

**Related Topics**

- Gibberellin and abscisic acid receptor mechanisms (see Plant Receptors and Signal Transduction)
- GA-ABA antagonism and the DELLA integration hub (see Hormone Interactions)
- Phytochrome-mediated photomorphogenesis
- Seedling establishment and early post-germinative development
- Seed bank ecology and plant community assembly
- Karrikin signaling and fire-adapted germination biology