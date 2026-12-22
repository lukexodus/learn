## Vernalization


### Overview

**Vernalization** is the acquisition or acceleration of the ability to flower after a prolonged exposure to cold, typically the cold of winter. The term comes from the Latin *vernus* ("of spring"), and it was introduced in the 1930s by Trofim Lysenko to describe the conversion of winter cereals into spring-behaving plants by chilling the germinating seeds. Lysenko's later political and pseudoscientific claims are unrelated to the physiological phenomenon, which has been confirmed and molecularly dissected in many species.

Vernalization has four defining features:

1. **It confers competence, not flowering itself.** Cold does not usually trigger flower formation directly. It removes a block so that flowering can occur later under suitable conditions such as warmth and long days.
2. **It is quantitative.** Longer cold exposure produces a stronger effect, up to a saturation point.
3. **It is perceived at the shoot apex and in other dividing tissues**, not only in leaves. Meristems and germinating embryos are cold-responsive.
4. **It is remembered.** The cold experience persists through many cell divisions after temperatures rise (**mitotic stability**), but it is erased (**reset**) in the next generation.

Most molecular detail below comes from *Arabidopsis thaliana*. Cereals (wheat, barley) are covered separately because their vernalization genes are unrelated. Other lineages, such as the Brassicaceae relative *Arabis alpina* (a perennial) and sugar beet, add further variations.

### Prerequisite Concepts

We need these ideas first because the molecular mechanism builds directly on them.

| Concept | Concise refresher |
| --- | --- |
| Floral transition | The switch of the shoot apical meristem from producing leaves to producing an inflorescence and flowers. |
| Winter annual vs. summer annual | A **winter annual** germinates in autumn, overwinters as a rosette and flowers in spring. A **summer annual** completes its cycle within one growing season without a cold requirement. A **biennial** grows vegetatively in year one, then flowers in year two after winter. |
| Transcription factor | A protein that binds DNA and turns genes on or off. A **MADS-box** protein is a transcription factor family that includes many floral regulators. |
| Chromatin and histones | DNA is wrapped around histone proteins. Chemical tags on histone tails alter gene activity. **H3K27me3** (trimethylation of lysine 27 on histone H3) is a repressive mark. **H3K36me3** and **H3K4me3** are generally associated with active genes. |
| Polycomb Repressive Complex 2 (PRC2) | A protein complex that adds H3K27me3 and thereby silences genes. The catalytic subunit is an E(z)-type methyltransferase (CURLY LEAF, SWINGER and MEDEA in Arabidopsis). |
| Epigenetic memory | A gene state (on or off) that is copied through cell division without a change in DNA sequence. |
| Non-coding RNA | An RNA that is not translated into protein but can regulate genes. **Antisense** RNA is transcribed from the opposite strand of a gene. |
| Photoperiodism and FT | Plants measure day length. In leaves, inductive conditions produce **FLOWERING LOCUS T (FT)**, a mobile protein (florigen) that moves to the shoot apex and promotes flowering. |
| Integrator genes | *FT* and *SOC1* receive input from several flowering pathways and activate floral meristem identity genes such as *LFY* and *AP1*. |

### Concrete Starting Point: Winter Rye and Winter Wheat

Farmers had long known that autumn-sown cereals flowered the following summer while the same varieties sown in spring flowered late or not at all. In the early 20th century, Gustav Gassner showed that **chilling germinating seeds** could make winter cereals flower from a spring sowing.

**Example (qualitative)**

| Plant | Treatment | Outcome |
| --- | --- | --- |
| Winter wheat | Sown in autumn, winter outdoors | Flowers the next summer |
| Winter wheat | Sown in spring, no cold | Remains vegetative or flowers very late |
| Winter wheat | Seeds moistened and chilled for several weeks, then sown in spring | Flowers on a near-normal schedule |
| Spring wheat | Sown in spring | Flowers normally, no cold needed |

