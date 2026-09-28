## Photoperiodism and Flowering

### Definition and Overview

Photoperiodism is the physiological response of an organism to the relative length of day and night (the photoperiod), used as an environmental cue to time developmental events. In plants, photoperiodism most prominently regulates the transition from vegetative to reproductive (flowering) growth, allowing synchronization of reproduction with favorable seasonal conditions.

**Key Points**

- The critical measured variable is the length of the uninterrupted dark period, not the day length itself, despite the classical terminology.
- Photoperiodic flowering responses are perceived in the leaf but executed at the shoot apical meristem, requiring long-distance signal transduction.
- The mobile signal is a graft-transmissible florigen, molecularly identified as the **FT (FLOWERING LOCUS T)** protein.

---

### Classification of Photoperiodic Response Types

| Category | Flowering Trigger | Example Species |
| --- | --- | --- |
| **Short-Day Plants (SDPs)** | Flower when night length exceeds a critical minimum (day length below a critical threshold) | Rice (*Oryza sativa*), chrysanthemum, soybean |
| **Long-Day Plants (LDPs)** | Flower when night length falls below a critical maximum (day length exceeds a critical threshold) | Wheat, spinach, *Arabidopsis thaliana* |
| **Day-Neutral Plants (DNPs)** | Flowering unaffected by photoperiod; controlled by developmental age or other cues | Tomato, cucumber, rice (some cultivars) |
| **Intermediate-Day Plants** | Flower only within a specific range of day lengths (both too-long and too-short inhibit) | Sugarcane (some cultivars) |
| **Short-Long-Day / Long-Short-Day Plants** | Require sequential photoperiod shifts (e.g., SD followed by LD) | Certain biennials (e.g., some *Trifolium* species) [Inference: sequential requirement documented but variably characterized across species] |

Note: "Short-day" and "long-day" are historical, somewhat misleading terms — the actual determinant is the **critical night length**, not day length.

---

### The Critical Night Length Concept

Each photoperiodic species has a genetically determined **critical night length (critical dark period)**:

- **SDPs** flower only when the continuous dark period **exceeds** the critical night length.
- **LDPs** flower only when the continuous dark period is **shorter than** the critical night length.

#### The Night-Break Experiment

A brief pulse of red light (600–700 nm) interrupting an otherwise inductive dark period abolishes flowering in SDPs and can substitute for a long day in LDPs. This experiment, historically central to establishing the primacy of night length, demonstrates that plants measure darkness continuity rather than cumulative light exposure.

- A night-break of red light interrupts SDP flowering (dark period is "reset").
- Subsequent far-red (700–750 nm) light immediately after the red night-break **reverses** the inhibitory effect, restoring the SDP's ability to flower.
- This red/far-red reversibility is the classical signature implicating **phytochrome** as the photoreceptor.

```mermaid
flowchart LR
    A[Continuous dark period] --> B{Night-break with red light?}
    B -->|No| C[SDP: Flowering induced if night exceeds critical length]
    B -->|Yes - Red light pulse| D[SDP: Flowering inhibited]
    D --> E{Followed immediately by far-red?}
    E -->|Yes| F[Flowering restored - R/FR reversibility]
    E -->|No| G[Flowering remains inhibited]
```

---

### Photoreceptor: Phytochrome

**Phytochrome** is a soluble, dimeric chromoprotein photoreceptor existing in two photointerconvertible forms:

- **Pr (red-absorbing form)**: Absorption maximum ~660 nm; biologically inactive/default cytoplasmic form.
- **Pfr (far-red-absorbing form)**: Absorption maximum ~730 nm; biologically active form that translocates to the nucleus.

$$\text{Pr} \xrightleftharpoons[\text{far-red light (or dark reversion)}]{\text{red light}} \text{Pfr}$$

During the night, Pfr slowly reverts to Pr (dark reversion) and/or is degraded, functioning as an hourglass-like timer that provides input into the circadian-gated flowering pathway. The ratio and absolute level of Pfr at specific circadian phases is interpreted by downstream signaling to assess night length.

[Inference] The precise biochemical mechanism by which phytochrome status is "read out" by the circadian clock to gate *CONSTANS* expression involves multiple interacting photoreceptor and clock components, and the full mechanistic detail remains under active refinement in the literature.

---

### Molecular Pathway: The External Coincidence Model (Long-Day Plants, *Arabidopsis*)

The **external coincidence model** explains how plants integrate the endogenous circadian clock with external light signals to measure day length.

1. The circadian clock drives rhythmic transcription of **CONSTANS (CO)**, a B-box zinc finger transcription factor, with peak *CO* mRNA expression occurring in the late afternoon/evening (many hours after dawn).
2. CO protein stability is light-dependent:
   - In the presence of light (long days, when *CO* expression peak coincides with daylight), **CO protein is stabilized** by phytochrome A (phyA) and cryptochromes (cry1, cry2), which antagonize a **COP1–SPA E3 ubiquitin ligase complex** that otherwise targets CO for proteasomal degradation.
   - In darkness (short days, when *CO* expression peak falls during the night), COP1–SPA-mediated degradation of CO **dominates**, so CO protein fails to accumulate.
