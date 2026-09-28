## Plant Circadian Clocks


### Definition and Overview

The plant circadian clock is an endogenous, self-sustaining molecular oscillator with a period of approximately 24 hours that generates rhythmic outputs in gene expression, physiology, and behavior, persisting even in the absence of external time cues (constant light or constant darkness). The clock allows plants to anticipate predictable daily environmental transitions (dawn, dusk) rather than merely reacting to them, and provides the temporal reference framework used by other pathways such as photoperiodic flowering.

**Key Points**

- A defining property of circadian rhythms is **free-running persistence** under constant conditions with a period close to, but not exactly, 24 hours (hence "circa-dian").
- The clock is **entrained** (reset) daily by environmental cues called **zeitgebers** ("time-givers"), principally light and temperature.
- The clock exhibits **temperature compensation**: the free-running period remains relatively stable (a $Q_{10}$ close to 1) across a physiological temperature range, despite temperature-sensitivity of the underlying biochemical reactions.

---

### Core Architecture: Interlocking Transcription-Translation Feedback Loops

The plant circadian oscillator, most extensively characterized in *Arabidopsis thaliana*, consists of multiple interlocked negative transcription-translation feedback loops (TTFLs) organized approximately into morning, midday, and evening phases.

#### Morning Loop Components

- **CCA1 (CIRCADIAN CLOCK ASSOCIATED 1)** and **LHY (LATE ELONGATED HYPOCOTYL)**: Closely related MYB-domain transcription factors, both expressed at peak levels at dawn.
- CCA1 and LHY function partially redundantly and form heterodimers that repress evening-phased clock genes.

#### Evening Loop Components

- **TOC1 (TIMING OF CAB EXPRESSION 1)**, also known as **PRR1**: A pseudo-response regulator peaking in expression at dusk.
- CCA1/LHY directly bind the *TOC1* promoter and repress its transcription during the day.
- TOC1, in turn, represses *CCA1* and *LHY* expression, completing a core negative feedback loop: CCA1/LHY inhibit TOC1 (morning), and accumulated TOC1 later inhibits CCA1/LHY (evening/night), permitting *CCA1/LHY* re-induction at the next dawn.

#### PRR Family (Midday Loop)

- **PRR9, PRR7, PRR5**: Sequentially expressed pseudo-response regulators peaking in expression from late morning through afternoon (PRR9 earliest, then PRR7, then PRR5, before TOC1/PRR1 at dusk), forming a temporally staggered repression cascade.
- Each PRR represses *CCA1/LHY* transcription, contributing additional layers of repressive feedback distributed across the day.

#### Evening Complex

- **ELF3 (EARLY FLOWERING 3)**, **ELF4**, and **LUX (LUX ARRHYTHMO)** assemble into the **Evening Complex (EC)**, a tripartite repressor complex that peaks at dusk/early night.
- The Evening Complex represses expression of morning-phased genes (including *PRR9*) and growth-related genes such as *PIF4/PIF5*, linking the clock to hypocotyl elongation and thermomorphogenesis outputs.
- ELF3 also functions as a temperature sensor via a prion-like domain that undergoes temperature-dependent phase separation, modulating EC activity in a temperature-responsive manner. [Inference: the physiological significance and generality of this phase-separation mechanism across species and conditions remains an active research area]

```mermaid
flowchart TD
    A[Dawn: CCA1/LHY peak expression] -->|Repress| B[TOC1/PRR1]
    A -->|Repress| C[PRR9, PRR7, PRR5 sequential expression]
    C -->|Repress| A
    B -->|Represses at dusk/night| A
    D[Evening Complex: ELF3-ELF4-LUX] -->|Represses| C
    D -->|Represses| E[PIF4/PIF5 - growth output]
    B --> D
```

---

### Input Pathways: Entrainment

#### Light Input

- **Phytochromes (phyA–phyE)** and **cryptochromes (cry1, cry2)** relay light signals to reset clock gene expression, primarily by regulating the stability and activity of clock-associated proteins and by directly influencing transcription of core oscillator genes at dawn and dusk transitions.
- Light acutely induces expression of morning genes (*CCA1*, *LHY*), which is the principal mechanism of photic entrainment — daily light exposure resets clock phase to match the actual dawn, correcting for the free-running period's deviation from exactly 24 hours.

#### Temperature Input