**Output**

The cold requirement is an adaptive **seasonal timer**. It prevents flowering in the first autumn (when the seedling is too small and winter would kill the flowers) and allows flowering after winter. The result demonstrated that cold exposure can be applied to seeds and that its effect persists for months.

### Vernalization Responses in Plants: Key Physiological Features

| Feature | Description |
| --- | --- |
| **Temperature range** | The effective range is typically around 0–10 °C, with an optimum near 1–7 °C in many species. Temperatures well below freezing or well above about 12–15 °C are less effective. Exact values vary by species and accession. |
| **Duration** | Typically weeks (for example 4–12 weeks in many Arabidopsis accessions, 6–8 weeks in many winter wheats). A longer duration gives a stronger effect until saturation. |
| **Perception site** | The apical meristem and other actively dividing cells. Cooling only the shoot tip can be sufficient in several species, while cooling the leaves alone is not. |
| **Stage** | Many species can be vernalized as imbibed seeds, others only as young plants. Some (for example biennial sugar beet, celery) require the plant to reach a minimum size or age first. |
| **Devernalization** | A period of high temperature (for example 30 °C or more) shortly after cold can partly or fully reverse the effect, if the cold exposure was short and not yet stable. Longer cold produces a more stable state. |
| **Memory** | Persistence through mitosis, but not through meiosis. |
| **Interaction with photoperiod** | Vernalization is often required for competence, but long days (in LDPs) then provide the inductive signal. |

### Natural Variation and Life-History Strategies

Not all plants need vernalization, and differences among accessions or varieties are used in breeding.

| Strategy | Behavior | Example |
| --- | --- | --- |
| **Winter annual** | Obligate or strong vernalization requirement | Many Arabidopsis accessions from northern latitudes, winter cereals |
| **Rapid-cycling annual** | No cold requirement | Laboratory accessions such as Col-0 and Ler (due to weak or non-functional alleles of *FRI* or *FLC*) |
| **Biennial** | Vegetative in first year, flowers after winter | Sugar beet, carrot, cabbage |
| **Perennial** | Flowers over multiple years, with **seasonal** silencing and reactivation of the repressor | *Arabis alpina*, *Arabidopsis halleri*, many bulbs and trees |

Natural variation in *FRI* and *FLC* contributes substantially to differences in flowering time among Arabidopsis accessions [Established by quantitative genetics and functional studies]. The adaptive significance is that the cold requirement matches the growing season at each latitude and altitude.

### Molecular Mechanism in Arabidopsis

#### Core Regulators

| Gene or component | Role |
| --- | --- |
| ***FLC* (FLOWERING LOCUS C)** | MADS-box transcription factor that represses flowering. Binds to *FT* (leaf) and *SOC1* and *FD* (apex) and lowers their expression. This is the main target of vernalization. |
| ***FRI* (FRIGIDA)** | Scaffold of a complex (FRI-C) that promotes *FLC* transcription. Active *FRI* gives high *FLC* and a vernalization requirement. |
| **Autonomous pathway genes** (*FCA*, *FPA*, *FLD*, *FVE*, *FLK*, *FY*, *LD*) | Reduce *FLC* expression, which is why these mutants flower late but respond to cold. |
| ***VIN3* (VERNALIZATION INSENSITIVE 3)** | PHD-finger protein induced by prolonged cold. Part of the PHD-PRC2 complex. |
| ***VRN2*** | Plant homolog of Polycomb Suppressor of zeste 12 (Su(z)12), a PRC2 subunit. Required for maintaining silencing of *FLC*. |
| ***VRN1*** | Plant-specific B3-domain DNA-binding protein, required for maintaining *FLC* repression after the cold. (Not related to the cereal *VRN1*.) |
| **VRN5 / VEL1** (VIN3-LIKE) | PHD proteins related to VIN3 that are part of the PHD-PRC2 complex. |
| ***COOLAIR*, *COLDAIR*, *COLDWRAP*** | Long non-coding RNAs transcribed from the *FLC* locus. |
| **PRC2 core** | CLF (E(z)-type methyltransferase), FIE, MSI1 and VRN2/EMF2 proteins. |
| **Histone modifiers and chromatin readers** | Examples include the histone demethylase FLD, the reader LHP1 (LIKE HETEROCHROMATIN PROTEIN 1) and the writers of active marks (H3K4me3 and H3K36me3 at *FLC* in non-cold conditions). |

