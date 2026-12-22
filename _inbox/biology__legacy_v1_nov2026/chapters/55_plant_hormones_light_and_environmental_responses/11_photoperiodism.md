## Photoperiodism


### Overview

**Photoperiodism** is the ability of an organism to measure the length of the day (or, more precisely, the length of the night) and use that information to time developmental and seasonal events. In plants, the best-studied output is **flowering**, but photoperiod also regulates tuberization (potato), bulb formation (onion), bud dormancy and winter hardiness in trees, leaf senescence and abscission, runner formation (strawberry), and vegetative growth habit.

Photoperiodism lets a plant anticipate the season rather than react to it. Day length at a given latitude is a precise, year-after-year constant, unlike temperature or rainfall, which fluctuate. Measuring it requires three components working together:

1. **Photoreceptors** that sense light and its quality (phytochromes, cryptochromes, and the ZEITLUPE/FKF1/LKP2 family).
2. **A circadian clock** that provides an internal time reference.
3. **A mobile output signal** (florigen, the FLOWERING LOCUS T protein) that carries the result from the leaf, where day length is sensed, to the shoot apex, where flowering occurs.

### Prerequisite Concepts

We need these ideas first because every later section builds on them.

| Concept | Concise refresher |
| --- | --- |
| Photoreceptor | A protein that senses light through a bound chromophore. **Phytochromes** switch between a red-absorbing form (Pr) and a far-red-absorbing form (Pfr). **Cryptochromes** and **ZTL/FKF1/LKP2** proteins sense blue light. |
| Circadian clock | A self-sustaining internal oscillator with a period of about 24 hours that continues in constant conditions and is reset (entrained) by light and temperature. A gene's expression that rises and falls over 24 hours is said to **oscillate**. |
| Phase | The position within a repeating cycle, for example "peak at 12 hours after dawn". |
| Meristem | A region of undifferentiated, dividing cells. The **shoot apical meristem (SAM)** produces leaves and stems vegetatively and flowers after the **floral transition**. |
| Transcription factor | A protein that binds DNA to turn genes on or off. |
| Ubiquitination and the proteasome | An E3 ubiquitin ligase tags a protein so that the proteasome destroys it, a way to control protein levels. |
| Phloem | The vascular tissue that transports sugars and signaling molecules from leaves to the rest of the plant. |
| Gibberellins | Plant hormones that promote elongation and, in some species, flowering. |

### Concrete Starting Point: The Biloxi Soybean and Maryland Mammoth Tobacco

In the 1920s, Wightman Garner and Henry Allard studied a tobacco mutant, 'Maryland Mammoth', that grew very tall and did not flower in summer, but flowered in winter in a greenhouse. By systematically shortening the daily light period, they showed that flowering depended on **day length**, not temperature or light intensity. They coined the term photoperiodism.

Later experiments showed that the **dark period**, not the light period, is the decisive quantity.

**Example (classic soybean experiment, qualitative)**

A short-day plant such as soybean flowers when the night is longer than a critical length. Consider these treatments, with the critical night length being about 10 hours:

| Treatment | Light (h) | Dark (h) | Interruption | Flowers? |
| --- | --- | --- | --- | --- |
| A | 8 | 16 | None | Yes |
| B | 16 | 8 | None | No |
| C | 8 | 16 | Brief light flash in middle of the night | No |
| D | 16 | 8 | Dark period extended artificially by dark, with 8 h light | Depends on dark length reaching critical value |
| E | 4 | 8 (repeated cycles of 12 h) | None | No (night too short, despite short day) |

**Output**

Treatment C shows that interrupting a long night with a brief flash of light prevents flowering, while interrupting a long day with a brief dark period does not cause flowering. Treatment E shows that the **night length** matters, since a short day with a short night does not induce flowering. So short-day plants are better described as **long-night plants**, and long-day plants as **short-night plants**.

### Photoperiodic Response Types

