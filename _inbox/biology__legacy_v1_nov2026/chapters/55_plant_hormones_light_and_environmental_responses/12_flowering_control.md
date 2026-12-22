## Flowering Control


### Overview

**Flowering control** is the set of genetic and physiological mechanisms by which a plant decides **when** to switch from vegetative growth (making leaves) to reproductive growth (making flowers). This decision is called the **floral transition**. It is irreversible in most plants, so timing matters. Flowering too early wastes resources on a small plant, and flowering too late risks missing the favorable season for pollination and seed set.

Plants cannot move, so they integrate many signals before committing. The main inputs are:

1. **Photoperiod** (day length, sensed in leaves).
2. **Vernalization** (prolonged winter cold).
3. **Ambient temperature** (warmth).
4. **Gibberellin** (a hormone).
5. **Plant age** (developmental maturity).
6. **Autonomous signals** (internal developmental state, independent of day length).
7. **Stress and nutrition** (for example light quality, drought, nutrient status).

These inputs converge on a small set of **floral integrator genes**, mainly *FLOWERING LOCUS T* (*FT*) and *SUPPRESSOR OF OVEREXPRESSION OF CONSTANS 1* (*SOC1*), which then activate **floral meristem identity genes** such as *LEAFY* (*LFY*) and *APETALA1* (*AP1*).

Most molecular detail below comes from the model species *Arabidopsis thaliana*. Where other species differ, this is stated.

### Prerequisite Concepts

We need these ideas first because every later section builds on them.

| Concept | Concise refresher |
| --- | --- |
| Shoot apical meristem (SAM) | A region of dividing, undifferentiated cells at the shoot tip. Vegetatively it produces leaves. After the floral transition it produces an inflorescence and flowers. |
| Transcription factor | A protein that binds DNA and turns genes on or off. |
| Photoperiodism | The ability to measure day (more precisely, night) length. A **long-day plant (LDP)** flowers when nights are short, a **short-day plant (SDP)** when nights are long, and a **day-neutral plant (DNP)** regardless of day length. |
| Circadian clock | An internal oscillator of about 24 hours that is reset by light and temperature. |
| Phloem | Vascular tissue that moves sugars and signals from leaves to the rest of the plant. |
| Florigen | The mobile signal made in leaves under inductive conditions and carried to the apex. Its main component is the **FT protein**. |
| Epigenetic regulation | Heritable changes in gene activity that do not change DNA sequence, such as histone modifications. **Polycomb Repressive Complex 2 (PRC2)** adds the repressive mark H3K27me3 (trimethylation of lysine 27 on histone H3). |
| microRNA (miRNA) | A short RNA of about 21 nucleotides that guides cleavage or translational repression of target mRNAs. |
| Gibberellin (GA) | A plant hormone that promotes elongation and, in several species, flowering. GA acts by destabilizing **DELLA** growth-repressor proteins. |
| Rosette plant | A plant (like Arabidopsis) whose leaves form a basal cluster before the stem elongates (**bolting**). Flowering time is often scored as days to bolting or **rosette leaf number** at bolting. |

### Concrete Starting Point: Why Does Winter Wheat Need Winter?

A farmer who sows **winter wheat** in autumn gets a spring-flowering crop. If the same variety is sown in spring, it grows leaves but flowers very late or not at all. A **spring wheat** variety sown in spring flowers on schedule.

**Example (qualitative)**

| Variety | Sown in autumn (exposed to winter) | Sown in spring (no winter) |
| --- | --- | --- |
| Winter wheat | Flowers the next summer | Flowers very late or fails to flower |
| Spring wheat | May be killed by cold or flowers too early | Flowers normally |

**Output**

The winter variety has a **requirement for cold** that acts as a seasonal memory: the plant "knows" winter has passed. This is **vernalization**. Together with day length (which wheat also senses), it ensures flowering in spring rather than in the first autumn. The same logic, with different genes, operates in Arabidopsis winter-annual accessions.

### Architecture of the Flowering Network

