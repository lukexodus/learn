## Vernalization

### Definition and Overview

Vernalization is the acquisition or acceleration of the competence to flower induced by prolonged exposure to cold temperatures, typically experienced during winter. It ensures that flowering is delayed until after a cold period has passed, preventing reproductive commitment before the return of favorable growing conditions (spring), a strategy especially critical in winter-annual and biennial plants growing in temperate climates.

**Key Points**

- Vernalization is distinct from cold acclimation (cold-tolerance induction) and from simple developmental delay caused by low temperature slowing metabolism.
- The vernalized state is mitotically stable — once established in a cell, it is maintained through subsequent cell divisions in that tissue.
- Vernalization is generally not transmitted through meiosis: progeny of a vernalized plant must undergo vernalization again (the epigenetic mark is reset during gametogenesis/embryogenesis in most well-characterized systems).

---

### Distinguishing Vernalization from Related Phenomena

| Phenomenon | Definition | Relationship to Vernalization |
| --- | --- | --- |
| Vernalization | Cold-induced acquisition of flowering competence | The focus of this topic |
| Cold acclimation | Physiological/biochemical adjustment increasing freezing tolerance | Distinct process; can occur concurrently but involves different gene networks (e.g., CBF/DREB pathway) |
| Stratification | Cold/moist treatment breaking seed dormancy | Distinct process affecting germination, not flowering, though some overlap in cold-sensing exists |
| Photoperiodism | Day-length-dependent flowering response | Often interacts with vernalization but is a separate environmental input |

---

### Physiological Characteristics

- **Perception site**: Unlike photoperiodism (perceived in leaves), vernalization is perceived at the **shoot apical meristem** and in actively dividing young leaf primordia, wherever cold-responsive chromatin remodeling can occur.
- **Cold requirement**: Typically requires temperatures in the range of 0–10°C (species- and cultivar-dependent), sustained for a duration ranging from several days to several months.
- **Vernalization saturation**: The degree of flowering acceleration is generally proportional to cold exposure duration up to a saturating point, beyond which additional cold exposure confers no further benefit. [Inference: exact saturation kinetics are species- and even accession-specific]
- **Devernalization**: A brief high-temperature treatment immediately following cold exposure can reverse (devernalize) an incompletely vernalized plant, though fully vernalized plants become resistant to devernalization. [Inference: devernalization susceptibility window varies across species]

---

### Molecular Mechanism in *Arabidopsis thaliana* (Model System)

#### The FLC Repressor

The central regulator of vernalization response in *Arabidopsis* is **FLC (FLOWERING LOCUS C)**, a MADS-box transcription factor that acts as a potent floral repressor.

- Before cold exposure, *FLC* is highly expressed in winter-annual accessions (particularly those carrying active alleles of the upstream activator **FRIGIDA, FRI**), and FLC protein directly binds and represses:
  - **FT (FLOWERING LOCUS T)** — the florigen gene (also central to photoperiodic flowering)
  - **SOC1 (SUPPRESSOR OF OVEREXPRESSION OF CO1)** — a floral integrator gene

Because FLC represses the same florigen pathway used in photoperiodic signaling, vernalization and photoperiodism converge on a shared downstream output: without FLC silencing, elevated FLC continues to block flowering even under otherwise floral-inductive long days.

#### Cold-Induced Epigenetic Silencing

Prolonged cold exposure triggers progressive, quantitative silencing of *FLC* transcription through Polycomb-mediated chromatin modification:

1. Cold exposure induces expression of the long non-coding RNA **COOLAIR** (antisense to *FLC*) and the long non-coding RNA **COLDAIR** (sense-strand, intronic), both of which participate in recruiting chromatin-modifying machinery to the *FLC* locus.
2. **PRC2 (Polycomb Repressive Complex 2)**, containing **VRN2** (a plant-specific PRC2 component) among core subunits, is recruited to *FLC* chromatin, particularly nucleating at a defined region within the first intron termed the **nucleation region**.
3. PRC2 deposits **H3K27me3 (histone H3 lysine 27 trimethylation)**, a repressive chromatin mark, initially at the nucleation region.
4. With increasing duration of cold exposure, H3K27me3 spreads progressively across the entire *FLC* locus in a digital, cell-autonomous, switch-like manner — individual cells transition from an active to a fully silenced *FLC* state, and the proportion of cells with silenced *FLC* increases quantitatively with cold duration (rather than each cell showing a partial, graded reduction).
5. **VIN3 (VERNALIZATION INSENSITIVE 3)**, a PHD-domain protein, is induced specifically by prolonged cold and is required for PRC2 recruitment/nucleation — VIN3 functions as a cold-duration sensor, since its expression requires sustained cold rather than a brief cold pulse.
6. Upon return to warm temperatures, the H3K27me3 mark and associated silenced chromatin state at *FLC* are **mitotically stably maintained** through subsequent cell divisions (a form of cellular memory), even though VIN3 itself is no longer expressed.
7. Stable *FLC* silencing de-represses *FT* and *SOC1*, permitting the photoperiodic pathway to promote flowering once inductive day lengths occur.

$$\text{H3K27me3 coverage at } FLC \propto \text{duration of cold exposure (up to saturation)}$$