| Category | Behavior | Examples |
| --- | --- | --- |
| **Short-day plant (SDP)** | Flowers when night is **longer** than a critical length | Chrysanthemum, soybean, cocklebur (*Xanthium*), rice (most varieties), poinsettia |
| **Long-day plant (LDP)** | Flowers when night is **shorter** than a critical length (day longer than a critical length) | Arabidopsis, spinach, wheat (spring types), barley, *Hyoscyamus* (henbane), lettuce (bolting) |
| **Day-neutral plant (DNP)** | Flowering is independent of day length | Tomato, cucumber, maize (many varieties), sunflower (many types) |
| **Long-short-day plant** | Needs long days followed by short days | Some *Bryophyllum* and *Kalanchoe* types |
| **Short-long-day plant** | Needs short days followed by long days | Some clovers and winter cereals |
| **Intermediate-day plant** | Flowers only within a narrow range of day lengths | Some tropical grasses (for example certain *Saccharum* types) |

The distinction between **qualitative (obligate)** and **quantitative (facultative)** responses also matters. An obligate plant needs the right photoperiod to flower at all. A facultative plant flowers eventually under any photoperiod but flowers sooner under the inductive one.

The **critical day length** (or critical night length) is the threshold at which the response switches. It is species-specific, and often varies among varieties and with temperature. Cocklebur has a critical night length of about 8.5 hours, while some varieties of other species differ. These values are examples and not universal.

**Example**

Consider a plant with a critical day length of 14 hours.

- If it is an SDP, it flowers when day length is **less than** 14 h (so night is more than 10 h).
- If it is an LDP, it flowers when day length is **more than** 14 h (so night is less than 10 h).

$$\text{night length} = 24\ \text{h} - \text{day length}$$

**Output**

At a day length of 12 h, the night is 12 h. The SDP flowers and the LDP does not. At 16 h, the night is 8 h. The LDP flowers and the SDP does not.

### Seasonal and Latitudinal Context

Day length varies with latitude and date. Near the equator, day length stays near 12 h all year. At higher latitudes the annual range grows, so photoperiodic signals are strongest there. This explains:

- Why SDPs tend to flower in spring or autumn at temperate latitudes, and LDPs in summer.
- Why a crop variety moved to another latitude may fail to flower or flower too early. Breeders therefore select **photoperiod-insensitive** or locally adapted alleles (for example in rice, wheat, barley and soybean).
- Why artificial lighting is used in horticulture: for example, chrysanthemum growers use long-day lighting or night breaks to delay flowering, and blackout curtains to induce it.

### The Role of Light Quality and Phytochrome

#### Night-Break Experiments

A **night break** is a brief light exposure given in the middle of a long night.

| Night treatment (SDP) | Result |
| --- | --- |
| Uninterrupted long night | Flowering |
| Long night + red light flash mid-night | No flowering |
| Long night + red flash, then far-red flash | Flowering |
| Long night + red, far-red, red | No flowering |
| Long night + far-red flash alone | Flowering |

**Output**

This is the same **red/far-red reversibility** pattern seen with phytochrome in seed germination: the last flash determines the result. It was historically key evidence that **phytochrome** is involved in photoperiodic time-keeping in SDPs such as cocklebur, soybean and *Pharbitis*.

Note that this pattern is a classic result and species differ. In many LDPs (for example Arabidopsis), far-red-enriched light and blue light are especially effective at promoting flowering, which implicates **phyA** and **cryptochromes** rather than phyB alone.

#### Which Photoreceptors Do What (Arabidopsis, an LDP)

| Photoreceptor | Role in photoperiodic flowering |
| --- | --- |
| **phyA** | Perceives far-red and blue light in the evening. Promotes flowering by stabilizing CONSTANS protein. |
| **phyB** | Destabilizes CONSTANS protein in the morning (red light) and is a repressor of flowering in many conditions. |
| **CRY1 / CRY2** | Stabilize CONSTANS by inhibiting COP1/SPA. CRY2 also acts on CIB1 to promote *FT* expression. |
| **ZTL, FKF1, LKP2** | Blue-light-regulated F-box proteins. **FKF1** (with GIGANTEA) is essential for *CONSTANS* regulation in the afternoon. **ZTL** controls clock protein turnover. |