#### Step-by-Step Model

The model below is widely accepted in outline, though several details remain active research.

1. **Before cold:** In plants with active *FRI*, the **FRI complex** recruits transcription machinery and active chromatin modifiers. *FLC* is expressed at a high level, with active histone marks (H3K4me3, H3K36me3) over the gene. FLC protein represses *FT* and *SOC1*, so flowering is blocked.
2. **Early cold response (hours to days):** Cold rapidly induces **COOLAIR**, a set of antisense transcripts, and *FLC* sense transcription starts to decrease. The antisense transcription is associated with removal of active marks, through interaction with the autonomous pathway factors and histone demethylation, although the full mechanism is still under study [Unverified: the relative contributions of *COOLAIR* transcription versus the RNA molecule itself remain debated].
3. **Cold duration sensing (weeks):** *VIN3* expression rises only after several weeks of cold. Its level reflects accumulated cold exposure, so VIN3 acts as a **cold-duration counter**. Related *VIL* genes are also needed.
4. **Nucleation of silencing:** The PHD-PRC2 complex (including VIN3, VRN5/VEL1 and the PRC2 core) is recruited to a nucleation region near the first exon/intron of *FLC* and deposits **H3K27me3**. Cis-acting DNA elements and the non-coding RNA *COLDAIR* have been implicated in recruiting PRC2 [Unverified: the precise role of *COLDAIR* is contested].
5. **Return to warmth (spreading):** After the cold ends, H3K27me3 spreads across the entire *FLC* gene body in a manner dependent on PRC2 and LHP1 (a reader of H3K27me3). This produces a stable repressive chromatin state that persists as the plant grows.
6. **Mitotic memory:** In each cell, the *FLC* locus is switched to a digital OFF state. A cell that has been silenced keeps it through DNA replication. VRN2-PRC2 and LHP1 help copy the mark onto new histones.
7. **Release from repression:** With *FLC* silenced, *FT* and *SOC1* can be activated by long-day signals (CO), gibberellin and other inputs. The plant flowers.
8. **Resetting in the next generation:** During gametogenesis and early embryogenesis, *FLC* is reactivated and its H3K27me3 is erased, so offspring again require cold. Reactivation involves factors such as the FRI complex, histone demethylases (for example ELF6) and other proteins [Established in Arabidopsis; the full set of players is still being worked out].

```mermaid
flowchart TD
    A["Before cold: FRI complex + active histone marks, FLC high"] --> B["FLC protein represses FT and SOC1: vegetative growth"]
    A --> C["Prolonged cold begins"]
    C --> D["COOLAIR antisense RNA induced, FLC transcription falls"]
    C --> E["VIN3 induced after weeks (cold-duration counter)"]
    E --> F["PHD-PRC2 complex (VIN3, VRN5/VEL1, CLF, VRN2) nucleates H3K27me3 at FLC"]
    D --> F
    F --> G["Return to warmth: H3K27me3 spreads across FLC (LHP1, PRC2)"]
    G --> H["FLC stably OFF through mitosis (epigenetic memory)"]
    H --> I["FT and SOC1 derepressed: competence to flower"]
    I --> J["Long days, GA, age signals: flowering"]
    J --> K["Gametogenesis and embryogenesis: FLC reactivated (reset)"]
    K --> A
```

**Key Points**