Multiple pathways feed into integrators, and integrators feed into meristem identity genes.

```mermaid
flowchart TD
    PHOTO["Photoperiod pathway: GI, FKF1, CO"] --> FT["FT (florigen), made in leaf phloem"]
    VERN["Vernalization pathway: cold silences FLC"] --> FLC["FLC (repressor of FT and SOC1)"]
    AUTO["Autonomous pathway: FCA, FLD, FVE, FLK"] --> FLC
    FLC -. represses .-> FT
    FLC -. represses .-> SOC1["SOC1 (integrator at apex)"]
    TEMP["Ambient temperature: SVP, FLM, PIF4"] --> FT
    TEMP --> SOC1
    GA["Gibberellin pathway"] --> SOC1
    GA --> LFY["LFY"]
    AGE["Age pathway: miR156, SPLs, miR172"] --> SOC1
    AGE --> AP2["AP2-like repressors"]
    FT --> FD["FT moves to apex, binds FD"]
    FD --> SOC1
    FD --> AP1["AP1, FUL"]
    SOC1 --> LFY
    LFY --> AP1
    AP1 --> FLOWER["Floral meristem identity, flower development"]
```

**Key Points**

- Pathways are **partly redundant**, so a plant that fails one pathway can often still flower, but later.
- **FLC** is a major brake that holds *FT* and *SOC1* down until the plant has experienced winter.
- **FT** (leaf) and **SOC1** (apex) are called integrators because many inputs converge on them.

### Pathway 1: Photoperiod

Photoperiod is covered in detail as its own topic. This is the summary needed to understand the full network.

- **Sensing site:** leaves.
- **Core module (Arabidopsis, LDP):** The clock and **GIGANTEA (GI)** with the blue-light F-box protein **FKF1** degrade **CDF** repressors in the afternoon, which allows *CONSTANS (CO)* mRNA to peak late in the day. In long days this coincides with light, which stabilizes CO protein through cryptochromes and phyA (inhibiting the **COP1/SPA** ubiquitin ligase). In short days, CO is degraded in the dark.
- **Output:** CO binds the *FT* promoter (with NF-Y proteins) and activates *FT* in **phloem companion cells**. FT protein travels through the phloem to the shoot apex.
- **At the apex:** FT binds the bZIP transcription factor **FD** (with 14-3-3 proteins as bridges in the florigen activation complex). This activates *SOC1*, *FUL*, *AP1* and *LFY*.
- **Other species:** In rice (SDP), the CO ortholog *Hd1* promotes the FT ortholog *Hd3a* in short days and represses it in long days, and a second pathway through *Ehd1* operates independently. In tomato (DNP), a florigen-like gene *SFT* acts, while *SP* (an antiflorigen) opposes it.

### Pathway 2: Vernalization

**Vernalization** is the acquisition of competence to flower after prolonged cold. It does not directly cause flowering, because flowering itself occurs later, once temperatures and day length permit.

#### The FLC Repressor

In winter-annual Arabidopsis accessions, the gene ***FLOWERING LOCUS C (FLC)*** encodes a MADS-box transcription factor that represses *FT* (in leaves) and *SOC1* (at the apex). The activity of *FLC* is set by upstream genes. The **FRIGIDA (FRI)** complex promotes high *FLC* expression, which is why plants carrying active *FRI* need vernalization. Many rapid-cycling lab accessions have a loss-of-function *FRI* allele or a weak *FLC* allele, so they flower without cold.

#### Cold-Induced Epigenetic Silencing

Cold shuts *FLC* off in a way that is **remembered** after the cold ends. A simplified model of the steps:

1. **Cold sensing.** Prolonged cold induces a long non-coding RNA called **COOLAIR** (antisense to *FLC*) and then **COLDAIR** and **COLDWRAP** (intronic non-coding RNAs). Their exact roles are still under study [Unverified: the relative contribution of each non-coding RNA is debated].
2. **VIN3 induction.** The gene *VERNALIZATION INSENSITIVE 3 (VIN3)* is induced only after a prolonged period of cold (several weeks). VIN3 is a PHD-domain protein that joins the PRC2 complex.
3. **Chromatin modification.** The VIN3-containing **PHD-PRC2** complex deposits **H3K27me3** across the *FLC* locus, first at a nucleation region and then spreading across the gene when temperatures rise again.
4. **Stable memory.** After return to warmth, H3K27me3 remains on *FLC* and *FLC* stays off for the rest of the plant's life (it is **mitotically stable**). **VERNALIZATION 2 (VRN2)**, a PRC2 subunit, and **VRN1** (a DNA-binding protein) contribute to maintaining silencing.
5. **Reset in the next generation.** During seed development *FLC* is reactivated (an epigenetic reset), so each generation requires its own winter.

**Example (qualitative)**

| Weeks at 4 °C | *VIN3* expression | *FLC* level after return to warmth | Flowering (long days) |
| --- | --- | --- | --- |
| 0 | Low | High | Very late |
| 2 | Rising | Still high | Late |
| 6 | High | Low and stable | Earlier |
| 10 | High | Very low and stable | Earliest |

**Output**

Longer cold produces progressively greater and more stable *FLC* silencing, so the effect is **quantitative** and cumulative. The numbers of weeks above are illustrative. Real values differ among accessions and growth conditions.

#### Cereals Use Different Genes

Winter wheat and barley also require vernalization, but the main players are **VRN1**, **VRN2** and **VRN3** (VRN3 is an *FT* ortholog), which are unrelated in sequence to the Arabidopsis genes of similar names. In cereals, vernalization **induces *VRN1*** (a MADS-box gene of the *AP1* family) and **represses *VRN2*** (a floral repressor), which then allows *VRN3/FT1* expression in long days. This is an example of **convergent evolution** of a similar physiological outcome using different molecular components [Inference, based on phylogenetic and functional comparison].

### Pathway 3: Autonomous Pathway

The **autonomous pathway** promotes flowering independently of day length by **lowering *FLC* levels**. Mutants such as *fca*, *fpa*, *fve*, *flk*, *flowering locus d* (*fld*) and *luminidependens* (*ld*) flower late under both long and short days. Late flowering of these mutants is **corrected by vernalization**, because cold silences *FLC* by another route.

**Example (qualitative)**

| Genotype | Flowering in LD without cold | Effect of vernalization |
| --- | --- | --- |
| Wild type (rapid-cycling) | Early | Little change |
| Autonomous-pathway mutant | Late | Strongly accelerates flowering |
| Autonomous mutant + *flc* null | Early | None needed |

**Output**

The pattern suggests the late-flowering phenotype of autonomous mutants comes mainly from excess *FLC*. The *flc* null suppresses the defect, consistent with *FLC* acting downstream of the autonomous genes.

Many autonomous-pathway proteins are involved in **RNA processing** (for example the RNA-binding proteins FCA, FPA and FLK) and **chromatin modification** (for example the histone demethylase FLD and the deacetylase-associated FVE). They reduce *FLC* transcription through several mechanisms, some involving processing of the antisense transcript.

### Pathway 4: Gibberellin

- In Arabidopsis, **GA is essential for flowering in short days**, where photoperiod induction is weak. GA-deficient mutants such as *ga1-3* fail to flower in short days.
- GA promotes flowering by degrading **DELLA** proteins, which repress *SOC1* and *LFY* and other positive regulators. Without DELLA, SPL transcription factors and other proteins act freely.
- GA acts both at the apex (*SOC1*, *LFY* promoter, via GA-responsive elements) and in leaves.
- **Species vary.** In many LDPs, exogenous GA can substitute for long days (bolting and sometimes flowering). In some perennial and woody plants and some fruit trees, GA **inhibits** flowering, so it is not a universal promoter.

### Pathway 5: Ambient Temperature

**Ambient temperature** is distinct from vernalization. It refers to moderate differences (for example 16 °C versus 23 °C) experienced during growth.