### Circadian Clock and the External Coincidence Model

#### Two Models for Time Measurement

The question is how a plant "measures" the length of night or day. Two classical models were proposed by Erwin Bünning and by Colin Pittendrigh.

| Model | Idea |
| --- | --- |
| **Hourglass model** | Time is measured by a simple accumulation or decay process that starts at dusk or dawn, like sand running through an hourglass. |
| **Oscillator (clock) model** | An internal circadian rhythm sets a rhythm of **light-sensitive and light-insensitive phases**. Flowering is induced if light falls (or fails to fall) in a particular phase. |

Evidence favors an oscillator-based mechanism in most plants. The key is the following experiment type.

**Example (Nanda–Hamner experiment, concept)**

Plants are given a fixed short light period (for example 8 h) followed by a dark period of variable length (so total cycle lengths of 24, 36, 48, 60, 72 h, and so on). Flowering of an SDP is measured.

**Output**

Flowering is high when the total cycle length is a multiple of about 24 h (24, 48, 72 h) and low in between (36, 60 h). If time-keeping were a simple hourglass, flowering would increase smoothly with dark period length. The **rhythmic** result indicates that an internal circadian oscillator is involved. (The exact period and amplitude vary by species and conditions.)

#### Bünning's Hypothesis and Coincidence Models

Bünning proposed that the circadian cycle consists of a **photophile** phase (about subjective day) and a **scotophile** phase (about subjective night). Flowering is determined by whether light **coincides** with the light-sensitive phase.

- **External coincidence model:** An internal rhythm (for example the expression of a gene) peaks at a certain time of day. Flowering is promoted when an **external light signal** is present at that moment.
- **Internal coincidence model:** Two internal rhythms with different phase responses to light come into or out of alignment depending on day length, and flowering depends on their relative phase.

#### External Coincidence in Arabidopsis (a Long-Day Plant)

The best-supported molecular example is the regulation of the transcription factor **CONSTANS (CO)** and its target **FLOWERING LOCUS T (FT)**.

**Step-by-step mechanism**

1. **Clock-controlled transcription of *CO*.** *CO* mRNA is regulated by the clock and by **GIGANTEA (GI)** in complex with **FKF1**, which degrades CYCLING DOF FACTOR (CDF) repressors in the afternoon. In long days, *CO* mRNA peaks in the late afternoon or evening, around 12–16 hours after dawn.
2. **Light-regulated stability of CO protein.** CO protein is a transcriptional activator but is unstable in the dark because the **COP1/SPA** ubiquitin ligase marks it for degradation. In light, photoreceptors stabilize it:
   - **Cryptochromes** and **phyA** (blue and far-red light) inhibit COP1/SPA and stabilize CO in the afternoon and evening.
   - **phyB** (red light) promotes CO degradation in the morning.
3. **Coincidence.** In **long days**, the *CO* mRNA peak occurs while it is still **light**. CO protein therefore accumulates in leaf phloem companion cells. In **short days**, the *CO* mRNA peak falls after dusk. CO protein is rapidly degraded in the dark and does not accumulate.
4. **Activation of *FT*.** CO protein binds the *FT* promoter (with other factors, including NF-Y proteins) and activates *FT* transcription in the phloem companion cells of leaves.
5. **FT protein moves.** FT protein travels through the phloem to the shoot apex.

```mermaid
flowchart TD
    CLK["Circadian clock"] --> GI["GI + FKF1 complex, afternoon"]
    GI --> CDF["Degrades CDF repressors"]
    CDF --> COM["CO mRNA peak in late afternoon / evening"]
    COM --> COP["CO protein"]
    LIGHT["Light at evening (blue, far-red: CRY, phyA)"] --> STAB["Inhibits COP1/SPA: CO protein stabilized"]
    DARK["Darkness or red-light phyB: COP1/SPA active"] --> DEG["CO protein degraded"]
    COP --> STAB
    STAB --> FT["FT transcription in leaf phloem"]
    FT --> MOVE["FT protein moves through phloem to shoot apex"]
    MOVE --> FD["FT binds FD (bZIP) at apex, activates SOC1, AP1, LFY"]
    FD --> FLOWER["Floral transition"]
```