- Vernalization is a **chromatin-based epigenetic switch** at one gene (*FLC*) in Arabidopsis.
- Cold has **two molecular stages**: transient transcriptional shutdown (COOLAIR and related events) and Polycomb-mediated stable silencing (H3K27me3).
- Memory is erased each generation, so the epigenetic state is **not** transmitted to offspring in the normal course of events.

#### Digital Memory in Single Cells

In individual cells, *FLC* is either fully ON or fully OFF. This was shown with fluorescent reporters of *FLC* in root cells. With increasing duration of cold, a larger **fraction of cells** switches to OFF, and the whole-plant *FLC* level declines gradually as a population average. This is described as a **digital (cell-autonomous) switch with a quantitative population response** [Established by single-cell imaging in Arabidopsis].

**Example (illustrative numbers)**

Assume the fraction of cells with *FLC* OFF after $t$ weeks of cold is approximated by a saturating curve:

$$f(t) = 1 - e^{-kt}$$

with $k = 0.25\ \text{week}^{-1}$.

| Weeks of cold $t$ | $f(t) = 1 - e^{-0.25\,t}$ |
| --- | --- |
| 2 | $1 - e^{-0.5} \approx 0.39$ |
| 4 | $1 - e^{-1.0} \approx 0.63$ |
| 8 | $1 - e^{-2.0} \approx 0.86$ |
| 12 | $1 - e^{-3.0} \approx 0.95$ |

**Output**

After 4 weeks, about 63% of cells have silenced *FLC*, and after 12 weeks about 95%. If the population-average *FLC* mRNA is proportional to the fraction of cells ON, then $\text{FLC}_{\text{rel}}(t) = 1 - f(t) = e^{-kt}$. The first-order model and the value of $k$ are illustrative simplifications for teaching. Real kinetics depend on accession, temperature and cold-sensing steps, and are more complex.

#### Temperature Dependence (Quantitative Treatment)

Vernalization is most effective at moderate cold, so effectiveness vs. temperature is a bell-shaped curve. A simple conceptual **effective vernalization unit** is the product of time and a temperature weighting function:

$$V = \sum_{i} w(T_i)\,\Delta t_i$$

where $w(T)$ is a weight between 0 and 1 (highest near the optimum, near 0 outside the effective range) and $\Delta t_i$ is the time spent at temperature $T_i$. This approach is used in crop models to predict flowering time under field temperatures. The shape of $w(T)$ and its parameters must be fitted for each species and variety.

**Example (illustrative weights)**

| Temperature | Weight $w$ |
| --- | --- |
| Below −2 °C | 0 |
| 0–2 °C | 0.6 |
| 3–6 °C | 1.0 |
| 7–9 °C | 0.6 |
| 10–12 °C | 0.2 |
| Above 15 °C | 0 |

A plant experiences 14 days at 4 °C (weight 1.0), 14 days at 8 °C (weight 0.6) and 14 days at 20 °C (weight 0).

$$V = 14(1.0) + 14(0.6) + 14(0) = 22.4\ \text{effective days}$$

**Output**

The plant has accumulated 22.4 effective vernalization days. If the species requires about 40 effective days, it is not yet vernalized, and the plant needs more cold. The weights and the 40-day requirement are hypothetical.

### Vernalization in Cereals

Wheat, barley and other temperate cereals also require vernalization, but with a different set of genes. The names overlap with the Arabidopsis genes by historical accident and should not be confused.

| Gene | Product | Role |
| --- | --- | --- |
| ***VRN1*** | MADS-box gene of the *AP1/FUL* clade | Induced by cold. Promotes floral transition and represses *VRN2*. A vernalization-responsive **floral meristem identity gene**. |
| ***VRN2*** | ZCCT zinc-finger/CCT-domain protein | A **long-day floral repressor** expressed in leaves in the absence of cold. Represses *VRN3*. Cold and *VRN1* lower *VRN2* expression. |
| ***VRN3*** (*FT1*) | FT ortholog | Mobile florigen. Induced in long days once *VRN2* repression is lifted. |