- **Warm temperatures accelerate flowering** of Arabidopsis in many conditions, especially in short days. A key route involves **PIF4** (a phytochrome-interacting transcription factor), which promotes *FT* at warm temperature.
- **SHORT VEGETATIVE PHASE (SVP)** and **FLOWERING LOCUS M (FLM)** form a repressor complex that holds back *FT* and *SOC1* at low temperature. Warm temperature reduces SVP protein stability and shifts *FLM* splicing toward isoforms that do not support repression [Established in Arabidopsis; the precise contribution of each splice variant is still being refined].
- Warm temperature also shifts the phyB Pfr/Pr balance (phyB acts as a thermosensor through thermal reversion), and a chromatin component (the histone variant H2A.Z) contributes to temperature-responsive gene expression.

### Pathway 6: Age

Flowering competence increases as a plant matures, even under non-inductive conditions. The **age pathway** is controlled by two opposing microRNAs.

- **miR156** is high in young plants and decreases with age. It silences **SPL** (SQUAMOSA PROMOTER BINDING PROTEIN-LIKE) transcription factor mRNAs.
- As miR156 declines, SPL protein levels rise. SPLs activate *SOC1*, *FUL*, *AP1*, *LFY* and **miR172**.
- **miR172** rises with age and silences **AP2-like** floral repressors (for example *AP2*, *TOE1*, *TOE2*, *SMZ*, *SNZ*) that otherwise repress *FT*.

$$\text{high miR156} \Rightarrow \text{low SPL} \Rightarrow \text{juvenile (non-flowering)} \qquad \text{low miR156} \Rightarrow \text{high SPL} \Rightarrow \text{adult (flowering-competent)}$$

The age pathway sets a **juvenile phase** during which plants cannot flower even under inductive conditions. In trees this phase can last years, while in Arabidopsis it is short. Sugar signals (such as trehalose-6-phosphate) also feed into the age pathway and link carbohydrate status to flowering [Established in Arabidopsis; generality is still being tested].

### Integrators and Meristem Identity Genes

#### Floral Integrators

| Gene | Site | Function |
| --- | --- | --- |
| *FT* | Leaf phloem companion cells | Produces mobile florigen. Target of photoperiod, ambient temperature, vernalization (via FLC) and other signals. |
| *TSF* (TWIN SISTER OF FT) | Leaf phloem | A close homolog of *FT*. Contributes particularly under warm temperature and short days. |
| *SOC1* | Shoot apex (and leaves) | Integrates FT/FD, GA, age and FLC signals. Activates *LFY* and represses floral repressors. |
| *FD* | Shoot apex | bZIP partner of FT. Directs the complex to target genes. |

#### From Integration to Floral Meristem Identity

1. FT–FD and SOC1 and SPL proteins activate ***LFY*** and ***AP1*** (and *FUL*).
2. **LFY** is a pioneer-type transcription factor that binds to many floral target genes and helps open chromatin. LFY and AP1 reinforce each other, creating a **positive feedback loop** that locks in the floral fate.
3. **AP1** and **CAULIFLOWER (CAL)** specify that the new meristem is a **floral meristem**, in part by repressing **TFL1**.
4. **TFL1** (TERMINAL FLOWER 1), a close relative of FT, acts as an **antiflorigen** that maintains the inflorescence meristem in an indeterminate state. The FT/TFL1 balance helps set meristem fate and inflorescence architecture.
5. Once a floral meristem is established, the **ABC(E) genes** (a separate topic) specify the whole-flower organs.

**Key Points**

- Positive feedback (LFY ⇄ AP1) makes the floral transition effectively **irreversible**.
- FT and TFL1 are structurally similar but have opposing effects, which is a recurring theme in flowering control.

### FT as the Central Mobile Signal

The grafting experiments of Chailakhyan (1930s) established a graft-transmissible **florigen**. Evidence since the 2000s indicates that **FT protein** is its principal component in Arabidopsis, rice, tomato, cucurbits and other species. Reported steps:

1. *FT* mRNA is produced in leaf phloem companion cells.
2. FT protein enters the sieve elements and moves to the shoot apex. In Arabidopsis, a protein called **FTIP1** (FT-interacting protein 1) at the endoplasmic reticulum assists loading.
3. At the apex, FT forms a complex with **FD** and **14-3-3** proteins, and drives floral gene expression.

Some evidence suggests additional mobile factors (for example sugars and certain RNAs) may modulate the response in some species [Unverified].

### Flowering Control Across Plant Groups

| Group | Example | Dominant controls | Notes |
| --- | --- | --- | --- |
| Rosette LDP | Arabidopsis | Photoperiod (CO–FT), FLC/vernalization, GA, age | Best-understood model |
| SDP crop | Rice | *Hd1*, *Ehd1*, *Ghd7*, *Hd3a*, *RFT1* | *Ghd7* and *Hd1* allelic variation adapts rice to latitude |
| Temperate cereals | Wheat, barley | *VRN1/2/3*, *PPD1* (photoperiod), *EPS* (earliness) | Vernalization + long-day acceleration |
| Day-neutral | Tomato | *SFT*, *SP*, plant age and developmental programs | Flowering is regulated by developmental signals, not by day length |
| Legume | Soybean | *E1*, *E2* (GI ortholog), *FT2a*, *FT5a* | Photoperiod sensitivity used by breeders for latitude adaptation |
| Perennial | Arabidopsis *halleri*, poplar, fruit trees | Seasonal *FLC*-like cycles, FT-like genes, juvenile phase | Flowering can recur over years. Juvenility can be long |

**Maize** flowering is largely controlled by the **autonomous and age-related** pathways and by genes such as *ZCN8* (an FT-like gene) and *Indeterminate1* (*Id1*) [Established in maize, though details differ from Arabidopsis].

### Applications in Agriculture and Horticulture

- **Breeding for latitude adaptation:** Selection of alleles of photoperiod and vernalization genes (for example *Hd1*, *Ghd7* in rice, *Ppd-D1* and *Vrn-A1* in wheat, *E1* to *E4* in soybean) allows a crop to be grown in new regions.
- **Controlled-environment horticulture:** Chrysanthemum, poinsettia and many ornamentals are scheduled by manipulating day length (night-break lighting, blackout curtains) and temperature.
- **Vernalization treatment:** Seeds or bulbs are chilled to induce flowering (for example tulip bulbs, some biennial vegetables). In leafy crops such as cabbage or sugar beet, bolting (premature flowering) is undesirable, so breeders select against it.
- **Accelerated breeding ("speed breeding"):** Extended photoperiod and optimized temperature produce several generations per year in wheat, barley and other crops [Established; protocols vary by species].
- **Genome editing:** Editing flowering-time genes (for example *FT* family members) has been used to adjust flowering time and plant architecture in some crops [Established in several species; outcomes are context-dependent].

### Experimental Approaches

#### Scoring Flowering Time

**Example (typical protocol for Arabidopsis, adapt to equipment)**

1. Sow seeds on soil or 0.5× MS agar, stratify at 4 °C for 2–4 days in the dark.
2. Grow plants in a chamber at about 22 °C under long days (16 h light / 8 h dark) or short days (8 h light / 16 h dark), at about 100–150 µmol m⁻² s⁻¹.
3. Record the **date of bolting** (stem about 1 cm) and **count rosette leaves** at that time. Use at least 12–20 plants per genotype and condition.
4. Calculate the mean and standard error, and compare genotypes by a statistical test such as ANOVA.

**Output (qualitative expected pattern)**