```mermaid
flowchart TD
    A[Prolonged cold exposure] --> B[VIN3 induction - cold duration sensor]
    B --> C[COOLAIR and COLDAIR lncRNA expression]
    C --> D[PRC2 recruitment - including VRN2 - to FLC nucleation region]
    D --> E[H3K27me3 deposition, spreading across FLC locus]
    E --> F[Quantitative, cell-autonomous FLC silencing]
    F --> G[Mitotically stable silenced chromatin state maintained after warming]
    G --> H[De-repression of FT and SOC1]
    H --> I[Photoperiodic pathway can now promote flowering]
```

#### Reset in the Next Generation

The H3K27me3 silencing mark at *FLC* is largely erased during embryogenesis/gametogenesis, restoring high *FLC* expression in the resulting seed and seedling — this reset ensures each new generation independently requires its own vernalization exposure, appropriately re-calibrating flowering time to that generation's environmental history rather than inheriting a parental cold "memory" indefinitely. [Inference: the precise developmental window and completeness of resetting can vary by accession and has been an active area of refinement in the literature]

---

### FRIGIDA and Natural Variation

**FRIGIDA (FRI)** is a coiled-coil domain protein that, in winter-annual accessions, upregulates baseline *FLC* expression prior to cold exposure (via promoting active chromatin marks and efficient *FLC* transcription). Natural loss-of-function *fri* alleles are common in rapid-cycling summer-annual *Arabidopsis* accessions, which consequently have low basal *FLC* and flower without requiring vernalization. This FRI–FLC allelic variation is a major contributor to natural flowering-time variation and life-history strategy (winter-annual versus rapid-cycling summer-annual) across *Arabidopsis* ecotypes.

---

### Vernalization in Cereals: A Contrasting Molecular Module

Temperate cereals (wheat, barley) use a distinct but convergent regulatory network:

- **VRN1** (an AP1-like MADS-box gene, not homologous to the FLC-based system) is induced by cold and promotes the transition to reproductive development.
- **VRN2** in cereals (unrelated to the *Arabidopsis* PRC2-subunit VRN2, despite the shared gene name) acts as a floral repressor under long days in the absence of vernalization, and represses **FT1 (the cereal FT ortholog)**.
- Cold exposure induces *VRN1*, which represses *VRN2*, thereby de-repressing *FT1* and permitting flowering under subsequently inductive long days.
- This illustrates **convergent evolution**: cereals and *Arabidopsis* both use vernalization to gate a florigen (FT/FT1) via a repressor, but employ non-homologous molecular components (FLC/PRC2-epigenetic silencing in *Arabidopsis* versus VRN1/VRN2 transcriptional antagonism in cereals) to achieve an analogous physiological outcome. [Inference: the degree of true mechanistic non-homology versus convergent co-option of some shared chromatin machinery continues to be refined in comparative studies]

| Feature | *Arabidopsis* | Temperate Cereals (wheat/barley) |
| --- | --- | --- |
| Central repressor | FLC | VRN2 (cereal-specific, non-PRC2) |
| Cold-induced activator | VIN3 → PRC2/H3K27me3 silencing of FLC | VRN1 (represses VRN2) |
| Florigen gated | FT | FT1 |
| Mechanism class | Epigenetic (Polycomb-mediated chromatin silencing) | Transcriptional repressor antagonism (with some epigenetic contribution) |

---

### Agricultural Relevance

**Example**

Winter wheat cultivars require vernalization (typically several weeks near 0–5°C) and are planted in autumn, flowering the following spring/summer after overwintering. Spring wheat cultivars carry mutations reducing or eliminating the vernalization requirement (weak *VRN2* repression or constitutive *VRN1* expression) and can be planted in spring for flowering the same growing season without a cold requirement. Plant breeders exploit allelic variation at *VRN1/VRN2* loci to develop cultivars suited to specific regional planting calendars and climates.

**Conclusion**

Vernalization allows plants to encode a durable, quantitative memory of winter cold exposure into a stable chromatin state, most thoroughly characterized in *Arabidopsis* as Polycomb-mediated epigenetic silencing of the floral repressor FLC via VIN3-dependent PRC2 recruitment and progressive H3K27me3 spreading. This memory is mitotically stable within the plant's lifetime yet reset each generation, ensuring flowering timing remains responsive to each generation's actual environmental history. The convergent but molecularly distinct VRN1/VRN2 system in cereals demonstrates that multiple evolutionary solutions exist for coupling a florigen-gating mechanism to a cold-sensing input, both converging on the shared downstream FT/florigen pathway that also mediates photoperiodic flowering control.

**Related Topics**

- Polycomb Repressive Complex 2 (PRC2) and histone H3K27 trimethylation in plant development
- Photoperiodism and the CO–FT flowering pathway (interaction with FLC repression)
- Long non-coding RNA regulation (COOLAIR, COLDAIR) of gene expression
- Natural allelic variation at FRIGIDA and FLC across Arabidopsis ecotypes
- Cereal crop flowering-time genetics (VRN1/VRN2/PPD1 loci) and breeding applications
- Cold acclimation and the CBF/DREB transcriptional pathway (contrast with vernalization)
- Epigenetic inheritance and resetting during plant gametogenesis and embryogenesis