**Mechanism**

1. In autumn (no cold yet), *VRN2* is expressed in long days and represses *VRN3/FT1*, so no flowering.
2. During winter cold, *VRN1* is progressively **induced**, and this increase persists through the cold and afterward through chromatin changes, including a gain of active marks and a loss of H3K27me3 at the *VRN1* locus.
3. VRN1 protein represses *VRN2*.
4. In spring long days, with *VRN2* low, *VRN3/FT1* is induced in leaves and moves to the apex, where it further activates *VRN1* in a positive feedback loop and drives floral development.

The wheat/barley mechanism is **the reverse in logic** to Arabidopsis, since cold **induces** a gene (*VRN1*) instead of silencing a repressor (*FLC*). The outcome, though, is the same: derepression of the *FT* florigen gene after winter. This is a case of **convergent evolution** of cold memory using different components [Inference, based on comparative genetic and phylogenetic studies].

**Spring-type cereal alleles** often carry changes in the *VRN1* promoter or first intron (for example insertions and deletions) or loss or deletion of *VRN2*, so *VRN1* is expressed without cold. These alleles are the genetic basis of spring varieties and are used to adapt crops to different regions [Established in wheat and barley].

### Other Species and Evolutionary Diversity

| Species | Notes |
| --- | --- |
| ***Arabis alpina*** (perennial Brassicaceae) | Uses *PEP1*, an *FLC* ortholog. Cold silences *PEP1* temporarily and the gene is **reactivated** after return to warmth, so flowering occurs only in some shoots in a given year. This produces perennial iteration with flowering and vegetative branches. |
| **Sugar beet** (biennial) | Vernalization requirement is controlled by *BvFT1* (a floral repressor) and *BvFT2* (a floral promoter) rather than an *FLC* ortholog. Cold shifts the balance [Established in sugar beet]. |
| **Brachypodium** | A model grass. Vernalization induces *VRN1* in a pattern comparable to wheat. |
| **Temperate fruit trees and bulbs** | Chilling requirement for **dormancy release** and flowering (for example peach, apple, tulip, lily). The molecular basis involves *DAM* (DORMANCY-ASSOCIATED MADS-box) genes, related to *SVP*, and histone modification. Chilling here is not always identical to vernalization, since dormancy release and floral induction can be distinct processes. |
| **Beta vulgaris, Cichorium, Daucus** | Biennial crops where bolting after winter is unwanted. |

Because *FLC* orthologs and *VRN1* orthologs appear in separate lineages and cold-memory mechanisms differ, vernalization is thought to have evolved **multiple times** within flowering plants [Inference].

### Interaction with Other Flowering Pathways

- **Photoperiod:** In winter-annual Arabidopsis, FLC suppresses *FT*, so long days alone do not induce flowering in an unvernalized plant. After vernalization, *CO* can activate *FT* in long days.
- **Autonomous pathway:** Lowers *FLC* by RNA processing and chromatin mechanisms, so mutants are late but responsive to cold.
- **Gibberellin:** GA can promote flowering independently of *FLC* and partly compensates for the loss of vernalization in some species. In Arabidopsis, vernalization treatment alters GA-related gene expression and can increase GA sensitivity at the apex.
- **Age pathway:** miR156/SPL and miR172 signals add flowering competence over time and act in parallel with vernalization.
- **Ambient temperature:** *SVP* and *FLM* repress flowering at lower temperatures. *SVP* acts together with *FLC* on the *FT* and *SOC1* promoters.
- **Stress:** Prolonged vernalization can interact with other cold-related stress responses, but the pathways are distinct. Cold acclimation (freezing tolerance) is a separate process that involves **CBF/DREB** transcription factors. Some cross-talk exists, but acclimation is not the same as vernalization.