| Genotype | LD flowering | SD flowering | Comment |
| --- | --- | --- | --- |
| Wild type (Col-0, rapid-cycling) | Early | Late | Normal photoperiod response |
| *ft* | Late | Late | Loss of integrator |
| *co* | Late in LD | Late | Loss of photoperiod promotion |
| *flc* | Early | Early | No floral repressor |
| *FRI* (active) with *FLC* (active), no cold | Very late | Very late | Winter-annual behavior |
| Same, after vernalization | Early | Early (moderate) | *FLC* silenced |
| *soc1* | Slightly late | Late | Partly redundant |
| *35S::FT* | Very early | Very early | Overexpression bypasses day length |

Magnitudes depend on accession, light, temperature and stage. This table indicates direction only.

#### Calculating Flowering Time Differences

Rosette leaf number at flowering is commonly used as a measure of how much vegetative growth preceded the transition.

**Example (illustrative data)**

| Genotype | Condition | Mean rosette leaves (n = 15) |
| --- | --- | --- |
| Col-0 | LD | 12 |
| Col-0 | SD | 45 |
| *ft-10* | LD | 28 |

The **photoperiod response ratio** is

$$\text{response ratio} = \frac{\text{leaf number in SD}}{\text{leaf number in LD}} = \frac{45}{12} = 3.75$$

**Output**

A ratio well above 1 indicates strong photoperiod sensitivity. A mutant with a ratio near 1 (for example, if *ft-10* had 40 leaves in LD and 45 in SD, $45/40 = 1.1$) would be considered photoperiod-insensitive in this sense. The numbers are hypothetical.

#### Molecular and Genetic Tools

- **Gene expression:** qRT-PCR time courses for *FT*, *SOC1*, *FLC*, *LFY*, *AP1* at defined zeitgeber times. Reporter lines such as *FT::GUS* or *FLC::LUC*.
- **Chromatin analysis:** Chromatin immunoprecipitation (ChIP) for H3K27me3 and PRC2 components at *FLC*.
- **Protein interactions:** Yeast two-hybrid, co-immunoprecipitation and bimolecular fluorescence complementation (BiFC) for FT–FD–14-3-3 and CO–NF-Y.
- **Grafting:** Reciprocal grafts between wild type and mutant plants test mobility of florigen.
- **Genetics:** Mutant screens for early- and late-flowering phenotypes, natural variation analysis (QTL and GWAS) across accessions.
- **Genome engineering:** CRISPR/Cas9 knockouts of flowering regulators.

### Worked Examples

#### Example 1: Predicting a Winter Annual

An Arabidopsis accession with active *FRI* and active *FLC* is grown in long days at 22 °C without cold exposure.

**Output:** *FLC* stays high and represses *FT* and *SOC1*, so flowering is very late. After 6–10 weeks of cold (for example 4 °C) followed by return to warmth, *FLC* is silenced stably, and flowering is accelerated. This matches the winter-annual strategy.

#### Example 2: Interpreting a Mutant

A late-flowering mutant in long days is corrected by 8 weeks of vernalization but not by GA.

**Output:** The vernalization rescue suggests that *FLC* is too high, which is characteristic of an **autonomous-pathway** defect. Lack of GA rescue argues against a GA-deficiency defect.

#### Example 3: Short-Day Flowering of Arabidopsis

A GA biosynthesis mutant (*ga1-3*) is grown in short days.

**Output:** It fails to flower, because in short days photoperiod induction is weak and GA is needed to activate *SOC1* and *LFY* (via DELLA degradation). Exogenous GA application restores flowering.

#### Example 4: Age Pathway Manipulation

A transgenic plant overexpresses miR156 (reducing SPL levels).

**Output:** The plant stays vegetative longer and produces more leaves. Flowering is delayed under both long and short days, consistent with extended juvenility.

#### Example 5: Using Night Breaks in Horticulture

A grower wants to keep chrysanthemum vegetative through autumn.

**Output:** Chrysanthemum is an SDP, so extending the effective day or giving a night break (for example 1–2 h of light in the middle of the night) prevents perception of a long night, thereby delaying flowering. Conditions vary by cultivar.

### Checkpoints

Try answering each before reading the answer.