**Key Points**

- Long-day flowering in Arabidopsis requires that CO **mRNA is present** (set by the clock) **and** that CO **protein is stable** (set by light). Both must coincide.
- This is why it is called an **external coincidence** model: the external light cue acts on an internally timed process.
- If day length is short, the two conditions do not overlap and CO protein does not accumulate when *FT* could be activated.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 440" width="700" height="440" role="img" aria-labelledby="ct cd">
<title id="ct">External coincidence of CO mRNA and light in long and short days (svg_diagram)</title>
<desc id="cd">Two panels showing a schematic CO mRNA peak relative to light and dark periods. In long days the peak overlaps light. In short days it falls in darkness. Schematic only.</desc>
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">External coincidence of CO mRNA and light (svg_diagram)</text>

<text x="60" y="62" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Long day (16 h light, 8 h dark)</text>

<rect x="60" y="72" width="427" height="22" fill="`#f6e05e`" opacity="0.7" />

<rect x="487" y="72" width="213" height="22" fill="`#4a5568`" opacity="0.8" />

<text x="273" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#1a202c`">Light</text>

<text x="593" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#ffffff`">Dark</text>

<line x1="60" y1="190" x2="700" y2="190" stroke="currentColor" stroke-width="1.2" />

<path d="M60 188 C180 188 280 186 340 170 C375 150 400 112 420 108 C440 112 465 150 490 176 C520 186 600 188 700 188" fill="none" stroke="`#2b6cb0`" stroke-width="2.5" />

<text x="420" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#2b6cb0`">CO mRNA peak (in light)</text>

<text x="380" y="214" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#2f855a`">CO protein stable, FT on</text>

<text x="60" y="258" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Short day (8 h light, 16 h dark)</text>

<rect x="60" y="268" width="213" height="22" fill="`#f6e05e`" opacity="0.7" />

<rect x="273" y="268" width="427" height="22" fill="`#4a5568`" opacity="0.8" />

<text x="166" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#1a202c`">Light</text>

<text x="486" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#ffffff`">Dark</text>

<line x1="60" y1="386" x2="700" y2="386" stroke="currentColor" stroke-width="1.2" />

<path d="M60 384 C150 384 220 382 280 368 C320 350 360 308 380 304 C400 308 430 346 460 372 C500 382 600 384 700 384" fill="none" stroke="`#2b6cb0`" stroke-width="2.5" />

<text x="380" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#2b6cb0`">CO mRNA peak (in dark)</text>

<text x="400" y="410" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#c53030`">CO protein degraded, FT off</text>

<text x="350" y="432" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic only: curve shapes and timings are illustrative, not measured data.</text>

</svg>

### Florigen: The Mobile Flowering Signal

#### The Grafting Evidence

Early experiments (Chailakhyan, 1936) showed that if a single leaf of a photoperiodically induced plant is grafted onto a non-induced plant, the receiver flowers. A leaf exposed to the inductive photoperiod can induce flowering even if the rest of the plant is not exposed. This implies a **graft-transmissible signal** that travels from leaf to apex, which was named **florigen**.

For decades florigen remained unidentified. Evidence from the 2000s onward points to the **FT protein** (and its orthologs) as the central component [Established in Arabidopsis, rice, tomato and several other species].

| Species | FT-like gene (florigen) | Notes |
| --- | --- | --- |
| Arabidopsis (LDP) | *FT* (also *TSF*, TWIN SISTER OF FT) | Induced by CO in long days |
| Rice (SDP) | *Hd3a* and *RFT1* | Induced in short days. Their regulation involves *Hd1*, a CO ortholog that acts as an activator in short days and a repressor in long days |
| Tomato (DNP) | *SFT* (SINGLE FLOWER TRUSS) | Florigen-like, with SP (SELF-PRUNING) acting as an antiflorigen |
| Potato | *StSP6A* | Tuberization signal |