### Applications in Agriculture and Horticulture

- **Crop scheduling:** Seeds or seedlings can be pre-chilled (artificial vernalization) to enable spring sowing of winter varieties. This is used in some cereals and in forcing of bulbs.
- **Bolting control:** Premature flowering (bolting) after a cold spell reduces yield and quality in sugar beet, cabbage, lettuce (photoperiod and temperature), onions and celery. Breeders select for reduced vernalization sensitivity, and growers adjust sowing date.
- **Variety adaptation:** Selecting alleles of *VRN1*, *VRN2*, *VRN3* and photoperiod genes such as *PPD1* adapts wheat and barley to different winters and seasons.
- **Climate change implications:** Warmer winters may fail to satisfy chilling and vernalization requirements, which can delay or disrupt flowering in temperate crops and wild species. The magnitude depends on species and region [Inference, based on physiological models and observational studies].
- **Modeling:** Crop models use cumulative vernalization units (see the temperature-weighted calculation above) to predict flowering date.

### Experimental Approaches

#### Vernalization Treatment of Arabidopsis

**Example (typical protocol, adapt to equipment and accession)**

1. Surface-sterilize seeds and sow on 0.5× Murashige and Skoog (MS) agar or soil.
2. Allow seeds to germinate for 2–3 days at about 22 °C (or sow imbibed seeds directly into the cold).
3. Transfer plants to a cold room at about 4 °C under low-intensity light (for example short days of 8 h at about 10–30 µmol m⁻² s⁻¹) for the desired number of weeks (commonly 0, 2, 4, 6, 8, 10 weeks).
4. Return plants to warm long days (16 h light, about 22 °C, about 100–150 µmol m⁻² s⁻¹).
5. Count **rosette leaf number** and **days to bolting** for at least 12–20 plants per treatment.
6. Optionally harvest tissue at defined time points (before cold, during cold, after return to warmth) for *FLC* qRT-PCR and ChIP for H3K27me3.

**Output (qualitative expected pattern)**

| Genotype | No cold | Long cold (8–10 weeks) | Interpretation |
| --- | --- | --- | --- |
| Col-0 (weak *FLC* allele, rapid-cycling) | Early | Early | Little or no requirement |
| Col-*FRI* (active *FRI*) | Very late | Early | Winter-annual behavior |
| Col-*FRI* *vin3* | Very late | Late, response strongly reduced | *VIN3* required for the cold response |
| Col-*FRI* *vrn2* | Very late | Initially early, then returns toward late (poor memory) | *VRN2* required for maintaining silencing |
| *flc* null | Early | Early | *FLC* is the main target |
| Autonomous mutant (for example *fca*) | Late | Early | Corrected by cold |

Magnitudes vary by allele, accession and conditions, so this table indicates direction only.

#### Measuring the Dosage Response

**Example (illustrative data)**

| Weeks at 4 °C | Mean rosette leaves at bolting (n = 15) |
| --- | --- |
| 0 | 55 |
| 2 | 48 |
| 4 | 34 |
| 6 | 22 |
| 8 | 14 |
| 10 | 11 |

The saturation level (fully vernalized) is about 10 leaves, and the unvernalized level is about 55. The leaf-number reduction at $t$ weeks is $55 - L(t)$. For 6 weeks:

$$\text{fractional response} = \frac{55 - 22}{55 - 10} = \frac{33}{45} \approx 0.73$$

**Output**

After 6 weeks about 73% of the maximum possible acceleration is achieved. The data are hypothetical.

#### Molecular and Genetic Tools