3. Stabilized CO protein, when present in leaf phloem companion cells, activates transcription of **FT (FLOWERING LOCUS T)**.
4. **FT protein is the mobile florigen signal**: synthesized in companion cells of the leaf vasculature, it moves through the phloem (symplastically, via plasmodesmata and sieve elements) to the shoot apical meristem.
5. At the shoot apical meristem, FT protein interacts with the bZIP transcription factor **FD**, forming the **FT–FD complex**.
6. The FT–FD complex activates floral meristem identity genes, most notably **APETALA1 (AP1)** and **LEAFY (LFY)**, initiating the transition from vegetative to floral meristem identity.

```mermaid
flowchart TD
    A[Circadian clock] --> B[Rhythmic CO transcription - peaks in late day]
    B --> C{Light present at CO peak?}
    C -->|Yes - long day| D[phyA/cry stabilize CO protein - inhibit COP1-SPA degradation]
    C -->|No - short day| E[COP1-SPA degrades CO protein]
    D --> F[CO activates FT transcription in leaf phloem companion cells]
    F --> G[FT protein - florigen - moves via phloem to shoot apex]
    G --> H[FT-FD complex forms at shoot apical meristem]
    H --> I[Activation of AP1 and LFY]
    I --> J[Floral meristem identity - flowering initiated]
```

**Example**

In *Arabidopsis thaliana* (a facultative LDP), plants grown under 16-hour light/8-hour dark cycles flower substantially earlier than those under 8-hour light/16-hour dark cycles, because CO protein accumulation coincides with light only under the long-day regime, permitting sustained FT induction.

---

### Short-Day Plant Regulation: Contrasts and Parallels

In SDPs such as rice, a homologous but functionally inverted circuit operates:

- The rice CO ortholog, **Hd1 (HEADING DATE 1)**, promotes flowering (activates the FT ortholog **Hd3a**) under short-day conditions but represses *Hd3a* under long-day conditions — the same protein switches functional output depending on photoperiod-dependent post-translational and interacting-partner context.
- A parallel, phytochrome-dependent, CO-independent pathway involving **Ehd1 (EARLY HEADING DATE 1)** also promotes *Hd3a* expression specifically under short days in rice, providing redundant photoperiodic input. [Inference: relative contribution of Hd1 versus Ehd1 pathways varies by rice subspecies and environmental conditions]

This illustrates that while the CO–FT regulatory module is broadly conserved across angiosperms, the sign of regulation (activation versus repression) and the photoperiod-response category (SDP versus LDP) depend on species-specific wiring of upstream and downstream interactions rather than a fundamentally different molecular toolkit.

---

### Vernalization Interaction

Photoperiodic flowering pathways frequently interact with **vernalization** (prolonged cold exposure requirement) in facultative and winter-annual species:

- In winter-annual *Arabidopsis* accessions, the floral repressor **FLC (FLOWERING LOCUS C)** blocks *FT* activation regardless of photoperiod until vernalization epigenetically silences *FLC* (via Polycomb-mediated H3K27 trimethylation).
- Only after vernalization-induced *FLC* silencing can the photoperiodic CO–FT pathway effectively promote flowering under inductive long days.

This two-input system ensures flowering occurs only after both a cold winter has passed (vernalization) and day length is increasing (photoperiod), preventing premature flowering in autumn.

---

### Comparative Summary Table

| Component | Role | Pathway Context |
| --- | --- | --- |
| Phytochrome (Pr/Pfr) | Red/far-red photoreceptor; measures light/dark transitions | Input to circadian clock and CO stability |
| Cryptochrome | Blue-light photoreceptor | Stabilizes CO protein in light |
| CONSTANS (CO) | Circadian-clock-controlled transcription factor | Central coincidence-detector node |
| COP1–SPA complex | E3 ubiquitin ligase | Degrades CO in darkness |
| FT (florigen) | Mobile phloem-transported signal protein | Long-distance leaf-to-apex communication |
| FD | bZIP transcription factor at shoot apex | Partners with FT to activate floral genes |
| AP1, LFY | Floral meristem identity genes | Downstream execution of flowering transition |
| FLC | Floral repressor | Silenced by vernalization; gates CO–FT pathway |

**Conclusion**

Photoperiodism enables plants to anticipate seasonal change by measuring night length through the phytochrome system, with the circadian clock providing a temporal reference against which light signals are interpreted (the external coincidence model). This information converges on transcriptional control of CONSTANS, which — when stabilized under the appropriate photoperiod — activates the mobile florigen FT. FT's translocation from leaf to shoot apex and its partnership with FD to trigger floral meristem identity genes exemplifies how a spatially localized perception event (in mature leaves) is translated into a developmental decision at a distant meristem, integrating additional inputs such as vernalization to ensure reproductive timing is robustly matched to favorable environmental conditions.

**Related Topics**

- The circadian clock in plants (central oscillator components: CCA1, LHY, TOC1)
- Vernalization and epigenetic silencing of FLC (Polycomb Repressive Complex 2)
- Florigen transport mechanisms and plasmodesmatal trafficking
- Floral meristem identity genes (LFY, AP1) and the ABC model of flower development
- Comparative photoperiodic pathways in monocots (rice Hd1/Ehd1/Hd3a system)
- Juvenile-to-adult phase transition and miR156/SPL regulatory module
- Thermoperiodism and temperature-flowering interactions