#### Florigen Action at the Apex

1. FT protein moves through the phloem to the **shoot apical meristem**.
2. FT is thought to bind **14-3-3 proteins** in the cytoplasm and then enter the nucleus to form a **florigen activation complex (FAC)** with the bZIP transcription factor **FD** [Established in rice, with homologous interactions reported in Arabidopsis].
3. The complex activates **floral meristem identity genes**: *SOC1* (SUPPRESSOR OF OVEREXPRESSION OF CONSTANS 1), *FUL*, *AP1* (APETALA1) and *LFY* (LEAFY).
4. The meristem switches from producing leaves to producing flowers.

**Antiflorigens:** Proteins related to FT such as **TFL1** (TERMINAL FLOWER 1, in Arabidopsis) and **SP** (in tomato) act antagonistically by competing for the same partners. A balance of FT-like and TFL1-like proteins determines meristem fate [Established genetically; biochemical details continue to be refined].

#### Short-Day Flowering in Rice

Rice is a model SDP, and its pathway is parallel but differently wired:

- **OsGI** and **Hd1** (the CO ortholog) are present. In **short days**, Hd1 promotes expression of *Hd3a* (FT ortholog). In **long days**, Hd1 represses *Hd3a* in coordination with phytochrome (phyB), delaying flowering.
- A second, rice-specific pathway uses **Ehd1**, which promotes *Hd3a* and *RFT1* independent of Hd1. Light and the clock control Ehd1 expression in short days.
- Together, these pathways give rice a short-day flowering response. Wild-type and cultivated alleles of *Hd1*, *Ghd7* and *Ehd1* differ in sensitivity and are used by breeders to adapt rice to different latitudes.

### Vernalization and Other Interacting Pathways

Flowering is controlled by several signals that converge on *FT* and its downstream targets, notably *SOC1*.

| Pathway | Signal | Example regulators |
| --- | --- | --- |
| **Photoperiod** | Day length | CO, GI, FKF1, FT |
| **Vernalization** | Prolonged cold exposure | *FLC* (FLOWERING LOCUS C, a floral repressor silenced by cold through epigenetic mechanisms), *VIN3* |
| **Autonomous** | Internal developmental state | *FCA*, *FLD*, *FVE* (repress *FLC*) |
| **Gibberellin** | Hormone | Promotes *SOC1* and *LFY*; essential for flowering of Arabidopsis in short days |
| **Age** | Plant maturity | miR156 and miR172, SPL transcription factors |
| **Ambient temperature** | Warm temperatures | *SVP*, *FLM*, PIF4 |

In Arabidopsis, **FLC** represses *FT* and *SOC1*, so a plant that requires vernalization will not flower in long days until winter cold has silenced *FLC*. This makes winter-annual accessions flower in spring rather than the first autumn.

### Photoperiod Beyond Flowering

| Process | Photoperiod effect | Example |
| --- | --- | --- |
| **Tuber formation** | SD (many potato types) induces tubers via *StSP6A* (FT-like), regulated by StCO-like and StSP5G | Potato |
| **Bud dormancy and growth cessation** | Shortening days in autumn induce growth cessation and winter bud formation, with the clock and FT-like genes involved | Poplar, birch |
| **Leaf abscission and senescence** | Short days promote senescence in deciduous trees | Many temperate trees |
| **Bulb formation** | LD triggers bulbing in some onions | Onion |
| **Runnering vs. flowering** | LD promotes flowering, SD promotes runner formation in some types | Strawberry |
| **Insect and animal photoperiodism** | Day length controls diapause, reproduction and migration, with different molecular components | Aphids, many vertebrates |

In poplar, **short days** trigger growth cessation by decreasing expression of an *FT2* gene and affecting downstream genes, an example of the same florigen family being used in a different developmental decision [Established in hybrid aspen; extent in other trees may vary].

### Experimental Approaches

#### Standard Photoperiod Chamber Experiments

**Example (typical protocol for Arabidopsis, to be adapted)**