- **Gene expression:** qRT-PCR of *FLC*, *COOLAIR*, *VIN3*, *FT*, *SOC1* across a cold time course and after return to warmth.
- **Chromatin analysis:** ChIP-qPCR or ChIP-seq for H3K27me3, H3K4me3, H3K36me3, and PRC2 components at the *FLC* locus.
- **Single-cell and imaging methods:** *FLC-Venus* and *FLC-mCherry* translational reporters, and smFISH (single-molecule RNA FISH) for *FLC* and *COOLAIR*, to examine digital behavior.
- **Genetics:** Forward screens for vernalization-insensitive and non-maintenance mutants (*vrn1*, *vrn2*, *vin3*), natural variation analysis (QTL, GWAS), and CRISPR editing of regulatory elements.
- **Mathematical modeling:** Models combining chromatin states and bistable switching have been used to explain the digital memory [Established as modeling approaches; specific model assumptions vary].
- **Cereal tools:** Near-isogenic lines for *VRN1* alleles, and expression time courses of *VRN1*, *VRN2* and *VRN3* in the field and growth chambers.

### Worked Examples

#### Example 1: Predicting the Outcome of a Cold Treatment

A winter-annual Arabidopsis plant with active *FRI* and *FLC* receives only 2 weeks of cold and is then returned to warm long days.

**Output:** *VIN3* induction and H3K27me3 nucleation are incomplete, and the silencing is only partly stable after return to warmth. *FLC* partly rebounds, so flowering is accelerated only a little relative to non-vernalized plants. A longer cold treatment (for example 8–10 weeks) would be expected to give a larger and more stable effect.

#### Example 2: Diagnosing a Mutant

A mutant is vernalized for 8 weeks and flowers early immediately afterward, but if kept in the warm for several weeks, it later shows reduced early-flowering phenotype and *FLC* levels climb back up.

**Output:** This pattern suggests a defect in **maintenance** of silencing instead of the initial cold response. Candidates are *vrn1*, *vrn2* or *lhp1*, which are needed to spread and maintain H3K27me3. A *vin3* mutant would be expected to fail in the initial cold response.

#### Example 3: Wheat Sown in Spring

A winter wheat variety is sown in spring in a mild climate with no cold.

**Output:** *VRN1* is not strongly induced, so *VRN2* stays active in long days and represses *VRN3/FT1*, and flowering is delayed or absent. If the same seeds had been vernalized beforehand, *VRN1* would be induced and *VRN2* repressed, allowing normal flowering. A spring variety with a dominant *VRN1* allele would flower without cold.

#### Example 4: Devernalization

A plant receives 4 weeks of cold, followed by 3 days at 30 °C, then returns to 22 °C.

**Output:** With a short and not yet stable cold treatment, the high temperature could partly reverse the effect (devernalization), with *FLC* repression incomplete. The effect is weaker or absent after longer cold exposures. The response depends on species and accession.

#### Example 5: Bolting in a Biennial Crop

A sugar beet crop receives an unusually cold spring after early sowing.

**Output:** Cold exposure can satisfy the vernalization requirement in young plants, and long days then trigger flowering (bolting), which reduces root yield. Growers respond by adjusting sowing dates, and breeders select for bolting resistance.

### Checkpoints

Try answering each before reading the answer.

1. **Why does vernalization not directly cause flowering?**

   *Answer:* It removes a block (for example by silencing *FLC*) and confers competence. Flowering still needs inductive signals such as long days.
2. **How does *VIN3* work as a cold-duration sensor?**

   *Answer:* *VIN3* is induced only after several weeks of cold, and its level scales with accumulated cold, so it triggers PRC2-mediated silencing only after sufficiently prolonged cold.
3. **What is the epigenetic mark responsible for long-term *FLC* repression?**

   *Answer:* H3K27me3, deposited by PHD-PRC2.
4. **How can the same plant show a quantitative response in tissue, yet individual cells behave in an ON/OFF manner?**

   *Answer:* Each cell switches *FLC* digitally, and longer cold increases the fraction of cells that have switched, so the tissue average declines gradually.
5. **How are the Arabidopsis and wheat mechanisms different?**

   *Answer:* In Arabidopsis, cold silences a floral repressor (*FLC*). In wheat, cold induces a floral promoter (*VRN1*), which represses *VRN2* and allows *VRN3/FT1* expression.