1. **Name the two main floral integrator genes and where each acts.**

   *Answer:* *FT* (made in leaf phloem, protein moves to apex) and *SOC1* (acts at the shoot apex).
2. **Why does a winter-annual Arabidopsis not flower in its first autumn?**

   *Answer:* High *FLC* represses *FT* and *SOC1* until winter cold silences *FLC*.
3. **What makes the effect of vernalization "remembered"?**

   *Answer:* PRC2 deposits stable H3K27me3 on the *FLC* locus, keeping it off after the cold ends.
4. **How do mutants of the autonomous pathway behave?**

   *Answer:* They flower late in both long and short days because *FLC* is too high, and vernalization corrects the defect.
5. **What is the role of miR156 and miR172 in flowering?**

   *Answer:* miR156 declines with age, releasing SPL transcription factors that promote flowering. miR172 rises with age and silences AP2-like floral repressors.
6. **How does the FT/TFL1 balance affect the shoot meristem?**

   *Answer:* FT promotes the floral transition, while TFL1 maintains inflorescence meristem indeterminacy, so the ratio influences meristem fate.
7. **Why is the LFY–AP1 feedback loop important?**

   *Answer:* It reinforces floral identity, making the floral transition effectively irreversible.

If any answer felt unclear, go back to its prerequisite: epigenetics for questions 2–3, photoperiodism for questions 1–2, microRNAs for question 5.

### Common Misconceptions

- **"Vernalization causes flowering."** It confers **competence** to flower by silencing *FLC*. Flowering itself still requires other conditions such as appropriate day length and temperature.
- **"Florigen is a small hormone."** In many species, the main florigen is the **FT protein**, about 20 kDa, although other mobile factors may modulate its action [Unverified for non-FT components].
- **"One master switch controls flowering."** Flowering is controlled by a **network** of partly redundant pathways, with integrators as convergence points.
- **"The same genes control flowering in all plants."** Core components such as FT-like genes are widely conserved, but vernalization genes differ between Arabidopsis (*FLC*) and cereals (*VRN1/2/3*), and day-neutral species such as tomato rely more on developmental cues.
- **"Gibberellin always promotes flowering."** This holds in Arabidopsis (especially in short days) and some LDPs, but GA can inhibit flowering in other plants such as many woody perennials.
- **"Cold makes plants flower in the cold."** In winter annuals, flowering normally occurs after winter, once warmth and longer days return.

### Conclusion

Flowering control combines environmental and internal signals into a single decision. Photoperiod acts through the CO–FT module in leaves, vernalization silences the *FLC* repressor epigenetically, and the autonomous, ambient-temperature, gibberellin and age pathways add further inputs. These converge on the integrators *FT* and *SOC1*, which activate *LFY* and *AP1* to establish floral meristem identity. Mutants, natural variation and crop breeding have shown that tuning the sensitivity of individual pathways shifts flowering time, which is why this network is central to adapting plants to different climates.

**Key Points**

- The floral transition integrates photoperiod, vernalization, ambient temperature, gibberellin, age and autonomous signals.
- *FT* (florigen, from leaves) and *SOC1* (apex) are the main integrators.
- *FLC* is a central floral repressor, which is stably silenced by cold through PRC2-mediated H3K27me3.
- The miR156/SPL and miR172/AP2-like modules encode plant age.
- *LFY* and *AP1* establish floral meristem identity through a positive feedback loop.
- Core components are conserved across species, but pathway wiring differs, as in rice, cereals and tomato.

**Related Topics**

- Photoperiodism and the CONSTANS–FT module
- Vernalization and Polycomb-mediated epigenetic memory
- Floral organ identity and the ABC(E) model
- Gibberellin signaling and DELLA proteins
- MicroRNA regulation in plant development (miR156, miR172)
- Phytochrome, cryptochrome and phototropin photoreceptors
- Circadian clock components and entrainment
- Shoot apical meristem maintenance (WUSCHEL–CLAVATA)
- Crop adaptation through flowering-time genes
- Phloem transport and long-distance signaling