1. Surface-sterilize seeds and stratify at 4 °C in darkness for 2–4 days.
2. Sow on soil or 0.5× Murashige and Skoog agar.
3. Grow in controlled chambers at about 22 °C under defined photoperiods: for example **long day (16 h light / 8 h dark)** vs. **short day (8 h light / 16 h dark)**, with fluence of about 100–150 µmol m⁻² s⁻¹ white light.
4. Score **flowering time** as either days to bolting (visible flower stalk) or total rosette leaf number at bolting.

**Output (qualitative expected pattern)**

| Genotype | LD flowering | SD flowering |
| --- | --- | --- |
| Wild type (Col-0) | Early (fewer rosette leaves) | Late (more leaves) |
| *co* mutant | Late in LD (response to LD reduced) | Late |
| *ft* mutant | Late in LD | Late |
| *35S::CO* (overexpressor) | Early in both LD and SD | Early |
| *gi* mutant | Late in LD | Late |
| *phyB* mutant | Early (mild, in both) | Early |

Magnitudes depend on accession, light intensity and temperature. This table shows only direction. For instance, Col-0 flowers with roughly 10–15 rosette leaves in LD and many more in SD in a typical setting, but values vary between laboratories.

#### Night-Break Assay for SDPs

- Grow SDP (for example soybean) under inductive short days.
- Give a brief red light pulse (about 1–10 minutes) in the middle of the night, with and without a following far-red pulse.
- Count the number of plants flowering or the number of floral buds after a set time.

#### Measuring the Clock Components

- **Reporter lines** such as *CCA1::LUCIFERASE* or *CO::LUC* are monitored by automated luminometers or CCD cameras to record rhythmic expression for several days under constant conditions.
- **qRT-PCR** time courses (every 2–4 h across 24–48 h) reveal peaks of *CO* and *FT* mRNA.
- **Western blots** with anti-CO or tagged CO protein track protein stability in light versus darkness.
- **Grafting experiments** confirm mobility of signals from leaf to apex.

#### Kinetics Example: Estimating a Critical Night Length

**Example (illustrative data)**

| Night length (h) | % plants flowering (SDP) |
| --- | --- |
| 6 | 0 |
| 8 | 5 |
| 9 | 50 |
| 10 | 90 |
| 12 | 100 |

**Output**

The 50% response occurs at about 9 h of night, so the **critical night length** is about 9 h for this hypothetical population, corresponding to a critical day length of $24 - 9 = 15$ h. A real experiment would repeat this with more plants and fit a logistic curve.

### Worked Examples

#### Example 1: Classifying a Plant

A plant flowers when grown under 10 h light / 14 h dark and does not flower under 16 h light / 8 h dark. A 5-minute red flash in the middle of the 14 h night prevents flowering.

**Output:** It is a **short-day (long-night) plant**. The night-break result indicates the dark period length is what matters, and the red-light sensitivity points toward phytochrome involvement.

#### Example 2: Predicting Arabidopsis Flowering

An Arabidopsis plant with a non-functional *FKF1* allele is placed in long days.

**Output:** FKF1 helps degrade CDF repressors in the afternoon, so the loss of FKF1 reduces *CO* mRNA levels in the late day and lowers *FT* induction. The plant is expected to flower **later** than wild type in long days, with a reduced photoperiod response.

#### Example 3: Moving a Crop

A rice variety bred in a temperate region (long summers) is grown near the equator, where day length is close to 12 h all year.

**Output:** Rice is an SDP, so 12 h days (12 h nights) can be inductive. A variety sensitive to photoperiod may flower rapidly at the equator, which can shorten the vegetative phase and reduce yield. Breeders may therefore choose photoperiod-insensitive alleles for such environments. The extent depends on the variety.

#### Example 4: Night-Break Lighting in Horticulture

A chrysanthemum grower wants to delay flowering during the autumn short days to produce plants for a later market.

**Output:** The grower can give a brief period of light (for example 1–2 hours) in the middle of the night, since night breaks prevent SDPs from perceiving a long night. Specifics depend on the cultivar.

### Checkpoints

Try answering each before reading the answer.