- Temperature cycles alone (in constant light or constant dark) are sufficient to entrain the clock, independent of photic cues, indicating the oscillator integrates thermal zeitgebers via a partially distinct but overlapping set of components (including ELF3's temperature-sensing role described above).

---

### Output Pathways

The circadian clock regulates an estimated one-third or more of the *Arabidopsis* transcriptome in a rhythmic manner, controlling diverse downstream processes:

| Output Process | Clock Connection |
| --- | --- |
| Photoperiodic flowering | Clock-driven rhythmic *CONSTANS (CO)* transcription (external coincidence model) |
| Hypocotyl elongation | Evening Complex regulation of *PIF4/PIF5* |
| Stomatal opening/closing | Clock-gated regulation independent of direct light/CO₂ signaling alone |
| Cold tolerance (CBF pathway) | Clock gates the amplitude and timing of *CBF* (*C-REPEAT BINDING FACTOR*) expression, affecting freezing tolerance |
| Starch metabolism | Clock-anticipated adjustment of nocturnal starch degradation rate to match the anticipated duration of the coming night [Inference: precise mechanistic linkage continues to be elaborated, though the phenomenon itself is well documented] |
| Chlorophyll biosynthesis / photosynthetic gene expression | Rhythmic transcription of *CAB (chlorophyll a/b-binding protein)* genes, historically among the first-characterized clock outputs |

#### Example: Starch Metabolism and Clock Anticipation

Plants degrade transitory leaf starch reserves accumulated during the day at a rate calibrated to consume approximately the correct amount by the anticipated time of dawn, even when night length is experimentally extended or shortened — a striking example of clock-based metabolic forecasting rather than simple substrate depletion kinetics.

---

### Temperature Compensation

A hallmark property distinguishing a true circadian oscillator from a simple biochemical reaction rate is temperature compensation:

$$Q_{10} = \left(\frac{\text{Rate}_2}{\text{Rate}_1}\right)^{\frac{10}{T_2 - T_1}} \approx 1 \text{ (for circadian period, across physiological range)}$$

Most enzymatic reactions exhibit $Q_{10}$ values of 2–3 (rate roughly doubling or tripling per 10°C increase), but the circadian period itself remains comparatively stable, implying compensatory mechanisms (e.g., balancing effects across multiple interlocked feedback loops with opposing temperature sensitivities) buffer the oscillator's overall timing against ambient temperature fluctuation.

---

### Post-Translational and Additional Regulatory Layers

- **Alternative splicing**: Several core clock genes (including *CCA1* and *PRR* family members) undergo temperature-responsive alternative splicing, contributing an additional layer of thermal responsiveness beyond transcriptional control.
- **Protein degradation**: F-box proteins such as **ZTL (ZEITLUPE)** mediate blue-light- and clock-dependent proteasomal degradation of TOC1 and PRR5, linking photoreceptor signaling directly to core oscillator protein turnover (ZTL contains a LOV domain, structurally related to phototropin LOV domains, conferring blue-light-regulated stability).

---

### Comparative Note: Clock Organization Across Plant Tissues

Unlike the single centralized pacemaker of the mammalian suprachiasmatic nucleus, plant circadian clocks operate in a substantially cell-autonomous and organ-differentiated manner: clocks in different tissues (e.g., root versus shoot, or different leaf cell types) can maintain distinct phases from one another, with limited but demonstrable long-distance coordination (e.g., via mobile signals or vascular coupling). [Inference: the extent and mechanisms of inter-tissue clock coupling in plants remain an active and evolving area of study relative to the more centralized animal model]

**Conclusion**

The plant circadian clock is built from multiple interlocked transcription-translation feedback loops — spanning morning-phased (CCA1/LHY), midday-phased (PRR9/7/5), and evening-phased (TOC1, Evening Complex) components — that together generate a self-sustaining, temperature-compensated ~24-hour oscillation. Entrained daily by light (via phytochromes and cryptochromes) and temperature cues, the clock provides the essential temporal scaffold against which the plant interprets photoperiod for flowering (as in the external coincidence model), times growth and metabolic processes such as starch turnover, and modulates stress responses including cold tolerance — making it a central integrating hub for coordinating plant physiology with the predictable daily and seasonal structure of the environment.

**Related Topics**

- External coincidence model and CONSTANS-FT photoperiodic flowering pathway
- Vernalization and interaction of FLC repression with clock-gated flowering
- Phytochrome and cryptochrome photoreceptor signaling mechanisms
- Thermomorphogenesis and PIF4-mediated hypocotyl elongation
- CBF/DREB cold acclimation pathway and clock gating
- Stomatal rhythm regulation and clock-controlled gas exchange
- Comparative circadian biology: plant TTFLs versus animal and fungal clock systems