6. **Why is the vernalized state not passed to the seeds?**

   *Answer:* *FLC* is reactivated and its repressive marks are erased during gametogenesis and embryogenesis, resetting the requirement.
7. **What does an autonomous-pathway mutant that is rescued by cold tell you about its *FLC* level?**

   *Answer:* *FLC* is too high in the absence of cold, and cold lowers it through a different route.

If any answer felt unclear, return to the prerequisites: chromatin and PRC2 for questions 2–4 and 6, integrator genes for questions 1 and 5.

### Common Misconceptions

- **"Vernalization is just cold tolerance."** Cold acclimation (freezing tolerance) and vernalization are separate processes with different genes and outcomes, although both are induced by cold.
- **"Cold makes plants flower."** Cold gives competence. Flowering itself generally takes place later under warm, long-day conditions.
- **"The vernalized state is inherited by offspring."** In normal conditions it is reset each generation. Rare reports of transgenerational effects exist for some stresses, but for *FLC* in Arabidopsis the reset is the rule [Established in Arabidopsis; other species may vary].
- **"All plants use *FLC*."** *FLC* orthologs act in Brassicaceae. Cereals use *VRN1/2/3*, sugar beet uses *FT* paralogs and fruit trees use *DAM* genes.
- **"Vernalization genes with the same name are homologs."** The Arabidopsis *VRN1* (a B3-domain protein) and the cereal *VRN1* (an *AP1*-like MADS-box gene) are unrelated.
- **"Warming always reverses vernalization."** Devernalization is possible only under specific conditions, usually after short cold exposures. Longer cold gives a more stable state.
- **"Vernalization requires the whole plant to be cold."** In many species the shoot apex and other dividing cells are the main perceiving tissues.

### Conclusion

Vernalization is the process by which prolonged cold exposure confers competence to flower, acting as a seasonal memory that links flowering to the end of winter. In Arabidopsis, cold represses the *FLC* locus first transcriptionally (COOLAIR and related events) and then epigenetically, through VIN3-containing PRC2 depositing H3K27me3 that is stably inherited through cell division. In cereals, cold induces *VRN1*, which represses *VRN2* and permits *VRN3/FT1* expression. Despite different molecular components, both systems convert a cumulative cold experience into stable derepression of *FT* and related integrators. The mechanism is quantitative at the tissue level, digital at the cellular level and reset between generations, and its tuning underlies crop adaptation to different climates.

**Key Points**

- Vernalization confers **competence** to flower after prolonged cold. It is not a direct trigger.
- In Arabidopsis, *FLC* is the key repressor. *FRI* raises it, cold silences it through VIN3-PRC2 and H3K27me3, and the state is maintained mitotically.
- Memory is **digital in single cells** and **quantitative in the population**, and it is reset in the next generation.
- In cereals, *VRN1* (induced by cold), *VRN2* (repressor) and *VRN3/FT1* form a different but functionally parallel module.
- Natural variation in *FRI*, *FLC*, *VRN1* and *VRN2* underlies the winter and spring habits.
- Climate warming may reduce cold exposure, with consequences for flowering that vary by species and region.

**Related Topics**

- Photoperiodism and the CONSTANS–FT module
- Flowering control and integrator genes (*FT*, *SOC1*)
- Polycomb group proteins and H3K27me3 epigenetic regulation
- Long non-coding RNAs in gene regulation (*COOLAIR*, *COLDAIR*)
- Cold acclimation and CBF/DREB signaling
- Seed dormancy, stratification and chilling requirements
- Bud dormancy in temperate trees and *DAM* genes
- Crop adaptation: *VRN* and *PPD* alleles in wheat and barley
- Gibberellin signaling and DELLA proteins
- Epigenetic reprogramming during gametogenesis