1. **Is the light period or the dark period the decisive quantity?**

   *Answer:* The dark period. A brief light interruption of a long night prevents SDP flowering, but a brief dark interruption of a long day does not induce it.
2. **Why is the CO/FT system described as an external coincidence model?**

   *Answer:* *CO* mRNA levels are set by the internal clock, while CO protein stability is set by external light. Flowering is promoted when the two coincide.
3. **What does the red/far-red reversibility of night breaks suggest?**

   *Answer:* Phytochrome is involved in perceiving the interruption.
4. **What is florigen, in molecular terms?**

   *Answer:* The FT protein (and FT-like proteins), made in leaf phloem and transported to the shoot apex where it forms a complex with FD.
5. **Why does CO protein not accumulate in short days in Arabidopsis?**

   *Answer:* *CO* mRNA peaks after dusk, when COP1/SPA marks CO protein for degradation in the dark.
6. **How does rice differ from Arabidopsis in the role of the CO ortholog?**

   *Answer:* In rice, Hd1 promotes *Hd3a* in short days and represses it in long days, giving an SDP response. In Arabidopsis, CO promotes *FT* in long days.

If any answer felt unclear, return to the prerequisite it depends on: the circadian clock for questions 2 and 5, phytochrome and red/far-red reversibility for question 3, and phloem transport for question 4.

### Common Misconceptions

- **"Short-day plants need short days."** They need **long nights**. A very short day with a very short night will not induce flowering in an SDP.
- **"Photoperiodism is just a response to the amount of light."** It is a response to the **timing** of light and dark, not total light. Even a very dim light flash in the night can have an effect.
- **"Florigen is a small hormone molecule like auxin."** FT is a **protein**, around 20 kDa, though earlier work considered small molecules and other signals. The FT protein as florigen has strong support in several species [Established], but additional mobile signals (for example certain sugars and RNAs) may contribute in some contexts [Unverified].
- **"All plants measure day length the same way."** The conserved components (clock, photoreceptors, FT-like genes) are widespread, but the wiring differs, as in the LD and SD responses of Arabidopsis and rice.
- **"A photoperiod response means the plant is counting hours."** Plants do not literally count hours. A clock-controlled gene and light-controlled protein stability combine to give a threshold response.

### Conclusion

Photoperiodism lets plants synchronize development with the season by measuring the length of night. Photoreceptors (phytochromes, cryptochromes, and ZTL-family proteins) feed light information to the circadian clock and to the stability of CONSTANS and related proteins. In Arabidopsis, an external coincidence of clock-controlled *CO* expression with light stabilizes CO protein in long days, inducing *FT*. FT protein moves through the phloem to the apex, forms a complex with FD and activates floral identity genes. Species differ in wiring, as in rice (short-day), but the same photoperiod-clock-FT logic recurs across flowering plants and also acts in tuberization and bud dormancy.

**Key Points**

- Photoperiodism is the response to day length, and the dark period is the decisive quantity.
- Plants are classed as short-day, long-day or day-neutral, with qualitative and quantitative variants.
- Phytochromes (red/far-red) and cryptochromes and FKF1 (blue) feed light information into the clock and into CO protein stability.
- External coincidence of *CO* mRNA and light drives long-day flowering in Arabidopsis.
- Florigen is the FT protein, a mobile signal made in leaves and acting at the shoot apex with FD.
- Vernalization, gibberellin, age, and temperature pathways integrate with photoperiod at *FT*, *SOC1* and *FLC*.

**Related Topics**

- Circadian clock architecture (CCA1, LHY, TOC1, and the PRR family)
- Vernalization and epigenetic regulation of *FLC*
- Phloem transport and long-distance signaling
- Gibberellin signaling and DELLA proteins
- Floral meristem identity and the ABC(E) model of flower development
- Photoperiodic control of tuberization and bud dormancy
- Crop adaptation: photoperiod-sensitivity genes in rice, wheat, barley and soybean
- Phytochrome, cryptochrome and phototropin photoreceptor biology
- Photoperiodism in animals (diapause and seasonal reproduction)